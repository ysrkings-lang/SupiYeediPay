<?php
declare(strict_types=1);

/**
 * Pratyangi /pay integration tests. Pure (no DB, no network): link signing, tamper/expiry shape,
 * callback signature + field validation. Paid / duplicate / amount-mismatch need a throwaway MySQL
 * and are listed at the bottom for the staging run.
 *
 * Run:  php tests/pratyangi_pay_test.php
 */
putenv('PRATYANGI_PAY_URL=https://test.pratyangi.com/pay');
putenv('PRATYANGI_CUSTOMER_CODES=CUST0021, CUST9001');
putenv('PRATYANGI_LINK_SECRET=link_secret_for_tests');
putenv('PRATYANGI_CALLBACK_SECRET=callback_secret_for_tests');
require_once dirname(__DIR__).'/app/bootstrap.php';

$pass = 0; $fail = 0;
function ok(bool $c, string $n): void { global $pass, $fail; if ($c) { $pass++; echo "  PASS  $n\n"; } else { $fail++; echo "  FAIL  $n\n"; } }
function b64u_dec(string $s): string { return (string)base64_decode(strtr($s, '-_', '+/')); }

echo "== Link signing ==\n";
$exp = time() + 600;
$link = PratyangiPayService::signLink('YDPT0021SIR1209110637E08824', 100, $exp);
[$data, $sig] = explode('.', $link, 2);
ok(!preg_match('/[+\/=]/', $data), 'data is base64url without padding');
ok(b64u_dec($data) === 'YDPT0021SIR1209110637E08824|100|'.$exp, 'data decodes to ref|amountPaise|expiry');
ok(hash_equals(hash_hmac('sha256', $data, 'link_secret_for_tests'), $sig), 'sig = hex HMAC-SHA256(data, LINK_SECRET)');
ok(!hash_equals(hash_hmac('sha256', $data, 'other'), $sig), 'wrong secret does not verify');
$tampered = PratyangiPayService::signLink('YDPT0021SIR1209110637E08824', 99999, $exp);
ok(explode('.', $tampered)[1] !== $sig, 'different amount gives different signature');
foreach ([['bad ref!', 100], ['', 100], [str_repeat('A', 65), 100], ['OK1', 0], ['OK1', -5]] as [$r, $a]) {
    try { PratyangiPayService::signLink($r, $a, $exp); ok(false, "rejects ref='$r' amount=$a"); }
    catch (InvalidArgumentException $e) { ok(true, "rejects ref='$r' amount=$a"); }
}

echo "== Amounts ==\n";
ok(PratyangiPayService::toPaise('1.00') === 100, '1.00 -> 100');
ok(PratyangiPayService::toPaise('499.5') === 49950, '499.5 -> 49950');
ok(PratyangiPayService::toPaise('0.07') === 7, '0.07 -> 7 (no float error)');
ok(PratyangiPayService::toPaise('19.99') === 1999, '19.99 -> 1999 (no float error)');
ok(PratyangiPayService::toPaise('abc') === 0 && PratyangiPayService::toPaise(null) === 0, 'garbage -> 0');

echo "== linkForTransaction ==\n";
$t = ['reference' => 'YDPT0021SIR1209110637E08824', 'customer_code' => 'CUST0021', 'status' => 'PENDING', 'requested_amount' => '1.00'];
$u = PratyangiPayService::linkForTransaction($t);
ok($u !== null && str_starts_with($u, 'https://test.pratyangi.com/pay?l='), 'builds URL on configured base');
ok(PratyangiPayService::linkForTransaction(['status' => 'SUCCESS'] + $t) === null, 'no link for non-PENDING');
ok(PratyangiPayService::linkForTransaction(['requested_amount' => null] + $t) === null, 'no link without amount');
ok(PratyangiPayService::linkForTransaction(['customer_code' => 'CUST0099'] + $t) === null, 'customer not in PRATYANGI_CUSTOMER_CODES gets no link (other merchants unaffected)');
ok(PratyangiPayService::linkForTransaction(['customer_code' => ''] + $t) === null, 'missing customer code gets no link');
ok(PratyangiPayService::customerAllowed('cust0021') && !PratyangiPayService::customerAllowed('CUST0022'), 'allow-list is exact, case-insensitive');
putenv('PRATYANGI_CUSTOMER_CODES=*');
ok(PratyangiPayService::customerAllowed('CUST0022') && PratyangiPayService::customerAllowed('CUST0099'), '* means every customer');
ok(!PratyangiPayService::customerAllowed(''), '* still needs a customer code');
putenv('PRATYANGI_CUSTOMER_CODES=');
ok(!PratyangiPayService::customerAllowed('CUST0021'), 'empty list means nobody');
putenv('PRATYANGI_CUSTOMER_CODES=CUST0021, CUST9001');

echo "== Callback signature + validation (no DB reached) ==\n";
$body = json_encode(['ref' => 'YDPT0021SIR1209110637E08824', 'amountPaise' => 100, 'status' => 'paid', 'razorpayPaymentId' => 'pay_X']);
$good = hash_hmac('sha256', $body, 'callback_secret_for_tests');
ok(PratyangiPayService::verifySignature($body, $good), 'valid signature accepted');
ok(!PratyangiPayService::verifySignature($body, strtoupper($good) === $good ? $good : 'deadbeef'), 'wrong signature rejected');
ok(!PratyangiPayService::verifySignature($body.' ', $good), 'body changed after signing rejected');
ok(!PratyangiPayService::verifySignature($body, ''), 'missing signature rejected');
$noDb = new PDO('sqlite::memory:');
[$c1] = PratyangiPayService::handleCallback($noDb, $body, 'deadbeef');
ok($c1 === 401, 'bad signature -> 401');
$bad = json_encode(['ref' => 'x y', 'amountPaise' => 100, 'status' => 'paid']);
[$c2] = PratyangiPayService::handleCallback($noDb, $bad, hash_hmac('sha256', $bad, 'callback_secret_for_tests'));
ok($c2 === 400, 'signed but bad ref -> 400');
$bad2 = json_encode(['ref' => 'OK1', 'amountPaise' => '100', 'status' => 'paid']);
[$c3] = PratyangiPayService::handleCallback($noDb, $bad2, hash_hmac('sha256', $bad2, 'callback_secret_for_tests'));
ok($c3 === 400, 'amountPaise as string -> 400');
$bad3 = json_encode(['ref' => 'OK1', 'amountPaise' => 100, 'status' => 'refunded']);
[$c4] = PratyangiPayService::handleCallback($noDb, $bad3, hash_hmac('sha256', $bad3, 'callback_secret_for_tests'));
ok($c4 === 400, 'unknown status -> 400');
[$c5] = PratyangiPayService::handleCallback($noDb, 'not json', hash_hmac('sha256', 'not json', 'callback_secret_for_tests'));
ok($c5 === 400, 'non-JSON body -> 400');

echo "== Display label ==\n";
$row = ['status' => 'SUCCESS', 'verified_utr' => 'pay_Abc123'];
ok(TransactionService::displayVerifiedUtr($row) === 'Razorpay payment ID: pay_Abc123', 'pay_ id labelled, not shown as UTR');
ok(TransactionService::displayUtr(['upi_txn_id' => 'pay_Abc123']) === 'Razorpay payment ID: pay_Abc123', 'label applies on fallback fields');
ok(TransactionService::displayVerifiedUtr(['status' => 'SUCCESS', 'verified_utr' => '412345678901']) === '412345678901', 'real bank UTR unchanged');

echo "\nPassed: $pass  Failed: $fail\n";
echo "Staging only (needs MySQL): paid, failed, duplicate same ref, amount mismatch (422), paid-on-closed (409), expired link.\n";
exit($fail ? 1 : 0);
