<?php
declare(strict_types=1);

/**
 * Pratyangi /pay integration.
 *
 * Outbound: YeediPay signs a short-lived link  base64url("ref|amountPaise|expiry") . "." . hex(HMAC-SHA256(data, LINK_SECRET))
 * Inbound : Pratyangi POSTs JSON {ref, amountPaise, status: paid|failed, razorpayPaymentId}
 *           with X-Signature = hex(HMAC-SHA256(raw body, CALLBACK_SECRET)).
 * Only the callback marks a payment paid; the customer redirect is display-only.
 *
 * Env (use separate staging / live values):
 *   PRATYANGI_PAY_URL, PRATYANGI_LINK_SECRET, PRATYANGI_CALLBACK_SECRET, PRATYANGI_LINK_TTL (seconds, default 600)
 */
final class PratyangiPayService {
    public static function enabled(): bool {
        return self::payUrl() !== '' && self::linkSecret() !== '' && self::callbackSecret() !== '';
    }
    /**
      * Opt-in: PRATYANGI_CUSTOMER_CODES="*" (all customers) or a comma list of customer codes. Empty/unset = nobody uses Pratyangi,
     * so deploying this code (or setting the secrets) never reroutes other merchants' payments.
     */
    public static function customerAllowed(string $customerCode): bool {
        $code = strtoupper(trim($customerCode));
        if ($code === '') return false;
        $list = array_filter(array_map(static fn($c) => strtoupper(trim($c)), explode(',', (string)Env::get('PRATYANGI_CUSTOMER_CODES', ''))));
        if (in_array('*', $list, true) || in_array('ALL', $list, true)) return true; // every customer
        return in_array($code, $list, true);
    }
    private static function payUrl(): string { return trim((string)Env::get('PRATYANGI_PAY_URL', '')); }
    private static function linkSecret(): string { return (string)Env::get('PRATYANGI_LINK_SECRET', ''); }
    private static function callbackSecret(): string { return (string)Env::get('PRATYANGI_CALLBACK_SECRET', ''); }

    private static function b64u(string $s): string { return rtrim(strtr(base64_encode($s), '+/', '-_'), '='); }

    /** Contract: ref A-Za-z0-9_- (1-64), amountPaise positive int, expiry future unix seconds. */
    public static function signLink(string $ref, int $amountPaise, int $expiry, ?string $secret = null): string {
        if (!preg_match('/^[A-Za-z0-9_-]{1,64}$/', $ref)) throw new InvalidArgumentException('Invalid ref');
        if ($amountPaise < 1) throw new InvalidArgumentException('Invalid amount');
        $secret = $secret ?? self::linkSecret();
        if ($secret === '') throw new RuntimeException('Pratyangi link secret is not configured');
        $data = self::b64u($ref.'|'.$amountPaise.'|'.$expiry);
        return $data.'.'.hash_hmac('sha256', $data, $secret);
    }

    /** Full pay URL for a PENDING transaction; amount comes from our own record, never from the client. */
    public static function linkForTransaction(array $t): ?string {
        if (!self::enabled()) return null;
        if (!self::customerAllowed((string)($t['customer_code'] ?? ''))) return null;
        if (strtoupper((string)($t['status'] ?? '')) !== 'PENDING') return null;
        $paise = self::toPaise($t['requested_amount'] ?? null);
        $ref = (string)($t['reference'] ?? '');
        if ($paise < 1 || $ref === '') return null;
        $ttl = max(60, min(3600, Env::int('PRATYANGI_LINK_TTL', 600)));
        $link = self::signLink($ref, $paise, time() + $ttl);
        $base = self::payUrl();
        return $base.(str_contains($base, '?') ? '&' : '?').'l='.rawurlencode($link);
    }

    public static function toPaise(mixed $rupees): int {
        $s = trim((string)$rupees);
        if ($s === '' || !preg_match('/^\d+(\.\d{1,2})?$/', $s)) return 0;
        [$r, $p] = array_pad(explode('.', $s, 2), 2, '0');
        return ((int)$r) * 100 + (int)str_pad($p, 2, '0');
    }

    public static function verifySignature(string $rawBody, string $header, ?string $secret = null): bool {
        $secret = $secret ?? self::callbackSecret();
        $header = strtolower(trim($header));
        if ($secret === '' || $header === '') return false;
        return hash_equals(hash_hmac('sha256', $rawBody, $secret), $header);
    }

    /**
     * @return array{0:int,1:array<string,mixed>} [http status, json body]
     */
    public static function handleCallback(PDO $db, string $rawBody, string $sigHeader): array {
        if (!self::verifySignature($rawBody, $sigHeader)) return [401, ['ok' => false, 'error' => 'bad_signature']];
        $d = json_decode($rawBody, true);
        if (!is_array($d)) return [400, ['ok' => false, 'error' => 'bad_json']];
        $ref = (string)($d['ref'] ?? '');
        $status = strtolower((string)($d['status'] ?? ''));
        $paise = $d['amountPaise'] ?? null;
        $payId = trim((string)($d['razorpayPaymentId'] ?? ''));
        if (!preg_match('/^[A-Za-z0-9_-]{1,64}$/', $ref) || !is_int($paise) || $paise < 1 || !in_array($status, ['paid', 'failed'], true)) {
            return [400, ['ok' => false, 'error' => 'bad_fields']];
        }
        TransactionService::ensureSchema($db);
        $t = TransactionService::txnByRef($db, strtoupper($ref));
        if (!$t) return [404, ['ok' => false, 'error' => 'unknown_ref']];

        $expected = self::toPaise($t['requested_amount'] ?? null);
        if ($expected !== $paise) {
            Audit::add($db, 'pratyangi', 'pratyangi.amount_mismatch', $t['reference'].' expected='.$expected.' got='.$paise);
            return [422, ['ok' => false, 'error' => 'amount_mismatch']];
        }

        $current = strtoupper((string)$t['status']);
        if ($current === 'SUCCESS') {
            // Idempotent retry. Flag only if a different payment claims an already-paid ref.
            if ($payId !== '' && (string)($t['upi_txn_id'] ?? '') !== '' && (string)$t['upi_txn_id'] !== $payId) {
                Audit::add($db, 'pratyangi', 'pratyangi.duplicate_payment', $t['reference'].' already='.$t['upi_txn_id'].' new='.$payId);
            }
            return [200, ['ok' => true, 'duplicate' => true]];
        }

        $bank = $db->prepare('SELECT * FROM bank_profiles WHERE id=?');
        $bank->execute([(int)$t['bank_id']]);
        $bank = $bank->fetch();
        if (!$bank) return [500, ['ok' => false, 'error' => 'bank_missing']];

        if ($status === 'failed') {
            if ($current === 'PENDING') {
                ReconciliationService::apply($db, $bank, ['reference' => $t['reference'], 'status' => 'FAILED'], 'WEBHOOK');
            }
            Audit::add($db, 'pratyangi', 'pratyangi.failed', $t['reference']);
            return [200, ['ok' => true]];
        }

        if ($current !== 'PENDING') {
            // FAILED/EXPIRED/cancelled but Pratyangi says paid: money moved, needs a human.
            Audit::add($db, 'pratyangi', 'pratyangi.paid_on_closed', $t['reference'].' status='.$current.' pay='.$payId);
            return [409, ['ok' => false, 'error' => 'closed_payment']];
        }

        [$ok, $msg] = ReconciliationService::apply($db, $bank, [
            'reference' => $t['reference'],
            'status' => 'SUCCESS',
            'amount' => number_format($paise / 100, 2, '.', ''),
            'upi_txn_id' => $payId,
            'raw' => ['source' => 'pratyangi', 'razorpayPaymentId' => $payId, 'amountPaise' => $paise],
        ], 'WEBHOOK');
        if ($ok && $payId !== '') {
            // ReconciliationService upper-cases ids; Razorpay payment ids are case-sensitive, so restore the original.
            $db->prepare('UPDATE transactions SET upi_txn_id=?, rrn=?, verified_utr=? WHERE id=?')
               ->execute([$payId, $payId, $payId, (int)$t['id']]);
        }
        Audit::add($db, 'pratyangi', $ok ? 'pratyangi.paid' : 'pratyangi.apply_failed', $t['reference'].' '.$payId.' '.$msg);
        // Non-2xx makes Pratyangi retry (5m/30m/2h), which is what we want on an internal failure.
        return $ok ? [200, ['ok' => true]] : [500, ['ok' => false, 'error' => 'apply_failed']];
    }
}
