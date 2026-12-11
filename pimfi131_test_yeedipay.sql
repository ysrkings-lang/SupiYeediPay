-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Nov 01, 2026 at 07:19 AM
-- Server version: 8.0.46-37
-- PHP Version: 8.4.27

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `pimfi131_test_yeedipay`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin_users`
--

CREATE TABLE `admin_users` (
  `id` bigint UNSIGNED NOT NULL,
  `username` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(180) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(180) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `role` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'CHECKER',
  `password_hash` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `admin_users`
--

INSERT INTO `admin_users` (`id`, `username`, `name`, `email`, `role`, `password_hash`, `active`, `created_at`, `updated_at`) VALUES
(1, 'admin', 'Administrator', 'admin@yeedipay.local', 'SUPERADMIN', '$2y$10$7HPKuaipdaW17y0vlUFYEurkbSmynjmGpu.I5lmexPO7ylCYmYCJe', 1, '2026-09-29 03:12:14', '2026-10-31 14:52:22'),
(3, 'superadmin', 'Super Admin', NULL, 'SUPERADMIN', '$2y$10$mRPz2gOntnDZZ52hQixAv.Im3TfLZv49xsDqm2BCXXN7fPHUE5kta', 1, '2026-10-31 14:52:22', '2026-10-31 14:52:22');

-- --------------------------------------------------------

--
-- Table structure for table `audit_logs`
--

CREATE TABLE `audit_logs` (
  `id` bigint UNSIGNED NOT NULL,
  `actor` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `action` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `detail` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `ip_address` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `audit_logs`
--

INSERT INTO `audit_logs` (`id`, `actor`, `action`, `detail`, `ip_address`, `created_at`) VALUES
(1, 'admin', 'ADMIN_LOGIN', '', '::1', '2026-09-29 03:27:11'),
(2, 'admin', 'ADMIN_LOGIN', '', '::1', '2026-09-29 03:41:48'),
(3, 'admin', 'CUSTOMER_ADDED', 'YD89328933234', '::1', '2026-09-29 03:42:46'),
(4, 'admin', 'ADMIN_LOGIN', '', '122.175.45.172', '2026-09-30 08:16:25'),
(5, 'admin', 'SUPER_ADMIN_LOGIN', '', '122.175.45.172', '2026-09-30 08:17:01'),
(6, 'admin', 'BANK_SMS_DEVICE', 'YPD3BC937A', '122.175.45.172', '2026-09-30 08:19:34'),
(7, 'admin', 'BANK_SMS_DEVICE', 'YP615D56E9', '122.175.45.172', '2026-09-30 08:21:00'),
(8, 'admin', 'BANK_ACTIVATED', 'KKKENT', '122.175.45.172', '2026-09-30 08:23:33'),
(9, 'admin', 'ADMIN_LOGIN', '', '122.175.45.172', '2026-09-30 10:00:27'),
(10, 'admin', 'SUPER_ADMIN_LOGIN', '', '122.175.45.172', '2026-09-30 10:26:18'),
(11, 'admin', 'CUSTOMER_ADDED', 'CUST0003', '122.175.45.172', '2026-09-30 10:31:14'),
(12, 'admin', 'CUSTOMER_UPDATED', 'CUST0003', '122.175.45.172', '2026-09-30 10:31:22'),
(13, 'admin', 'ADMIN_LOGIN', '', '122.175.45.172', '2026-09-30 11:20:27'),
(14, 'admin', 'ADMIN_LOGIN', '', '122.175.45.172', '2026-09-30 12:42:18'),
(15, 'admin', 'ADMIN_LOGIN', '', '122.175.45.172', '2026-09-30 13:35:25'),
(16, 'admin', 'ADMIN_LOGIN', '', '122.175.45.172', '2026-09-30 13:37:33'),
(17, 'admin', 'SUPER_ADMIN_LOGIN', '', '122.175.45.172', '2026-09-30 13:47:03'),
(18, 'admin', 'ADMIN_LOGIN', '', '122.175.45.172', '2026-10-01 03:45:29'),
(19, 'admin', 'ADMIN_LOGIN', '', '122.175.45.172', '2026-10-01 06:16:00'),
(20, 'admin', 'ADMIN_LOGIN', '', '122.175.45.172', '2026-10-01 07:24:24'),
(21, 'admin', 'ADMIN_LOGIN', '', '49.37.156.143', '2026-10-01 07:58:32'),
(22, 'admin', 'ADMIN_LOGIN', '', '122.175.45.172', '2026-10-01 08:53:46'),
(23, 'admin', 'ADMIN_LOGIN', '', '122.175.45.172', '2026-10-01 14:57:33'),
(24, 'admin', 'ADMIN_LOGIN', '', '122.175.45.172', '2026-10-01 14:58:58'),
(25, 'admin', 'ADMIN_LOGIN', '', '122.175.45.172', '2026-10-01 15:36:10'),
(26, 'admin', 'ADMIN_LOGIN', '', '122.175.45.172', '2026-10-03 05:43:35'),
(27, 'admin', 'ADMIN_LOGIN', '', '122.175.45.172', '2026-10-07 09:52:33'),
(28, 'admin', 'ADMIN_LOGIN', '', '122.175.45.172', '2026-10-07 10:19:44'),
(29, 'admin', 'ADMIN_LOGIN', '', '122.175.45.172', '2026-10-07 11:36:59'),
(30, 'admin', 'ADMIN_LOGIN', '', '122.175.45.172', '2026-10-07 12:48:27'),
(31, 'admin', 'ADMIN_LOGIN', '', '122.175.45.172', '2026-10-08 05:38:39'),
(32, 'admin', 'ADMIN_LOGIN', '', '122.175.45.172', '2026-10-08 09:15:38'),
(33, 'admin', 'ADMIN_LOGIN', '', '::1', '2026-10-10 07:54:50'),
(34, 'admin', 'ADMIN_LOGIN', '', '::1', '2026-10-10 08:05:16'),
(35, 'admin', 'CUSTOMER_ADDED', 'C299392', '::1', '2026-10-10 09:29:45'),
(36, 'admin', 'CUSTOMER_UPDATED', 'C299392', '::1', '2026-10-10 09:29:53'),
(37, 'admin', 'CUSTOMER_ADDED', 'CUST0010', '::1', '2026-10-10 09:51:43'),
(38, 'admin', 'MERCHANT_API_CREATED', 'MER0001', '::1', '2026-10-10 09:51:43'),
(39, 'admin', 'CUSTOMER_UPDATED', 'CUST0010', '::1', '2026-10-10 09:52:17'),
(40, 'admin', 'SUPER_ADMIN_LOGIN', '', '::1', '2026-10-10 13:25:28'),
(41, 'admin', 'ADMIN_LOGIN', '', '::1', '2026-10-11 04:44:14'),
(42, 'admin', 'BANK_SMS_DEVICE_TOGGLE', 'id=1', '::1', '2026-10-11 04:49:16'),
(43, 'admin', 'BANK_SMS_DEVICE_TOGGLE', 'id=5', '::1', '2026-10-11 04:49:26'),
(44, 'admin', 'BANK_SMS_DEVICE_TOGGLE', 'id=4', '::1', '2026-10-11 04:49:31'),
(45, 'admin', 'BANK_SMS_DEVICE_TOGGLE', 'id=3', '::1', '2026-10-11 04:49:37'),
(46, 'admin', 'CUSTOMER_ADDED', 'CI994834828343', '122.175.45.172', '2026-10-11 10:15:27'),
(47, 'admin', 'MERCHANT_API_CREATED', 'MER0002', '122.175.45.172', '2026-10-11 10:15:27'),
(48, 'admin', 'ADMIN_LOGIN', '', '122.175.45.172', '2026-10-12 06:12:47'),
(49, 'admin', 'ADMIN_LOGIN', '', '122.175.45.172', '2026-10-12 09:13:08'),
(50, 'admin', 'BANK_ACTIVATED', 'JKMERCHANT', '122.175.45.172', '2026-10-12 09:14:03'),
(51, 'admin', 'BANK_DISABLED', 'BALAJICAFE', '122.175.45.172', '2026-10-12 09:15:44'),
(52, 'admin', 'BANK_REMOVED', 'KAVITHAENT', '122.175.45.172', '2026-10-12 09:15:48'),
(53, 'admin', 'BANK_DISABLED', 'SIRIENT', '122.175.45.172', '2026-10-12 09:15:54'),
(54, 'admin', 'SUPER_ADMIN_LOGIN', '', '122.175.45.172', '2026-10-12 09:47:08'),
(55, 'admin', 'ADMIN_LOGIN', '', '122.175.45.172', '2026-10-12 10:52:03'),
(56, 'admin', 'MANUAL_CONFIRM', 'YDPT0010SIR101209084359BFAB SUCCESS SUCCESS requires the authenticated Android bank SMS auto-match flow', '122.175.45.172', '2026-10-12 11:22:39'),
(57, 'admin', 'MANUAL_CONFIRM', 'YDPT0010SIR101209070880EDBB SUCCESS SUCCESS requires the authenticated Android bank SMS auto-match flow', '122.175.45.172', '2026-10-12 11:22:54'),
(58, 'admin', 'MANUAL_CONFIRM', 'YDPT0010SIR101209084359BFAB SUCCESS SUCCESS requires the authenticated Android bank SMS auto-match flow', '122.175.45.172', '2026-10-12 11:23:12'),
(59, 'admin', 'MANUAL_CONFIRM', 'YDP28343JKM101210033825044E SUCCESS SUCCESS requires the authenticated Android bank SMS auto-match flow', '122.175.45.172', '2026-10-12 11:24:22'),
(60, 'admin', 'MANUAL_CONFIRM', 'YDP28343JKM101210033825044E SUCCESS OK', '122.175.45.172', '2026-10-12 11:33:58'),
(61, 'admin', 'MANUAL_CONFIRM', 'YDPT0010SIR101209084359BFAB SUCCESS OK', '122.175.45.172', '2026-10-12 11:34:08'),
(62, 'admin', 'MANUAL_CONFIRM', 'YDPT0010SIR1012090839DB9542 SUCCESS OK', '122.175.45.172', '2026-10-12 11:49:21'),
(63, 'admin', 'SUPER_ADMIN_LOGIN', '', '122.175.45.172', '2026-10-12 11:49:57'),
(64, 'admin', 'ADMIN_LOGIN', '', '122.175.45.172', '2026-10-12 12:16:36'),
(65, 'admin', 'BANK_ACTIVATED', 'BALAJICAFE', '122.175.45.172', '2026-10-12 12:49:42'),
(66, 'admin', 'BANK_ACTIVATED', 'JKMERCHANT', '122.175.45.172', '2026-10-12 12:49:47'),
(67, 'admin', 'MERCHANT_API_CREATED', 'MER0003', '122.175.45.172', '2026-10-12 13:23:57'),
(68, 'admin', 'BANK_ACTIVATED', 'BALAJICAFE', '122.175.45.172', '2026-10-12 13:33:05'),
(69, 'admin', 'BANK_ACTIVATED', 'JKMERCHANT', '122.175.45.172', '2026-10-12 13:33:09'),
(70, 'admin', 'ADMIN_LOGIN', '', '103.69.28.53', '2026-10-13 01:26:06'),
(71, 'admin', 'ADMIN_LOGIN', '', '122.175.45.172', '2026-10-13 03:56:18'),
(72, 'admin', 'ADMIN_LOGIN', '', '122.175.45.172', '2026-10-13 05:35:42'),
(73, 'admin', 'ADMIN_LOGIN', '', '122.175.45.172', '2026-10-13 05:42:51'),
(74, 'admin', 'ADMIN_LOGIN', '', '122.175.45.172', '2026-10-13 06:04:35'),
(75, 'admin', 'ADMIN_LOGIN', '', '122.175.45.172', '2026-10-13 07:02:05'),
(76, 'admin', 'BANK_SMS_DEVICE', 'YPAC134A86', '122.175.45.172', '2026-10-13 07:16:56'),
(77, 'admin', 'BANK_ACTIVATED', 'BALAJICAFE', '122.175.45.172', '2026-10-13 07:20:41'),
(78, 'admin', 'BANK_ACTIVATED', 'JKMERCHANT', '122.175.45.172', '2026-10-13 07:22:19'),
(79, 'admin', 'ADMIN_LOGIN', '', '122.175.45.172', '2026-10-13 08:56:07'),
(80, 'admin', 'BANK_ACTIVATED', 'BALAJICAFE', '122.175.45.172', '2026-10-13 08:56:16'),
(81, 'admin', 'BANK_ACTIVATED', 'JKMERCHANT', '122.175.45.172', '2026-10-13 08:58:14'),
(82, 'admin', 'BANK_ACTIVATED', 'BALAJICAFE', '122.175.45.172', '2026-10-13 08:58:26'),
(83, 'admin', 'BANK_ACTIVATED', 'JKMERCHANT', '122.175.45.172', '2026-10-13 08:59:29'),
(84, 'admin', 'BANK_SMS_DEVICE', 'YP98A49FEB', '122.175.45.172', '2026-10-13 09:02:22'),
(85, 'admin', 'BANK_ACTIVATED', 'SIRIENT', '122.175.45.172', '2026-10-13 09:05:43'),
(86, 'admin', 'BANK_ACTIVATED', 'JKMERCHANT', '122.175.45.172', '2026-10-13 09:07:45'),
(87, 'admin', 'ADMIN_LOGIN', '', '122.175.45.172', '2026-10-13 10:17:31'),
(88, 'admin', 'ADMIN_LOGIN', '', '122.175.45.172', '2026-10-13 10:41:42'),
(89, 'admin', 'ADMIN_LOGIN', '', '122.175.45.172', '2026-10-13 10:50:18'),
(90, 'admin', 'CUSTOMER_ADDED', 'CI009988887', '122.175.45.172', '2026-10-13 11:01:50'),
(91, 'admin', 'MERCHANT_API_CREATED', 'MER0004', '122.175.45.172', '2026-10-13 11:01:50'),
(92, 'admin', 'ADMIN_LOGIN', '', '122.175.45.172', '2026-10-13 14:29:51'),
(93, 'admin', 'BANK_ACTIVATED', 'BALAJICAFE', '122.175.45.172', '2026-10-13 14:30:01'),
(94, 'admin', 'BANK_ACTIVATED', 'JKMERCHANT', '122.175.45.172', '2026-10-13 14:33:55'),
(95, 'admin', 'BANK_ACTIVATED', 'SIRIENT', '122.175.45.172', '2026-10-13 14:34:24'),
(96, 'admin', 'BANK_ACTIVATED', 'JKMERCHANT', '122.175.45.172', '2026-10-13 14:35:27'),
(97, 'admin', 'BANK_UPDATED', 'bank_id=6', '122.175.45.172', '2026-10-13 14:36:34'),
(98, 'admin', 'BANK_ACTIVATED', 'BALAJICAFE', '122.175.45.172', '2026-10-13 14:36:41'),
(99, 'admin', 'BANK_UPDATED', 'bank_id=4', '122.175.45.172', '2026-10-13 14:39:05'),
(100, 'admin', 'BANK_ACTIVATED', 'SIRIENT', '122.175.45.172', '2026-10-13 14:39:33'),
(101, 'admin', 'BANK_ACTIVATED', 'JKMERCHANT', '122.175.45.172', '2026-10-13 14:42:49'),
(102, 'admin', 'BANK_UPDATED', 'bank_id=6', '122.175.45.172', '2026-10-13 15:42:28'),
(103, 'admin', 'BANK_ACTIVATED', 'BALAJICAFE', '122.175.45.172', '2026-10-13 15:42:55'),
(104, 'admin', 'BANK_UPDATED', 'bank_id=6', '122.175.45.172', '2026-10-13 15:47:52'),
(105, 'admin', 'BANK_ACTIVATED', 'JKMERCHANT', '122.175.45.172', '2026-10-13 15:48:13'),
(106, 'admin', 'ADMIN_LOGIN', '', '122.175.45.172', '2026-10-14 04:44:40'),
(107, 'admin', 'BANK_UPDATED', 'bank_id=4', '122.175.45.172', '2026-10-14 05:05:17'),
(108, 'admin', 'BANK_ACTIVATED', 'SIRIENT', '122.175.45.172', '2026-10-14 05:06:33'),
(109, 'admin', 'BANK_ACTIVATED', 'JKMERCHANT', '122.175.45.172', '2026-10-14 05:18:32'),
(110, 'admin', 'BANK_UPDATED', 'bank_id=4', '122.175.45.172', '2026-10-14 06:00:35'),
(111, 'admin', 'BANK_ACTIVATED', 'SIRIENT', '122.175.45.172', '2026-10-14 06:00:43'),
(112, 'admin', 'BANK_SMS_DEVICE_TOGGLE', 'id=6', '122.175.45.172', '2026-10-14 06:02:34'),
(113, 'admin', 'BANK_SMS_DEVICE_ACCOUNT', 'id=7', '122.175.45.172', '2026-10-14 06:04:37'),
(114, 'admin', 'BANK_ACTIVATED', 'BALAJICAFE', '122.175.45.172', '2026-10-14 06:05:10'),
(115, 'admin', 'BANK_UPDATED', 'bank_id=6', '122.175.45.172', '2026-10-14 06:06:38'),
(116, 'admin', 'BANK_REMOVED', 'KAVITHAENT', '122.175.45.172', '2026-10-14 06:08:40'),
(117, 'admin', 'BANK_ACTIVATED', 'SIRIENT', '122.175.45.172', '2026-10-14 06:08:49'),
(118, 'admin', 'ROUTING_APPLIED', 'AUTO', '122.175.45.172', '2026-10-14 06:09:58'),
(119, 'admin', 'ADMIN_LOGIN', '', '122.175.45.172', '2026-10-14 07:32:34'),
(120, 'admin', 'BANK_UPDATED', 'bank_id=3', '122.175.45.172', '2026-10-14 07:36:20'),
(121, 'admin', 'BANK_UPDATED', 'bank_id=2', '122.175.45.172', '2026-10-14 07:37:04'),
(122, 'admin', 'ADMIN_LOGIN', '', '122.175.45.172', '2026-10-15 07:40:40'),
(123, 'admin', 'BANK_ACTIVATED', 'JKMERCHANT', '122.175.45.172', '2026-10-15 07:41:06'),
(124, 'admin', 'ADMIN_LOGIN', '', '122.175.45.172', '2026-10-15 13:12:31'),
(125, 'admin', 'CUSTOMER_ADDED', 'CUST40350345', '122.175.45.172', '2026-10-15 13:27:32'),
(126, 'admin', 'MERCHANT_API_CREATED', 'MER0005', '122.175.45.172', '2026-10-15 13:27:32'),
(127, 'admin', 'ADMIN_LOGIN', '', '122.175.45.172', '2026-10-21 06:47:39'),
(128, 'admin', 'RAZORPAY_SETTINGS', 'failed: Key ID must look like rzp_test_xxxx or rzp_live_xxxx.', '122.175.45.172', '2026-10-21 06:48:52'),
(129, 'admin', 'RAZORPAY_SETTINGS', 'saved', '122.175.45.172', '2026-10-21 07:03:06'),
(130, 'admin', 'RAZORPAY_SETTINGS', 'saved', '122.175.45.172', '2026-10-21 07:03:12'),
(131, 'admin', 'ADMIN_LOGIN', '', '49.37.159.97', '2026-10-21 12:36:14'),
(132, 'admin', 'CUSTOMER_ADDED', 'CIS83489589845', '49.37.159.97', '2026-10-21 12:38:24'),
(133, 'admin', 'MERCHANT_API_CREATED', 'MER0006', '49.37.159.97', '2026-10-21 12:38:24'),
(134, 'admin', 'ADMIN_LOGIN', '', '49.37.159.97', '2026-10-21 13:28:48'),
(135, 'admin', 'CUSTOMER_ADDED', 'CIDF894389589893', '49.37.159.97', '2026-10-21 13:31:35'),
(136, 'admin', 'MERCHANT_API_CREATED', 'MER0007', '49.37.159.97', '2026-10-21 13:31:35'),
(137, 'admin', 'ADMIN_LOGIN', '', '103.69.28.53', '2026-10-21 17:58:16'),
(138, 'admin', 'ADMIN_LOGIN', '', '122.175.45.172', '2026-10-22 04:02:30'),
(139, 'admin', 'CUSTOMER_ADDED', 'CIK9392848928934', '122.175.45.172', '2026-10-22 05:06:58'),
(140, 'admin', 'MERCHANT_API_CREATED', 'MER0008', '122.175.45.172', '2026-10-22 05:06:58'),
(141, 'admin', 'CUSTOMER_ADDED', 'CIAS9023498934', '122.175.45.172', '2026-10-22 05:26:45'),
(142, 'admin', 'MERCHANT_API_CREATED', 'MER0009', '122.175.45.172', '2026-10-22 05:26:45'),
(143, 'admin', 'ADMIN_LOGIN', '', '122.175.45.172', '2026-10-22 07:26:15'),
(144, 'admin', 'CUSTOMER_ADDED', 'CGH4345345345', '122.175.45.172', '2026-10-22 07:28:32'),
(145, 'admin', 'MERCHANT_API_CREATED', 'MER0010', '122.175.45.172', '2026-10-22 07:28:32'),
(146, 'admin', 'ADMIN_LOGIN', '', '122.175.45.172', '2026-10-22 10:17:28'),
(147, 'admin', 'MERCHANT_API_CREATED', 'MER0011', '122.175.45.172', '2026-10-22 10:18:57'),
(148, 'admin', 'ADMIN_LOGIN', '', '122.175.45.172', '2026-10-22 13:01:58'),
(149, 'admin', 'ADMIN_LOGIN', '', '103.69.28.53', '2026-10-22 16:43:47'),
(150, 'admin', 'ADMIN_LOGIN', '', '122.175.45.172', '2026-10-23 03:14:47'),
(151, 'admin', 'MERCHANT_API_CREATED', 'MER0012', '122.175.45.172', '2026-10-23 03:15:24'),
(152, 'admin', 'MERCHANT_API_CREATED', 'MER0013', '122.175.45.172', '2026-10-23 03:22:31'),
(153, 'admin', 'MERCHANT_API_CREATED', 'MER0014', '122.175.45.172', '2026-10-23 03:27:21'),
(154, 'admin', 'RAZORPAY_SETTINGS', 'saved', '122.175.45.172', '2026-10-23 03:57:04'),
(155, 'admin', 'MERCHANT_API_CREATED', 'MER0015', '122.175.45.172', '2026-10-23 04:01:10'),
(156, 'admin', 'ADMIN_LOGIN', '', '122.175.45.172', '2026-10-23 05:14:08'),
(157, 'admin', 'MERCHANT_API_CREATED', 'MER0016', '122.175.45.172', '2026-10-23 05:15:59'),
(158, 'admin', 'ADMIN_LOGIN', '', '122.175.45.172', '2026-10-23 06:29:45'),
(159, 'admin', 'ADMIN_LOGIN', '', '103.69.28.53', '2026-10-23 10:52:00'),
(160, 'admin', 'RAZORPAY_SETTINGS', 'failed: Key ID must look like rzp_test_xxxx or rzp_live_xxxx.', '103.69.28.53', '2026-10-23 10:52:42'),
(161, 'admin', 'RAZORPAY_SETTINGS', 'failed: Test mode requires a rzp_test_ Key ID.', '103.69.28.53', '2026-10-23 10:52:53'),
(162, 'admin', 'ADMIN_LOGIN', '', '122.175.45.172', '2026-10-26 10:12:04'),
(163, 'admin', 'BANK_ACTIVATED', 'KKKENT', '122.175.45.172', '2026-10-26 10:16:37'),
(164, 'admin', 'BANK_ACTIVATED', 'BALAJICAFE', '122.175.45.172', '2026-10-26 10:17:27'),
(165, 'admin', 'BANK_ACTIVATED', 'JKMERCHANT', '122.175.45.172', '2026-10-26 10:25:49'),
(166, 'admin', 'BANK_ACTIVATED', 'KKKENT', '122.175.45.172', '2026-10-26 10:35:38'),
(167, 'admin', 'ADMIN_LOGIN', '', '122.175.45.172', '2026-10-26 11:01:26'),
(168, 'admin', 'BANK_SMS_DEVICE_TOGGLE', 'id=7', '122.175.45.172', '2026-10-26 11:17:02'),
(169, 'admin', 'BANK_SMS_DEVICE_TOGGLE', 'id=2', '122.175.45.172', '2026-10-26 11:17:11'),
(170, 'admin', 'BANK_SMS_DEVICE_TOGGLE', 'id=8', '122.175.45.172', '2026-10-26 11:25:03'),
(171, 'admin', 'BANK_SMS_DEVICE_TOGGLE', 'id=8', '122.175.45.172', '2026-10-26 11:25:11'),
(172, 'admin', 'BANK_SMS_DEVICE_TOGGLE', 'id=8', '122.175.45.172', '2026-10-26 11:25:17'),
(173, 'admin', 'BANK_SMS_DEVICE', 'YPE8C0AE25', '122.175.45.172', '2026-10-26 11:25:44'),
(174, 'admin', 'BANK_SMS_DEVICE_TOGGLE', 'id=8', '122.175.45.172', '2026-10-26 11:28:25'),
(175, 'admin', 'BANK_ACTIVATED', 'JKMERCHANT', '122.175.45.172', '2026-10-26 11:32:26'),
(176, 'admin', 'BANK_SMS_DEVICE_TOGGLE', 'id=10', '122.175.45.172', '2026-10-26 11:57:26'),
(177, 'admin', 'BANK_SMS_DEVICE', 'YP678BBA3D', '122.175.45.172', '2026-10-26 11:58:09'),
(178, 'admin', 'BANK_SMS_DEVICE', 'YP79A774B6', '122.175.45.172', '2026-10-26 12:08:46'),
(179, 'admin', 'BANK_ACTIVATED', 'KKKENT', '122.175.45.172', '2026-10-26 12:18:25'),
(180, 'admin', 'BANK_ACTIVATED', 'JKMERCHANT', '122.175.45.172', '2026-10-26 12:23:16'),
(181, 'admin', 'ADMIN_LOGIN', '', '103.69.28.53', '2026-10-28 09:48:59'),
(182, 'admin', 'CUSTOMER_ADDED', 'CCC23423423434', '103.69.28.53', '2026-10-28 10:01:37'),
(183, 'admin', 'MERCHANT_API_CREATED', 'MER0017', '103.69.28.53', '2026-10-28 10:01:37'),
(184, 'admin', 'ADMIN_LOGIN', '', '122.175.45.172', '2026-10-28 11:27:37'),
(185, 'admin', 'ADMIN_LOGIN', '', '103.69.28.53', '2026-10-28 11:29:16'),
(186, 'admin', 'CUSTOMER_ADDED', 'CUS8374578435784', '103.69.28.53', '2026-10-28 11:47:36'),
(187, 'admin', 'MERCHANT_API_CREATED', 'MER0018', '103.69.28.53', '2026-10-28 11:47:36'),
(188, 'admin', 'ADMIN_LOGIN', '', '122.175.45.172', '2026-10-28 12:35:39'),
(189, 'admin', 'ADMIN_LOGIN', '', '103.69.28.53', '2026-10-28 12:44:18'),
(190, 'admin', 'ADMIN_LOGIN', '', '127.0.0.1', '2026-10-29 04:24:14'),
(191, 'admin', 'ADMIN_LOGIN', '', '127.0.0.1', '2026-10-29 05:56:39'),
(192, 'admin', 'CUSTOMER_ADDED', 'CIDH89348959', '127.0.0.1', '2026-10-29 05:57:50'),
(193, 'admin', 'MERCHANT_API_CREATED', 'MER0019', '127.0.0.1', '2026-10-29 05:57:50'),
(194, 'admin', 'ADMIN_LOGIN', '', '127.0.0.1', '2026-10-29 09:57:18'),
(195, 'admin', 'CUSTOMER_ADDED', 'CIDRAM', '127.0.0.1', '2026-10-29 10:01:33'),
(196, 'admin', 'MERCHANT_API_CREATED', 'MER0020', '127.0.0.1', '2026-10-29 10:01:33'),
(197, 'admin', 'ADMIN_LOGIN', '', '127.0.0.1', '2026-10-29 10:12:27'),
(198, 'admin', 'ADMIN_LOGIN', '', '127.0.0.1', '2026-10-29 12:46:01'),
(199, 'admin', 'ADMIN_LOGIN', '', '127.0.0.1', '2026-10-29 12:53:00'),
(200, 'admin', 'ADMIN_LOGIN', '', '127.0.0.1', '2026-10-30 05:38:54'),
(201, 'admin', 'SUPER_ADMIN_LOGIN', '', '127.0.0.1', '2026-10-30 07:34:42'),
(202, 'admin', 'WITHDRAWAL_REQUEST_PROCESSING', '2', '127.0.0.1', '2026-10-30 07:38:56'),
(203, 'admin', 'WITHDRAWAL_REQUEST_PAID', '2', '127.0.0.1', '2026-10-30 07:39:44'),
(204, 'admin', 'WITHDRAWAL_REQUEST_PROCESSING', '3', '127.0.0.1', '2026-10-30 07:49:32'),
(205, 'admin', 'WITHDRAWAL_REQUEST_PAID', '3', '127.0.0.1', '2026-10-30 07:51:52'),
(206, 'admin', 'ADMIN_LOGIN', '', '127.0.0.1', '2026-10-30 10:33:17'),
(207, 'admin', 'SUPER_ADMIN_LOGIN', '', '127.0.0.1', '2026-10-30 10:59:58'),
(208, 'admin', 'ADMIN_LOGIN', '', '127.0.0.1', '2026-10-31 03:25:35'),
(209, 'admin', 'ADMIN_LOGIN', '', '127.0.0.1', '2026-10-31 03:27:11'),
(210, 'admin', 'ADMIN_LOGIN', '', '127.0.0.1', '2026-10-31 06:19:20'),
(211, 'admin', 'SUPER_ADMIN_LOGIN', '', '127.0.0.1', '2026-10-31 06:26:23'),
(212, 'admin', 'ADMIN_LOGIN', '', '127.0.0.1', '2026-10-31 07:14:20'),
(213, 'admin', 'ADMIN_LOGIN', '', '127.0.0.1', '2026-10-31 07:35:06'),
(214, 'admin', 'WITHDRAWAL_ADMIN_APPROVED', '9', '127.0.0.1', '2026-10-31 07:36:04'),
(215, 'admin', 'SUPER_ADMIN_LOGIN', '', '127.0.0.1', '2026-10-31 07:37:54'),
(216, 'admin', 'WITHDRAWAL_SUPER_APPROVED', '9', '127.0.0.1', '2026-10-31 07:39:17'),
(217, 'admin', 'WITHDRAWAL_SUPER_COMPLETED', '9', '127.0.0.1', '2026-10-31 07:45:04'),
(218, 'admin', 'ADMIN_LOGIN', '', '127.0.0.1', '2026-10-31 11:16:01'),
(219, 'admin', 'ADMIN_LOGIN', '', '127.0.0.1', '2026-10-31 14:16:40'),
(220, 'admin', 'ADMIN_LOGIN', '', '122.175.45.172', '2026-10-31 14:45:51'),
(221, 'admin', 'ADMIN_LOGIN', '', '122.175.45.172', '2026-10-31 14:53:30'),
(222, 'admin', 'ADMIN_LOGIN', '', '122.175.45.172', '2026-10-31 15:21:00'),
(223, 'admin', 'ADMIN_LOGIN', '', '122.175.45.172', '2026-10-31 15:27:12');

-- --------------------------------------------------------

--
-- Table structure for table `auth_rate_limits`
--

CREATE TABLE `auth_rate_limits` (
  `rate_key` varchar(160) COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` int NOT NULL DEFAULT '0',
  `window_started_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `blocked_until` datetime DEFAULT NULL,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `auth_rate_limits`
--

INSERT INTO `auth_rate_limits` (`rate_key`, `attempts`, `window_started_at`, `blocked_until`, `updated_at`) VALUES
('customer-portal-login:3bf8db1892606f41f4446db38529bc46afda42b67f4f41f905a4b01fe72865d1', 1, '2026-10-15 13:08:51', NULL, '2026-10-15 13:08:51'),
('customer-portal-login:57abc12c3354810c4293a0c0c2a89ae1b6cd6d0291a03c2956313f38ea0fe54d', 1, '2026-10-11 15:22:37', NULL, '2026-10-11 15:22:37'),
('customer-portal-login:64ba04a1421a8ae05763087e1f1f282224535a4f7e55f02c86997617bda831c4', 1, '2026-10-12 09:02:40', NULL, '2026-10-12 09:02:40'),
('customer-portal-login:963e6b3b4ac675a28dc5736cbdf5277f18fe782b256f13f2bea7580e8b8688b1', 1, '2026-10-31 03:24:09', NULL, '2026-10-31 03:24:09'),
('customer-portal-login:d6b558d51cc2678646a74b2c0eafb67b1320ed63df7bef5df607f4159325d0cd', 1, '2026-10-15 13:08:11', NULL, '2026-10-15 13:08:11'),
('customer-portal-login:ea06d693a2fcedeaac70d392b77a917ecc76b8bc21ee873926ddeaae4fc1c05e', 1, '2026-10-31 03:26:00', NULL, '2026-10-31 03:26:00');

-- --------------------------------------------------------

--
-- Table structure for table `bank_profiles`
--

CREATE TABLE `bank_profiles` (
  `id` bigint UNSIGNED NOT NULL,
  `code` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL,
  `bank_name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `label` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `vpa` varchar(180) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payee_name` varchar(220) COLLATE utf8mb4_unicode_ci NOT NULL,
  `currency` varchar(8) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'INR',
  `qr_payload` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `qr_params_json` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `qr_image_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `enabled` tinyint(1) NOT NULL DEFAULT '1',
  `route_enabled` tinyint(1) NOT NULL DEFAULT '0',
  `sms_device_row_id` bigint UNSIGNED DEFAULT NULL,
  `route_account_last4` char(4) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `last_assigned_at` datetime DEFAULT NULL,
  `rotation_order` int NOT NULL DEFAULT '1',
  `rotation_minutes` int NOT NULL DEFAULT '30',
  `signed_qr` tinyint(1) NOT NULL DEFAULT '0',
  `webhook_secret` varchar(96) COLLATE utf8mb4_unicode_ci NOT NULL,
  `mcc` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `provider_name` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `provider_base_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `create_order_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `refund_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `api_key_encrypted` text COLLATE utf8mb4_unicode_ci,
  `api_secret_encrypted` text COLLATE utf8mb4_unicode_ci,
  `reference_field` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'reference',
  `status_field` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'status',
  `amount_field` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'amount',
  `txn_id_field` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'upi_txn_id',
  `rrn_field` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'rrn',
  `payer_vpa_field` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'payer_vpa',
  `success_values` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'SUCCESS,SUCCESSFUL,PAID,COMPLETED',
  `failed_values` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'FAILED,FAILURE,DECLINED,REVERSED',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `bank_profiles`
--

INSERT INTO `bank_profiles` (`id`, `code`, `bank_name`, `label`, `vpa`, `payee_name`, `currency`, `qr_payload`, `qr_params_json`, `qr_image_path`, `enabled`, `route_enabled`, `sms_device_row_id`, `route_account_last4`, `last_assigned_at`, `rotation_order`, `rotation_minutes`, `signed_qr`, `webhook_secret`, `mcc`, `provider_name`, `provider_base_url`, `create_order_path`, `status_path`, `refund_path`, `api_key_encrypted`, `api_secret_encrypted`, `reference_field`, `status_field`, `amount_field`, `txn_id_field`, `rrn_field`, `payer_vpa_field`, `success_values`, `failed_values`, `created_at`) VALUES
(2, 'JKMERCHANT', 'J K MERCHANT', 'J K MERCHANT', 'msgreenrisingagrilimited.eazypay@icici', 'msgreenrisingagrilimited.eazypay@icici', 'INR', 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=&tr=EZYS9640941904&cu=INR&mc=1520', '{\"pa\":\"msgreenrisingagrilimited.eazypay@icici\",\"pn\":\"\",\"tr\":\"EZYS9640941904\",\"cu\":\"INR\",\"mc\":\"1520\"}', 'storage/bank_qr/JKMERCHANT_20261014073704_af088428.jpg', 1, 0, NULL, NULL, NULL, 1, 30, 0, 'ca4998c4b06258a06dbab2655fbaf602cf8d7d590df55c53', '1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'reference', 'status', 'amount', 'upi_txn_id', 'rrn', 'payer_vpa', 'SUCCESS,SUCCESSFUL,PAID,COMPLETED', 'FAILED,FAILURE,DECLINED,REVERSED', '2026-09-29 03:37:35'),
(3, 'KKKENT', 'K K K ENTERPRISES', 'K K K ENTERPRISES', 'msgreenrisingagrilimited.eazypay@icici', 'msgreenrisingagrilimited.eazypay@icici', 'INR', 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=&tr=EZYS9640943427&cu=INR&mc=1520', '{\"pa\":\"msgreenrisingagrilimited.eazypay@icici\",\"pn\":\"\",\"tr\":\"EZYS9640943427\",\"cu\":\"INR\",\"mc\":\"1520\"}', 'storage/bank_qr/KKKENT_20261014073620_b41daf0e.jpg', 1, 0, NULL, NULL, NULL, 2, 30, 0, '48e9871b9b0ed22eabdd11d50b2021b4d3f2f0cae95599a5', '1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'reference', 'status', 'amount', 'upi_txn_id', 'rrn', 'payer_vpa', 'SUCCESS,SUCCESSFUL,PAID,COMPLETED', 'FAILED,FAILURE,DECLINED,REVERSED', '2026-09-29 03:37:35'),
(4, 'SIRIENT', 'SIRI ENTERPRISES', '', 'msgreenrisingagrilimited.eazypay@icici', 'msgreenrisingagrilimited.eazypay@icici', 'INR', 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=&tr=EZYS8185068451&cu=INR&mc=1520', '{\"pa\":\"msgreenrisingagrilimited.eazypay@icici\",\"pn\":\"\",\"tr\":\"EZYS8185068451\",\"cu\":\"INR\",\"mc\":\"1520\"}', 'storage/bank_qr/SIRIENT_20261014060035_1288ba50.jpeg', 1, 0, NULL, NULL, NULL, 3, 30, 0, '7f838793e936ba64a94300c6bc55cc22cec6d1dcaad01279', '1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'reference', 'status', 'amount', 'upi_txn_id', 'rrn', 'payer_vpa', 'SUCCESS,SUCCESSFUL,PAID,COMPLETED', 'FAILED,FAILURE,DECLINED,REVERSED', '2026-10-10 10:57:04'),
(6, 'BALAJICAFE', 'BALAJI CAFE', '', 'msgreenrisingagrilimited.eazypay@icici', 'msgreenrisingagrilimited.eazypay@icici', 'INR', 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=&tr=EZYS7815867452&cu=INR&mc=1520', '{\"pa\":\"msgreenrisingagrilimited.eazypay@icici\",\"pn\":\"\",\"tr\":\"EZYS7815867452\",\"cu\":\"INR\",\"mc\":\"1520\"}', 'storage/bank_qr/BALAJICAFE_20261014060638_b0042b04.jpeg', 1, 0, NULL, NULL, NULL, 1, 30, 0, 'cabfe94558f9191cd6887220295e634d34499994ba6d8aa0', '1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'reference', 'status', 'amount', 'upi_txn_id', 'rrn', 'payer_vpa', 'SUCCESS,SUCCESSFUL,PAID,COMPLETED', 'FAILED,FAILURE,DECLINED,REVERSED', '2026-10-10 10:57:05');

-- --------------------------------------------------------

--
-- Table structure for table `bank_receiving_accounts`
--

CREATE TABLE `bank_receiving_accounts` (
  `id` bigint UNSIGNED NOT NULL,
  `account_key` varchar(64) COLLATE utf8mb4_general_ci NOT NULL,
  `bank_name` varchar(20) COLLATE utf8mb4_general_ci NOT NULL,
  `account_label` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `account_last4` char(4) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `upi_id` varchar(120) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `payee_name` varchar(120) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `qr_image_url` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `sort_order` int NOT NULL DEFAULT '100',
  `active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `bank_receiving_accounts`
--

INSERT INTO `bank_receiving_accounts` (`id`, `account_key`, `bank_name`, `account_label`, `account_last4`, `upi_id`, `payee_name`, `qr_image_url`, `sort_order`, `active`, `created_at`) VALUES
(1, 'JKMERCHANT', 'ICICI', 'msgreenrisingagrilimited.eazypay@icici', NULL, 'msgreenrisingagrilimited.eazypay@icici', 'msgreenrisingagrilimited.eazypay@icici', NULL, 1, 1, '2026-09-29 12:23:23'),
(2, 'KKKENT', 'ICICI', 'msgreenrisingagrilimited.eazypay@icici', NULL, 'msgreenrisingagrilimited.eazypay@icici', 'msgreenrisingagrilimited.eazypay@icici', NULL, 2, 1, '2026-09-29 12:23:23'),
(3, 'SIRIENT', 'ICICI', 'msgreenrisingagrilimited.eazypay@icici', NULL, 'msgreenrisingagrilimited.eazypay@icici', 'msgreenrisingagrilimited.eazypay@icici', NULL, 3, 1, '2026-10-10 12:32:52'),
(4, 'KAVITHAENT', 'ICICI', 'KAVITHA ENTERPRISES', NULL, 'msgreenrisingagrilimited.eazypay@icici', 'KAVITHA ENTERPRISES', NULL, 4, 1, '2026-10-10 12:32:52'),
(5, 'BALAJICAFE', 'ICICI', 'msgreenrisingagrilimited.eazypay@icici', NULL, 'msgreenrisingagrilimited.eazypay@icici', 'msgreenrisingagrilimited.eazypay@icici', NULL, 5, 1, '2026-10-10 12:32:52');

-- --------------------------------------------------------

--
-- Table structure for table `bank_sms_devices`
--

CREATE TABLE `bank_sms_devices` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `device_id` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `secret_encrypted` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `bank_code` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL,
  `account_last4` char(4) COLLATE utf8mb4_unicode_ci NOT NULL,
  `active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  `last_seen_at` datetime DEFAULT NULL,
  `source_type` varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'LEGACY',
  `heartbeat_required` tinyint(1) NOT NULL DEFAULT '0',
  `last_heartbeat_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `bank_sms_devices`
--

INSERT INTO `bank_sms_devices` (`id`, `name`, `device_id`, `secret_encrypted`, `bank_code`, `account_last4`, `active`, `created_at`, `updated_at`, `last_seen_at`, `source_type`, `heartbeat_required`, `last_heartbeat_at`) VALUES
(10, 'Office parser', 'YEEDI-EF427D43', 'UjoI8+ocvx12bAdeHT2bY4pw2JOgvoVByc8Ci0UjGbcRVRHF3SUuJ3O8k0lmNt0LJbHO3qqilaVQaH5Al7gyXYFYRbprpX4ILx3yBhLkRQXiTzuXjAcCWaB/JEk=', 'JKMERCHANT', '4270', 1, '2026-10-26 11:54:13', '2026-10-26 11:57:26', NULL, 'LEGACY', 0, NULL),
(11, '9640941904', 'YP678BBA3D', 'HoV76Iohh7TuF8Ulwrd5DpHDwxeENPFuks/PU/NOsY6O0s5t4twX+v/J/1Mk+GuTaHMTYJyDY6FMnZ9/Lvte+c3903/fXpKv0tDMUQ==', 'JKMERCHANT', '4270', 1, '2026-10-26 11:58:09', '2026-10-28 11:17:05', '2026-10-28 11:17:05', 'LEGACY', 0, NULL),
(12, '9640943427', 'YP79A774B6', 'SP3lZEipD7/3nMNyOZReY/bvesedEs5/C1LSHBDPYuFSMZAMAw7Jl9G89QI8gUolQgVE9rjsEof341912ps85UK9lxD+zE5EaxdwsA==', 'KKKENT', '4270', 1, '2026-10-26 12:08:46', '2026-10-26 12:08:46', NULL, 'LEGACY', 0, NULL),
(13, 'Office parser', 'YEEDI-07E65055', 'LsKG9/Ei+WjF7iM2Hyr0pG540kRB+ZU5CH3KeSdbZBd6l3p6l7wXKL5jJW7rmAENbI3RvoAp81d2dAeRvce/8hKaMywNom50HAXQYcMcNQnvwEUiTrLsYaINHcQ=', 'JKMERCHANT', '4270', 1, '2026-10-31 14:18:35', '2026-10-31 14:46:14', NULL, 'LEGACY', 0, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `bank_sms_device_accounts`
--

CREATE TABLE `bank_sms_device_accounts` (
  `id` bigint UNSIGNED NOT NULL,
  `device_row_id` bigint UNSIGNED NOT NULL,
  `bank_code` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL,
  `account_last4` char(4) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `bank_sms_device_accounts`
--

INSERT INTO `bank_sms_device_accounts` (`id`, `device_row_id`, `bank_code`, `account_last4`, `created_at`) VALUES
(1, 7, 'BALAJICAFE', '4270', '2026-10-14 06:04:37');

-- --------------------------------------------------------

--
-- Table structure for table `bank_sms_events`
--

CREATE TABLE `bank_sms_events` (
  `id` bigint UNSIGNED NOT NULL,
  `event_id` char(64) COLLATE utf8mb4_general_ci NOT NULL,
  `device_id` varchar(64) COLLATE utf8mb4_general_ci NOT NULL,
  `receiving_account_id` bigint UNSIGNED DEFAULT NULL,
  `bank_name` varchar(20) COLLATE utf8mb4_general_ci NOT NULL,
  `amount` decimal(14,2) NOT NULL,
  `reference_no` varchar(35) COLLATE utf8mb4_general_ci NOT NULL,
  `account_last4` char(4) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `sender_id` varchar(80) COLLATE utf8mb4_general_ci NOT NULL,
  `received_at` datetime NOT NULL,
  `match_state` enum('UNMATCHED','MATCHED','AMBIGUOUS') COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'UNMATCHED',
  `matched_payment_id` bigint UNSIGNED DEFAULT NULL,
  `matched_at` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `bank_sms_match_attempts`
--

CREATE TABLE `bank_sms_match_attempts` (
  `id` bigint UNSIGNED NOT NULL,
  `event_id` bigint UNSIGNED NOT NULL,
  `transaction_id` bigint UNSIGNED DEFAULT NULL,
  `match_result` enum('MATCH','NO_MATCH','AMBIGUOUS','REJECTED') COLLATE utf8mb4_unicode_ci NOT NULL,
  `match_reason` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `bank_sms_nonces`
--

CREATE TABLE `bank_sms_nonces` (
  `nonce` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `bank_sms_nonces`
--

INSERT INTO `bank_sms_nonces` (`nonce`, `created_at`) VALUES
('0415d36b118544b19a857b010a1a2bf8', '2026-10-28 01:55:04'),
('0ddf44b25f2d47cb926409597f55224d', '2026-10-28 06:51:55'),
('3c67fba910b246fa847ddc069bef5fa1', '2026-10-28 08:30:47'),
('9aa7ce8c5d13428ab4767329a39448d9', '2026-10-27 23:29:55'),
('c2bce5371f9b4f0295fb4bfd815cef2d', '2026-10-28 11:17:05'),
('dfc00e0fe07e4bcda2e51a5d38abe3db', '2026-10-27 14:34:26'),
('e8f83e9c14f74c9f8e008722973feed2', '2026-10-28 06:51:55'),
('f3d2595f4f7249a593f0ce3414fe6dec', '2026-10-27 14:08:58');

-- --------------------------------------------------------

--
-- Table structure for table `billing_settings`
--

CREATE TABLE `billing_settings` (
  `id` tinyint UNSIGNED NOT NULL,
  `legal_name` varchar(220) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `gstin` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `registered_state_code` varchar(2) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `gst_rate` decimal(8,3) NOT NULL DEFAULT '18.000',
  `gst_summary_email` varchar(180) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `accounts_email` varchar(180) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fee_invoice_prefix` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'YDFEE',
  `duplicate_scan_minutes` int NOT NULL DEFAULT '10',
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `billing_settings`
--

INSERT INTO `billing_settings` (`id`, `legal_name`, `gstin`, `registered_state_code`, `gst_rate`, `gst_summary_email`, `accounts_email`, `fee_invoice_prefix`, `duplicate_scan_minutes`, `updated_at`) VALUES
(1, 'YEEDI PAYMENT SOLUTIONS LIMITED', NULL, NULL, 18.000, 'admin@yeedipay.local', 'admin@yeedipay.local', 'YDFEE', 10, '2026-09-28 11:02:55');

-- --------------------------------------------------------

--
-- Table structure for table `client_api_keys`
--

CREATE TABLE `client_api_keys` (
  `id` bigint UNSIGNED NOT NULL,
  `key_id` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL,
  `secret_hash` char(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `client_name` varchar(160) COLLATE utf8mb4_unicode_ci NOT NULL,
  `customer_code` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL,
  `enabled` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` datetime NOT NULL,
  `last_used_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `client_api_keys`
--

INSERT INTO `client_api_keys` (`id`, `key_id`, `secret_hash`, `client_name`, `customer_code`, `enabled`, `created_at`, `last_used_at`) VALUES
(1, 'ck_ee6d4b687357', '3fc16218bd8ebb44162395bb5c2147f395851d98250c870c283ff9b63bd644df', 'CUST0003 Integration Client', 'CUST0003', 1, '2026-10-29 05:23:39', '2026-10-29 06:00:16');

-- --------------------------------------------------------

--
-- Table structure for table `client_payment_requests`
--

CREATE TABLE `client_payment_requests` (
  `id` bigint UNSIGNED NOT NULL,
  `api_key_id` bigint UNSIGNED NOT NULL,
  `order_id` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `transaction_reference` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `amount` decimal(14,2) NOT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `client_payment_requests`
--

INSERT INTO `client_payment_requests` (`id`, `api_key_id`, `order_id`, `transaction_reference`, `amount`, `created_at`) VALUES
(1, 1, 'TEST-POSTMAN-001', 'YDPT0003JKM1029060016FDE56D', 100.00, '2026-10-29 06:00:16');

-- --------------------------------------------------------

--
-- Table structure for table `customers`
--

CREATE TABLE `customers` (
  `id` bigint UNSIGNED NOT NULL,
  `code` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(180) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(24) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(180) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT '1',
  `per_txn_limit` decimal(14,2) DEFAULT NULL,
  `daily_limit` decimal(14,2) DEFAULT NULL,
  `weekly_limit` decimal(14,2) DEFAULT NULL,
  `monthly_limit` decimal(14,2) DEFAULT NULL,
  `daily_txn_count_limit` int DEFAULT NULL,
  `max_pending_attempts` int NOT NULL DEFAULT '5',
  `service_activated` tinyint(1) NOT NULL DEFAULT '0',
  `service_activated_at` datetime DEFAULT NULL,
  `account_number` varchar(24) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `legal_name` varchar(180) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pan` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `gst` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `plan` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT 'starter',
  `subscription_ends` datetime DEFAULT NULL,
  `admin_name` varchar(180) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `password_hash` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fixed_fee` decimal(14,2) DEFAULT NULL,
  `pct_fee` decimal(8,3) DEFAULT NULL,
  `setup_fee` decimal(14,2) DEFAULT NULL,
  `merchant_qr_fee` decimal(14,2) DEFAULT NULL,
  `min_txn_limit` decimal(14,2) DEFAULT NULL,
  `service_callback_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `login_id` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `customers`
--

INSERT INTO `customers` (`id`, `code`, `name`, `phone`, `email`, `active`, `per_txn_limit`, `daily_limit`, `weekly_limit`, `monthly_limit`, `daily_txn_count_limit`, `max_pending_attempts`, `service_activated`, `service_activated_at`, `account_number`, `legal_name`, `pan`, `gst`, `plan`, `subscription_ends`, `admin_name`, `password_hash`, `fixed_fee`, `pct_fee`, `setup_fee`, `merchant_qr_fee`, `min_txn_limit`, `service_callback_url`, `created_at`, `login_id`) VALUES
(1, 'CUST0001', 'Demo Customer', '9876543210', NULL, 1, NULL, NULL, NULL, NULL, NULL, 5, 1, '2026-09-29 03:23:59', 'YD000105283020', NULL, NULL, NULL, 'starter', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-09-29 03:23:59', NULL),
(2, 'YD89328933234', 'Basireddy Karthik', '9398907446', NULL, 1, 10000.00, 1000.00, 500.00, 1000.00, NULL, 5, 1, '2026-09-30 10:27:42', 'YD000222026450', NULL, NULL, NULL, 'starter', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-09-29 03:42:46', NULL),
(3, 'CUST0003', 'Suresh Sir', '7672006760', NULL, 1, 10000.00, 500.00, 1000.00, 2000.00, NULL, 5, 1, '2026-09-30 14:17:58', 'YD000359841094', NULL, NULL, NULL, 'starter', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-09-30 10:31:14', NULL),
(4, 'C299392', 'mamiya', '7074983322', NULL, 1, 100.00, 200.00, 1000.00, 5000.00, NULL, 5, 1, '2026-10-22 05:09:33', NULL, NULL, NULL, NULL, 'starter', NULL, NULL, '$2y$10$KaOABeDHlwScEINjCbfgruzepH4IRz6KY8xWNlxUv0VdnzeAl6OXe', NULL, NULL, NULL, NULL, NULL, NULL, '2026-10-10 09:29:45', 'xenotgamingy@gmail.com'),
(5, 'CUST0010', 'Super Chefs', '8907448484', NULL, 1, 100.00, 1000.00, 2000.00, 5000.00, NULL, 5, 1, '2026-10-11 15:26:35', 'YD000562873371', NULL, NULL, NULL, 'starter', NULL, NULL, '$2y$10$BKqbSCgvOZ8H.Ikp8I4S/eWmX1a1dGb3rgwI85XFu/PeCJUrTcozK', NULL, NULL, NULL, NULL, NULL, NULL, '2026-10-10 09:51:43', 'mnb@gmail.com'),
(6, 'CI994834828343', 'K K V S TRADERS', '+37253191919', 'tests@gmail.com', 1, 100000.00, 518000.00, NULL, NULL, 158, 5, 1, '2026-10-12 11:33:58', 'YD000633320601', NULL, NULL, NULL, 'starter', NULL, NULL, '$2y$10$2DTSle50DNz7i0F1VN7sU.0Q0xEUDT52Dv.u8tCMBEIWGpNoyhmY6', NULL, NULL, NULL, NULL, NULL, NULL, '2026-10-11 10:15:27', 'Kkvstriders@gmail.com'),
(7, 'CI009988887', 'Uncle test', '1234945944', NULL, 1, 5000.00, 1000.00, 500.00, 50000.00, NULL, 5, 1, '2026-10-13 11:17:37', 'YD000739742914', NULL, NULL, NULL, 'starter', NULL, NULL, '$2y$10$34yFjQRMb9SYWaRaZgPh7eB9ufI/h53szr10HQXpI9TjwVBgtkVfq', NULL, NULL, NULL, NULL, NULL, NULL, '2026-10-13 11:01:50', 'abc@gmail.com'),
(8, 'CUST40350345', 'uncle test 2', '8074935522', NULL, 1, 100000.00, 1000.00, 1000.00, NULL, NULL, 5, 1, '2026-10-15 13:45:02', 'YD000841487947', NULL, NULL, NULL, 'starter', NULL, NULL, '$2y$10$qm/ooGfiT6UoAmEkRFPGSOgKoNmUl6LgDJGdubHsSaHZU/cNaEaty', NULL, NULL, NULL, NULL, NULL, NULL, '2026-10-15 13:27:32', 'kv@gmail.com'),
(9, 'CIS83489589845', 'uncle test 3', '1222333993', NULL, 1, 1000.00, 500.00, 100.00, 10000.00, NULL, 5, 0, NULL, NULL, NULL, NULL, NULL, 'starter', NULL, NULL, '$2y$10$sPj/H6TE5Lt3xLMc7r7U2uQlK53emUXbYNsumSy.S0G0zV4/HXx8q', NULL, NULL, NULL, NULL, NULL, NULL, '2026-10-21 12:38:24', 'ut@gmail.com'),
(10, 'CIDF894389589893', 'uncle tst 4', '9833773733', NULL, 1, 100000.00, 1000.00, 500.00, 1000.00, NULL, 5, 1, '2026-10-23 03:58:01', 'YD001037614810', NULL, NULL, NULL, 'starter', NULL, NULL, '$2y$10$nJ4POBbG8yBv0xt9BKpES.FRByldAlNK2.Fqpfgq8BYpr3SECvi1q', NULL, NULL, NULL, NULL, NULL, NULL, '2026-10-21 13:31:35', 'ut4@gmail.com'),
(11, 'CIK9392848928934', 'kakuzuSAMA', '8601445007', NULL, 1, 10000.00, 1000.00, 100.00, 5000.00, NULL, 5, 1, '2026-10-22 05:07:36', NULL, NULL, NULL, NULL, 'starter', NULL, NULL, '$2y$10$RPvAa/IGmdOFFwJI6zBAHebsCYoVz3ZOjNsg9RGdDoMLqKbCjRNPC', NULL, NULL, NULL, NULL, NULL, NULL, '2026-10-22 05:06:57', 'anand@gmail.com'),
(12, 'CIAS9023498934', 'ramsam', '2389892343', NULL, 1, 30000.00, 5000.00, 100.00, 500.00, NULL, 5, 1, '2026-10-22 05:27:23', 'YD001299060541', NULL, NULL, NULL, 'starter', NULL, NULL, '$2y$10$UtHTjLnLG5iaFP/kPq3HDO/9Y4x/jc1juah/SS1rrjH5T2VEVVgNK', NULL, NULL, NULL, NULL, NULL, NULL, '2026-10-22 05:26:45', 'sai@gmail.com'),
(13, 'CGH4345345345', 'lollGames', '2329902323', NULL, 1, 100000.00, 500.00, 100.00, 50000.00, NULL, 5, 1, '2026-10-23 06:18:14', 'YD001363290582', NULL, NULL, NULL, 'starter', NULL, NULL, '$2y$10$lOAWtTs6VQ17HPyEJBCyZ.Jz6pXF3dqBVe7654ZGkNJExGf8tIHnC', NULL, NULL, NULL, NULL, NULL, NULL, '2026-10-22 07:28:32', 'lol@gmail.com'),
(14, 'CCC23423423434', 'uncle test 10', '9288929922', NULL, 1, 100000.00, 1000.00, 5000.00, 100000.00, NULL, 5, 0, NULL, NULL, NULL, NULL, NULL, 'starter', NULL, NULL, '$2y$10$cxn9QBFqOt08lv3XHzDuAuVVsWtY/A65vsDDpEYxGftqA/aZ/PYfG', NULL, NULL, NULL, NULL, NULL, NULL, '2026-10-28 10:01:37', 'uncletest10@gmail.com'),
(15, 'CUS8374578435784', 'MAHESH KV', '7842193145', NULL, 1, 99999.00, 500000.00, 3000000.00, 2100000.00, NULL, 5, 0, NULL, NULL, NULL, NULL, NULL, 'starter', NULL, NULL, '$2y$10$ezB4nHMiwxPROnSD2bcUPOqjrKlOGFGPO6bOIotpcrqqyilw4vJDa', NULL, NULL, NULL, NULL, NULL, NULL, '2026-10-28 11:47:36', 'mahesh@gmail.com'),
(16, 'CIDH89348959', 'uncletest 13', '8934895893', 'support.cidh@example.com', 1, 100000.00, 10000.00, 50000.00, 200000.00, NULL, 5, 0, NULL, NULL, NULL, NULL, NULL, 'starter', NULL, NULL, '$2y$10$1FQEYBY7YWwBjWESPotu.ObRccNcvLhYdoVE7qWu47nCDrINoj2gm', NULL, NULL, NULL, NULL, NULL, NULL, '2026-10-29 05:57:50', 'aaa@gmail.com'),
(17, 'CIDRAM', 'bamsbam', '9834895889', 'rambam@gmail.com', 1, 983298489.00, 983459845.00, 984348593485.00, 8943859345.00, NULL, 5, 0, NULL, NULL, NULL, NULL, NULL, 'starter', NULL, NULL, '$2y$10$jpsl.gI.sRB0umh0I2ibH.SnX9TmoLSoiExV7cRx.W2w7suBIFLHe', NULL, NULL, NULL, NULL, NULL, NULL, '2026-10-29 10:01:33', 'rambam@gmail.com'),
(18, 'TESTA001', 'Test Customer A', '+91 98765 43210', 'customerA@example.com', 1, NULL, NULL, NULL, NULL, NULL, 5, 0, NULL, NULL, NULL, NULL, NULL, 'starter', NULL, NULL, '$2y$10$Ra4DQH69oR4BUWZsW3FU1O5UCbBdggWsbyOsBWlVVgrUgnsnONn/6', NULL, NULL, NULL, NULL, NULL, NULL, '2026-10-29 10:28:45', 'testa001'),
(19, 'TESTB001', 'Test Customer B', '8123456700', 'customerB@example.com', 1, NULL, NULL, NULL, NULL, NULL, 5, 0, NULL, NULL, NULL, NULL, NULL, 'starter', NULL, NULL, '$2y$10$IA5MLwhjOWH88tRpSOr92..h5G2Hm4yXrBViCKR9obfG5a5wYHzLe', NULL, NULL, NULL, NULL, NULL, NULL, '2026-10-29 10:28:45', 'testb001'),
(20, 'DEMO100K', 'Demo Wallet Customer', '9100100100', 'demo100k@example.com', 1, NULL, NULL, NULL, NULL, NULL, 5, 1, '2026-10-31 07:19:02', NULL, 'Demo Wallet Customer Pvt Ltd', NULL, NULL, 'STANDARD', NULL, 'Demo Admin', '$2y$10$VCJJOL8ysbdxYVwt/ou4W.vgUTEmkCih1xropQ0MD4RsjFFO1QSca', NULL, NULL, NULL, NULL, NULL, NULL, '2026-10-31 07:19:02', 'demo100k');

-- --------------------------------------------------------

--
-- Table structure for table `customer_otps`
--

CREATE TABLE `customer_otps` (
  `id` bigint UNSIGNED NOT NULL,
  `customer_id` bigint UNSIGNED NOT NULL,
  `otp_hash` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expires_at` datetime NOT NULL,
  `attempts` int NOT NULL DEFAULT '0',
  `consumed_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `customer_otps`
--

INSERT INTO `customer_otps` (`id`, `customer_id`, `otp_hash`, `expires_at`, `attempts`, `consumed_at`, `created_at`) VALUES
(1, 3, '$2y$10$qOL.sZuhUERlFLzf1wtwCuy3IsKlMkaNKFaBq08UddVTaV/4KoF4q', '2026-10-10 08:34:32', 0, NULL, '2026-10-10 08:29:32');

-- --------------------------------------------------------

--
-- Table structure for table `customer_withdrawal_approvals`
--

CREATE TABLE `customer_withdrawal_approvals` (
  `id` bigint UNSIGNED NOT NULL,
  `request_id` bigint UNSIGNED NOT NULL,
  `from_status` varchar(40) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `to_status` varchar(40) COLLATE utf8mb4_general_ci NOT NULL,
  `actor` varchar(190) COLLATE utf8mb4_general_ci NOT NULL,
  `remarks` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `customer_withdrawal_approvals`
--

INSERT INTO `customer_withdrawal_approvals` (`id`, `request_id`, `from_status`, `to_status`, `actor`, `remarks`, `created_at`) VALUES
(1, 6, 'PENDING_ADMIN_APPROVAL', 'ADMIN_APPROVED', 'admin', 'Looks good', '2026-10-31 06:47:20'),
(2, 6, 'ADMIN_APPROVED', 'PENDING_SUPER_ADMIN_APPROVAL', 'admin', NULL, '2026-10-31 06:47:20'),
(3, 6, 'PENDING_SUPER_ADMIN_APPROVAL', 'COMPLETED', 'superadmin', 'UTR: UTR12345678 ÔÇö Paid via NEFT', '2026-10-31 06:47:20'),
(4, 5, 'PENDING_ADMIN_APPROVAL', 'ADMIN_APPROVED', 'admin', 'ok by admin', '2026-10-31 07:07:49'),
(5, 5, 'ADMIN_APPROVED', 'PENDING_SUPER_ADMIN_APPROVAL', 'admin', NULL, '2026-10-31 07:07:49'),
(6, 5, 'PENDING_SUPER_ADMIN_APPROVAL', 'SUPER_ADMIN_APPROVED', 'superadmin', 'final ok', '2026-10-31 07:07:49'),
(7, 5, 'SUPER_ADMIN_APPROVED', 'PROCESSING', 'superadmin', NULL, '2026-10-31 07:07:49'),
(8, 5, 'PROCESSING', 'COMPLETED', 'superadmin', 'UTR: UTRXYZ999 ÔÇö NEFT done', '2026-10-31 07:07:49'),
(9, 4, 'PENDING_ADMIN_APPROVAL', 'ADMIN_APPROVED', 'admin', NULL, '2026-10-31 07:08:07'),
(10, 4, 'ADMIN_APPROVED', 'PENDING_SUPER_ADMIN_APPROVAL', 'admin', NULL, '2026-10-31 07:08:07'),
(11, 4, 'PENDING_SUPER_ADMIN_APPROVAL', 'SUPER_ADMIN_APPROVED', 'superadmin', NULL, '2026-10-31 07:08:07'),
(12, 4, 'SUPER_ADMIN_APPROVED', 'PROCESSING', 'superadmin', NULL, '2026-10-31 07:08:07'),
(13, 4, 'PROCESSING', 'PAYOUT_FAILED', 'superadmin', 'Bank rejected IFSC', '2026-10-31 07:08:07'),
(14, 7, NULL, 'PENDING_ADMIN_APPROVAL', 'CUSTOMER CGH4345345345', 'Request submitted', '2026-10-31 07:08:34'),
(15, 8, NULL, 'PENDING_ADMIN_APPROVAL', 'CUSTOMER DEMO100K', 'Request submitted', '2026-10-31 07:26:44'),
(16, 8, 'PENDING_ADMIN_APPROVAL', 'ADMIN_APPROVED', 'admin', 'ok', '2026-10-31 07:26:44'),
(17, 8, 'ADMIN_APPROVED', 'PENDING_SUPER_ADMIN_APPROVAL', 'admin', NULL, '2026-10-31 07:26:44'),
(18, 8, 'PENDING_SUPER_ADMIN_APPROVAL', 'SUPER_ADMIN_APPROVED', 'superadmin', 'final ok', '2026-10-31 07:26:44'),
(19, 8, 'SUPER_ADMIN_APPROVED', 'PROCESSING', 'superadmin', NULL, '2026-10-31 07:26:44'),
(20, 8, 'PROCESSING', 'COMPLETED', 'superadmin', 'UTR: UTRDEMO123', '2026-10-31 07:26:44'),
(21, 9, NULL, 'PENDING_ADMIN_APPROVAL', 'CUSTOMER DEMO100K', 'Request submitted', '2026-10-31 07:34:12'),
(22, 9, 'PENDING_ADMIN_APPROVAL', 'ADMIN_APPROVED', 'admin', NULL, '2026-10-31 07:36:04'),
(23, 9, 'ADMIN_APPROVED', 'PENDING_SUPER_ADMIN_APPROVAL', 'admin', NULL, '2026-10-31 07:36:04'),
(24, 9, 'PENDING_SUPER_ADMIN_APPROVAL', 'SUPER_ADMIN_APPROVED', 'admin', NULL, '2026-10-31 07:39:17'),
(25, 9, 'SUPER_ADMIN_APPROVED', 'PROCESSING', 'admin', NULL, '2026-10-31 07:39:17'),
(26, 9, 'PROCESSING', 'COMPLETED', 'admin', 'UTR: 345344534534545', '2026-10-31 07:45:04'),
(27, 10, NULL, 'PENDING_ADMIN_APPROVAL', 'CUSTOMER DEMO100K', 'Request submitted', '2026-10-31 10:31:57'),
(28, 11, NULL, 'PENDING_ADMIN_APPROVAL', 'CUSTOMER DEMO100K', 'Request submitted', '2026-10-31 10:33:01');

-- --------------------------------------------------------

--
-- Table structure for table `customer_withdrawal_ledger`
--

CREATE TABLE `customer_withdrawal_ledger` (
  `id` bigint UNSIGNED NOT NULL,
  `request_id` bigint UNSIGNED NOT NULL,
  `customer_id` bigint UNSIGNED NOT NULL,
  `entry` enum('RESERVE','RELEASE','PAYOUT') COLLATE utf8mb4_general_ci NOT NULL,
  `amount` decimal(14,2) NOT NULL,
  `available_after` decimal(14,2) NOT NULL,
  `note` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `customer_withdrawal_ledger`
--

INSERT INTO `customer_withdrawal_ledger` (`id`, `request_id`, `customer_id`, `entry`, `amount`, `available_after`, `note`, `created_at`) VALUES
(1, 5, 8, 'PAYOUT', 1.00, 0.00, 'Paid to bank. UTR: UTRXYZ999', '2026-10-31 07:07:49'),
(2, 4, 13, 'RELEASE', 50.00, 91.00, 'Amount returned ÔÇö payout failed', '2026-10-31 07:08:08'),
(3, 7, 13, 'RESERVE', 1.00, 90.00, 'Amount reserved when the request was submitted', '2026-10-31 07:08:34'),
(4, 8, 20, 'RESERVE', 25000.00, 75000.00, 'Amount reserved when the request was submitted', '2026-10-31 07:26:44'),
(5, 8, 20, 'PAYOUT', 25000.00, 75000.00, 'Paid to bank. UTR: UTRDEMO123', '2026-10-31 07:26:44'),
(6, 9, 20, 'RESERVE', 10.00, 74990.00, 'Amount reserved when the request was submitted', '2026-10-31 07:34:12'),
(7, 9, 20, 'PAYOUT', 10.00, 74990.00, 'Paid to bank. UTR: 345344534534545', '2026-10-31 07:45:04'),
(8, 10, 20, 'RESERVE', 5000.00, 69990.00, 'Amount reserved when the request was submitted', '2026-10-31 10:31:57'),
(9, 11, 20, 'RESERVE', 5000.00, 64990.00, 'Amount reserved when the request was submitted', '2026-10-31 10:33:01');

-- --------------------------------------------------------

--
-- Table structure for table `customer_withdrawal_requests`
--

CREATE TABLE `customer_withdrawal_requests` (
  `id` bigint UNSIGNED NOT NULL,
  `request_ref` varchar(40) COLLATE utf8mb4_general_ci NOT NULL,
  `customer_id` bigint UNSIGNED NOT NULL,
  `request_key` varchar(80) COLLATE utf8mb4_general_ci NOT NULL,
  `amount` decimal(14,2) NOT NULL,
  `available_before` decimal(14,2) NOT NULL,
  `company_name` varchar(190) COLLATE utf8mb4_general_ci NOT NULL,
  `account_holder_name` varchar(190) COLLATE utf8mb4_general_ci NOT NULL,
  `account_number_enc` text COLLATE utf8mb4_general_ci NOT NULL,
  `account_last4` char(4) COLLATE utf8mb4_general_ci NOT NULL,
  `bank_name` varchar(190) COLLATE utf8mb4_general_ci NOT NULL,
  `ifsc` varchar(11) COLLATE utf8mb4_general_ci NOT NULL,
  `branch_name` varchar(190) COLLATE utf8mb4_general_ci NOT NULL,
  `branch_address` varchar(500) COLLATE utf8mb4_general_ci NOT NULL,
  `account_type` enum('SAVINGS','CURRENT') COLLATE utf8mb4_general_ci NOT NULL,
  `mobile` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `email` varchar(190) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `status` enum('PENDING_ADMIN_APPROVAL','PENDING_SUPER_ADMIN_APPROVAL','PROCESSING','COMPLETED','REJECTED','PAYOUT_FAILED','REQUESTED','PAID','CANCELLED') COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'PENDING_ADMIN_APPROVAL',
  `bank_utr` varchar(120) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `admin_note` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `admin_actor` varchar(190) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `super_actor` varchar(190) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `requested_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `admin_approved_at` datetime DEFAULT NULL,
  `super_approved_at` datetime DEFAULT NULL,
  `processing_at` datetime DEFAULT NULL,
  `paid_at` datetime DEFAULT NULL,
  `rejected_at` datetime DEFAULT NULL,
  `failed_at` datetime DEFAULT NULL,
  `emailed_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `customer_withdrawal_requests`
--

INSERT INTO `customer_withdrawal_requests` (`id`, `request_ref`, `customer_id`, `request_key`, `amount`, `available_before`, `company_name`, `account_holder_name`, `account_number_enc`, `account_last4`, `bank_name`, `ifsc`, `branch_name`, `branch_address`, `account_type`, `mobile`, `email`, `status`, `bank_utr`, `admin_note`, `admin_actor`, `super_actor`, `requested_at`, `admin_approved_at`, `super_approved_at`, `processing_at`, `paid_at`, `rejected_at`, `failed_at`, `emailed_at`, `updated_at`) VALUES
(2, 'WDR202610301259317A11B224', 13, 'f3b684560ae2c0ef1c1fac425259fa2c', 50.00, 191.00, 'TEST CO', 'TEST HOLDER', 'r+1CBTb6slQQlABtx+7rJ59j9BieR1ocnCnIQEylS3+HUNqNB3jVXw==', '9012', 'ICICI', 'ICIC0001234', 'MG ROAD', 'Bangalore', 'CURRENT', '', '', 'COMPLETED', '4545645645645645', '', NULL, NULL, '2026-10-30 07:29:31', NULL, NULL, '2026-10-30 07:38:56', '2026-10-30 07:39:44', NULL, NULL, NULL, '2026-10-30 07:39:44'),
(3, 'WDR202610301319178E653D6F', 13, 'fc86d7b57f41c96235adb039307f5368', 50.00, 141.00, 'JLKC', 'TEST HOLDER', 'v7bvmgDAe2g6zNvczTq0p1QdJThFYE3heYlBgPzbXwTo3EESJyKBtA==', '9345', 'ICICI', 'ICIC0001234', 'MG road', 'Banglore', 'CURRENT', '', '', 'COMPLETED', '893489449854', '', NULL, NULL, '2026-10-30 07:49:17', NULL, NULL, '2026-10-30 07:49:32', '2026-10-30 07:51:52', NULL, NULL, NULL, '2026-10-30 07:51:52'),
(4, 'WDR202610301658366DF35B23', 13, 'e8e79a58bdb738babcc9dc408717ee7a', 50.00, 91.00, 'JLKC', 'BABAM', '5jlW9jAyNiJN6xWt3MTGl6ZJXABQH9BlEHhpLcyuddX7R/awCeiZwWI=', '3894', 'SBI', 'SBIN0005678', 'MADHA', 'MADHA', 'CURRENT', '', '', 'PAYOUT_FAILED', NULL, 'Bank rejected IFSC', 'admin', 'superadmin', '2026-10-30 11:28:36', '2026-10-31 07:08:07', '2026-10-31 07:08:07', '2026-10-31 07:08:07', NULL, NULL, '2026-10-31 07:08:07', NULL, '2026-10-31 07:08:07'),
(5, 'WDR20261031090011A4E5B5F7', 8, '61a39a75f869e904b47718e94174edf3', 1.00, 2.00, 'jvkmall', 'RAMAIYA', '8522KANKAq6Ee7bEDK1NotYUwVlqSbAJkKhBuklwMEZ6N2gkbiA+vdIfWLHymQ==', '4234', 'SBI', 'SBIN0009012', 'Madhapur', 'papapur', 'SAVINGS', '', '', 'COMPLETED', 'UTRXYZ999', 'NEFT done', 'admin', 'superadmin', '2026-10-31 03:30:11', '2026-10-31 07:07:49', '2026-10-31 07:07:49', '2026-10-31 07:07:49', '2026-10-31 07:07:49', NULL, NULL, NULL, '2026-10-31 07:07:49'),
(6, 'WDR2026103109104844CB0025', 8, '20b4e4bc66eb4d107ff07b5f0de9133c', 1.00, 1.00, 'Apka', 'sabka', 'b8M+BrjDBVF55Sx/PWuqkpe+BMASV1OHcJG7kB6FMrdx8HWHoxywmia+', '9234', 'SBI', 'SBIN0009012', 'Apkapur', 'Sabkapur', 'SAVINGS', '', '', 'COMPLETED', 'UTR12345678', 'Paid via NEFT', 'admin', 'superadmin', '2026-10-31 03:40:48', NULL, NULL, '2026-10-31 06:47:20', '2026-10-31 06:47:20', NULL, NULL, '2026-10-31 03:40:52', '2026-10-31 06:47:20'),
(7, 'WDR202610311238345F4E85E3', 13, '7205e6344e5dff1a987bd8781e1ef7c4', 1.00, 91.00, 'Test Co', 'Test Holder', 'drgzn+3UHSKTgEvglxhJ3mnFbDAUqO0qUI6qeLCPUgQaFPvC29Tltw==', '9012', 'SBI', 'SBIN0001234', 'MAIN', 'Addr', 'SAVINGS', '9100000000', 't@t.com', 'PENDING_ADMIN_APPROVAL', NULL, NULL, NULL, NULL, '2026-10-31 07:08:34', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(8, 'WDR20261031125644941451CB', 20, 'b88d82fb02c748291b1eef4a191cf33e', 25000.00, 100000.00, 'Demo Co', 'Demo Holder', '9Fj75XOq5Aj7cEuXDvSBdEmZLsnR1fzYJhfmxa7qgol2OUFha3iArQ==', '9012', 'SBI', 'SBIN0001234', 'MAIN', 'Addr', 'CURRENT', '9100100100', 'demo100k@example.com', 'COMPLETED', 'UTRDEMO123', 'final ok', 'admin', 'superadmin', '2026-10-31 07:26:44', '2026-10-31 07:26:44', '2026-10-31 07:26:44', '2026-10-31 07:26:44', '2026-10-31 07:26:44', NULL, NULL, NULL, '2026-10-31 07:26:44'),
(9, 'WDR202610311304128C42FD38', 20, '0ccfacc839d1095c1d11aa228442fd98', 10.00, 75000.00, 'KAKA', 'MAMA', 'LG1f0cjxgifD0ZRATZ/kQ54lJS8Rrd6eAVt6B99rtZJq14y1dveeQQ==', '7345', 'lala', 'SBIN0009012', 'SBI', 'BBO', 'CURRENT', '894983895', 'mba@gmail.com', 'COMPLETED', '345344534534545', NULL, 'admin', 'admin', '2026-10-31 07:34:12', '2026-10-31 07:36:04', '2026-10-31 07:39:17', '2026-10-31 07:39:17', '2026-10-31 07:45:04', NULL, NULL, '2026-10-31 07:34:17', '2026-10-31 07:45:04'),
(10, 'WDR20261031160157F6D49BE1', 20, '4e7c67fb0e376ca009a1248d4247ce52', 5000.00, 74990.00, 'T', 'T', '4W5HtpK2PdgnPCkUN6yim3WTsFxdlyRisqJthBcQffIBTQEEN0HVzQ==', '9012', 'SBI', 'SBIN0001234', 'M', 'A', 'CURRENT', '9100000000', 't@t.com', 'PENDING_ADMIN_APPROVAL', NULL, NULL, NULL, NULL, '2026-10-31 10:31:57', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(11, 'WDR2026103116030129163B91', 20, '2b5f9b271d85e3938d99b647d4dd539d', 5000.00, 69990.00, 'T', 'T', 'RmPRbzfDRBOvb32wHcWdBuau1brd9rJNmlQxLc61S+X/DsMP1efA1Q==', '9012', 'SBI', 'SBIN0001234', 'M', 'A', 'CURRENT', '9100000000', 't@t.com', 'PENDING_ADMIN_APPROVAL', NULL, NULL, NULL, NULL, '2026-10-31 10:33:01', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `email_outbox`
--

CREATE TABLE `email_outbox` (
  `id` bigint UNSIGNED NOT NULL,
  `event_key` varchar(160) COLLATE utf8mb4_unicode_ci NOT NULL,
  `recipient` varchar(180) COLLATE utf8mb4_unicode_ci NOT NULL,
  `subject` varchar(220) COLLATE utf8mb4_unicode_ci NOT NULL,
  `body` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(24) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'QUEUED',
  `last_error` text COLLATE utf8mb4_unicode_ci,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `sent_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `email_outbox`
--

INSERT INTO `email_outbox` (`id`, `event_key`, `recipient`, `subject`, `body`, `status`, `last_error`, `created_at`, `sent_at`) VALUES
(1, 'txn:189:SUCCESS:tests@gmail.com', 'tests@gmail.com', 'YEEDIPAY payment SUCCESS · YDP28343JKM101210033825044E', 'Payment SUCCESS\nReference: YDP28343JKM101210033825044E\nCustomer: K K V S TRADERS (CI994834828343)\nAmount: Rs.100.00\nBank: J K MERCHANT\n', 'SENT', '', '2026-10-12 11:33:58', '2026-10-12 11:33:58'),
(2, 'txn:205:SUCCESS:tests@gmail.com', 'tests@gmail.com', 'YEEDIPAY payment SUCCESS · YDP28343JKM1012131241AF0113', 'Payment SUCCESS\nReference: YDP28343JKM1012131241AF0113\nCustomer: K K V S TRADERS (CI994834828343)\nAmount: Rs.10.00\nBank: J K MERCHANT\n', 'SENT', '', '2026-10-12 13:13:22', '2026-10-12 13:13:22'),
(3, 'txn:213:SUCCESS:tests@gmail.com', 'tests@gmail.com', 'YEEDIPAY payment SUCCESS · YDP28343JKM101214005850CCB0', 'Payment SUCCESS\nReference: YDP28343JKM101214005850CCB0\nCustomer: K K V S TRADERS (CI994834828343)\nAmount: Rs.29.00\nBank: J K MERCHANT\n', 'SENT', '', '2026-10-12 14:01:34', '2026-10-12 14:01:35');

-- --------------------------------------------------------

--
-- Table structure for table `fee_entries`
--

CREATE TABLE `fee_entries` (
  `id` bigint UNSIGNED NOT NULL,
  `entry_date` date NOT NULL,
  `customer_id` bigint UNSIGNED DEFAULT NULL,
  `description` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `taxable_amount` decimal(14,2) NOT NULL DEFAULT '0.00',
  `gst_amount` decimal(14,2) NOT NULL DEFAULT '0.00',
  `invoice_ref` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `entry_type` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'PLATFORM_FEE',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `gsm_gateway_port_map`
--

CREATE TABLE `gsm_gateway_port_map` (
  `port_key` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL,
  `device_row_id` bigint UNSIGNED NOT NULL,
  `active` tinyint(1) NOT NULL DEFAULT '1',
  `updated_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `gst_monthly_summaries`
--

CREATE TABLE `gst_monthly_summaries` (
  `id` bigint UNSIGNED NOT NULL,
  `month_key` varchar(7) COLLATE utf8mb4_unicode_ci NOT NULL,
  `taxable_fees` decimal(14,2) NOT NULL DEFAULT '0.00',
  `output_gst` decimal(14,2) NOT NULL DEFAULT '0.00',
  `cgst` decimal(14,2) NOT NULL DEFAULT '0.00',
  `sgst` decimal(14,2) NOT NULL DEFAULT '0.00',
  `igst` decimal(14,2) NOT NULL DEFAULT '0.00',
  `fee_entry_count` int NOT NULL DEFAULT '0',
  `eligible_itc` decimal(14,2) NOT NULL DEFAULT '0.00',
  `other_adjustment` decimal(14,2) NOT NULL DEFAULT '0.00',
  `net_payable` decimal(14,2) NOT NULL DEFAULT '0.00',
  `status` varchar(24) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'GENERATED',
  `generated_at` datetime DEFAULT NULL,
  `emailed_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `gst_monthly_summaries`
--

INSERT INTO `gst_monthly_summaries` (`id`, `month_key`, `taxable_fees`, `output_gst`, `cgst`, `sgst`, `igst`, `fee_entry_count`, `eligible_itc`, `other_adjustment`, `net_payable`, `status`, `generated_at`, `emailed_at`, `created_at`, `updated_at`) VALUES
(1, '2026-10', 0.00, 0.00, 0.00, 0.00, 0.00, 0, 0.00, 0.00, 0.00, 'GENERATED', '2026-10-10 13:36:04', NULL, '2026-10-10 13:36:04', '2026-10-10 13:36:04');

-- --------------------------------------------------------

--
-- Table structure for table `incoming_sms`
--

CREATE TABLE `incoming_sms` (
  `id` bigint UNSIGNED NOT NULL,
  `device_id` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `sender` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `message_ciphertext` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `otp_ciphertext` text COLLATE utf8mb4_unicode_ci,
  `received_at` datetime NOT NULL,
  `expires_at` datetime DEFAULT NULL,
  `status` enum('RECEIVED','USED','EXPIRED','REJECTED') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'RECEIVED',
  `message_fingerprint` char(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `incoming_sms`
--

INSERT INTO `incoming_sms` (`id`, `device_id`, `sender`, `message_ciphertext`, `otp_ciphertext`, `received_at`, `expires_at`, `status`, `message_fingerprint`, `created_at`) VALUES
(1, 'SIM-GATEWAY-001', 'TEST-SENDER', 'aMlRQ/QsM/4SPSFwdEhYXi/jgojycoLtkt+5Ky8ACkeBJ99Ngj7eyqNOtyK1fYXsV0uJijB0nDEc92NIOfXTGfhu6UzIWAq/2nZM8hY=', NULL, '2026-09-08 17:14:43', '2026-09-08 17:19:43', 'EXPIRED', 'ca0894394269913cd0eb2b2e0aade93445776960cc517d9832ec2c49a8ada50b', '2026-09-08 17:14:40'),
(2, 'SIM-GATEWAY-001', '+918601445007', 'PQjR5v91DyiRkK/V9EVn+MI26oKuoL4+xjKikBFParSDlHrr+W3wgmH9', NULL, '2026-09-08 17:18:14', NULL, 'RECEIVED', '3a30499ac3a17f9ef9ff927bd327b3970956c321bbc1d5cf5192032f30309716', '2026-09-08 17:18:16'),
(3, 'SIM-GATEWAY-001', 'AD-ICICIT-S', 'Sa0ZuMZxv0T3za+HOldm7lmg2+NDPpbGH3Vpnh/K43Lh9R6mCy9C8FTV6zpA/TBlqQggZj56G+I85IuGHB1M4LqiEYxMvZL0mZLWIIcCAI//nQzEp3Ifju8DzWeHnF6m6UBVWz+rVSlYb490EsKsffddAkj0l2Q2PdklNTHFY1f/QZ1lEYDlQ+1rXM4SVC/5xmcjgBiQnpQvQ63XpWc5C3r7zQAOvk01Y3NhXw2X4PbNUJu9bSU=', NULL, '2026-09-08 17:56:06', '2026-09-08 18:01:06', 'EXPIRED', 'a2ff4b018b3935a40392bbd3656f14e8e853ece9052b19b64153381ce3c6e398', '2026-09-08 17:56:09'),
(4, 'SIM-GATEWAY-001', 'VA-FEDBNK-T', 'o+IwlHfuBE2ueJT8hyDfIzLFfYGMlwUylu3wrj2MrtXBEvEh+w8bzaG6o/tZq46aziniQRLQ94yt4GG6viso5PbmnB0Vt/iIQRARyU6HrYWC/gDnzkase8KaltcVXzGPCWUo4wwnJ+VEbrxIqZgqq7nle4EG6iMij17v/n+hAz1Vov8SAc7eIDOiEv0wDx+MzG7WmxOGgiI9Qaw3lBdb4k7dC/5W+efAFMLEcXqSD9pfcN3nJ5s=', NULL, '2026-09-08 17:57:00', NULL, 'RECEIVED', 'eda6471fe9313f8fde3182d6437f260d22a4abf6e7e17e9448af336e922996fa', '2026-09-08 17:57:37'),
(5, 'SIM-GATEWAY-001', 'AD-ICICIT-S', 'Cw22K74Qv8JW/qygUOTxH6FsCngnl4vlwmwG1/Uh7W3RXDnB0O66Xymw85CrEMXSO9tJ3K634BsI9WGBJUF7T8Rx3pM43FzzlkFcjdFJerK3ia79QUp3vwFZ9Y423CegdAUQWLurCsz0lgytzbqhVwbSgXsgVIHmKkxPgNj9OhnwUGntAHMVitGewW3N/7gEEA26oBMK0s9KfaGaaoxXFaXih7ayFGtdGESsw8hzbkslei2vPt8=', NULL, '2026-09-08 17:58:44', '2026-09-08 18:03:44', 'EXPIRED', '54ba2426791c76699314354d41e3d885b41573c2663270fbb97e59e3121f38f5', '2026-09-08 18:00:08'),
(6, 'SIM-GATEWAY-001', 'VM-FEDBNK-T', 'zTAkpPlZXrNP5/clqf423J4+2tANrn2C81A6hnxnYlyOgMJkN0nyYqmZ2h4eGi66UByjYBxj34oOacSODTCI3bqLcNithUSwBWHwwUBNjMbpFZTdnib8Nq03CF0HeSXagwupC9l0d3d0j3eE+SqxC8usbofza02U474ZHZWYrydbDpnYpu6+5hyVZ6u8kLF1FpBHN0NSwRgXdT1+ZguxBgG3+0d4mGg6d784SMjjbryjfO215vI=', NULL, '2026-09-08 17:59:15', NULL, 'RECEIVED', 'f2f81dd9f094a494b8c3e285baafaefba9448c34a38f3879426b12a9c20bf82d', '2026-09-08 18:00:08'),
(7, 'SIM-GATEWAY-001', 'AD-ICICIT-S', 'p7jKWiAWDNfqP99lixElbmrJ3zPmqaeYaV7jnLfGW+jVQkicntscmeaCk/4O1d1LDomLNqcB558ptb9HA/9YH8gWl1YVMtBMp9GpvfTjDvakKhuTJSH8lODVdWz2lsrkQbbNEFR1CDyO9J+65j6iB+LY+ep+bmL/ROFxZClrqR+2YXVIPI+/BpH432ymCto8WWeUPwRZnwzfD38L3Dxa98J7vvNRmEKyEziT5w2OOhKPR6lmYaU=', NULL, '2026-09-08 17:59:09', '2026-09-08 18:04:09', 'EXPIRED', 'a2792368dcd126c5843b49d609cc0e5af6f9c3f687d5a5a30dfba0c9177b3180', '2026-09-08 18:00:08'),
(8, 'SIM-GATEWAY-001', 'VA-FEDBNK-T', 'vARRp2psZ00LBJKbWvLGnE1ZaINgpTJiRmn1ezldPzb/d9aORbeb9ImPqHi0TzsXxtwEbLXmNAk4aFLmYQ3N9EqBPqVlHLpeL+Cb/uul1WAl3nOO875AHH0YhvDLKZu7LDuU4IC05hhjht+CLaqDn/Y0BP37P6x8C8bzblOI61GI9H9WI5msVS/LRrX3DjAw7PTDQ7drByin3jQi7BJf6BmbKE0aytxe1wdecskxx4mjmWweHwo=', NULL, '2026-09-08 18:00:58', NULL, 'RECEIVED', '717077eefd2786df1ec8341fefb0db6ac9491376cb84b4f68fd39a5de4e6f1c3', '2026-09-08 18:01:58'),
(9, 'SIM-GATEWAY-001', 'VA-FEDBNK-T', 'i3CpNjBFpxTFCS4F8pUfaCIFn4Sr++S8FXEOi8+omSzjHHqY1YxCtaOU8sxCZv8jEpM7FU2UZ+4N/H0q2nzLpBo3/DBYYPThczAfmaoZhY7EQBsg9N6fa7cal1UzBI1EHH0BEy48jiECEtRGwV1uJLcDakrYXjv6yKiTiV6ENX9NjjbfVHioqy6nfCmkyIaft8BcSt9dcCmCLFvwJZaJLS6wylW5bcxEVhh2TLQ7ii/6FzXb6ic=', NULL, '2026-09-08 18:02:43', NULL, 'RECEIVED', 'cbab36df84d3a38d9230fdc64e94bc9f2b02674df75fcad0c4ed801acc0891bc', '2026-09-08 18:03:27'),
(10, 'SIM-GATEWAY-001', 'VM-FEDBNK-T', 'I/d4qsYO4q5FTnJUEIA5VkMbvmmyDLSp2FSZVkhGBsempxyaugEtuKYjf0s7P5go0YVGw8R7UbgY8tcyhN8z7f4A3meiiohwPMWCjuaznH09cAU2Ian+Vx4kD1gXTBmb05Smc3BIDG88iFKi1QBWHwlwVwfQwTwP5/4XNdVIinr/lNgMDq3WF8edaQfIf37PDB1az5MhJH23+skBVJwReCUlkb2lr73OoJvQ4C2Dmj/SuaCJq+4=', NULL, '2026-09-08 18:10:40', NULL, 'RECEIVED', '159075e0503538ebd89ee7f7ceed29658189e62ebd72ccd71f80c8d53c710100', '2026-09-08 18:11:17'),
(11, 'SIM-GATEWAY-001', 'AD-ICICIT-S', 'g237wJOB2E4Es0I66curBfzoJS1X50JOBhw86a7X/wMSFyDRsh9PbLWNYWT2a7r9tgtdrUti8zYCi+87ke0ayrH1AKkXb5btw7LBnJYNqoDYupmzWrgOSMt0GqxdBsG134O5/LFXsfVa2Cv4pG1SW6HTXVJoK6LJb3uaNM0Yhevs1ZI3EUfUiHTG/hRMFUO8Me6UATmW2D5xGSHaeUFdbAmZigq4QIKVfd2DZG7nChwYUj2KrA0=', NULL, '2026-09-08 18:10:40', '2026-09-08 18:15:40', 'EXPIRED', '0d7508c64ef1bce8e0100f44285ed0dd82a5df15822e9625ade22db39493127d', '2026-09-08 18:19:58'),
(12, 'SIM-GATEWAY-001', 'VA-PVRCIN-S', 'jiTxgR8offeLn35Ha1VyBE2+3wSBjkCnX2JcrEnuabP1xFrh26lqX2KBNbpVanl4gh22Cco7vf0f8f+A6+szQ956UCwI0N5n8o0uGvwIEm6tRjNuKG7LRvoWOLt2d/etUfbISFZWYvh917qsrb7N75ptkw/qyF7+L/JW5J/mYHNW/cqz7uoqhMjvbd1gLkeJepZL8YJ4zDhHEt4VCqWELQIxR3zxUqyZDEYGF70b91c+XBXt3heI+FyZJOzwvRGluoL2jBuDN73Acpmqp9SQD455nnxL5XOagev4ySK+0TA+yusYSOMx1QtFSNreANkpcsQdwHdNKUh9tzDw', NULL, '2026-09-09 13:37:32', '2026-09-09 13:42:32', 'EXPIRED', 'd93cb2be95d8c25a05ed4b23e55b07090a0d2f151c63b209e48899ad884a8cdc', '2026-09-09 13:37:37'),
(13, 'SIM-GATEWAY-001', 'JM-PVRVIP-P', 'qzkhCNNMY3EMSbkl0ObrpxCkSTAiQ8UyMNHeRkLh5DuyDm8LkV/ZuDNkyshhOZtySAjF0CxRVaorF8cxHTX3cHhL0Vvd4egHFkb0yghV77jSyBv+aOuPbOoZulVX4S6V8JrfJ23ImOMHF+nP6FjrDKjTCIA8uB0bqRkAk8qbkVWdggMGpi+gcDx6y8liiWP80fzA3fDgtXj+BTldQlMwcnjEsYgMduAjlhg4hre7bauXQ8KBKPb148ptcBgoZE+UzdiD', NULL, '2026-09-09 14:07:29', NULL, 'RECEIVED', '18a77f963bd1da58d768212f23ab0929b9318108237cfb6c6cc80e7c0e76f427', '2026-09-09 14:27:25'),
(14, 'SIM-GATEWAY-001', 'VA-TSAVRI-S', '+NrbqL7UOSVlezj+/AOWz4th4FvfvJYBMxpUAKEHcbtFaqbzovWpqtkyTXghE+W0nh+ChpYXayvnyuqD2JAxxm+Z7iuhIelzP9kvGftkzStWZ2R5PwO7ht3M5CzZy9ikMoqirYdJn2vYx0paFSl2I1Z9XsJ8J0Rug6LfFAorXovTWgvTW2kvUgHOqNR+LR3As2Ju4I8Q0xT7PqPk8r/Uc/wG1XPPM2LXzh8xPzhPRKjNGOIRBA==', NULL, '2026-09-09 16:42:31', NULL, 'RECEIVED', 'df16f5620abe407febe3e8b8f56cc295aefec2e4a392a0d7b3daa8f80ca7a39d', '2026-09-09 16:42:43'),
(15, 'SIM-GATEWAY-001', 'JD-PVRVIP-P', 'Lkf3V5WvxKQ4EY+/uCMlw0acQjI3iwxOytcpJXyy2b9nS1UGHTLhq2biG9+YwZKGNZRut1L050jDLBuefnFNoWn/qWUDTh5Q8dddF/sFZnH9KEdl+lhGN440EsUxA2PdHdGPT4GvOwcLj1nDXvVm9JpRJaF+wyWzw7sQTyQLNB9olXL22MIt7Ep5j5hUz85+MsgmEcL1yODwiD/YkzGewgbmaYY499hBuM8mANSWaVgrxT77IJVKEkG+mUuvbC8qC8HTwQ==', NULL, '2026-09-09 18:03:22', NULL, 'RECEIVED', 'b5bfec0a678b78b556f0af3d103cab90def267d269430f0870493a8da4874b8b', '2026-09-09 18:03:29'),
(16, 'SIM-GATEWAY-001', 'VA-TSAVRI-S', 'PZQkN+JrfJ0W9AWiC2twW7L+okxjgWnvr/sGQw+T5e9ZOzNhgEk/3EAEPLuxCOvKk8fyf3dKoD6pQkg3YJDhkPCQzJ9E4Q3wnGZ6OHHBFiTs3MxCqiUyGFcleTPfy0eKov/JH+2iePxAzGY9AaetvaZIzgcEcAUcgsc/H0qb8Thn9vi8M+zPBgAvGl78KdfOfVh1HCePXCPVoxSlW3JjNPv4eMPSEKCrcuIo3hpqZZ00S1G4vg==', NULL, '2026-09-10 08:41:45', NULL, 'RECEIVED', '8a1a9634993b1fd2887106f4ce77e973f8b655f2c3da4b8c4a2cad8e47b107b6', '2026-09-10 08:41:58'),
(17, 'SIM-GATEWAY-001', '57575711', 'IYpAfpqq5yIiVWPqsuDDSsc1fa1CvtecAdSmE4ln1LUx1vy4EhhpB/rKSER5erFLWFn0CdI1/o772AvXnlSgx66w1w1M42XbOFyuE0XNy2Ll/UtlXEy6DSTn0ckn2PHCdq5fN2Rq+QzEfHaASTHyfJwI+MSOB9kVkJ/LdyMeDd+TeIA+EW8+VeU=', NULL, '2026-09-10 10:16:13', '2026-09-10 10:21:13', 'EXPIRED', '7d1346dacec586a072f3b60bdd0cb5058e365111857195881572157995debed8', '2026-09-10 10:16:18'),
(18, 'SIM-GATEWAY-001', 'VA-FEDBNK-T', 'GhKFBMyAHmtzi9JkEec7uxM6iUmXkSpsNd0C9aoOTcsUmYKntoEAmNSMQ3sYlGrHtrTinr7IUZaj7WMVbbSmxE2sKnL31Na7BPN+mBgqZmWCcx3qAtxta+9bvmA0Wvnpuv/j9HcWpTleOHl3GU629r0H0sgV4gd5pxBL+fvqyDPDCNnL39SVPMSemfmM9K2tJ/a8FhqmFrze3EZbXWIZDhucFD09r9BiQ6xNkzZd10KzUvxMccLoY7YeyHuN', NULL, '2026-09-10 13:07:54', '2026-09-10 13:12:54', 'EXPIRED', 'f17c731b54acaaa6611f9330e265130d0ace106036378778878752acdb30c4f1', '2026-09-10 13:08:00'),
(19, 'SIM-GATEWAY-001', 'JA-REGINF-G', 'sy3HPfrCz6kQ56DTwYQMCzq2Kl8/Q7ITA7uwUYYE04Mpn/5ciKhisvR7jGZdEtqEITp5IwHwLzU6Vwg78//RndOMctvCTWlzewaEs9l8zmjLZ+/QnajNq0Tre5cRisMhj3k3ugekVOczHQLZvfaVT2PyBEQX9ffr6cs469GlDIojH7nrwNR49971Z8/LnP1MfqdK1DMdmMVvXRhdmHK3UStj5kEq5Qr3oOjCXy1H5cPOfgSg5kVpiWgnLWkCdXU/FTxf573cR4A7TVpC442vfqZTjLRHEKsKJmobi/DszmcY/suU1gRIrrIO1P477AdXQme29I3uQmq1PdDYpVbn6mreI/gbsN3EPqz0kPnBRQ==', NULL, '2026-09-10 14:50:52', '2026-09-10 14:55:52', 'EXPIRED', '3c76b0789bca54fde58c8f567340be3dc69a12ef6f9857bce9352a7786878d6a', '2026-09-10 14:50:57'),
(20, 'SIM-GATEWAY-001', 'JK-UTKSPR-S', 'nprIuAfZ5bWK7Nr9xabKjyWtCiAyGhTxxiAiGHXKmHfUwwFiNDfD5pkAupPn/b+MkgF13+ikbG/1bZ1bftb32k2IapiUOX1lv9X1WzJfJpFYHx02q3mQr4cOZdV63s618cgYlRkV3HuYTYdNJ4pEDyDX/RZxoxxrXbAy+NwVVoyoWo/TVQeDx5mBw6ZDJ1a7j795/E57MYGnhSC3RH/45UvCFHMpJGHIyFPkwn104Qc=', NULL, '2026-09-10 15:35:00', '2026-09-10 15:40:00', 'EXPIRED', '69912c0f5ba703104ab8bf077e0e576a87fec5741310ec03ac7f17d75b65e61e', '2026-09-10 15:35:05'),
(21, 'SIM-GATEWAY-001', 'JM-UTKSPR-S', 'kM9M3e0XNiXZZRgz42J0OwAnCJ9SUYXTFH/sJ48HAmARlICFcIB0nzHG1SWeb5HXI73VtqscTp8ER8r3bayci7KdO6CTDYiYBDmUx68ByNyJQMiNFgI81Yo2REsgbnbDr0bPjEj0u1RTOMBFgExmqKKREKLcFdaffjZNn20QDqiXjE5e5YLC2Rs9UqL+u9R6QgeLy3Q8S35yTH5zfJnZcO366Hvx/UBTVL0gtA06', NULL, '2026-09-10 15:35:33', '2026-09-10 15:40:33', 'EXPIRED', '80647de45544f181754ce8d3611e606171c3bb1e0ec579344e27c67c061a3b56', '2026-09-10 15:50:00'),
(22, 'SIM-GATEWAY-001', 'VM-TSAVRI-S', 'ZZhyXnlzuQsKoYI7XTHKVnMhr8GXrDM6/ErRz7mHk/8k7/1jJ5RISMXtS2kevaEsTERffb1aEns68Ld4Yy+Bgrn5UwJQG0Rw/634zTCI28aWZlAVteksKNnD3U4LH6qWTBsZqfTJMgj7jdnItEUtjKu0RSdLOoJuqz/gW71Z7sKo/K6W1mfGLkAiqgfAOZhQ20LKhBKFrqTGurVaaSX+uf8RRlq6BOZejxheIje73irBbFmUXw==', NULL, '2026-09-10 20:52:31', NULL, 'RECEIVED', '1722ee9c466a552e7f787a8a222ce2dc5c8dcc25a9bd518f0e2d6087061a736b', '2026-09-10 20:52:41'),
(23, 'SIM-GATEWAY-001', 'VM-FEDBNK-T', 'Mk3OGpYhvn63NcvNT1HNjrLVbg7iwPzIhJLYB/bP7osYsdTD0r5n8ee5v6ZaYSVqWkUM/llHJiHpVnMELd+P193mb1ywobWCHJmKgln/IIvpcusK5I6OJqL6fJox+SG3/b1bhxH8eMfpfgoDyXxvRUWv0duojr5xtlTQeATlU1caS4FkfRZdsYVb+OEFVk3VRLW6vl/W5/J7T5xOpa8G/+HoMq+EwdFuAvJ68au+lQBFnvfz7jgwBpxlZy0yRV3xFA0=', NULL, '2026-09-11 09:23:11', '2026-09-11 09:28:11', 'EXPIRED', '03b9541c2d0332bfb4c763d64ef0c094096f32524161b55df6f7a0ee31801d3f', '2026-09-11 09:23:21'),
(24, 'SIM-GATEWAY-001', 'VA-UTKSPR-S', 'A+ZlU9hH++UQo4dG7Oqq0nqFm/u3py+SshriIWZdgStKf+KK8GVNWLZr+gRSfRsUvpjwfLcleIEfOr8mo/4xQsJ97JNESe0iAyoILuZhIeNIUzGwRa/5uqBSGUi9/CQSJISaUwqWRmdjmNCgtDPW3qt04Z/PH6iwFT4Bby9w2cOTKUj4rGvWN7U8b4RAu9Jiuhyan1DuY2mcAf7SnWOsr/yhdL93AeGTNnDp/XJ3JWaariyiZ4G1mWyTd+Y=', NULL, '2026-09-11 09:47:52', '2026-09-11 09:52:52', 'EXPIRED', '49bbb5160bde506e5d8687003432a052145e68830875793f75ff83b21f9d5da7', '2026-09-11 09:47:59'),
(25, 'SIM-GATEWAY-001', 'VA-UTKSPR-S', '1K71akEgNhS+H0HxuUIisHCosjhfdqVg4GEUt6WE4RjX0INCLFwSp1JcS9YSp+bKs/bqGKu+I25Z7+v73Cr4E65g2kdkY1NjSCo/z26WDhlbsRKGjLsuUvTpXgJHoKRwiAC28kUie07+NGxQ2r19+a1f08GDHFW7fvBPS6or1Ak04XO8mQ/l8Ov1vgLVBorSs8hMo9UGbyeRrzO91Bgw5uF14dwX/TQHzdZuFScIgV1b9UpOQXoBYVnb2LUslg==', NULL, '2026-09-11 09:49:42', '2026-09-11 09:54:42', 'EXPIRED', '3f7361f47ce5c4b5a32f09539a9c2874acadb4c86daf285ffb75e5eed8d6083d', '2026-09-11 09:49:51'),
(26, 'SIM-GATEWAY-001', 'JX-UTKSPR-S', 'Z91MCBRyLl7vHt31FK+yMTFPMtzA/GxgLUDjvl9Ljau8XYFZDuwDhj92WUiMv9Uvom+Gj5p9DM39BfpCbSBlaBgFH5LzQm3OiMRCEnEcIjjags6MxMcpFvyhPy0E3jMKmtu0TnowJr0ZP+NlfytJCjlpGkAmTtlAtaNK/kZQOQDEpS1bCOd/N0olh0sp5ZXKzm1uVJGc3pXnrX6u7GQwwrPBCR+hrcmJsr1exaGzz/MOeCMTMbFXpM0S7ig=', NULL, '2026-09-11 10:40:54', '2026-09-11 10:45:54', 'EXPIRED', '86071433fa630ad595001ac8c4174545bdd34ee5f7a562220a93abb16a72ee5f', '2026-09-11 10:41:03'),
(27, 'SIM-GATEWAY-001', 'JK-UTKSPR-S', 'GvN77GwIhbxJBjng4aa/rGT0qxPuo5oPHFYrbSLT6joBZfHUTOaRQMpdWKa8UtJlp0wIJTvSUn7nJcKyp7dL47B3uE03qQ/aOvRMeypf4nsMA1jWyqlRV5IN6qVUCMqNcqht3Q2c4ECE+8xDg6KPr4+DCnYJHski5LlJaVTdHtYWPzTLMw5OvupgNzDymhGThlERxvmYeKm8lpMbRB/GabZSfSNqk1TN6yofJRbzFknEOD/nDp8zKsOOfOs=', NULL, '2026-09-11 11:28:05', '2026-09-11 11:33:05', 'EXPIRED', '4f4ad7d822bb839f256b2eba486881e804460d00fd4ac0b464cb1451e14cc360', '2026-09-11 11:28:15'),
(28, 'SIM-GATEWAY-001', '+918019358764', 'PRcMiFLeKyptK5UtZi+ri1CtSAmwHZaxrkBHXxrJ/7pgm491yZIis8Gl4w4QqEijzX7efKHxmBC5UXD4hHvWV/CtSLabZM4bYgD/4o5BLTo42xJARXf+SXevn1TrovaA82Qr7vpi73j2pLoG4G2iBwWvWPvIfzwTIGV+LZ2O7z2zyeZ9EJAv1p63E2JicJLn4Rox27LLu3gCPj13cq0ab+QvAdRTAh3Q7GP/4gDSpr8T9Yw8kp+o7HxAA1in', NULL, '2026-09-11 11:59:49', '2026-09-11 12:04:49', 'EXPIRED', '53b69aa8037216d1c19b63e3bfd6f197027986efd5e0902b9ae680b77bd7a6ac', '2026-09-11 11:59:53'),
(29, 'SIM-GATEWAY-001', 'JD-KABSAN-S', '+UNZoVvLmkMdHPot0fhxIbjd0KueDOm9Wm1oEKU+5B6+X+MZAE4/elhJT7PXz27LgYq1kQ7jy/R9ZAuNo6M5RxunBt1vtpv7wyrwznuYTcvYeikprZMR2F02bMrvPsPjG2/AmsAtSbq7h75cayRYfBswtVfLVIo5zUf77s46NJxhbom/tdhyNa9Z', NULL, '2026-09-11 12:16:37', '2026-09-11 12:21:37', 'EXPIRED', '54dee700f4b175b95804d36407709e0a00190c2568ce114017bcf24dd767f0e3', '2026-09-11 12:16:40'),
(30, 'SIM-GATEWAY-001', 'AD-REGPY1-S', '8o6J2P4bNgyNvYMb5mfTh79Ic+aRSHRqxkbLCyW6Z5GHQEceuSLm8UU4DucpeL6ouKMS5OhmPm1VwA36+xXqhdalce4hHtqtClSUYfeq0PN+WJWT9kjE9o/+N2i6OzM=', NULL, '2026-09-11 12:21:04', '2026-09-11 12:26:04', 'EXPIRED', '2b64070b78e407bbaba382d96714b89d62dd82a6c877974886a01b57b0fd8da5', '2026-09-11 12:21:08'),
(31, 'SIM-GATEWAY-001', '59039465', 'VpBa4sP/1ct52MvTF/o+opSU/65srwofAsy5fok+UvfREsG0XlgO19+JayJEahhOLeQi/YRyyJKg4vjyG+qmclE2cCHFBS54p+9e5/Ztw2KTx33EJw==', NULL, '2026-09-11 14:52:32', '2026-09-11 14:57:32', 'EXPIRED', '436580406f775c90c96d2f46f2c3750d6a7a93717eff3c8abe4ffdf8611c7f31', '2026-09-11 14:52:37'),
(32, 'SIM-GATEWAY-001', 'JK-UTKSPR-S', 'F920JQk05e0y9wcKlo0pa3M3F9depSkk9BlYkC69LfN4yPpB4jIQ2tVZe4B5T36ZlCG2IrJcpn6UH7Kq2ut7pqEgm/7fXDUnSl9fnW+C/Pe9V7j6p2HTZ0Gp5HSqq1G1qEFPF+0YNxDEldXJim4IGrbt0arTMRomrsnRSd1l0g0iPa/jCcNEJ3hmYXN4TnthiPpQkJ8OGnO/n+Wh1t7ITpuqZ00qFHcbks1HVt9oDYreUkoZNnlqQjCXkZ2vJvgGBUU9bQ==', NULL, '2026-09-11 14:53:50', NULL, 'RECEIVED', '3ee04e2abdf91efab88008d6de939e2ac41feadf9d4842c680f7a4649fa19ca2', '2026-09-11 14:53:54'),
(33, 'SIM-GATEWAY-001', 'JK-UTKSPR-S', 'hJUOQeDcFhSskiuRTXJE+LAGsoQEQNVeNaFMi25vN6vzTQachKgDV8ELRFevAHzr70h2kwWk/8WGYkHBQfjZrXac05Kxb70WmVWtLuOA5TyAkGqiCkJIsLLpfAkiMV4u+9h3JM+nSYi5HEJKlHwiTlFSKiLm49WMN3vewpAuH2/hoL+680xyM+90sOIrldsY12uMZXQA/2Lr7hT1CAqqxX5gOPalpuGOwRXrgqDn', NULL, '2026-09-11 15:02:01', '2026-09-11 15:07:01', 'EXPIRED', 'b2e1f768ceb2b4550b718f3cc6fc349d95c367336bffc3cc8303651fd2c80777', '2026-09-11 15:02:13'),
(34, 'SIM-GATEWAY-001', 'BT-FEDBNK-T', 'ParozQLlIAmRCMeUjqV6OwnrNzGkSZo+eshHR0bV+XCCR0X2UJZxCBXhMnOpHeZOGJLX1W1Qh+GMlJfKsGDlb6yvHKufsSULzxHddfq/C6Kawoa7h1b6B1gcBmXhHlw/V4GVkP9BUF2c193BcBsz5DUF/bNjQZw22get0Hy9ZghHmmPikMqE7On3RzoLGqlwHwBdMW4VgCifmRc/okScYYPdeaKX3WbuLKzNpiviJtV2Luo23c90kjWul58h/VUoOnE=', NULL, '2026-09-11 15:02:06', '2026-09-11 15:07:06', 'EXPIRED', '77032aab811152fea1714be7e82a2bb330f3b798d0fa4e9f5368ada210ce4ea4', '2026-09-11 15:02:13'),
(35, 'SIM-GATEWAY-001', 'JA-ISATHI-G', 'DI6XASHbm01VnBari9n/CFpcZaCad4QANjRwsVHbdAHNlpSCwM1XGhBjz4Vr6M3W1tUPq9zwq/WQiFDdSa4+05EDetmALxjP+Dd7wJ8Zs7O+oz4XrvtVSTuVzTJZXkYNB/8VkuFtWBvCh0cVomwIKVyfp2bFzSAn+OpeQKpnLg+I1TqE0lYhAf8gyGsI5u9NgmGbBCF3sAPunoLILQRKiaMJbrgFrEd22otmls2Vpf9s373Zsa+muu0r0x7gVnmKjcmexS17dy5k+joDcoguhKg/BUANCsLv', NULL, '2026-09-11 16:49:25', NULL, 'RECEIVED', 'b7f8b65bb808bdb33726057448ea14d9033ca4953c41bcf2d96d8e1ae32afd4c', '2026-09-11 16:49:32'),
(36, 'SIM-GATEWAY-001', 'BG-FEDBNK-T', 'GMQZ9OgtYMBuYrR/+WBM43baKoxnpr2odxiOST0mQdSn9FHq9y+DhGyMUXyUGmNO2VGViFUVni2AFVQzfb7kxGhWz23ijQzwdCy0z4qNXvpggs/VdGvBYEwtaemeWzIDKrSfxm/InDiUl9Nh+ZgcNQGMDzFO5vqFOEbNho8J0rehZJrHmc82jp0L40dRpig7S5V8CuJwOE9dgkJ0xFARNjZLEZ1nXuCpa3gUcBR8O1t6dcGINd5jm8MpFexfnnM4fYg=', NULL, '2026-09-11 18:20:34', '2026-09-11 18:25:34', 'EXPIRED', '8616d0c4f0d29353b75cbc2df24620a244dab66aefaa9860fd5d635c7636e4a8', '2026-09-11 18:20:48'),
(37, 'SIM-GATEWAY-001', 'BG-FEDBNK-T', '5IY4pO1tWCGrKJ5tEz97NZ/dEe0cl02euiZlluY38VIAlrtKVest+EIFszLH5Dg9CE+ltMJh0M18beRZFgl0Jj1HGwLj1N31eWpKeOTQP280GEbGF0b3ZufFqa3/LVNjcUmHZiSPHAi32QLbTzFR5PX9Ym3f1F/rwUEwjBr/7s36O/Emjsqlt80OzurA9I4UdMc4z88h9s/BB8+9PoDMFpgqLAIMIhDHFNo8q7sxMZCdPeyqFkjPb1Om2ALdWxlpLYw=', NULL, '2026-09-12 09:46:05', '2026-09-12 09:51:05', 'EXPIRED', '83eea26c1403e754bd673f6ed46deaddd13088219f9786acb888167d85bdcfaf', '2026-09-12 09:46:20'),
(38, 'SIM-GATEWAY-001', 'JM-PVRVIP-P', 'UsqzpI+RxRgd4v5zZ0V/hwN+ffzYGwIpYDS00MV9a9JPXhblhcE+/z8lKrmaZq8+jYQDwJAjJ8Eq2ZGmZ/ZLcmESpdJp2Z7nRJuNKESYYwpDdnnqJRPz9ryQorS/BXEpZ+DX2AB79djK0NnO8j/QUBOsGGBqvFIqjc67uFQn9TylSph924iUrwlvuXt0ELQZa5VKGKr0o0uXFPIPvcMx6XI97bDY4q1ahoCC', NULL, '2026-09-12 12:13:22', NULL, 'RECEIVED', '9a1c2202ed252c024a5c91d8fb0f4517cd30a1f715b7b6bd2458210368507b17', '2026-09-12 12:13:29'),
(39, 'SIM-GATEWAY-001', '57273121', 'ZJwhjHiJk5vLIFh7Uhvk3YGkyoqWwZ1Zb/7lWEh6fnzsQewerDKtNP2fkqO5oQ6jlpq5Em+SAQsXxJk7mVUPpgGbSSnGLKsG0hNIddmWlXwc/pEJKA==', NULL, '2026-09-12 13:26:18', '2026-09-12 13:31:18', 'EXPIRED', '0cfe2fd7aa63fd13ab8910030c50cbab979f2fd2bd3572581abcf99d20c5c2fd', '2026-09-12 13:26:24'),
(40, 'SIM-GATEWAY-001', 'AD-PUERYH-T', '2KcnNR0Qcq3fqx8DtAB4OJ/uvyqotXVw+a/PgXk9wLxoQ1/Hh6S5H7+SwgVjDlIbkCQbJYepwp0WdkNw/s6hHeqPZjUnBh4t11i0aBCKRpBh8o8ik2F4c8V8VwJMsZ3jBnwHw89H02btdzO0o48O4G1/0eNjTuTAMv7c9QKRkiJynjJdkrM3nGnvgHs=', NULL, '2026-09-12 14:10:36', '2026-09-12 14:15:36', 'EXPIRED', '5172845cb41cd22866203a9cafbad26ea29605ba33e55e4b6c55cf6cf1d6d67b', '2026-09-12 14:10:42'),
(41, 'SIM-GATEWAY-001', 'JA-REGINF-G', 'hARbc3mUYEy2VbQOIbyy120fJBKLNYbIHd52dJ6eZy3Iwd2OMUXhd9jsSHAPETl4d1ryvuXHW1nXeT6CdGR3wtujZt52zQv5W4lTmwifC4ybzctYZsUfoCMAQAMJhSnYCZdYaQw5iZTzPWwZNPeZo1Huaz2amVljDU/Y2+49/080QNNq9zQIt7xN1Wr2sSIlB4XlGc+b0aYae78UbxsQ7+d/au3FTm5ef9+25oh+9FJF1SN/pNChzKZRJ75IeJRd6CkGdQRYaVmYOj+kL/10HDBPhUgxOjogzrAtEmHlhtUZRl7rJvoeFwKZCshb2J1TUiP9IuTeouc5M0u+uuj2ZoxUly54lEs6+/Z8ENAUbuZX89/mVYkC0WNxn/05lk+0JEOoK2IsrgZ9VICASK7B5Ex5g2joWY8cZyPP5JL7ZOqZ7qLSN0s+ZHL9tluetJWhpAbsXpheBhKYwCvLT9MEI1zp8qyfGUqg791a7D/6wpKqb0cvrV15rINl9BEXQThrbsBOCePSssUQcums2SfXVRAwVeOSS1NHHBS3dKkf4HdWfqew9bOc7gjRhs60As45YnewbzU1QR7k27DKEVPMXQ7uULspHfiH8EVmJs3/sgaRnpcJLdd5H2+rJLEhi+1LeMHRLfqi3FHeun4+sgRJx5Viv1hSRYAYaS1U+5oc5aOifMg8rURzAeY4roFwaj16vSwKwoGF7ojftu5H08f9C/tUD8RcxCs+ml8t8FlQ0XMOMAlKM9p0WbyNWncFavH/ssnWmkrIwUeDdbEFb7gkCIhGvBrHl86PufO+0bVTIPBNH0MadgZCCQwEmI93YwTyAWXA1djkIhJW8AFGyXgQFAqEOl3y1USAXdVtX4v6b24P8P5KdtM+uibOqujH/WHN4wc=', NULL, '2026-09-12 14:52:10', '2026-09-12 14:57:10', 'EXPIRED', '8f6561d317ea7f08383133b3bca4e86c609ac6d6b56cc721e45397b1df0bea63', '2026-09-12 14:52:24'),
(42, 'SIM-GATEWAY-001', 'VM-FEDBNK-T', 'fBaQUhY162/AZTo60EVFy4R5u8NZyo5ou8HLm7YTgGx/0ftktBvJRajauE/8opNqJ/lyS5E0H7qflVA1wQb19o9R6+l4Y58nlW2bRB9v2wlDdxdk0JbaswB+OvNLz710GOSW1jyMaUD0cwWzQxbXUosNzMqmbuY0os/ZXGwU3LvGWZ4rrgy5nsavaPw90d0LW86MvFjj5wBZkdTpOvXPwIKtqVCTIp0+eD2JQ2FJDr19VrGCYglML8fUar6UAB0X63iG', NULL, '2026-09-12 15:07:06', '2026-09-12 15:12:06', 'EXPIRED', 'ba619a7eccd6b26d333b370940899c66a92f945063814d049ba9e98cc050a5d4', '2026-09-12 15:08:03'),
(43, 'SIM-GATEWAY-001', 'VA-TSAVRI-S', 'IxSTKWGtDaC5JmRo0Kgc/LVVleUfj5itwIftpMCLym9CSRvlWRXQykVpA0FBHtuJC19ic/6mBW/6owUkjG729KVgX2SioHhUBfgUxQvy6iPkhw39irO2F/8Qh23XVs0Mzl/jdxlsnJyCSthQqm15c5LQjXZPK5YHffnF4+XJU4ms7RNAfV6KqgaiWTMr+b1C/gF2CCB7CNToBJ/Q57SSIOL1OMKCUIZkkY1tAIR7D6JGblWGRg==', NULL, '2026-09-12 19:15:17', NULL, 'RECEIVED', '389198000e7e61e397ff22a5f08e8cf86166c5f6b3f56965b3391eec14664156', '2026-09-12 19:15:29'),
(44, 'SIM-GATEWAY-001', 'VM-FEDBNK-T', 'srTEZGskf2vbdey3jhtAevUQQrjB1aWoQlkMjTOxFpszGqDvCl69JuAdcYJLSLKGiXMk/KAv/O9Dm4X3qrTkGQeY8gFKZvWoOjw71BxdYnYs66dK9NmpoxycZq7khLsbulo1ciRhO3tkJW5PKklj3jyRetAPSwt8DRlbKhprdmOi1BonkdbqMI/rQHiEmg8GPetU6KvBGATLYA7TcieSJH9jHXCwVPlhsvnOlC5ge+4nXehTMLfKCrwTP391MfpRIQ==', NULL, '2026-09-12 19:15:22', '2026-09-12 19:20:22', 'EXPIRED', '1e73672092e2096b266b15eed1ff8380d17c84865d02de36a13f9499af04bbac', '2026-09-12 19:15:31'),
(45, 'SIM-GATEWAY-001', 'TX-NBHOME-P', 'BdjUwshtptmEn9wn9WK3OvgLlSLDg+e5RS5B0jSrMwtYHSm/vfqqAUxI1BQy1k77lKgtrdLOB+FSjo4TJljuq6eA8og3e3x0Z8kCwuTbealRX0qEQHs3VOcm7P05Nx/x/KVUEi4d+8Q6anbI5FEjB2i2G7pmvJ1GVzhUhAlY2G4LAaoApEWVd1QDAx2LOuyLWwQmLDh7Pcchapt/6tqPh+t4PvnMO3vslMX7G9x7PiiLR/bXFHbhg9tYOqoggCe204VM', NULL, '2026-09-13 12:55:05', NULL, 'RECEIVED', 'ffd1a42f913a3e03d2502f85ee4429922fa4c0b49f969faa93933904c973ac03', '2026-09-13 12:55:14'),
(46, 'SIM-GATEWAY-001', 'JA-JIOPAY-S', '2QOeyTSz9/lTWFtHxBp2k2+VC1/CLRhwMTjYylxAWdPUepdzrqkR2mcbXkM13NSXllREUxVPA1aEy1wKsLKIsgx1PPgfpSXgNPGe9ccTWdhaR1y1lV2p4VOycABgLxcXd7zSle/CGOabYo1yOgS2N2vxDcmUBFh/gWl2u2UPCidaty2LoGEh4Nb8ofPSH1/rLMyZSFCkqfXyedjBQK35hYMax3tB2LpdLZjQthTLO64G4QQsm/9gQedrUMwBxfiFpAzaZ3m0M7bs6QANrx7L2FUqTDXNIRrwM3EZxiGMR6O9BLTaJiAVLczEFVPCFAzrH6rnRHF6hFRD8B/cic0HafQedZV4mGMQzv2t6ut80gVgmVUU', NULL, '2026-09-13 14:06:56', NULL, 'RECEIVED', '056a46e41d07af76da9397d28474215acb7a92428387bd13d7354435b0b935e1', '2026-09-13 14:07:03'),
(47, 'SIM-GATEWAY-001', 'VM-FEDBNK-T', 'DdZ3zlQwoeoTe5I0Xi6N1/ZZBnyX4CZAGrGv8lAtkSxQoqZNRlenHbq4M6+wHQxDd+8WDoMa+xrOjl4mKftDAnpuRpM/f5U0Eq3krYbMRNCi3M9gSqzgipw+NqJAAwGR5uEWAzixkHUvPJ4FimsEWjRDPR68OUFk8IsudcLfWRxtWK3fpCqRHgV+GvlzJ33274oqucIPAjVe1jr6Qq9nS5MjHMXItOac9tlpKlZfmxfXfZ3leG5IOw4pbdc8epTLhRE=', NULL, '2026-09-13 14:22:27', '2026-09-13 14:27:27', 'EXPIRED', 'e65e5a68c48d3ff2a705c02f7c4f2a7f0926b245bf75b3789349c74f25367870', '2026-09-13 14:22:33'),
(48, 'SIM-GATEWAY-001', 'JD-PVRVIP-P', 'JMtMlyD+uIvvWEVoyPGtKi6khYhFr4JzDcCvtFxIAIJISoyrMor8+yvD5RffletsgwU/prWpFtIO/JnQfiGYK6PTzR66TtxN0/TR8eqh+Fk1SbyXRV+4n7cpIJnInYu31fQgKGU8LR1Amk2K3r6T/DgO6u4gc1JfUTZ5JmXVfsbSNOJyDjRUSgmifsmvEnua+4We2isPMn7b2TOvUL5fmM6Jt/WCr6XuVRHSky5yGu057SiK+Ae13lUuRn3BaMORVKK+EZaw', NULL, '2026-09-13 15:05:34', NULL, 'RECEIVED', 'deaeffa74da15e4a88d3c4fc5113c68e07c7233d688730fcf4b719ed4ff898ff', '2026-09-13 15:05:39'),
(49, 'SIM-GATEWAY-001', 'VM-FEDBNK-T', 'AaUkOhF2ic63GKVoVfMBJS33owfUyJWpdnPI8GkIyR8JZefjvBdAFUmt1auWpPE6thSZ24VKi1Kft5FqSbpLX/+8GHnWUa+yWD0AlG5tGTH7ELafDeZNo4JIItiiYa1yTWBT+bjFrtghpFcQMN6rtGUQGlrZoVFhHxXjWbskhznG9F4yPwBU4vWuD8UyPD/Ui0rGdYfKWgNAEmIy09KhjgWNl/S8XNHVHArrGB0ZbzuIqDaFjlgihjM3YjmSYa86Bg==', NULL, '2026-09-13 18:20:57', '2026-09-13 18:25:57', 'EXPIRED', 'c6205c31b381e83b02430f87acb5ac439aaed055b194af7bb4623484daefaa9a', '2026-09-13 18:21:00'),
(50, 'SIM-GATEWAY-001', 'JA-JIOPAY-S', 'VJna+ROUCgZfVCnhogJ734JCHI5nv7nsf3PRHrVePDIa8E1ziBJIa3weI6ZKpSxsUu6tGox1LyGtHXapWvWo9+pYEtBGuqTHfLURHHUW4c5pARQ67tIsezWfmoyFuaEie04VsOcC7btPWGQlGaNpk6lsufOQnEiVe1iDO2tzytj1Yk2bcV9N0mG2zTPv4JTfjDIkUHG+3p8HNHdqX/6sh2vmpm/r8Xfy/xDNpnZwxiYQ8AnqCUCR9lQ47NqRZA+PvYnEobxwr5Hmci65IVF5wfMsalgbG3nuxoXQ3HYEZ5tKSd7l4Bem9PzkKKljU2mAVBHGx0K/igdv6osBbPaqYAXbbXO+8SebjQL9', NULL, '2026-09-14 14:03:53', NULL, 'RECEIVED', '6eda4eda547d45aaaf6a2b414978562e1ee3163cec766d6b78c8781f6ab9b08d', '2026-09-14 14:03:57'),
(51, 'SIM-GATEWAY-001', 'VA-UTKSPR-S', 'J7vZQi6fAhI9KPaKhMj/8qRyp4KlzPj3NcEw+K4IbMrkpMUkqRyXfWQ7KTPVITqHUwAUGtizLmuroExLpKyIsH2ResWPdUVm2VkYjtVT/Nk2WAyK+dBNOifLo6V0OuBIs1u7eGb5p3Xkqrw/jKI/P6opAZVSkqxxl7Qb41+0Mkm9+GTnjSOBII1kBoI/qFLUhrn+u5d7wc98r21IvhiKJh6F4gG5Fl4cPreh4mRGaFAUhpspD7Mwbl4aglI=', NULL, '2026-09-14 18:43:53', '2026-09-14 18:48:53', 'EXPIRED', '08ea724f0124e80b0fc02a88aea9317499abfe79dd3eb11f945e3e4292908255', '2026-09-14 18:43:58'),
(52, 'SIM-GATEWAY-001', 'JZ-JioPay-S', 'B4QELMslq2bN/xhkNwMOAN9dATnAxniVMNY3WSTqLrTrockNboCSkrpQAGintj6PfXQ/eZGKdvZvrLmwD4fKx5dZVj3MUFRQyHsu6kWf4jrlduzt+fx7Q6YI/jVgpeaXA8oG6CDV1lphPa34H5DWTcIAL2rOzBywkhW2DguSbUqQuAg4WnQl/NdyXJTEIsiyOXowdGwkzuVBwwBlyTTs3eujs1kniaYgXYNRQggaGX+JWCxOjFM338itGqtg+wkS5Tn6s1i4Z9uo53ciGUU771R67SVLnToNSD92RBo4rqaFs61T+yTwU24JqNWz4B2eUnZbQNZO7OOIbwzhAs141lCKXjkajSZQhMOnu33VNznYv1gNSHJVnnqehajPw7Ir95ntZocUTuARQdCpRTWCo7L2pE9wwHxOvI5Rkj9TuK7Sr3zgOL6LDwwbin60KHBzh5pxulvhS3IVjXliSE8BIQR0okzWnsq0wXrRhuMFfJo=', NULL, '2026-09-14 23:13:40', '2026-09-14 23:18:40', 'EXPIRED', 'e65ad112653a5d138f361a15a07a4ac6ebd893ba9dddd6212c5bf4626060c3b8', '2026-09-14 23:13:46'),
(53, 'SIM-GATEWAY-001', 'VA-TSAVRI-S', 'T4UkxjW9mAL8PujJVY9O2O5GF4b67ICZ/oLjxM/gnSAYGQVeh8ttS7m45RcfFsS9/KMr7nlOgyoalSzjxl+ziOIMrzI0m/5rhJcePQ/HBBtKo2zphZhGZA5QCsDYd9hH4MgpVmwe9ZvkR3Wb1ysn3/43d637JVJU46j7Z3Qoe70fCtg3/Fbka2aUDIWb+H9c66CzgSD/hWNIm4MOleVCFavSuYJy59wZEFvo9/2a+TH77KA4UQ==', NULL, '2026-09-15 09:18:15', NULL, 'RECEIVED', '0a06093eef7efd378f516c0126391491bff4f3187af7644f7733f17c94dc10d1', '2026-09-15 09:18:28'),
(54, 'SIM-GATEWAY-001', 'JD-JIOCPN-P', 'hogm0MoMhfC4hNIvrTEz9CzMA+n47FQ616C6P2YRM9a/tLo0saSETZPcib2XVL7yS3UVtGZgj7ohQqlRf9fi00ZyKbmTnMjFub6lM6+EhUPxs4lPmRXe66bhxKZmpWsHR/Gn95tzt/7IBMNTKTomhPpP3C0hPXg2TjRsiu9DARem//3lBAF5HtIyfmajBtmu4Zy6fiNqzfrWjLqH1HhI5CzZZpCbR6Aqko3JGDfzyykyl6Trfov1K6iXOeVQo7G28daQ7/xWxWb8', NULL, '2026-09-15 10:09:25', NULL, 'RECEIVED', '20c550af94ad9f475c173aaf9339cc0dabaeb647b433197e2b10831e85c9586d', '2026-09-15 10:09:31'),
(55, 'SIM-GATEWAY-001', 'JX-GROWWO-S', '22+12IssQXw3Ha5Sjg7DKZH+aVO5DQXlFye+6PGe+SKnCMHjJ7kfgv4QtPuzgYzlq1NK4DcC4q8xAihDWzei07vI9zxpjM+c84+Wmr43aqV+BVOuaHZZXh32iare9OyvRvHsmRSlJQW7cAe24dgx2lFh/d5Ci8kdwdVvIhpiJ1xU1urI6XU477xwqhwFBP0X4TjhDyczZ+xKhRSL+jUjHmuC8dNZsxJZ+drJLgDWq0ZvIVBLWvPPlQUO7RzT6mBVEH/YAEFbHRWACcfm8jAwFw4DyhOs5S86u41HoVK8PB6tBzMo30mqOgw=', NULL, '2026-09-15 10:49:31', '2026-09-15 10:54:31', 'EXPIRED', '3046f45fb6df6bdf8054fbbbea3c87449eae1b3ee5c472b9e9cb434e367b1e51', '2026-09-15 10:49:41'),
(56, 'SIM-GATEWAY-001', 'JK-UTKSPR-S', 'wHHqrKrGpXK6rA0sNPlFv4FOV11PJ2jE8t0ZD2alLm4wXlxbMUw9wbATl9wz27VskQmiskH+FiDvZc0HU7DXi9wIjNf9egDm2hSs3M5e6RpdDk5i5GHMmjC50Qx1b3//5RWghRfirudY0XF3GXkiqyW/o8TCEVf8+GwORodHP1k8nNEWBuLw2ZQ/+sp9nqKpBoNe6Lgr+4abIUU3wlEJj48Wnquyv2NTue863lKRywmmPmQivrPi0UFAP9Q=', NULL, '2026-09-15 11:01:28', '2026-09-15 11:06:28', 'EXPIRED', '50986b8a61b54ededd8e15d6499b5d793231447e915cf9f4bb02fb0e55721d30', '2026-09-15 11:01:37'),
(57, 'SIM-GATEWAY-001', 'JZ-JIOGMS-S', 'sYdonLc3gAYuRsgUKTCNuOsdaoFb5Dbw5FeSX6ucrv13pFlaU764dgjMy6/TYs+8eVuxOgETTC5S/rfpU3lJ6EZugmA5sh5D7IjZfFrES+0UsVPBCGS7EJY9UBI1NfI/MJN2hQO3d6cAK8EYEKap2dBKD51rVexrPFMf7i+N7Pe+mBE3nXEP1aL27xcatQH43n0NeAeY9W74LHnql2lYNkl65teqWmCSlqHdFJHGxXefBxubUc0rlmfT3LZnlSr0GJqk1nGW6Q0LIhFY2HJAqn7sWt7k5yv6OrjrN80Kv1XO540ca82s2W2wYQu+oRepnow1ZZqHs/brY4UEAcWwY/5R23ueDGzV0VU9z9TOIeywdn+PRh9KnxAYrnudaDfkwDvNqUWHesa4hfvn1iCMSPIEPWdGRHniD829slYaScFBWJZj91z2ePtzPDUsaQYJrub/P77MtPcKcbltkvXbWcJ2TRq0BQFasFAqZ1arMR7DycsJkc60iMKAhStV6UEZ6CSF8NOTNcOL', NULL, '2026-09-15 11:07:54', '2026-09-15 11:12:54', 'EXPIRED', 'edeb4cca7d2b39ab20cefd6844406dd19f70d0ebbdc9348a014c8692904c2baf', '2026-09-15 11:07:57'),
(58, 'SIM-GATEWAY-001', 'JD-UNACDY-P', 'G1Zim5GvbWk1lTmQMVVqIDWycy5dsOEnM/n7iwOzTD8zcNJ0WsSnVeW9OjOh4mlesx+Re7zjMotAvzLwV0PvEYgoI9Y9RD0HRSZH+EDnkWE0ptUhJCw/WIxaNkO7i9qC53dU3ifNjt+m9b0fNkRSuD7hSZIlaCGiCdZmSSGxHvMnaZYUgF7tYFhuRxN96hGdm5Bj8xskdyFeKw==', NULL, '2026-09-15 18:10:35', NULL, 'RECEIVED', '9d9d4f21f2bd2535668049f6f47ba63b9781154733df7a73d5012514583af955', '2026-09-15 18:10:41'),
(59, 'SIM-GATEWAY-001', 'VM-TSAVRI-S', 'xU+84PhRqzqvhxuA0VvnX5pqdbjh4y+4xm3xPZ/vJ5gfX2eppYxom+kMVHdpeBv3WBX5pd1lMwC9Ix31qJnoJ9kxVlKPAaWoz5kBRadmPyvrELIX43X49KKDsrrm5dyeECgUJSbGRIoJWLpzPrO3kqEE572sLhx7MHOGViJ+V5SONO883N29qS0o760k+9su7EX+aUmbk6ghG7iJZBYTo5CSotA78bl/KkqKbv8gpmN2V6j1yw==', NULL, '2026-09-15 19:22:22', NULL, 'RECEIVED', '1bb47846e5deccc24d12344ec2208311430e128cc07f755dd01b12d1abcdacb3', '2026-09-15 19:22:42'),
(60, 'SIM-GATEWAY-001', 'VM-FEDBNK-S', 'Ez7JFseHodUE8Fl0cwJQrc4uSVnw2Yw1BhPxNl3yvGftc1S+53HLkp7uGHVrrSO9hBMHlILw4PPpffzA+mYiTLxnYn5jyDMPQLvG6JuQfhvH7BG+oPtwjPU/KiZyhq+/4wurdFLwgKTeic4dQ3wcsZzv/bK+goBRrRrf79Nty8gAYmgOn+EXe8qV7YtmxV6Y738c2iH6Ju/AZkQ9d3qe6TCMoaojoWKDjp20xROjmbXm4Fvy+fME8Gxt9/0L2ezx6P83q7bARA6vCv1rvSYgbNR7aJ1JWrByCCGFnKHnTLUAvSQXKA==', NULL, '2026-09-16 10:05:53', '2026-09-16 10:10:53', 'EXPIRED', 'cd51108a185b72e5a39d4cbc09ba9a8914f7240f216bee2e5ef1bac5949b2cea', '2026-09-16 10:05:59'),
(62, 'SIM-GATEWAY-001', 'VM-TSAVRI-S', 'CDikBWg0ilHi23l6eyFWZr9FZCnDBde0C8nObKuoRR50H9Y1dnqEQkht/SQU6dI06x+TJW8WJR/JLDpod9eQpDmHFdtQjZKpJi9iy/SJSSupIxrywwt1Cgz0EQOy4OzE/w1bRoGIcCmuCUG8WG/hKGQ6DGrozhgjwHI+au0/s5GaK04klY65YiZHgUEkSF404BZ9G8KP5wxxt7Tw3B1yHS6YFvo0nqJncLhiZCscD9tTkU7wHg==', NULL, '2026-09-16 09:20:22', NULL, 'RECEIVED', '076067e843803a009631bec733856ea7db541a185db256036ee58c4da4767b2d', '2026-09-16 14:10:07'),
(63, 'SIM-GATEWAY-001', 'JA-JIOPAY-S', 'MixF5VBrl6tzcMo0/pJKtf7jZvos0iZObFAkuCs4IoRc4LEcSKCNTyHztkUL5XVL6pYpYhhXkA4OfbYCNwDOiN/s3gTl/rUuBJIhOg0m8XmjjB/6sOO0/7EU7fWSI66moXeIw83HGvbpBDocfMAi99ftd9XFWciBh8aU7Jn5ilyhNyNqo0InNkftSrrBo12denK4jhXrLhl20NKw61+fqNbTLcS/tokp/WjBaFFWrczuvK2h4Vau8cQHJWjbvwGb4P61Zt0r0cg32zD72DgjdUw1yD0ECNcFKOqAjh+c7b6LvyA4hFgEC0wMSQeJQxJmx3qSZkYYh+lLQodScwLslAVlAmg=', NULL, '2026-09-16 14:09:55', NULL, 'RECEIVED', 'c18db18469b00e90026dd18a566692c42158c3b1ab690645311217e114ea12c5', '2026-09-16 14:10:08'),
(64, 'SIM-GATEWAY-001', 'VA-FEDBNK-T', 'bzW+oUbhRAcKQvKCsY3aREBhEgeClcpa2Li/yozuYwq7Wc8t8TrZIyBubesi4UqrOBdErGq+JpUqUJkblj1ns+SCJshkNfwbrI01J6WlXYaJa/vx3LdvO/Hd/FYW8TuLrj1au1Em/t9NScSbSHFvwvP3mPN4P6DHMW2RpyzJBiKGogViPTSnHyqB99PsTWUCjBFSOtAT4E2DTybCGGEPTj5GTok3M8Yv0Mv6Al0Y0x2aerDJB7S7tKDZDr38c/Re9cQs', NULL, '2026-09-16 14:26:36', '2026-09-16 14:31:36', 'EXPIRED', 'f394e223cf5b4369c029ce54eb32decf79de06678d49c5b81a0d9482787efa28', '2026-09-16 14:26:44'),
(65, 'SIM-GATEWAY-001', 'VA-SHPRKT-S', 'sTvCzd9t5B2W3jnjT+v+G46j2orN6qeMWhcbM5PdSxUhTOWkUgvx/25FkrCyjUAWF516G7XByQHpZd+xXd6cPiEkSCXTGOWg0pJ1wJjeqZ3zIhgovupd4+Z5x/efg8x4twmA142AAFG/0eLls6eiyBqF4GAMNTBn35TGQ7wsKtFkGgFKzACTevS/P6tuy5q8oEGbaHTjrfu/qkDbohmcBVl5P9m8xuhn0DNoyg==', NULL, '2026-09-16 15:36:36', '2026-09-16 15:41:36', 'EXPIRED', '1664833319f484e3a7e768c9ba06b97fcca1d80df06e47f85a7a993099f38d19', '2026-09-16 15:36:43'),
(66, 'SIM-GATEWAY-001', 'VA-FEDBNK-T', 'jpvEUCWgtPh5tFLzIzzxRAfnT7ONbFjezy99m5A094hnGsPX+PkPQY6YyTRhysiCCm/NshfEYifldGUl+mochcAZ6fs5aJMxgYNmjvywJfmPQa2FcwWBpigwElRGn/MQzgnFVCg9VZ2Q9sx29xt/3DVXXhe+FAnGqh62SSfA8KRivn3oY9NRSZjKHpcWmspJKTRsi3BTLCcHDVkbAllvr7ARFkmKbSJqLGG1m7pQvHWQlmLp7wANu1Gs+fAzIFxEjvw=', NULL, '2026-09-16 17:28:11', '2026-09-16 17:33:11', 'EXPIRED', '03e28f3e95696d702498f9096581b22e0f5f504ac261000a02b4802a289942dc', '2026-09-16 17:28:18'),
(67, 'SIM-GATEWAY-001', 'VM-FEDBNK-T', 'SGSQLRGxB3gRgoykmzS0M4wt7+HIqJRDmRXHb8k5fvN9vpZqq8YE9XtsP/3M39R3ui03/ter/0KnK9TdtbkKLCtBErXg4r4SFxk0jxYN8d3YjzLMajaLqOo9vn6jztCNLtg1oD8q2MNOKQqlC9JnHiHV1WHFVDAP7EytK2Rh2vPdZjt9/i/YP7R4M/QjSn20fFyVbqoLLO8q2ZzzJ1gTyDNOxD6vJt+UqxnOoWJOOcQHk+OiDpsabOo58t2mmQ==', NULL, '2026-09-16 18:02:02', '2026-09-16 18:07:02', 'EXPIRED', 'd94e7c2ed0f666d017e5eb5b4e8ae74f68f43a1dad16667f829b7451ecd70356', '2026-09-16 18:02:10'),
(68, 'SIM-GATEWAY-001', 'VA-TSAVRI-S', 'anRDvdcJ/nJTZ+TpedKpYoy9Nxf3i57FcI482+2CzQbKUjRB9Fq3gOXPe4D+arBvHvVzzGPb5Ig5ft2QsrMAuvDKKr3Zu1tvDx3ru53RZ/YJeV3qyB7pgSpWP/7gT2jeGV8TcwkctMSfjwsL3HmoyvaHVbN8nKx7dpBoUBoAcSA1OGy95IR/s768DRhIMxJ3u7exW1Qgd9I1L9ZvIGCMGUmExxxzeFP8c/EZgXCNZr2ojYYtNJVi', NULL, '2026-09-16 19:15:12', NULL, 'RECEIVED', 'db5459ad319dd142d8591bbf838c8b2cd4668adfbb6f0de086e0f54fb75fc394', '2026-09-16 19:15:32'),
(69, 'SIM-GATEWAY-001', 'VA-TSAVRI-S', 'MLZ8V87ZAM3e4orBDtMK8B39drGnQWKwRQzzDgU/lUE8Rj/V2EKyouR5LREazjcnUClHtUXobWDSpIa/Gn8QA/TKWjhzjuxpm6avXvkqd1sZUIkPkmIwL+bapMLD0PQSGjG0uYhglCxt6pwQhLbpNeE79t+R1Tc25wIaAsnfGRbRc8cy5BFI4jGnhwgsZwUJnLnA9D8rR3G11LcpMhfPuQT4LOOlM5SkEE+X325JIpF2ksLq1w==', NULL, '2026-09-16 19:19:11', NULL, 'RECEIVED', '66265ca8dba04a8da2a2e4864b73e24352364114d36c85acaa16ced4d1f5522e', '2026-09-16 19:19:22'),
(70, 'SIM-GATEWAY-001', 'VA-TSAVRI-S', 'DjkGSd0rwj1xwmVQ6qi2C2gNsCMut2Dm5Ysy18qh+YmSXu8PzUG7AatTdqMn6y0OeCK2u9GI5LoVTD/w0QweV4KoV2FTMFsIjLYPKXd8bFWdLCn3x0NcY7cP9j0e41OkzxqI4RabWEQeqq4jNbJMwyND287PKWRtaqoG0FKfr+kjn4cn7CTA5yelGscm/1BNJcJsODHHp4XFbJCrRIvxeby9yVzoRFfIyk4oQUNUrG8lIudYNg==', NULL, '2026-09-16 19:21:13', NULL, 'RECEIVED', 'f8e2206beaed70b9368381d0816b5889e97f2dd2bd8ce3ad9323266f43fdb9cd', '2026-09-16 19:21:22'),
(71, 'SIM-GATEWAY-001', 'VM-FEDBNK-S', 'GUguNnUxHLT8njfeX8Dh/Y7RPPsti/W6aGzo1o8o3zqSlaTYplh9TyMIk+mSvkrVz5WmGpImrKOzZw3QFtbpw5BuY5uFRR2pHfuYQNyWNllkJiDFOoOhaal2Nck5b/ZRl8bZSGjqQVWQYW+Lw5zaflM85M63c0YePFDeDzU9rOxKinckCV7dqYhpD1cqoM1v97wAIsrG9mBkSkH3KxIrWx7NxroIQhuIVryRCyc8qctXt/p8ZTtLDlI2aSDE6y+yMQG9egIUARC7jQTmQthnWXYqgDuPmCZhiDgWxpN4c2u6Cg==', NULL, '2026-09-17 12:12:00', '2026-09-17 12:17:00', 'EXPIRED', '10b1b5e18b3c40bb089c3d0398a594724564bff40ec0f14610cc1a243f96daaa', '2026-09-17 12:12:11'),
(72, 'SIM-GATEWAY-001', 'VM-FEDBNK-T', 'sCdeWfOE/nzLjnxm6rmGnXuqn2+E4ppyELUrZ0kSvbwOG4U2Jdg+rH3rHT38Hp8wtWTvmCJcVx9gL/8ioHy/iAz5km/pZCoO5KbluQ9ZHWCKW3Ihaqgd3qQfWn7CbKdOQuqSxIavsGkRFKwp6o+uMJRyKKR+c8yD9iHKoMEtRoeLdejQD8VMm6f56+yU3TtTguNdli5oaoXAjdv2mHH55kROqhbWU0wPj68838M1P4E1TM9ZEnwpU+7Suxj3xD4cNyzT', NULL, '2026-09-17 12:19:17', '2026-09-17 12:24:17', 'EXPIRED', '7f0907e55829b76ce1629064d416a1dff7f161eacdab4d4bcebd259f067b6993', '2026-09-17 12:19:27'),
(73, 'SIM-GATEWAY-001', 'CP-AHAREG-P', 'ErnqVivLqjXaX1zSaUVgY2fJWLzkUstehAD1VzBoOrxY4JB6kbiuIjOgP7vpqQawUpeDekTyf6ulSHEAgXVNbdnhgl0Za+/b4+bQZ2oQo/Prs6XYH5/5EizQQ5d8EdPeYW5TXOa3afJLCHr9GRUHskS2NzU0CnwB1Oa57JJxLbC4du26VlVptq6r8p3R+f8+G2adcyA+Ti+80L8ZMQ+tV07mwqcgwUzrWZMd/GFjiAg1JU66pauww3YXaqCfB30KQqZK', NULL, '2026-09-17 18:21:34', NULL, 'RECEIVED', '1fe131f0cd5fffd4244f8d517320eb296167d6afc59ede19ccf032d588597d42', '2026-09-17 18:21:39'),
(77, 'SIM-GATEWAY-001', 'VM-FEDBNK-T', 'ZjDtuWnc1A0fiMVRf/rvMnC7lqsQie2FXBGc64e3IOk8WD+FVIscn1AUBeaK9oZZ2EHnBE04jlPlWin1+R9FpL8jHAVAV8diuaRslx6e8XD/ZTrVl47vUnjmZFB6NwrgO4VxD1K/QQ2nBNrY60B05RU7HV3vJTBGbiaw1y4sS49X9Y+pRWxUjrQmAapI3cnVUNRah+JzUn3kD3RuSMziyvuX757T8LIYKh9ERQ7bRhfvWL4YWjBfbW3GKhhEyH12ZA==', NULL, '2026-09-17 19:43:13', '2026-09-17 19:48:13', 'EXPIRED', 'a12f431770a26a39c6301637c049dfb481aa45511b680075caff2578043ab781', '2026-09-17 23:02:56'),
(78, 'SIM-GATEWAY-001', 'VA-TSAVRI-S', '3bscdpAWxP8oANpd1o1dan2axedG8NiiqzgNkOK7cW1pPMv7yoBJYpQ+q4gLd1kGKd86uL0JkbTDQqH2WU+VJztS3avGTPdQfk6L/ImugRK9yr2vs7BmirGWH75fYtmXF5mJg0GhDhbroJuzOJ9Jf2sf3FDsDI5fUVqLc2AJJ101MZ+zLatnbHEeWPsuKnTKTV9VgYQdklg7pxmZc80NSdo29gFtFgSjo07uIhIvfny0fJLhTg==', NULL, '2026-09-17 19:43:07', NULL, 'RECEIVED', '2660d4cf794d6a23831cbd585ff6ca9252d26f75267dc3795b92aa8dc486b9e3', '2026-09-17 23:02:56'),
(79, 'SIM-GATEWAY-001', 'JZ-NDMAEW-G', 'Sk2gbjjUzkmZp4GVVB4ArxPYvFCWZYFwNuGJ1b5f5+v1XQ6UT6S9FWGUvyaKFNi6PGzDn1pATScdjc7qsenmTFgfkCb1h6ys24k77/KSKkbNXENGt5fwIyZvD9V++WOIh7QQm0eYXr8I9deTVZpgCgK0Qz12rW71Fy+A0ayZEViyZ+MsHqfYKbaDi7pYgXFDMMyFCBByMtlhqBTQxle2ZybDpzRIwZOnv1330muqpRtsgMvzJgcaPhh84oUSPdLuFJmbyuzd+qHDRH8pxeHAKSQDc/TMDyrontItSQGaDCpVjiYIIDf2pnxb8VW5v8T5tVa6EbK6DakxOlCblGYEVNE+JCQm2LsMXJ5+z2AZLcTHJ3CRM648+3LI', NULL, '2026-09-17 23:02:50', NULL, 'RECEIVED', 'e479030f42c9983339cf29661c34ed37f58116841c3ebfe7cc395984e0435e31', '2026-09-17 23:02:56'),
(80, 'SIM-GATEWAY-001', 'VA-FEDBNK-T', 'om5rb96mfc3tIPH2ED+huDf430J+re4+5d+O8q8GWnHGBf/ak2Fs5VcUfiY9K0pzZ136XLYsx+pshnYWMVtYZdtcI2dFHRA2Wv9RspeJzWsdksf60/aNkjR4cdlpHjD/4AO5T2DqAVuRBfFLSIqH1f1saZqhkQXb0u1nQsZW73bLjCXLZdwbw6/o2+AQfalXxhpMzxM6CAptHPjxVqdbgsxWzciSfdzZ+Rv9dgPOFkkXjmloCl1MHbGJlZAcXzC75l0=', NULL, '2026-09-17 20:52:47', '2026-09-17 20:57:47', 'EXPIRED', '2b88f001bc1e5eefa76c1761b28b11dab33245ad94e39ee41c6db40342573a98', '2026-09-17 23:02:56'),
(81, 'SIM-GATEWAY-001', 'JX-UTKSPR-S', 'tUyFDiDI2ZsIUN3kVDVg4XzT90umDkyKK1mvjUqFLAybL/32kO4FhqQVSn0jK3I9+6p+a3Hr25INLmnMSAjxwibJSaTFTR0+AM0T7AH/ufFwlaHljh2ZsE5Sx2ZsUMoOCTfc5nb5e/VJyrxRsmUzOJC5MWr2/cQ61PWEP1AgEFlFDs2qNW3rKPM6K+L/gsiYE/tkwJkw5p3KE2F669EkVjZbOM4a/ITIiqUXF40z5HY=', NULL, '2026-09-17 20:52:45', '2026-09-17 20:57:45', 'EXPIRED', '6a7fea500e3c9426248f5f9b2436c17ddfbb82ad05e3f39b20c6ae268671d36a', '2026-09-18 00:42:31'),
(82, 'SIM-GATEWAY-001', 'JZ-NDMAEW-G', 'vetXPdZB8mmQubK1IQox++TKxHIWsjECuZvk+ZjhRYaTGYB0c+7oZfmT5afd/CoVJR0io//l1xpYrE+Ta3BlauEmvQNsmGVNcxJxeZlnU2CSi118qIefaqlFHKj+VpHkRbr6kdd18dr1X3CB3K/a7loEtl++M5Ad9tZy2eZfn9Tw4OjRmhP/sfL/Leo55pPga3c2swUUZHW18Pnyfdj6AJWJ7YuFJXVZ9HYCTnlK5T2gKmt6gWZwH/68flB80r9wL7CwtXR0u6mJ2Ip21ztNzqsRQMmyFzDZ3yoS6aWOsiYpyGG3xMUJRLyQenTK2ugPHN8EYLhNNCFdsiFt8acRYhvN20fmRY38sxwA8gkrfA==', NULL, '2026-09-18 01:47:00', NULL, 'RECEIVED', '646385a1e7e3f5a8d5f07db59deb63397717bffe7d24110f898ab04ac788baa9', '2026-09-18 01:47:04'),
(83, 'SIM-GATEWAY-001', 'VM-FEDBNK-T', '6+wBzSTOK/ajOrmNlA6E2PWWE5Q6JmGGRgU+xUW4nXewG7/6qfZ2jPEPZLUoqXVFrsO6mGOUCqoPx7D/GfKHLdw9GlqwAJ4LIXAmxIKQURl+pQz8dpN+bOHc4IjNuzCSXFC16YkKJmGZlY5chwGvho396fO8YEOZrYDFWaQ8K7/5GKbmaFhIAtF4/H4X1595YXhdKacUvC/GjnD5AdM1Cy+7zD0hWkZHBXRDauzAcLmqkt955f5C', NULL, '2026-09-18 09:34:37', NULL, 'RECEIVED', 'd55f52688b4272c141bf4f9f530f5ed0e63f9dcf527e75bf048b8a596b44be30', '2026-09-18 09:34:50'),
(84, 'SIM-GATEWAY-001', '917672006760', 'f6kxW+Ff4s6wFG1m63s/bhc9p+hWxSbhLl39o2O4qQlE7YzGo6n9AmvgAJ+0ZnAr5oBp9R21aLsCdtSDw2rAk2uUf0NIrP6SSfJ4PV0xgFuxec19JrSCwVxZHBubp4Ww+KwgICmXw0T6JJMCmcpc0AumVpsHEz2CNReL4PoVTCs6aa+IaoXgZ9USgj57bkSPGQhkwU+sFcPRjAm/Cl2wxWYI15cT3lcfg8om3wdCQdtL', NULL, '2026-09-18 12:13:57', '2026-09-18 12:18:57', 'EXPIRED', '6e93ee4e18ccafb5b2a8876b48b01a0319e77d007fdea0b60407566b036cb8a4', '2026-09-18 12:14:00'),
(85, 'SIM-GATEWAY-001', 'JM-PVRVIP-P', 'BwFmfiiwuo8pofhOjsc2ZY4huAkf9UkynCo84JU+0PuBOmuOsRofcDLa1WQEaHfYMyCUeQ0dfRuT8x7aroFJWOjzwXLNK0pMyOW46pSV0DG66DEz+yweP0ZATAlr3budRbodwHlXqpy0ldY1cugSEiwE1MJ0Kmo1MOdJOobsEwSNa/W1hqx2H616h8+xvKToRj2ykORdFH8rzMUtYi4gM/+h/KxpywFtMQHIZ3vo0z3IkKJJKaSe', NULL, '2026-09-18 12:57:14', NULL, 'RECEIVED', 'b05e90bccb2142065d5d82657d646464fd3e68adb378db388a801930bba465ac', '2026-09-18 12:57:21'),
(86, 'SIM-GATEWAY-001', '911408367661', 'qHIQnknNs1jOUrOrLiOLGEzlP63JNKDBAREr9AVi7EiQ4HiYwArxfqAI+NQ9SH+wS9wUOhXYO6LkA/1nAcBBaR2VYdb0J/nrT/cRmeG+SF/BwLyt3FmH9mfyFM6kpHvsBfRNJalBx84Td9B2Ia1uOiZduh19VnqmMqKDMejFC2GSI3mQJ+BejMbVuIB3MzvoLXdS6X6lgcyfX4w1s/Ch4xCSOsIw9qIPwAMEnlUg2GHA', NULL, '2026-09-18 12:59:18', '2026-09-18 13:04:18', 'EXPIRED', 'bd0ea974878c42794f80105e30e51176a393de1ef62c049e2b24e4235199627f', '2026-09-18 12:59:19'),
(87, 'SIM-GATEWAY-001', 'JX-UTKSPR-S', 'B0etG3/T3lfC7FFIB7nQusGlZPfg5RFKRxUDHyiYvOc8XPWp+A3Ak+ZqeikaR8LSnfQQaN/k2+BVcQif72BOAq7zep9rFfbxBs0ViCQ8XRf6FKFv0dJWmUfnwKppgC59VWITfqyHY+gfA+19CSJMiY0+7Tpr132TuOe4SUTBkP2qsEgd8dtokM4CkcwIIL3Zbbvg9IFvsGOSUtwEbZPa47JrW0Dz1NS+H4qX4NFvqDkpZ+sJy/I=', NULL, '2026-09-18 14:25:34', NULL, 'RECEIVED', 'a508beb4f90eaa98a6b6e7e1b7d6d70b966ad5fa0a9ae3d03ace20f547b36077', '2026-09-18 14:25:43'),
(88, 'SIM-GATEWAY-001', 'JD-JIOGMS-S', 'JjCZd57RL0tuDttSvdyTyzFhmsbzCYUOEO9OfiElmeS6Yoi+o26oEnz4m4UdAgK+SSNvWjKRBiy/oj3TssJlcv0tXpxKHGQxxI4WE4cw0iP+Ko10lnofP89skSJDV30HLfep+yyxGetw9madl6xtlXSnqJLQRwTjGwSc68Kh1zHTpRDxy2d362FDIpraN2rKma27aPQuf4SlTZN5g7L5jXNB3Ecb7oLAMIRszUwVLCeZv6K34Fuiz/VGVRw=', NULL, '2026-09-18 16:44:41', NULL, 'RECEIVED', '164711a18fcd1cab648ee8e75e93a6da5d18109fefb348f0e479c6571b8e8d2a', '2026-09-18 16:44:45'),
(89, 'SIM-GATEWAY-001', 'JD-NDMAEW-G', 'I2bY/NjTVIulcrEyQcKteILmqQGQYN4N5aZPl84gLmvLJIixDOXx4jqKShhCzvNyJrgQWVU6RBPlBq8jVNRKSu4KTy3XPUPXFr6tfJg/prtNPa06yiPATWn5CxYb37WkB1El5D5ehb6fjPyE6NpZLAbUjxHvCLYT0zaD24+OrGC0iOY2xsSrMzBB++a8S1tujFUIoBU12g/2ADHhrsZ1Pwg0wnnRJDfgUOG1RG98TaX0/g+Z8NuY7AFjApZahCO1Y43ICghwyXDfHmhhbKKyGOopYzGkxvj4zya+pyOXsrEXYx2KmeGZChZY7b4vHTYBcKKw9w==', NULL, '2026-09-18 17:13:31', NULL, 'RECEIVED', '539d03f5027ff20815db212315559087bbeb5f99246d9e970e83270ef2e40000', '2026-09-18 17:13:35'),
(90, 'SIM-GATEWAY-001', 'VM-TSAVRI-S', 'NAUk1JKhIf67OhOHps858VuIZoirmv11mmmQ6R17ZOPTv/2PnyCUWtFMsTmAm3kC07EJQ4KYlMg1u9Hchug6OP0gkgM7s1CtIRMT3NJtl8QmlcjqJEJ0+IyNFojgz6UH3ZZbTjap8W5CZ242f/a6mG3iPkBa4XuA+nTPraZorib51YzA6pA0oo56Pp2Q/w1UWb81yY5/Nti6K1z9FY7kE8yJXnflYsp+5WmTvj9JvpMpwKC4jA==', NULL, '2026-09-18 20:15:19', NULL, 'RECEIVED', 'b8c5fc3015645eaa0b0a212cd0c183f872dc2721dfa9c5e7015b7233c7a6d732', '2026-09-18 20:15:32'),
(91, 'SIM-GATEWAY-001', 'VM-TSAVRI-S', 'zUOQ4ZezL0hhW8XguD7pAE66kQRVyFZoyHX5dAaYuqKnOspJI4MJjxmYxfcLJ+BWKDF5YNt86+IxaginTbT2PrPZP9fwv7sL3VqM/h1Hrp04G3udp7x0sDVlIe2emuNV7+Bb1smFXvIeWtbGjLF7Yi84TOZFJEcKy+JOX4dsjC7sTgkaM61E6gZE0JYf8znT4rpoZmTduEkAXs5Qeh625V9pGyYbBB5BovX/xNZTTnhNPagLAQ==', NULL, '2026-09-19 08:49:08', NULL, 'RECEIVED', 'a92419b562e83e36b1d62f7969add81fd595f55cb75f5c73ccc5bdf0f35dab4c', '2026-09-19 08:49:18'),
(92, 'SIM-GATEWAY-001', 'JD-TVSCSS-S', 'j4BsTg4C5G6DjOlNxhZVxn7agct4USuSZm/9yO/NjELENE64rCTezRnu9N8zQ3f5iLioMbGzee/zJAesJw6EurLZ+3gqiwfccWDlMrVRBpWyOPAfkUDQCAOL9Xmvc3Gxrs7Y0iqE3jDK2jzOaQ5gPf8ktP/Itd+phyZIuUt47JAxG9HZIXMIkIIC5keNuf2pMlZmZN5TA/fBfzyQLc+m3A9tJq9vr6WDlp0Y0Ka1wWjVqUJphLueHHv21KxU', NULL, '2026-09-19 18:13:49', NULL, 'RECEIVED', '30cb75a196e498ad7090f956f3048bbd2afe961a945b282be06ee24c3007bf18', '2026-09-19 18:13:53'),
(93, 'SIM-GATEWAY-001', 'JX-NOISE-P', 'krjtA5r34KYsB/7ayEEHciuS0geN9h9S2jN7BQHQ3Tldt46VhP39peJ1U8WMtscf16tSnJZbt8qAX1jZmAcNq/8K+aJRWj7NaifZGV+wfuEjdzRhHSHyxs3P8JTQY5OzQuaDkbc7HD9QhiQOSz5rqfE8j2Q44kE3z2JtGGJRpeHyNKV+sPqUToXfQu0VkcZvzHUlkDhCKuQvEjPjYglqZmrLyVMKvqnaz3lUUDFQIBJliGFnC1/Se2BLLj6lWyAAC8IOiUrsYL4=', NULL, '2026-09-19 19:10:00', NULL, 'RECEIVED', '1501a63767a77ea6ac32e920d0f93533180bb4d05d1a594d80aac269ebcb856f', '2026-09-19 19:10:05'),
(94, 'SIM-GATEWAY-001', 'JM-TSAVRI-S', '+dt+QzehCDR0ji2tbl2Ayt1YP0xdLaWN4kdBHYvmpX7axX0mGGCYUGIpfdCRhF3wkHjcre+1ASZQuurKDZTRWkXGtKvLsuue0hhYPD/riSHZYuJEKRBdTSrPkfAx2b7s8t58270LDVuqAT1jQ6f0KxhY7ONGVTik7wbJtcjtboxi4fk+flsSJGOan/eT0ld28jcipqEeslYTDpWrI5/30GeKKSfPT2DOIJXqjEQrfcC/bxDNLQ==', NULL, '2026-09-19 19:18:40', NULL, 'RECEIVED', 'f741a4b6b159a73093230351f3378dba892b3aef20b72c2060b165effe3f70a9', '2026-09-19 19:18:59'),
(95, 'SIM-GATEWAY-001', 'JK-SBIUPI-S', 'kGD3H+zqMlZdul0OYfqJjnBnmOApbnKQS5d501A+ez5gGDEwWmslCHPGKJsinbPvNjf1MVbZeaMiGZgHn4XVk5MfY5bGPnngQokrr1T7KgVUTPqe734S0ZV/tj9MP1aklAcuCIICWtRjKIbygJZYXFSwVneLNjq2/R4ELDV2PutSdRyGpilIKPpOJR747cLl8mu2YC52lIDgwMRtj8JKmodlPYjs98zZwpjMY6RW9alpSYGJ0RO5Ewqcf3T6/eyyycTw3VrJ8GraGW+0IQ9uKv5hpYv00mMIfoc=', NULL, '2026-09-20 01:35:03', NULL, 'RECEIVED', '3fd3121cb1d54de48978cbb1818679a12accae3a7f63156e278a8b6651a8cd57', '2026-09-20 01:35:09'),
(96, 'SIM-GATEWAY-001', 'JG-JioPay-S', '+FZMXcP2f3G9kjNGvAcX49AnxndNGvtTzTjNs0rQJ+Q4X+rnKQ38Sz7uxvapIJxMs3H7a/qL5TneSIOMgn91TT8WbE6rHRx5Zm15WSksxPE0uC5XM32GnKZ2xCGUOmQpRcniRZFjquT6Zwsyi3ckgNpyqmTdegXqP19fakT9Rp5EqEFnMOMwxL4DzK6f0i+jR4VlNOu6qeszHKvbOKQ9B0KgSyPnrrVZPi0Era95R9SKM6cM7iXvpzw9C/xshHOJbrt+VyWzGy+BSYCR3LP96OmZPdlbszUz/Fres9towoyQQYjYKy9uIAhV0/8sbE3+Dvlrg0w21vJ0Dfe6WoyzAnwNMsrPOPv1LODv34HJbgqKpq9FA5zxNcratL15FZ/+Gv6f2qeKXJjofgjBpwC68jdB1OQWMYDWKT0gXZwiptFAjO22gZt2vucfKJzSMB+M1hDdEb5NP0lOex4NOmhtmvA9RlZUsklZvKRb2yqbSvb8GE1GYvcRrd9KMO0z1Ip0j0owiW1Fh4i2YrntKMM8EqLhjAG9tlFg9YRyBMgLQ+UJ0brzGyGkSL2A4GGrzkJRJaCCm9Bsy8GdQ7SWygDkwANbXkmNm43q7s2xZgoZU+q2YYqupCwnP60QyqJqG/Jiz5aYoho89zVRL/UPIi9d7f2dlJEP3X4xeYMhrK+IZ1pDfmgJld8DnsrOzCtQiL9XwcYi8D+0UUq+MDtFqe18KWHVEF28W/BdsqpFBgYRCpM8Qdq0u/BafdFcrE0=', NULL, '2026-09-20 08:46:15', NULL, 'RECEIVED', 'feb32b891690a7b98ffde4e1c937637c6ba2a4ad98001078e9d96d9d392aad55', '2026-09-20 08:46:24'),
(97, 'SIM-GATEWAY-001', 'JD-SHPRKT-S', 'Qk7zsYR2wh3rgSpvVbkDnnSk4F0co4s3M28+B167oMeGPovS1jd5mdpfcD7F1tmx1uQHqc9uneZwLTxgDouVe359do5uvXVWMHYRGF3vgjjw3M7ijraOErdUYawArYyOAiVR/bxnee0lMmyqjVmBf042YlESSAAV1d7BfDTfBTQCs1TXrDnwIf8liJsHXJP49lJuvoVYYq/lTLv+2RIWXh9LqNuWRojtqVBd7Y75Vor19BbFpSsRFvKlc1PG', NULL, '2026-09-20 09:16:13', '2026-09-20 09:21:13', 'EXPIRED', '88d6149b84cb97018c8fb33bbc5561879acb8248454cb45aabdc9f4ebb005dee', '2026-09-20 09:16:19'),
(98, 'SIM-GATEWAY-001', 'JZ-JIOSVC-S', 'j/VhRAdGC/LlEB8tyVm0HfnhM2W7FH5bFoWyGuGF+WYfNPzLZKnadPl/CPM4TJTDKmBKqpBwh5MU91o/DCAGca0BEK+9uxRKlyorHFJfg++qguP86e9KVJZrpz6hAmpLHNkzQM9i0dF8dJQmt4OWDYFyMKXmbXfVK6JC3nKOx0Tqq3ZkrtSdkV5K1LUa9u/Khj2pByRUN0CaPOB9TPoTCwz/Z4sVkN8/QCFzubPAgZiqoOL5srA90bB3aXbwTjnx6bFyobiHE045akb6O6Too5rdMqPdBm9yfK23tzKKBnMQROy+Gb1mZ0xQyF0VF5keF8VdHIxpI4uZB/ouNt/Jn0Pv2Cz5Df2xsqpboqvv6oZaJusnj5Qo0BBKLlURylSHY3+IHf5e4SWFxZA9MG8hs51f8wz5y2Xl/oufo4Sjhd+RIbjrrIriBvesuj+cJeUV6/LJQD/zxzUyuSCRcyrxdr6pDH+38hB87CX/QwLHD3R0wT6CQzvIuzAa8ewRR3gOn1s/Sio23wlBBpXCjC/G2R5PJO/9KfWrb5XBdxA2NMY1CuuChUD71WiAVcgTfZJhw1duu5UnfpmgeoNyvl2RQUHe6y3hQ70EwxA=', NULL, '2026-09-20 10:32:21', '2026-09-20 10:37:21', 'EXPIRED', '2f27445bcd57f517b94d75af8e729d80c9ec457e1beb361de22f294808e97281', '2026-09-20 10:32:28'),
(99, 'SIM-GATEWAY-001', 'JX-KFCIND-P', 'dF2W0BxEjrAgVggFb811zrbHMpW5SGzSo7sNYbbGYAMTq0GXZscF9kNc+LtoaGlc6Hv3HVIQyDtGiQVew8EJGpPBzq6PuCNW/H1utmllT2Th2cWXT3HBdvqxapl+FhdW1+5CNiIUDVez2M1gnptz7klLaNha+kc918xEp/tFLBc8cnwkTTP09r604kKfbh1GfeP1GT+3EtlSzBETNzELwT7F5bjt9/O29jBsE3e2LFCeE+4h', NULL, '2026-09-20 11:42:30', NULL, 'RECEIVED', '0f8fcdd4d44b653cefe804ac2d2da50382660ae70ed5dade4573bc9cf6f6dad3', '2026-09-20 11:42:41'),
(100, 'SIM-GATEWAY-001', 'JK-SBIUPI-S', 'lEx8SEmRYlBolaiPOwctCM2Yw9LJUfXizlHUrf1AxL80QKW1LH5ypdy12dyigbtSrXvK+qaiAIcvLkz1GULFV4OLlnRnfGlaYsJrpsY1WjwFmMcFg1IJdY+i/hOfb/ueENC28WaKqhIUxnxVGIvXTi4y7d5SXvfV9I552m0iM99gmSTLCsqALfVwxDdYeIFuxB4Vm/PdIhOq8CHvQ+j8NizvcakRBOiCdEJ60f5Tm4L/lzQhJ0WH5jDLqd/gcANth3JdU2y6RwUT6ow=', NULL, '2026-09-20 11:50:11', '2026-09-20 11:55:11', 'EXPIRED', 'f127e5ba3dfcb84d8656579314516b345d4dab90310f1d254aea40a29cf5d6df', '2026-09-20 11:50:23'),
(101, 'SIM-GATEWAY-001', 'JX-NDMAEW-G', 'bdBHR+zdx1+Mx+Cq2qajPayHhD3qq8+ihEK01AYE47TSCkH3rxJOVcMTDk6w5VgsujG/vl0XtVsMzB2oDoulmrzubJmPWGt3rFV7rTZ1/3x3gdxS8RPbpgm1KZBiqMV24WQqSCzWv1ZLklAv5bgO/2PV4FxlD9Jjn4nqDJdHNmW1zMoZ7KXKZLyfgXxZoi8p1qg8+Ttyy3ekCdre5B56Y7JKnYw5arQm40NKds/y4ylhTDfD9eWDfhs7cb3rx5CpQ9RP66SOH7aOnTx1GOEyIu2MyicCHs4trs9hvStw10+leExISAe0CE+5NNTmlpxjtr7tDvooQCuilLEK+Sm1/hdkurdJUb5MfvBXaRmWYHgg++JfTQpzLlJ8eq3H6CuXFZWUhdBB7lJ3UtciHw/0', NULL, '2026-09-20 14:59:39', NULL, 'RECEIVED', '1da9baa0fe2f5364b7310a2217d99d986c5db3c3edf65634907888f71d594323', '2026-09-20 14:59:45'),
(102, 'SIM-GATEWAY-001', 'JD-JIOCPN-P', '7GD+uNAZ3ViA87kt95dxLBamJZsRF24BjSFNh3sNzuxliqVlnatS9hcL1B/nFYjzPfczbuNhI0zoQ++qTEbISR11Vu9dk5nVD/RBStU3FN0l47Id3/9hG/WlS5MZ5HMi+dd4OmIngMobDtBrGx+lhs8LSm4emIBE7yJ8ehp9SZB8iS6TQqgO4XBaPFeLsN8i+qZQSllhFVmAa0Dwdng2txK3TCoXRFNj8aKt/RLWnT8XRT4PdAnY9p8AntA=', NULL, '2026-09-20 16:48:37', NULL, 'RECEIVED', '1fd59db0b6dd74ff521e54486269a36fdf56d9d48b3c26b67cbaeb578baadd3b', '2026-09-20 16:48:46'),
(103, 'SIM-GATEWAY-001', 'JD-UTKSPR-S', 'A9f4A6Ahlp5NH3LOLzcziTW0SmYM7X/J139X0Iu/21YxcTzdAr2Pcy8QD9Cfm07vbGqP3KrOshYj2ERq4MBmqStnoiRqajA7pA9nfSBaK5tcpGMoa3CYffTsHI2Ardwy6w9aOb5TroFoERXw+a6PgnE+ADEbBQPRtoa52eNZ+GKJZJfBtLBnmkZn3SIpFZTaQum3JTJNI939nRf+3EBCar1icoOO3MYl6kJ73Mi0asKi9nH8PsFY6ksC7Dk=', NULL, '2026-09-20 16:50:58', '2026-09-20 16:55:58', 'EXPIRED', '32601a98f188db70661be7d4b68797328450373f389897c43f006b172a6f0e2b', '2026-09-20 16:51:05'),
(104, 'SIM-GATEWAY-001', 'JK-UTKSPR-P', 'L5iUhJ6oMP5ise2xdR+fJyH21XNkTcC/vg3UWLJLWPm6cVtlrebdsZfFd2u6T95oSik6CudY3HmJFxnqNrbf1IRO08OMoDevA8WNtbOk+Tx8XR86k0FRGkevv2xj2BCMGguQZseoFfMPGt58AGjuwiZDLhQdR3cpRx796qiaHYI37o5tpCHX8nKsfGhs8fxkxtaXqUEPvEYszz/AvnBCsAgWtI47aZq7R+1qoyZHlfHdmdg4wGCIs2LhM/IfEPA0DZ88HOFZvRWS+3qrjg==', NULL, '2026-09-20 16:58:48', '2026-09-20 17:03:48', 'EXPIRED', '1d32f88aabc14b3bba14d91f13fb996615e2ef1b41546db1c6303e5c3ffae547', '2026-09-20 16:58:52'),
(105, 'SIM-GATEWAY-001', 'JD-DLHVRY-S', '2PlEphiEmyR+zxntQKM5EBniHFgYpQ500apSz/XMYltci/8F0y5WG42WEab9y/f3o687/H9Qd4e1m7Hr30YSM7pNf6C2iM5SnuEXfGHS37CryYTslA2Uzd1ZLmwNdx56BPjGtHFffyfRMMd/RSqsnQsxiui+IyCNCWKQs/in9p0BivQg053jRUgbrIENqhLLCpnbFPL23Pwh/a4AT0prvSiAx/JL09TtbmVcSwwnGr5YEOEGlTIuc/9B3/dNq8LhmA==', NULL, '2026-09-20 21:39:58', '2026-09-20 21:44:58', 'EXPIRED', '7b34f26ae650257498820240556f04f4b8855c78dc9a198efdcc4a023473709a', '2026-09-20 21:40:04'),
(106, 'SIM-GATEWAY-001', 'JK-UTKSPR-S', 'FwnsBihnOsRIOHRP7JpXhSvi1nDtHBuIaV1vVHvnrWA3BWizxgg9vA1bRuMLL7vq+WDTQuL6zwCQ/uzejwFwVNwjvVVlgnLee/8UHL/m2oCGltAoftAFICG9ipipKMkG308vrav3JWCtzj1KRDLaW0zvNzuCDdHgok4TA3vplI1F9whqKiquqKKgKXT5kGsU1d17dBSVvqE8MBboL519TGM+r/L54zXinXRoFz/ltgA=', NULL, '2026-09-21 01:38:04', '2026-09-21 01:43:04', 'EXPIRED', '559845222902bccc4d5a87a986ecb74c99a9466e279d38e45b5bfce94921da08', '2026-09-21 01:38:18'),
(107, 'SIM-GATEWAY-001', 'JK-SBIUPI-S', '7hdIgI+1ARfY+3k/W702TPRk5RsJnserdKwnwmaYDyg6yIh1GO7lakFSP7lKKCc1rAOAdOMRBW2kAhCLyAkelYUjZL04DsPU139ZBxdxGCFhVInsN2+EwGoKXlM0ENFQ/ubvhjwUWrZDz9Egu6C5VaIKki1IhJXGgwcY+eApRTUkVnw0JjW5WrED6hEuwid4ID7Z790a47mE+U+1gGF+Jrv0846iO0lRRb7ss2qAiGeaH8ksnwxrGHjPRjS7Ud3IRrqeJj3zc9zeeYA=', NULL, '2026-09-21 01:38:48', '2026-09-21 01:43:48', 'EXPIRED', 'b2fbecc239bebd4caeae6fa55a1c56ab8082fca74e8659946a65911d9acdbbfc', '2026-09-21 01:39:01'),
(108, 'SIM-GATEWAY-001', 'JX-UTKSPR-S', 'mr2dMxdbiN2pDPyg+B8Yb3Xb0KI778QfFi7oQbxu/roHoOi7BMjxIOcp9XaIzsV0+MY9R+Vc49WV1ki4zgDbrY5nYQzxUdbhy+9l5WYmFBgB3ko8TDUSitVJxk2c0kwv9tNcoEsXLTbBVnPwcvv6xTPcAb5j42ZazZ2QTT8pCiPGybn0aWkHjD/eIvLXC1CMnrFqgNk5JALh8HWDIA7pv7yTZdCj3jbDO8+iExGZ', NULL, '2026-09-21 01:38:58', '2026-09-21 01:43:58', 'EXPIRED', 'eaeedc8c10f60790bf02428f384dcb3b51b6eb1938319004cdfa7eea7518468c', '2026-09-21 01:39:02'),
(109, 'SIM-GATEWAY-001', 'JK-SBIUPI-S', 'A88SklSDMcBkBhL0GIa5nUceWpyxeTmu/AFk8eWSY9LTCZd0ZviGZ9OVVMkJezqbT8A3yr/G7uNfocWsgSPfy6+nhl1HYp1EP7ZwO8cb3r3f1PbTekJ4ugEkZ7TCkIv4vtDDAZEKyaocZqr2LvylGas0WY4wP20Uqm6Nu0FYkJX+NsPumAqUXzPEQPbBkR/KYQwrpFr6n3CzAj4kd4tpqtMqYxEvBIITtM3k1bZBd8b4LhtZYslov3SFjiJeVHHkGEBv3+J+3dKeRg==', NULL, '2026-09-21 01:44:54', '2026-09-21 01:49:54', 'EXPIRED', '3c3688fe8ce7ae2616e4f2973ccb89afd795bff20de6157357a689a62de7b20f', '2026-09-21 01:45:02'),
(110, 'SIM-GATEWAY-001', 'JA-JIOPAY-S', 'L9jteXtjCQe+zMXb+LcuLfZRsoFmONzbRvVz8RyrD0L9WJUQEt8tfGLeb98S5Pv97Dss96NLWOL6TYPcC1xDzeOBnQ5x+sXol6dVc4jEv4H8pvFrE6DQLsbnzcwbCy/J8EevrGsWGMOHOun9Qzbv1vO/y6lzmkIdDQ8iI9JQFSWiTZpMIlM5MNqgzVsJ16EQgDQtF7dpqWLjLG8iYHCkX44ZKT50pCK0WYeRt0wxARtFqohXqhBB0jQIx1PkNeEa34YsygJRaLVtQJmTIlV0+gTTcMLWYgNzMAuI0FbkaQkGsX4hnSJUqLacxfDDN5FnUCTdox7oaKEGaDg=', NULL, '2026-09-21 08:54:02', NULL, 'RECEIVED', '1aeeaf5123604bbf9a6d5fba1501a3cbd1a9d531b5aff8cadfedb783efb95eaf', '2026-09-21 08:54:17'),
(111, 'SIM-GATEWAY-001', 'JK-NBClub-P', 'thK/V2jFKfqyIV+vGm3PsN/uaWJGamji0aAMT46me3iQY0t8JWe+mvw7gN3+l05FaTsywCspnxCC6IcW5VMEybqdj8X79Ozcb9BFcMv+Khfk955ClYpvI7vaEgznLc82+sy6X7SKzMEgUIxT2i2sZ28v7Tr6mZFFsr/HOa5/CUEDOBBa33SVEofuLODDx9N3ytzhiNoLPgMuwnVTiC3tnOTITdCxn2aA4Mx9f8VjUowfvYthP2zq7cySLMs=', NULL, '2026-09-21 11:08:38', NULL, 'RECEIVED', '621777f033d29c4571c1e0028151966b80e28bc6135695a6ee1ef29513a646bc', '2026-09-21 11:08:44');
INSERT INTO `incoming_sms` (`id`, `device_id`, `sender`, `message_ciphertext`, `otp_ciphertext`, `received_at`, `expires_at`, `status`, `message_fingerprint`, `created_at`) VALUES
(112, 'SIM-GATEWAY-001', 'JD-GDSCRE-P', 'RhWcEY7DrLUvtPlatDivDVjnx1/tHQhUYHqVCu8zbcTgddVUqXff6yPZHZlP1wem33k5i0NTZaHAiwMTTRVrsABD8K4B4rnKBD6mwiHaMc/9WO7/xXEYDPEwzWufe10CfNlqqbYn/ttNALt7EnHK3pWmsjaGmYzw5L0YyP4Mh2gjZu1Gh6DRk3AqCe7gBgaWZcSWLgLdwd/ROrQawQBPYq8Q1bCxGou78UNZLuvGT7QGitc2BLT9xcpLr53JxCm1kjgpnS5a7Gcia6OCPKBZN+NVyDLZfKXzyvlRvc5vJWibXLYitRbeARlj4Iz5zz6M+KrnLaZw5V4ctOcPx2W0AKHx7IrmucwT2+We4YaKpXXvMA/iMg0or2c/', NULL, '2026-09-21 11:36:09', NULL, 'RECEIVED', '68d9efd4bd01614ab228f577cfac2be6aa6629dea259b1eff0183b06377053c8', '2026-09-21 11:36:14'),
(113, 'SIM-GATEWAY-001', 'JK-SBIUPI-S', 'odYiSkNMVfcKtMPMf46soGJI+PVV1ZPaxD/pc+rDaAxLvw3oJut9Julc+LZfVAdvuNAAWAp87X5Vq91kl/bDYFzfA506bHOXSJbLjhY8NdpKPVUSlCrTmZ1E4nIZa7plL5wZPlDS/x0dahcmI0ekTmH+UNq6YZdabPABGQVTVlwMl18fiRkQB15rUlECBs5bVfqH5LsVVGKATkwiZTzDCdTyIIUbI9JRxa3gUjDuuz/mMHtq9hiakPQ3kFasiJLdoQ==', NULL, '2026-09-21 12:59:14', '2026-09-21 13:04:14', 'EXPIRED', 'f4ce4608521b7a95a043439e5ae6159bc647228b1ab1142b3adf1e0d52a2cf71', '2026-09-21 12:59:20'),
(114, 'SIM-GATEWAY-001', 'JA-JIOVOC-S', 'KXwaEz6fZ8iBYXXsir5aEsMGz7AytKYZGWlYl29T9LKxFo9BRBWLeRRWPfHp55WfFrLrVP4rv/LqLVu6oqPS7n0Y4ChQ5a45+zAHw73M0ow5T1R3rlq//3PG94hG7pISVe83wE949RF3u/RsFN7EgTaG0XatVeRKqmsfdzOR7QeAVqYi+HTD+YDXG+WnFuWI12bsllDTzZGFG2ZDAb6zLQ9vuIMygYOnnMXwRHgc2rziD2O0tLQ82i6SNNSJiY0wh79mbFYF4DnJtjSMtE8NCdzWCvvU9+nXGLOlhloM6O+Y1eUQYxQ/t6NXRdnD+K9B+9f4TlZGA6HFVbrn3wMRof39aMaXoJBCS0GehcldG2MsfsKggVDrSjwZwyHdwuu51SNs1VwqtKHFXQXoAWByQxAkUK3rAR3e9M/kT/6UbM7s69kfPGsNLrRGvFFGjvg8tiYygLdxuEZAiQXqaM0jT+/PD8O+alEyu8dbBpHjoKZJYkvyDHu0xJd32L4AXzBBwNLdMU7dQvLz0ByDIuKoToIiwXsl', NULL, '2026-09-21 13:42:39', NULL, 'RECEIVED', 'b37f98d246941c06ad68e7c872c8adf1e68cf95364cca392ecd3e258f984a3a2', '2026-09-21 13:42:42'),
(115, 'SIM-GATEWAY-001', 'VM-SUPRMY-S', 'tdZzWdUdPxg0b05mi+nuISrBoy4nXt2Hm3ApihYhaNAxI9wQnXqdqWVAagIBWtd0wug5OSMwxsQkLmG312ws2BlzoPEKrgWekcsTAzJ1faYBSj6hYWk29SelD6AYiAf9vLQikfzRLLLEFCn58m6jiMpX4hG6PrQnTRfaH0anbbsNMmp92JorNyry15OQAe+pw+XPkZiqB3tb', NULL, '2026-09-21 15:25:51', '2026-09-21 15:30:51', 'EXPIRED', 'fe44236174b0ae27eb715f7ae0d71a6cf8eb30ea275235384d9a2661e9611e27', '2026-09-21 15:25:58'),
(116, 'SIM-GATEWAY-001', 'JK-TSAVRI-S', 'CqnXbXDZS3aN9d7qY7IyTNCMJyBYxxdAgE1vfxiddwF6WkWTP/t85fKOR6qPF+oAzR31uJ2nZQBHQJmK641bSB3rfuv//19/mEDw+IKYulnFMOaWzsK3VuCXQdEFCdCM0R8wUAgCVAGYkJhPceKabVY9fcGN0uO6qq6Asxxr/w2jFEiX1i4p+BSauyqwNOP3ZsARboOtcVXgX7gC+/1qUa+I7g==', NULL, '2026-09-21 21:07:41', '2026-09-21 21:12:41', 'EXPIRED', '738ea9ed397f0987cccb5881f082545dea5f363d228929d18729b29dc889d0b5', '2026-09-21 21:08:16'),
(118, 'SIM-GATEWAY-001', 'JD-CBSSBI-S', 'Z+y5WcKrvZx+WGNQsFO9raLchGbpWntx9KCFHtEmhwpvHTLfxeb9ZsEfX83Unr8ZYFuuqs4L+sHeMmBIul5cYnNTaD2HSl8uuQcLVxB/XF0ScKiGgl82gFPNa8uoo8tKeJ//ROZfuxn/bYYzHXYvoKgI9ii5gylbIyhxn3Mkwjj7gfFWsKawPpMCi6Pm6c83lDeoOe9a', NULL, '2026-09-22 08:59:43', NULL, 'RECEIVED', '3aa734db593d3cccfc4588359dc5d3900625351c2411745877cd5905dde0e096', '2026-09-22 08:59:46'),
(119, 'SIM-GATEWAY-001', 'JX-KFCIND-P', 'G37/R7w+vp63JzZ6UrGtPV4KYqEWqafXh1TcbO+VvFZk+T4/ksupmoLsRHsIR0PhWPoeLPJmFQMZB/hqLj0yzwV6yS3Nh6hIOr0fjE2LH7cUm3IdHSNOvk4Yns87c09LTGV/MuTfhO+3EPw0t5ME7jF6NsGDExG5fkw8yi6emBrxQXImeMXT/9bPvLGmpfg6CYze2sbN4BcXx9ux2rw9QmzsO38vI7wsYz9FeMTteGZJdOmV4Mc5LrbakGfYYgGBrxg=', NULL, '2026-09-22 12:00:17', NULL, 'RECEIVED', '8423b75de99895d8c3a8a1629e7427d97fe53c8e0d3c324e09b4e1169a2eb8f0', '2026-09-22 12:00:23'),
(120, 'SIM-GATEWAY-001', 'JM-JIOGMS-S', 'Fnp9uZkEkUcuPAyb8LeNMTotzYKuYQpXs10rUseXsrGpDNlm2vJPcCRe5QmT6AmhQKdBhpvVs1PQ6r254LNY24uhH0kOAmE5DyxSnvooakZ3lCsh7dJqTKhPv8loYFl84sTKq2Rt6HY3hOHYVj+Pw6lVIO8Ay3e98NIOaDxPBiwj3sYWBcVbVRmnKptOUL09R5L2hQO/snpzPGio/xZeBCb6Xxt4nPeFJuJjN4OqX70WxkiMrtnzErClzuM=', NULL, '2026-09-22 16:39:14', NULL, 'RECEIVED', '41ffd58b01f9532b37bdfba3c8b901cd092e7b0f2008617797a1f890b9763312', '2026-09-22 16:39:20'),
(121, 'SIM-GATEWAY-001', 'VM-TITNWO-P', 'WmrtDALHYPMGsd7UfQ7gjpj13rsuSaQ3pC8/OACTqGYExP3oKSXS2ZQdnlYgxnQFLqMfL8aQ3bw/ZP+ZPdyj5eiU1mAKKJYZwkphzXNU4G9oQAH9bT4p+UwPss8VUY0eQn5Ccmabwv6tS9IBixBqsKYucrKXF7bL93vutY1u1HELt9lTfJVA4Hj2Bo72Gjw8otlw76ji9UVK1PkyO1aMF+ovwR8wo1JS82KyYVm7HbBhyv4xoIzuhSCukpSFO2vK5Q==', NULL, '2026-09-22 17:48:46', NULL, 'RECEIVED', 'a9d530f83b84632c14e5be70d2252c53b86d9392c58a1c3c4cecb2ad2f68a286', '2026-09-22 17:48:53'),
(122, 'SIM-GATEWAY-001', 'JX-AUTBGD-P', 'hZkYi1/h2NE8fW4aJc3KTub1L4cGefuJ0XHYe1ZTYLjhqjuBrN0eDxaOWtkDsKJO/I2OfQ2i/2o5Tuh3tliIMcxDju2X8zy7joRO9pVyNFEWEsj8+hdC4CNzxDt4PwjArbZAgNE/tQu6SZ+OmCjVBRb2C9tVOQ5CtrRSIhhs+yFnV5nVwh2FyTJgf+WfDjajQBhVP4eKnq098GxN7Iqv6Kqvbily14UE2DW5nBVZQdkSgx+z5U6pWOsNGEp0Ty182EbuKnBr', NULL, '2026-09-22 19:26:00', NULL, 'RECEIVED', '588d5f5320316c71dc30b254d9721cc108cf6e723da2e8f01f494918744e0492', '2026-09-22 19:26:05'),
(123, 'SIM-GATEWAY-001', 'JX-AUTBGD-P', '6xj3MoMGtS1gjYAZKUE0KWcCYOzXwWWTPCunQRQHHqBSrt9jwIbZneaz5vvGrdY6O0Yo5D0ZhDzIR9XTS9Q7Vjra8ilKT8VjzKJ/UNPQO6TTz0eMyDU9btcgk243BHHK34QdcwgQpxOVcWKmJxrOVq8o8bQg4D4wH8aSm3RD2bh8LG4F1VW4oymDEh0eCrVwFcK+hG2FMeqWeHELx2gvgDO2BhlWLcN5VKXd/BnpDrimZesdfgZI9X5tm/8t0xWY9CGRmfS7', NULL, '2026-09-22 19:31:52', NULL, 'RECEIVED', '9f2729b9f5bc38da9f15fbee2796a0965c3adc45372d4d0169240ebe23b354f8', '2026-09-22 19:32:01'),
(124, 'SIM-GATEWAY-001', '919849248788', 'h3VDER9OHBhUfjAgGJZMxaYC2SRDxKGDCLxZp6HrsfW7m2F7PbsceQGagB2Wjn2vlyah36r8qiZm80hP43epPRKaDoSoKdZGgUie7vM/jVnit00/8tBrd1ZSLiMbYev4qM6SmgqQ/xmrdGHcio35t72O4gUr26rc0KvDJE5Lm5EDn1JZAg76YXoXlXy/MeEuq4VNGC5Ud7rDk/S5xPG9hS75fFtYt+FO5U+/wkJzdkHi', NULL, '2026-09-22 20:58:10', '2026-09-22 21:03:10', 'EXPIRED', '9d776ddef30542de3502a554a2d87805f80eb69f430c3ec8cc7f542c7b26175e', '2026-09-22 20:58:16'),
(125, 'SIM-GATEWAY-001', 'JK-SBIBNK-S', 'OeqAyslH477pMeOvujMRq9QVm0SzjeCdUN09Ng8W8j5VjShI6NoYkHm+POUivAJA4rtRX7ocYfwTJ6oEaRXS67AmVGPK/OPiQSnh8rxhw3Jko8Vt1OUJAD0Cc8Uywq5u3kdv0CTJynOwJhNX9iCnMXdlTaEMq3I9G6yBr1CA4Ssmqp3in2NvFgNPJZUhFwOwZg+Un50zuKxR1e1D/ZW58I8mW4wq325IWu1VGcGrPvWKZfq65k3cfagheMcG/dXK1UQ8Eo4By0ygkYZ7RX9nh4UCTw5RbzLLnsFTj2q3SQwXAYpFOGzxuiVTMAlZ1QAPSBd5HopvxQ5ZiPPhGt/BGFkND5c+g/WL3Gp8fxprP4Pdu8dMw2oDkLFfB3hfVCl9Melw5LXcY9znjKPsJiIazQKJYCm9/k+l/ArlInXc81MM+Y8OOvHr2GBVNZd59zIX+HfiAA==', NULL, '2026-09-23 08:56:27', '2026-09-23 09:01:27', 'EXPIRED', '5319a8619bbf879c408b1b52ca08d5be58bedcbb47708e40f358056742e30f36', '2026-09-23 09:37:01'),
(126, 'SIM-GATEWAY-001', 'JD-SBIBNK-S', 'lDZUjSguy1EsdyiHFTpcKPbtDBiF382VKeAqeyiYBStzjE1N8nhxM5UDtTUvMdmetNEDbJxoRnY8kLTZ3VMObFw4blH1pzABNll3dRcaknd2pqKv+E46hYNBEoRPwyWII+tthxF5yjxYFT9Po9Jc8I4ccFJjVSKQ9oxSOHukFpVcOmCYb2bb13q2Hvu4nooJuMqyqekC5ubdC39KXvRxdARD2FeY8zcZZPGvLge8MY5a4LSu+l0W+jah7lqmw88ehvmXS7ChM3NqhqLWkb/MEg==', NULL, '2026-09-23 09:36:51', '2026-09-23 09:41:51', 'EXPIRED', 'eb2e828e023925dd5f8b5d4aa2598da80290bf57dd80726e741c07c7539f6d4e', '2026-09-23 09:37:02'),
(127, 'SIM-GATEWAY-001', 'JX-FEDBNK-T', 'TEibH7RyGT1nTMPHIFHDsY1muz+mTAK5NYhbnkl/HUtlyrzX05nTHQtOj+mzmqRGIRj65GmUg3YYENPYuCHRv+h/+o4AB3f/5UP8iTf3nVmi1+7aBfj5D0A6tsA9Ag4f6u/NpEd5BvBf45s+WGLDHmTcIfZ/Xjt99OJTYJEzSTGYciHdQUuMVm6gcdOZQ0JxPu6o/POmXYcejtAnQI/S5ja54v9TqoOG6YOFj1Cz6cOGk2iw3C+R4a/4xt8hFT7ecTnO', NULL, '2026-09-23 09:39:23', '2026-09-23 09:44:23', 'EXPIRED', 'ca41bfac18a8c68bc766c38f6fc2f178dbbdf981269878d10a43f5606cab5883', '2026-09-23 09:39:30'),
(128, 'SIM-GATEWAY-001', 'JK-SUPRMY-P', 'pX/w3cOsY29udznLXQsc1MIiC80tYBat4nfsLQpSfrvC6MhgsyDUWJ3I7NkFbwI03vbIqBOcQ+oIhndwW/ZnYILnmvLp33EijdHVgabizzYt/xBHI2Bj//d8pwxIhl/tYjCKKmnEVoWk8EA4zNL6roxLqakfrQ3vo9b6QLSHga3QQViGpOyp1SfEqpvAEqpw5GCYXnc6E6JHN0cF3aHA8n0InzCAOc6dZ/JERncVZDbk1ssrEmiJfQ==', NULL, '2026-09-23 10:20:17', NULL, 'RECEIVED', '9aba5614308655ccc3c0c5dfc2ca9abab61809dcb7888ec07f2df14bafa49e80', '2026-09-23 10:20:25'),
(129, 'SIM-GATEWAY-001', 'JD-TSAVRI-S', '1ByZPt/nF27PuIx92wzFUnRwonCAmCaZYg5P2t7KdEv8AvmRgW/ZbrThLFOqrOYZQEJAyCzcb4ZKJFZbkleXIq5qLngtAZEf2KinfMOwgNm3YzQRP/iuorTM32FSB6w4uXQ8O2qkexN5OSxCyBBXEGunpmQQdKr2kScDhLTcraNZnNbQp8HgSVxSPKhiv/jnGflohfc55UKtdf8oIdruNBLE9A==', NULL, '2026-09-23 14:19:44', '2026-09-23 14:24:44', 'EXPIRED', 'daa0efb5d5979558da7478333683c858392d71f5ce56bc023411c6d51c3c8bdf', '2026-09-23 14:19:51'),
(130, 'SIM-GATEWAY-001', 'JK-LOCKER-S', 'lUwSujrK9QERnN7LHR5Z16dZne4LI1/qUgFuAfTlri1ZNavO8924Du5xkEl3giF9kaWdPoYsoAD2O9CR4ZSkIKR6S9s/BxNk/32QqGlv8DQVpOPPSjuvhNozO4PbqcQ3pudVRg+URdkpo9AqA3XnVkfvO2bLfT6mBhcD8q2UAY4OUXaGa7Q2v+N9HSUkASjNNM9156WDDRoHCQD67CbkeZdT8NdcC+8+qEtaYYn9h1/g6OIjU+ZYMskreMMBUA==', NULL, '2026-09-23 14:38:41', '2026-09-23 14:43:41', 'EXPIRED', 'ebd584ac9999cecb0469cb408c3b734630cd5069db301183ee7e05885dadb7e8', '2026-09-23 14:38:46'),
(131, 'SIM-GATEWAY-001', 'CP-PVRVIP-P', 'UxFehBPQctw5c+lThqvonKsSHgGl0/JQLGrSuTHXeFrmQMIAJkmP+5e/Nqn55VFjGhzggAPwQiLre4MmnVqmRBpP/tSNx1oDn5RuxE0nW674K8rRcEVJy2TA02OekNrhPx2TijL44AS79LILyFuvRvtY2KQu66xQLz8nqWg2n3SOoGluRRPtTCUsq7Tp4jVFXD5yz6z2+i+MvklzMCrcosiEnuue1nBtCahCoWT5625UC3/XzjtCePqI8MAALLVSQQ==', NULL, '2026-09-23 15:51:36', NULL, 'RECEIVED', 'd0ceb405aa3173b4ec6c307bcf6e863d65023412949bf85a58f2b6058528190b', '2026-09-23 15:51:42'),
(132, 'SIM-GATEWAY-001', 'JD-TSAVRI-S', 'XcqR7SRUhTSC9IB+K9uOHjCKCXqqVXx1EHD4NI8cCIUD8oOZrmti5wDgL1ZsxL6gE+/6QFTb34Np14bbfS2nOagU88ixc9/IaYpj5GTCb84h3bOUhyoOcSEIqc6TBbwfKgT3d5rIew3e60MWadPUPy5CTwckQD2aoHuPqE7ZR7vGptqeJiKQQsTBTS8FjKpUZIGAIBa1zbjOsse5rnz5QqCviMJfWr0fG4qhwllPghNle4cRcA==', NULL, '2026-09-23 19:55:51', NULL, 'RECEIVED', 'f81cbf680a379824f949e15cbc1027f2844c8ded663a506a1bb38a76e7fba5f8', '2026-09-23 19:55:56'),
(133, 'SIM-GATEWAY-001', 'JD-NDMAEW-G', 'uXMRD/TA7nPgzulV1uvGCRMs0FyNRWJLv2Qa8Q3IE0UiTBjwbWDBWN+1XgZL6KDVdOpCSMVjJB3zljvvOPN8tu47tFhDiW+LkgK85X0oRGsf+fTv/YCALTnfs61by5I5I1FEmbd6v2JwCfdUGEirGVxYJ59/bOtLFR6HjIzYlUaMC7iug2biMeatXXkFqO/+E2/0HGyH8zBUmZsPFtnRVRua/ShWHD6CffewSnPg6TAa72jJkPgy5zmKlBZ7cKCvDcKyYcyxjIU4VYSlVi06UYyY/BOOPV1UqColvuT9+n5VatHUqaQTcWVwHHE2LNVdQBT/xPN0oCudlQizRIs4pmiymOBaixmsLe3pdyRx1RCro4+kzqkwJQXC9YXX+eI+BTWAFJhMTvIqwTLcZ3g56ttLUD6di4ErUfRxzz0/EuC0O8JTOLWR0Uf5+aFk6oadWoA/1A==', NULL, '2026-09-24 05:46:58', NULL, 'RECEIVED', 'd992cdab1c9cf04c63409681a8b8dcdf9f6e2387b374d84f24dfc8c767834c45', '2026-09-24 05:47:05'),
(134, 'SIM-GATEWAY-001', 'AD-NBClub-P', 'svCmKBBdTpxibZeQo6qKEHU009YjFRYDTsXYrLdY743F0O9M5V/lGumOFT13KPbW8RGuwpnUdHYwi1WMl3RihMKLsqEB5Rwp7PycPCsfxoGB6EbDN/gaWpL5qmztYVejhzU8RBX3Tq33qBEj0LKtPV5Nk+s1XQl/zAZuTHSIhRVr9iOBkDRPLB/URJPkT+tL+SKMiBQZje3Ig4Ehpk7lkk2vZ2MO2X+DdrVWOXJSEKGKDLUW', NULL, '2026-09-24 11:04:12', NULL, 'RECEIVED', '8420b0080cc237037aea0d22ed1e05665935d425c90650d5d4f96737cc3c8626', '2026-09-24 11:04:17'),
(135, 'SIM-GATEWAY-001', 'TX-UTKSPR-S', 'qokJzXRdXrlwCu5pRyPLgXbefmDsWFUnSEDUSsJiETzKvpZ7fX0pt8JRxlqSRdtYDSVsp1PGjujrehlp7kX8mibuG6vToLVSoXOA4Q8ZibIX0n7DHWHloj8ElGYo5QZZgDFbzN51gRKH1S2a/wvprx2zzAdUM87qL5JlP82e/+WSGoXIpUsdtMxtX56ZeHaKZdLKXgStdLjd7+XFUkQOSOZs06JHlr4g97Cm/+JJCkRAIjcg1A==', NULL, '2026-09-24 12:01:55', NULL, 'RECEIVED', 'e9e689f9f2a8d9c54d229cccc28f08a524fa04e22c6760d742c8b7b09e262fb5', '2026-09-24 12:02:02'),
(136, 'SIM-GATEWAY-001', 'JD-PVRVIP-P', 'L0zcFwzwyreCxwOVuwsA15mgTNSEQZgo34McEOO5rIYBMvFroKyFcga03UfMZ1TLSNaGY4mD52RIqicTWzpXVbtsHplrSlS1uvc5NeC2SaG7mrki9TKFGuy7RfwI6nJJGFRHeeWbzYv6Y/zOpvPUEkpy4jM/Q+jhrRyaER9TtByCXfr7OFh/GaKRxiRoiI6qP501iIGTCYl8lGvi', NULL, '2026-09-24 18:12:52', NULL, 'RECEIVED', 'cc96554105d6ab1dc36621aa6f41727296dba4d48c905cc110a0c21a0b0ea253', '2026-09-24 18:13:00'),
(137, 'SIM-GATEWAY-001', 'JD-TSAVRI-S', 'G2M7ysdrcn9QT0Hq5CAwpHH8lqrQRqIgPBLdl1cmSAp+uJfIK7q9n1b9YtxcTO93PN8UX9RcBmScqwUBu7+mQZqhc+A1n8deGQndD78qPN8wk+hZRSJPWU7iD0BX+yiKkWEIx9xtocIst7vEPohyfYsFxZ/X+1oKTJSFGRoSu1ndgEogKrYnFtEJvscW5czZj7OIgBeIHGCs5H+A8w/ZQJGOqQg+xPnvth2CxQyLL2DwbIAtcA==', NULL, '2026-09-24 20:03:39', NULL, 'RECEIVED', 'f679c47d115f2f6a1abfd2e4718d97b68272ec05d412671f00b18e3096c1a2e3', '2026-09-24 20:03:59'),
(138, 'SIM-GATEWAY-001', 'JD-SBIBNK-S', '1SY8Ll3x0puYuETQkn0qnJga2Tw1z+C0eogl5kiDniKew8c/MdAr/Jn6ENjp3c/lCtZfjR/wEtp7/hNGYL8FzaigD13xKpESyjacHuRfRJSqfkP2Kttz/J0T55kjnTfKpjuHjgWI3e8lwwLnS1hn/WI70z2cCnYfiZGWWKzg6qhOYV5rcOQeV4o/beOBPqDHUAFohTRsn/nM9ZWn28l7KuP6vWRRsyQ4Lxkd3RF8VT/4RkDiWpuseAKG+PWkgjx5YVg4lD14QO+/dcJpHu7h+keP2yDMzk99sHS+Ws7jFNXXEgcWckNVhV0x1XZr9ankQT/XikgLcNeDl2kC8/hE3mcHzlqeXPwDQLrzwjn8FReeKZhrOi4F0ox3h/rXnN26GlQsLEdO2q5asaZw5GP1N6i1hgvxR4QSHUdfw/oyF6avmoEBj7caay6ET+4ESOmzzf8j6Zx97v5nwIWRsH0sWGD3r2oX9+7k7BchUfI/l2QQXR8r/rrcEeE98SPPIsCVE+8TtILlmFFS7AThvN3H00Anpg9jITMFW3BYY7y5Fd0J0oqGS6F9XY7Vy6nMINXnDFKdCwPEpA==', NULL, '2026-09-24 22:36:29', '2026-09-24 22:41:29', 'EXPIRED', '26a47dc56d6c9431d2c93eb9aebe3ea17334c260b9deb04c4424014328fdcf1d', '2026-09-24 22:36:39'),
(139, 'SIM-GATEWAY-001', 'JD-SBIBNK-S', 'J7OR7ISuXRlq+qlVzxBV2IZS1BsATtoS01WO3w2P3Ex/PBBCrVRC1gBmrmbjF/vm9L8oZiw4EIbVL7E9whYGXSGFacBRlFgus9rm1PBVvVh26zfuqub4hXdH9xI4bGHtJM3C85veBUbD/0hnJ85pq3OK4j4hqMjSwijxwZjQLuYxeSSclIru67BkIgiD7ZxhDVw4zUOpKbgWhnOpUAFY3HPg9oqMzIMmVcFOASBDQcj7P4ydobpc92RP02vi6lwoaPWCKK4J', NULL, '2026-09-24 22:41:12', '2026-09-24 22:46:12', 'EXPIRED', '40ab0de5db70e10eace93b26104f49d36e4600378c50c7f747b02365274607e1', '2026-09-24 23:00:24'),
(140, 'SIM-GATEWAY-001', 'JK-TSAVRI-S', 'V/0ySVVA96Gdi4fOAomSYCbQN+JNdnlYO1qo8dKukm8kgti8d31akyFHRJ26tYR035tDsQdabH3e7/wf2H6BBKCYtY4n5BH6J8/KlBfgjAnNDHEahbo8VU6rXewrGcSA/f38MDkQtxVBlUQOQ4yJBYuF4iNelZFdIcT5sC85FBxbwfokb2vxHH8lqfGWtYlkD2gyk60O5CWnlv8psKeTAqGS9wyLLkxTbn92awCLs/fjdiEXfw==', NULL, '2026-09-25 08:25:18', NULL, 'RECEIVED', 'd5d91cde009c4249dcb9bbef929d859352b149b5629e3e3310472ee103ece0b5', '2026-09-25 08:25:26'),
(141, 'SIM-GATEWAY-001', 'JM-HMPLUS-P', 'yzAmCthFH7nhNWiY4zGQh+mFGIxz0AFJRT2oCmhSmDrnCXw0tirdu/MR3HZDCCCiO+0fMqQkfyEKiR4Qg1emonZLnig6EaeWYAa0UrAIyRsDr8cSXNf8u71ZyGYnkT0zloasWQGeSyhxJUmMt66vzKx94JMsqPAk6U8TifhMvECB7PcElbsGXOAU5etDBAp0kqGkqwalazamKjgAiG3b1RJ1SY/+MGD3OuPtzVrzz2c7gUGEBUpflrLWoEm/9mWqi6Uenq6h7Eo=', NULL, '2026-09-25 10:27:33', NULL, 'RECEIVED', '595786a4dac244d989deea47869019642349f64f760cdcdac24f23aaa465aaf7', '2026-09-25 10:27:37'),
(142, 'SIM-GATEWAY-001', 'JK-FEDBNK-T', 'PcHYGMgdhoV61KP4c9h7XIdaPK5e0t0quaQzFJJV7hXC52ky45Jc3GN/16DYndaYwZld/XVLI3yrVsySHIIeD8yPKQWbo6farnD1a5SglTM7D8uKIixNVUTCRG/BjQTXRUnZ/abJbmS2a+ua43gRNZBO/GzVQTE7agWDGHuGfdGqgFPuv9kF9Tk0H3LOtCgwaDY7SuPhalc4yhl0Fm6kEGAmw6YbywHE+XSRurpkzDMws4GTeQniMSMGf4I2UQm75MU=', NULL, '2026-09-25 13:15:08', '2026-09-25 13:20:08', 'EXPIRED', 'd370bdf83bb81a9c9c21d09ef2346cc61d577036cb142106002ee8da94edea6a', '2026-09-25 13:15:12'),
(143, 'SIM-GATEWAY-001', 'TX-SWGTNG-S', '2vwQy7IZOpPBhzGwdsme1TA2giHZpLqLWNevHpxjsOP0efSRB4/nBjvnoH654K3hN4yFmxChkZJQKEr1NL53XCEIHdUpF/uaCtvV+ndu/Kg7ZXYuAbJyY2Xd0i+KoP5LeKGbo/WUW6N2ZgW8K3tASWyVfVDo+1JjRqngC31W8B0/xvZAaS2NtXvpUOdzCklhssZVuZrOxqLo1F7M9hLxYKNnqWwoENi74FJBQJIVjGB3cqnev4c7ktS6uKov9+cQtxKD0Of74rw=', NULL, '2026-09-25 13:22:29', NULL, 'RECEIVED', '77126b65a645e49f0c4b3adf9f16a836a8d44ecf2ef02ca606fb245a226ec4f4', '2026-09-25 13:22:35'),
(144, 'SIM-GATEWAY-001', 'JD-FEDBNK-T', 'eYrEY34WrDR06tP5GtE3nXtieGtHpwGhPqTuNGpv5o7/OlzHmQ+naR/BR0YVsS/u3wm4bshmTNyDm8OAQc7Du/dgMMyx8chBhzFprHPNB2FVD+WVvdS8nIZgPTV+sV3hU4QnOReKJiQPSXtfrYKNT+JttUQFSH9p6L/VKkoIuqgSjrpWozWb8XkJK+Vvctj6rfB7t3A5XWNsVOI/igci3dMDjC8LZV1BIMJb8qkIrVNZlHLgo5UbE4QGp6ElcyuoJ1s=', NULL, '2026-09-25 13:24:59', '2026-09-25 13:29:59', 'EXPIRED', 'd58512cab2fc5aabbf48eecd9cae19123a72bfcbde56a415296f6a5a0cdcbd5f', '2026-09-25 13:25:03'),
(145, 'SIM-GATEWAY-001', 'JK-TSAVRI-S', 'AbD253J4P9SoyEynKXc5qJVtiznWO8u2tNVBGHnkeMI+qjFtzGJ8c+adBbSfw1TDui232EP7E/+woHkryk1NSJQa6EffCFvmnXFuiwi22Q6yovHPDzodQk8iyy7sQP7BLwf/EnH/6Qgn+cQf4Fn5r5ac0Fetu5F6Ae0eIKIdtsc7y+FzCTmd3Hr5+xo6V8brVVnwN7YFM42chR9EgmaXS0mdzzydBrej/vqyeBhVVcVErkBa1w==', NULL, '2026-09-25 17:58:13', NULL, 'RECEIVED', '307845dfe04b3345e8c7e6c77a0e38117b865c3175e946d576940cd796393194', '2026-09-25 17:58:35'),
(146, 'SIM-GATEWAY-001', 'VM-FEDBNK-T', 'XB8mFBnKKhvS7cg+ft/gg7sXjOvQpwFK2ttgd2cylsLabEpBCKBlLawQHI10TzW4MxDKdvevALu2CSglYFE8oyhtZTn4VvNO/lIDOTirdxD0kFyiJxGE9VzK+PXAbX+boHOxytpjXuyoPAlDMOEZMMBpMWIPSDAEaHHDLEswDUPpp3Disf3UkjdXg6DOLNRANBct6wREyH+rS5qT+/2C6dKpjjCK1DNaTr9HXMA0EYRZG1FMcm+Wsr2wmlZOJYHCTg==', NULL, '2026-09-26 08:18:31', '2026-09-26 08:23:31', 'EXPIRED', 'f73d2fe8ed38153a4806e6ef06fb2f765856353d3be52f9ec95175099d5e2fdc', '2026-09-26 08:18:49'),
(147, 'SIM-GATEWAY-001', 'JM-TSAVRI-S', 'z4MRzZ6mA5PxI7/LcIhR1wG22C8Q8eBHLx0ZuOJqqBdoFEftLQgrgxFJAYzXhszczwFM19MGo81VRBJKDL/JaPrm9Vndat/XLG9uhofCZXRBgVHt1mi2jbGImXVOJUM3aJwlw4A+sEXMmHkzTk1CSI6vl7E1rqE82+zC5rCJn5qNTOQFyZUZ2ojLCEBepPBC75VXVu0Q5R1/tCJ8Zy0NttX1krSht51curw/zR1KajOCeSm3eA==', NULL, '2026-09-26 08:18:29', NULL, 'RECEIVED', 'fead43dfb0050b40b8fb75a2268fe65a83b0ee676c34aa1632706e4f79fbd646', '2026-09-26 08:18:49'),
(148, 'SIM-GATEWAY-001', 'TX-NBHOME-P', 'Sb7MNkEri7Jdx9LNdaMcr1AJfZgizLjGslQWnMM60qJ3cxwNsige7EO4DGGsJ592zMmJ/f0wo8xKB0mj7fJANv1GKcQyUDEYCTQnyqZ3BD8Ls8dTP5s7UJ/SC1gp8C66o1qPNEE/bkj5pKYYP8lclQ/Y7r2qMym7/L1dgnGt8qPMXZIFgCa4Me8wAdN/fiwCKRSqoy2VgQeEGYC1W85r19JqFknoPe7SXThS6gU0PPKqmZM/r3Yvv30Tn9CGae2TocXT', NULL, '2026-09-26 12:20:24', NULL, 'RECEIVED', 'b49af364ade96232a8cc86c736d02eb0836ac48d6c3c08c7d8c7942d4a56318b', '2026-09-26 12:20:30'),
(149, 'SIM-GATEWAY-001', 'VM-FEDBNK-T', '4Ly8bUseqytOpNWT9/8OWe0D6oqpTS2a6GCIa3y+Hs+L5cYXDpsVMQORdiyoFNEhenq0JKOTURbpnj8tqbI/giCQbtWxHWnwM3BND4Rup34zhj9SCMolY/P7MPkIxEWcPGpORMjpUoHKbbDwfBYp1PB8zU3f30hgjjaFrIICnLXn46IndBdT5ku0HsFiJ4cCcsmhDDT0VSvGGI+m647EpPQqNU5vvm/VK8EqG0PNhqlSNV7vQmf4bwQuJC0jICyDSDs=', NULL, '2026-09-26 13:17:09', '2026-09-26 13:22:09', 'EXPIRED', '397cd33a2c94d881f545f67a3e38b3a6ef4358b96597721789823bc70db76e79', '2026-09-26 13:17:18'),
(150, 'SIM-GATEWAY-001', 'VM-TVSCSS-S', '8dk4dKC7CsllNKi9caZkmVkLlviRKm3kVH7DiKEGFrs+x2D+Kf9PGfqcD3ll0hYs25/oI5X/2GptwnWuEunOH499Q5zJiusF+GgmEqL6cgq7DN4PcsO2vNGH5pYs8ndCCiMwh28rEWlDSPzvsU40rxSTNDyg4wKx+2PJ6jsYoPGFeiYoGoH2OfxIBek64dawgwVHfi4KP1ksKS4tO1SPGRiiIAddx/dM5+AVjsVgjP/cfoFvzuG3FvkTQ0lc', NULL, '2026-09-26 17:51:20', NULL, 'RECEIVED', '12063484f92a492f982981d92b740ba334ff7aedff1fcff2c38ac5fea37eb337', '2026-09-26 17:51:27'),
(151, 'SIM-GATEWAY-001', 'VM-FEDBNK-T', 'Yg6L10oL2TdhS78ZWUcK8z93wXhKIQd128DlS9z28VUH0gTZAm7/WsL2mDa6c/8lzBBCQJhEPBux72POsYLjmU0DPkFDIzXteyegBq8BVVgJbSU1zwfVaWWecjj7CS68fQ/YIITn+h9UzVQChsz5rGbKnGsla9I8OagaGgEyWAN9v2JhQMQdjF7245nyYi5C9IAdDk4zcrSgxu5zkRVGhDAesSJdK7qBcb1pXhpgEm9SWx89r8gI+zVTbBmFxTYIwrs=', NULL, '2026-09-27 01:32:27', '2026-09-27 01:37:27', 'EXPIRED', '204c68eecbf805b4e5bfdb3da8a3bf1d0e06049988ea8763e70aea6a699b9e2c', '2026-09-27 01:32:40'),
(152, 'SIM-GATEWAY-001', 'VM-FEDBNK-T', 'AM4lbGsauWG4ETXMmcA8jy/MMny816ZqUJa9qXL603UkiU4VH68jJRlOF1LaBDB2E3VUchZBZ4Ab0kpnAAOdJy8UJ9bywbYX/tzXYDlZ418YqFFxJA6a4LyVkFXY3OxhKgyZCAd7H0g2oX9fXoi6U5YnSKRIm8t6sRkZKSSv0YlJ/fhHu50rHWLsL4vT3y1/eWB2pjGfDKLsAEI9vw41cGqN1PR/2+JOFXw+3ek5zVgIe4E=', NULL, '2026-09-27 13:35:49', NULL, 'RECEIVED', 'c2736fdc53832b059285ffdbc0b2a2d92e34b1259ea7a1034d61c85e8958f772', '2026-09-27 13:35:58'),
(153, 'SIM-GATEWAY-001', 'VA-FEDBNK-T', 'zqL7yj+IwZt29tsSIrk3l1RBp8whImrH9rkAzXZo0WWjU+rTOugNRP2/6BMucXwNacRiJh/2xdb1Z+3MLqyHRF1kJ075PwGjfV8xAs0g8cRHjfMLoadZxfau+j96UBfwZwtGaH6O5cmlmAHmWR0cFNWAOs60PQWSqYs18CWJOT6SWjqSBB5DfMaDo36CeJqAfZZN4gR85VzrzFd7hN4twQ4MQJ/3wukoz9YhcoIvLg+SbjEiClko', NULL, '2026-09-27 18:21:23', NULL, 'RECEIVED', '39185c0d2d1bdee4d6ac2ecd79ef7f957027077392c0d92b4215b0c7b3c1aa63', '2026-09-27 18:21:38'),
(154, 'SIM-GATEWAY-001', 'VK-FEDBNK-T', 'B1sNRz+15f87ZnmqFYBFss4+q2P0ZsOWaAj/UR5NYqaeweJvaxftWcdkJTo8npFEGzsNDcBz0tWMdcSxremWP3daOVHgPnfsvOBxUV3JXyYXMpdYgIWs/7lXOYYSasU6EtaXQ2MDEBMISzuxIMF6jxHJPK8uVic/qB6XfJdUZamCteS818lxj82VK86mGUVfFPB0WOKnFHDiJOyk9qES27mkgFCJMrIj63JjiyETelAMvkh+Wv8=', NULL, '2026-09-27 21:48:53', NULL, 'RECEIVED', '46dff4369183e4e5daaf5bab1752c27413ee974dd09833d142696cfb44d995e8', '2026-09-27 21:49:01'),
(155, 'SIM-GATEWAY-001', 'VA-FEDBNK-T', 'DBtNe7g+elCRYNuAXNV0CPHAG2pW+D5aVWkyL31zSyuAkg4sJaOqhHaExuprWee7+jfqj+V/bcVW4Y2oABk02aOVGk0IrfmAfSMk6EVgLRL0qmz4rMuVw+KhNpodXxL3tVy2y/dcM2nYIGdel8pDuDl+4cLd/EzvsE2ArNRDMzpjh8iizwXOt/cU9yJJVWXOm9qMpxAuvGk+vvTpvubDDctTq8y+KzUkPkTZiJ5uykXI75jkCagKDg==', NULL, '2026-09-27 22:30:39', NULL, 'RECEIVED', '5c2748f7718b781727536ff460670c09ff9403ba167af534e2cce06d2cc2ea04', '2026-09-27 22:30:44'),
(156, 'SIM-GATEWAY-001', 'JM-TSAVRI-S', 'H36DBhtNYh0PrghOidqGa6CqcBtscUBXHBZZQBjhSq8VFXNF3qoeT7Ry6CaccJ7AwOEjNfKAf3VY1ZEZMh6gxjsbSDkzm6xh1j+wt4LyJyRxCLmBiyUFXMjUhvKMOvF4uBgJBCv1pWr1jvs5s7FSLchv6U4M4sJujGLQzONs/SDaDrFPN+A6TKSFuMCoU+bOLaLDdIXF/y1z02om41PPEcU15QYKq95oU+HgZSOvLlkajW97jA==', NULL, '2026-09-28 08:44:22', NULL, 'RECEIVED', '19940197766e98f63b666540bce65a56de9ade2b7c7aaf81cadb117dd678124e', '2026-09-28 08:44:42'),
(157, 'SIM-GATEWAY-001', 'VD-UTKSPR-S', 'kItevqTFbjDbvCkltzz5ggQR9iG0r+DU0wLHaNWgzApQe2i6CSUXW5eWWjMOJQNOCJIoNMOKqASehVzR27x52Pn3b71XQKDe0QGWdLMCcGD2Ct6emkC1bnMKkCGS0z8UgyIxKUizcmz09mBHsnMr/zBIB2CLEUac6EAab+O5WAyTaHYqIg245Cx7YhKIf7tAKZ3GTTgG2v3/sdhVpLFhsSBs2i7paOOwPbohNCjPaWrUXYbxqPSX4KFxrIU=', NULL, '2026-09-28 11:04:00', '2026-09-28 11:09:00', 'EXPIRED', '7f9a9fca345df686c8f670a5dcedb938898f35b1227146ffa502a7037c193796', '2026-09-28 11:04:12'),
(158, 'SIM-GATEWAY-001', 'JM-TSAVRI-S', 'FnhgwTVnTYso5wKzeL0gJRgMaTNtnbzV1sM6sB058Farvqi8VUjW4PhvKEDaTfg3Wg81DSkqjywSTONydc5+YhbROFrod/PmRCDPGgvzuhme05Z1CHmn5UR2fmJAmeb/c7VyKEpHzUR0lJqXkHLoZUwHqsoxllTAeUGY+7svGEE5IDwgcxnybS3uklTWPjzHHarC+SvQz/PVIIxL0r6ZX6CAZHfd1GBKDO2h5PwQDtifJHxE8Q==', NULL, '2026-09-28 12:54:41', NULL, 'RECEIVED', 'beac279a62d3ea69e9bd1aec0931e36b8b38ec7368052fa18f91ac6e876e71dc', '2026-09-28 12:54:56'),
(159, 'SIM-GATEWAY-001', 'JD-SLCBNK-T', 'zWJqdOHm++ZYUmPcXUo4fIM84QIPO1KwFKDael8iV83uS2bwewEzquzuitHjPSmk/hQWMfbsJ1Xir0UNatIQ9WeTGkBDE9mVOBDOW2gjpEAeEN6tH9KB9w7Jp3tiNFLT6kGcr1seZNOwAZlEkW12WbnVRmqJTj3H8HgqWgs=', NULL, '2026-09-28 13:19:51', '2026-09-28 13:24:51', 'EXPIRED', 'd438fd2aeb8530575f28580b3e6583ce521bc81a27f03cabfc3a26d65b4f1d07', '2026-09-28 13:19:55'),
(160, 'SIM-GATEWAY-001', 'JX-FEDBNK-T', 'IasGx3RgK/j3QPk2lmnE4aU0IwHe6fvObM5OmcpR3XKEmuJRuxZjcjJTnUE9ARLr+fw4S83ILZqipN8S61MF/ZdMdWqzU23nclBR6C/KFKY4GVowO4tD1FVuIqUNv3PCJQYICuqRGUMsu4dwk8sR8UKx+7RZ2w5+ePQbusmlHa/VGS7qRTdbweAki9tdQms9syRVhgMeC5WxxHedkf7fAKKf8E19jDilC2vwLyuCGV7wi/czdEM=', NULL, '2026-09-28 13:21:15', NULL, 'RECEIVED', 'f133f9ca4bbf423051bcd707793f8ddd855753390c6a4f986ebfde8256d3a4d7', '2026-09-28 13:21:22'),
(161, 'SIM-GATEWAY-001', 'JK-UTKSPR-S', '43QNiZy1kRljcd0fqcJYGiInH1larYmheciWRKJcvabHDw0T/ImApDNK7QLoy3TG4RpoMlPp2kCTo7muacBTfVsiIbtF2xv8RuO4FsanK90xEyR0DCMm4QwdNkHl4U+yqn8b/giTkfZ85ZFUeewujbKASBdQ0X+boiwlZX8/Po9k5U6K46SyRQSkTz32/gX1Tjg2mkRFtstP/dPQKJum+nRosBFa3AuNK4f1VGY1rdJ4kC7NXhfsWty9Npk=', NULL, '2026-09-28 13:48:28', '2026-09-28 13:53:28', 'EXPIRED', '219f89a78d8844e41cd05d9babe58249ca09d54141b87eb46e0cbf2f4da86149', '2026-09-28 13:48:41'),
(162, 'SIM-GATEWAY-001', 'VM-UTKSPR-S', 'wId94bmh3vGQ4uCPdu5tMfcfqhzD9B8ODJEYBnmcV8OmzkC0480kT+46Miu8jBBncSOPKZSpq/DQrRwmxO+4sPX4oIiUfBUQQcOjOc8B+cUgnfra0VFXT2+ciWuIftp7kvFWFBnSFvQNGlaSRR59l2BFZfvp/dxVj64h8Pdr7evW+z0s3Xg17ZMrhB9H0F1Za2oNIByY3EGMpEvtLXckdIQwGCjxDx07da1tjSt1kIooaR3LlMAXv+TNM2E=', NULL, '2026-09-28 17:26:12', '2026-09-28 17:31:12', 'EXPIRED', '503a86653e2a7a871a056ab0b20e6ec942f5ef5581d9e1d7dcb1bc12cd871b19', '2026-09-28 17:26:23');

-- --------------------------------------------------------

--
-- Table structure for table `kyb_documents`
--

CREATE TABLE `kyb_documents` (
  `id` bigint UNSIGNED NOT NULL,
  `customer_id` bigint UNSIGNED NOT NULL,
  `doc_type` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `file_path` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `file_orig` varchar(180) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(24) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'PENDING',
  `reviewed_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `merchant_accounts`
--

CREATE TABLE `merchant_accounts` (
  `id` bigint UNSIGNED NOT NULL,
  `customer_id` bigint UNSIGNED NOT NULL,
  `merchant_id` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL,
  `display_name` varchar(180) COLLATE utf8mb4_unicode_ci NOT NULL,
  `mode` varchar(12) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'LIVE',
  `api_key_hash` char(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `api_key_hint` varchar(24) COLLATE utf8mb4_unicode_ci NOT NULL,
  `api_secret_encrypted` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `webhook_secret_encrypted` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `webhook_url` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `return_url` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `merchant_accounts`
--

INSERT INTO `merchant_accounts` (`id`, `customer_id`, `merchant_id`, `display_name`, `mode`, `api_key_hash`, `api_key_hint`, `api_secret_encrypted`, `webhook_secret_encrypted`, `webhook_url`, `return_url`, `active`, `created_at`, `updated_at`) VALUES
(1, 5, 'MER0001', 'Super Chefs', 'LIVE', '2dfa225468cd16ae93cd7d17bb4e7d6157e44af467304a9c49af5e0843c52814', '96bb37f8', 'KcOfv6Iv7PQmw7PyySIXXFC2v2Myi3Mzwz6Fcz9x+l014EF5sooEaUSX/E0bh/gCtgtUmsz46i5YZXkMCrrGzOlo3vNu8Lv70/S/mD4qEKK7y7efwfKJHVapRhY=', 'BY1ktewzegSFMBxa/nRqlQmXgBxMSU9+x5B70nSZKhEdyqM2ZFnjFuG6rfD04OPIMRRDQDzzx6rFOm0GN0bCRuDifB1UXteaP+BsZ36tyqRC5A==', NULL, NULL, 1, '2026-10-10 09:51:43', '2026-10-10 09:51:43'),
(2, 6, 'MER0002', 'K K V S TRADERS', 'LIVE', '159eb7ba6afcf7873f28655ec4dc4e6934bbc51a51e7ff22efb34c2ca9eace33', '09aefa11', 'zreqZDFO8TC/OEuCC3vvad0uBjH0rPSsu+BA6GSK5y3UeEGqtBxfsd+OTgEUQ4KkfW7E/XtPxCd9XiJwPYME75IqY7UcACmRPQH1lY1GlvMoiyyTqQ9vWJ7twjA=', '40vc+5gd+nTLdI4IyTksE9nkvW0Ym7/XwweFQ4jEfFCjfGlo8XKBlVFfg9yyYbLbhQLpt6Tcs9YYETcLTfIJa8H7wOf4KY1gYz09P2SXM/+ESg==', NULL, NULL, 1, '2026-10-11 10:15:27', '2026-10-11 10:15:27'),
(3, 6, 'MER0003', 'K K V S TRADERS', 'LIVE', 'd7abf1fe4f82de13f288bf4458d37bd6c2b2ac279a49e455d64c61cc8ee87137', '3fd1606a', 'n7sS02Fti+NJ8Pg3GxZ7ifEpasOs8sKWHfQu1bgO72rO8aoLLy3mQB0lW8Nv+72rHUlg+n6StiUdAZYeSRZEz5ZMUtHSiwoyXTdCSzqZMJXy8oMiwH4RJAhT56s=', 'Y9nox2C3RPzeuf4SfHEDvIHi0cal15sUBIu/o+BXIxLTdgvlWBPx07L83dxXegVSzoSyjyNUNmN7yWjSltTQxj5D9XMB/GqKSZ+TS6Hh0wAsYw==', NULL, NULL, 1, '2026-10-12 13:23:57', '2026-10-12 13:23:57'),
(4, 7, 'MER0004', 'Uncle test', 'LIVE', 'adf38f81d6b4a907c646dfb1312e973b47964493b3f2a5c955106f207bc26d05', 'a0699ef5', 'jqwaeMpdKJZNfK9v71Q51Zm0Kw7MPWxMeoFw3f7xsFev+X0FZRLGBvB9rHFuimGb5nw2Cp8xXpcnudUpGESHw/ZTpxtf4gFw42VjtWdizZ5fKnCJDfjQIt+9iR0=', 'twdYXODTb4CMKVt2RgWPL1yQicGBNef+JC4A6S80Zag8eIgdljVAdekjNKHElHX+zTldiZLHcjaHlJ3AA5jS9CzYjjNVd6be53xgKImKEpQ7sw==', NULL, NULL, 1, '2026-10-13 11:01:50', '2026-10-13 11:01:50'),
(5, 8, 'MER0005', 'uncle test 2', 'LIVE', 'd8db1cfa8d9ffed58a1dd85f537eba842a84e04103164091d782762c9ff5c1df', '38d42e09', 'lBJtaeceumDf3y7N/64mtd/FTxQ/Brzz9nlsdCyNyPp7SB/qQP7awa/kTeVegZWXDSZR36qTDJ47ODBksZ7ig0ONtSV7kAMNswfyyqdyUjJli1WSknJ39gV7Dhs=', 'HRWzNVL2r9/yxVva5a63mwm4xTSyZHxD8KA8PMgLshwEWeM8i9YUnbnM4YM3Ddx5eyvJrYDf7mffyH+xNe7WUpp5t2t7We+TisvbDJkyBjUF6Q==', NULL, NULL, 1, '2026-10-15 13:27:32', '2026-10-15 13:27:32'),
(6, 9, 'MER0006', 'uncle test 3', 'LIVE', '352bedb4d3eea94c4e1411cf8340b706d21855f6eb9aa310a1777c176a9d163f', '5c36b5b3', 'cEZy9BopVdUd7Y/e7CidRpMNRkBay6ogw5wvuRW+kTrKczbuUycvp06J+47ydmL4b7Hfxxuso0+CVLVHbRqcySthrVRot1bNxSf81k9/mMkn01SFp/Pz0Zd8FTE=', 'HTuVfZxQynW6Akg5q5ePy/cS1bzFSkccSqz+c1PYFp8K0m6m3hE22dlPDXy/x97B7ngucbXtqv8Fzrb8ZxZRxOu2uUijyz22AeTaCHltHl4vxQ==', NULL, NULL, 1, '2026-10-21 12:38:24', '2026-10-21 12:38:24'),
(7, 10, 'MER0007', 'uncle tst 4', 'LIVE', '55ada6e75d4bc788f911fb41fbd4cf71ba430a89f7d34699bf200fb2f4022a62', '60b02db1', 'gMZMLaAgxxGMjpERRSZTNrYCvRt5muD5Owry21hUwdnz6N6d7P7+vZguFn2bEjqsns283z0JMVtF0w0YmIjTxbCogaFi84CuqDCnOkJg43N+Ge/v5bNu15fedoE=', 'ndYlJMjIVsJCKoYW2wrdsRXnBaBruxtdZhz83Uz550hlFS1Mrnah+A262iTDNBWBvQfZEVqHwsgLhIVO9xEMg3G6YBOehu5RGZu12/uHcsT8yQ==', NULL, NULL, 1, '2026-10-21 13:31:35', '2026-10-21 13:31:35'),
(8, 11, 'MER0008', 'kakuzuSAMA', 'LIVE', 'b45f25be8305f2edb0e2638e20c36d4088dd78cddfb9fab263a49194538fa45f', 'a526c7cf', '7kJYQMa9FQDvJNwJ8TB0tuFO3NmKtm4NcWijFZPH1fOO7poOZRAOSO3Eo0/6CeEyAH44BDJCiu+8OGRsRSRPMzdD4hy1EBhK3SPmsxiALuN9E2eMjDshdlKX6yg=', '7O4wSiUcPG0jQ11nORnZyqUygeWp27BP9jp1npRl4vWGS/UBZK+g+m4pfbRsyPJbgC01ts2KdyT9955/5Av5Whe057M4gkLnfHraWPS1V7mFzw==', NULL, NULL, 1, '2026-10-22 05:06:57', '2026-10-22 05:06:57'),
(9, 12, 'MER0009', 'ramsam', 'LIVE', 'a18b7c86d3e4408f2d7480a00e9bb572e68c2f626075450a5bd42014e7e15c99', 'd42bfa93', 'pHL+h/FHTZe79Mkgzn1eHtknV0ts6ky+mbh0XYmtdBPcE5Pjoc7Lfrfi+ysnxNEI5xmRwBOJDAU05nQoUG5ruxoMsvJajx/ogHNqQXy1DAOZgUDTQifUGbG1rI0=', 'Lf9R58ak1R7qND6y6sPsQ6Y1/UmCEfCZvPGw1falGprkzJfcx0gqZD+nshlfo9X+JB3vscDtCuxcN9ov/0L4VSFzzKBV6r1w2r2+Ibb0VGCqXQ==', NULL, NULL, 1, '2026-10-22 05:26:45', '2026-10-22 05:26:45'),
(10, 13, 'MER0010', 'lollGames', 'LIVE', '9af261b2d226fa4807aa798028d1ca25e35611b2e65f78bd0c65be375e981782', '2c863680', 'y5FYeeEVmt/AlPptN8Wy01VLZjvzwIHx84RqMeP87WptszNNjv/GVeIvhB66w9XEA3B3mkEBAxnAWDS1cPAsqMu0ZIM+Mw4davJB7OAj5NeSVJQzy9851NJngkQ=', 'pBPrFdONGqdkT1B0+CdGDHmBLaq4us6ztybzzSus5xdf237pmnmJgdZlVOe6M7l8ief8deSpDu7dl3ts7IvkztlhxE8duFvr4OC6MZkn5DW+Bw==', NULL, NULL, 1, '2026-10-22 07:28:32', '2026-10-22 07:28:32'),
(11, 13, 'MER0011', 'lollGames', 'LIVE', 'a00973fd20f77b341737feee03b39e424b235320387af3bcdf10e848676d9a42', '317558b9', '0T0lmeWsf6DJStItSfszxHawEblHJOnremvyJIJkdbQoju3atDdmcYfcq6Fm3a9KdR+hfzYWVLXuzw8r0ZpNtJQ1kFqsawXcbOPqnMaCW1iQ1Q2ft4undDx6Cwk=', 'niExhKok/7LGlRRZh1fijTvZhLIPeDxkFmJ5nTyuD2K9Vgw+zs/7Z2U6o2whHKLRgOHABXgD7kCHJOAiSJtpd9qER2bgaKpQU7zf4IXJV0jOog==', NULL, NULL, 1, '2026-10-22 10:18:57', '2026-10-22 10:18:57'),
(12, 13, 'MER0012', 'lollGames', 'LIVE', '316996d0258cc15a18c91ba38b13e27d311e49f60f2c9b9f66e9d8d8e557ae92', 'b391a059', '3anMefFsw4OWDti+pqfbI4PLXLUG41Yue0f6xollyYsaDHp4JBjb5Sv09tAo5i1lxQWyr/9WgAz7EE3ogzH7zC4ePxFjri88iNDKgx/pcpONe/qA1oUKWorlDjo=', 'PTKzTkhQMOa4eX6L5b+ni4r/SmOJepyyXum6PJu5ZcMJyTyCE9Bzz7BwMBwIdgpSVAiUxquKTHGSQaDkXSKy77bKQghpMx/gNrs4pW+EBfib0A==', NULL, NULL, 1, '2026-10-23 03:15:24', '2026-10-23 03:15:24'),
(13, 13, 'MER0013', 'lollGames', 'LIVE', '85d4d1c744e8bb962bbc31e53fd53c0d3195ec9ebeacad92fef5a8cfcaaa60cf', '3442d38a', 'hMI+YFqLA12u8uczOVXGv3WsFfrAHoembId0dv6Ig8lX/hOtCnx4BmyCMWKHaXscIiEwLu1i4Dhxh9Q0ozWsMR3FDqUg5ErXo3yU+50ifv+GS2laHBKt1nyrc8U=', 'n8SeeDBrTsDbIqUt4LI6ZAVVHLV+el/8HL9w3tkYDceoAKQ1Oqv3oLHKkTGmQx2qAtEpvYHApFjJLywWGVtb7PywRFFrvaGlM0TgXuo6IPpP1A==', NULL, NULL, 1, '2026-10-23 03:22:31', '2026-10-23 03:22:31'),
(14, 13, 'MER0014', 'lollGames', 'LIVE', 'a1a3a4d954867daf0ebc16505ba98836c9d08c3d5467a299438aca0fee309389', 'dc1adce6', 'k8E5ZvBf4NcmUU2DXK0hyJYsymjrzZz3kxGAtI2XDCJCcQGrxamEY9292aouktZva3b9PHe6aNR27NiVxvwerREU6w1exBu7kVfnw2uB1sfkBan7PbHziT4+6co=', 'tSJU6+f6qDDVHYOKd3CbxLBYcGIC3TE2jynMYSxfZi20iUeapVXRUy03SsP2GrwQod8OFaP1rEXNtGLBqaMDoBzSqhMSykb07scdoxrV44COSg==', NULL, NULL, 1, '2026-10-23 03:27:21', '2026-10-23 03:27:21'),
(15, 13, 'MER0015', 'lollGames', 'LIVE', 'acd34714cfd3e01d4ec798bf716b190691f522cb175b869017cded1fb83ec7f1', 'd4263af4', 'qkHXpf3+zwTz37Gbb2c690vNzLQ2XnfA3aqhZNEahwqqPs31nhqLvlhRVcgU6jLg15sy5x1rfu3M/97dvyUyPbbN8kyrbY6GpRYu7vCAE81u17rVT6DkJSIA5ak=', 'soXPDyvPODkgQTaRk1AqHF9ZW4ci+iCf/RzZtVgDlOtbDxxXjcGhcMEoby4Arg2lPeyDNhOuqi8phwaeQvlMnodSMduYgQ3uSgIq4AF5zRazuw==', NULL, NULL, 1, '2026-10-23 04:01:10', '2026-10-23 04:01:10'),
(16, 13, 'MER0016', 'lollGames', 'LIVE', 'd6196c9fed8c67919481501c5f7c706518dff0b3ac04050d1cb1afe079171442', '25d82f9b', 'p1U30ryoSXdp6PAxFOiCpFGFq194cb0JmYI1e53zzxEQx7qe83EM0YGju2BoFCv2fGRi+L7n7iw5eAR6hVaMtqVMwNBVRBgxx689cJEfwdhdc7l2/CgdBQ0IWZk=', 'oRTf4+EXtokHUzbHcWksOyRRVfv2NUmEK07CJmbu+A3InzJVmfOpSlm83Yj/J59IbrFg3gkAB3QpsIjiOdSkMphExwLHKmkccQpAYPNvJhzfqA==', NULL, NULL, 1, '2026-10-23 05:15:59', '2026-10-23 05:15:59'),
(17, 14, 'MER0017', 'uncle test 10', 'LIVE', '61580426a17b9a4d51802b7ea66dd9ac70650db6ac7825c89073def8758b47a5', '340579ca', 'RSl9sXxv3kWQFSp0i8mPFWiPArqUzefWx+bNmFJ/s9h/hdqXxzZXyV9I0JBp5EE8rxn3WMlu1SUKt6u8JXYWSUYlrA047B3d5OatQYjpXq5Z12xZ/1Td6cMvTpw=', 'ltjahE1dp5g2yDSAYIdE69nnfXM+RQbwxi6Gk+MoZ1YZ0h5NbV15Cg0y+gCKsjQ5h8C20jvgHI7JD9Jt5/75bY8Etdrmw2dssBTCt/g5CGoO0Q==', NULL, NULL, 1, '2026-10-28 10:01:37', '2026-10-28 10:01:37'),
(18, 15, 'MER0018', 'MAHESH KV', 'LIVE', '416c18adfc6afc22ca400894aedb283a192d99b699f567d823d42df890094756', '66fe0c81', 'BqYVUEeQLXZ/CZgVNCIq1mwss+Nc8YOKM1saP1YLwOpc3vpX4s2icBcO1YqnQc09TMThfwkXPQ0RC+eL0U47FPcxc9Gn5y1jRFyPOCBjfvR8E6ynXolsEieupXM=', 'c7G50CEUtOSHto4aO+T9vY1yoZLQH4j/CoIixVgGAzZnPoQaZvuYYaY+NuG9R18zP5Jy/5oV4jdTddIXIUVG/NT/PEd4k6guzxqWxDz6ssZXFQ==', NULL, NULL, 1, '2026-10-28 11:47:36', '2026-10-28 11:47:36'),
(21, 16, 'MER0019', 'uncletest 13', 'LIVE', 'fecb0abee32c143e3cdae17d16253d1857d7156f329375dc02d9f1384f0352a4', '73c98332', 'XV8P/pSHZioHph0FrpjJrHdRoDeftA/2CeEsEXv6LUOhDABpzYjqd+KqVT4e1RC3n1pLZzzvyeNdNEmPSjUMREg9/RKcV3WczGNy2cbzshRrDYi5uJYePFrioI4=', 'YR22fdQu+Y8enaF6tmKsWfbb3GgY2gpnkggMM8KaWKNPS7IMW3G/jraoYxDorRxSkHLROxytZANmatkBUspSHoK6HkHXj6UH87S84NpGWJXDXA==', NULL, NULL, 1, '2026-10-29 05:57:50', '2026-10-29 05:57:50'),
(22, 17, 'MER0020', 'bamsbam', 'LIVE', '48a242770d04d686959d1bca5834ba6140a2b52ec8721fdf235ea565ce50291c', '7b9fe8e7', 'MPh5dEBWp6hyPXyyGE2xb7pGXo39le5IC2wb7u6o25AtYJ7QbI2fX3oEE6nyQic6mTzc0EM5+wvc2bMFwIoodPhgmYOqJtjSXiwjLR7ORifvLSUgKUkb/6Fo/Hs=', 'v/Rt4vvy8xtd0uCpubbLMdWM+K28vLrA0ZAyPXNyPp9LoWnA19C+7G0F3XtaVyD8tAAbIG3+yBLdRMwDxPc2yoDzSOsUQrvpilcbQYPoH9TDDA==', NULL, NULL, 1, '2026-10-29 10:01:33', '2026-10-29 10:01:33');

-- --------------------------------------------------------

--
-- Table structure for table `merchant_clients`
--

CREATE TABLE `merchant_clients` (
  `id` bigint UNSIGNED NOT NULL,
  `client_id` varchar(64) COLLATE utf8mb4_general_ci NOT NULL,
  `client_name` varchar(120) COLLATE utf8mb4_general_ci NOT NULL,
  `display_name` varchar(200) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `logo_url` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `theme_color` varchar(7) COLLATE utf8mb4_general_ci NOT NULL DEFAULT '#FF6B35',
  `support_whatsapp` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `support_email` varchar(200) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `video_url` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `website_url` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `quick_amounts` varchar(500) COLLATE utf8mb4_general_ci NOT NULL DEFAULT '100,500,1000,2000,5000,10000,25000,50000',
  `api_secret` varchar(128) COLLATE utf8mb4_general_ci NOT NULL,
  `active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `merchant_clients`
--

INSERT INTO `merchant_clients` (`id`, `client_id`, `client_name`, `display_name`, `logo_url`, `theme_color`, `support_whatsapp`, `support_email`, `video_url`, `website_url`, `quick_amounts`, `api_secret`, `active`, `created_at`) VALUES
(1, 'YEEDIPAY-PORTAL', 'YeediPay Portal', NULL, NULL, '#FF6B35', NULL, NULL, NULL, NULL, '100,500,1000,2000,5000,10000,25000,50000', '25ebef0d6d15a6958e9a36249519d23f7c6d8247f8395c90d29a9b8cb58d0b9d', 1, '2026-09-29 12:23:23');

-- --------------------------------------------------------

--
-- Table structure for table `merchant_orders`
--

CREATE TABLE `merchant_orders` (
  `id` bigint UNSIGNED NOT NULL,
  `merchant_account_id` bigint UNSIGNED NOT NULL,
  `transaction_id` bigint UNSIGNED NOT NULL,
  `order_id` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `amount` decimal(14,2) NOT NULL,
  `currency` varchar(8) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'INR',
  `buyer_name` varchar(180) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `buyer_mobile` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `buyer_email` varchar(180) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `return_url` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'PENDING',
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `merchant_orders`
--

INSERT INTO `merchant_orders` (`id`, `merchant_account_id`, `transaction_id`, `order_id`, `amount`, `currency`, `buyer_name`, `buyer_mobile`, `buyer_email`, `return_url`, `status`, `created_at`, `updated_at`) VALUES
(1, 2, 189, 'ORDER1002', 100.00, 'INR', 'Customer Name', '9876543210', NULL, NULL, 'SUCCESS', '2026-10-12 10:03:38', '2026-10-12 11:33:58'),
(2, 2, 206, '202610122152', 499.99, 'INR', 'test', '9876543210', NULL, NULL, 'PENDING', '2026-10-12 13:16:17', '2026-10-12 13:16:17'),
(3, 2, 207, '202610122153', 499.99, 'INR', 'test', '9876543210', NULL, NULL, 'PENDING', '2026-10-12 13:17:51', '2026-10-12 13:17:51'),
(4, 2, 208, '202610122154', 499.97, 'INR', 'test', '9876543210', NULL, NULL, 'PENDING', '2026-10-12 13:19:37', '2026-10-12 13:19:37'),
(5, 2, 210, '202610122155', 500.00, 'INR', 'test', '9876543210', NULL, NULL, 'PENDING', '2026-10-12 13:25:35', '2026-10-12 13:25:35'),
(6, 2, 216, '202610132156', 500.00, 'INR', 'test', '9876543210', NULL, NULL, 'PENDING', '2026-10-13 05:37:55', '2026-10-13 05:37:55'),
(7, 2, 217, '202610132157', 400.00, 'INR', 'test', '9876543210', NULL, NULL, 'PENDING', '2026-10-13 05:37:59', '2026-10-13 05:37:59'),
(8, 3, 218, '202610132158', 500.00, 'INR', 'tonny', '9876543210', NULL, NULL, 'PENDING', '2026-10-13 06:15:26', '2026-10-13 06:15:26'),
(9, 3, 219, '202610132159', 500.00, 'INR', 'tonny', '9876543210', NULL, NULL, 'PENDING', '2026-10-13 06:33:16', '2026-10-13 06:33:16'),
(10, 4, 234, 'ORDER1001', 100.00, 'INR', 'Customer Name', '9876543210', NULL, NULL, 'PENDING', '2026-10-13 11:10:26', '2026-10-13 11:10:26'),
(11, 4, 235, 'ORDER1791889909681', 100.00, 'INR', 'Customer Name', '9876543210', NULL, NULL, 'PENDING', '2026-10-13 11:11:49', '2026-10-13 11:11:49'),
(12, 4, 236, 'ORDER1791890066172', 100.00, 'INR', 'Customer Name', '9876543210', NULL, NULL, 'PENDING', '2026-10-13 11:14:26', '2026-10-13 11:14:26'),
(13, 4, 237, 'ORDER1791890092332', 100.00, 'INR', 'Customer Name', '9876543210', NULL, NULL, 'PENDING', '2026-10-13 11:14:52', '2026-10-13 11:14:52'),
(14, 4, 238, 'ORDER1791890158626', 100.00, 'INR', 'Customer Name', '9876543210', NULL, NULL, 'PENDING', '2026-10-13 11:15:58', '2026-10-13 11:15:58'),
(15, 5, 268, 'ORDER1792071522124', 1.00, 'INR', 'Test', '9876543210', NULL, NULL, 'PENDING', '2026-10-15 13:38:43', '2026-10-15 13:38:43'),
(16, 5, 269, 'ORDER1792071605646', 10.00, 'INR', 'uncle test 2', '8074935522', NULL, NULL, 'PENDING', '2026-10-15 13:40:06', '2026-10-15 13:40:06'),
(17, 5, 270, 'ORDER1792071781241', 10.00, 'INR', 'Customer', '9876543210', NULL, NULL, 'PENDING', '2026-10-15 13:43:01', '2026-10-15 13:43:01'),
(18, 5, 271, 'ORDER1792071828733', 10.00, 'INR', 'Customer', '9876543210', NULL, NULL, 'PENDING', '2026-10-15 13:43:49', '2026-10-15 13:43:49'),
(19, 5, 272, 'ORDER1792071858082', 10.00, 'INR', 'Customer', '9876543210', NULL, NULL, 'PENDING', '2026-10-15 13:44:18', '2026-10-15 13:44:18'),
(20, 5, 274, 'ORDER1792071990556', 10.00, 'INR', 'Customer', '9876543210', NULL, NULL, 'PENDING', '2026-10-15 13:46:30', '2026-10-15 13:46:30'),
(21, 5, 276, 'ORDER1792072065273', 10.00, 'INR', 'Customer', '9876543210', NULL, NULL, 'PENDING', '2026-10-15 13:47:45', '2026-10-15 13:47:45'),
(22, 6, 284, 'ORDER1792586862145', 10.00, 'INR', 'Customer', '9876543210', NULL, NULL, 'PENDING', '2026-10-21 12:47:43', '2026-10-21 12:47:43'),
(23, 6, 285, 'ORDER1792586891984', 10.00, 'INR', 'Customer', '9876543210', NULL, NULL, 'PENDING', '2026-10-21 12:48:12', '2026-10-21 12:48:12'),
(24, 6, 286, 'ORDER1792587189169', 10.00, 'INR', 'Customer', '9876543210', NULL, NULL, 'PENDING', '2026-10-21 12:53:10', '2026-10-21 12:53:10'),
(25, 6, 287, 'ORDER1792589113648', 10.00, 'INR', 'Customer', '9876543210', NULL, NULL, 'PENDING', '2026-10-21 13:25:14', '2026-10-21 13:25:14'),
(26, 7, 288, 'ORDER1792589804899', 10.00, 'INR', 'Customer', '9876543210', NULL, NULL, 'PENDING', '2026-10-21 13:36:46', '2026-10-21 13:36:46'),
(27, 7, 289, 'ORDER1792589864988', 10.00, 'INR', 'Customer', '9876543210', NULL, NULL, 'PENDING', '2026-10-21 13:37:46', '2026-10-21 13:37:46'),
(28, 7, 290, 'ORDER1792590615200', 10.00, 'INR', 'Customer', '9876543210', NULL, NULL, 'PENDING', '2026-10-21 13:50:17', '2026-10-21 13:50:17'),
(29, 11, 305, 'YG2610221623576691E4', 49.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-22 10:53:58', '2026-10-22 10:53:58'),
(30, 11, 306, 'YG2610221624013BC08E', 49.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-22 10:54:03', '2026-10-22 10:54:03'),
(31, 11, 307, 'YG2610221624039D530A', 49.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-22 10:54:04', '2026-10-22 10:54:04'),
(32, 11, 308, 'YG26102216240371D5D8', 49.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-22 10:54:05', '2026-10-22 10:54:05'),
(33, 11, 309, 'YG2610221624049829A3', 49.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-22 10:54:05', '2026-10-22 10:54:05'),
(34, 11, 310, 'YG2610221624048313F9', 49.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-22 10:54:06', '2026-10-22 10:54:06'),
(35, 11, 311, 'YG261022162405284099', 49.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-22 10:54:06', '2026-10-22 10:54:06'),
(36, 11, 312, 'YG2610221624050E9430', 49.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-22 10:54:07', '2026-10-22 10:54:07'),
(37, 11, 313, 'YG261022170916ECF5E8', 49.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-22 11:39:18', '2026-10-22 11:39:18'),
(38, 11, 314, 'YG261022170917452476', 49.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-22 11:39:18', '2026-10-22 11:39:18'),
(39, 11, 315, 'YG261022170917AA96C1', 49.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-22 11:39:19', '2026-10-22 11:39:19'),
(40, 11, 316, 'YG261022173540CAB4D2', 49.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-22 12:05:41', '2026-10-22 12:05:41'),
(41, 11, 317, 'YG261022173604090269', 49.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-22 12:06:05', '2026-10-22 12:06:05'),
(42, 11, 318, 'YG2610221736069E1068', 49.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-22 12:06:07', '2026-10-22 12:06:07'),
(43, 11, 319, 'YG261022173609D277B2', 49.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-22 12:06:11', '2026-10-22 12:06:11'),
(44, 11, 320, 'YG2610221736129CA074', 49.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-22 12:06:13', '2026-10-22 12:06:13'),
(45, 11, 321, 'YG261022173613EAE903', 149.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-22 12:06:15', '2026-10-22 12:06:15'),
(46, 11, 322, 'YG26102217364318FF51', 49.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-22 12:06:45', '2026-10-22 12:06:45'),
(47, 11, 323, 'YG2610221738463FD951', 49.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-22 12:08:47', '2026-10-22 12:08:47'),
(48, 11, 324, 'YG26102217543640602E', 49.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-22 12:24:37', '2026-10-22 12:24:37'),
(49, 11, 325, 'YG2610221754392351E2', 149.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-22 12:24:40', '2026-10-22 12:24:40'),
(50, 11, 326, 'YG2610221754408C541F', 149.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-22 12:24:42', '2026-10-22 12:24:42'),
(51, 11, 327, 'YG261022175441724DF2', 149.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-22 12:24:42', '2026-10-22 12:24:42'),
(52, 11, 328, 'YG261022175442C8D43C', 49.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-22 12:24:43', '2026-10-22 12:24:43'),
(53, 11, 329, 'YG2610221807091548C4A4', 49.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-22 12:37:10', '2026-10-22 12:37:10'),
(54, 11, 330, 'YG261022180714177AC95E', 49.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-22 12:37:15', '2026-10-22 12:37:15'),
(55, 11, 331, 'YG261022180714C6732109', 49.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-22 12:37:16', '2026-10-22 12:37:16'),
(56, 11, 332, 'YG261022180722F8E03FFC', 49.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-22 12:37:23', '2026-10-22 12:37:23'),
(57, 11, 333, 'YG261022180722988102CF', 49.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-22 12:37:24', '2026-10-22 12:37:24'),
(58, 11, 334, 'YG26102218072374360A1C', 49.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-22 12:37:24', '2026-10-22 12:37:24'),
(59, 11, 335, 'YG261022181000175D08B9', 49.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-22 12:40:02', '2026-10-22 12:40:02'),
(60, 11, 336, 'YG261022181002F83E6614', 49.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-22 12:40:04', '2026-10-22 12:40:04'),
(61, 11, 337, 'YG26102218100594E0D4A4', 49.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-22 12:40:07', '2026-10-22 12:40:07'),
(62, 11, 338, 'YG26102218100686780A9B', 49.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-22 12:40:07', '2026-10-22 12:40:07'),
(63, 11, 339, 'YG2610221810062363102B', 49.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-22 12:40:08', '2026-10-22 12:40:08'),
(64, 11, 340, 'YG261022181007CA077DC7', 49.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-22 12:40:08', '2026-10-22 12:40:08'),
(65, 11, 341, 'YG2610221810535608DE', 49.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-22 12:40:55', '2026-10-22 12:40:55'),
(66, 11, 342, 'YG261022181638578A75D7', 49.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-22 12:46:40', '2026-10-22 12:46:40'),
(67, 11, 343, 'YG261022181640E98407A4', 149.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-22 12:46:42', '2026-10-22 12:46:42'),
(68, 11, 344, 'YG261022181641F3E92E43', 149.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-22 12:46:42', '2026-10-22 12:46:42'),
(69, 11, 345, 'YG261022181641A3E2CCC2', 149.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-22 12:46:43', '2026-10-22 12:46:43'),
(70, 11, 346, 'YG2610221816429EE0228E', 149.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-22 12:46:44', '2026-10-22 12:46:44'),
(71, 11, 347, 'YG261022181645C84193C5', 149.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-22 12:46:46', '2026-10-22 12:46:46'),
(72, 11, 348, 'YG261022182050987A2195', 49.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-22 12:50:52', '2026-10-22 12:50:52'),
(73, 11, 349, 'YG261022182052574EE61B', 49.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-22 12:50:53', '2026-10-22 12:50:53'),
(74, 11, 350, 'YG26102218244227F551F3', 49.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-22 12:54:44', '2026-10-22 12:54:44'),
(75, 11, 351, 'YG2610221824440C703890', 49.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-22 12:54:46', '2026-10-22 12:54:46'),
(76, 11, 352, 'YG2610221829599306A951', 49.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-22 13:00:01', '2026-10-22 13:00:01'),
(77, 11, 353, 'YG26102218300212A33580', 49.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-22 13:00:03', '2026-10-22 13:00:03'),
(78, 11, 354, 'YG2610221830024A27CE8E', 49.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-22 13:00:04', '2026-10-22 13:00:04'),
(79, 11, 355, 'YG26102218300346524E08', 49.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-22 13:00:05', '2026-10-22 13:00:05'),
(80, 11, 356, 'YG261022183004253877AC', 49.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-22 13:00:05', '2026-10-22 13:00:05'),
(81, 11, 357, 'YG261022183004B2ED5761', 49.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-22 13:00:05', '2026-10-22 13:00:05'),
(82, 11, 358, 'YG2610221830059E86B520', 49.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-22 13:00:06', '2026-10-22 13:00:06'),
(83, 11, 359, 'YG2610221830558633CC75', 49.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-22 13:00:57', '2026-10-22 13:00:57'),
(84, 15, 360, 'YG261023094445D86BD8', 49.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-23 04:14:46', '2026-10-23 04:14:46'),
(85, 15, 361, 'YG261023094446C457CA', 49.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-23 04:14:46', '2026-10-23 04:14:46'),
(86, 15, 362, 'YG26102309444882355F', 49.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-23 04:14:48', '2026-10-23 04:14:48'),
(87, 15, 363, 'YG26102309450552FBB8', 49.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-23 04:15:05', '2026-10-23 04:15:05'),
(88, 15, 364, 'YG261023094506C94172', 49.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-23 04:15:06', '2026-10-23 04:15:06'),
(89, 15, 365, 'YG261023094507052C3F', 49.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-23 04:15:07', '2026-10-23 04:15:07'),
(90, 15, 366, 'YG26102309450763F29A', 49.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-23 04:15:07', '2026-10-23 04:15:07'),
(91, 15, 367, 'YG2610230945071A3659', 49.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-23 04:15:07', '2026-10-23 04:15:07'),
(92, 15, 368, 'YG261023094507241A25', 49.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-23 04:15:07', '2026-10-23 04:15:07'),
(93, 15, 369, 'YG2610230945075A846D', 49.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-23 04:15:07', '2026-10-23 04:15:07'),
(94, 15, 370, 'YG261023094511BA81DE', 49.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-23 04:15:11', '2026-10-23 04:15:11'),
(95, 15, 371, 'YG261023095144D8B58F', 49.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-23 04:21:44', '2026-10-23 04:21:44'),
(96, 15, 372, 'YG26102310040269044C', 49.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-23 04:34:02', '2026-10-23 04:34:02'),
(97, 15, 373, 'YG261023100408EE3340', 149.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-23 04:34:08', '2026-10-23 04:34:08'),
(98, 15, 374, 'YG261023100529E88742', 149.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-23 04:35:29', '2026-10-23 04:35:29'),
(99, 15, 375, 'YG2610231005307B1080', 149.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-23 04:35:30', '2026-10-23 04:35:30'),
(100, 15, 376, 'YG261023100530C18661', 149.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-23 04:35:30', '2026-10-23 04:35:30'),
(101, 15, 377, 'YG2610231005306A23AC', 149.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-23 04:35:31', '2026-10-23 04:35:31'),
(102, 15, 378, 'YG261023100531DAA088', 149.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-23 04:35:31', '2026-10-23 04:35:31'),
(103, 15, 379, 'YG261023101025FA49E4', 49.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-23 04:40:25', '2026-10-23 04:40:25'),
(104, 15, 380, 'YG2610231010260F693B', 49.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-23 04:40:26', '2026-10-23 04:40:26'),
(105, 15, 381, 'YG261023101032F5E81C', 399.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-23 04:40:33', '2026-10-23 04:40:33'),
(106, 15, 382, 'YG261023101037AD7CEC', 399.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-23 04:40:37', '2026-10-23 04:40:37'),
(107, 15, 383, 'YG26102310103783D0B2', 399.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-23 04:40:37', '2026-10-23 04:40:37'),
(108, 15, 384, 'YG261023101037B5A30E', 399.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-23 04:40:38', '2026-10-23 04:40:38'),
(109, 15, 385, 'YG2610231010381684F1', 399.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-23 04:40:38', '2026-10-23 04:40:38'),
(110, 15, 386, 'YG261023101038C7E8E0', 399.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-23 04:40:38', '2026-10-23 04:40:38'),
(111, 15, 387, 'YG26102310103814963C', 399.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-23 04:40:38', '2026-10-23 04:40:38'),
(112, 15, 388, 'YG261023101041CD3ED8', 399.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-23 04:40:41', '2026-10-23 04:40:41'),
(113, 15, 389, 'YG261023101041784D58', 399.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-23 04:40:41', '2026-10-23 04:40:41'),
(114, 15, 390, 'YG26102310104170F109', 399.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-23 04:40:41', '2026-10-23 04:40:41'),
(115, 15, 391, 'YG261023101041D126D9', 399.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-23 04:40:41', '2026-10-23 04:40:41'),
(116, 15, 392, 'YG2610231016192FB17E', 149.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-23 04:46:19', '2026-10-23 04:46:19'),
(117, 15, 393, 'YG26102310162155887B', 149.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-23 04:46:21', '2026-10-23 04:46:21'),
(118, 15, 394, 'YG261023101621791DFB', 149.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-23 04:46:21', '2026-10-23 04:46:21'),
(119, 15, 395, 'YG2610231016216440D8', 149.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-23 04:46:21', '2026-10-23 04:46:21'),
(120, 15, 396, 'YG261023101622466CC5', 149.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-23 04:46:22', '2026-10-23 04:46:22'),
(121, 15, 397, 'YG261023101622F6B3DD', 149.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-23 04:46:22', '2026-10-23 04:46:22'),
(122, 15, 398, 'YG261023101622B9339E', 149.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-23 04:46:22', '2026-10-23 04:46:22'),
(123, 15, 399, 'YG261023101622133A02', 149.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-23 04:46:22', '2026-10-23 04:46:22'),
(124, 15, 400, 'YG261023101623DAC5CD', 149.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-23 04:46:23', '2026-10-23 04:46:23'),
(125, 15, 401, 'YG2610231016245AE105', 149.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-23 04:46:24', '2026-10-23 04:46:24'),
(126, 15, 402, 'YG261023101624922996', 149.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-23 04:46:24', '2026-10-23 04:46:24'),
(127, 15, 403, 'YG261023102419491B45', 149.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-23 04:54:19', '2026-10-23 04:54:19'),
(128, 15, 404, 'YG2610231025219F756F', 49.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-23 04:55:21', '2026-10-23 04:55:21'),
(129, 15, 405, 'YG2610231031125D1C9E', 49.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-23 05:01:12', '2026-10-23 05:01:12'),
(130, 15, 406, 'YG26102310312468E67C', 49.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-23 05:01:24', '2026-10-23 05:01:24'),
(131, 15, 407, 'YG2610231045435D6E1C', 49.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-23 05:15:43', '2026-10-23 05:15:43'),
(132, 16, 408, 'YG261023105322AEEA43', 49.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-23 05:23:22', '2026-10-23 05:23:22'),
(133, 16, 412, 'YG261023110545DA8354', 49.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-23 05:35:46', '2026-10-23 05:35:46'),
(134, 16, 413, 'YG261023111037E7B289', 49.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-23 05:40:37', '2026-10-23 05:40:37'),
(135, 16, 414, 'YG261023112002D045A9', 49.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-23 05:50:03', '2026-10-23 05:50:03'),
(136, 16, 415, 'YG261023112035C17C3F', 49.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-23 05:50:35', '2026-10-23 05:50:35'),
(137, 16, 416, 'YG261023114734CF5893', 49.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-23 06:17:35', '2026-10-23 06:17:35'),
(138, 16, 417, 'YG261023114748FB136F', 49.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-23 06:17:48', '2026-10-23 06:17:48'),
(139, 16, 418, 'YG2610231151435C379E', 49.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-23 06:21:43', '2026-10-23 06:21:43'),
(140, 16, 421, 'YG261023165911960371', 49.00, 'INR', 'mimi', '9398907446', NULL, NULL, 'PENDING', '2026-10-23 11:29:12', '2026-10-23 11:29:12');

-- --------------------------------------------------------

--
-- Table structure for table `merchant_webhook_deliveries`
--

CREATE TABLE `merchant_webhook_deliveries` (
  `id` bigint UNSIGNED NOT NULL,
  `event_id` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `merchant_account_id` bigint UNSIGNED NOT NULL,
  `merchant_order_id` bigint UNSIGNED NOT NULL,
  `event_type` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `webhook_url` varchar(500) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload_json` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `signature` varchar(128) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(24) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'PENDING',
  `attempts` int NOT NULL DEFAULT '0',
  `next_retry_at` datetime DEFAULT NULL,
  `response_code` int DEFAULT NULL,
  `response_body` varchar(1000) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `last_error` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `otp_codes`
--

CREATE TABLE `otp_codes` (
  `id` bigint UNSIGNED NOT NULL,
  `customer_id` bigint UNSIGNED NOT NULL,
  `otp_hash` varchar(128) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expires_at` datetime NOT NULL,
  `consumed` tinyint(1) NOT NULL DEFAULT '0',
  `attempts` int NOT NULL DEFAULT '0',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `otp_codes`
--

INSERT INTO `otp_codes` (`id`, `customer_id`, `otp_hash`, `expires_at`, `consumed`, `attempts`, `created_at`) VALUES
(1, 4, '359b43ede1318d16087b748af8e907700ff6f231fed697b32f49e54bddb12dfd', '2026-10-10 13:26:18', 0, 0, '2026-10-10 13:21:18');

-- --------------------------------------------------------

--
-- Table structure for table `otp_requests`
--

CREATE TABLE `otp_requests` (
  `id` bigint UNSIGNED NOT NULL,
  `reference_id` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expected_sender` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `matched_sms_id` bigint UNSIGNED DEFAULT NULL,
  `status` enum('PENDING','MATCHED','USED','EXPIRED','CANCELLED') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'PENDING',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `expires_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `payout_connectors`
--

CREATE TABLE `payout_connectors` (
  `id` bigint UNSIGNED NOT NULL,
  `customer_id` bigint UNSIGNED NOT NULL,
  `bank_id` bigint UNSIGNED NOT NULL,
  `mode` varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'UAT',
  `status` varchar(24) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'UNVERIFIED',
  `verified_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `portal_bank_sms_events`
--

CREATE TABLE `portal_bank_sms_events` (
  `id` bigint UNSIGNED NOT NULL,
  `device_id` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `android_event_id` char(64) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bank_code` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL,
  `amount` decimal(14,2) NOT NULL,
  `utr` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `account_last4` char(4) COLLATE utf8mb4_unicode_ci NOT NULL,
  `sender_id` varchar(80) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sms_time` datetime NOT NULL,
  `raw_body` text COLLATE utf8mb4_unicode_ci,
  `match_status` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL,
  `transaction_id` bigint UNSIGNED DEFAULT NULL,
  `candidate_refs` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `candidate_customers` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `portal_bank_sms_events`
--

INSERT INTO `portal_bank_sms_events` (`id`, `device_id`, `android_event_id`, `bank_code`, `amount`, `utr`, `account_last4`, `sender_id`, `sms_time`, `raw_body`, `match_status`, `transaction_id`, `candidate_refs`, `candidate_customers`, `created_at`) VALUES
(1, 'YP2BD9DACA', NULL, 'ICICI', 500.00, '528746392018', '1234', NULL, '2026-09-29 03:23:59', 'Your a/c XX1234 is credited with INR 500.00 on 29-09-2026 08:53:59. UPI/528746392018. Avl Bal: INR 5,500.00', 'REVIEW_REQUIRED', NULL, 'YDPT0001ICI09290323597A80A9,YDPT0001ICI0929032359F9B42D', NULL, '2026-09-29 03:23:59'),
(2, 'YP2BD9DACA', NULL, 'ICICI', 777.00, '528746392099', '1234', NULL, '2026-09-29 03:23:59', 'Your a/c XX1234 is credited with INR 777.00 on 29-09-2026 08:53:59. UPI/528746392099. Avl Bal: INR 5,500.00', 'UNMATCHED', NULL, NULL, NULL, '2026-09-29 03:23:59'),
(4, 'YP2BD9DACA', NULL, 'ICICI', 500.00, '613142651151', '1234', NULL, '2026-09-29 03:24:55', 'Your a/c XX1234 is credited with INR 500.00 on 29-09-2026 08:54:55. UPI/613142651151. Avl Bal: INR 5,500.00', 'REVIEW_REQUIRED', NULL, 'YDPT0001ICI09290323597A80A9,YDPT0001ICI0929032359F9B42D,YDPT0001ICI09290324557A9737,YDPT0001ICI09290324553D79A1', NULL, '2026-09-29 03:24:55'),
(5, 'YP2BD9DACA', NULL, 'ICICI', 777.00, '722812351725', '1234', NULL, '2026-09-29 03:24:55', 'Your a/c XX1234 is credited with INR 777.00 on 29-09-2026 08:54:55. UPI/722812351725. Avl Bal: INR 5,500.00', 'UNMATCHED', NULL, NULL, NULL, '2026-09-29 03:24:55'),
(8, 'YEEDI-EF427D43', '9b1f99d0bf61a74b54331851719f87cd9e749c82c32c1db2bb6c2bd1a3c77702', 'JKMERCHANT', 1.00, '130468112567', '4270', 'VA-ICICIT-S', '2026-09-30 09:07:40', NULL, 'UNMATCHED', NULL, NULL, NULL, '2026-09-30 09:07:43'),
(9, 'YEEDI-EF427D43', '71f509329cf1c9a42a5161efa51f23a7ed9fd4d474ed91d93e5986caf1902fc4', 'JKMERCHANT', 1.00, '130471863554', '4270', 'VA-ICICIT-S', '2026-09-30 10:27:13', NULL, 'SUCCESS', 16, 'YDP33234KKK0930102636DF302E', NULL, '2026-09-30 10:27:15'),
(12, 'YEEDI-EF427D43', '297964a1ef84bb9926da8e2c95dc05df3d78417ead8d954f57af7a9df949778b', 'JKMERCHANT', 1.00, '627307603923', '4270', 'VM-ICICIT-S', '2026-09-30 10:36:43', NULL, 'REVIEW_REQUIRED', NULL, 'YDPT0003KKK09301032488E6299,YDPT0003KKK0930103445FBCFF6,YDPT0003KKK0930103834E61635', NULL, '2026-09-30 10:36:47'),
(13, 'YEEDI-EF427D43', '67175c42997eb62f67d16b72a4b88f7c7b5a4ce92f38d4f97a4866a96a03e166', 'JKMERCHANT', 1.00, '954149772479', '4270', 'VM-ICICIT-S', '2026-09-30 10:38:58', NULL, 'SUCCESS', 19, 'YDPT0003KKK0930103834E61635', NULL, '2026-09-30 10:39:05'),
(14, 'YEEDI-EF427D43', '57c9e7ad2de5d797e0547b41bc51d3393118fcdade804024076e49d40b71742a', 'JKMERCHANT', 1.00, '130472623242', '4270', 'VM-ICICIT-S', '2026-09-30 10:42:45', NULL, 'REVIEW_REQUIRED', NULL, 'YDPT0003KKK0930103834E61635,YDP33234KKK0930104638B43035', NULL, '2026-09-30 10:42:48'),
(15, 'YEEDI-EF427D43', '240725902ce3cc778fbdd87b3a5dff76b6b44a3c198ef551e5f21cc82ba1c8ff', 'JKMERCHANT', 1.00, '130472869669', '4270', 'VA-ICICIT-S', '2026-09-30 10:47:22', NULL, 'REVIEW_REQUIRED', NULL, 'YDPT0003KKK09301032488E6299,YDPT0003KKK0930103445FBCFF6,YDPT0003KKK0930103834E61635,YDP33234KKK0930104228FBE6A8,YDP33234KKK0930104638B43035', NULL, '2026-09-30 10:47:25'),
(19, 'YEEDI-EF427D43', 'd141bbaaa630b65a815c72124fa4f7d38a1ddcb85ecc45b0e833a4a9476146cd', 'ICICI', 1.00, '130476440414', '4270', 'VA-ICICIT-S', '2026-09-30 11:52:09', NULL, 'UNMATCHED', NULL, NULL, NULL, '2026-09-30 11:52:14'),
(21, 'YEEDI-EF427D43', '3029e8e64c9b26511360a1d7dcd8438ff09d482f45f606e12888e45b0eb084e5', 'ICICI', 1.00, '130479771656', '4270', 'VM-ICICIT-S', '2026-09-30 12:41:53', NULL, 'UNMATCHED', NULL, NULL, NULL, '2026-09-30 12:42:03'),
(23, 'YEEDI-EF427D43', '4b5c77fff1cab4935a9641d8f2c90a5ea60daffb9148088b950f3794b6f7d7db', 'ICICI', 1.00, '288164344856', '4270', 'VA-ICICIT-S', '2026-09-30 13:02:54', NULL, 'UNMATCHED', NULL, NULL, NULL, '2026-09-30 13:02:57'),
(25, 'YEEDI-EF427D43', 'dce5691ad1dc5901dd2c9b9e08f427fb22194f7699733d08469871927a014339', 'ICICI', 1.00, '130481496920', '4270', 'VA-ICICIT-S', '2026-09-30 13:03:53', NULL, 'UNMATCHED', NULL, NULL, NULL, '2026-09-30 13:03:56'),
(27, 'YEEDI-EF427D43', '60a472232ede3f90ef42b906b8a78eb2edc1015163d0fd71cf38309b4fdfcd06', 'ICICI', 1.00, '130485100257', '4270', 'VA-ICICIT-S', '2026-09-30 13:48:03', NULL, 'SUCCESS', 33, 'YDP33234KKK0930134718F88B6F', NULL, '2026-09-30 13:48:06'),
(29, 'YEEDI-EF427D43', '6bd34e8c353f5a9249f7b866fb5b39fa5e6659771f10ae0fae6eb00d2aca9ba3', 'ICICI', 1.00, '130485918374', '4270', 'VM-ICICIT-S', '2026-09-30 13:58:06', NULL, 'SUCCESS', 34, 'YDP33234KKK09301357484FCBAA', NULL, '2026-09-30 13:58:12'),
(31, 'YEEDI-EF427D43', '1a7e3e59515ad9fcdb3c76e91f53016f6dcce75ccab5056a153439df90a2924a', 'ICICI', 1.21, '627323031197', '4270', 'VA-ICICIT-S', '2026-09-30 14:17:53', NULL, 'SUCCESS', 36, 'YDPT0003KKK09301416419D502A', NULL, '2026-09-30 14:17:57'),
(33, 'YEEDI-EF427D43', '54ddce3cdfbc16f63b82d7acec48a838c57a8201d3708678f24220628435a353', 'ICICI', 1.00, '365070394548', '4270', 'VA-ICICIT-S', '2026-09-30 14:28:51', NULL, 'SUCCESS', 37, 'YDPT0003KKK0930142810867B73', NULL, '2026-09-30 14:28:55'),
(34, 'YEEDI-EF427D43', '4d31417a30d7d3a951485173d7c81596566b2a2dcd3ef3c98ca7444a4a139a79', 'JKMERCHANT', 1.00, '663999283777', '4270', 'VM-ICICIT-S', '2026-09-30 14:30:22', NULL, 'SUCCESS', 38, 'YDPT0003KKK0930142940F83BD3', NULL, '2026-09-30 14:30:24'),
(35, 'YEEDI-EF427D43', '622c45867f6d3388c98ed0d0a0b9d5401418184dd371b655a07c9d745b46cc9d', 'JKMERCHANT', 9.55, '036675937555', '4270', 'VM-ICICIT-S', '2026-09-30 14:45:09', NULL, 'SUCCESS', 41, 'YDPT0003KKK0930144449C274D1', NULL, '2026-09-30 14:45:14'),
(37, 'YEEDI-EF427D43', '37bdcfaff1d6f2c7ba8c9c5302454b72c3e8a306e78ce0efc077af6cb21dfc6a', 'ICICI', 249.68, '405337039985', '4270', 'VA-ICICIT-S', '2026-09-30 15:42:53', NULL, 'SUCCESS', 43, 'YDPT0003KKK0930154125F8AB4C', NULL, '2026-09-30 15:42:58'),
(40, 'YEEDI-EF427D43', 'de4e7656702dc3658ca22c5d9ef84d6511d6ed69ae21696bde8ba6cf2afd4c49', 'ICICI', 1.00, '627337303038', '4270', 'VA-ICICIT-S', '2026-09-30 17:25:29', NULL, 'UNMATCHED', NULL, NULL, NULL, '2026-10-01 00:00:08'),
(41, 'YEEDI-EF427D43', 'e5f928c7bb99c86033cc64fe8079d457bd5ac0f624400f31f566913f84529bf6', 'ICICI', 1.00, '627486549260', '4270', 'VA-ICICIT-S', '2026-09-30 23:36:30', NULL, 'SUCCESS', 45, 'YDPT0003KKK0930233558EAAE95', NULL, '2026-10-01 00:00:08'),
(43, 'YEEDI-EF427D43', '8cc7a187a50fabbfac478768f96f2eae6df0cb9a7a345a17d053ae6a6b28bb07', 'ICICI', 24.62, '332520153169', '4270', 'VM-ICICIT-S', '2026-10-01 02:37:57', NULL, 'SUCCESS', 46, 'YDPT0003KKK1001023720F30D48', NULL, '2026-10-01 02:38:00'),
(45, 'YEEDI-EF427D43', 'e20159211bb5505c45342c69340a569cd5ffb9eefaaf300d1cee8e48cbdf6323', 'ICICI', 4.76, '165337011039', '4270', 'VM-ICICIT-S', '2026-10-01 03:43:22', NULL, 'SUCCESS', 47, 'YDPT0003KKK100103415110DBAE', NULL, '2026-10-01 03:43:26'),
(47, 'YEEDI-EF427D43', '46faf8ff22dcb30ccacc0040a02094fee50480f0df4dc179b1bbcf85c5675e6a', 'ICICI', 1.98, '282573129447', '4270', 'VA-ICICIT-S', '2026-10-01 05:33:02', NULL, 'SUCCESS', 56, 'YDPT0003KKK1001053242971FD4', NULL, '2026-10-01 05:33:05'),
(49, 'YEEDI-EF427D43', '128c5137f19ce6342db9fbd22a2cf4ef7226744057f771217355be3c127d7aca', 'ICICI', 1.00, '607742485664', '4270', 'VA-ICICIT-S', '2026-10-01 06:19:49', NULL, 'SUCCESS', 58, 'YDPT0003KKK1001061822DDAE63', NULL, '2026-10-01 06:19:52'),
(50, 'YEEDI-EF427D43', 'b4674dfbe605409b4c53e79773ef0b2cf0e0f7bcd5a72aac48c6429525ee09bc', 'JKMERCHANT', 249.68, '627421035179', '4270', 'VM-ICICIT-S', '2026-10-01 07:31:24', NULL, 'UNMATCHED', NULL, NULL, NULL, '2026-10-01 07:31:28'),
(52, 'YEEDI-EF427D43', '9656da7967123e7fa22d72d6300f1aba7b6f90d16fda3df002ce354e535fb75e', 'ICICI', 1.00, '627438735361', '4270', 'VA-ICICIT-S', '2026-10-01 07:33:59', NULL, 'SUCCESS', 65, 'YDP33234KKK1001073217E1DB3B', NULL, '2026-10-01 07:34:07'),
(54, 'YEEDI-EF427D43', '065faf77b7dde5bd5569ea1c3c9189efd44d97fea8acf9d9623860c0c46ea1c3', 'ICICI', 1.00, '130520558804', '4270', 'VA-ICICIT-S', '2026-10-01 08:00:24', NULL, 'SUCCESS', 67, 'YDPT0003KKK1001080002191485', NULL, '2026-10-01 08:02:03'),
(56, 'YEEDI-EF427D43', '5aa5a471f8ce7b9f0b94f90d061ce4ab194378f79f4da5c8dcee78d41db2e79a', 'ICICI', 1.00, '130523494726', '4270', 'VM-ICICIT-S', '2026-10-01 08:50:58', NULL, 'SUCCESS', 69, 'YDP33234KKK100108503332D4E2', NULL, '2026-10-01 08:51:01'),
(58, 'YEEDI-EF427D43', 'ff7b152ccf1fe9e7bb35b46a7987146a6284010929d9dd6e6f227b50532e95fb', 'ICICI', 499.58, '258816025515', '4270', 'VA-ICICIT-S', '2026-10-01 15:13:54', NULL, 'SUCCESS', 78, 'YDPT0003KKK1001151324E5B97F', NULL, '2026-10-01 15:13:59'),
(60, 'YEEDI-EF427D43', 'cc9d0696a4767f08917b2450c49568710b2ef6f13c10e477432946b38c9d244c', 'ICICI', 100.00, '646461785311', '4270', 'VA-ICICIT-S', '2026-10-01 15:26:17', NULL, 'SUCCESS', 80, 'YDP33234KKK100115254674CF10', NULL, '2026-10-01 15:26:22'),
(62, 'YEEDI-EF427D43', '244363c40725010fe29ffef2b74ee9df37b647d91fb2270ec5434da7a3801d89', 'ICICI', 100.00, '664002119503', '4270', 'VA-ICICIT-S', '2026-10-01 15:37:59', NULL, 'SUCCESS', 84, 'YDPT0003KKK10011537164FBC55', NULL, '2026-10-01 15:38:02'),
(64, 'YEEDI-EF427D43', '633d93349af8ac0897158c6c711378474c52fe057813313de56eefac89e63c18', 'ICICI', 84.72, '664175533556', '4270', 'VM-ICICIT-S', '2026-10-01 23:31:15', NULL, 'SUCCESS', 92, 'YDPT0003KKK1001233030B56B78', NULL, '2026-10-02 00:40:36'),
(66, 'YEEDI-EF427D43', '789e00d6b26a6f676edcacec6f5881dab7c3e3d1beeb3f1cfec9f67f117c848a', 'ICICI', 49.92, '627515626118', '4270', 'VA-ICICIT-S', '2026-10-02 07:51:57', NULL, 'SUCCESS', 94, 'YDPT0003KKK100207510678733C', NULL, '2026-10-02 07:52:00'),
(68, 'YEEDI-EF427D43', 'a642f56cbc5b892c33299c495969b58957f1934d4cefcffda45997b82e56d77b', 'ICICI', 50000.00, '627515952126', '4270', 'VA-ICICIT-S', '2026-10-02 08:14:19', NULL, 'SUCCESS', 96, 'YDPT0003KKK1002081349D94123', NULL, '2026-10-02 08:14:21'),
(70, 'YEEDI-EF427D43', 'b752e59d68fb18c1cf8cd45ba3e21d53342c2d3d1a3251b66c038bd63cf12e54', 'ICICI', 1.00, '934489621251', '4270', 'VM-ICICIT-S', '2026-10-02 15:43:50', NULL, 'SUCCESS', 104, 'YDPT0003KKK1002154245D3E11D', NULL, '2026-10-02 15:43:54'),
(72, 'YEEDI-EF427D43', '589917f02d36560ee4a1ca7e87665cd2ad5f5f3b40fc98b9ddf7f3b821a51d86', 'ICICI', 100.00, '833540543378', '4270', 'VA-ICICIT-S', '2026-10-03 05:41:50', NULL, 'SUCCESS', 110, 'YDPT0003KKK10030541061C2808', NULL, '2026-10-03 05:41:53'),
(73, 'YEEDI-EF427D43', 'fa0dfb1bb2010cc2eed4127f0ad25cd2db6b355a0d59ae289b66a5f469129cdc', 'JKMERCHANT', 100.00, '627617653604', '4270', 'VA-ICICIT-S', '2026-10-03 06:24:41', NULL, 'SUCCESS', 114, 'YDPT0003KKK1003062425A7EF52', NULL, '2026-10-03 06:24:44'),
(74, 'YEEDI-EF427D43', 'bbbef08df44ef37e7c96862f2fa06d0470917bd9fd691da9165f57984d6870fe', 'JKMERCHANT', 49.78, '264137245006', '4270', 'VM-ICICIT-S', '2026-10-05 08:55:09', NULL, 'SUCCESS', 124, 'YDPT0003KKK10050854339A1622', NULL, '2026-10-05 08:55:13'),
(76, 'YEEDI-EF427D43', 'a4c96b6043d7f1a0b18ddb7212f15def3715b57cc0dbfd9db0ad38c830220033', 'ICICI', 59.69, '725700902531', '4270', 'VA-ICICIT-S', '2026-10-05 11:45:51', NULL, 'SUCCESS', 128, 'YDPT0003KKK1005114351392B36', NULL, '2026-10-05 11:45:56'),
(77, 'YEEDI-EF427D43', 'cfe2a36f1bf42bba850073bbab53342abcb5515f7d5876d8816186cea6b5a642', 'JKMERCHANT', 100.00, '610036955805', '4270', 'VA-ICICIT-S', '2026-10-05 14:38:09', NULL, 'SUCCESS', 130, 'YDPT0003KKK100514373974D6B3', NULL, '2026-10-05 14:38:12'),
(79, 'YEEDI-EF427D43', '022cc7d56b556aa895bd614d8e7276e92c31b4361a5e5b3a94fbaca5e9073a13', 'ICICI', 9.52, '425993654202', '4270', 'VA-ICICIT-S', '2026-10-06 09:02:56', NULL, 'SUCCESS', 140, 'YDPT0003KKK100609024013D15F', NULL, '2026-10-06 09:02:59'),
(81, 'YEEDI-EF427D43', '5c3e7cca220569e9924ac393ba6f2714f0b7a546d6cef5f2b6ccb89368171b24', 'ICICI', 100.00, '126261751757', '4270', 'VM-ICICIT-S', '2026-10-06 09:23:00', NULL, 'SUCCESS', 145, 'YDPT0003KKK1006092214AE4F03', NULL, '2026-10-06 09:23:02'),
(82, 'YEEDI-EF427D43', '42c143574b021cc7cdd399c20e333f3f32856a63f42b7daf87011098245e1ca6', 'JKMERCHANT', 100.00, '508776770353', '4270', 'VA-ICICIT-S', '2026-10-06 10:31:50', NULL, 'UNMATCHED', NULL, NULL, NULL, '2026-10-06 10:31:53'),
(84, 'YEEDI-EF427D43', '6355fbe36d0c8c7444308666c19e89d9ba0e40ab20af5f55a386692feee9829c', 'ICICI', 1.00, '130873413198', '4270', 'VM-ICICIT-S', '2026-10-07 10:21:20', NULL, 'SUCCESS', 148, 'YDP33234KKK100710203690EE6D', NULL, '2026-10-07 10:21:24'),
(86, 'YEEDI-EF427D43', 'cff5fc050e98a812b4b239d611232a2bfaffb30844f16813125dd0cc184701ea', 'ICICI', 9.63, '628030036872', '4270', 'VA-ICICIT-S', '2026-10-07 10:42:04', NULL, 'SUCCESS', 152, 'YDPT0003KKK1007104141880251', NULL, '2026-10-07 10:42:09'),
(88, 'YEEDI-EF427D43', 'be88f28bd338711de35656474e81134b8d706e2cfd2e99b6cd9684df350895e3', 'ICICI', 100.00, '537040280054', '4270', 'VM-ICICIT-S', '2026-10-07 11:59:50', NULL, 'SUCCESS', 154, 'YDPT0003KKK10071159299EAA88', NULL, '2026-10-07 11:59:53'),
(90, 'YEEDI-EF427D43', 'b17735c19a94111c23801e00907e785a5ce60755afe5f9b2da217239e4ee394a', 'ICICI', 74.55, '673990181766', '4270', 'VA-ICICIT-S', '2026-10-08 05:42:59', NULL, 'SUCCESS', 158, 'YDPT0003KKK1008054231212990', NULL, '2026-10-08 05:43:02'),
(91, 'YEEDI-EF427D43', 'ffcb22c98121a629c098e0722679cd431cbeeba1cb9069575d73f572ddde4c31', 'JKMERCHANT', 2.00, '831525987199', '4270', 'VM-ICICIT-S', '2026-10-08 06:30:52', NULL, 'UNMATCHED', NULL, NULL, NULL, '2026-10-08 06:31:03'),
(92, 'YEEDI-EF427D43', 'b99e261e698320a6f97d0a93754218d1161d0391b5dac281bcf40f11554e5ce6', 'JKMERCHANT', 1.00, '664719183448', '4270', 'VM-ICICIT-S', '2026-10-08 06:39:32', NULL, 'UNMATCHED', NULL, NULL, NULL, '2026-10-08 06:39:42'),
(93, 'YEEDI-EF427D43', '4e274823ccf32a019a07922268e3fbb3e9635768d203ca9bded5b57508f9c8f4', 'JKMERCHANT', 500.00, '628105884741', '4270', 'VA-ICICIT-S', '2026-10-08 04:43:49', NULL, 'UNMATCHED', NULL, NULL, NULL, '2026-10-08 06:44:02'),
(94, 'YEEDI-EF427D43', '5ee6ef836ba7268c08381b74b8e8b08cc2c5d1f1384330cbf530d6b9dafc2d65', 'JKMERCHANT', 1.00, '628144303773', '4270', 'VM-ICICIT-S', '2026-10-08 07:28:45', NULL, 'UNMATCHED', NULL, NULL, NULL, '2026-10-08 07:28:58'),
(96, 'YEEDI-EF427D43', '0e47fba02ee379e0d0d43fc01db79f04919b38718143927e8c650b36bd7a34f9', 'ICICI', 100.00, '664781286063', '4270', 'VM-ICICIT-S', '2026-10-08 07:41:17', NULL, 'SUCCESS', 161, 'YDPT0003KKK10080740448C9D46', NULL, '2026-10-08 07:41:21'),
(98, 'YEEDI-EF427D43', 'd1258deca6587c1f061e79ea18e0ba6834f2580aa72deb040827e3c963841f66', 'ICICI', 1.00, '628194596577', '4270', 'VA-ICICIT-S', '2026-10-08 09:31:27', NULL, 'SUCCESS', 166, 'YDPT0003KKK1008093112F7F03F', NULL, '2026-10-08 09:31:29'),
(100, 'YEEDI-EF427D43', '9f4d7be575e73784473f092f84f032a90a5c812261acf674bafc31b1d61efab7', 'ICICI', 100.00, '628178605988', '4270', 'VA-ICICIT-S', '2026-10-08 09:42:25', NULL, 'SUCCESS', 169, 'YDPT0003KKK10080941538E18E4', NULL, '2026-10-08 09:42:27'),
(102, 'YEEDI-EF427D43', '53756e871ce33e34680e520c46eea3dbfc7e8894d361b7e1b6489ea490885495', 'ICICI', 1.00, '664799399845', '4270', 'VM-ICICIT-S', '2026-10-08 09:42:42', NULL, 'SUCCESS', 170, 'YDPT0003KKK1008094221AD5650', NULL, '2026-10-08 09:42:46'),
(104, 'YEEDI-EF427D43', 'e9ecf0294376e1976016ece2e96b5598b1d695d1acd07ba8b047942935f8ad6d', 'ICICI', 18.93, '665020643286', '4270', 'VA-ICICIT-S', '2026-10-11 15:26:30', NULL, 'SUCCESS', 175, 'YDPT0010KKK10111525382A967E', NULL, '2026-10-11 15:26:33'),
(106, 'YEEDI-EF427D43', '93c1756d847c7305025f3af55851b2f364ceda2e51a14b71decefb9bd9b23f5e', 'ICICI', 49.57, '628539625442', '4270', 'VM-ICICIT-S', '2026-10-12 00:36:30', NULL, 'SUCCESS', 176, 'YDPT0010JKM10120035489037B0', NULL, '2026-10-12 00:37:57'),
(108, 'YEEDI-EF427D43', '9cf3baa42fb30e819e9478dc3c9f2f260c32a5a1912d415bcf3bc5615ca979bb', 'ICICI', 1.00, '131158072041', '4270', 'VA-ICICIT-S', '2026-10-12 09:14:58', NULL, 'SUCCESS', 187, 'YDPT0010JKM101209141528A080', NULL, '2026-10-12 09:15:00'),
(110, 'YEEDI-EF427D43', '8f7b79d1908ff3a1996c722f5ef674c46ad76f8dfa5932f1747b44a08df37be5', 'ICICI', 1.00, '131160100346', '4270', 'VA-ICICIT-S', '2026-10-12 09:56:01', NULL, 'SUCCESS', 188, 'YDPT0010JKM1012095542070A86', NULL, '2026-10-12 09:56:05'),
(112, 'YEEDI-EF427D43', '2a441dc68c7b80eb5ebe71f6bdad21a6871fd38530a3cf72f57c521f2fa15931', 'ICICI', 1.00, '131167988330', '4270', 'VA-ICICIT-S', '2026-10-12 12:15:25', NULL, 'SUCCESS', 191, 'YDPT0010JKM1012121504AFCA29', NULL, '2026-10-12 12:17:39'),
(114, 'YEEDI-EF427D43', '5dd2072b6787ca8524bc0db66ae5e8b7d374b8f4d5d36838a095f554ecbe2a0c', 'ICICI', 10.00, '665170873339', '4270', 'VA-ICICIT-S', '2026-10-12 12:13:24', NULL, 'UNMATCHED', NULL, NULL, NULL, '2026-10-12 12:17:39'),
(116, 'YEEDI-EF427D43', '91b6c760de560789840e10231c6285646a81c5a02e620f6df50aa91aad144dae', 'ICICI', 1.00, '131168258646', '4270', 'VM-ICICIT-S', '2026-10-12 12:19:18', NULL, 'SUCCESS', 192, 'YDPT0010JKM10121218500D9F3A', NULL, '2026-10-12 12:19:22'),
(118, 'YEEDI-EF427D43', '25183db3d1383e0078707de08f0256dcb2902365b58ebdf9d7dd2538126ff3b1', 'ICICI', 1.00, '217906623722', '4270', 'VA-ICICIT-S', '2026-10-12 12:48:07', NULL, 'SUCCESS', 196, 'YDPT0010JKM101212465834B275', NULL, '2026-10-12 12:48:10'),
(120, 'YEEDI-EF427D43', '4b1e5915d72e8c0c21b783c643cf1206d9256526eb5a6d40f4e7c8516da964a1', 'ICICI', 25.00, '628519690624', '4270', 'VM-ICICIT-S', '2026-10-12 13:04:20', NULL, 'SUCCESS', 200, 'YDPT0010JKM101213033816673E', NULL, '2026-10-12 13:04:23'),
(122, 'YEEDI-EF427D43', '4efcbe699cd61dddcd8723d887bfcf8a7161e19f54c8f9c591be2056228ccfcb', 'ICICI', 10.00, '628550679673', '4270', 'VA-ICICIT-S', '2026-10-12 13:13:12', NULL, 'SUCCESS', 205, 'YDP28343JKM1012131241AF0113', NULL, '2026-10-12 13:13:14'),
(124, 'YEEDI-EF427D43', '3471f6bdf5a7508250d68e444055d4de30fbb2c74b40f65caec67ae4e7f623c1', 'ICICI', 1.00, '831265737019', '4270', 'VA-ICICIT-S', '2026-10-12 13:40:39', NULL, 'SUCCESS', 212, 'YDPT0010JKM1012134011CDE62B', NULL, '2026-10-12 13:40:42'),
(126, 'YEEDI-EF427D43', '5f8a1f8263954afed843c978509c2c9d49a0fe510e8453f74b5970603c89e55f', 'ICICI', 29.00, '665105668122', '4270', 'VA-ICICIT-S', '2026-10-12 14:01:31', NULL, 'SUCCESS', 213, 'YDP28343JKM101214005850CCB0', NULL, '2026-10-12 14:01:34'),
(128, 'YEEDI-EF427D43', 'a831a617e55e30438f258c4b07271e6d074d2347a536ae54c139a7ec78286fdd', 'ICICI', 78.00, '665296615199', '4270', 'VM-ICICIT-S', '2026-10-13 03:45:15', NULL, 'SUCCESS', 215, 'YDPT0010JKM1013034441EFA805', NULL, '2026-10-13 03:45:39'),
(130, 'YEEDI-EF427D43', '9cae180a04512bca6d01bf50569b60bc95be3f3c0563aaa7ee1a7a1a27c295f5', 'ICICI', 1.00, '665254465828', '4270', 'VA-ICICIT-S', '2026-10-13 09:28:43', NULL, 'SUCCESS', 224, 'YDPT0010JKM10130928072F93D9', NULL, '2026-10-13 09:28:45'),
(132, 'YEEDI-EF427D43', 'e5972debd040f90150481e8399cbf03131f3f573a76b710630c49df57010c271', 'ICICI', 1.00, '131216869099', '4270', 'VA-ICICIT-S', '2026-10-13 10:18:19', NULL, 'SUCCESS', 228, 'YDPT0010JKM10131017480E04DB', NULL, '2026-10-13 10:18:51'),
(134, 'YEEDI-EF427D43', '72f7afe0f765e190b08f219dcc992afc7d87656bf2df25756ad1132160ee4c44', 'ICICI', 1.00, '131216980009', '4270', 'VM-ICICIT-S', '2026-10-13 10:20:39', NULL, 'SUCCESS', 230, 'YDPT0010JKM1013102017C3CBC7', NULL, '2026-10-13 10:20:41'),
(136, 'YEEDI-EF427D43', '45d0d878f2d64d4935f7c2e0d709896a60664e81533097fa428ff41c468a3669', 'ICICI', 1.00, '131218711335', '4270', 'VA-ICICIT-S', '2026-10-13 10:54:47', NULL, 'SUCCESS', 232, 'YDPT0010JKM1013105411360B20', NULL, '2026-10-13 10:54:58'),
(138, 'YEEDI-EF427D43', '418a0eef5d9a28a535467daf21cd56d090b1bfec2404965742f72c03a1234b62', 'ICICI', 1.00, '131219941765', '4270', 'VA-ICICIT-S', '2026-10-13 11:17:26', NULL, 'SUCCESS', 239, 'YDP88887JKM1013111707397B11', NULL, '2026-10-13 11:17:36'),
(140, 'YEEDI-EF427D43', '865b1cf69268dce4040e58d780d243d7f2c3ca6b3fb962eae0713d84af823ec2', 'ICICI', 36.00, '638346933804', '4270', 'VM-ICICIT-S', '2026-10-13 14:05:12', NULL, 'SUCCESS', 240, 'YDPT0010JKM101314043212D193', NULL, '2026-10-13 14:05:17'),
(142, 'YP98A49FEB', '82fdb64f08f9de7730b98a3e5165067a68c7badc2a47de31aa000b1e9cd2bfc9', 'ICICI', 1.00, '131235343790', '4270', 'VA-ICICIT-S', '2026-10-13 14:40:53', NULL, 'SUCCESS', 245, 'YDP88887SIR10131439536A01BC', NULL, '2026-10-13 14:40:56'),
(144, 'YP98A49FEB', '7c26345620238dba9803c3f180671d0e8f2e934f0ddd3ff6f66c1896707779b4', 'ICICI', 1.00, '075934639983', '4270', 'VA-ICICIT-S', '2026-10-13 14:57:06', NULL, 'UNMATCHED', NULL, NULL, NULL, '2026-10-13 14:57:09'),
(146, 'YEEDI-EF427D43', 'd81ab1c50938e05c8e154202a522bafb660fb079287215dfa4a255ce90103820', 'ICICI', 1.00, '131240108963', '4270', 'VA-ICICIT-S', '2026-10-13 15:48:47', NULL, 'SUCCESS', 247, 'YDP88887JKM1013154824712BFC', NULL, '2026-10-13 15:48:53'),
(148, 'YP98A49FEB', 'fab30222c616184df63957a7316c6265cf8a0047ccb1f86a55823dee2f305c3d', 'ICICI', 1.00, '131258913720', '4270', 'VA-ICICIT-S', '2026-10-14 06:01:20', NULL, 'SUCCESS', 252, 'YDP88887SIR1014060059665E6C', NULL, '2026-10-14 06:01:28'),
(150, 'YP98A49FEB', '560b955e3c211dcad339b0aa2165ae4335f92fc37bf61cd5edeb061f7050c7ff', 'ICICI', 1.00, '131259227693', '4270', 'VA-ICICIT-S', '2026-10-14 06:07:13', NULL, 'SUCCESS', 254, 'YDP88887BAL10140606567FB71A', NULL, '2026-10-14 06:07:16'),
(152, 'YP98A49FEB', '88685ce91b99a98d50278249e313cc1c1d5cbe2be5b88f180da57da462ed5505', 'ICICI', 1.00, '131259339035', '4270', 'VM-ICICIT-S', '2026-10-14 06:09:24', NULL, 'SUCCESS', 255, 'YDP88887SIR1014060903B64267', NULL, '2026-10-14 06:09:28'),
(154, 'YEEDI-EF427D43', '95db2179cc0c409b25d9fc6dd21dca0e3406cc12ec5f511b4739187bff35d773', 'ICICI', 1.00, '247523673734', '4270', 'VA-ICICIT-S', '2026-10-14 07:37:46', NULL, 'SUCCESS', 259, 'YDPT0010KKK1014073722A77CF5', NULL, '2026-10-14 07:37:49'),
(156, 'YEEDI-EF427D43', '2edd03a7dab9393b548bc8753e61029b2fcb65167129a0b83f4daf69f77209b9', 'ICICI', 50.00, '211802017305', '4270', 'VA-ICICIT-S', '2026-10-14 08:14:12', NULL, 'SUCCESS', 260, 'YDPT0010JKM1014081349DE19FA', NULL, '2026-10-14 08:14:22'),
(158, 'YEEDI-EF427D43', '15a7ec1c7ab8d5d6075eb2782e2b8e00ec0891488b89c756104b08090ce53e03', 'ICICI', 1.00, '131339823007', '4270', 'VM-ICICIT-S', '2026-10-15 13:18:03', NULL, 'SUCCESS', 263, 'YDP88887JKM1015131736A307BD', NULL, '2026-10-15 13:18:14'),
(160, 'YEEDI-EF427D43', 'ce01e0b09b0667636416653a61040c5e4ec05f84f2d834dcf0c7245f875e953f', 'ICICI', 1.00, '131339978627', '4270', 'VM-ICICIT-S', '2026-10-15 13:20:00', NULL, 'SUCCESS', 264, 'YDPT0010JKM101513193481593D', NULL, '2026-10-15 13:20:10'),
(162, 'YEEDI-EF427D43', 'a98490fdeba9138a26d5ec96a91d669167a72eb6bd73ea261845261452444ed3', 'ICICI', 15.00, '005903055423', '4270', 'VM-ICICIT-S', '2026-10-15 13:21:46', NULL, 'SUCCESS', 266, 'YDP88887JKM1015132114182D02', NULL, '2026-10-15 13:21:56'),
(164, 'YEEDI-EF427D43', 'f0c62881603c55d0d06938b973d29bd20eb2010c4f4c7f5fc5d11f50f372f62e', 'ICICI', 100.00, '665445639060', '4270', 'VM-ICICIT-S', '2026-10-15 13:24:22', NULL, 'SUCCESS', 267, 'YDPT0010JKM101513240366CF25', NULL, '2026-10-15 13:24:32'),
(166, 'YEEDI-EF427D43', '7c16770b44974adf80a455251175edbd7ac40d1cf92ce77be77f103fed92e379', 'ICICI', 1.00, '131342001078', '4270', 'VM-ICICIT-S', '2026-10-15 13:44:49', NULL, 'SUCCESS', 273, 'YDP50345JKM1015134426503D8D', NULL, '2026-10-15 13:45:00'),
(168, 'YEEDI-EF427D43', 'c3389184ce8ec9e3bc880f43a72bdc8b80947d0f2367402c7a64429361fda924', 'ICICI', 1.00, '131342272812', '4270', 'VA-ICICIT-S', '2026-10-15 13:48:12', NULL, 'SUCCESS', 277, 'YDP50345JKM10151347566899B0', NULL, '2026-10-15 13:48:22'),
(170, 'YEEDI-EF427D43', '9a044130b0077768ce45ccf7134b7f73d333810026b01da04cdddac6fd88aeb4', 'ICICI', 76.00, '005906645678', '4270', 'VM-ICICIT-S', '2026-10-15 14:35:48', NULL, 'SUCCESS', 278, 'YDPT0010JKM101514351973034D', NULL, '2026-10-15 14:35:59'),
(172, 'YP678BBA3D', '7d1a0f2acf505dffb8e93dad4d5b2c527aacbdab04a633c7fd2c38f5a38e2836', 'ICICI', 1.00, '629989971666', '4270', 'VA-ICICIT-T', '2026-10-26 12:00:59', NULL, 'SUCCESS', 427, 'YDP45345JKM1026120039140E71', NULL, '2026-10-26 12:01:02'),
(174, 'YP678BBA3D', 'ec46e62ccd53334ed6f5d475ec80cbb0cb2de8d7834e367b171062432e61c467', 'ICICI', 1.00, '629996765743', '4270', 'VM-ICICIT-T', '2026-10-26 12:04:11', NULL, 'SUCCESS', 428, 'YDP45345JKM1026120330EDD8A9', NULL, '2026-10-26 12:04:14'),
(176, 'YP678BBA3D', '399bc3f4ba24ec9436af2cea6a2ba7071e43e8bdca964ac88d782fbd808cadc6', 'ICICI', 1.00, '629935787497', '4270', 'VA-ICICIT-T', '2026-10-26 12:18:58', NULL, 'SUCCESS', 429, 'YDP45345KKK102612183755D521', NULL, '2026-10-26 12:19:00'),
(178, 'YP678BBA3D', '07c4b9304895cc0db176915c11df5eb53c040b58054f3ac74867eee30efc2266', 'ICICI', 10.00, '666529910458', '4270', 'VA-ICICIT-T', '2026-10-26 14:31:37', NULL, 'SUCCESS', 430, 'YDP45345JKM1026143105BDE552', NULL, '2026-10-26 14:31:40'),
(180, 'YP678BBA3D', '5a85f9098df61699a32ea64550df9ace1b6d42a249ef2ab1b17506fa07b4dc8b', 'ICICI', 100.00, '666624422433', '4270', 'VA-ICICIT-T', '2026-10-27 01:53:51', NULL, 'UNMATCHED', NULL, NULL, NULL, '2026-10-27 02:14:29'),
(182, 'YP678BBA3D', '4ec592a118354b25a2355d222c7cb57456b036133b7b73ed0e2e0a0d393dc628', 'ICICI', 10.00, '913602408785', '4270', 'VA-ICICIT-T', '2026-10-27 02:15:11', NULL, 'SUCCESS', 432, 'YDP45345JKM1027021407493514', NULL, '2026-10-27 02:15:15'),
(184, 'YP678BBA3D', 'd1791ef2298f40eade93f5095a01e7d2b0fc3e1e87f9bfdd7bb50eefeb8bb328', 'ICICI', 100.00, '666668688869', '4270', 'VM-ICICIT-T', '2026-10-27 14:34:22', NULL, 'SUCCESS', 433, 'YDP45345JKM1027143358C859D9', NULL, '2026-10-27 14:34:26'),
(186, 'YP678BBA3D', '4804cc6bb6b21e7968997eb91c8f4a05030733333c6003e41d07eee3cf3bf6dd', 'ICICI', 30.00, '630195904534', '4270', 'VM-ICICIT-T', '2026-10-28 01:54:59', NULL, 'SUCCESS', 434, 'YDP45345JKM1028015437F43F35', NULL, '2026-10-28 01:55:04'),
(188, 'YP678BBA3D', 'd61fc6958d0ff799412c71938fe37b27bec7639b590740031f464bd1ba1cb2d6', 'ICICI', 28.00, '539036708648', '4270', 'VA-ICICIT-T', '2026-10-28 06:51:52', NULL, 'SUCCESS', 435, 'YDP45345JKM10280651302E21C9', NULL, '2026-10-28 06:51:55'),
(190, 'YP678BBA3D', '28cb6b9ba712e3e7bafecd9cd8d6c4c3412408afb1377a392a92f1fc2747f1b3', 'ICICI', 65.00, '630174012633', '4270', 'VA-ICICIT-T', '2026-10-28 08:30:44', NULL, 'SUCCESS', 436, 'YDPT0010JKM1028082954C8BC17', NULL, '2026-10-28 08:30:47'),
(192, 'YP678BBA3D', 'ec513a59a55c58014d1655a35e42bf3bd2b206b117adb9ad71b9c2d7cdc97bd6', 'ICICI', 10.00, '116927947791', '4270', 'VA-ICICIT-T', '2026-10-28 11:17:02', NULL, 'SUCCESS', 438, 'YDP45345JKM1028111630C72221', NULL, '2026-10-28 11:17:05');

-- --------------------------------------------------------

--
-- Table structure for table `pricing_overrides`
--

CREATE TABLE `pricing_overrides` (
  `id` bigint UNSIGNED NOT NULL,
  `customer_id` bigint UNSIGNED NOT NULL,
  `charge_key` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `unit_price` decimal(14,2) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pricing_plans`
--

CREATE TABLE `pricing_plans` (
  `plan_key` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL,
  `monthly_fee` decimal(14,2) NOT NULL DEFAULT '0.00',
  `included_payouts` int NOT NULL DEFAULT '0',
  `extra_payout_fee` decimal(14,2) NOT NULL DEFAULT '0.00',
  `included_banks` int NOT NULL DEFAULT '0',
  `extra_bank_month` decimal(14,2) NOT NULL DEFAULT '0.00',
  `custom_format_setup` decimal(14,2) NOT NULL DEFAULT '0.00',
  `h2h_month` decimal(14,2) NOT NULL DEFAULT '0.00',
  `api_month` decimal(14,2) NOT NULL DEFAULT '0.00',
  `white_label_month` decimal(14,2) NOT NULL DEFAULT '0.00',
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pricing_plans`
--

INSERT INTO `pricing_plans` (`plan_key`, `monthly_fee`, `included_payouts`, `extra_payout_fee`, `included_banks`, `extra_bank_month`, `custom_format_setup`, `h2h_month`, `api_month`, `white_label_month`, `updated_at`) VALUES
('business', 7499.00, 5000, 2.00, 2, 500.00, 2500.00, 5000.00, 5000.00, 10000.00, '2026-09-28 11:02:55'),
('pro', 14999.00, 15000, 1.50, 3, 500.00, 2500.00, 5000.00, 5000.00, 10000.00, '2026-09-28 11:02:55'),
('starter', 2999.00, 1000, 3.00, 1, 500.00, 2500.00, 5000.00, 5000.00, 10000.00, '2026-09-28 11:02:55');

-- --------------------------------------------------------

--
-- Table structure for table `qr_payment_orders`
--

CREATE TABLE `qr_payment_orders` (
  `id` bigint UNSIGNED NOT NULL,
  `payment_id` varchar(64) COLLATE utf8mb4_general_ci NOT NULL,
  `merchant_client_id` bigint UNSIGNED DEFAULT NULL,
  `merchant_order_id` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `customer_name` varchar(200) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `customer_display_id` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `public_token_hash` char(64) COLLATE utf8mb4_general_ci NOT NULL,
  `receiving_account_id` bigint UNSIGNED NOT NULL,
  `bank_name` varchar(20) COLLATE utf8mb4_general_ci NOT NULL,
  `amount` decimal(14,2) NOT NULL,
  `status` enum('PENDING','SUCCESS','FAILED','EXPIRED') COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'PENDING',
  `submitted_utr` varchar(35) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT 'Auto-filled only from verified bank SMS',
  `customer_ack_at` datetime DEFAULT NULL,
  `last_status_poll_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `expires_at` datetime NOT NULL,
  `sms_confirmed_at` datetime DEFAULT NULL,
  `paid_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `qr_payment_orders`
--

INSERT INTO `qr_payment_orders` (`id`, `payment_id`, `merchant_client_id`, `merchant_order_id`, `customer_name`, `customer_display_id`, `public_token_hash`, `receiving_account_id`, `bank_name`, `amount`, `status`, `submitted_utr`, `customer_ack_at`, `last_status_poll_at`, `created_at`, `expires_at`, `sms_confirmed_at`, `paid_at`) VALUES
(1, 'YDP33234KKK09300716300B5828', 1, 'YDP33234KKK09300716300B5828', NULL, NULL, '39a1bcde1e12b7fe0ec03c812aa230ac024a213a899dcf0be9d34a4f6762b8ec', 2, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-09-30 07:16:31', '2026-09-30 07:26:31', NULL, NULL),
(2, 'YDP33234JKM093008211525463B', 1, 'YDP33234JKM093008211525463B', NULL, NULL, 'aac0e216020d4c9b39599b3149013daf43e02704f10e9a1bf88b025d5944733c', 1, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-09-30 08:21:15', '2026-09-30 08:31:15', NULL, NULL),
(3, 'YDP33234KKK09300824026837EC', 1, 'YDP33234KKK09300824026837EC', NULL, NULL, '3fc66e84173ece6aab987af19380283f78f529a3029c047b8330b38bded094a8', 2, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-09-30 08:24:02', '2026-09-30 08:34:02', NULL, NULL),
(4, 'YDP33234KKK09300851195BF925', 1, 'YDP33234KKK09300851195BF925', NULL, NULL, '7f9f5ff5a679699a45b55bc12c575c51f93a567b1aac6fb15a28deb4c94f0d64', 2, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-09-30 08:51:19', '2026-09-30 09:01:19', NULL, NULL),
(5, 'YDP33234KKK09300854422B404A', 1, 'YDP33234KKK09300854422B404A', NULL, NULL, '77cc72990f233b3ff183f490797e5da4ba9e726210b1cdeddece150e60e484e6', 2, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-09-30 08:54:42', '2026-09-30 09:04:42', NULL, NULL),
(6, 'YDP33234KKK093009072914B02E', 1, 'YDP33234KKK093009072914B02E', NULL, NULL, 'ae7bb90788e28bb731a48bf98d267b01bd9114e60921f180916c656edbeccc8c', 2, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-09-30 09:07:29', '2026-09-30 09:17:29', NULL, NULL),
(7, 'YDP33234KKK0930102636DF302E', 1, 'YDP33234KKK0930102636DF302E', NULL, NULL, '1dc1172874980e7206c6094e2c2b1e889769fe4b2522dd1444d62d3ee63983ef', 2, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-09-30 10:26:36', '2026-09-30 10:36:36', NULL, NULL),
(8, 'YDPT0003KKK09301032488E6299', 1, 'YDPT0003KKK09301032488E6299', NULL, NULL, 'a79506acb562b5d0af547efd1fbee5ff222f5cbb9cfd4bcc32e212c71fd53752', 2, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-09-30 10:32:48', '2026-09-30 10:42:48', NULL, NULL),
(9, 'YDPT0003KKK0930103445FBCFF6', 1, 'YDPT0003KKK0930103445FBCFF6', NULL, NULL, '97079c41c88bb33b6dafc8d8affad2d681abbe8388fa7c4f6374484463d691c0', 2, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-09-30 10:34:45', '2026-09-30 10:44:45', NULL, NULL),
(10, 'YDPT0003KKK0930103834E61635', 1, 'YDPT0003KKK0930103834E61635', NULL, NULL, '422def29ed0b1fb50e37f219ba06fdf64e5a032c92b37b7f148d056871053c77', 2, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-09-30 10:38:34', '2026-09-30 10:48:34', NULL, NULL),
(11, 'YDP33234KKK0930104228FBE6A8', 1, 'YDP33234KKK0930104228FBE6A8', NULL, NULL, '1295dc2ff169837e4630b8568f34763040e6ad61c0f388b286d1306bd7b82aa9', 2, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-09-30 10:42:28', '2026-09-30 10:52:28', NULL, NULL),
(12, 'YDP33234KKK0930104638B43035', 1, 'YDP33234KKK0930104638B43035', NULL, NULL, '75b333237cfa6c8d7c1bb49f84979410127e8821373885d9998144731b967574', 2, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-09-30 10:46:38', '2026-09-30 10:56:38', NULL, NULL),
(13, 'YDP33234KKK093011065083B7C2', 1, 'YDP33234KKK093011065083B7C2', NULL, NULL, '78444aa46893a0f47d206a5094324c91355c5fc2a0be6024e0a22bbbf7f555d2', 2, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-09-30 11:06:50', '2026-09-30 11:16:50', NULL, NULL),
(14, 'YDP33234KKK0930111903719435', 1, 'YDP33234KKK0930111903719435', NULL, NULL, 'ee848994d589c8261b22c8be5a36ebce4b648526b43047a9dfb7e97d8b93e85d', 2, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-09-30 11:19:03', '2026-09-30 11:29:03', NULL, NULL),
(15, 'YDP33234KKK0930112713BFA60F', 1, 'YDP33234KKK0930112713BFA60F', NULL, NULL, 'a96e0d73f19d798c693f97edad88b157d995c2b66136896c0c484059a82ae009', 2, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-09-30 11:27:13', '2026-09-30 11:37:13', NULL, NULL),
(16, 'YDP33234KKK093011514676AFD7', 1, 'YDP33234KKK093011514676AFD7', NULL, NULL, '6f62ec221e9e809aebfda8a18e7d69efdf34dd27ed58171539f9bafad0902481', 2, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-09-30 11:51:46', '2026-09-30 12:01:46', NULL, NULL),
(17, 'YDP33234KKK093012330672D6D8', 1, 'YDP33234KKK093012330672D6D8', NULL, NULL, '8d0b777358efba293a51b1147d642818eb780b7a01b8a47d7f3b550a34ad10ec', 2, 'ICICI', 0.97, 'PENDING', NULL, NULL, NULL, '2026-09-30 12:33:06', '2026-09-30 12:43:06', NULL, NULL),
(18, 'YDP33234KKK0930124119A681F0', 1, 'YDP33234KKK0930124119A681F0', NULL, NULL, 'e0094ad9890db9f6530664e1b3f63eed5a74723f2043685214edc08838a845ab', 2, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-09-30 12:41:19', '2026-09-30 12:51:19', NULL, NULL),
(19, 'YDP33234KKK09301250319878FB', 1, 'YDP33234KKK09301250319878FB', NULL, NULL, '1a4ce449999e56ad0ce5b3f73115a0469f7023e7d6f8b2d2264a6f12ade2e06c', 2, 'ICICI', 0.54, 'PENDING', NULL, NULL, NULL, '2026-09-30 12:50:31', '2026-09-30 13:00:31', NULL, NULL),
(20, 'YDP33234KKK0930125646F714FA', 1, 'YDP33234KKK0930125646F714FA', NULL, NULL, 'c3b71bda65950b252d2ea3649e2f3f1fea0f176835d1b21ab2cc37980e8b78a5', 2, 'ICICI', 0.50, 'PENDING', NULL, NULL, NULL, '2026-09-30 12:56:46', '2026-09-30 13:06:46', NULL, NULL),
(21, 'YDP33234KKK09301300371FADBA', 1, 'YDP33234KKK09301300371FADBA', NULL, NULL, '147c02444fef1daa094c1bfb56708930ab05fe24aed54c2d78f4aa1875a8ed4e', 2, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-09-30 13:00:37', '2026-09-30 13:10:37', NULL, NULL),
(22, 'YDP33234KKK0930130323EF2E41', 1, 'YDP33234KKK0930130323EF2E41', NULL, NULL, 'dce889543877ae045b91ae7126c0c5911a24720910cbf1ac7c2e5ca6d2179f97', 2, 'ICICI', 100.70, 'PENDING', NULL, NULL, NULL, '2026-09-30 13:03:23', '2026-09-30 13:13:23', NULL, NULL),
(23, 'YDP33234KKK09301303401236CB', 1, 'YDP33234KKK09301303401236CB', NULL, NULL, 'aec834d2f56a47ec92b0647c4c0c10eaa1b7cd7b63b272e4d2090f7c5a35123e', 2, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-09-30 13:03:40', '2026-09-30 13:13:40', NULL, NULL),
(24, 'YDP33234KKK0930134718F88B6F', 1, 'YDP33234KKK0930134718F88B6F', NULL, NULL, '22244f4bb578b2b931e4f9c3e507b884daa93a9519cbca7beb5ff1918291f331', 2, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-09-30 13:47:18', '2026-09-30 13:57:18', NULL, NULL),
(25, 'YDP33234KKK09301357484FCBAA', 1, 'YDP33234KKK09301357484FCBAA', NULL, NULL, '14ea64ac3408d75472dc6ad0a0a3524f306c633abe6b12817b6af652c50fad79', 2, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-09-30 13:57:48', '2026-09-30 14:07:48', NULL, NULL),
(26, 'YDPT0003KKK093014161277AE7F', 1, 'YDPT0003KKK093014161277AE7F', NULL, NULL, '452ec32089d857461e362d49ec96f23ea9408caa113f6cb587f7b89c11bac6da', 2, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-09-30 14:16:12', '2026-09-30 14:26:12', NULL, NULL),
(27, 'YDPT0003KKK09301416419D502A', 1, 'YDPT0003KKK09301416419D502A', NULL, NULL, '1e37e65d1d9912a150d19a1da11bc99637bd43d21df3c7c9dad06517ded9f55f', 2, 'ICICI', 1.21, 'PENDING', NULL, NULL, NULL, '2026-09-30 14:16:41', '2026-09-30 14:26:41', NULL, NULL),
(28, 'YDPT0003KKK0930142810867B73', 1, 'YDPT0003KKK0930142810867B73', NULL, NULL, 'cbcfa0b46d9968ac2e4c7517b3db8fedc51d7542adbb40d420b977fe44a064c2', 2, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-09-30 14:28:10', '2026-09-30 14:38:10', NULL, NULL),
(29, 'YDPT0003KKK0930142940F83BD3', 1, 'YDPT0003KKK0930142940F83BD3', NULL, NULL, '9efc6b3511aab0d265ac2a20260d173fb5ca0bb8a39fb985109def5bc493e216', 2, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-09-30 14:29:40', '2026-09-30 14:39:40', NULL, NULL),
(30, 'YDPT0003KKK093014351980DF7C', 1, 'YDPT0003KKK093014351980DF7C', NULL, NULL, 'bee3358376839b5f7f833a99a76446ee57f486d80836ab66343b6be4d4c7939b', 2, 'ICICI', 100.69, 'PENDING', NULL, NULL, NULL, '2026-09-30 14:35:19', '2026-09-30 14:45:19', NULL, NULL),
(31, 'YDPT0003KKK0930144333D5C32A', 1, 'YDPT0003KKK0930144333D5C32A', NULL, NULL, '65080778075d37bb4b095793f4faea2877b1d3a5ed0749a0f63c21ac64ea8e4f', 2, 'ICICI', 1.61, 'PENDING', NULL, NULL, NULL, '2026-09-30 14:43:33', '2026-09-30 14:53:33', NULL, NULL),
(32, 'YDPT0003KKK0930144449C274D1', 1, 'YDPT0003KKK0930144449C274D1', NULL, NULL, '86c4c4b0e1ea859dc0cafd162a1763d829ec9a38cf95c0f5e53b82463fda68c9', 2, 'ICICI', 9.55, 'PENDING', NULL, NULL, NULL, '2026-09-30 14:44:49', '2026-09-30 14:54:49', NULL, NULL),
(33, 'YDPT0003KKK0930145303519292', 1, 'YDPT0003KKK0930145303519292', NULL, NULL, '8947dce05a30006a4840f90ad06e7009b8ab509dc7c4bc9262bdef02ddfb7697', 2, 'ICICI', 99.85, 'PENDING', NULL, NULL, NULL, '2026-09-30 14:53:03', '2026-09-30 15:03:03', NULL, NULL),
(34, 'YDPT0003KKK0930154125F8AB4C', 1, 'YDPT0003KKK0930154125F8AB4C', NULL, NULL, 'ee17171900d9426b0a47d748d5250d27e8766be1c1550dde604ee2f4432bae86', 2, 'ICICI', 249.68, 'PENDING', NULL, NULL, NULL, '2026-09-30 15:41:25', '2026-09-30 15:51:25', NULL, NULL),
(35, 'YDPT0003KKK0930172420A350D1', 1, 'YDPT0003KKK0930172420A350D1', NULL, NULL, 'e42bd53207790a9949264a73f964ee3e2c0129dba370883acdce6e3e28f3b1e7', 2, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-09-30 17:24:20', '2026-09-30 17:34:20', NULL, NULL),
(36, 'YDPT0003KKK0930233558EAAE95', 1, 'YDPT0003KKK0930233558EAAE95', NULL, NULL, '15d2c8e5fb53e8f910741c68341842d81e89c46ac8c4058c3dc856cb41a8bb18', 2, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-09-30 23:35:58', '2026-09-30 23:45:58', NULL, NULL),
(37, 'YDPT0003KKK1001023720F30D48', 1, 'YDPT0003KKK1001023720F30D48', NULL, NULL, 'f172169345301b81501d9d41ac9fadc7df5eadd62929aa703c2280d8308cb66c', 2, 'ICICI', 24.62, 'PENDING', NULL, NULL, NULL, '2026-10-01 02:37:20', '2026-10-01 02:47:20', NULL, NULL),
(38, 'YDPT0003KKK100103415110DBAE', 1, 'YDPT0003KKK100103415110DBAE', NULL, NULL, '582db586396082b3036b48cfb1fd74d6cc9b2dd79a0984b1eaa544c5a97a347c', 2, 'ICICI', 4.76, 'PENDING', NULL, NULL, NULL, '2026-10-01 03:41:51', '2026-10-01 03:51:51', NULL, NULL),
(39, 'YDPT0003KKK100105060572E24C', 1, 'YDPT0003KKK100105060572E24C', NULL, NULL, '1909b90fab5d8133669aba0fd28748f0e29600f9551f194296bceade53f2dd31', 2, 'ICICI', 49.59, 'PENDING', NULL, NULL, NULL, '2026-10-01 05:06:05', '2026-10-01 05:16:05', NULL, NULL),
(40, 'YDPT0003KKK100105065751873D', 1, 'YDPT0003KKK100105065751873D', NULL, NULL, '2b2def2286367500fe997ac5d101e37ca30e9d2af82f19fc2430691fc44d8be0', 2, 'ICICI', 1.78, 'PENDING', NULL, NULL, NULL, '2026-10-01 05:06:57', '2026-10-01 05:16:57', NULL, NULL),
(41, 'YDPT0003KKK1001050658AC0C39', 1, 'YDPT0003KKK1001050658AC0C39', NULL, NULL, 'e4c6db7e98445ed3da0a4065fe1324eb3e720e1e326a1c3262119210b6b40030', 2, 'ICICI', 1.53, 'PENDING', NULL, NULL, NULL, '2026-10-01 05:06:58', '2026-10-01 05:16:58', NULL, NULL),
(42, 'YDPT0003KKK1001050658F7691D', 1, 'YDPT0003KKK1001050658F7691D', NULL, NULL, 'a7cb04fdef3427f0c76aa046cc290f77ff5d00416adc88dc5fd4547c4eedc890', 2, 'ICICI', 1.54, 'PENDING', NULL, NULL, NULL, '2026-10-01 05:06:58', '2026-10-01 05:16:58', NULL, NULL),
(43, 'YDPT0003KKK1001050658DCF58E', 1, 'YDPT0003KKK1001050658DCF58E', NULL, NULL, '56e9d91e5e8d3d5eeb181b608166d70d3e904cfa11c9ec1a808f82dba528fcaf', 2, 'ICICI', 1.74, 'PENDING', NULL, NULL, NULL, '2026-10-01 05:06:58', '2026-10-01 05:16:58', NULL, NULL),
(44, 'YDPT0003KKK1001050659B1D83F', 1, 'YDPT0003KKK1001050659B1D83F', NULL, NULL, 'daa218221ac16fac2afd70de1f1e35f3b7c970c1870d1be5ef36459addb6267e', 2, 'ICICI', 1.94, 'PENDING', NULL, NULL, NULL, '2026-10-01 05:06:59', '2026-10-01 05:16:59', NULL, NULL),
(45, 'YDPT0003KKK10010506592B7150', 1, 'YDPT0003KKK10010506592B7150', NULL, NULL, '90a33a8cec6f8882f4ce0b403e92464d301beeeec4ba1cb397495e5677c5d0ab', 2, 'ICICI', 1.58, 'PENDING', NULL, NULL, NULL, '2026-10-01 05:06:59', '2026-10-01 05:16:59', NULL, NULL),
(46, 'YDPT0003KKK1001050659F91E8B', 1, 'YDPT0003KKK1001050659F91E8B', NULL, NULL, '06df93a604d9aca3dea0f38d49768bebb91c942a086dd974e721131197a7eb2e', 2, 'ICICI', 1.72, 'PENDING', NULL, NULL, NULL, '2026-10-01 05:06:59', '2026-10-01 05:16:59', NULL, NULL),
(47, 'YDPT0003KKK1001053242971FD4', 1, 'YDPT0003KKK1001053242971FD4', NULL, NULL, '868f3f59ef8a45260a4648cd8e1477dc4536915b186932d67f976d4e26ef054a', 2, 'ICICI', 1.98, 'PENDING', NULL, NULL, NULL, '2026-10-01 05:32:42', '2026-10-01 05:42:42', NULL, NULL),
(48, 'YDPT0003KKK1001061645DD97F9', 1, 'YDPT0003KKK1001061645DD97F9', NULL, NULL, '3677dc226568a3485ae4db4a9cbc52c3ebd18e883aa1dd12cfecfdc811616f48', 2, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-01 06:16:46', '2026-10-01 06:26:46', NULL, NULL),
(49, 'YDPT0003KKK1001061822DDAE63', 1, 'YDPT0003KKK1001061822DDAE63', NULL, NULL, 'd98975fa33b3c867252294050c79d8e7e430ad22bd84335b38fd8520da64611d', 2, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-01 06:18:22', '2026-10-01 06:28:22', NULL, NULL),
(50, 'YDP33234KKK100107251613D493', 1, 'YDP33234KKK100107251613D493', NULL, NULL, 'fa5b5c755eaa48570e877b834c1dc5f2ff905ada9d2f225f95ff559805b49656', 2, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-01 07:25:16', '2026-10-01 07:35:16', NULL, NULL),
(51, 'YDP33234KKK1001072549BA1849', 1, 'YDP33234KKK1001072549BA1849', NULL, NULL, '25812e8d471bc2d38a0e865dbbe03198e6d936e0b26dafff0de14ec19565bbb3', 2, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-01 07:25:49', '2026-10-01 07:35:49', NULL, NULL),
(52, 'YDP33234KKK100107260499AB0D', 1, 'YDP33234KKK100107260499AB0D', NULL, NULL, 'd0cadfbf0452a5a27f305afff52d1b52b29439170185098e2c9a3a0c253b8a27', 2, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-01 07:26:04', '2026-10-01 07:36:04', NULL, NULL),
(53, 'YDP33234KKK10010727027E6FE8', 1, 'YDP33234KKK10010727027E6FE8', NULL, NULL, '21f27abe5074091d65861dfca7940a4bc790ac59edc01def8c61332d09d6b6c0', 2, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-01 07:27:02', '2026-10-01 07:37:02', NULL, NULL),
(54, 'YDP33234KKK1001072809A53380', 1, 'YDP33234KKK1001072809A53380', NULL, NULL, '0a716f2f3bef30d70fb627491e66eda81b722210ecaf678571c5524e39ba22b4', 2, 'ICICI', 100.65, 'PENDING', NULL, NULL, NULL, '2026-10-01 07:28:09', '2026-10-01 07:38:09', NULL, NULL),
(55, 'YDP33234KKK100107290932D123', 1, 'YDP33234KKK100107290932D123', NULL, NULL, 'ffb2fc4db175b57059f19ffde29a5383e89070f641838841303c5e56831e67a7', 2, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-01 07:29:09', '2026-10-01 07:39:09', NULL, NULL),
(56, 'YDP33234KKK1001073217E1DB3B', 1, 'YDP33234KKK1001073217E1DB3B', NULL, NULL, '9af70e32196c14125402f51d33bdb9328bed56e3097209b3ae7349e62c184952', 2, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-01 07:32:17', '2026-10-01 07:42:17', NULL, NULL),
(57, 'YDP33234KKK100107593530D9A1', 1, 'YDP33234KKK100107593530D9A1', NULL, NULL, 'd27cbebd1123f3c0d62def808dda75f9e85d73478140d0d617060ec7e9a2a430', 2, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-01 07:59:35', '2026-10-01 08:09:35', NULL, NULL),
(58, 'YDPT0003KKK1001080002191485', 1, 'YDPT0003KKK1001080002191485', NULL, NULL, '12199f904397cdca046d4d0e1d2e2167d4890f534acb8b0e3005c827db86d34d', 2, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-01 08:00:02', '2026-10-01 08:10:02', NULL, NULL),
(59, 'YDP33234KKK10010850093ACE62', 1, 'YDP33234KKK10010850093ACE62', NULL, NULL, '1f2e2bb364289445baf1c9461a2b3029ed7cc2426554f875d536e16d75a82a2d', 2, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-01 08:50:09', '2026-10-01 09:00:09', NULL, NULL),
(60, 'YDP33234KKK100108503332D4E2', 1, 'YDP33234KKK100108503332D4E2', NULL, NULL, 'd9571d0d919fb418ed6492e817a02ea3ca33fd93f11771fa6a8f8c6081526986', 2, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-01 08:50:33', '2026-10-01 09:00:33', NULL, NULL),
(61, 'YDP33234KKK1001090208AD454A', 1, 'YDP33234KKK1001090208AD454A', NULL, NULL, 'f76d34f85af8a7bb9eb0fb38e870fa6fe21d87eb61d1961b72f9bd3f31107482', 2, 'ICICI', 100.75, 'PENDING', NULL, NULL, NULL, '2026-10-01 09:02:08', '2026-10-01 09:12:08', NULL, NULL),
(62, 'YDP33234KKK10010908120501CC', 1, 'YDP33234KKK10010908120501CC', NULL, NULL, 'a69a090c1f63166b37cd89f4715e4016279eba0a3fe725e9e81f69007d35ead2', 2, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-01 09:08:12', '2026-10-01 09:18:12', NULL, NULL),
(63, 'YDP33234KKK10011228202D3156', 1, 'YDP33234KKK10011228202D3156', NULL, NULL, '1d7e7a5df0fb311e4045e8ab6a75f2fa14f3323294e67db019d67a5b593327f4', 2, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-01 12:28:20', '2026-10-01 12:38:20', NULL, NULL),
(64, 'YDPT0003KKK1001145924EAF4B6', 1, 'YDPT0003KKK1001145924EAF4B6', NULL, NULL, 'a3e3f595945c6e10ebfb5196db075ab16df7e507b44167dab79554b918036839', 2, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-01 14:59:24', '2026-10-01 15:09:24', NULL, NULL),
(65, 'YDPT0003KKK1001150333C996F3', 1, 'YDPT0003KKK1001150333C996F3', NULL, NULL, '2d7d4a5d5ce4c70736c9f6027a02acfeec78f51346f449c520161c6a300885a7', 2, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-01 15:03:33', '2026-10-01 15:13:33', NULL, NULL),
(66, 'YDPT0003KKK1001150349525649', 1, 'YDPT0003KKK1001150349525649', NULL, NULL, 'd94be6a0b4de075d6e1797372f1e2d8932c0e02f288cae297623fbf1bdbb3b70', 2, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-01 15:03:49', '2026-10-01 15:13:49', NULL, NULL),
(67, 'YDPT0003KKK1001150902107BCB', 1, 'YDPT0003KKK1001150902107BCB', NULL, NULL, 'a0222f25c898f1204036aaad0e09bddf1978bb835219c3f19303108e2fae7a21', 2, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-01 15:09:02', '2026-10-01 15:19:02', NULL, NULL),
(68, 'YDPT0003KKK1001151300568DEF', 1, 'YDPT0003KKK1001151300568DEF', NULL, NULL, '36370624c81aa142c6a3a429456f902a89ac7ff2d0a3657207013f34cd955bf5', 2, 'ICICI', 25000.00, 'PENDING', NULL, NULL, NULL, '2026-10-01 15:13:00', '2026-10-01 15:23:00', NULL, NULL),
(69, 'YDPT0003KKK1001151324E5B97F', 1, 'YDPT0003KKK1001151324E5B97F', NULL, NULL, 'feb489f434ae130e86489338fdf86cccb928025449b3577be9f9129143ac0677', 2, 'ICICI', 499.58, 'PENDING', NULL, NULL, NULL, '2026-10-01 15:13:24', '2026-10-01 15:23:24', NULL, NULL),
(70, 'YDPT0003KKK1001151450D72576', 1, 'YDPT0003KKK1001151450D72576', NULL, NULL, '4962643899a7768b1598070fd43d30f12662bac3e3cf815ffa77f638106adb85', 2, 'ICICI', 499.87, 'PENDING', NULL, NULL, NULL, '2026-10-01 15:14:50', '2026-10-01 15:24:50', NULL, NULL),
(71, 'YDP33234KKK100115254674CF10', 1, 'YDP33234KKK100115254674CF10', NULL, NULL, '76f0eccbb794b2ab73e1abc7a0fde11e48d9dd83f2ea42256f9a122a047e58d4', 2, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-01 15:25:46', '2026-10-01 15:35:46', NULL, NULL),
(72, 'YDP33234KKK100115273998893E', 1, 'YDP33234KKK100115273998893E', NULL, NULL, 'e8b31d3a657ddfad7ed47b5a8d80d10c21f37bfbcc13d865cb6021d9a7253e43', 2, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-01 15:27:39', '2026-10-01 15:37:39', NULL, NULL),
(73, 'YDP33234KKK100115310592698F', 1, 'YDP33234KKK100115310592698F', NULL, NULL, '5f0b9605981600f56f87c64230d876434073abe2e5858d18e5b6955263132de6', 2, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-01 15:31:05', '2026-10-01 15:41:05', NULL, NULL),
(74, 'YDP33234KKK1001153440476566', 1, 'YDP33234KKK1001153440476566', NULL, NULL, 'e29448eabf5d359bbf7a37d222249b5c1851ce61848f4cb3dba4af00d84f3464', 2, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-01 15:34:40', '2026-10-01 15:44:40', NULL, NULL),
(75, 'YDPT0003KKK10011537164FBC55', 1, 'YDPT0003KKK10011537164FBC55', NULL, NULL, '5a0c50d9ed177f57413fb051b6e821f5939570c32a26d989aa52327dfebb7742', 2, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-01 15:37:16', '2026-10-01 15:47:16', NULL, NULL),
(76, 'YDPT0003KKK1001153847F39F06', 1, 'YDPT0003KKK1001153847F39F06', NULL, NULL, '0662ea72534f94b567b55d8b33a259be5c1bf6e45dded20b8b28b184bb8def85', 2, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-01 15:38:47', '2026-10-01 15:48:47', NULL, NULL),
(77, 'YDPT0003KKK100115540763EF00', 1, 'YDPT0003KKK100115540763EF00', NULL, NULL, 'e274b4e736258aba2dd2e4a258f7553828cb7165105ffae202179e483134d9f4', 2, 'ICICI', 5000.00, 'PENDING', NULL, NULL, NULL, '2026-10-01 15:54:07', '2026-10-01 16:04:07', NULL, NULL),
(78, 'YDPT0003KKK10011554255F194C', 1, 'YDPT0003KKK10011554255F194C', NULL, NULL, '1a5ff6064050b94bbb1a79e8f4f55755fc966cac2f23fefba86f66a5df2d3324', 2, 'ICICI', 499.79, 'PENDING', NULL, NULL, NULL, '2026-10-01 15:54:25', '2026-10-01 16:04:25', NULL, NULL),
(79, 'YDPT0003KKK10011554581C3657', 1, 'YDPT0003KKK10011554581C3657', NULL, NULL, '3a999bc08d401b34bd0c79ad0dccb27eb6dcd750e0472d630f893a25f3173ffe', 2, 'ICICI', 500.00, 'PENDING', NULL, NULL, NULL, '2026-10-01 15:54:58', '2026-10-01 16:04:58', NULL, NULL),
(80, 'YDPT0003KKK100115551394324B', 1, 'YDPT0003KKK100115551394324B', NULL, NULL, '9c194b5475ff6759c9a278cdc05601f9991335d610f2120623c58f53550f4a96', 2, 'ICICI', 499.61, 'PENDING', NULL, NULL, NULL, '2026-10-01 15:55:13', '2026-10-01 16:05:13', NULL, NULL),
(81, 'YDPT0003KKK1001162129AECEAA', 1, 'YDPT0003KKK1001162129AECEAA', NULL, NULL, '65b5ff5dc31c9a92c7502c7812aa7313e0e2cb9fb8d08f33f92650a5f80370aa', 2, 'ICICI', 500.00, 'PENDING', NULL, NULL, NULL, '2026-10-01 16:21:29', '2026-10-01 16:31:29', NULL, NULL),
(82, 'YDPT0003KKK1001162146667852', 1, 'YDPT0003KKK1001162146667852', NULL, NULL, '6e75f8a17ab03da76096de046b47e8d8b1efb68cfce63ab6e163234349c34091', 2, 'ICICI', 50000.00, 'PENDING', NULL, NULL, NULL, '2026-10-01 16:21:46', '2026-10-01 16:31:46', NULL, NULL),
(83, 'YDPT0003KKK1001233030B56B78', 1, 'YDPT0003KKK1001233030B56B78', NULL, NULL, '8fad7ccb7e1c21f9ea4aad4122d1d08b7e2ebd33fbe46466f8c8039db191f266', 2, 'ICICI', 84.72, 'PENDING', NULL, NULL, NULL, '2026-10-01 23:30:30', '2026-10-01 23:40:30', NULL, NULL),
(84, 'YDPT0003KKK100200314808917F', 1, 'YDPT0003KKK100200314808917F', NULL, NULL, 'cda8d416f6771b7cae628858739662077018ebcb36b68e09fc348d237c3e1e9d', 2, 'ICICI', 500.00, 'PENDING', NULL, NULL, NULL, '2026-10-02 00:31:48', '2026-10-02 00:41:48', NULL, NULL),
(85, 'YDPT0003KKK100207510678733C', 1, 'YDPT0003KKK100207510678733C', NULL, NULL, 'f6e40f48f995ed43ec23934929b7cbcd7bc866e024060c3757e4795db080a2fb', 2, 'ICICI', 49.92, 'PENDING', NULL, NULL, NULL, '2026-10-02 07:51:06', '2026-10-02 08:01:06', NULL, NULL),
(86, 'YDPT0003KKK1002081338A26BBA', 1, 'YDPT0003KKK1002081338A26BBA', NULL, NULL, 'b52b7d768b60bc78f3258359399fcbfdf594815643fd1b6490f050b52ef0955b', 2, 'ICICI', 49.66, 'PENDING', NULL, NULL, NULL, '2026-10-02 08:13:38', '2026-10-02 08:23:38', NULL, NULL),
(87, 'YDPT0003KKK1002081349D94123', 1, 'YDPT0003KKK1002081349D94123', NULL, NULL, 'a3172aa5811617b9afafeaac4de3fe0403f366a14f5d8d92c7ab38a5aa786024', 2, 'ICICI', 50000.00, 'PENDING', NULL, NULL, NULL, '2026-10-02 08:13:49', '2026-10-02 08:23:49', NULL, NULL),
(88, 'YDPT0003KKK10020814285C130B', 1, 'YDPT0003KKK10020814285C130B', NULL, NULL, '560c2f514f9b1e6e68013bc4be6f0c696fcf788c736d429ec772a42de9c80a78', 2, 'ICICI', 50000.00, 'PENDING', NULL, NULL, NULL, '2026-10-02 08:14:28', '2026-10-02 08:24:28', NULL, NULL),
(89, 'YDPT0003KKK1002081442E1E028', 1, 'YDPT0003KKK1002081442E1E028', NULL, NULL, '7e33b92206cb288c75cfc23261a3a33bb27e659e6bf87d9af3638d145029d19e', 2, 'ICICI', 49.88, 'PENDING', NULL, NULL, NULL, '2026-10-02 08:14:42', '2026-10-02 08:24:42', NULL, NULL),
(90, 'YDPT0003KKK1002081453997FC4', 1, 'YDPT0003KKK1002081453997FC4', NULL, NULL, 'df6c05fddecbf23e22e3b012469036f08edcd9d56511bdf0b310a56a91fe5390', 2, 'ICICI', 44999.86, 'PENDING', NULL, NULL, NULL, '2026-10-02 08:14:53', '2026-10-02 08:24:53', NULL, NULL),
(91, 'YDPT0003KKK100208161106B265', 1, 'YDPT0003KKK100208161106B265', NULL, NULL, 'b650e482669c3f68e82a13ceb97df4fde7b80fc7013c82f7143846acd2fad2ea', 2, 'ICICI', 25000.00, 'PENDING', NULL, NULL, NULL, '2026-10-02 08:16:11', '2026-10-02 08:26:11', NULL, NULL),
(92, 'YDPT0003KKK1002102348AE9239', 1, 'YDPT0003KKK1002102348AE9239', NULL, NULL, '9fa529dea8b30b81406c2ff3e159ed630d5b76314e6f0dc24948d8ead0cea97b', 2, 'ICICI', 1.51, 'PENDING', NULL, NULL, NULL, '2026-10-02 10:23:48', '2026-10-02 10:33:48', NULL, NULL),
(93, 'YDPT0003KKK1002102459DD6B0D', 1, 'YDPT0003KKK1002102459DD6B0D', NULL, NULL, '4ce0ae2ffd16ccac62165dd86941053b88a8a0944e99da87a9adad11b9e05d8f', 2, 'ICICI', 99.68, 'PENDING', NULL, NULL, NULL, '2026-10-02 10:24:59', '2026-10-02 10:34:59', NULL, NULL),
(94, 'YDPT0003KKK1002154046248C1C', 1, 'YDPT0003KKK1002154046248C1C', NULL, NULL, 'e1e2a7744076d696a4c386230af9295f4fade5f4eb95e199892589e4b1592e48', 2, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-02 15:40:46', '2026-10-02 15:50:46', NULL, NULL),
(95, 'YDPT0003KKK1002154245D3E11D', 1, 'YDPT0003KKK1002154245D3E11D', NULL, NULL, '79953149985a078c0daf78280726afe4cb24d43bd5f4bd3c4bef780dce5ee299', 2, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-02 15:42:45', '2026-10-02 15:52:45', NULL, NULL),
(96, 'YDPT0003KKK100215484617C7B3', 1, 'YDPT0003KKK100215484617C7B3', NULL, NULL, '173234aed6add66de082729722b7cb256eceac367ec6ef21bdad936d0b5c8fc2', 2, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-02 15:48:46', '2026-10-02 15:58:46', NULL, NULL),
(97, 'YDPT0003KKK10021548569DB758', 1, 'YDPT0003KKK10021548569DB758', NULL, NULL, 'dc4f22f55c1d3b59e8dc810d110fd76e161f5497ee2f4fa5d6459f39fdf4f355', 2, 'ICICI', 19.61, 'PENDING', NULL, NULL, NULL, '2026-10-02 15:48:56', '2026-10-02 15:58:56', NULL, NULL),
(98, 'YDPT0003KKK10021555560EE135', 1, 'YDPT0003KKK10021555560EE135', NULL, NULL, '49418ab34c1f0210bed9c58f23db308e1bfd80a6917ad5826e7ad6135ae19bea', 2, 'ICICI', 19.93, 'PENDING', NULL, NULL, NULL, '2026-10-02 15:55:56', '2026-10-02 16:05:56', NULL, NULL),
(99, 'YDPT0003KKK100215560514FA1D', 1, 'YDPT0003KKK100215560514FA1D', NULL, NULL, '9c49f247a4c2b7a2112d006ea81729aee92086ca48fec9fa6226da4c6f0c2dc1', 2, 'ICICI', 19.83, 'PENDING', NULL, NULL, NULL, '2026-10-02 15:56:05', '2026-10-02 16:06:05', NULL, NULL),
(100, 'YDPT0003KKK100305162423CD32', 1, 'YDPT0003KKK100305162423CD32', NULL, NULL, '34bbfc9c42c5a77081792205d4998da9518c8cfa4e2fe849e0cf81a93a0720a6', 2, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-03 05:16:24', '2026-10-03 05:26:24', NULL, NULL),
(101, 'YDPT0003KKK10030541061C2808', 1, 'YDPT0003KKK10030541061C2808', NULL, NULL, '068db2f586ab66fc2ee6782ebacebbc4309d423c3e02c1e7d62e6d43645a118a', 2, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-03 05:41:06', '2026-10-03 05:51:06', NULL, NULL),
(102, 'YDPT0003KKK1003054536653929', 1, 'YDPT0003KKK1003054536653929', NULL, NULL, 'f7f91a5e82c4f1cc1be8f4cd5767f970cd12b9e86822b0fc910320e069268aff', 2, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-03 05:45:36', '2026-10-03 05:55:36', NULL, NULL),
(103, 'YDPT0003KKK1003054632BEB56F', 1, 'YDPT0003KKK1003054632BEB56F', NULL, NULL, 'd1e3807395e5507d6044bab1398efe1679a1d30b0d94fed54366f355de411f74', 2, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-03 05:46:32', '2026-10-03 05:56:32', NULL, NULL),
(104, 'YDPT0003KKK1003055719A650BD', 1, 'YDPT0003KKK1003055719A650BD', NULL, NULL, '5e4cf95f865ed4076df5f0e9f589bc191b167409c82842e69e113286be57c439', 2, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-03 05:57:19', '2026-10-03 06:07:19', NULL, NULL),
(105, 'YDPT0003KKK1003062425A7EF52', 1, 'YDPT0003KKK1003062425A7EF52', NULL, NULL, 'd7b23d952483ee88dafaabff269062e7197102c35a619dbf78220b322650f5e8', 2, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-03 06:24:25', '2026-10-03 06:34:25', NULL, NULL),
(106, 'YDPT0003KKK100306250495820C', 1, 'YDPT0003KKK100306250495820C', NULL, NULL, '30e498aa88ae14e976ec58e081ca159b46a51b9f8fc70873fbdeec3b6485b7f2', 2, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-03 06:25:04', '2026-10-03 06:35:04', NULL, NULL),
(107, 'YDPT0003KKK1003063231FCB546', 1, 'YDPT0003KKK1003063231FCB546', NULL, NULL, '2f664249979ef9094fbbb0280df6738bd42548d3f6324174a17510f434db8dd4', 2, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-03 06:32:31', '2026-10-03 06:42:31', NULL, NULL),
(108, 'YDPT0003KKK10031047396099C0', 1, 'YDPT0003KKK10031047396099C0', NULL, NULL, 'c5dc27500cd772cec1629f8196cc3db1447383bf691870bc0963deb0db41ddfb', 2, 'ICICI', 4.77, 'PENDING', NULL, NULL, NULL, '2026-10-03 10:47:39', '2026-10-03 10:57:39', NULL, NULL),
(109, 'YDPT0003KKK1003121146C0A3EF', 1, 'YDPT0003KKK1003121146C0A3EF', NULL, NULL, '1c0917cbf35e8da18778c525b412a6812cbd2ce58ec51652aaedd31e8d1972ad', 2, 'ICICI', 10000.00, 'PENDING', NULL, NULL, NULL, '2026-10-03 12:11:46', '2026-10-03 12:21:46', NULL, NULL),
(110, 'YDPT0003KKK1003121327BD912F', 1, 'YDPT0003KKK1003121327BD912F', NULL, NULL, '7d7e539ef4554e2d295fb23b2f3b7c6e23808183bb15e43d85c2012d5280cd48', 2, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-03 12:13:27', '2026-10-03 12:23:27', NULL, NULL),
(111, 'YDPT0003KKK10031214273C1DE3', 1, 'YDPT0003KKK10031214273C1DE3', NULL, NULL, '798f9090bd21b06e2069b671cb0be83c525e5094b40c05a0e432fdfeb02869c1', 2, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-03 12:14:27', '2026-10-03 12:24:27', NULL, NULL),
(112, 'YDPT0003KKK1004074254591E10', 1, 'YDPT0003KKK1004074254591E10', NULL, NULL, '42c229623109a63d03c64e409f399772c7bd4910f1659d9eed6b70ae98784c6c', 2, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-04 07:42:54', '2026-10-04 07:52:54', NULL, NULL),
(113, 'YDPT0003KKK10050849201EBB3E', 1, 'YDPT0003KKK10050849201EBB3E', NULL, NULL, '5ed5b4f4c5a019146c7a39d2e8f86680779b4a055da21064ca76a32832dad643', 2, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-05 08:49:20', '2026-10-05 08:59:20', NULL, NULL),
(114, 'YDPT0003KKK1005085317F16570', 1, 'YDPT0003KKK1005085317F16570', NULL, NULL, '75bbba5593aa2ffb163350ed57bf6b505bf4ffacbea7d2a72c07616b8671bf19', 2, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-05 08:53:17', '2026-10-05 09:03:17', NULL, NULL),
(115, 'YDPT0003KKK10050854339A1622', 1, 'YDPT0003KKK10050854339A1622', NULL, NULL, '97ddd47442706b708455f30ec0cfebc94a7a1e9bd3918eeae84d3203c61cca9d', 2, 'ICICI', 49.78, 'PENDING', NULL, NULL, NULL, '2026-10-05 08:54:33', '2026-10-05 09:04:33', NULL, NULL),
(116, 'YDPT0003KKK10050855445615BD', 1, 'YDPT0003KKK10050855445615BD', NULL, NULL, '570c8365a68b43d138686b3b179dd56788598aa33795530168c9ae28e6ef5612', 2, 'ICICI', 49.55, 'PENDING', NULL, NULL, NULL, '2026-10-05 08:55:44', '2026-10-05 09:05:44', NULL, NULL),
(117, 'YDPT0003KKK10050855551D5A30', 1, 'YDPT0003KKK10050855551D5A30', NULL, NULL, '10eddaa8e19590434c219ac5efa336cc8186a954cd4c9ba665925d0fd723f882', 2, 'ICICI', 50000.00, 'PENDING', NULL, NULL, NULL, '2026-10-05 08:55:55', '2026-10-05 09:05:55', NULL, NULL),
(118, 'YDPT0003KKK1005085630F58FE8', 1, 'YDPT0003KKK1005085630F58FE8', NULL, NULL, 'a660529b835536296dffba7aa544dc99038db9537e287f80762adc7aa197544c', 2, 'ICICI', 50000.00, 'PENDING', NULL, NULL, NULL, '2026-10-05 08:56:30', '2026-10-05 09:06:30', NULL, NULL),
(119, 'YDPT0003KKK1005114351392B36', 1, 'YDPT0003KKK1005114351392B36', NULL, NULL, '2691ccd70f4930fc1f3e9dcf1d09e3652544b1957845f094099e87d6caedb25e', 2, 'ICICI', 59.69, 'PENDING', NULL, NULL, NULL, '2026-10-05 11:43:51', '2026-10-05 11:53:51', NULL, NULL),
(120, 'YDPT0003KKK1005114603E8CCE7', 1, 'YDPT0003KKK1005114603E8CCE7', NULL, NULL, 'fb1ca6a1eaff957ff8a8d33f725692114028137025020abd8216f4c1655315f0', 2, 'ICICI', 59.78, 'PENDING', NULL, NULL, NULL, '2026-10-05 11:46:03', '2026-10-05 11:56:03', NULL, NULL),
(121, 'YDPT0003KKK100514373974D6B3', 1, 'YDPT0003KKK100514373974D6B3', NULL, NULL, '56f3c2db998da85b8306003ad504cdfab4e9edec42f3fa0e2b4708b8a533370e', 2, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-05 14:37:39', '2026-10-05 14:47:39', NULL, NULL),
(122, 'YDPT0003KKK1005145209BC80E3', 1, 'YDPT0003KKK1005145209BC80E3', NULL, NULL, 'd4a38fb7f3a4735ad9f82b890ec3d588dc2bf1694b4b5e7d1363730e0540f72b', 2, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-05 14:52:09', '2026-10-05 15:02:09', NULL, NULL),
(123, 'YDPT0003KKK1005145507454D59', 1, 'YDPT0003KKK1005145507454D59', NULL, NULL, 'a1d8656deded6f57b3a9a52685a471e6075684baac4187e04e43330b9b57a1d4', 2, 'ICICI', 998.66, 'PENDING', NULL, NULL, NULL, '2026-10-05 14:55:07', '2026-10-05 15:05:07', NULL, NULL),
(124, 'YDPT0003KKK100514553237C41D', 1, 'YDPT0003KKK100514553237C41D', NULL, NULL, 'aa211d11e75eb465fab71dcf4c37463bf8805d4303f6e20b53a40aee5215c3f5', 2, 'ICICI', 25000.00, 'PENDING', NULL, NULL, NULL, '2026-10-05 14:55:32', '2026-10-05 15:05:32', NULL, NULL),
(125, 'YDPT0003KKK10051459530D7DCF', 1, 'YDPT0003KKK10051459530D7DCF', NULL, NULL, 'ad08e4a6ee345fbe570c9450a95d1427f5ee49578ef00518b31796e656960d90', 2, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-05 14:59:53', '2026-10-05 15:09:53', NULL, NULL),
(126, 'YDPT0003KKK100515010177A9DB', 1, 'YDPT0003KKK100515010177A9DB', NULL, NULL, '698e0a73a876ed1ac8ee0e0a0e989c199c90b5d0b3681761d007ee8f24edc1aa', 2, 'ICICI', 998.76, 'PENDING', NULL, NULL, NULL, '2026-10-05 15:01:01', '2026-10-05 15:11:01', NULL, NULL),
(127, 'YDPT0003KKK10060824451EAD30', 1, 'YDPT0003KKK10060824451EAD30', NULL, NULL, '22221f0fa5b5103be84a8c802728b170ab5904b14b20104f8e93b6254ceb488b', 2, 'ICICI', 500.00, 'PENDING', NULL, NULL, NULL, '2026-10-06 08:24:45', '2026-10-06 08:34:45', NULL, NULL),
(128, 'YDPT0003KKK1006085923738F88', 1, 'YDPT0003KKK1006085923738F88', NULL, NULL, '5189fdeb15fab55616cd6577ae60d1aa45bc6e25981dda28b23f0d5389cfcb26', 2, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-06 08:59:23', '2026-10-06 09:09:23', NULL, NULL),
(129, 'YDPT0003KKK10060902107F3D00', 1, 'YDPT0003KKK10060902107F3D00', NULL, NULL, '6873fe95de7d9c653f68dc3485575c5f6422efa636e75b46dd9d0501cb322516', 2, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-06 09:02:10', '2026-10-06 09:12:10', NULL, NULL),
(130, 'YDPT0003KKK1006090219D0A6A4', 1, 'YDPT0003KKK1006090219D0A6A4', NULL, NULL, '5c25b714eb6db0f609ccb037a060b4b989a12aeb616ff02a91e0efef42807887', 2, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-06 09:02:19', '2026-10-06 09:12:19', NULL, NULL),
(131, 'YDPT0003KKK100609024013D15F', 1, 'YDPT0003KKK100609024013D15F', NULL, NULL, 'f0f660f468f66069268c7b6284f7bbe28390b4cbe4aea814553aa7d660875b9f', 2, 'ICICI', 9.52, 'PENDING', NULL, NULL, NULL, '2026-10-06 09:02:40', '2026-10-06 09:12:40', NULL, NULL),
(132, 'YDPT0003KKK1006090309B9D87B', 1, 'YDPT0003KKK1006090309B9D87B', NULL, NULL, 'adb6771190bfe2419301a60e79adba22b0028043bbabad76527443135deff212', 2, 'ICICI', 9.83, 'PENDING', NULL, NULL, NULL, '2026-10-06 09:03:09', '2026-10-06 09:13:09', NULL, NULL),
(133, 'YDPT0003KKK1006091830E80C85', 1, 'YDPT0003KKK1006091830E80C85', NULL, NULL, '3200f1e3f174c249a5272964496daaf4fb605e2ac9dabb66a22d9bd0abd52b44', 2, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-06 09:18:30', '2026-10-06 09:28:30', NULL, NULL),
(134, 'YDPT0003KKK100609184107B5ED', 1, 'YDPT0003KKK100609184107B5ED', NULL, NULL, '68c6b6b0af4ab89226ff529fc5beb30a89fef6071d85a284ac6c8e9c12554380', 2, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-06 09:18:41', '2026-10-06 09:28:41', NULL, NULL),
(135, 'YDPT0003KKK100609184450CEC6', 1, 'YDPT0003KKK100609184450CEC6', NULL, NULL, '00ba2bd2913d140df8302a889afc44c72dca6945d4b9de0c9ed745fb72492346', 2, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-06 09:18:44', '2026-10-06 09:28:44', NULL, NULL),
(136, 'YDPT0003KKK1006092214AE4F03', 1, 'YDPT0003KKK1006092214AE4F03', NULL, NULL, '7ed2e97e8b28ca1af325529d236727ccfb79e131c39cbce29589447a53741111', 2, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-06 09:22:14', '2026-10-06 09:32:14', NULL, NULL),
(137, 'YDPT0003KKK1006092320C50412', 1, 'YDPT0003KKK1006092320C50412', NULL, NULL, '5e91075ae6e1e51b6407546d283d9720a5dd0cab78ba3bb738cd6bbe01dfc734', 2, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-06 09:23:20', '2026-10-06 09:33:20', NULL, NULL),
(138, 'YDPT0003KKK100709450301B952', 1, 'YDPT0003KKK100709450301B952', NULL, NULL, '65956df2ae22b170991f7ef4058c0b2cf2d4642d42d11f419ff9f633b6e2b948', 2, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-07 09:45:03', '2026-10-07 09:55:03', NULL, NULL),
(139, 'YDP33234KKK100710203690EE6D', 1, 'YDP33234KKK100710203690EE6D', NULL, NULL, '86249b86505a03c82cfcbee8b68a2b9ae851736946930981865732fadd9930b4', 2, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-07 10:20:36', '2026-10-07 10:30:36', NULL, NULL),
(140, 'YDP33234KKK10071022138C3D5D', 1, 'YDP33234KKK10071022138C3D5D', NULL, NULL, '1bdb1a3f46f928817428084e417659f1a73f915a72537edbd0989037e2482c9c', 2, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-07 10:22:13', '2026-10-07 10:32:13', NULL, NULL),
(141, 'YDP33234KKK100710222863543B', 1, 'YDP33234KKK100710222863543B', NULL, NULL, '453c1b85080bba4060033e92da8130fbb62b6d0efa6a8f6ea8424d4dfed27552', 2, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-07 10:22:28', '2026-10-07 10:32:28', NULL, NULL),
(142, 'YDP33234KKK1007102248195CA1', 1, 'YDP33234KKK1007102248195CA1', NULL, NULL, '8fb5844f6b0b38fc3057501ab36eb27777d060be56ce51c24e61b0382bd0be9b', 2, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-07 10:22:48', '2026-10-07 10:32:48', NULL, NULL),
(143, 'YDPT0003KKK1007104141880251', 1, 'YDPT0003KKK1007104141880251', NULL, NULL, '77a3295067ae2ed50b2742a8b9b2d90fd87060dfb19f20437585388304f69bec', 2, 'ICICI', 9.63, 'PENDING', NULL, NULL, NULL, '2026-10-07 10:41:41', '2026-10-07 10:51:41', NULL, NULL),
(144, 'YDPT0003KKK1007105519F65670', 1, 'YDPT0003KKK1007105519F65670', NULL, NULL, '7a3c8e5b83e03629c19d5c5b04647767924fb6596b195f8e2d70b1624235bb11', 2, 'ICICI', 9.60, 'PENDING', NULL, NULL, NULL, '2026-10-07 10:55:19', '2026-10-07 11:05:19', NULL, NULL),
(145, 'YDPT0003KKK10071159299EAA88', 1, 'YDPT0003KKK10071159299EAA88', NULL, NULL, 'a26c4814b75b752284580aa0b0acd052dfb1ebb564f884fb28fb7ea49034b364', 2, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-07 11:59:29', '2026-10-07 12:09:29', NULL, NULL),
(146, 'YDPT0003KKK10071238103C3234', 1, 'YDPT0003KKK10071238103C3234', NULL, NULL, '709a3c7e49091421a907d3c4082701647af5d60a44401bca5d7309b04e566b52', 2, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-07 12:38:10', '2026-10-07 12:48:10', NULL, NULL),
(147, 'YDPT0003KKK100713382122E363', 1, 'YDPT0003KKK100713382122E363', NULL, NULL, 'c0c7973cf259e11bbb0fb3c1f7f3a427d1db96cdd5ec80cd393b2c849f472b8c', 2, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-07 13:38:21', '2026-10-07 13:48:21', NULL, NULL),
(148, 'YDPT0003KKK1008050818E67DE0', 1, 'YDPT0003KKK1008050818E67DE0', NULL, NULL, 'e4b0acabcddb3c79c8db01fa1e264952bf640f4add4280504a92242b0b40a4c5', 2, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-08 05:08:18', '2026-10-08 05:18:18', NULL, NULL),
(149, 'YDPT0003KKK1008054231212990', 1, 'YDPT0003KKK1008054231212990', NULL, NULL, '0a27c43da03194d3e5153cf37f99d999a309184ae8932c9576963018a3031dbc', 2, 'ICICI', 74.55, 'PENDING', NULL, NULL, NULL, '2026-10-08 05:42:31', '2026-10-08 05:52:31', NULL, NULL),
(150, 'YDPT0003KKK1008054314F72390', 1, 'YDPT0003KKK1008054314F72390', NULL, NULL, 'a7b00bef630a9abffe23e21b6c616495a601962cb84b2fe34f92dcd3c2746275', 2, 'ICICI', 74.68, 'PENDING', NULL, NULL, NULL, '2026-10-08 05:43:14', '2026-10-08 05:53:14', NULL, NULL),
(151, 'YDPT0003KKK1008054321B55E95', 1, 'YDPT0003KKK1008054321B55E95', NULL, NULL, '85331b19cdddc54bf2a7084b8e1f2a50690a6e801d16b0953cb382ffef5a93e2', 2, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-08 05:43:21', '2026-10-08 05:53:21', NULL, NULL),
(152, 'YDPT0003KKK10080740448C9D46', 1, 'YDPT0003KKK10080740448C9D46', NULL, NULL, 'd0f4f1d80446fa8af6ee9a604b34920c31aec9a3680fcc988a242ae6c819459a', 2, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-08 07:40:44', '2026-10-08 07:50:44', NULL, NULL),
(153, 'YDPT0003KKK10080756172F1104', 1, 'YDPT0003KKK10080756172F1104', NULL, NULL, '68b67d65990bbcea1c1f30392e57a53146382d77aa658efc436f78f843688b16', 2, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-08 07:56:17', '2026-10-08 08:06:17', NULL, NULL),
(154, 'YDPT0003KKK1008075639A2F5E2', 1, 'YDPT0003KKK1008075639A2F5E2', NULL, NULL, '9a04ef5e9356fc7bcc6804aa2aaf8f267392215bfd33d6c410db2d18c6f3c7a0', 2, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-08 07:56:39', '2026-10-08 08:06:39', NULL, NULL),
(155, 'YDPT0003KKK1008084554C13586', 1, 'YDPT0003KKK1008084554C13586', NULL, NULL, '1130028d22799b8ee11f46ff2b9f6a8500365423c234ac2d6b452fb2ff0ddf4b', 2, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-08 08:45:54', '2026-10-08 08:55:54', NULL, NULL),
(156, 'YDPT0003KKK10080928161E4618', 1, 'YDPT0003KKK10080928161E4618', NULL, NULL, '8a63a0ecc3e1657c1e14c3618bd6d6de578e1425a2f6253ef978183e24df0282', 2, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-08 09:28:16', '2026-10-08 09:38:16', NULL, NULL),
(157, 'YDPT0003KKK1008093112F7F03F', 1, 'YDPT0003KKK1008093112F7F03F', NULL, NULL, '7f5fd434532e26411a8005243da20c56f6c4d6f88fd27137fbff8826390118c7', 2, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-08 09:31:12', '2026-10-08 09:41:12', NULL, NULL),
(158, 'YDPT0003KKK1008093245B47F64', 1, 'YDPT0003KKK1008093245B47F64', NULL, NULL, 'a858745558c23e11f3056962b51a5110bc5fb030b27517f5f2222b65f49ed2e1', 2, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-08 09:32:45', '2026-10-08 09:42:45', NULL, NULL),
(159, 'YDPT0003KKK1008094037B5B648', 1, 'YDPT0003KKK1008094037B5B648', NULL, NULL, 'd006773aeb7a79cfc0adc1aa95eb3e92e44ed052a629930bc5628b4a921e4417', 2, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-08 09:40:37', '2026-10-08 09:50:37', NULL, NULL),
(160, 'YDPT0003KKK10080941538E18E4', 1, 'YDPT0003KKK10080941538E18E4', NULL, NULL, '590736d87d9a9a0deba56e3ee12a711d112e1d66f088908688be9db13e5f0434', 2, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-08 09:41:53', '2026-10-08 09:51:53', NULL, NULL),
(161, 'YDPT0003KKK1008094221AD5650', 1, 'YDPT0003KKK1008094221AD5650', NULL, NULL, 'f2acdcacab06bf7f69306c2fd7e2dbb5310a8a3d45d48b8e83d442e4b272792c', 2, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-08 09:42:21', '2026-10-08 09:52:21', NULL, NULL),
(162, 'YDPT0003KKK1008094431C1BE71', 1, 'YDPT0003KKK1008094431C1BE71', NULL, NULL, '48ae96a60b334fbfbf739ccf75dea894580eab59e9c07897417c250ef5be9520', 2, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-08 09:44:31', '2026-10-08 09:54:31', NULL, NULL),
(163, 'YDPT0003KKK10080949043F4884', 1, 'YDPT0003KKK10080949043F4884', NULL, NULL, '192fea6c320706c8e0cb47fbb00df30e80c1d9b2b5f4c4d2f4ec9103f4d985e5', 2, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-08 09:49:04', '2026-10-08 09:59:04', NULL, NULL),
(164, 'YDP28343BAL1011114716D62293', 1, 'YDP28343BAL1011114716D62293', NULL, NULL, 'a28c9f0d5a32bc0e4c60f351767cd4431cda2d19504afde1e2bd03b3b0191ea2', 5, 'ICICI', 99.52, 'PENDING', NULL, NULL, NULL, '2026-10-11 11:47:16', '2026-10-11 11:57:16', NULL, NULL),
(165, 'YDPT0010KKK10111525382A967E', 1, 'YDPT0010KKK10111525382A967E', NULL, NULL, 'ab6d580b003a799da70291dc97552ffbb740e816a0adbc51c7827feadb23bf89', 2, 'ICICI', 18.93, 'PENDING', NULL, NULL, NULL, '2026-10-11 15:25:38', '2026-10-11 15:35:38', NULL, NULL),
(166, 'YDPT0010JKM10120035489037B0', 1, 'YDPT0010JKM10120035489037B0', NULL, NULL, '6f8bc8f40b0526b1eaa401efe3bdf25b4ff896a7263bfdef0a773e472ab3b8ae', 1, 'ICICI', 49.57, 'PENDING', NULL, NULL, NULL, '2026-10-12 00:35:48', '2026-10-12 00:45:48', NULL, NULL),
(167, 'YDPT0010KKK10120619453DEAA4', 1, 'YDPT0010KKK10120619453DEAA4', NULL, NULL, '5727e30165074c5a80bbe0e4ac92c4fa618c42588c718531ea7364e3734a76e4', 2, 'ICICI', 99.76, 'PENDING', NULL, NULL, NULL, '2026-10-12 06:19:45', '2026-10-12 06:29:45', NULL, NULL),
(168, 'YDPT0010KKK10120620107D45B0', 1, 'YDPT0010KKK10120620107D45B0', NULL, NULL, '5976cb13121b231594d1639bd3ea776bcbe148d4356f1d26330caa83bf56960e', 2, 'ICICI', 1.01, 'PENDING', NULL, NULL, NULL, '2026-10-12 06:20:10', '2026-10-12 06:30:10', NULL, NULL),
(169, 'YDPT0010KKK1012062023E496FA', 1, 'YDPT0010KKK1012062023E496FA', NULL, NULL, '0f9157e37c659dc396b53eaa7464f7d37b19891c59a61f7b38f3f97bdcca2802', 2, 'ICICI', 1.02, 'PENDING', NULL, NULL, NULL, '2026-10-12 06:20:23', '2026-10-12 06:30:23', NULL, NULL),
(170, 'YDPT0010BAL1012072928F3F8B5', 1, 'YDPT0010BAL1012072928F3F8B5', NULL, NULL, 'd3a311b18cf754c46320b2a02ca9e6918a59d1801bd79218e8131c87baf40f6b', 5, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-12 07:29:28', '2026-10-12 07:39:28', NULL, NULL),
(171, 'YDPT0010BAL10120729337995A6', 1, 'YDPT0010BAL10120729337995A6', NULL, NULL, '05e9ad0ca79f8eaffcea80869048970fec90944851c92b9bba17d11efe3b03df', 5, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-12 07:29:33', '2026-10-12 07:39:33', NULL, NULL),
(172, 'YDPT0010BAL1012072934EEB88F', 1, 'YDPT0010BAL1012072934EEB88F', NULL, NULL, '7b49203a14220c7b36b6dcc9bd3c4cf2a4ff3f664b58cdf4ab31993c3d1f33ba', 5, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-12 07:29:34', '2026-10-12 07:39:34', NULL, NULL),
(173, 'YDPT0010KKK10120834238C1FF8', 1, 'YDPT0010KKK10120834238C1FF8', NULL, NULL, '486df77874a50406c99828a8ad3022652992cb5eab10e52d30f3eb3396b456ae', 2, 'ICICI', 60.00, 'PENDING', NULL, NULL, NULL, '2026-10-12 08:34:23', '2026-10-12 08:44:23', NULL, NULL),
(174, 'YDPT0010SIR101209070880EDBB', 1, 'YDPT0010SIR101209070880EDBB', NULL, NULL, '633f6196774973262d2dd38cfd34daf6007bdaa02a7c018f199a8d4c7f1697c7', 3, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-12 09:07:08', '2026-10-12 09:17:08', NULL, NULL),
(175, 'YDPT0010SIR1012090839DB9542', 1, 'YDPT0010SIR1012090839DB9542', NULL, NULL, '4bb3ac271e185529a86f2bdc7bb4cb2e1514d5f853415dcbc097d628d7e976f2', 3, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-12 09:08:39', '2026-10-12 09:18:39', NULL, NULL),
(176, 'YDPT0010SIR101209084359BFAB', 1, 'YDPT0010SIR101209084359BFAB', NULL, NULL, '64a3dacb730e6b012e5818bfa003c54fb60bdb08cb1b72e01ff8fb0e60ad6d2e', 3, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-12 09:08:43', '2026-10-12 09:18:43', NULL, NULL),
(177, 'YDPT0010JKM101209141528A080', 1, 'YDPT0010JKM101209141528A080', NULL, NULL, 'c918f735bf12122823803d052e8a6f9249ac321a45e9b76bffd51b4d75f778ff', 1, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-12 09:14:15', '2026-10-12 09:24:15', NULL, NULL),
(178, 'YDPT0010JKM1012095542070A86', 1, 'YDPT0010JKM1012095542070A86', NULL, NULL, 'b7c55a496b7bd8c2905cc8ef9610a4f3d22f37078a32c8e1a1c6a75b010edca2', 1, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-12 09:55:42', '2026-10-12 10:05:42', NULL, NULL),
(179, 'YDP28343JKM101210033825044E', 1, 'YDP28343JKM101210033825044E', NULL, NULL, 'b8463c4d12206fbbe14053ca77bb74d60b87af494cd8bebbe7d8dfceea480b21', 1, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-12 10:03:38', '2026-10-12 10:13:38', NULL, NULL),
(180, 'YDPT0010JKM10121212167EA7D3', 1, 'YDPT0010JKM10121212167EA7D3', NULL, NULL, 'edf9cab7d10bf229463d81da4bc585fcfacd97a18ade79fb21dbe80fe5f2ccaf', 1, 'ICICI', 10.00, 'PENDING', NULL, NULL, NULL, '2026-10-12 12:12:16', '2026-10-12 12:22:16', NULL, NULL),
(181, 'YDPT0010JKM1012121504AFCA29', 1, 'YDPT0010JKM1012121504AFCA29', NULL, NULL, '8bb8ef70ca236704e0a41d5ee834b08d0f588b2261d0ed7f40c37b8d38b5a831', 1, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-12 12:15:04', '2026-10-12 12:25:04', NULL, NULL),
(182, 'YDPT0010JKM10121218500D9F3A', 1, 'YDPT0010JKM10121218500D9F3A', NULL, NULL, 'e786da9e063c5470e3c3fad5efbd7f19fdc57b926ccd74e3abfcb453bcd7d99a', 1, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-12 12:18:50', '2026-10-12 12:28:50', NULL, NULL),
(183, 'YDPT0010JKM1012122628CF93CB', 1, 'YDPT0010JKM1012122628CF93CB', NULL, NULL, '1a53435c9b88721f84585a850c9a5a7541bccf40b33d352e83e9b37fbf22809c', 1, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-12 12:26:28', '2026-10-12 12:36:28', NULL, NULL),
(184, 'YDPT0010JKM10121226484AE57B', 1, 'YDPT0010JKM10121226484AE57B', NULL, NULL, '273172185cfa6b4a559b5c525d4b97ae5e64f626948847f9f7f2c7a074a61393', 1, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-12 12:26:48', '2026-10-12 12:36:48', NULL, NULL),
(185, 'YDPT0010JKM101212382028192C', 1, 'YDPT0010JKM101212382028192C', NULL, NULL, '0066f0747fd527ddb7a6b46a2ec3695db46e9f443859cda97ccfbb5d3701b042', 1, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-12 12:38:20', '2026-10-12 12:48:20', NULL, NULL),
(186, 'YDPT0010JKM101212465834B275', 1, 'YDPT0010JKM101212465834B275', NULL, NULL, '7208b8e8177c7811f019e9b5ad8ab25f7d3fe137cc05ad6fb5c82e5cc22e40e0', 1, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-12 12:46:58', '2026-10-12 12:56:58', NULL, NULL),
(187, 'YDPT0010JKM1012125219BF8E6D', 1, 'YDPT0010JKM1012125219BF8E6D', NULL, NULL, '4bffb02f1cf057283c57dc89e89618a93e35ffed907b8694b5d242994d644b96', 1, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-12 12:52:19', '2026-10-12 13:02:19', NULL, NULL),
(188, 'YDPT0010JKM101212523597A3E1', 1, 'YDPT0010JKM101212523597A3E1', NULL, NULL, '13efe888d21ff485b88541684340f0c5b6ad68366e79cbbc9b1a58372f0bd9fd', 1, 'ICICI', 200.00, 'PENDING', NULL, NULL, NULL, '2026-10-12 12:52:35', '2026-10-12 13:02:35', NULL, NULL),
(189, 'YDPT0010JKM1012125605016C63', 1, 'YDPT0010JKM1012125605016C63', NULL, NULL, '527bd8ba07f91b7cfed94dd1de476c22b926f16060aa00051d76fac8b31be249', 1, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-12 12:56:05', '2026-10-12 13:06:05', NULL, NULL),
(190, 'YDPT0010JKM101213033816673E', 1, 'YDPT0010JKM101213033816673E', NULL, NULL, '01c4f192979040a22805d49aae8aa2068e03ab5664543ca1fb2245e90c8b12fb', 1, 'ICICI', 25.00, 'PENDING', NULL, NULL, NULL, '2026-10-12 13:03:38', '2026-10-12 13:13:38', NULL, NULL),
(191, 'YDPT0010JKM101213043095D427', 1, 'YDPT0010JKM101213043095D427', NULL, NULL, '8dfb0d86fa8645589c55592e1f5bae9d32fea313b2de8fb708dc34a37344a344', 1, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-12 13:04:30', '2026-10-12 13:14:30', NULL, NULL),
(192, 'YDPT0010JKM101213043959B86F', 1, 'YDPT0010JKM101213043959B86F', NULL, NULL, 'd100ff9702132994bc244e3bb36c0cd65b0f815fb2befae97647d29d8ecfaafc', 1, 'ICICI', 200.00, 'PENDING', NULL, NULL, NULL, '2026-10-12 13:04:39', '2026-10-12 13:14:39', NULL, NULL),
(193, 'YDPT0010JKM101213053690E4A1', 1, 'YDPT0010JKM101213053690E4A1', NULL, NULL, '7208e1849be720bd78c6121fbbcc4a29e2cd0d4d2629d3d26252249a2009e92c', 1, 'ICICI', 26.00, 'PENDING', NULL, NULL, NULL, '2026-10-12 13:05:36', '2026-10-12 13:15:36', NULL, NULL),
(194, 'YDPT0010JKM1012130542510A2F', 1, 'YDPT0010JKM1012130542510A2F', NULL, NULL, '9c764c824f2249906ef7cbb566fa02a2c71b536f48dc7de75d5dfd90d5ab56e3', 1, 'ICICI', 26.00, 'PENDING', NULL, NULL, NULL, '2026-10-12 13:05:42', '2026-10-12 13:15:42', NULL, NULL);
INSERT INTO `qr_payment_orders` (`id`, `payment_id`, `merchant_client_id`, `merchant_order_id`, `customer_name`, `customer_display_id`, `public_token_hash`, `receiving_account_id`, `bank_name`, `amount`, `status`, `submitted_utr`, `customer_ack_at`, `last_status_poll_at`, `created_at`, `expires_at`, `sms_confirmed_at`, `paid_at`) VALUES
(195, 'YDP28343JKM1012131241AF0113', 1, 'YDP28343JKM1012131241AF0113', NULL, NULL, '4a903e15fad860bd1416bd00adf122875ebe6b5ad8af8bd535645e98115831b6', 1, 'ICICI', 10.00, 'PENDING', NULL, NULL, NULL, '2026-10-12 13:12:41', '2026-10-12 13:22:41', NULL, NULL),
(196, 'YDP28343JKM10121316176E82AB', 1, 'YDP28343JKM10121316176E82AB', NULL, NULL, '9676614173f317fb7eb74dcf5d148bfa212566c647b3158a2e887d739c873f35', 1, 'ICICI', 499.99, 'PENDING', NULL, NULL, NULL, '2026-10-12 13:16:17', '2026-10-12 13:26:17', NULL, NULL),
(197, 'YDP28343JKM10121317513B8C82', 1, 'YDP28343JKM10121317513B8C82', NULL, NULL, 'a12d11336f1e576d8ec31ac641fde9d696a79d9435a6fe62273cccda154fc59b', 1, 'ICICI', 499.99, 'PENDING', NULL, NULL, NULL, '2026-10-12 13:17:51', '2026-10-12 13:27:51', NULL, NULL),
(198, 'YDP28343JKM1012131937F60D73', 1, 'YDP28343JKM1012131937F60D73', NULL, NULL, '926fd45af839142113d6ef0481c415cfe45470126df3eb2deb66f1bc73656795', 1, 'ICICI', 499.97, 'PENDING', NULL, NULL, NULL, '2026-10-12 13:19:37', '2026-10-12 13:29:37', NULL, NULL),
(199, 'YDP28343JKM1012132515A2E709', 1, 'YDP28343JKM1012132515A2E709', NULL, NULL, 'ad68501b581da3205111bffa08a17d86225e3fc4278a23f357e19144c59d9941', 1, 'ICICI', 500.00, 'PENDING', NULL, NULL, NULL, '2026-10-12 13:25:15', '2026-10-12 13:35:15', NULL, NULL),
(200, 'YDP28343JKM1012132535BCBA3A', 1, 'YDP28343JKM1012132535BCBA3A', NULL, NULL, 'f1e4e45401fae708b8f446a0950782725e82195a01a639ab814aed76ddb54118', 1, 'ICICI', 500.00, 'PENDING', NULL, NULL, NULL, '2026-10-12 13:25:35', '2026-10-12 13:35:35', NULL, NULL),
(201, 'YDPT0010JKM1012133923F34CA2', 1, 'YDPT0010JKM1012133923F34CA2', NULL, NULL, '332d2fc66fbef83af080cb7a02a4d9fb63ac3cc69f86631808f61e2435334ebd', 1, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-12 13:39:23', '2026-10-12 13:49:23', NULL, NULL),
(202, 'YDPT0010JKM1012134011CDE62B', 1, 'YDPT0010JKM1012134011CDE62B', NULL, NULL, 'c65b1e643bb9954fa134e8ede218a0fc693c43438707eb962e6739825ff5c27b', 1, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-12 13:40:11', '2026-10-12 13:50:11', NULL, NULL),
(203, 'YDP28343JKM101214005850CCB0', 1, 'YDP28343JKM101214005850CCB0', NULL, NULL, '964870aae434b38b469a921bb17c3e3e3c927d0e5f848acd22c179e00472f814', 1, 'ICICI', 29.00, 'PENDING', NULL, NULL, NULL, '2026-10-12 14:00:58', '2026-10-12 14:10:58', NULL, NULL),
(204, 'YDPT0010JKM10130205207D857F', 1, 'YDPT0010JKM10130205207D857F', NULL, NULL, 'd91f734a34343372787c7c9826042839c7d88bad181b31eda2363e7977d4b3c2', 1, 'ICICI', 10.00, 'PENDING', NULL, NULL, NULL, '2026-10-13 02:05:20', '2026-10-13 02:15:20', NULL, NULL),
(205, 'YDPT0010JKM1013034441EFA805', 1, 'YDPT0010JKM1013034441EFA805', NULL, NULL, 'b6ab6ebbbe3db7e03696d712e6bc822766d819052d6e7949b7741ebc1552d6b5', 1, 'ICICI', 78.00, 'PENDING', NULL, NULL, NULL, '2026-10-13 03:44:41', '2026-10-13 03:54:41', NULL, NULL),
(206, 'YDP28343JKM1013053755283817', 1, 'YDP28343JKM1013053755283817', NULL, NULL, 'fa42743662643ac3aca18d346f1464a78a06e929f03031eed4412b3198a166b8', 1, 'ICICI', 500.00, 'PENDING', NULL, NULL, NULL, '2026-10-13 05:37:55', '2026-10-13 05:47:55', NULL, NULL),
(207, 'YDP28343JKM1013053759CF8FE4', 1, 'YDP28343JKM1013053759CF8FE4', NULL, NULL, 'e7e32c8c695130642547fe168337c9cf27019bcf5c8f8549065cc2c53a04f71e', 1, 'ICICI', 400.00, 'PENDING', NULL, NULL, NULL, '2026-10-13 05:37:59', '2026-10-13 05:47:59', NULL, NULL),
(208, 'YDP28343JKM10130615267FCFC3', 1, 'YDP28343JKM10130615267FCFC3', NULL, NULL, '734c45ad78d9addd76585ab626df73ce5e8e8e9dbe002e312653c8669f0d5f03', 1, 'ICICI', 500.00, 'PENDING', NULL, NULL, NULL, '2026-10-13 06:15:26', '2026-10-13 06:25:26', NULL, NULL),
(209, 'YDP28343JKM10130633169A1BBE', 1, 'YDP28343JKM10130633169A1BBE', NULL, NULL, '67d5eef8fbd1501f03770bebadf93fac274bc6dfe4403146129e3a8960526b3b', 1, 'ICICI', 500.00, 'PENDING', NULL, NULL, NULL, '2026-10-13 06:33:16', '2026-10-13 06:43:16', NULL, NULL),
(210, 'YDPT0010BAL1013072106A6D8EC', 1, 'YDPT0010BAL1013072106A6D8EC', NULL, NULL, 'c0007954271f503de8bea2ce55b739e374f2510d956e89fc467b3715f8ca21e3', 5, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-13 07:21:06', '2026-10-13 07:31:06', NULL, NULL),
(211, 'YDPT0010BAL1013085631AF9533', 1, 'YDPT0010BAL1013085631AF9533', NULL, NULL, '4f840734434c13a370bb220d87a838caf03eadce8bbc726a7cf1666535c35bcc', 5, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-13 08:56:31', '2026-10-13 09:06:31', NULL, NULL),
(212, 'YDPT0010BAL1013085840E904BD', 1, 'YDPT0010BAL1013085840E904BD', NULL, NULL, 'e8c271f99f8174e36629960f99b7fcb5150e566ef41b04351414774bc1106987', 5, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-13 08:58:40', '2026-10-13 09:08:40', NULL, NULL),
(213, 'YDPT0010SIR101309055833C17B', 1, 'YDPT0010SIR101309055833C17B', NULL, NULL, 'e7724cfb85fc3d507fb2d3ad0919427d527e4a281d127a52b3a4d644e159aa32', 3, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-13 09:05:58', '2026-10-13 09:15:58', NULL, NULL),
(214, 'YDPT0010JKM10130928072F93D9', 1, 'YDPT0010JKM10130928072F93D9', NULL, NULL, '20a1bd8a4e0bebdad03fc343bc1c958ff5e816bdf6743301a7b3dc14a164ba52', 1, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-13 09:28:07', '2026-10-13 09:38:07', NULL, NULL),
(215, 'YDPT0010JKM1013093823FC56D2', 1, 'YDPT0010JKM1013093823FC56D2', NULL, NULL, '69f1a0fc087b30f8f2d8560c4018b3d691622c689d0bd95ad703b5c3f56831c2', 1, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-13 09:38:23', '2026-10-13 09:48:23', NULL, NULL),
(216, 'YDPT0010JKM10130938406A01D1', 1, 'YDPT0010JKM10130938406A01D1', NULL, NULL, '69d60aa0417872f12b1720414af30f0275050b273fc98981d794131edac74f4d', 1, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-13 09:38:40', '2026-10-13 09:48:40', NULL, NULL),
(217, 'YDPT0010JKM1013093850CA4DD0', 1, 'YDPT0010JKM1013093850CA4DD0', NULL, NULL, '152778270511ac954920f558f7406a79b9e34fd3dca0f464d32797eae2ac6c09', 1, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-13 09:38:50', '2026-10-13 09:48:50', NULL, NULL),
(218, 'YDPT0010JKM10131017480E04DB', 1, 'YDPT0010JKM10131017480E04DB', NULL, NULL, '07c7c9e828d20417496ca805b56fa8f835c92e281d99acb8dd0922d117c6c698', 1, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-13 10:17:48', '2026-10-13 10:27:48', NULL, NULL),
(219, 'YDPT0010JKM1013101946CFF50E', 1, 'YDPT0010JKM1013101946CFF50E', NULL, NULL, '2ca3d55c5e9d0aefceb5dc6b5a6938b40ddfb4598696ea4413b961a37223e66b', 1, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-13 10:19:46', '2026-10-13 10:29:46', NULL, NULL),
(220, 'YDPT0010JKM1013102017C3CBC7', 1, 'YDPT0010JKM1013102017C3CBC7', NULL, NULL, '6c830f4595202aba63cf3624020d99a43685e351f871c98e54f704a3cf101bdc', 1, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-13 10:20:17', '2026-10-13 10:30:17', NULL, NULL),
(221, 'YDPT0010JKM1013103556DC9BB0', 1, 'YDPT0010JKM1013103556DC9BB0', NULL, NULL, '0597c47d21dae3b9adf8d611e2dddcc8662e09a53c063e63aa7de539d184f700', 1, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-13 10:35:56', '2026-10-13 10:45:56', NULL, NULL),
(222, 'YDPT0010JKM1013105411360B20', 1, 'YDPT0010JKM1013105411360B20', NULL, NULL, 'cfc5be94b85386855703626141ac5f4549f62df833556e4d673bc78ef84c3f91', 1, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-13 10:54:11', '2026-10-13 11:04:11', NULL, NULL),
(223, 'YDPT0010JKM1013105424B122D7', 1, 'YDPT0010JKM1013105424B122D7', NULL, NULL, '8ae2e4a8bd83728912c259d53368a04bf21ab97490dbccdaa2dcf0a3cedf2a81', 1, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-13 10:54:24', '2026-10-13 11:04:24', NULL, NULL),
(224, 'YDP88887JKM10131110267FE2F2', 1, 'YDP88887JKM10131110267FE2F2', NULL, NULL, 'b1bb9192bb885446ecc83d6a47f13d1f8b57fb66066582ab6ab7d89d6e0a295a', 1, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-13 11:10:26', '2026-10-13 11:20:26', NULL, NULL),
(225, 'YDP88887JKM1013111149D40AEF', 1, 'YDP88887JKM1013111149D40AEF', NULL, NULL, '592bcc4bfdd341ccdb51db2d1470dec956943a2bc1633d1330233fbb841f9863', 1, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-13 11:11:49', '2026-10-13 11:21:49', NULL, NULL),
(226, 'YDP88887JKM1013111426204B1C', 1, 'YDP88887JKM1013111426204B1C', NULL, NULL, '84f84710e02dccd64afaf85481a80c0c5a59ea009ff3f6403fecd983e2ada1da', 1, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-13 11:14:26', '2026-10-13 11:24:26', NULL, NULL),
(227, 'YDP88887JKM10131114523485CC', 1, 'YDP88887JKM10131114523485CC', NULL, NULL, 'ea614efc040152aabc57fb6fea6a9965050de564ba8ac0ef513f411689d3fff6', 1, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-13 11:14:52', '2026-10-13 11:24:52', NULL, NULL),
(228, 'YDP88887JKM1013111558993B6B', 1, 'YDP88887JKM1013111558993B6B', NULL, NULL, '13a79b79fb9a4d49237c10da1a0a07d68e2bd3946913b46c86c2002705966f47', 1, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-13 11:15:58', '2026-10-13 11:25:58', NULL, NULL),
(229, 'YDP88887JKM1013111707397B11', 1, 'YDP88887JKM1013111707397B11', NULL, NULL, '96fcaef05acfa76c733ec1679cc82b54a0d0a2b9308cdb741666e411e7856c33', 1, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-13 11:17:07', '2026-10-13 11:27:07', NULL, NULL),
(230, 'YDPT0010JKM101314043212D193', 1, 'YDPT0010JKM101314043212D193', NULL, NULL, '6a43926df88506265b6ded9d94d10aa0aabc649ef79055dbb721de4a06c3b810', 1, 'ICICI', 36.00, 'PENDING', NULL, NULL, NULL, '2026-10-13 14:04:32', '2026-10-13 14:14:32', NULL, NULL),
(231, 'YDP88887BAL1013143037A223F6', 1, 'YDP88887BAL1013143037A223F6', NULL, NULL, '2671e7a77db9427a700582c6ddefff4711a6fa733845239914f987b955417f01', 5, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-13 14:30:37', '2026-10-13 14:40:37', NULL, NULL),
(232, 'YDP88887SIR101314344189AFD5', 1, 'YDP88887SIR101314344189AFD5', NULL, NULL, '0dcc5e1e67323a3e948bef3441b3c14ae2c6b73d13cd41d89d02fb04ff39f433', 3, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-13 14:34:41', '2026-10-13 14:44:41', NULL, NULL),
(233, 'YDP88887BAL1013143654082C82', 1, 'YDP88887BAL1013143654082C82', NULL, NULL, '9c48e44b3120f7f4cef3f04024dbbbfdfffb0035e14a8fc6366319b90f45d8d2', 5, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-13 14:36:54', '2026-10-13 14:46:54', NULL, NULL),
(234, 'YDP88887SIR1013143946DB70FC', 1, 'YDP88887SIR1013143946DB70FC', NULL, NULL, 'f29619db608230a58e4a1e660235d3cf94b2edf7c02f076e662b8c07c8cdfe8c', 3, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-13 14:39:46', '2026-10-13 14:49:46', NULL, NULL),
(235, 'YDP88887SIR10131439536A01BC', 1, 'YDP88887SIR10131439536A01BC', NULL, NULL, '973f5473af78fc0a803995b8dca0b9f79d9c79a73d5d630887f459432659a1b3', 3, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-13 14:39:53', '2026-10-13 14:49:53', NULL, NULL),
(236, 'YDP88887BAL1013154315CC6829', 1, 'YDP88887BAL1013154315CC6829', NULL, NULL, 'f7ef5202a58662f0f7ab2dfd971d2164aafe3d7d9783e33ce55d0e01688481e7', 5, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-13 15:43:15', '2026-10-13 15:53:15', NULL, NULL),
(237, 'YDP88887JKM1013154824712BFC', 1, 'YDP88887JKM1013154824712BFC', NULL, NULL, '1c9c2e51d56e235ff23fafc5a8b834592dbd65613f996a5c7f862dd0e53d4234', 1, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-13 15:48:24', '2026-10-13 15:58:24', NULL, NULL),
(238, 'YDP88887SIR101405065042F1D9', 1, 'YDP88887SIR101405065042F1D9', NULL, NULL, 'bae79914272cf91549c993ae92fbdbe1fd8836280ff4662744cf53e1472294c7', 3, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-14 05:06:50', '2026-10-14 05:16:50', NULL, NULL),
(239, 'YDP88887SIR1014051719EB3FD8', 1, 'YDP88887SIR1014051719EB3FD8', NULL, NULL, '19de3a2fee3f0f96b48ccf0ea3f713084968c7855693427a10ca736ad8bb8fb5', 3, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-14 05:17:19', '2026-10-14 05:27:19', NULL, NULL),
(240, 'YDP88887SIR1014060050FFDDC7', 1, 'YDP88887SIR1014060050FFDDC7', NULL, NULL, '5b70317ebc78686619410caef3e7b6d6fa4767cba2fa9feb2627f14a5a31d004', 3, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-14 06:00:50', '2026-10-14 06:10:50', NULL, NULL),
(241, 'YDP88887SIR1014060055257C62', 1, 'YDP88887SIR1014060055257C62', NULL, NULL, '12a1314ea9f7bfb0cdbc776b8d5af3cf70c642ef73761d297c45fb3a4c58b872', 3, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-14 06:00:55', '2026-10-14 06:10:55', NULL, NULL),
(242, 'YDP88887SIR1014060059665E6C', 1, 'YDP88887SIR1014060059665E6C', NULL, NULL, 'd7a1fe625c03557200aaee4870de49c5712464ba1cbd79a788ee669c9cee552c', 3, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-14 06:00:59', '2026-10-14 06:10:59', NULL, NULL),
(243, 'YDP88887BAL1014060528EA2517', 1, 'YDP88887BAL1014060528EA2517', NULL, NULL, '927611d6525ec00a909908f43526eb4969de5024960310060706a1d1ca69fd44', 5, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-14 06:05:28', '2026-10-14 06:15:28', NULL, NULL),
(244, 'YDP88887BAL10140606567FB71A', 1, 'YDP88887BAL10140606567FB71A', NULL, NULL, '005bbe673d7a31fd268c2aeee91d66e4f01bc62c5172b14112c8e307e6d7767a', 5, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-14 06:06:56', '2026-10-14 06:16:56', NULL, NULL),
(245, 'YDP88887SIR1014060903B64267', 1, 'YDP88887SIR1014060903B64267', NULL, NULL, '45788398d2bbab4de3b573676e30c156ba9392135adfd25df08e9be3bab89ed8', 3, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-14 06:09:03', '2026-10-14 06:19:03', NULL, NULL),
(246, 'YDPT0010KKK1014072727AB93F5', 1, 'YDPT0010KKK1014072727AB93F5', NULL, NULL, '1e16094c9c1261e2975abae9ae57777f80c248b08c37b89a21c95b8a131189fc', 2, 'ICICI', 10.00, 'PENDING', NULL, NULL, NULL, '2026-10-14 07:27:27', '2026-10-14 07:37:27', NULL, NULL),
(247, 'YDP88887KKK10140732247A8761', 1, 'YDP88887KKK10140732247A8761', NULL, NULL, '657e3ff3668476ed7dcb86d76f97042e4e3618e5dfa5a734c48d8a86037724cf', 2, 'ICICI', 10.00, 'PENDING', NULL, NULL, NULL, '2026-10-14 07:32:24', '2026-10-14 07:42:24', NULL, NULL),
(248, 'YDPT0010KKK1014073257A3930D', 1, 'YDPT0010KKK1014073257A3930D', NULL, NULL, '661ff3d8eef2ecc82c5cff37e6238269f8f113af5a8be8e8e0212b6b5180b7a5', 2, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-14 07:32:57', '2026-10-14 07:42:57', NULL, NULL),
(249, 'YDPT0010KKK1014073722A77CF5', 1, 'YDPT0010KKK1014073722A77CF5', NULL, NULL, '65121862a12571e87675420108d8325b4f85ce5bb74d0c14bef3a27a222f88ac', 2, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-14 07:37:22', '2026-10-14 07:47:22', NULL, NULL),
(250, 'YDPT0010JKM1014081349DE19FA', 1, 'YDPT0010JKM1014081349DE19FA', NULL, NULL, 'c674ba1ef5f386c98d1a1b50420187c23981d15582776a13af506b648eda7e68', 1, 'ICICI', 50.00, 'PENDING', NULL, NULL, NULL, '2026-10-14 08:13:49', '2026-10-14 08:23:49', NULL, NULL),
(251, 'YDP88887JKM1015130346F40504', 1, 'YDP88887JKM1015130346F40504', NULL, NULL, 'bc664bd0a0c4de76afa389bf73fd7856203889f7cae99877cf4abe9fcb04bac5', 1, 'ICICI', 10.00, 'PENDING', NULL, NULL, NULL, '2026-10-15 13:03:46', '2026-10-15 13:13:46', NULL, NULL),
(252, 'YDPT0010JKM1015131007875F76', 1, 'YDPT0010JKM1015131007875F76', NULL, NULL, 'a5bc7b1ee418288b67bb271322778f5075585663cbec96576c1a51fd3f4de2ed', 1, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-15 13:10:07', '2026-10-15 13:20:07', NULL, NULL),
(253, 'YDP88887JKM1015131736A307BD', 1, 'YDP88887JKM1015131736A307BD', NULL, NULL, '6dac567375699f1be0eaee8d36f8b65f813dcad6f48c743a5f2c6a6a0fffaf2e', 1, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-15 13:17:36', '2026-10-15 13:27:36', NULL, NULL),
(254, 'YDPT0010JKM101513193481593D', 1, 'YDPT0010JKM101513193481593D', NULL, NULL, '566a7a461c79a336fb270a83dd49b37c34c82ff53c01cc72dc1075329fcd4e25', 1, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-15 13:19:34', '2026-10-15 13:29:34', NULL, NULL),
(255, 'YDP88887JKM1015132034A6AC6F', 1, 'YDP88887JKM1015132034A6AC6F', NULL, NULL, 'c48600017e053c5e8de49bc06aec46433b58c8f5147a25d9f461a35369f040c2', 1, 'ICICI', 10.00, 'PENDING', NULL, NULL, NULL, '2026-10-15 13:20:34', '2026-10-15 13:30:34', NULL, NULL),
(256, 'YDP88887JKM1015132114182D02', 1, 'YDP88887JKM1015132114182D02', NULL, NULL, '4e40f9e3286e8ab32cbd6d67a577a252f89234a418dd1e233ffc4c9cd10f01b2', 1, 'ICICI', 15.00, 'PENDING', NULL, NULL, NULL, '2026-10-15 13:21:14', '2026-10-15 13:31:14', NULL, NULL),
(257, 'YDPT0010JKM101513240366CF25', 1, 'YDPT0010JKM101513240366CF25', NULL, NULL, 'be642dc3e575c590aa18b2af7e4d8dc3db5caf6af18cf8cec4e8338ad04e5ed1', 1, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-15 13:24:03', '2026-10-15 13:34:03', NULL, NULL),
(258, 'YDP50345JKM1015133843D56BC1', 1, 'YDP50345JKM1015133843D56BC1', NULL, NULL, 'e4aa353abc8ff42cb883e9cacddce0785a503d259be1538392905e7a5b7af926', 1, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-15 13:38:43', '2026-10-15 13:48:43', NULL, NULL),
(259, 'YDP50345JKM10151340059968E8', 1, 'YDP50345JKM10151340059968E8', NULL, NULL, '07d33c9f417f9ae6dbb91f5dd7d8b63ff62f11500a2dc7a2cfa12a145a6dce1e', 1, 'ICICI', 10.00, 'PENDING', NULL, NULL, NULL, '2026-10-15 13:40:05', '2026-10-15 13:50:05', NULL, NULL),
(260, 'YDP50345JKM1015134301111F2C', 1, 'YDP50345JKM1015134301111F2C', NULL, NULL, '8c6aa239315b6a6f8f8ac942c93bab020b986aac01cb91eab0adbd1263ad7a61', 1, 'ICICI', 10.00, 'PENDING', NULL, NULL, NULL, '2026-10-15 13:43:01', '2026-10-15 13:53:01', NULL, NULL),
(261, 'YDP50345JKM1015134349F75B8A', 1, 'YDP50345JKM1015134349F75B8A', NULL, NULL, 'f5c95a1d05967fc0cfe607af077e6aebe34ff2632ab27cbb76488cd35e2c3619', 1, 'ICICI', 10.00, 'PENDING', NULL, NULL, NULL, '2026-10-15 13:43:49', '2026-10-15 13:53:49', NULL, NULL),
(262, 'YDP50345JKM1015134418A913F2', 1, 'YDP50345JKM1015134418A913F2', NULL, NULL, '23bc759443d4e3d7fbae5ca49d77308b2f8be4ccb87c359b6b9a7808b6aa6888', 1, 'ICICI', 10.00, 'PENDING', NULL, NULL, NULL, '2026-10-15 13:44:18', '2026-10-15 13:54:18', NULL, NULL),
(263, 'YDP50345JKM1015134426503D8D', 1, 'YDP50345JKM1015134426503D8D', NULL, NULL, '9fd2fc2a819d5e759ec7814d620feeee0514f2aa43af17a8fec5df6426de72df', 1, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-15 13:44:26', '2026-10-15 13:54:26', NULL, NULL),
(264, 'YDP50345JKM101513463081F440', 1, 'YDP50345JKM101513463081F440', NULL, NULL, '33756452a081952cb555903c3da9e651c565824e05967691ca48f67f424312be', 1, 'ICICI', 10.00, 'PENDING', NULL, NULL, NULL, '2026-10-15 13:46:30', '2026-10-15 13:56:30', NULL, NULL),
(265, 'YDP50345JKM101513464278466D', 1, 'YDP50345JKM101513464278466D', NULL, NULL, 'aca3ffdebbfcad05dbfe9e5edbddbcf264f68bb02182636ca49be89dce0f49de', 1, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-15 13:46:42', '2026-10-15 13:56:42', NULL, NULL),
(266, 'YDP50345JKM1015134745E0E40E', 1, 'YDP50345JKM1015134745E0E40E', NULL, NULL, 'cbe2de03143770fb0236d651d1105bdc6e6c4a24b419c73e552cf75e27fd51e7', 1, 'ICICI', 10.00, 'PENDING', NULL, NULL, NULL, '2026-10-15 13:47:45', '2026-10-15 13:57:45', NULL, NULL),
(267, 'YDP50345JKM10151347566899B0', 1, 'YDP50345JKM10151347566899B0', NULL, NULL, 'ff49385317816c1d0d586f5e84892fff3cc5f2cde96a0bd633edb1a0c129e5a7', 1, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-15 13:47:56', '2026-10-15 13:57:56', NULL, NULL),
(268, 'YDPT0010JKM101514351973034D', 1, 'YDPT0010JKM101514351973034D', NULL, NULL, '83e03299fa197c382404a56dd6262fcbfa385636a34052c39fe718967903d777', 1, 'ICICI', 76.00, 'PENDING', NULL, NULL, NULL, '2026-10-15 14:35:19', '2026-10-15 14:45:19', NULL, NULL),
(269, 'YDPT0010JKM1015235407279B6E', 1, 'YDPT0010JKM1015235407279B6E', NULL, NULL, '687e82b0d7b275d327aac0b36061ecf570c4ea84cfd3a5d16148c2cf2eb3a338', 1, 'ICICI', 25.00, 'PENDING', NULL, NULL, NULL, '2026-10-15 23:54:07', '2026-10-16 00:04:07', NULL, NULL),
(270, 'YDP88887JKM1021064802958889', 1, 'YDP88887JKM1021064802958889', NULL, NULL, '2e653b251634b75ea81334ae10a27d5720bfc9c52e19d4cc0ad3dffb914cfec0', 1, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-21 06:48:02', '2026-10-21 06:58:02', NULL, NULL),
(271, 'YDP88887JKM10210707202BBDCD', 1, 'YDP88887JKM10210707202BBDCD', NULL, NULL, '6bb50770b05ddb0edc220abb1623e8445eccc240fcf97cabf6d8d6eb52da26c9', 1, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-21 07:07:20', '2026-10-21 07:17:20', NULL, NULL),
(272, 'YDP88887JKM1021073100D8EAB3', 1, 'YDP88887JKM1021073100D8EAB3', NULL, NULL, '17331b400cd1ff174cd097eeef3ed3f38316c4ccee1939e70c57802689b4d812', 1, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-21 07:31:00', '2026-10-21 07:41:00', NULL, NULL),
(273, 'YDP88887JKM1021073847DAEC7A', 1, 'YDP88887JKM1021073847DAEC7A', NULL, NULL, '105094c566006d7a645f52fafb356d937c70b62a731e7069490dcedfca490ca1', 1, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-21 07:38:47', '2026-10-21 07:48:47', NULL, NULL),
(274, 'YDP89845JKM1021124743AF75FD', 1, 'YDP89845JKM1021124743AF75FD', NULL, NULL, '9c717e9364f1cbb219ee5a176ef3eb7688f9aca25bd50acf19310c607f979267', 1, 'ICICI', 10.00, 'PENDING', NULL, NULL, NULL, '2026-10-21 12:47:43', '2026-10-21 12:57:43', NULL, NULL),
(275, 'YDP89845JKM1021124812045ACD', 1, 'YDP89845JKM1021124812045ACD', NULL, NULL, 'b4ce85ee15f915b8ae5fabb39baaf5c3eb649bdc3f8d9fcddc84216b952f5e14', 1, 'ICICI', 10.00, 'PENDING', NULL, NULL, NULL, '2026-10-21 12:48:12', '2026-10-21 12:58:12', NULL, NULL),
(276, 'YDP89845JKM1021125310E57DF0', 1, 'YDP89845JKM1021125310E57DF0', NULL, NULL, '711fb524f259910a707afda4f474e6d3e5b6d46994a0c277ebed646faaea1357', 1, 'ICICI', 10.00, 'PENDING', NULL, NULL, NULL, '2026-10-21 12:53:10', '2026-10-21 13:03:10', NULL, NULL),
(277, 'YDP89845JKM1021132514D22FBC', 1, 'YDP89845JKM1021132514D22FBC', NULL, NULL, 'f6faf4fe3364f1d0c0725773623ee8f86cc093e7fdba19682e98ff7f875249be', 1, 'ICICI', 10.00, 'PENDING', NULL, NULL, NULL, '2026-10-21 13:25:14', '2026-10-21 13:35:14', NULL, NULL),
(278, 'YDP89893JKM102113364629AAB9', 1, 'YDP89893JKM102113364629AAB9', NULL, NULL, '7e9dfd608bab97b39fa0d24737e68651078715b49f001616f48442e26b40015d', 1, 'ICICI', 10.00, 'PENDING', NULL, NULL, NULL, '2026-10-21 13:36:46', '2026-10-21 13:46:46', NULL, NULL),
(279, 'YDP89893JKM1021133746B7667A', 1, 'YDP89893JKM1021133746B7667A', NULL, NULL, 'c5c87683cfe86fb454a124a47135723a971bfa2d14211e35abff408fa134b3de', 1, 'ICICI', 10.00, 'PENDING', NULL, NULL, NULL, '2026-10-21 13:37:46', '2026-10-21 13:47:46', NULL, NULL),
(280, 'YDP89893JKM1021135017256EA7', 1, 'YDP89893JKM1021135017256EA7', NULL, NULL, '7dc30fe8827ee3336202b0ba4e82d41712e35f7c29d26669cef6722d925661a2', 1, 'ICICI', 10.00, 'PENDING', NULL, NULL, NULL, '2026-10-21 13:50:17', '2026-10-21 14:00:17', NULL, NULL),
(281, 'YDPT0010JKM10211354105F1985', 1, 'YDPT0010JKM10211354105F1985', NULL, NULL, '579548d53e7fde4c6d6ed4e63e6e03ea7c68fabd0e5270add3715773e6cb1faa', 1, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-21 13:54:10', '2026-10-21 14:04:10', NULL, NULL),
(282, 'YDPT0010JKM1021135544726F6B', 1, 'YDPT0010JKM1021135544726F6B', NULL, NULL, 'fca17efd5ad792f9ac1cf3c337975a4d51a3d2252bed52c538d89026120c62b6', 1, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-21 13:55:44', '2026-10-21 14:05:44', NULL, NULL),
(283, 'YDPT0010JKM1021140430A98485', 1, 'YDPT0010JKM1021140430A98485', NULL, NULL, '875d3e7bc715dc6ce7e62a35f332707e318b949477c399bd1e40b070ae9a8313', 1, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-21 14:04:30', '2026-10-21 14:14:30', NULL, NULL),
(284, 'YDPT0010JKM10211404321AC30F', 1, 'YDPT0010JKM10211404321AC30F', NULL, NULL, '59e7961aa04517bc6cd2eb1afa2febf6fd82f523b3f4425d3515ae29b42bd97b', 1, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-21 14:04:32', '2026-10-21 14:14:32', NULL, NULL),
(285, 'YDPT0010JKM102114043444AA88', 1, 'YDPT0010JKM102114043444AA88', NULL, NULL, '5b814e21483fb259b91f1ed50eb3a93a8201e79e47e79ec07139f587063dc621', 1, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-21 14:04:34', '2026-10-21 14:14:34', NULL, NULL),
(286, 'YDPT0010JKM10211404368FAC0C', 1, 'YDPT0010JKM10211404368FAC0C', NULL, NULL, 'cb7cce747f712e74b58b5f127c5b98bd9b9561cd44fe1a8872752f55d8d0b235', 1, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-21 14:04:36', '2026-10-21 14:14:36', NULL, NULL),
(287, 'YDPT0010JKM10211404426F5F04', 1, 'YDPT0010JKM10211404426F5F04', NULL, NULL, 'e5e001e8c5fe0b7298f8e1ca506101ca21824a0b8580ad225555ae5db8a997f6', 1, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-21 14:04:42', '2026-10-21 14:14:42', NULL, NULL),
(288, 'YDPT0010JKM10211418255A4AF9', 1, 'YDPT0010JKM10211418255A4AF9', NULL, NULL, '9ab87a6a1424625665c95849d88d79e23188a9775349ca2ab363853f973b1757', 1, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-21 14:18:25', '2026-10-21 14:28:25', NULL, NULL),
(289, 'YDPT0010JKM10211424127DB78E', 1, 'YDPT0010JKM10211424127DB78E', NULL, NULL, 'dfc91b4db7a49d7aee62b7f209ab2dcd648dbd2464052d4f6a17337bc71f7d9d', 1, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-21 14:24:12', '2026-10-21 14:34:12', NULL, NULL),
(290, 'YDPT0010JKM10211443265152D1', 1, 'YDPT0010JKM10211443265152D1', NULL, NULL, '9d8b55eaaa02bc681debde0fcd85e510ba70e9fa14b08ca34ee049f48881deda', 1, 'ICICI', 50.00, 'PENDING', NULL, NULL, NULL, '2026-10-21 14:43:26', '2026-10-21 14:53:26', NULL, NULL),
(291, 'YDPT0010JKM1021144335895DF3', 1, 'YDPT0010JKM1021144335895DF3', NULL, NULL, '9aefbad9542a60b0ca28e51f48f46717ad283825401e69749f350feedf48cf4c', 1, 'ICICI', 50.00, 'PENDING', NULL, NULL, NULL, '2026-10-21 14:43:35', '2026-10-21 14:53:35', NULL, NULL),
(292, 'YDPT0010JKM1021144337C6ED7B', 1, 'YDPT0010JKM1021144337C6ED7B', NULL, NULL, '91f2285ea06283a8768cf0414933c2c50bdfcb1fe04c73a238e3bafadde2d148', 1, 'ICICI', 50.00, 'PENDING', NULL, NULL, NULL, '2026-10-21 14:43:37', '2026-10-21 14:53:37', NULL, NULL),
(293, 'YDPT0010JKM102114434816563B', 1, 'YDPT0010JKM102114434816563B', NULL, NULL, 'ba4699012c72c05c2f392a7de1203879c1fda840d146287c32ff6b085e1bad56', 1, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-21 14:43:48', '2026-10-21 14:53:48', NULL, NULL),
(294, 'YDPT0010JKM1021144359E09CDD', 1, 'YDPT0010JKM1021144359E09CDD', NULL, NULL, 'd1e4627e48e0d0cb3716abac876297f40a13b451930ceee5b6ec221b1ab3ec60', 1, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-21 14:43:59', '2026-10-21 14:53:59', NULL, NULL),
(295, 'YDP45345JKM1022105358285621', 1, 'YDP45345JKM1022105358285621', NULL, NULL, 'f4a9285ee4ed38ff2d9b5b2198837434923c5a56f0d5a83d8f52e13f8d47a3ca', 1, 'ICICI', 49.00, 'PENDING', NULL, NULL, NULL, '2026-10-22 10:53:58', '2026-10-22 11:03:58', NULL, NULL),
(296, 'YDP45345JKM102210540310EBB4', 1, 'YDP45345JKM102210540310EBB4', NULL, NULL, '0a5ce0a8df12d1087dd4cd15362f08fea43296fee603462010f6f310257fcfa7', 1, 'ICICI', 49.00, 'PENDING', NULL, NULL, NULL, '2026-10-22 10:54:03', '2026-10-22 11:04:03', NULL, NULL),
(297, 'YDP45345JKM102210540454D27F', 1, 'YDP45345JKM102210540454D27F', NULL, NULL, '53c4ae8e72cd4098f698d1e980897833c24f129e86baf0d0b7b21aa313d8c006', 1, 'ICICI', 49.00, 'PENDING', NULL, NULL, NULL, '2026-10-22 10:54:04', '2026-10-22 11:04:04', NULL, NULL),
(298, 'YDP45345JKM10221054057A98AC', 1, 'YDP45345JKM10221054057A98AC', NULL, NULL, '4a90ab77eee584898a5c0452f4e823888d735acae8ac79817df6f0f1670ebdc9', 1, 'ICICI', 49.00, 'PENDING', NULL, NULL, NULL, '2026-10-22 10:54:05', '2026-10-22 11:04:05', NULL, NULL),
(299, 'YDP45345JKM10221054053C2200', 1, 'YDP45345JKM10221054053C2200', NULL, NULL, '1e159d209050d48cdf2a43d4402d795726b53affc2dbb007f068756a8e7cba59', 1, 'ICICI', 49.00, 'PENDING', NULL, NULL, NULL, '2026-10-22 10:54:05', '2026-10-22 11:04:05', NULL, NULL),
(300, 'YDP45345JKM102210540676197C', 1, 'YDP45345JKM102210540676197C', NULL, NULL, '981657159c81198e1e7f90a3e1df58ffd8be1d9b71db9de92871c8c444756cfb', 1, 'ICICI', 49.00, 'PENDING', NULL, NULL, NULL, '2026-10-22 10:54:06', '2026-10-22 11:04:06', NULL, NULL),
(301, 'YDP45345JKM102210540619B707', 1, 'YDP45345JKM102210540619B707', NULL, NULL, '3310330fe3ec0af9ebf30f14a2cc56d18c7daf77ab5488649a1e30c80dfc6901', 1, 'ICICI', 49.00, 'PENDING', NULL, NULL, NULL, '2026-10-22 10:54:06', '2026-10-22 11:04:06', NULL, NULL),
(302, 'YDP45345JKM1022105407B59784', 1, 'YDP45345JKM1022105407B59784', NULL, NULL, '9d2c1e5299127aa892811e27cadb92ff03a7887fbc64f12b5522abdcee3bd888', 1, 'ICICI', 49.00, 'PENDING', NULL, NULL, NULL, '2026-10-22 10:54:07', '2026-10-22 11:04:07', NULL, NULL),
(303, 'YDP45345JKM102211391814C1E0', 1, 'YDP45345JKM102211391814C1E0', NULL, NULL, '069459f31f2257190e28e9cd4c8ba86816a5700234c0a51ce0f48cecfb78fb72', 1, 'ICICI', 49.00, 'PENDING', NULL, NULL, NULL, '2026-10-22 11:39:18', '2026-10-22 11:49:18', NULL, NULL),
(304, 'YDP45345JKM1022113918FDC659', 1, 'YDP45345JKM1022113918FDC659', NULL, NULL, '9f82ad2d49209b5ba28c377f28d7eae46f981a6d3ada20c306dce13275734e25', 1, 'ICICI', 49.00, 'PENDING', NULL, NULL, NULL, '2026-10-22 11:39:18', '2026-10-22 11:49:18', NULL, NULL),
(305, 'YDP45345JKM1022113919B992F4', 1, 'YDP45345JKM1022113919B992F4', NULL, NULL, '5466d240eb69b10710059c2e8c8906e205cca683300140067f613d2d614e0079', 1, 'ICICI', 49.00, 'PENDING', NULL, NULL, NULL, '2026-10-22 11:39:19', '2026-10-22 11:49:19', NULL, NULL),
(306, 'YDP45345JKM1022120541B59D3E', 1, 'YDP45345JKM1022120541B59D3E', NULL, NULL, '894c6bf0abf3cb43ffa8753ed426e68e46d7c281b7093857e57650128fa52eef', 1, 'ICICI', 49.00, 'PENDING', NULL, NULL, NULL, '2026-10-22 12:05:41', '2026-10-22 12:15:41', NULL, NULL),
(307, 'YDP45345JKM10221206059A93BF', 1, 'YDP45345JKM10221206059A93BF', NULL, NULL, 'fe5425296c5902812ccb507df5e82048ac21eb11cf3616b6ed358c1ca95a8780', 1, 'ICICI', 49.00, 'PENDING', NULL, NULL, NULL, '2026-10-22 12:06:05', '2026-10-22 12:16:05', NULL, NULL),
(308, 'YDP45345JKM1022120607B96F8D', 1, 'YDP45345JKM1022120607B96F8D', NULL, NULL, '99348eb29f6babcf0af819f4c7ead8b7532b173a7427c98bc7b6e2fb20068ffe', 1, 'ICICI', 49.00, 'PENDING', NULL, NULL, NULL, '2026-10-22 12:06:07', '2026-10-22 12:16:07', NULL, NULL),
(309, 'YDP45345JKM1022120611F93D9F', 1, 'YDP45345JKM1022120611F93D9F', NULL, NULL, 'cbdc0de539143776408c999d95d658f04278fb8654fe75108732be8c73bd0f74', 1, 'ICICI', 49.00, 'PENDING', NULL, NULL, NULL, '2026-10-22 12:06:11', '2026-10-22 12:16:11', NULL, NULL),
(310, 'YDP45345JKM1022120613E4C72D', 1, 'YDP45345JKM1022120613E4C72D', NULL, NULL, '636df7c09621ffc1e97b412a3703536dcf71540c9397846ef334e645843cf5f1', 1, 'ICICI', 49.00, 'PENDING', NULL, NULL, NULL, '2026-10-22 12:06:13', '2026-10-22 12:16:13', NULL, NULL),
(311, 'YDP45345JKM102212061505AFE0', 1, 'YDP45345JKM102212061505AFE0', NULL, NULL, '58891b12eb6c7d771f0122d626870d9c24128dad2171229f2ed3cee616675e23', 1, 'ICICI', 149.00, 'PENDING', NULL, NULL, NULL, '2026-10-22 12:06:15', '2026-10-22 12:16:15', NULL, NULL),
(312, 'YDP45345JKM10221206450DF4ED', 1, 'YDP45345JKM10221206450DF4ED', NULL, NULL, 'ce373cbccbe91945f2d1e702079e6a141acc2de46bf8eb779dc865d74f0acaa5', 1, 'ICICI', 49.00, 'PENDING', NULL, NULL, NULL, '2026-10-22 12:06:45', '2026-10-22 12:16:45', NULL, NULL),
(313, 'YDP45345JKM1022120847CF1232', 1, 'YDP45345JKM1022120847CF1232', NULL, NULL, 'e7f9013cf49bf90471fa3df318d357d8a3e0f5978f10d11c33171b605011f6c4', 1, 'ICICI', 49.00, 'PENDING', NULL, NULL, NULL, '2026-10-22 12:08:47', '2026-10-22 12:18:47', NULL, NULL),
(314, 'YDP45345JKM10221224373CCEC5', 1, 'YDP45345JKM10221224373CCEC5', NULL, NULL, 'ca9a20ce86f114e60c8280b53d44a21c425f0785549b3fb718252958fdd63d72', 1, 'ICICI', 49.00, 'PENDING', NULL, NULL, NULL, '2026-10-22 12:24:37', '2026-10-22 12:34:37', NULL, NULL),
(315, 'YDP45345JKM1022122440AAC546', 1, 'YDP45345JKM1022122440AAC546', NULL, NULL, '491ce67904d0deb779e36e2028ce0760c99c3e464af0370676a6c90155111562', 1, 'ICICI', 149.00, 'PENDING', NULL, NULL, NULL, '2026-10-22 12:24:40', '2026-10-22 12:34:40', NULL, NULL),
(316, 'YDP45345JKM1022122442D79240', 1, 'YDP45345JKM1022122442D79240', NULL, NULL, 'd22c46d6f9b29ecb569b63aad046c46f940a63af573cfdd3634ff6756cb41df8', 1, 'ICICI', 149.00, 'PENDING', NULL, NULL, NULL, '2026-10-22 12:24:42', '2026-10-22 12:34:42', NULL, NULL),
(317, 'YDP45345JKM1022122442F1F9E1', 1, 'YDP45345JKM1022122442F1F9E1', NULL, NULL, '8e2800c004aa457c476664f30992ab4d18954bd8226aeca816257e85d8f69b78', 1, 'ICICI', 149.00, 'PENDING', NULL, NULL, NULL, '2026-10-22 12:24:42', '2026-10-22 12:34:42', NULL, NULL),
(318, 'YDP45345JKM1022122443005FFE', 1, 'YDP45345JKM1022122443005FFE', NULL, NULL, 'e0e2af5a56cdf8bb236de5decd4553d597397e91e274b2691053b5178bd87036', 1, 'ICICI', 49.00, 'PENDING', NULL, NULL, NULL, '2026-10-22 12:24:43', '2026-10-22 12:34:43', NULL, NULL),
(319, 'YDP45345JKM10221237101E1697', 1, 'YDP45345JKM10221237101E1697', NULL, NULL, 'dc2944c24e27f1ca29d4f55609057fc8880d285947d5e58d74e0078c439acf49', 1, 'ICICI', 49.00, 'PENDING', NULL, NULL, NULL, '2026-10-22 12:37:10', '2026-10-22 12:47:10', NULL, NULL),
(320, 'YDP45345JKM1022123715457A85', 1, 'YDP45345JKM1022123715457A85', NULL, NULL, '5682bea2005afe4e240579a09854a8b08d31a0d7a13e9fe39bd29d970e4bb319', 1, 'ICICI', 49.00, 'PENDING', NULL, NULL, NULL, '2026-10-22 12:37:15', '2026-10-22 12:47:15', NULL, NULL),
(321, 'YDP45345JKM1022123716B418DA', 1, 'YDP45345JKM1022123716B418DA', NULL, NULL, 'c2b407ad5fb83471a59ad1ad91d412e6b286778553978d4d9f9e7afffd1d863e', 1, 'ICICI', 49.00, 'PENDING', NULL, NULL, NULL, '2026-10-22 12:37:16', '2026-10-22 12:47:16', NULL, NULL),
(322, 'YDP45345JKM1022123723DCEAB4', 1, 'YDP45345JKM1022123723DCEAB4', NULL, NULL, '3dd53d127f675cbf524136c0f4267a8a268c6ae921e8995d21087cc85813cd0a', 1, 'ICICI', 49.00, 'PENDING', NULL, NULL, NULL, '2026-10-22 12:37:23', '2026-10-22 12:47:23', NULL, NULL),
(323, 'YDP45345JKM10221237248B6C7A', 1, 'YDP45345JKM10221237248B6C7A', NULL, NULL, '214bf92e66a09a5ab3f3ec9d19229205b54c4491a173cb20dbca577a5eb7c848', 1, 'ICICI', 49.00, 'PENDING', NULL, NULL, NULL, '2026-10-22 12:37:24', '2026-10-22 12:47:24', NULL, NULL),
(324, 'YDP45345JKM102212372408552D', 1, 'YDP45345JKM102212372408552D', NULL, NULL, 'e235122a052fe0dee4f91ca5d517397ef7b892b80bc1d53eaa74ccae63faba8f', 1, 'ICICI', 49.00, 'PENDING', NULL, NULL, NULL, '2026-10-22 12:37:24', '2026-10-22 12:47:24', NULL, NULL),
(325, 'YDP45345JKM1022124002166904', 1, 'YDP45345JKM1022124002166904', NULL, NULL, '65558e3de5eeeeeea6c5e11fdf229443ba6d4c1398b8a48c79cf0bcdaf8d4157', 1, 'ICICI', 49.00, 'PENDING', NULL, NULL, NULL, '2026-10-22 12:40:02', '2026-10-22 12:50:02', NULL, NULL),
(326, 'YDP45345JKM10221240041C502F', 1, 'YDP45345JKM10221240041C502F', NULL, NULL, 'e9dba57d8c9b18f463a43e9e4c0a5c4199c7cf2c79e338ed2a1407edfe51bb6b', 1, 'ICICI', 49.00, 'PENDING', NULL, NULL, NULL, '2026-10-22 12:40:04', '2026-10-22 12:50:04', NULL, NULL),
(327, 'YDP45345JKM102212400794CDC3', 1, 'YDP45345JKM102212400794CDC3', NULL, NULL, 'd7d2a2f983ff458708858fca0a68b61d8e723e93323559a92acba9d00ec43152', 1, 'ICICI', 49.00, 'PENDING', NULL, NULL, NULL, '2026-10-22 12:40:07', '2026-10-22 12:50:07', NULL, NULL),
(328, 'YDP45345JKM10221240070B9435', 1, 'YDP45345JKM10221240070B9435', NULL, NULL, '4d673e7d2d661f813b3be004caddfb0c6cbdc34f59d4f70c5dc60e95f93a6381', 1, 'ICICI', 49.00, 'PENDING', NULL, NULL, NULL, '2026-10-22 12:40:07', '2026-10-22 12:50:07', NULL, NULL),
(329, 'YDP45345JKM1022124008FCB812', 1, 'YDP45345JKM1022124008FCB812', NULL, NULL, 'c3f0a951fc44bb059433a242bbf6a42a3e5ef149a47fe05b24e5a2ec6d3b4972', 1, 'ICICI', 49.00, 'PENDING', NULL, NULL, NULL, '2026-10-22 12:40:08', '2026-10-22 12:50:08', NULL, NULL),
(330, 'YDP45345JKM102212400890357C', 1, 'YDP45345JKM102212400890357C', NULL, NULL, '14c62b7873109b9f0b5a8e58444d2fa5649e6a2ea16f3f9fe4ef30d12725b5d3', 1, 'ICICI', 49.00, 'PENDING', NULL, NULL, NULL, '2026-10-22 12:40:08', '2026-10-22 12:50:08', NULL, NULL),
(331, 'YDP45345JKM1022124055FB7621', 1, 'YDP45345JKM1022124055FB7621', NULL, NULL, '98ccf6cb6ce2d6f41ed1f7b60e81effba517f1d61c660f13d08490877f0693d0', 1, 'ICICI', 49.00, 'PENDING', NULL, NULL, NULL, '2026-10-22 12:40:55', '2026-10-22 12:50:55', NULL, NULL),
(332, 'YDP45345JKM1022124640066E75', 1, 'YDP45345JKM1022124640066E75', NULL, NULL, '66f070de17cfe27c93da48bf36113b62671dd001ab8d6d287b31b764a03e933b', 1, 'ICICI', 49.00, 'PENDING', NULL, NULL, NULL, '2026-10-22 12:46:40', '2026-10-22 12:56:40', NULL, NULL),
(333, 'YDP45345JKM10221246422BF01A', 1, 'YDP45345JKM10221246422BF01A', NULL, NULL, '8ed36036b3699dcbe810573bb624b6696571bf0a0c237e66f726a5f3f5c03ca8', 1, 'ICICI', 149.00, 'PENDING', NULL, NULL, NULL, '2026-10-22 12:46:42', '2026-10-22 12:56:42', NULL, NULL),
(334, 'YDP45345JKM10221246426CD8A7', 1, 'YDP45345JKM10221246426CD8A7', NULL, NULL, 'bad63ee2d94b1fc1c3dbd42c60822f7c1b5a9b6e97e5803995d77ca37a0b4e49', 1, 'ICICI', 149.00, 'PENDING', NULL, NULL, NULL, '2026-10-22 12:46:42', '2026-10-22 12:56:42', NULL, NULL),
(335, 'YDP45345JKM10221246430142D8', 1, 'YDP45345JKM10221246430142D8', NULL, NULL, 'c5c170763bedeffe73ec96733ded74417eac39e0c9d38dcffb708c43ad7c5589', 1, 'ICICI', 149.00, 'PENDING', NULL, NULL, NULL, '2026-10-22 12:46:43', '2026-10-22 12:56:43', NULL, NULL),
(336, 'YDP45345JKM10221246445E5465', 1, 'YDP45345JKM10221246445E5465', NULL, NULL, '74d44b30d41f2f741cccce86e4dcace2d0332307486ffd018467ca9b12780f59', 1, 'ICICI', 149.00, 'PENDING', NULL, NULL, NULL, '2026-10-22 12:46:44', '2026-10-22 12:56:44', NULL, NULL),
(337, 'YDP45345JKM10221246463C530B', 1, 'YDP45345JKM10221246463C530B', NULL, NULL, '74ca7220f530157fd5fe0147bd79a5e4dcfcfb6cd964f2bb96a8e4e7bff982df', 1, 'ICICI', 149.00, 'PENDING', NULL, NULL, NULL, '2026-10-22 12:46:46', '2026-10-22 12:56:46', NULL, NULL),
(338, 'YDP45345JKM1022125052D53D3C', 1, 'YDP45345JKM1022125052D53D3C', NULL, NULL, '7498fe319f12bbbe6a66fe5489c9f381601d14f00fcf8d9e6729f17367654f39', 1, 'ICICI', 49.00, 'PENDING', NULL, NULL, NULL, '2026-10-22 12:50:52', '2026-10-22 13:00:52', NULL, NULL),
(339, 'YDP45345JKM10221250535D17DF', 1, 'YDP45345JKM10221250535D17DF', NULL, NULL, '0ff50256f952c489d224a87af21775c12a2d4c4d058213617f580c9427f03b51', 1, 'ICICI', 49.00, 'PENDING', NULL, NULL, NULL, '2026-10-22 12:50:53', '2026-10-22 13:00:53', NULL, NULL),
(340, 'YDP45345JKM1022125444112C68', 1, 'YDP45345JKM1022125444112C68', NULL, NULL, '19cb05cec204d2b90be646caeea46b2f2b8bef631e15f42c4c0003e9ba6ab487', 1, 'ICICI', 49.00, 'PENDING', NULL, NULL, NULL, '2026-10-22 12:54:44', '2026-10-22 13:04:44', NULL, NULL),
(341, 'YDP45345JKM10221254466C28E2', 1, 'YDP45345JKM10221254466C28E2', NULL, NULL, '1cc03c58ff67ba78efae1db59d7a536983dfe16f6e47da8363c985c703fefae3', 1, 'ICICI', 49.00, 'PENDING', NULL, NULL, NULL, '2026-10-22 12:54:46', '2026-10-22 13:04:46', NULL, NULL),
(342, 'YDP45345JKM1022130001545389', 1, 'YDP45345JKM1022130001545389', NULL, NULL, '6c83eada9218953993400d710f1483640d242e74ed12e7bc7d381ec4b02bfcad', 1, 'ICICI', 49.00, 'PENDING', NULL, NULL, NULL, '2026-10-22 13:00:01', '2026-10-22 13:10:01', NULL, NULL),
(343, 'YDP45345JKM102213000395BC5B', 1, 'YDP45345JKM102213000395BC5B', NULL, NULL, 'bfb89e9794eb34cea816ac1cd83bfd0460c2d60a93a44a865498afe8dfcbae3f', 1, 'ICICI', 49.00, 'PENDING', NULL, NULL, NULL, '2026-10-22 13:00:03', '2026-10-22 13:10:03', NULL, NULL),
(344, 'YDP45345JKM10221300047E2EB1', 1, 'YDP45345JKM10221300047E2EB1', NULL, NULL, '4984cd7d9c6e92dfd1bc0b27ab29eb9cf1d9253b5b5337b0c97df19141087ba6', 1, 'ICICI', 49.00, 'PENDING', NULL, NULL, NULL, '2026-10-22 13:00:04', '2026-10-22 13:10:04', NULL, NULL),
(345, 'YDP45345JKM1022130004D9EEBF', 1, 'YDP45345JKM1022130004D9EEBF', NULL, NULL, '972d4be0bba895969c7cf18cff53cc4f225a9e3fb1521bd227150082fa88efdd', 1, 'ICICI', 49.00, 'PENDING', NULL, NULL, NULL, '2026-10-22 13:00:05', '2026-10-22 13:10:05', NULL, NULL),
(346, 'YDP45345JKM1022130005CD9FD0', 1, 'YDP45345JKM1022130005CD9FD0', NULL, NULL, '57769aae408893089d36c38e7b1b2b9c745df800b899f4615d5ad19074896ad9', 1, 'ICICI', 49.00, 'PENDING', NULL, NULL, NULL, '2026-10-22 13:00:05', '2026-10-22 13:10:05', NULL, NULL),
(347, 'YDP45345JKM1022130005B1865D', 1, 'YDP45345JKM1022130005B1865D', NULL, NULL, '74299292a0c8830c7396610ff85a1cb01a9ae7586fcf666cfb14d2236c086cde', 1, 'ICICI', 49.00, 'PENDING', NULL, NULL, NULL, '2026-10-22 13:00:05', '2026-10-22 13:10:05', NULL, NULL),
(348, 'YDP45345JKM10221300064E8B7E', 1, 'YDP45345JKM10221300064E8B7E', NULL, NULL, '93e26be36e0cdd795b69a2a7443bca288bf4a54705ecb768c3e0709281eb4d46', 1, 'ICICI', 49.00, 'PENDING', NULL, NULL, NULL, '2026-10-22 13:00:06', '2026-10-22 13:10:06', NULL, NULL),
(349, 'YDP45345JKM102213005754CA78', 1, 'YDP45345JKM102213005754CA78', NULL, NULL, '13dc079ee73c3196ff7a9fae9c3e507ee8c985a36380107c5a0a7ed8c04312f3', 1, 'ICICI', 49.00, 'PENDING', NULL, NULL, NULL, '2026-10-22 13:00:57', '2026-10-22 13:10:57', NULL, NULL),
(350, 'YDP45345JKM10230414464EED00', 1, 'YDP45345JKM10230414464EED00', NULL, NULL, '489dacec50444c00bbd0ff10033736d093a4de72ee41f61067d5c3021fc585c8', 1, 'ICICI', 49.00, 'PENDING', NULL, NULL, NULL, '2026-10-23 04:14:46', '2026-10-23 04:24:46', NULL, NULL),
(351, 'YDP45345JKM1023041446B6C22C', 1, 'YDP45345JKM1023041446B6C22C', NULL, NULL, 'd242325c826ec92070f936e8b78e7a1bd950c19126e8a299b009b05898bf2f91', 1, 'ICICI', 49.00, 'PENDING', NULL, NULL, NULL, '2026-10-23 04:14:46', '2026-10-23 04:24:46', NULL, NULL),
(352, 'YDP45345JKM1023041448620927', 1, 'YDP45345JKM1023041448620927', NULL, NULL, 'fcf3966486900111cc5c4127af872e617db300710072a1208e4f751924576fb0', 1, 'ICICI', 49.00, 'PENDING', NULL, NULL, NULL, '2026-10-23 04:14:48', '2026-10-23 04:24:48', NULL, NULL),
(353, 'YDP45345JKM10230415051067EE', 1, 'YDP45345JKM10230415051067EE', NULL, NULL, 'cf59ebcc5e8867741ee50811fd3dbe5db62032a451add91801f98fe56a19093a', 1, 'ICICI', 49.00, 'PENDING', NULL, NULL, NULL, '2026-10-23 04:15:05', '2026-10-23 04:25:05', NULL, NULL),
(354, 'YDP45345JKM1023041506BB2485', 1, 'YDP45345JKM1023041506BB2485', NULL, NULL, 'f502a02bef2aa64107b01ea26005dbfa26c82bcd00624d0a78d775eaf3e9d716', 1, 'ICICI', 49.00, 'PENDING', NULL, NULL, NULL, '2026-10-23 04:15:06', '2026-10-23 04:25:06', NULL, NULL),
(355, 'YDP45345JKM10230415070205BC', 1, 'YDP45345JKM10230415070205BC', NULL, NULL, '3d8bc632c0d6f65fc3b9483785d3ebe3405b8dbda40ee656cd6a74d2fb6e5608', 1, 'ICICI', 49.00, 'PENDING', NULL, NULL, NULL, '2026-10-23 04:15:07', '2026-10-23 04:25:07', NULL, NULL),
(356, 'YDP45345JKM1023041507E258AE', 1, 'YDP45345JKM1023041507E258AE', NULL, NULL, 'd4a87ebec94cab5f581605b950ad7194df37e5992fa240b158a7e25552bd01ef', 1, 'ICICI', 49.00, 'PENDING', NULL, NULL, NULL, '2026-10-23 04:15:07', '2026-10-23 04:25:07', NULL, NULL),
(357, 'YDP45345JKM102304150779EE1B', 1, 'YDP45345JKM102304150779EE1B', NULL, NULL, '002beda9a4abc33ffae0f21ffbfb32b0175b10235b3229b4e9302653f2ebb0f7', 1, 'ICICI', 49.00, 'PENDING', NULL, NULL, NULL, '2026-10-23 04:15:07', '2026-10-23 04:25:07', NULL, NULL),
(358, 'YDP45345JKM1023041507D51F4D', 1, 'YDP45345JKM1023041507D51F4D', NULL, NULL, 'b1e4ff324f7c5af8685ead473fbc7f8f6842bc187860cca8f6256c24fd956fe4', 1, 'ICICI', 49.00, 'PENDING', NULL, NULL, NULL, '2026-10-23 04:15:07', '2026-10-23 04:25:07', NULL, NULL),
(359, 'YDP45345JKM1023041507CB7874', 1, 'YDP45345JKM1023041507CB7874', NULL, NULL, '76960f67d7c9f57849cadfebb70da0c0dc973635399bfbc5f3739f67087fa14d', 1, 'ICICI', 49.00, 'PENDING', NULL, NULL, NULL, '2026-10-23 04:15:07', '2026-10-23 04:25:07', NULL, NULL),
(360, 'YDP45345JKM1023041511D85EC3', 1, 'YDP45345JKM1023041511D85EC3', NULL, NULL, '233f893cf99029a85c76362e22bff3c1068324c66878b1777e274bbf2d2ae5e1', 1, 'ICICI', 49.00, 'PENDING', NULL, NULL, NULL, '2026-10-23 04:15:11', '2026-10-23 04:25:11', NULL, NULL),
(361, 'YDP45345JKM1023042144B8FAE7', 1, 'YDP45345JKM1023042144B8FAE7', NULL, NULL, 'a6f33faf3ba0df5eae9ebe97e97d14225de9d81c9f6a36dba70b7d1befb44f9c', 1, 'ICICI', 49.00, 'PENDING', NULL, NULL, NULL, '2026-10-23 04:21:44', '2026-10-23 04:31:44', NULL, NULL),
(362, 'YDP45345JKM1023043402B9636F', 1, 'YDP45345JKM1023043402B9636F', NULL, NULL, '64a5d7ec209c414c8da753047ce06a62389f63db41a204666dbaba8ceea1324d', 1, 'ICICI', 49.00, 'PENDING', NULL, NULL, NULL, '2026-10-23 04:34:02', '2026-10-23 04:44:02', NULL, NULL),
(363, 'YDP45345JKM1023043408C092BF', 1, 'YDP45345JKM1023043408C092BF', NULL, NULL, 'd6554cae8be7e8a5f7dcadb8d08ab9fba4eadc485bf809c6778a6e827ec4004a', 1, 'ICICI', 149.00, 'PENDING', NULL, NULL, NULL, '2026-10-23 04:34:08', '2026-10-23 04:44:08', NULL, NULL),
(364, 'YDP45345JKM102304352950D3B3', 1, 'YDP45345JKM102304352950D3B3', NULL, NULL, '0e4804155aadbf07ea8682e37eeba10915c495fb50b7dafe4e4b0b8ecbc202d7', 1, 'ICICI', 149.00, 'PENDING', NULL, NULL, NULL, '2026-10-23 04:35:29', '2026-10-23 04:45:29', NULL, NULL),
(365, 'YDP45345JKM1023043530784E87', 1, 'YDP45345JKM1023043530784E87', NULL, NULL, '54195b7e8da1193c2378cf9986c8aa58c36613761a498e505691a2c22342493b', 1, 'ICICI', 149.00, 'PENDING', NULL, NULL, NULL, '2026-10-23 04:35:30', '2026-10-23 04:45:30', NULL, NULL),
(366, 'YDP45345JKM102304353005B6E1', 1, 'YDP45345JKM102304353005B6E1', NULL, NULL, 'fa7f36402fa52bdab5830584afe34f4fa7e520aab1637342154dc412f8a43a74', 1, 'ICICI', 149.00, 'PENDING', NULL, NULL, NULL, '2026-10-23 04:35:30', '2026-10-23 04:45:30', NULL, NULL),
(367, 'YDP45345JKM1023043531713E06', 1, 'YDP45345JKM1023043531713E06', NULL, NULL, '16c24be0ffe19c6c4dc8dfc88c0b7d1b5e068850076607aaac937d12f1cbb9d9', 1, 'ICICI', 149.00, 'PENDING', NULL, NULL, NULL, '2026-10-23 04:35:31', '2026-10-23 04:45:31', NULL, NULL),
(368, 'YDP45345JKM10230435313962AD', 1, 'YDP45345JKM10230435313962AD', NULL, NULL, 'bc965cfc2e295eed397257a8ff8841207ec0f482ea3ce9fc3525629c0f24ade6', 1, 'ICICI', 149.00, 'PENDING', NULL, NULL, NULL, '2026-10-23 04:35:31', '2026-10-23 04:45:31', NULL, NULL),
(369, 'YDP45345JKM10230440257F8A56', 1, 'YDP45345JKM10230440257F8A56', NULL, NULL, 'b66405d6137a14bf5a2974ee1e70f27d7b110b89668ca94f38438abb0816564c', 1, 'ICICI', 49.00, 'PENDING', NULL, NULL, NULL, '2026-10-23 04:40:25', '2026-10-23 04:50:25', NULL, NULL),
(370, 'YDP45345JKM1023044026BC9BF5', 1, 'YDP45345JKM1023044026BC9BF5', NULL, NULL, '98f167e0538e203d57d683f41f142b7dd5bcde882d9bf5759548dec6c9e4c68b', 1, 'ICICI', 49.00, 'PENDING', NULL, NULL, NULL, '2026-10-23 04:40:26', '2026-10-23 04:50:26', NULL, NULL),
(371, 'YDP45345JKM1023044032D75DD3', 1, 'YDP45345JKM1023044032D75DD3', NULL, NULL, '9447352a1ac15ee125f07b68de0decad597e88d5744b525c095e0fd80177af4c', 1, 'ICICI', 399.00, 'PENDING', NULL, NULL, NULL, '2026-10-23 04:40:32', '2026-10-23 04:50:32', NULL, NULL),
(372, 'YDP45345JKM10230440378B8E84', 1, 'YDP45345JKM10230440378B8E84', NULL, NULL, '366bfb2f60cb2237790beb73ebb93eedc1114e413df983278ddad2ebd04c3c59', 1, 'ICICI', 399.00, 'PENDING', NULL, NULL, NULL, '2026-10-23 04:40:37', '2026-10-23 04:50:37', NULL, NULL),
(373, 'YDP45345JKM1023044037B7400C', 1, 'YDP45345JKM1023044037B7400C', NULL, NULL, '9584a9c21a09c1f4edaa58414dd7e8461b540296362a9ab5e063c078e99e1d43', 1, 'ICICI', 399.00, 'PENDING', NULL, NULL, NULL, '2026-10-23 04:40:37', '2026-10-23 04:50:37', NULL, NULL),
(374, 'YDP45345JKM1023044038B8ADF4', 1, 'YDP45345JKM1023044038B8ADF4', NULL, NULL, '3fded0435eeffd93d3632bb8d0274e69e7169b216ec067ba47390bcf8deeedf1', 1, 'ICICI', 399.00, 'PENDING', NULL, NULL, NULL, '2026-10-23 04:40:38', '2026-10-23 04:50:38', NULL, NULL),
(375, 'YDP45345JKM10230440388362B9', 1, 'YDP45345JKM10230440388362B9', NULL, NULL, '931aacd267034a3bbb8aadc0d67f7ddde1356451b918b80c9f1c53e1d96837cb', 1, 'ICICI', 399.00, 'PENDING', NULL, NULL, NULL, '2026-10-23 04:40:38', '2026-10-23 04:50:38', NULL, NULL),
(376, 'YDP45345JKM10230440380405DA', 1, 'YDP45345JKM10230440380405DA', NULL, NULL, 'b657dc728906a7252e14e097a7a67c98f04666296de9edcc608065f7a5b66b7f', 1, 'ICICI', 399.00, 'PENDING', NULL, NULL, NULL, '2026-10-23 04:40:38', '2026-10-23 04:50:38', NULL, NULL),
(377, 'YDP45345JKM1023044038E00AA2', 1, 'YDP45345JKM1023044038E00AA2', NULL, NULL, 'd102e72b05851a931841b4a311295854852349270fae125cce3455d8c927271a', 1, 'ICICI', 399.00, 'PENDING', NULL, NULL, NULL, '2026-10-23 04:40:38', '2026-10-23 04:50:38', NULL, NULL),
(378, 'YDP45345JKM102304404176DE86', 1, 'YDP45345JKM102304404176DE86', NULL, NULL, 'bfb7765de1a393d2b95628d3c53f67764d14a759d5f1d9d88a7147cad3bca60f', 1, 'ICICI', 399.00, 'PENDING', NULL, NULL, NULL, '2026-10-23 04:40:41', '2026-10-23 04:50:41', NULL, NULL),
(379, 'YDP45345JKM1023044041F89550', 1, 'YDP45345JKM1023044041F89550', NULL, NULL, '224411173d8c94f9c189493db91b857242a663d7357e17c5df7d0202fde10a02', 1, 'ICICI', 399.00, 'PENDING', NULL, NULL, NULL, '2026-10-23 04:40:41', '2026-10-23 04:50:41', NULL, NULL),
(380, 'YDP45345JKM102304404108679F', 1, 'YDP45345JKM102304404108679F', NULL, NULL, '646667ee5b4a57814abb8835c3a46a0a1dffdf2e9d18e985c9ea8d146158a023', 1, 'ICICI', 399.00, 'PENDING', NULL, NULL, NULL, '2026-10-23 04:40:41', '2026-10-23 04:50:41', NULL, NULL),
(381, 'YDP45345JKM102304404142C847', 1, 'YDP45345JKM102304404142C847', NULL, NULL, '7017b44e50286f757419be77e2cfcc6cdd89795424f04d04e8f8cd6c9d83fa6c', 1, 'ICICI', 399.00, 'PENDING', NULL, NULL, NULL, '2026-10-23 04:40:41', '2026-10-23 04:50:41', NULL, NULL),
(382, 'YDP45345JKM102304461928D3D6', 1, 'YDP45345JKM102304461928D3D6', NULL, NULL, '27238d50f8619cfd0e67e2e8d9508c04668aa2092952bda39215c3665536b27a', 1, 'ICICI', 149.00, 'PENDING', NULL, NULL, NULL, '2026-10-23 04:46:19', '2026-10-23 04:56:19', NULL, NULL),
(383, 'YDP45345JKM1023044621B46DC4', 1, 'YDP45345JKM1023044621B46DC4', NULL, NULL, '7924a7da875093d71eb0948351ffdbbeb6e22dcb8be13c0a7462a6fba0f947b4', 1, 'ICICI', 149.00, 'PENDING', NULL, NULL, NULL, '2026-10-23 04:46:21', '2026-10-23 04:56:21', NULL, NULL),
(384, 'YDP45345JKM1023044621EA3445', 1, 'YDP45345JKM1023044621EA3445', NULL, NULL, '0b5d34aa7d9174390023c3e65a01642fc5fd0d77d1bc5ed9f55cc0034435a1d9', 1, 'ICICI', 149.00, 'PENDING', NULL, NULL, NULL, '2026-10-23 04:46:21', '2026-10-23 04:56:21', NULL, NULL),
(385, 'YDP45345JKM10230446214CBD43', 1, 'YDP45345JKM10230446214CBD43', NULL, NULL, '39f8826131e8d2628c271ef25e0936933815ccd8a4687b4cdfa32c2875c6142f', 1, 'ICICI', 149.00, 'PENDING', NULL, NULL, NULL, '2026-10-23 04:46:21', '2026-10-23 04:56:21', NULL, NULL),
(386, 'YDP45345JKM102304462222D3E0', 1, 'YDP45345JKM102304462222D3E0', NULL, NULL, '875adebb2ae528f4037a6ea9219595007034252705041912eaba2dad3bdee5d3', 1, 'ICICI', 149.00, 'PENDING', NULL, NULL, NULL, '2026-10-23 04:46:22', '2026-10-23 04:56:22', NULL, NULL),
(387, 'YDP45345JKM10230446229E6D3F', 1, 'YDP45345JKM10230446229E6D3F', NULL, NULL, '0491659e0640ca4c52faf87a2a209cd37f005a416f0db16280e1d740122d3a1b', 1, 'ICICI', 149.00, 'PENDING', NULL, NULL, NULL, '2026-10-23 04:46:22', '2026-10-23 04:56:22', NULL, NULL);
INSERT INTO `qr_payment_orders` (`id`, `payment_id`, `merchant_client_id`, `merchant_order_id`, `customer_name`, `customer_display_id`, `public_token_hash`, `receiving_account_id`, `bank_name`, `amount`, `status`, `submitted_utr`, `customer_ack_at`, `last_status_poll_at`, `created_at`, `expires_at`, `sms_confirmed_at`, `paid_at`) VALUES
(388, 'YDP45345JKM1023044622B28AA9', 1, 'YDP45345JKM1023044622B28AA9', NULL, NULL, '4f2a66f3fe748974c3e0ccddefa345953979a5dfe5603e34fe5f0986597cde3f', 1, 'ICICI', 149.00, 'PENDING', NULL, NULL, NULL, '2026-10-23 04:46:22', '2026-10-23 04:56:22', NULL, NULL),
(389, 'YDP45345JKM1023044622A0E5C4', 1, 'YDP45345JKM1023044622A0E5C4', NULL, NULL, '5bb7c5f7e4a5160b6b0bb06ee7b55c01667666b39eefd3335eb845c377d2a29b', 1, 'ICICI', 149.00, 'PENDING', NULL, NULL, NULL, '2026-10-23 04:46:22', '2026-10-23 04:56:22', NULL, NULL),
(390, 'YDP45345JKM10230446235EA076', 1, 'YDP45345JKM10230446235EA076', NULL, NULL, '56fcc251c88b3ed8023aae3240298dedcaca8fada35477d6057632d6f88f0458', 1, 'ICICI', 149.00, 'PENDING', NULL, NULL, NULL, '2026-10-23 04:46:23', '2026-10-23 04:56:23', NULL, NULL),
(391, 'YDP45345JKM1023044624783022', 1, 'YDP45345JKM1023044624783022', NULL, NULL, 'ff7e8824b219e689674dab5580fe72b96cec7d52d03d7296e4148931624967fd', 1, 'ICICI', 149.00, 'PENDING', NULL, NULL, NULL, '2026-10-23 04:46:24', '2026-10-23 04:56:24', NULL, NULL),
(392, 'YDP45345JKM1023044624ABDA36', 1, 'YDP45345JKM1023044624ABDA36', NULL, NULL, '0813dd5dc4270eb3280bf33be4e03b971c8cc74d5f8514ac46d2325ab58e5272', 1, 'ICICI', 149.00, 'PENDING', NULL, NULL, NULL, '2026-10-23 04:46:24', '2026-10-23 04:56:24', NULL, NULL),
(393, 'YDP45345JKM10230454199B850B', 1, 'YDP45345JKM10230454199B850B', NULL, NULL, '1d23fd0a9c690fa7271f5fe24104ea24d83845e60a87e893630ba836a55e1af3', 1, 'ICICI', 149.00, 'PENDING', NULL, NULL, NULL, '2026-10-23 04:54:19', '2026-10-23 05:04:19', NULL, NULL),
(394, 'YDP45345JKM10230455216C4C09', 1, 'YDP45345JKM10230455216C4C09', NULL, NULL, 'd9cbd91db9b5b6562824f7c0b5026c061f3d0517c4973352c1b3fc38c2494d39', 1, 'ICICI', 49.00, 'PENDING', NULL, NULL, NULL, '2026-10-23 04:55:21', '2026-10-23 05:05:21', NULL, NULL),
(395, 'YDP45345JKM1023050112A4C3DD', 1, 'YDP45345JKM1023050112A4C3DD', NULL, NULL, 'a75baa0b5a55af13a94a67ab1bc8ba1c2fda5543db29b8d3efe3cbd0a70998c0', 1, 'ICICI', 49.00, 'PENDING', NULL, NULL, NULL, '2026-10-23 05:01:12', '2026-10-23 05:11:12', NULL, NULL),
(396, 'YDP45345JKM1023050124E6698C', 1, 'YDP45345JKM1023050124E6698C', NULL, NULL, 'a66bb269887a1bea4b7c6b23ec32e260090ab1cf0bbab5a608ecd7368eb1e51d', 1, 'ICICI', 49.00, 'PENDING', NULL, NULL, NULL, '2026-10-23 05:01:24', '2026-10-23 05:11:24', NULL, NULL),
(397, 'YDP45345JKM102305154392BACA', 1, 'YDP45345JKM102305154392BACA', NULL, NULL, 'e8315df0834a6349f5f29b66fb0afde757ba9ea111723b79670ffc324b8ad6cc', 1, 'ICICI', 49.00, 'PENDING', NULL, NULL, NULL, '2026-10-23 05:15:43', '2026-10-23 05:25:43', NULL, NULL),
(398, 'YDP45345JKM10230523227FC20E', 1, 'YDP45345JKM10230523227FC20E', NULL, NULL, 'd2a94347f17d48013ed87ef8d485e01ff3506d72b1169609226c2d3eb42a5d05', 1, 'ICICI', 49.00, 'PENDING', NULL, NULL, NULL, '2026-10-23 05:23:22', '2026-10-23 05:33:22', NULL, NULL),
(399, 'YDP45345JKM10230523281DEFE2', 1, 'YDP45345JKM10230523281DEFE2', NULL, NULL, '2ed31b5ec7e204e90255cde250198233fea7820503f147171460af3ed6927cf4', 1, 'ICICI', 49.00, 'PENDING', NULL, NULL, NULL, '2026-10-23 05:23:28', '2026-10-23 05:33:28', NULL, NULL),
(400, 'YDP45345JKM102305343064493E', 1, 'YDP45345JKM102305343064493E', NULL, NULL, '8da33200ab6d7dd1bacfa9fde4fb2a89748c2b2de21ef4413da0b2002006d265', 1, 'ICICI', 49.00, 'PENDING', NULL, NULL, NULL, '2026-10-23 05:34:30', '2026-10-23 05:44:30', NULL, NULL),
(401, 'YDP45345JKM1023053520D1DB97', 1, 'YDP45345JKM1023053520D1DB97', NULL, NULL, 'd3cc9e45e16f02d8c07bbed4e5ce3acc32ca6d7fe5996eac229534d974a371ad', 1, 'ICICI', 49.00, 'PENDING', NULL, NULL, NULL, '2026-10-23 05:35:20', '2026-10-23 05:45:20', NULL, NULL),
(402, 'YDP45345JKM10230535465BC9F4', 1, 'YDP45345JKM10230535465BC9F4', NULL, NULL, 'e93b338aa668c956fb7481a5f94aa7a81c20ed980f6780bc69cef393ed1bd8c0', 1, 'ICICI', 49.00, 'PENDING', NULL, NULL, NULL, '2026-10-23 05:35:46', '2026-10-23 05:45:46', NULL, NULL),
(403, 'YDP45345JKM10230540370D17EA', 1, 'YDP45345JKM10230540370D17EA', NULL, NULL, '5ef36a19d2b13d723c9f79611c875b8d2d3d7b3d9ae1ffcd07912a0b94b92b11', 1, 'ICICI', 49.00, 'PENDING', NULL, NULL, NULL, '2026-10-23 05:40:37', '2026-10-23 05:50:37', NULL, NULL),
(404, 'YDP45345JKM1023055003615DD2', 1, 'YDP45345JKM1023055003615DD2', NULL, NULL, 'a9e9ae320543156a089c9269f5a8420857d34f893a11234fbfec4c7c9a01ae8e', 1, 'ICICI', 49.00, 'PENDING', NULL, NULL, NULL, '2026-10-23 05:50:03', '2026-10-23 06:00:03', NULL, NULL),
(405, 'YDP45345JKM102305503504DA1D', 1, 'YDP45345JKM102305503504DA1D', NULL, NULL, '09deb98e8bd386d4f8b0d7c13d3618e718ef71d6fc9ba0d0b8da28c1bbb04c5f', 1, 'ICICI', 49.00, 'PENDING', NULL, NULL, NULL, '2026-10-23 05:50:35', '2026-10-23 06:00:35', NULL, NULL),
(406, 'YDP45345JKM102306173576F041', 1, 'YDP45345JKM102306173576F041', NULL, NULL, '416a243b3446bcccc204dc89c522ad12167bfb931d66f958b46ff5052dbb3db1', 1, 'ICICI', 49.00, 'PENDING', NULL, NULL, NULL, '2026-10-23 06:17:35', '2026-10-23 06:27:35', NULL, NULL),
(407, 'YDP45345JKM102306174874D789', 1, 'YDP45345JKM102306174874D789', NULL, NULL, 'e66f9899fd928212a5789b228f4dcf5244863156585577fa78a27678e3da0c31', 1, 'ICICI', 49.00, 'PENDING', NULL, NULL, NULL, '2026-10-23 06:17:48', '2026-10-23 06:27:48', NULL, NULL),
(408, 'YDP45345JKM102306214398006D', 1, 'YDP45345JKM102306214398006D', NULL, NULL, '3ae524d31a84130670952639eb9a068abb22c935f3c4d9b1f29069c9baa5bf58', 1, 'ICICI', 49.00, 'PENDING', NULL, NULL, NULL, '2026-10-23 06:21:43', '2026-10-23 06:31:43', NULL, NULL),
(409, 'YDP45345JKM102310591437B05E', 1, 'YDP45345JKM102310591437B05E', NULL, NULL, 'a1dbb6c82ab1c76418aba8333a7b9414ec8bc1e67715cc39b66058f73dfab936', 1, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-23 10:59:14', '2026-10-23 11:09:14', NULL, NULL),
(410, 'YDP45345JKM1023110253EB37B6', 1, 'YDP45345JKM1023110253EB37B6', NULL, NULL, '8bce5478d71ef472076216ccf382960953aeb34cd66b4b6d3901ce999b779dc3', 1, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-23 11:02:53', '2026-10-23 11:12:53', NULL, NULL),
(411, 'YDP45345JKM102311291221100C', 1, 'YDP45345JKM102311291221100C', NULL, NULL, 'd5eb51b4c2bf8e4cd9180483e289c41d7da6f13804b63b1e5a1ecc4e900783ad', 1, 'ICICI', 49.00, 'PENDING', NULL, NULL, NULL, '2026-10-23 11:29:12', '2026-10-23 11:39:12', NULL, NULL),
(412, 'YDP45345JKM1026101450B764DE', 1, 'YDP45345JKM1026101450B764DE', NULL, NULL, '7abbe8f48912b2a5aeab5dd0bdc96496caf96c069db71f3facf7d2cb1d43408f', 1, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-26 10:14:50', '2026-10-26 10:24:50', NULL, NULL),
(413, 'YDP45345BAL102610173464D3C4', 1, 'YDP45345BAL102610173464D3C4', NULL, NULL, 'fd7539b94fd75fe415c089e3b3a2f8cdde49a1c432f0930ef7977536a674fa75', 5, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-26 10:17:34', '2026-10-26 10:27:34', NULL, NULL),
(414, 'YDP45345JKM102610324894955C', 1, 'YDP45345JKM102610324894955C', NULL, NULL, 'd2bee23d9c7c3b1ba1fc8c2608d2d5dea3ba688b9046f4bacc375e7433decf13', 1, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-26 10:32:48', '2026-10-26 10:42:48', NULL, NULL),
(415, 'YDP45345JKM1026103328FDD0EB', 1, 'YDP45345JKM1026103328FDD0EB', NULL, NULL, '644ba87dbb51332ca730ff31c83df76c2afec1b6e45a9defd252170e1f8f2c0d', 1, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-26 10:33:28', '2026-10-26 10:43:28', NULL, NULL),
(416, 'YDP45345JKM1026113249B7FDA5', 1, 'YDP45345JKM1026113249B7FDA5', NULL, NULL, '079b95e7d26407ab1a4ee25853c15766867e0184d1b984027594a0c8c208013e', 1, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-26 11:32:49', '2026-10-26 11:42:49', NULL, NULL),
(417, 'YDP45345JKM1026120039140E71', 1, 'YDP45345JKM1026120039140E71', NULL, NULL, 'd3ea0a34811456fc1035a895e23cbc0d46321bcb0b26994cffce89b67006e721', 1, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-26 12:00:39', '2026-10-26 12:10:39', NULL, NULL),
(418, 'YDP45345JKM1026120330EDD8A9', 1, 'YDP45345JKM1026120330EDD8A9', NULL, NULL, '439a322eb33042687d43c8a0e21c2de65f83cfcd8be4bb9e50b0bdc5c13a68b0', 1, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-26 12:03:30', '2026-10-26 12:13:30', NULL, NULL),
(419, 'YDP45345KKK102612183755D521', 1, 'YDP45345KKK102612183755D521', NULL, NULL, '8784f913dd37418d33869d80623e1e50ac6bb26619496d226062929aedac78b5', 2, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-26 12:18:37', '2026-10-26 12:28:37', NULL, NULL),
(420, 'YDP45345JKM1026143105BDE552', 1, 'YDP45345JKM1026143105BDE552', NULL, NULL, 'd4b35f70a52edc2b617b5c48dfdc56559e5360f5112d8ef95aa0e213423c12a8', 1, 'ICICI', 10.00, 'PENDING', NULL, NULL, NULL, '2026-10-26 14:31:05', '2026-10-26 14:41:05', NULL, NULL),
(421, 'YDP45345JKM10270153294F46D1', 1, 'YDP45345JKM10270153294F46D1', NULL, NULL, '330c550bb43e03dd30ffe426fcee334ee47ba5439fd1e655714b0df69c2b0f35', 1, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-27 01:53:29', '2026-10-27 02:03:29', NULL, NULL),
(422, 'YDP45345JKM1027021407493514', 1, 'YDP45345JKM1027021407493514', NULL, NULL, '721db7fd059708e6e8ead828f7af4cd10ea1f9b77cfd1e9e6891961515bac360', 1, 'ICICI', 10.00, 'PENDING', NULL, NULL, NULL, '2026-10-27 02:14:07', '2026-10-27 02:24:07', NULL, NULL),
(423, 'YDP45345JKM1027143358C859D9', 1, 'YDP45345JKM1027143358C859D9', NULL, NULL, '7b9a3d0022edc107c2187bbfbc65fbc1d372ec1bf68544225403a773179e6eed', 1, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-27 14:33:58', '2026-10-27 14:43:58', NULL, NULL),
(424, 'YDP45345JKM1028015437F43F35', 1, 'YDP45345JKM1028015437F43F35', NULL, NULL, '5c4e0640f6b3072b27c144ab303044a980eceb40609cdb12274f1fa61c6ee768', 1, 'ICICI', 30.00, 'PENDING', NULL, NULL, NULL, '2026-10-28 01:54:37', '2026-10-28 02:04:37', NULL, NULL),
(425, 'YDP45345JKM10280651302E21C9', 1, 'YDP45345JKM10280651302E21C9', NULL, NULL, '364d48df56199908b84c69bf80421d2566bb9838c8638fc6f3d998af2ff9009a', 1, 'ICICI', 28.00, 'PENDING', NULL, NULL, NULL, '2026-10-28 06:51:30', '2026-10-28 07:01:30', NULL, NULL),
(426, 'YDPT0010JKM1028082954C8BC17', 1, 'YDPT0010JKM1028082954C8BC17', NULL, NULL, 'd98376661d42a9c3332df69f7e6d06043c15075b21add972b618d49d574fd7d8', 1, 'ICICI', 65.00, 'PENDING', NULL, NULL, NULL, '2026-10-28 08:29:54', '2026-10-28 08:39:54', NULL, NULL),
(427, 'YDP45345JKM1028094757C72E54', 1, 'YDP45345JKM1028094757C72E54', NULL, NULL, '04aad3a5f65affa7e7ba416104fd8623a6b396c1356e86c5d4a8b26cf59450f3', 1, 'ICICI', 500.00, 'PENDING', NULL, NULL, NULL, '2026-10-28 09:47:57', '2026-10-28 09:57:57', NULL, NULL),
(428, 'YDP45345JKM1028111630C72221', 1, 'YDP45345JKM1028111630C72221', NULL, NULL, '174f3829493f545e0e021cfcc181bb36422dbd5657598f525103833132997767', 1, 'ICICI', 10.00, 'PENDING', NULL, NULL, NULL, '2026-10-28 11:16:30', '2026-10-28 11:26:30', NULL, NULL),
(429, 'YDP23434JKM102811210255CFB6', 1, 'YDP23434JKM102811210255CFB6', NULL, NULL, 'b4640cfbdc27e6094d2cbd70c2c0ec490423335298fe02d5743a00abe71360b9', 1, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-28 11:21:02', '2026-10-28 11:31:02', NULL, NULL),
(430, 'YDPT0001JKM102905252180E4A7', 1, 'YDPT0001JKM102905252180E4A7', NULL, NULL, 'b6f0810c91d6a29ad720e1af58a3c357b9d2d1d9d2db73689aa7b1e7b61adf1c', 1, 'ICICI', 500.00, 'PENDING', NULL, NULL, NULL, '2026-10-29 05:25:22', '2026-10-29 05:35:22', NULL, NULL),
(431, 'YDPT0001JKM10290545373A0EDC', 1, 'YDPT0001JKM10290545373A0EDC', NULL, NULL, 'c564d897b1e36cbda6fc1841f1c680afed979a72c672d62d6fb64fce45e089f1', 1, 'ICICI', 250.00, 'PENDING', NULL, NULL, NULL, '2026-10-29 05:45:37', '2026-10-29 05:55:37', NULL, NULL),
(432, 'YDPT0003JKM1029060016FDE56D', 1, 'YDPT0003JKM1029060016FDE56D', NULL, NULL, '2bd125c9f80c7715172076f2eb571b07f8ef4367bfdb8586d50683fcdbe326d6', 1, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-29 06:00:16', '2026-10-29 06:10:16', NULL, NULL),
(433, 'YDP45345JKM1029094955B56812', 1, 'YDP45345JKM1029094955B56812', NULL, NULL, 'e211641b1cf8e6aa83a4a6cb93db3a00e70adc947ea778df83777192c8d6622e', 1, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-29 09:49:55', '2026-10-29 09:59:55', NULL, NULL),
(434, 'YDP45345JKM10290953429F8E7E', 1, 'YDP45345JKM10290953429F8E7E', NULL, NULL, '2969fbf2adcf4df98fcdb73c118588acbc09b2d22a004f5c481c2a21df9c4470', 1, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-29 09:53:42', '2026-10-29 10:03:42', NULL, NULL),
(435, 'YDP45345JKM10290955483102AF', 1, 'YDP45345JKM10290955483102AF', NULL, NULL, '3b7e9dfba627c1681bafe6ef49d53c420455be70badd7b26528885de7fbaa20c', 1, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-29 09:55:48', '2026-10-29 10:05:48', NULL, NULL),
(436, 'YDPIDRAMJKM103006291965156F', 1, 'YDPIDRAMJKM103006291965156F', NULL, NULL, '99c30a9b623786d07efb32c1ec8de655e5ab46f6886fe008c5c1fc600de091e0', 1, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-30 06:29:19', '2026-10-30 06:39:19', NULL, NULL),
(437, 'YDPO100KJKM103108105830B962', 1, 'YDPO100KJKM103108105830B962', NULL, NULL, '5375f6bb92194021035f0bccecc0c4d387f114a20fe42e34f374ceb104855307', 1, 'ICICI', 500.00, 'PENDING', NULL, NULL, NULL, '2026-10-31 08:10:58', '2026-10-31 08:20:58', NULL, NULL),
(438, 'YDPO100KJKM10310822432437C6', 1, 'YDPO100KJKM10310822432437C6', NULL, NULL, '204c923594982969855639624626aec05111b08325c0487a17deb5724ed49155', 1, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-31 08:22:43', '2026-10-31 08:32:43', NULL, NULL),
(439, 'YDPO100KJKM10311000138EE783', 1, 'YDPO100KJKM10311000138EE783', NULL, NULL, 'efbc901b3fc135cba6841cecc1f5e89950f3848f5012c7e35e4506e5fba23373', 1, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-31 10:00:13', '2026-10-31 10:10:13', NULL, NULL),
(440, 'YDP99392JKM10311420581C9EA3', 1, 'YDP99392JKM10311420581C9EA3', NULL, NULL, 'f7e3c1f3347f05718dd105bb5138256ff9f338c4d32924fd171cdde7298fbb6a', 1, 'ICICI', 100.00, 'PENDING', NULL, NULL, NULL, '2026-10-31 14:20:58', '2026-10-31 14:30:58', NULL, NULL),
(441, 'YDPIDRAMJKM10311522557181AF', 1, 'YDPIDRAMJKM10311522557181AF', NULL, NULL, 'f265bb96ce9bf7b2d8e5974a580a96e1f85e3432fe2520e08edd9046d67e59e9', 1, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-31 15:22:55', '2026-10-31 15:32:55', NULL, NULL),
(442, 'YDPIDRAMJKM1031152723B177CB', 1, 'YDPIDRAMJKM1031152723B177CB', NULL, NULL, 'b850a1081ea6952cb1fd385e86f82322414e26d8d1c272662807359869bd6316', 1, 'ICICI', 1.00, 'PENDING', NULL, NULL, NULL, '2026-10-31 15:27:23', '2026-10-31 15:37:23', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `qr_rotation_logs`
--

CREATE TABLE `qr_rotation_logs` (
  `id` bigint UNSIGNED NOT NULL,
  `bank_id` bigint UNSIGNED NOT NULL,
  `bank_code` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slot_started_at` datetime NOT NULL,
  `slot_ends_at` datetime NOT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `razorpay_events`
--

CREATE TABLE `razorpay_events` (
  `id` bigint UNSIGNED NOT NULL,
  `event_id` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `event_type` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `rzp_order_id` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `rzp_payment_id` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `signature_valid` tinyint(1) NOT NULL DEFAULT '0',
  `amount_paise` bigint UNSIGNED DEFAULT NULL,
  `currency` char(3) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `processed` tinyint(1) NOT NULL DEFAULT '0',
  `process_note` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `payload_json` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `razorpay_events`
--

INSERT INTO `razorpay_events` (`id`, `event_id`, `event_type`, `rzp_order_id`, `rzp_payment_id`, `signature_valid`, `amount_paise`, `currency`, `processed`, `process_note`, `payload_json`, `created_at`) VALUES
(4, 'sig_8d17da9a58cd30427fe083a4621bd61ff87854108e256601', 'payment.authorized', 'order_TqTIHEt4MIFrXW', 'pay_TqTIpZv5vaxtbi', 1, 100, 'INR', 1, 'Authorized, awaiting capture', '{\"account_id\":\"acc_TnNhPukwTeeNzX\",\"contains\":[\"payment\"],\"created_at\":1792566830,\"entity\":\"event\",\"event\":\"payment.authorized\",\"payload\":{\"payment\":{\"entity\":{\"acquirer_data\":{\"rrn\":\"131634641669\"},\"amount\":100,\"amount_refunded\":0,\"amount_transferred\":0,\"bank\":null,\"captured\":false,\"card_id\":null,\"contact\":\"+919398907446\",\"created_at\":1792566791,\"currency\":\"INR\",\"description\":\"Payment to Uncle test\",\"email\":\"basireddykarthikk551@gmail.com\",\"entity\":\"payment\",\"error_code\":null,\"error_description\":null,\"error_reason\":null,\"error_source\":null,\"error_step\":null,\"fee\":null,\"id\":\"pay_TqTIpZv5vaxtbi\",\"international\":false,\"invoice_id\":null,\"late_authorized\":false,\"method\":\"upi\",\"notes\":{\"customer_code\":\"CI009988887\",\"payer_contact\":\"1234945944\",\"payer_name\":\"Uncle test\",\"yeedipay_reference\":\"RZP-CI009988887-771E2663D2D5\"},\"order_id\":\"order_TqTIHEt4MIFrXW\",\"provider\":null,\"refund_status\":null,\"reward\":null,\"status\":\"authorized\",\"tax\":null,\"upi\":{\"flow\":\"intent\",\"payer_account_type\":\"bank_account\",\"vpa\":\"basireddykarthik551-1@okhdfcbank\"},\"vpa\":\"basireddykarthik551-1@okhdfcbank\",\"wallet\":null}}}}', '2026-10-21 07:13:50'),
(5, 'sig_88dce9fd16227ff9c71ca19e8b5ceb7d81f7c79b5df999be', 'payment.captured', 'order_TqTIHEt4MIFrXW', 'pay_TqTIpZv5vaxtbi', 1, 100, 'INR', 1, 'Verified capture', '{\"account_id\":\"acc_TnNhPukwTeeNzX\",\"contains\":[\"payment\"],\"created_at\":1792566830,\"entity\":\"event\",\"event\":\"payment.captured\",\"payload\":{\"payment\":{\"entity\":{\"acquirer_data\":{\"rrn\":\"131634641669\"},\"amount\":100,\"amount_refunded\":0,\"amount_transferred\":0,\"bank\":null,\"base_amount\":100,\"captured\":true,\"card_id\":null,\"contact\":\"+919398907446\",\"created_at\":1792566791,\"currency\":\"INR\",\"description\":\"Payment to Uncle test\",\"email\":\"basireddykarthikk551@gmail.com\",\"entity\":\"payment\",\"error_code\":null,\"error_description\":null,\"error_reason\":null,\"error_source\":null,\"error_step\":null,\"fee\":0,\"id\":\"pay_TqTIpZv5vaxtbi\",\"international\":false,\"invoice_id\":null,\"late_authorized\":false,\"method\":\"upi\",\"notes\":{\"customer_code\":\"CI009988887\",\"payer_contact\":\"1234945944\",\"payer_name\":\"Uncle test\",\"yeedipay_reference\":\"RZP-CI009988887-771E2663D2D5\"},\"order_id\":\"order_TqTIHEt4MIFrXW\",\"provider\":null,\"refund_status\":null,\"reward\":null,\"status\":\"captured\",\"tax\":0,\"upi\":{\"flow\":\"intent\",\"payer_account_type\":\"bank_account\",\"vpa\":\"basireddykarthik551-1@okhdfcbank\"},\"vpa\":\"basireddykarthik551-1@okhdfcbank\",\"wallet\":null}}}}', '2026-10-21 07:13:50'),
(6, 'sig_0ff9412c20dbbe96591b5251b5c533d0859ffe27014211a1', 'order.paid', 'order_TqTIHEt4MIFrXW', 'pay_TqTIpZv5vaxtbi', 1, 100, 'INR', 1, 'Already paid (idempotent)', '{\"account_id\":\"acc_TnNhPukwTeeNzX\",\"contains\":[\"payment\",\"order\"],\"created_at\":1792566830,\"entity\":\"event\",\"event\":\"order.paid\",\"payload\":{\"order\":{\"entity\":{\"amount\":100,\"amount_due\":0,\"amount_paid\":100,\"attempts\":1,\"created_at\":1792566760,\"currency\":\"INR\",\"entity\":\"order\",\"id\":\"order_TqTIHEt4MIFrXW\",\"notes\":{\"customer_code\":\"CI009988887\",\"payer_contact\":\"1234945944\",\"payer_name\":\"Uncle test\",\"yeedipay_reference\":\"RZP-CI009988887-771E2663D2D5\"},\"offer_id\":null,\"receipt\":\"RZP-CI009988887-771E2663D2D5\",\"status\":\"paid\"}},\"payment\":{\"entity\":{\"acquirer_data\":{\"rrn\":\"131634641669\"},\"amount\":100,\"amount_captured\":null,\"amount_refunded\":0,\"amount_transferred\":0,\"authorized_at\":1792566829,\"auto_captured\":true,\"bank\":null,\"base_amount\":100,\"captured\":true,\"captured_at\":1792566829,\"card_id\":null,\"contact\":\"+919398907446\",\"created_at\":1792566791,\"currency\":\"INR\",\"description\":\"Payment to Uncle test\",\"email\":\"basireddykarthikk551@gmail.com\",\"entity\":\"payment\",\"error_code\":null,\"error_description\":null,\"error_reason\":null,\"error_source\":null,\"error_step\":null,\"fee\":0,\"id\":\"pay_TqTIpZv5vaxtbi\",\"international\":false,\"invoice_id\":null,\"late_authorized\":false,\"method\":\"upi\",\"notes\":{\"customer_code\":\"CI009988887\",\"payer_contact\":\"1234945944\",\"payer_name\":\"Uncle test\",\"yeedipay_reference\":\"RZP-CI009988887-771E2663D2D5\"},\"order_id\":\"order_TqTIHEt4MIFrXW\",\"provider\":null,\"refund_status\":null,\"reward\":null,\"status\":\"captured\",\"tax\":0,\"upi\":{\"flow\":\"intent\",\"payer_account_type\":\"bank_account\",\"vpa\":\"basireddykarthik551-1@okhdfcbank\"},\"vpa\":\"basireddykarthik551-1@okhdfcbank\",\"wallet\":null}}}}', '2026-10-21 07:13:51'),
(7, 'sig_96c9d7802d9ca8fefd3ac26760514e83e512a76df30bc40b', 'payment.authorized', 'order_TqTl1GVQpXmJeU', 'pay_TqTl6jhoT9kkF1', 1, 200, 'INR', 1, 'Authorized, awaiting capture', '{\"account_id\":\"acc_TnNhPukwTeeNzX\",\"contains\":[\"payment\"],\"created_at\":1792568413,\"entity\":\"event\",\"event\":\"payment.authorized\",\"payload\":{\"payment\":{\"entity\":{\"acquirer_data\":{\"rrn\":\"131636045551\"},\"amount\":200,\"amount_refunded\":0,\"amount_transferred\":0,\"bank\":null,\"captured\":false,\"card_id\":null,\"contact\":\"+919398907446\",\"created_at\":1792568397,\"currency\":\"INR\",\"description\":\"Payment to Uncle test\",\"email\":\"basireddykarthikk551@gmail.com\",\"entity\":\"payment\",\"error_code\":null,\"error_description\":null,\"error_reason\":null,\"error_source\":null,\"error_step\":null,\"fee\":null,\"id\":\"pay_TqTl6jhoT9kkF1\",\"international\":false,\"invoice_id\":null,\"late_authorized\":false,\"method\":\"upi\",\"notes\":{\"customer_code\":\"CI009988887\",\"payer_contact\":\"\",\"payer_name\":\"Uncle test\",\"yeedipay_reference\":\"RZP-CI009988887-47DF0B54C6FA\"},\"order_id\":\"order_TqTl1GVQpXmJeU\",\"provider\":null,\"refund_status\":null,\"reward\":null,\"status\":\"authorized\",\"tax\":null,\"upi\":{\"flow\":\"intent\",\"payer_account_type\":\"bank_account\",\"vpa\":\"basireddykarthik551-1@okhdfcbank\"},\"vpa\":\"basireddykarthik551-1@okhdfcbank\",\"wallet\":null}}}}', '2026-10-21 07:40:13'),
(8, 'sig_ee28be91beaafc4a074282526e659ff1f8ec17bdbec0d9f5', 'payment.captured', 'order_TqTl1GVQpXmJeU', 'pay_TqTl6jhoT9kkF1', 1, 200, 'INR', 1, 'Verified capture', '{\"account_id\":\"acc_TnNhPukwTeeNzX\",\"contains\":[\"payment\"],\"created_at\":1792568413,\"entity\":\"event\",\"event\":\"payment.captured\",\"payload\":{\"payment\":{\"entity\":{\"acquirer_data\":{\"rrn\":\"131636045551\"},\"amount\":200,\"amount_refunded\":0,\"amount_transferred\":0,\"bank\":null,\"base_amount\":200,\"captured\":true,\"card_id\":null,\"contact\":\"+919398907446\",\"created_at\":1792568397,\"currency\":\"INR\",\"description\":\"Payment to Uncle test\",\"email\":\"basireddykarthikk551@gmail.com\",\"entity\":\"payment\",\"error_code\":null,\"error_description\":null,\"error_reason\":null,\"error_source\":null,\"error_step\":null,\"fee\":0,\"id\":\"pay_TqTl6jhoT9kkF1\",\"international\":false,\"invoice_id\":null,\"late_authorized\":false,\"method\":\"upi\",\"notes\":{\"customer_code\":\"CI009988887\",\"payer_contact\":\"\",\"payer_name\":\"Uncle test\",\"yeedipay_reference\":\"RZP-CI009988887-47DF0B54C6FA\"},\"order_id\":\"order_TqTl1GVQpXmJeU\",\"provider\":null,\"refund_status\":null,\"reward\":null,\"status\":\"captured\",\"tax\":0,\"upi\":{\"flow\":\"intent\",\"payer_account_type\":\"bank_account\",\"vpa\":\"basireddykarthik551-1@okhdfcbank\"},\"vpa\":\"basireddykarthik551-1@okhdfcbank\",\"wallet\":null}}}}', '2026-10-21 07:40:13'),
(9, 'sig_81bca293543a0ab2703629a681823ced6787df83deff4d38', 'order.paid', 'order_TqTl1GVQpXmJeU', 'pay_TqTl6jhoT9kkF1', 1, 200, 'INR', 1, 'Already paid (idempotent)', '{\"account_id\":\"acc_TnNhPukwTeeNzX\",\"contains\":[\"payment\",\"order\"],\"created_at\":1792568414,\"entity\":\"event\",\"event\":\"order.paid\",\"payload\":{\"order\":{\"entity\":{\"amount\":200,\"amount_due\":0,\"amount_paid\":200,\"attempts\":1,\"created_at\":1792568392,\"currency\":\"INR\",\"entity\":\"order\",\"id\":\"order_TqTl1GVQpXmJeU\",\"notes\":{\"customer_code\":\"CI009988887\",\"payer_contact\":\"\",\"payer_name\":\"Uncle test\",\"yeedipay_reference\":\"RZP-CI009988887-47DF0B54C6FA\"},\"offer_id\":null,\"receipt\":\"RZP-CI009988887-47DF0B54C6FA\",\"status\":\"paid\"}},\"payment\":{\"entity\":{\"acquirer_data\":{\"rrn\":\"131636045551\"},\"amount\":200,\"amount_captured\":null,\"amount_refunded\":0,\"amount_transferred\":0,\"authorized_at\":1792568413,\"auto_captured\":true,\"bank\":null,\"base_amount\":200,\"captured\":true,\"captured_at\":1792568413,\"card_id\":null,\"contact\":\"+919398907446\",\"created_at\":1792568397,\"currency\":\"INR\",\"description\":\"Payment to Uncle test\",\"email\":\"basireddykarthikk551@gmail.com\",\"entity\":\"payment\",\"error_code\":null,\"error_description\":null,\"error_reason\":null,\"error_source\":null,\"error_step\":null,\"fee\":0,\"id\":\"pay_TqTl6jhoT9kkF1\",\"international\":false,\"invoice_id\":null,\"late_authorized\":false,\"method\":\"upi\",\"notes\":{\"customer_code\":\"CI009988887\",\"payer_contact\":\"\",\"payer_name\":\"Uncle test\",\"yeedipay_reference\":\"RZP-CI009988887-47DF0B54C6FA\"},\"order_id\":\"order_TqTl1GVQpXmJeU\",\"provider\":null,\"refund_status\":null,\"reward\":null,\"status\":\"captured\",\"tax\":0,\"upi\":{\"flow\":\"intent\",\"payer_account_type\":\"bank_account\",\"vpa\":\"basireddykarthik551-1@okhdfcbank\"},\"vpa\":\"basireddykarthik551-1@okhdfcbank\",\"wallet\":null}}}}', '2026-10-21 07:40:14'),
(10, 'sig_40dc25763c4c913f599d2d0e81d712884ac0991bec42d6a2', 'payment.authorized', 'order_TqTp3i7AdSARJU', 'pay_TqTp9UJ1gRDT9Q', 1, 100, 'INR', 1, 'Authorized, awaiting capture', '{\"account_id\":\"acc_TnNhPukwTeeNzX\",\"contains\":[\"payment\"],\"created_at\":1792568687,\"entity\":\"event\",\"event\":\"payment.authorized\",\"payload\":{\"payment\":{\"entity\":{\"acquirer_data\":{\"rrn\":\"006096964278\"},\"amount\":100,\"amount_refunded\":0,\"amount_transferred\":0,\"bank\":null,\"captured\":false,\"card_id\":null,\"contact\":\"+919398907446\",\"created_at\":1792568627,\"currency\":\"INR\",\"description\":\"Payment to Super Chefs\",\"email\":\"basireddykarthikk551@gmail.com\",\"entity\":\"payment\",\"error_code\":null,\"error_description\":null,\"error_reason\":null,\"error_source\":null,\"error_step\":null,\"fee\":null,\"id\":\"pay_TqTp9UJ1gRDT9Q\",\"international\":false,\"invoice_id\":null,\"late_authorized\":false,\"method\":\"upi\",\"notes\":{\"customer_code\":\"CUST0010\",\"payer_contact\":\"\",\"payer_name\":\"Super Chefs\",\"yeedipay_reference\":\"RZP-CUST0010-0FCCCB34CF5E\"},\"order_id\":\"order_TqTp3i7AdSARJU\",\"provider\":null,\"refund_status\":null,\"reward\":null,\"status\":\"authorized\",\"tax\":null,\"upi\":{\"flow\":\"intent\",\"payer_account_type\":\"bank_account\",\"vpa\":\"9866337106-1@nyes\"},\"vpa\":\"9866337106-1@nyes\",\"wallet\":null}}}}', '2026-10-21 07:44:47'),
(11, 'sig_55249cc984977841b869839c87c34ffbd55a2d2798c4352a', 'payment.captured', 'order_TqTp3i7AdSARJU', 'pay_TqTp9UJ1gRDT9Q', 1, 100, 'INR', 1, 'Verified capture', '{\"account_id\":\"acc_TnNhPukwTeeNzX\",\"contains\":[\"payment\"],\"created_at\":1792568687,\"entity\":\"event\",\"event\":\"payment.captured\",\"payload\":{\"payment\":{\"entity\":{\"acquirer_data\":{\"rrn\":\"006096964278\"},\"amount\":100,\"amount_refunded\":0,\"amount_transferred\":0,\"bank\":null,\"base_amount\":100,\"captured\":true,\"card_id\":null,\"contact\":\"+919398907446\",\"created_at\":1792568627,\"currency\":\"INR\",\"description\":\"Payment to Super Chefs\",\"email\":\"basireddykarthikk551@gmail.com\",\"entity\":\"payment\",\"error_code\":null,\"error_description\":null,\"error_reason\":null,\"error_source\":null,\"error_step\":null,\"fee\":0,\"id\":\"pay_TqTp9UJ1gRDT9Q\",\"international\":false,\"invoice_id\":null,\"late_authorized\":false,\"method\":\"upi\",\"notes\":{\"customer_code\":\"CUST0010\",\"payer_contact\":\"\",\"payer_name\":\"Super Chefs\",\"yeedipay_reference\":\"RZP-CUST0010-0FCCCB34CF5E\"},\"order_id\":\"order_TqTp3i7AdSARJU\",\"provider\":null,\"refund_status\":null,\"reward\":null,\"status\":\"captured\",\"tax\":0,\"upi\":{\"flow\":\"intent\",\"payer_account_type\":\"bank_account\",\"vpa\":\"9866337106-1@nyes\"},\"vpa\":\"9866337106-1@nyes\",\"wallet\":null}}}}', '2026-10-21 07:44:47'),
(12, 'sig_52a5728c33d1f0b1d39ea27ab02f1c748a59db8d6744b0a4', 'order.paid', 'order_TqTp3i7AdSARJU', 'pay_TqTp9UJ1gRDT9Q', 1, 100, 'INR', 1, 'Already paid (idempotent)', '{\"account_id\":\"acc_TnNhPukwTeeNzX\",\"contains\":[\"payment\",\"order\"],\"created_at\":1792568688,\"entity\":\"event\",\"event\":\"order.paid\",\"payload\":{\"order\":{\"entity\":{\"amount\":100,\"amount_due\":0,\"amount_paid\":100,\"attempts\":1,\"created_at\":1792568622,\"currency\":\"INR\",\"entity\":\"order\",\"id\":\"order_TqTp3i7AdSARJU\",\"notes\":{\"customer_code\":\"CUST0010\",\"payer_contact\":\"\",\"payer_name\":\"Super Chefs\",\"yeedipay_reference\":\"RZP-CUST0010-0FCCCB34CF5E\"},\"offer_id\":null,\"receipt\":\"RZP-CUST0010-0FCCCB34CF5E\",\"status\":\"paid\"}},\"payment\":{\"entity\":{\"acquirer_data\":{\"rrn\":\"006096964278\"},\"amount\":100,\"amount_captured\":null,\"amount_refunded\":0,\"amount_transferred\":0,\"authorized_at\":1792568686,\"auto_captured\":true,\"bank\":null,\"base_amount\":100,\"captured\":true,\"captured_at\":1792568686,\"card_id\":null,\"contact\":\"+919398907446\",\"created_at\":1792568627,\"currency\":\"INR\",\"description\":\"Payment to Super Chefs\",\"email\":\"basireddykarthikk551@gmail.com\",\"entity\":\"payment\",\"error_code\":null,\"error_description\":null,\"error_reason\":null,\"error_source\":null,\"error_step\":null,\"fee\":0,\"id\":\"pay_TqTp9UJ1gRDT9Q\",\"international\":false,\"invoice_id\":null,\"late_authorized\":false,\"method\":\"upi\",\"notes\":{\"customer_code\":\"CUST0010\",\"payer_contact\":\"\",\"payer_name\":\"Super Chefs\",\"yeedipay_reference\":\"RZP-CUST0010-0FCCCB34CF5E\"},\"order_id\":\"order_TqTp3i7AdSARJU\",\"provider\":null,\"refund_status\":null,\"reward\":null,\"status\":\"captured\",\"tax\":0,\"upi\":{\"flow\":\"intent\",\"payer_account_type\":\"bank_account\",\"vpa\":\"9866337106-1@nyes\"},\"vpa\":\"9866337106-1@nyes\",\"wallet\":null}}}}', '2026-10-21 07:44:48'),
(13, 'sig_815f7e77414245a5a1e9e027e9d4ad6330904df37adf93e4', 'payment.captured', 'order_TqU9OuzPzOuUjc', 'pay_TqU9UvZdQTXZ8Z', 1, 100, 'INR', 1, 'Verified capture', '{\"account_id\":\"acc_TnNhPukwTeeNzX\",\"contains\":[\"payment\"],\"created_at\":1792569802,\"entity\":\"event\",\"event\":\"payment.captured\",\"payload\":{\"payment\":{\"entity\":{\"acquirer_data\":{\"rrn\":\"629483238295\"},\"amount\":100,\"amount_refunded\":0,\"amount_transferred\":0,\"bank\":null,\"base_amount\":100,\"captured\":true,\"card_id\":null,\"contact\":\"+919398907446\",\"created_at\":1792569783,\"currency\":\"INR\",\"description\":\"Payment to Super Chefs\",\"email\":\"basireddykarthikk551@gmail.com\",\"entity\":\"payment\",\"error_code\":null,\"error_description\":null,\"error_reason\":null,\"error_source\":null,\"error_step\":null,\"fee\":0,\"id\":\"pay_TqU9UvZdQTXZ8Z\",\"international\":false,\"invoice_id\":null,\"late_authorized\":false,\"method\":\"upi\",\"notes\":{\"customer_code\":\"CUST0010\",\"payer_contact\":\"\",\"payer_name\":\"Super Chefs\",\"yeedipay_reference\":\"RZP-CUST0010-558CB83B757C\"},\"order_id\":\"order_TqU9OuzPzOuUjc\",\"provider\":null,\"refund_status\":null,\"reward\":null,\"status\":\"captured\",\"tax\":0,\"upi\":{\"flow\":\"intent\",\"payer_account_type\":\"bank_account\",\"vpa\":\"basireddykarthik551@okicici\"},\"vpa\":\"basireddykarthik551@okicici\",\"wallet\":null}}}}', '2026-10-21 08:03:22'),
(14, 'sig_f48a12b097d4abf8f73ee6761b896bfa6eb2c15cda63cf14', 'order.paid', 'order_TqU9OuzPzOuUjc', 'pay_TqU9UvZdQTXZ8Z', 1, 100, 'INR', 1, 'Already paid (idempotent)', '{\"account_id\":\"acc_TnNhPukwTeeNzX\",\"contains\":[\"payment\",\"order\"],\"created_at\":1792569802,\"entity\":\"event\",\"event\":\"order.paid\",\"payload\":{\"order\":{\"entity\":{\"amount\":100,\"amount_due\":0,\"amount_paid\":100,\"attempts\":1,\"created_at\":1792569777,\"currency\":\"INR\",\"entity\":\"order\",\"id\":\"order_TqU9OuzPzOuUjc\",\"notes\":{\"customer_code\":\"CUST0010\",\"payer_contact\":\"\",\"payer_name\":\"Super Chefs\",\"yeedipay_reference\":\"RZP-CUST0010-558CB83B757C\"},\"offer_id\":null,\"receipt\":\"RZP-CUST0010-558CB83B757C\",\"status\":\"paid\"}},\"payment\":{\"entity\":{\"acquirer_data\":{\"rrn\":\"629483238295\"},\"amount\":100,\"amount_captured\":null,\"amount_refunded\":0,\"amount_transferred\":0,\"authorized_at\":1792569801,\"auto_captured\":true,\"bank\":null,\"base_amount\":100,\"captured\":true,\"captured_at\":1792569801,\"card_id\":null,\"contact\":\"+919398907446\",\"created_at\":1792569783,\"currency\":\"INR\",\"description\":\"Payment to Super Chefs\",\"email\":\"basireddykarthikk551@gmail.com\",\"entity\":\"payment\",\"error_code\":null,\"error_description\":null,\"error_reason\":null,\"error_source\":null,\"error_step\":null,\"fee\":0,\"id\":\"pay_TqU9UvZdQTXZ8Z\",\"international\":false,\"invoice_id\":null,\"late_authorized\":false,\"method\":\"upi\",\"notes\":{\"customer_code\":\"CUST0010\",\"payer_contact\":\"\",\"payer_name\":\"Super Chefs\",\"yeedipay_reference\":\"RZP-CUST0010-558CB83B757C\"},\"order_id\":\"order_TqU9OuzPzOuUjc\",\"provider\":null,\"refund_status\":null,\"reward\":null,\"status\":\"captured\",\"tax\":0,\"upi\":{\"flow\":\"intent\",\"payer_account_type\":\"bank_account\",\"vpa\":\"basireddykarthik551@okicici\"},\"vpa\":\"basireddykarthik551@okicici\",\"wallet\":null}}}}', '2026-10-21 08:03:22'),
(15, 'sig_e70491d4a2474ee54373d54df8828ef505e9393e2b361f00', 'payment.authorized', 'order_TqU9OuzPzOuUjc', 'pay_TqU9UvZdQTXZ8Z', 1, 100, 'INR', 1, 'Already paid (idempotent)', '{\"account_id\":\"acc_TnNhPukwTeeNzX\",\"contains\":[\"payment\"],\"created_at\":1792569802,\"entity\":\"event\",\"event\":\"payment.authorized\",\"payload\":{\"payment\":{\"entity\":{\"acquirer_data\":{\"rrn\":\"629483238295\"},\"amount\":100,\"amount_refunded\":0,\"amount_transferred\":0,\"bank\":null,\"captured\":false,\"card_id\":null,\"contact\":\"+919398907446\",\"created_at\":1792569783,\"currency\":\"INR\",\"description\":\"Payment to Super Chefs\",\"email\":\"basireddykarthikk551@gmail.com\",\"entity\":\"payment\",\"error_code\":null,\"error_description\":null,\"error_reason\":null,\"error_source\":null,\"error_step\":null,\"fee\":null,\"id\":\"pay_TqU9UvZdQTXZ8Z\",\"international\":false,\"invoice_id\":null,\"late_authorized\":false,\"method\":\"upi\",\"notes\":{\"customer_code\":\"CUST0010\",\"payer_contact\":\"\",\"payer_name\":\"Super Chefs\",\"yeedipay_reference\":\"RZP-CUST0010-558CB83B757C\"},\"order_id\":\"order_TqU9OuzPzOuUjc\",\"provider\":null,\"refund_status\":null,\"reward\":null,\"status\":\"authorized\",\"tax\":null,\"upi\":{\"flow\":\"intent\",\"payer_account_type\":\"bank_account\",\"vpa\":\"basireddykarthik551@okicici\"},\"vpa\":\"basireddykarthik551@okicici\",\"wallet\":null}}}}', '2026-10-21 08:03:23'),
(16, 'sig_0662c926f7e22dfb30cba029a2ce49d28cd2885dd44998fa', 'payment.captured', 'order_TqUFxv9jJNKlCg', 'pay_TqUG6mV408VlNQ', 1, 100, 'INR', 1, 'Verified capture', '{\"account_id\":\"acc_TnNhPukwTeeNzX\",\"contains\":[\"payment\"],\"created_at\":1792570168,\"entity\":\"event\",\"event\":\"payment.captured\",\"payload\":{\"payment\":{\"entity\":{\"acquirer_data\":{\"rrn\":\"629409738467\"},\"amount\":100,\"amount_refunded\":0,\"amount_transferred\":0,\"bank\":null,\"base_amount\":100,\"captured\":true,\"card_id\":null,\"contact\":\"+919398907446\",\"created_at\":1792570158,\"currency\":\"INR\",\"description\":\"Payment to Uncle test\",\"email\":\"basireddykarthikk551@gmail.com\",\"entity\":\"payment\",\"error_code\":null,\"error_description\":null,\"error_reason\":null,\"error_source\":null,\"error_step\":null,\"fee\":0,\"id\":\"pay_TqUG6mV408VlNQ\",\"international\":false,\"invoice_id\":null,\"late_authorized\":false,\"method\":\"upi\",\"notes\":{\"customer_code\":\"CI009988887\",\"payer_contact\":\"\",\"payer_name\":\"Uncle test\",\"yeedipay_reference\":\"RZP-CI009988887-289C5F67B870\"},\"order_id\":\"order_TqUFxv9jJNKlCg\",\"provider\":null,\"refund_status\":null,\"reward\":null,\"status\":\"captured\",\"tax\":0,\"upi\":{\"flow\":\"intent\",\"payer_account_type\":\"bank_account\",\"vpa\":\"basireddykarthik551@okicici\"},\"vpa\":\"basireddykarthik551@okicici\",\"wallet\":null}}}}', '2026-10-21 08:09:28'),
(17, 'sig_c0df30239eb0de3ffe96916ed8c95bf52ce20fac5d8d16c2', 'payment.authorized', 'order_TqUFxv9jJNKlCg', 'pay_TqUG6mV408VlNQ', 1, 100, 'INR', 1, 'Already paid (idempotent)', '{\"account_id\":\"acc_TnNhPukwTeeNzX\",\"contains\":[\"payment\"],\"created_at\":1792570168,\"entity\":\"event\",\"event\":\"payment.authorized\",\"payload\":{\"payment\":{\"entity\":{\"acquirer_data\":{\"rrn\":\"629409738467\"},\"amount\":100,\"amount_refunded\":0,\"amount_transferred\":0,\"bank\":null,\"captured\":false,\"card_id\":null,\"contact\":\"+919398907446\",\"created_at\":1792570158,\"currency\":\"INR\",\"description\":\"Payment to Uncle test\",\"email\":\"basireddykarthikk551@gmail.com\",\"entity\":\"payment\",\"error_code\":null,\"error_description\":null,\"error_reason\":null,\"error_source\":null,\"error_step\":null,\"fee\":null,\"id\":\"pay_TqUG6mV408VlNQ\",\"international\":false,\"invoice_id\":null,\"late_authorized\":false,\"method\":\"upi\",\"notes\":{\"customer_code\":\"CI009988887\",\"payer_contact\":\"\",\"payer_name\":\"Uncle test\",\"yeedipay_reference\":\"RZP-CI009988887-289C5F67B870\"},\"order_id\":\"order_TqUFxv9jJNKlCg\",\"provider\":null,\"refund_status\":null,\"reward\":null,\"status\":\"authorized\",\"tax\":null,\"upi\":{\"flow\":\"intent\",\"payer_account_type\":\"bank_account\",\"vpa\":\"basireddykarthik551@okicici\"},\"vpa\":\"basireddykarthik551@okicici\",\"wallet\":null}}}}', '2026-10-21 08:09:28'),
(18, 'sig_f6d99216e81f658b92f4702bd7d7d781208e1db8d3ee11b9', 'order.paid', 'order_TqUFxv9jJNKlCg', 'pay_TqUG6mV408VlNQ', 1, 100, 'INR', 1, 'Already paid (idempotent)', '{\"account_id\":\"acc_TnNhPukwTeeNzX\",\"contains\":[\"payment\",\"order\"],\"created_at\":1792570169,\"entity\":\"event\",\"event\":\"order.paid\",\"payload\":{\"order\":{\"entity\":{\"amount\":100,\"amount_due\":0,\"amount_paid\":100,\"attempts\":1,\"created_at\":1792570150,\"currency\":\"INR\",\"entity\":\"order\",\"id\":\"order_TqUFxv9jJNKlCg\",\"notes\":{\"customer_code\":\"CI009988887\",\"payer_contact\":\"\",\"payer_name\":\"Uncle test\",\"yeedipay_reference\":\"RZP-CI009988887-289C5F67B870\"},\"offer_id\":null,\"receipt\":\"RZP-CI009988887-289C5F67B870\",\"status\":\"paid\"}},\"payment\":{\"entity\":{\"acquirer_data\":{\"rrn\":\"629409738467\"},\"amount\":100,\"amount_captured\":null,\"amount_refunded\":0,\"amount_transferred\":0,\"authorized_at\":1792570168,\"auto_captured\":true,\"bank\":null,\"base_amount\":100,\"captured\":true,\"captured_at\":1792570168,\"card_id\":null,\"contact\":\"+919398907446\",\"created_at\":1792570158,\"currency\":\"INR\",\"description\":\"Payment to Uncle test\",\"email\":\"basireddykarthikk551@gmail.com\",\"entity\":\"payment\",\"error_code\":null,\"error_description\":null,\"error_reason\":null,\"error_source\":null,\"error_step\":null,\"fee\":0,\"id\":\"pay_TqUG6mV408VlNQ\",\"international\":false,\"invoice_id\":null,\"late_authorized\":false,\"method\":\"upi\",\"notes\":{\"customer_code\":\"CI009988887\",\"payer_contact\":\"\",\"payer_name\":\"Uncle test\",\"yeedipay_reference\":\"RZP-CI009988887-289C5F67B870\"},\"order_id\":\"order_TqUFxv9jJNKlCg\",\"provider\":null,\"refund_status\":null,\"reward\":null,\"status\":\"captured\",\"tax\":0,\"upi\":{\"flow\":\"intent\",\"payer_account_type\":\"bank_account\",\"vpa\":\"basireddykarthik551@okicici\"},\"vpa\":\"basireddykarthik551@okicici\",\"wallet\":null}}}}', '2026-10-21 08:09:29'),
(19, 'sig_f44274ba85010af09424a10d7148aecd2c6a9ad3b899d080', 'payment.captured', 'order_TqUHqta6NmBxyn', 'pay_TqUI0xD8EA8AiK', 1, 10000, 'INR', 1, 'Verified capture', '{\"account_id\":\"acc_TnNhPukwTeeNzX\",\"contains\":[\"payment\"],\"created_at\":1792570276,\"entity\":\"event\",\"event\":\"payment.captured\",\"payload\":{\"payment\":{\"entity\":{\"acquirer_data\":{\"rrn\":\"058444104537\"},\"amount\":10000,\"amount_refunded\":0,\"amount_transferred\":0,\"bank\":null,\"base_amount\":10000,\"captured\":true,\"card_id\":null,\"contact\":\"+917672006760\",\"created_at\":1792570267,\"currency\":\"INR\",\"description\":\"Payment to Super Chefs\",\"email\":\"kujuduagro@gmail.com\",\"entity\":\"payment\",\"error_code\":null,\"error_description\":null,\"error_reason\":null,\"error_source\":null,\"error_step\":null,\"fee\":0,\"id\":\"pay_TqUI0xD8EA8AiK\",\"international\":false,\"invoice_id\":null,\"late_authorized\":false,\"method\":\"upi\",\"notes\":{\"customer_code\":\"CUST0010\",\"payer_contact\":\"\",\"payer_name\":\"Super Chefs\",\"yeedipay_reference\":\"RZP-CUST0010-CF6B0284F839\"},\"order_id\":\"order_TqUHqta6NmBxyn\",\"provider\":null,\"refund_status\":null,\"reward\":null,\"status\":\"captured\",\"tax\":0,\"upi\":{\"flow\":\"intent\",\"payer_account_type\":\"bank_account\",\"vpa\":\"7672006760@ybl\"},\"vpa\":\"7672006760@ybl\",\"wallet\":null}}}}', '2026-10-21 08:11:16'),
(20, 'sig_15626bd28f99f4af9c1c09899bfdc1f8850bd913643554c7', 'payment.authorized', 'order_TqUHqta6NmBxyn', 'pay_TqUI0xD8EA8AiK', 1, 10000, 'INR', 1, 'Already paid (idempotent)', '{\"account_id\":\"acc_TnNhPukwTeeNzX\",\"contains\":[\"payment\"],\"created_at\":1792570276,\"entity\":\"event\",\"event\":\"payment.authorized\",\"payload\":{\"payment\":{\"entity\":{\"acquirer_data\":{\"rrn\":\"058444104537\"},\"amount\":10000,\"amount_refunded\":0,\"amount_transferred\":0,\"bank\":null,\"captured\":false,\"card_id\":null,\"contact\":\"+917672006760\",\"created_at\":1792570267,\"currency\":\"INR\",\"description\":\"Payment to Super Chefs\",\"email\":\"kujuduagro@gmail.com\",\"entity\":\"payment\",\"error_code\":null,\"error_description\":null,\"error_reason\":null,\"error_source\":null,\"error_step\":null,\"fee\":null,\"id\":\"pay_TqUI0xD8EA8AiK\",\"international\":false,\"invoice_id\":null,\"late_authorized\":false,\"method\":\"upi\",\"notes\":{\"customer_code\":\"CUST0010\",\"payer_contact\":\"\",\"payer_name\":\"Super Chefs\",\"yeedipay_reference\":\"RZP-CUST0010-CF6B0284F839\"},\"order_id\":\"order_TqUHqta6NmBxyn\",\"provider\":null,\"refund_status\":null,\"reward\":null,\"status\":\"authorized\",\"tax\":null,\"upi\":{\"flow\":\"intent\",\"payer_account_type\":\"bank_account\",\"vpa\":\"7672006760@ybl\"},\"vpa\":\"7672006760@ybl\",\"wallet\":null}}}}', '2026-10-21 08:11:16'),
(21, 'sig_a843243a31581662b0878e95203fced007f6cb879ee17f27', 'order.paid', 'order_TqUHqta6NmBxyn', 'pay_TqUI0xD8EA8AiK', 1, 10000, 'INR', 1, 'Already paid (idempotent)', '{\"account_id\":\"acc_TnNhPukwTeeNzX\",\"contains\":[\"payment\",\"order\"],\"created_at\":1792570277,\"entity\":\"event\",\"event\":\"order.paid\",\"payload\":{\"order\":{\"entity\":{\"amount\":10000,\"amount_due\":0,\"amount_paid\":10000,\"attempts\":1,\"created_at\":1792570257,\"currency\":\"INR\",\"entity\":\"order\",\"id\":\"order_TqUHqta6NmBxyn\",\"notes\":{\"customer_code\":\"CUST0010\",\"payer_contact\":\"\",\"payer_name\":\"Super Chefs\",\"yeedipay_reference\":\"RZP-CUST0010-CF6B0284F839\"},\"offer_id\":null,\"receipt\":\"RZP-CUST0010-CF6B0284F839\",\"status\":\"paid\"}},\"payment\":{\"entity\":{\"acquirer_data\":{\"rrn\":\"058444104537\"},\"amount\":10000,\"amount_captured\":null,\"amount_refunded\":0,\"amount_transferred\":0,\"authorized_at\":1792570275,\"auto_captured\":true,\"bank\":null,\"base_amount\":10000,\"captured\":true,\"captured_at\":1792570275,\"card_id\":null,\"contact\":\"+917672006760\",\"created_at\":1792570267,\"currency\":\"INR\",\"description\":\"Payment to Super Chefs\",\"email\":\"kujuduagro@gmail.com\",\"entity\":\"payment\",\"error_code\":null,\"error_description\":null,\"error_reason\":null,\"error_source\":null,\"error_step\":null,\"fee\":0,\"id\":\"pay_TqUI0xD8EA8AiK\",\"international\":false,\"invoice_id\":null,\"late_authorized\":false,\"method\":\"upi\",\"notes\":{\"customer_code\":\"CUST0010\",\"payer_contact\":\"\",\"payer_name\":\"Super Chefs\",\"yeedipay_reference\":\"RZP-CUST0010-CF6B0284F839\"},\"order_id\":\"order_TqUHqta6NmBxyn\",\"provider\":null,\"refund_status\":null,\"reward\":null,\"status\":\"captured\",\"tax\":0,\"upi\":{\"flow\":\"intent\",\"payer_account_type\":\"bank_account\",\"vpa\":\"7672006760@ybl\"},\"vpa\":\"7672006760@ybl\",\"wallet\":null}}}}', '2026-10-21 08:11:17'),
(22, 'sig_888cf8e55916bf020726eeee0de7222f0df14f28f6c1db9e', 'payment.captured', 'order_TqUIAsLKizlhgX', 'pay_TqUIPCmsCZRfc4', 1, 100, 'INR', 1, 'Verified capture', '{\"account_id\":\"acc_TnNhPukwTeeNzX\",\"contains\":[\"payment\"],\"created_at\":1792570312,\"entity\":\"event\",\"event\":\"payment.captured\",\"payload\":{\"payment\":{\"entity\":{\"acquirer_data\":{\"rrn\":\"629413114835\"},\"amount\":100,\"amount_refunded\":0,\"amount_transferred\":0,\"bank\":null,\"base_amount\":100,\"captured\":true,\"card_id\":null,\"contact\":\"+919398907446\",\"created_at\":1792570289,\"currency\":\"INR\",\"description\":\"Payment to Super Chefs\",\"email\":\"basireddykarthik551@gmail.com\",\"entity\":\"payment\",\"error_code\":null,\"error_description\":null,\"error_reason\":null,\"error_source\":null,\"error_step\":null,\"fee\":0,\"id\":\"pay_TqUIPCmsCZRfc4\",\"international\":false,\"invoice_id\":null,\"late_authorized\":false,\"method\":\"upi\",\"notes\":{\"customer_code\":\"CUST0010\",\"payer_contact\":\"\",\"payer_name\":\"Super Chefs\",\"yeedipay_reference\":\"RZP-CUST0010-165C2240B993\"},\"order_id\":\"order_TqUIAsLKizlhgX\",\"provider\":null,\"refund_status\":null,\"reward\":null,\"status\":\"captured\",\"tax\":0,\"upi\":{\"flow\":\"collect\",\"payer_account_type\":\"bank_account\",\"vpa\":\"basireddykarthik551-1@okhdfcbank\"},\"vpa\":\"basireddykarthik551-1@okhdfcbank\",\"wallet\":null}}}}', '2026-10-21 08:11:52'),
(23, 'sig_36f9395552737e81c2f723b2b2f9d90228ec8a989f280fc5', 'payment.authorized', 'order_TqUIAsLKizlhgX', 'pay_TqUIPCmsCZRfc4', 1, 100, 'INR', 1, 'Already paid (idempotent)', '{\"account_id\":\"acc_TnNhPukwTeeNzX\",\"contains\":[\"payment\"],\"created_at\":1792570312,\"entity\":\"event\",\"event\":\"payment.authorized\",\"payload\":{\"payment\":{\"entity\":{\"acquirer_data\":{\"rrn\":\"629413114835\"},\"amount\":100,\"amount_refunded\":0,\"amount_transferred\":0,\"bank\":null,\"captured\":false,\"card_id\":null,\"contact\":\"+919398907446\",\"created_at\":1792570289,\"currency\":\"INR\",\"description\":\"Payment to Super Chefs\",\"email\":\"basireddykarthik551@gmail.com\",\"entity\":\"payment\",\"error_code\":null,\"error_description\":null,\"error_reason\":null,\"error_source\":null,\"error_step\":null,\"fee\":null,\"id\":\"pay_TqUIPCmsCZRfc4\",\"international\":false,\"invoice_id\":null,\"late_authorized\":false,\"method\":\"upi\",\"notes\":{\"customer_code\":\"CUST0010\",\"payer_contact\":\"\",\"payer_name\":\"Super Chefs\",\"yeedipay_reference\":\"RZP-CUST0010-165C2240B993\"},\"order_id\":\"order_TqUIAsLKizlhgX\",\"provider\":null,\"refund_status\":null,\"reward\":null,\"status\":\"authorized\",\"tax\":null,\"upi\":{\"flow\":\"collect\",\"payer_account_type\":\"bank_account\",\"vpa\":\"basireddykarthik551-1@okhdfcbank\"},\"vpa\":\"basireddykarthik551-1@okhdfcbank\",\"wallet\":null}}}}', '2026-10-21 08:11:52'),
(24, 'sig_2043e2eaedb26b54229e0e8826aca7b38f9394adac84b627', 'order.paid', 'order_TqUIAsLKizlhgX', 'pay_TqUIPCmsCZRfc4', 1, 100, 'INR', 1, 'Already paid (idempotent)', '{\"account_id\":\"acc_TnNhPukwTeeNzX\",\"contains\":[\"payment\",\"order\"],\"created_at\":1792570312,\"entity\":\"event\",\"event\":\"order.paid\",\"payload\":{\"order\":{\"entity\":{\"amount\":100,\"amount_due\":0,\"amount_paid\":100,\"attempts\":1,\"created_at\":1792570276,\"currency\":\"INR\",\"entity\":\"order\",\"id\":\"order_TqUIAsLKizlhgX\",\"notes\":{\"customer_code\":\"CUST0010\",\"payer_contact\":\"\",\"payer_name\":\"Super Chefs\",\"yeedipay_reference\":\"RZP-CUST0010-165C2240B993\"},\"offer_id\":null,\"receipt\":\"RZP-CUST0010-165C2240B993\",\"status\":\"paid\"}},\"payment\":{\"entity\":{\"acquirer_data\":{\"rrn\":\"629413114835\"},\"amount\":100,\"amount_captured\":null,\"amount_refunded\":0,\"amount_transferred\":0,\"authorized_at\":1792570311,\"auto_captured\":true,\"bank\":null,\"base_amount\":100,\"captured\":true,\"captured_at\":1792570311,\"card_id\":null,\"contact\":\"+919398907446\",\"created_at\":1792570289,\"currency\":\"INR\",\"description\":\"Payment to Super Chefs\",\"email\":\"basireddykarthik551@gmail.com\",\"entity\":\"payment\",\"error_code\":null,\"error_description\":null,\"error_reason\":null,\"error_source\":null,\"error_step\":null,\"fee\":0,\"id\":\"pay_TqUIPCmsCZRfc4\",\"international\":false,\"invoice_id\":null,\"late_authorized\":false,\"method\":\"upi\",\"notes\":{\"customer_code\":\"CUST0010\",\"payer_contact\":\"\",\"payer_name\":\"Super Chefs\",\"yeedipay_reference\":\"RZP-CUST0010-165C2240B993\"},\"order_id\":\"order_TqUIAsLKizlhgX\",\"provider\":null,\"refund_status\":null,\"reward\":null,\"status\":\"captured\",\"tax\":0,\"upi\":{\"flow\":\"collect\",\"payer_account_type\":\"bank_account\",\"vpa\":\"basireddykarthik551-1@okhdfcbank\"},\"vpa\":\"basireddykarthik551-1@okhdfcbank\",\"wallet\":null}}}}', '2026-10-21 08:11:52'),
(25, 'sig_38495d6ede1e4c538245bba2843918ad639f58dd8ae6aad0', 'payment.captured', 'order_TqUVR8kPHdY0p7', 'pay_TqUVY3eYMNwGfn', 1, 1000, 'INR', 1, 'Verified capture', '{\"account_id\":\"acc_TnNhPukwTeeNzX\",\"contains\":[\"payment\"],\"created_at\":1792571043,\"entity\":\"event\",\"event\":\"payment.captured\",\"payload\":{\"payment\":{\"entity\":{\"acquirer_data\":{\"rrn\":\"294970286353\"},\"amount\":1000,\"amount_refunded\":0,\"amount_transferred\":0,\"bank\":null,\"base_amount\":1000,\"captured\":true,\"card_id\":null,\"contact\":\"+917672006760\",\"created_at\":1792571035,\"currency\":\"INR\",\"description\":\"Payment to Super Chefs\",\"email\":\"kujuduagro@gmail.com\",\"entity\":\"payment\",\"error_code\":null,\"error_description\":null,\"error_reason\":null,\"error_source\":null,\"error_step\":null,\"fee\":0,\"id\":\"pay_TqUVY3eYMNwGfn\",\"international\":false,\"invoice_id\":null,\"late_authorized\":false,\"method\":\"upi\",\"notes\":{\"customer_code\":\"CUST0010\",\"payer_contact\":\"\",\"payer_name\":\"Super Chefs\",\"yeedipay_reference\":\"RZP-CUST0010-F451AB13F6E4\"},\"order_id\":\"order_TqUVR8kPHdY0p7\",\"provider\":null,\"refund_status\":null,\"reward\":null,\"status\":\"captured\",\"tax\":0,\"upi\":{\"flow\":\"intent\",\"payer_account_type\":\"bank_account\",\"vpa\":\"7672006760@axl\"},\"vpa\":\"7672006760@axl\",\"wallet\":null}}}}', '2026-10-21 08:24:03'),
(26, 'sig_68fc073bd5ec196fdc362d0b51c6e3689e9509d64d08e987', 'payment.authorized', 'order_TqUVR8kPHdY0p7', 'pay_TqUVY3eYMNwGfn', 1, 1000, 'INR', 1, 'Already paid (idempotent)', '{\"account_id\":\"acc_TnNhPukwTeeNzX\",\"contains\":[\"payment\"],\"created_at\":1792571043,\"entity\":\"event\",\"event\":\"payment.authorized\",\"payload\":{\"payment\":{\"entity\":{\"acquirer_data\":{\"rrn\":\"294970286353\"},\"amount\":1000,\"amount_refunded\":0,\"amount_transferred\":0,\"bank\":null,\"captured\":false,\"card_id\":null,\"contact\":\"+917672006760\",\"created_at\":1792571035,\"currency\":\"INR\",\"description\":\"Payment to Super Chefs\",\"email\":\"kujuduagro@gmail.com\",\"entity\":\"payment\",\"error_code\":null,\"error_description\":null,\"error_reason\":null,\"error_source\":null,\"error_step\":null,\"fee\":null,\"id\":\"pay_TqUVY3eYMNwGfn\",\"international\":false,\"invoice_id\":null,\"late_authorized\":false,\"method\":\"upi\",\"notes\":{\"customer_code\":\"CUST0010\",\"payer_contact\":\"\",\"payer_name\":\"Super Chefs\",\"yeedipay_reference\":\"RZP-CUST0010-F451AB13F6E4\"},\"order_id\":\"order_TqUVR8kPHdY0p7\",\"provider\":null,\"refund_status\":null,\"reward\":null,\"status\":\"authorized\",\"tax\":null,\"upi\":{\"flow\":\"intent\",\"payer_account_type\":\"bank_account\",\"vpa\":\"7672006760@axl\"},\"vpa\":\"7672006760@axl\",\"wallet\":null}}}}', '2026-10-21 08:24:03'),
(27, 'sig_0113cf6454f78cafe0e4dddf7dae29955fd74cd3eef86ac3', 'order.paid', 'order_TqUVR8kPHdY0p7', 'pay_TqUVY3eYMNwGfn', 1, 1000, 'INR', 1, 'Already paid (idempotent)', '{\"account_id\":\"acc_TnNhPukwTeeNzX\",\"contains\":[\"payment\",\"order\"],\"created_at\":1792571044,\"entity\":\"event\",\"event\":\"order.paid\",\"payload\":{\"order\":{\"entity\":{\"amount\":1000,\"amount_due\":0,\"amount_paid\":1000,\"attempts\":1,\"created_at\":1792571029,\"currency\":\"INR\",\"entity\":\"order\",\"id\":\"order_TqUVR8kPHdY0p7\",\"notes\":{\"customer_code\":\"CUST0010\",\"payer_contact\":\"\",\"payer_name\":\"Super Chefs\",\"yeedipay_reference\":\"RZP-CUST0010-F451AB13F6E4\"},\"offer_id\":null,\"receipt\":\"RZP-CUST0010-F451AB13F6E4\",\"status\":\"paid\"}},\"payment\":{\"entity\":{\"acquirer_data\":{\"rrn\":\"294970286353\"},\"amount\":1000,\"amount_captured\":null,\"amount_refunded\":0,\"amount_transferred\":0,\"authorized_at\":1792571043,\"auto_captured\":true,\"bank\":null,\"base_amount\":1000,\"captured\":true,\"captured_at\":1792571043,\"card_id\":null,\"contact\":\"+917672006760\",\"created_at\":1792571035,\"currency\":\"INR\",\"description\":\"Payment to Super Chefs\",\"email\":\"kujuduagro@gmail.com\",\"entity\":\"payment\",\"error_code\":null,\"error_description\":null,\"error_reason\":null,\"error_source\":null,\"error_step\":null,\"fee\":0,\"id\":\"pay_TqUVY3eYMNwGfn\",\"international\":false,\"invoice_id\":null,\"late_authorized\":false,\"method\":\"upi\",\"notes\":{\"customer_code\":\"CUST0010\",\"payer_contact\":\"\",\"payer_name\":\"Super Chefs\",\"yeedipay_reference\":\"RZP-CUST0010-F451AB13F6E4\"},\"order_id\":\"order_TqUVR8kPHdY0p7\",\"provider\":null,\"refund_status\":null,\"reward\":null,\"status\":\"captured\",\"tax\":0,\"upi\":{\"flow\":\"intent\",\"payer_account_type\":\"bank_account\",\"vpa\":\"7672006760@axl\"},\"vpa\":\"7672006760@axl\",\"wallet\":null}}}}', '2026-10-21 08:24:04'),
(28, 'sig_54a63dcd7a5d08f8d955f61a20bca6cb6f3dfda508c755f2', 'payment.failed', 'order_TqUtXtmpWE4ZVO', 'pay_TqUtrxFo859FwN', 1, 10000, 'INR', 1, 'Payment failed', '{\"account_id\":\"acc_TnNhPukwTeeNzX\",\"contains\":[\"payment\"],\"created_at\":1792573118,\"entity\":\"event\",\"event\":\"payment.failed\",\"payload\":{\"payment\":{\"entity\":{\"acquirer_data\":{\"rrn\":null},\"amount\":10000,\"amount_refunded\":0,\"bank\":null,\"captured\":false,\"card_id\":null,\"contact\":\"+919989586563\",\"created_at\":1792572417,\"currency\":\"INR\",\"description\":\"Payment to Super Chefs\",\"email\":\"clint@gmail.com\",\"entity\":\"payment\",\"error_code\":\"BAD_REQUEST_ERROR\",\"error_description\":\"Payment was unsuccessful as you could not complete it in time.\",\"error_reason\":\"payment_timed_out\",\"error_source\":\"customer\",\"error_step\":\"payment_authentication\",\"fee\":null,\"id\":\"pay_TqUtrxFo859FwN\",\"international\":false,\"invoice_id\":null,\"late_authorized\":false,\"method\":\"upi\",\"notes\":{\"customer_code\":\"CUST0010\",\"payer_contact\":\"\",\"payer_name\":\"Super Chefs\",\"yeedipay_reference\":\"RZP-CUST0010-D8400DB96550\"},\"order_id\":\"order_TqUtXtmpWE4ZVO\",\"provider\":null,\"refund_status\":null,\"reward\":null,\"status\":\"failed\",\"tax\":null,\"upi\":{\"flow\":\"intent\",\"vpa\":null},\"vpa\":null,\"wallet\":null}}}}', '2026-10-21 08:58:39'),
(29, 'sig_bc7926239fd65c9950c144d313d5c613c900401967dd45e3', 'payment.authorized', 'order_TqZ0uITt1OgzBt', 'pay_TqZ1BpNL3hDTUu', 1, 100, 'INR', 1, 'Authorized, awaiting capture', '{\"account_id\":\"acc_TnNhPukwTeeNzX\",\"contains\":[\"payment\"],\"created_at\":1792586931,\"entity\":\"event\",\"event\":\"payment.authorized\",\"payload\":{\"payment\":{\"entity\":{\"acquirer_data\":{\"rrn\":\"131651734722\"},\"amount\":100,\"amount_refunded\":0,\"amount_transferred\":0,\"bank\":null,\"captured\":false,\"card_id\":null,\"contact\":\"+919398907446\",\"created_at\":1792586919,\"currency\":\"INR\",\"description\":\"Payment to uncle test 3\",\"email\":\"basireddykarthikk551@gmail.com\",\"entity\":\"payment\",\"error_code\":null,\"error_description\":null,\"error_reason\":null,\"error_source\":null,\"error_step\":null,\"fee\":null,\"id\":\"pay_TqZ1BpNL3hDTUu\",\"international\":false,\"invoice_id\":null,\"late_authorized\":false,\"method\":\"upi\",\"notes\":{\"customer_code\":\"CIS83489589845\",\"payer_contact\":\"\",\"payer_name\":\"uncle test 3\",\"yeedipay_reference\":\"RZP-CIS83489589845-57244797C1CE\"},\"order_id\":\"order_TqZ0uITt1OgzBt\",\"provider\":null,\"refund_status\":null,\"reward\":null,\"status\":\"authorized\",\"tax\":null,\"upi\":{\"flow\":\"intent\",\"payer_account_type\":\"bank_account\",\"vpa\":\"basireddykarthik551-1@okhdfcbank\"},\"vpa\":\"basireddykarthik551-1@okhdfcbank\",\"wallet\":null}}}}', '2026-10-21 12:48:51'),
(30, 'sig_28c3ab69e8863da3906bfaeeae11ffc822cb5f60f3528be9', 'payment.captured', 'order_TqZ0uITt1OgzBt', 'pay_TqZ1BpNL3hDTUu', 1, 100, 'INR', 1, 'Verified capture', '{\"account_id\":\"acc_TnNhPukwTeeNzX\",\"contains\":[\"payment\"],\"created_at\":1792586931,\"entity\":\"event\",\"event\":\"payment.captured\",\"payload\":{\"payment\":{\"entity\":{\"acquirer_data\":{\"rrn\":\"131651734722\"},\"amount\":100,\"amount_refunded\":0,\"amount_transferred\":0,\"bank\":null,\"base_amount\":100,\"captured\":true,\"card_id\":null,\"contact\":\"+919398907446\",\"created_at\":1792586919,\"currency\":\"INR\",\"description\":\"Payment to uncle test 3\",\"email\":\"basireddykarthikk551@gmail.com\",\"entity\":\"payment\",\"error_code\":null,\"error_description\":null,\"error_reason\":null,\"error_source\":null,\"error_step\":null,\"fee\":0,\"id\":\"pay_TqZ1BpNL3hDTUu\",\"international\":false,\"invoice_id\":null,\"late_authorized\":false,\"method\":\"upi\",\"notes\":{\"customer_code\":\"CIS83489589845\",\"payer_contact\":\"\",\"payer_name\":\"uncle test 3\",\"yeedipay_reference\":\"RZP-CIS83489589845-57244797C1CE\"},\"order_id\":\"order_TqZ0uITt1OgzBt\",\"provider\":null,\"refund_status\":null,\"reward\":null,\"status\":\"captured\",\"tax\":0,\"upi\":{\"flow\":\"intent\",\"payer_account_type\":\"bank_account\",\"vpa\":\"basireddykarthik551-1@okhdfcbank\"},\"vpa\":\"basireddykarthik551-1@okhdfcbank\",\"wallet\":null}}}}', '2026-10-21 12:48:51'),
(31, 'sig_775e0b82bbd050f99fb81c1756b4711d49af7bf6c177f2da', 'order.paid', 'order_TqZ0uITt1OgzBt', 'pay_TqZ1BpNL3hDTUu', 1, 100, 'INR', 1, 'Already paid (idempotent)', '{\"account_id\":\"acc_TnNhPukwTeeNzX\",\"contains\":[\"payment\",\"order\"],\"created_at\":1792586932,\"entity\":\"event\",\"event\":\"order.paid\",\"payload\":{\"order\":{\"entity\":{\"amount\":100,\"amount_due\":0,\"amount_paid\":100,\"attempts\":1,\"created_at\":1792586903,\"currency\":\"INR\",\"entity\":\"order\",\"id\":\"order_TqZ0uITt1OgzBt\",\"notes\":{\"customer_code\":\"CIS83489589845\",\"payer_contact\":\"\",\"payer_name\":\"uncle test 3\",\"yeedipay_reference\":\"RZP-CIS83489589845-57244797C1CE\"},\"offer_id\":null,\"receipt\":\"RZP-CIS83489589845-57244797C1CE\",\"status\":\"paid\"}},\"payment\":{\"entity\":{\"acquirer_data\":{\"rrn\":\"131651734722\"},\"amount\":100,\"amount_captured\":null,\"amount_refunded\":0,\"amount_transferred\":0,\"authorized_at\":1792586930,\"auto_captured\":true,\"bank\":null,\"base_amount\":100,\"captured\":true,\"captured_at\":1792586930,\"card_id\":null,\"contact\":\"+919398907446\",\"created_at\":1792586919,\"currency\":\"INR\",\"description\":\"Payment to uncle test 3\",\"email\":\"basireddykarthikk551@gmail.com\",\"entity\":\"payment\",\"error_code\":null,\"error_description\":null,\"error_reason\":null,\"error_source\":null,\"error_step\":null,\"fee\":0,\"id\":\"pay_TqZ1BpNL3hDTUu\",\"international\":false,\"invoice_id\":null,\"late_authorized\":false,\"method\":\"upi\",\"notes\":{\"customer_code\":\"CIS83489589845\",\"payer_contact\":\"\",\"payer_name\":\"uncle test 3\",\"yeedipay_reference\":\"RZP-CIS83489589845-57244797C1CE\"},\"order_id\":\"order_TqZ0uITt1OgzBt\",\"provider\":null,\"refund_status\":null,\"reward\":null,\"status\":\"captured\",\"tax\":0,\"upi\":{\"flow\":\"intent\",\"payer_account_type\":\"bank_account\",\"vpa\":\"basireddykarthik551-1@okhdfcbank\"},\"vpa\":\"basireddykarthik551-1@okhdfcbank\",\"wallet\":null}}}}', '2026-10-21 12:48:53'),
(32, 'sig_2e3dcbfd47d592a597215877261b9257474d35573d427403', 'payment.failed', 'order_TqZqGjfqEkEdqA', 'pay_TqZqhOQ9c7gQzU', 1, 100, 'INR', 1, 'Payment failed', '{\"account_id\":\"acc_TnNhPukwTeeNzX\",\"contains\":[\"payment\"],\"created_at\":1792589860,\"entity\":\"event\",\"event\":\"payment.failed\",\"payload\":{\"payment\":{\"entity\":{\"acquirer_data\":{\"rrn\":null},\"amount\":100,\"amount_refunded\":0,\"bank\":null,\"captured\":false,\"card_id\":null,\"contact\":\"+919398907446\",\"created_at\":1792589845,\"currency\":\"INR\",\"description\":\"Payment to uncle tst 4\",\"email\":\"basireddykarthikk551@gmail.com\",\"entity\":\"payment\",\"error_code\":\"BAD_REQUEST_ERROR\",\"error_description\":\"You may have cancelled the payment or there was a delay in response from the UPI app.\",\"error_reason\":\"payment_cancelled\",\"error_source\":\"customer\",\"error_step\":\"payment_authentication\",\"fee\":null,\"id\":\"pay_TqZqhOQ9c7gQzU\",\"international\":false,\"invoice_id\":null,\"late_authorized\":false,\"method\":\"upi\",\"notes\":{\"customer_code\":\"CIDF894389589893\",\"payer_contact\":\"\",\"payer_name\":\"uncle tst 4\",\"yeedipay_reference\":\"RZP-CIDF894389589893-5F19A3743CC4\"},\"order_id\":\"order_TqZqGjfqEkEdqA\",\"provider\":null,\"refund_status\":null,\"reward\":null,\"status\":\"failed\",\"tax\":null,\"upi\":{\"flow\":\"intent\",\"vpa\":null},\"vpa\":null,\"wallet\":null}}}}', '2026-10-21 13:37:40'),
(33, 'sig_82cae60ba31afd44903036736ddc7e5d4cbf5bd0ed9760b7', 'payment.authorized', 'order_TqazPFNpyvy4kU', 'pay_TqazWkp1Vm2XDC', 1, 1000, 'INR', 1, 'Authorized, awaiting capture', '{\"account_id\":\"acc_TnNhPukwTeeNzX\",\"contains\":[\"payment\"],\"created_at\":1792593875,\"entity\":\"event\",\"event\":\"payment.authorized\",\"payload\":{\"payment\":{\"entity\":{\"acquirer_data\":{\"rrn\":\"100890143577\"},\"amount\":1000,\"amount_refunded\":0,\"amount_transferred\":0,\"bank\":null,\"captured\":false,\"card_id\":null,\"contact\":\"+917672006760\",\"created_at\":1792593868,\"currency\":\"INR\",\"description\":\"Payment to Super Chefs\",\"email\":\"kujuduagro@gmail.com\",\"entity\":\"payment\",\"error_code\":null,\"error_description\":null,\"error_reason\":null,\"error_source\":null,\"error_step\":null,\"fee\":null,\"id\":\"pay_TqazWkp1Vm2XDC\",\"international\":false,\"invoice_id\":null,\"late_authorized\":false,\"method\":\"upi\",\"notes\":{\"customer_code\":\"CUST0010\",\"payer_contact\":\"\",\"payer_name\":\"Super Chefs\",\"yeedipay_reference\":\"RZP-CUST0010-0B1F6D6E6A23\"},\"order_id\":\"order_TqazPFNpyvy4kU\",\"provider\":null,\"refund_status\":null,\"reward\":null,\"status\":\"authorized\",\"tax\":null,\"upi\":{\"flow\":\"intent\",\"payer_account_type\":\"bank_account\",\"vpa\":\"7672006760@axl\"},\"vpa\":\"7672006760@axl\",\"wallet\":null}}}}', '2026-10-21 14:44:35'),
(34, 'sig_1d23de977e0ec657d1133dcd6ad3fd0a6b768adffd6b90dc', 'payment.captured', 'order_TqazPFNpyvy4kU', 'pay_TqazWkp1Vm2XDC', 1, 1000, 'INR', 1, 'Verified capture', '{\"account_id\":\"acc_TnNhPukwTeeNzX\",\"contains\":[\"payment\"],\"created_at\":1792593875,\"entity\":\"event\",\"event\":\"payment.captured\",\"payload\":{\"payment\":{\"entity\":{\"acquirer_data\":{\"rrn\":\"100890143577\"},\"amount\":1000,\"amount_refunded\":0,\"amount_transferred\":0,\"bank\":null,\"base_amount\":1000,\"captured\":true,\"card_id\":null,\"contact\":\"+917672006760\",\"created_at\":1792593868,\"currency\":\"INR\",\"description\":\"Payment to Super Chefs\",\"email\":\"kujuduagro@gmail.com\",\"entity\":\"payment\",\"error_code\":null,\"error_description\":null,\"error_reason\":null,\"error_source\":null,\"error_step\":null,\"fee\":0,\"id\":\"pay_TqazWkp1Vm2XDC\",\"international\":false,\"invoice_id\":null,\"late_authorized\":false,\"method\":\"upi\",\"notes\":{\"customer_code\":\"CUST0010\",\"payer_contact\":\"\",\"payer_name\":\"Super Chefs\",\"yeedipay_reference\":\"RZP-CUST0010-0B1F6D6E6A23\"},\"order_id\":\"order_TqazPFNpyvy4kU\",\"provider\":null,\"refund_status\":null,\"reward\":null,\"status\":\"captured\",\"tax\":0,\"upi\":{\"flow\":\"intent\",\"payer_account_type\":\"bank_account\",\"vpa\":\"7672006760@axl\"},\"vpa\":\"7672006760@axl\",\"wallet\":null}}}}', '2026-10-21 14:44:36');
INSERT INTO `razorpay_events` (`id`, `event_id`, `event_type`, `rzp_order_id`, `rzp_payment_id`, `signature_valid`, `amount_paise`, `currency`, `processed`, `process_note`, `payload_json`, `created_at`) VALUES
(35, 'sig_84363befa47fabb8b47fecaa85ec0d9ba7930079c5ae0ed8', 'order.paid', 'order_TqazPFNpyvy4kU', 'pay_TqazWkp1Vm2XDC', 1, 1000, 'INR', 1, 'Already paid (idempotent)', '{\"account_id\":\"acc_TnNhPukwTeeNzX\",\"contains\":[\"payment\",\"order\"],\"created_at\":1792593875,\"entity\":\"event\",\"event\":\"order.paid\",\"payload\":{\"order\":{\"entity\":{\"amount\":1000,\"amount_due\":0,\"amount_paid\":1000,\"attempts\":1,\"created_at\":1792593861,\"currency\":\"INR\",\"entity\":\"order\",\"id\":\"order_TqazPFNpyvy4kU\",\"notes\":{\"customer_code\":\"CUST0010\",\"payer_contact\":\"\",\"payer_name\":\"Super Chefs\",\"yeedipay_reference\":\"RZP-CUST0010-0B1F6D6E6A23\"},\"offer_id\":null,\"receipt\":\"RZP-CUST0010-0B1F6D6E6A23\",\"status\":\"paid\"}},\"payment\":{\"entity\":{\"acquirer_data\":{\"rrn\":\"100890143577\"},\"amount\":1000,\"amount_captured\":null,\"amount_refunded\":0,\"amount_transferred\":0,\"authorized_at\":1792593875,\"auto_captured\":true,\"bank\":null,\"base_amount\":1000,\"captured\":true,\"captured_at\":1792593875,\"card_id\":null,\"contact\":\"+917672006760\",\"created_at\":1792593868,\"currency\":\"INR\",\"description\":\"Payment to Super Chefs\",\"email\":\"kujuduagro@gmail.com\",\"entity\":\"payment\",\"error_code\":null,\"error_description\":null,\"error_reason\":null,\"error_source\":null,\"error_step\":null,\"fee\":0,\"id\":\"pay_TqazWkp1Vm2XDC\",\"international\":false,\"invoice_id\":null,\"late_authorized\":false,\"method\":\"upi\",\"notes\":{\"customer_code\":\"CUST0010\",\"payer_contact\":\"\",\"payer_name\":\"Super Chefs\",\"yeedipay_reference\":\"RZP-CUST0010-0B1F6D6E6A23\"},\"order_id\":\"order_TqazPFNpyvy4kU\",\"provider\":null,\"refund_status\":null,\"reward\":null,\"status\":\"captured\",\"tax\":0,\"upi\":{\"flow\":\"intent\",\"payer_account_type\":\"bank_account\",\"vpa\":\"7672006760@axl\"},\"vpa\":\"7672006760@axl\",\"wallet\":null}}}}', '2026-10-21 14:44:36'),
(36, 'sig_5d48c6a15d7b8a28e76bb33291830037eface254a33a1465', 'payment.authorized', 'order_Tqb0TxhZIbwLPj', 'pay_Tqb0bJIKbOg4RY', 1, 2300, 'INR', 1, 'Authorized, awaiting capture', '{\"account_id\":\"acc_TnNhPukwTeeNzX\",\"contains\":[\"payment\"],\"created_at\":1792593935,\"entity\":\"event\",\"event\":\"payment.authorized\",\"payload\":{\"payment\":{\"entity\":{\"acquirer_data\":{\"rrn\":\"459647200759\"},\"amount\":2300,\"amount_refunded\":0,\"amount_transferred\":0,\"bank\":null,\"captured\":false,\"card_id\":null,\"contact\":\"+917672006760\",\"created_at\":1792593929,\"currency\":\"INR\",\"description\":\"Payment to Super Chefs\",\"email\":\"kujuduagro@gmail.com\",\"entity\":\"payment\",\"error_code\":null,\"error_description\":null,\"error_reason\":null,\"error_source\":null,\"error_step\":null,\"fee\":null,\"id\":\"pay_Tqb0bJIKbOg4RY\",\"international\":false,\"invoice_id\":null,\"late_authorized\":false,\"method\":\"upi\",\"notes\":{\"customer_code\":\"CUST0010\",\"payer_contact\":\"\",\"payer_name\":\"Super Chefs\",\"yeedipay_reference\":\"RZP-CUST0010-98119F00D56A\"},\"order_id\":\"order_Tqb0TxhZIbwLPj\",\"provider\":null,\"refund_status\":null,\"reward\":null,\"status\":\"authorized\",\"tax\":null,\"upi\":{\"flow\":\"intent\",\"payer_account_type\":\"bank_account\",\"vpa\":\"7672006760@ybl\"},\"vpa\":\"7672006760@ybl\",\"wallet\":null}}}}', '2026-10-21 14:45:36'),
(37, 'sig_dbc00ef2c171bfcd65086ad1d1d7194e4ef2f4f7e4bb046c', 'payment.captured', 'order_Tqb0TxhZIbwLPj', 'pay_Tqb0bJIKbOg4RY', 1, 2300, 'INR', 1, 'Verified capture', '{\"account_id\":\"acc_TnNhPukwTeeNzX\",\"contains\":[\"payment\"],\"created_at\":1792593935,\"entity\":\"event\",\"event\":\"payment.captured\",\"payload\":{\"payment\":{\"entity\":{\"acquirer_data\":{\"rrn\":\"459647200759\"},\"amount\":2300,\"amount_refunded\":0,\"amount_transferred\":0,\"bank\":null,\"base_amount\":2300,\"captured\":true,\"card_id\":null,\"contact\":\"+917672006760\",\"created_at\":1792593929,\"currency\":\"INR\",\"description\":\"Payment to Super Chefs\",\"email\":\"kujuduagro@gmail.com\",\"entity\":\"payment\",\"error_code\":null,\"error_description\":null,\"error_reason\":null,\"error_source\":null,\"error_step\":null,\"fee\":0,\"id\":\"pay_Tqb0bJIKbOg4RY\",\"international\":false,\"invoice_id\":null,\"late_authorized\":false,\"method\":\"upi\",\"notes\":{\"customer_code\":\"CUST0010\",\"payer_contact\":\"\",\"payer_name\":\"Super Chefs\",\"yeedipay_reference\":\"RZP-CUST0010-98119F00D56A\"},\"order_id\":\"order_Tqb0TxhZIbwLPj\",\"provider\":null,\"refund_status\":null,\"reward\":null,\"status\":\"captured\",\"tax\":0,\"upi\":{\"flow\":\"intent\",\"payer_account_type\":\"bank_account\",\"vpa\":\"7672006760@ybl\"},\"vpa\":\"7672006760@ybl\",\"wallet\":null}}}}', '2026-10-21 14:45:36'),
(38, 'sig_2a2d63ad01934aa29d52469b815e0411928fd0f027e9f520', 'order.paid', 'order_Tqb0TxhZIbwLPj', 'pay_Tqb0bJIKbOg4RY', 1, 2300, 'INR', 1, 'Already paid (idempotent)', '{\"account_id\":\"acc_TnNhPukwTeeNzX\",\"contains\":[\"payment\",\"order\"],\"created_at\":1792593936,\"entity\":\"event\",\"event\":\"order.paid\",\"payload\":{\"order\":{\"entity\":{\"amount\":2300,\"amount_due\":0,\"amount_paid\":2300,\"attempts\":1,\"created_at\":1792593922,\"currency\":\"INR\",\"entity\":\"order\",\"id\":\"order_Tqb0TxhZIbwLPj\",\"notes\":{\"customer_code\":\"CUST0010\",\"payer_contact\":\"\",\"payer_name\":\"Super Chefs\",\"yeedipay_reference\":\"RZP-CUST0010-98119F00D56A\"},\"offer_id\":null,\"receipt\":\"RZP-CUST0010-98119F00D56A\",\"status\":\"paid\"}},\"payment\":{\"entity\":{\"acquirer_data\":{\"rrn\":\"459647200759\"},\"amount\":2300,\"amount_captured\":null,\"amount_refunded\":0,\"amount_transferred\":0,\"authorized_at\":1792593935,\"auto_captured\":true,\"bank\":null,\"base_amount\":2300,\"captured\":true,\"captured_at\":1792593935,\"card_id\":null,\"contact\":\"+917672006760\",\"created_at\":1792593929,\"currency\":\"INR\",\"description\":\"Payment to Super Chefs\",\"email\":\"kujuduagro@gmail.com\",\"entity\":\"payment\",\"error_code\":null,\"error_description\":null,\"error_reason\":null,\"error_source\":null,\"error_step\":null,\"fee\":0,\"id\":\"pay_Tqb0bJIKbOg4RY\",\"international\":false,\"invoice_id\":null,\"late_authorized\":false,\"method\":\"upi\",\"notes\":{\"customer_code\":\"CUST0010\",\"payer_contact\":\"\",\"payer_name\":\"Super Chefs\",\"yeedipay_reference\":\"RZP-CUST0010-98119F00D56A\"},\"order_id\":\"order_Tqb0TxhZIbwLPj\",\"provider\":null,\"refund_status\":null,\"reward\":null,\"status\":\"captured\",\"tax\":0,\"upi\":{\"flow\":\"intent\",\"payer_account_type\":\"bank_account\",\"vpa\":\"7672006760@ybl\"},\"vpa\":\"7672006760@ybl\",\"wallet\":null}}}}', '2026-10-21 14:45:36'),
(39, 'sig_d9145fe39adaca70aa6379b497f7458d66924333d5abb309', 'payment.authorized', 'order_TqecrkN0XgXzHJ', 'pay_Tqed2SnGvcmSXa', 1, 100, 'INR', 1, 'Authorized, awaiting capture', '{\"account_id\":\"acc_TnNhPukwTeeNzX\",\"contains\":[\"payment\"],\"created_at\":1792606704,\"entity\":\"event\",\"event\":\"payment.authorized\",\"payload\":{\"payment\":{\"entity\":{\"acquirer_data\":{\"rrn\":\"131668166651\"},\"amount\":100,\"amount_refunded\":0,\"amount_transferred\":0,\"bank\":null,\"captured\":false,\"card_id\":null,\"contact\":\"+919398907446\",\"created_at\":1792606677,\"currency\":\"INR\",\"description\":\"Payment to Super Chefs\",\"email\":\"basireddykarthik551@gmail.com\",\"entity\":\"payment\",\"error_code\":null,\"error_description\":null,\"error_reason\":null,\"error_source\":null,\"error_step\":null,\"fee\":null,\"id\":\"pay_Tqed2SnGvcmSXa\",\"international\":false,\"invoice_id\":null,\"late_authorized\":false,\"method\":\"upi\",\"notes\":{\"customer_code\":\"CUST0010\",\"payer_contact\":\"\",\"payer_name\":\"Super Chefs\",\"yeedipay_reference\":\"RZP-CUST0010-F829E77C3FA4\"},\"order_id\":\"order_TqecrkN0XgXzHJ\",\"provider\":null,\"refund_status\":null,\"reward\":null,\"status\":\"authorized\",\"tax\":null,\"upi\":{\"flow\":\"intent\",\"payer_account_type\":\"bank_account\",\"vpa\":\"basireddykarthik551-1@okhdfcbank\"},\"vpa\":\"basireddykarthik551-1@okhdfcbank\",\"wallet\":null}}}}', '2026-10-21 18:18:24'),
(40, 'sig_537f77e0e43a8aa1eaff02dcb175a4ed72147a16b6840f5c', 'order.paid', 'order_TqecrkN0XgXzHJ', 'pay_Tqed2SnGvcmSXa', 1, 100, 'INR', 1, 'Verified capture', '{\"account_id\":\"acc_TnNhPukwTeeNzX\",\"contains\":[\"payment\",\"order\"],\"created_at\":1792606704,\"entity\":\"event\",\"event\":\"order.paid\",\"payload\":{\"order\":{\"entity\":{\"amount\":100,\"amount_due\":0,\"amount_paid\":100,\"attempts\":1,\"created_at\":1792606667,\"currency\":\"INR\",\"entity\":\"order\",\"id\":\"order_TqecrkN0XgXzHJ\",\"notes\":{\"customer_code\":\"CUST0010\",\"payer_contact\":\"\",\"payer_name\":\"Super Chefs\",\"yeedipay_reference\":\"RZP-CUST0010-F829E77C3FA4\"},\"offer_id\":null,\"receipt\":\"RZP-CUST0010-F829E77C3FA4\",\"status\":\"paid\"}},\"payment\":{\"entity\":{\"acquirer_data\":{\"rrn\":\"131668166651\"},\"amount\":100,\"amount_captured\":null,\"amount_refunded\":0,\"amount_transferred\":0,\"authorized_at\":1792606704,\"auto_captured\":true,\"bank\":null,\"base_amount\":100,\"captured\":true,\"captured_at\":1792606704,\"card_id\":null,\"contact\":\"+919398907446\",\"created_at\":1792606677,\"currency\":\"INR\",\"description\":\"Payment to Super Chefs\",\"email\":\"basireddykarthik551@gmail.com\",\"entity\":\"payment\",\"error_code\":null,\"error_description\":null,\"error_reason\":null,\"error_source\":null,\"error_step\":null,\"fee\":0,\"id\":\"pay_Tqed2SnGvcmSXa\",\"international\":false,\"invoice_id\":null,\"late_authorized\":false,\"method\":\"upi\",\"notes\":{\"customer_code\":\"CUST0010\",\"payer_contact\":\"\",\"payer_name\":\"Super Chefs\",\"yeedipay_reference\":\"RZP-CUST0010-F829E77C3FA4\"},\"order_id\":\"order_TqecrkN0XgXzHJ\",\"provider\":null,\"refund_status\":null,\"reward\":null,\"status\":\"captured\",\"tax\":0,\"upi\":{\"flow\":\"intent\",\"payer_account_type\":\"bank_account\",\"vpa\":\"basireddykarthik551-1@okhdfcbank\"},\"vpa\":\"basireddykarthik551-1@okhdfcbank\",\"wallet\":null}}}}', '2026-10-21 18:18:25'),
(41, 'sig_722b30d5cdea65eaaad90aa24406030dd0d698fd0185df5f', 'payment.captured', 'order_TqecrkN0XgXzHJ', 'pay_Tqed2SnGvcmSXa', 1, 100, 'INR', 1, 'Already paid (idempotent)', '{\"account_id\":\"acc_TnNhPukwTeeNzX\",\"contains\":[\"payment\"],\"created_at\":1792606705,\"entity\":\"event\",\"event\":\"payment.captured\",\"payload\":{\"payment\":{\"entity\":{\"acquirer_data\":{\"rrn\":\"131668166651\"},\"amount\":100,\"amount_refunded\":0,\"amount_transferred\":0,\"bank\":null,\"base_amount\":100,\"captured\":true,\"card_id\":null,\"contact\":\"+919398907446\",\"created_at\":1792606677,\"currency\":\"INR\",\"description\":\"Payment to Super Chefs\",\"email\":\"basireddykarthik551@gmail.com\",\"entity\":\"payment\",\"error_code\":null,\"error_description\":null,\"error_reason\":null,\"error_source\":null,\"error_step\":null,\"fee\":0,\"id\":\"pay_Tqed2SnGvcmSXa\",\"international\":false,\"invoice_id\":null,\"late_authorized\":false,\"method\":\"upi\",\"notes\":{\"customer_code\":\"CUST0010\",\"payer_contact\":\"\",\"payer_name\":\"Super Chefs\",\"yeedipay_reference\":\"RZP-CUST0010-F829E77C3FA4\"},\"order_id\":\"order_TqecrkN0XgXzHJ\",\"provider\":null,\"refund_status\":null,\"reward\":null,\"status\":\"captured\",\"tax\":0,\"upi\":{\"flow\":\"intent\",\"payer_account_type\":\"bank_account\",\"vpa\":\"basireddykarthik551-1@okhdfcbank\"},\"vpa\":\"basireddykarthik551-1@okhdfcbank\",\"wallet\":null}}}}', '2026-10-21 18:18:25'),
(42, 'sig_44bae0b2c7584b3c9aa2fcb8fb2bd67edd097f27889dde9d', 'payment.authorized', 'order_TqfHdTz3sgFYvs', 'pay_TqfHzajqZNGhAs', 1, 100, 'INR', 1, 'Authorized, awaiting capture', '{\"account_id\":\"acc_TnNhPukwTeeNzX\",\"contains\":[\"payment\"],\"created_at\":1792609019,\"entity\":\"event\",\"event\":\"payment.authorized\",\"payload\":{\"payment\":{\"entity\":{\"acquirer_data\":{\"rrn\":\"131668544975\"},\"amount\":100,\"amount_refunded\":0,\"amount_transferred\":0,\"bank\":null,\"captured\":false,\"card_id\":null,\"contact\":\"+919398907446\",\"created_at\":1792609003,\"currency\":\"INR\",\"description\":\"Payment to uncle tst 4\",\"email\":\"basireddykarthik551@gmail.com\",\"entity\":\"payment\",\"error_code\":null,\"error_description\":null,\"error_reason\":null,\"error_source\":null,\"error_step\":null,\"fee\":null,\"id\":\"pay_TqfHzajqZNGhAs\",\"international\":false,\"invoice_id\":null,\"late_authorized\":false,\"method\":\"upi\",\"notes\":{\"customer_code\":\"CIDF894389589893\",\"payer_contact\":\"\",\"payer_name\":\"uncle tst 4\",\"yeedipay_reference\":\"RZP-CIDF894389589893-0E845C98351D\"},\"order_id\":\"order_TqfHdTz3sgFYvs\",\"provider\":null,\"refund_status\":null,\"reward\":null,\"status\":\"authorized\",\"tax\":null,\"upi\":{\"flow\":\"intent\",\"payer_account_type\":\"bank_account\",\"vpa\":\"basireddykarthik551-1@okhdfcbank\"},\"vpa\":\"basireddykarthik551-1@okhdfcbank\",\"wallet\":null}}}}', '2026-10-21 18:56:59'),
(43, 'sig_9163edf747aaf107e9c60afe522c868a6f0cd0abf5a6be74', 'payment.captured', 'order_TqfHdTz3sgFYvs', 'pay_TqfHzajqZNGhAs', 1, 100, 'INR', 1, 'Verified capture', '{\"account_id\":\"acc_TnNhPukwTeeNzX\",\"contains\":[\"payment\"],\"created_at\":1792609020,\"entity\":\"event\",\"event\":\"payment.captured\",\"payload\":{\"payment\":{\"entity\":{\"acquirer_data\":{\"rrn\":\"131668544975\"},\"amount\":100,\"amount_refunded\":0,\"amount_transferred\":0,\"bank\":null,\"base_amount\":100,\"captured\":true,\"card_id\":null,\"contact\":\"+919398907446\",\"created_at\":1792609003,\"currency\":\"INR\",\"description\":\"Payment to uncle tst 4\",\"email\":\"basireddykarthik551@gmail.com\",\"entity\":\"payment\",\"error_code\":null,\"error_description\":null,\"error_reason\":null,\"error_source\":null,\"error_step\":null,\"fee\":0,\"id\":\"pay_TqfHzajqZNGhAs\",\"international\":false,\"invoice_id\":null,\"late_authorized\":false,\"method\":\"upi\",\"notes\":{\"customer_code\":\"CIDF894389589893\",\"payer_contact\":\"\",\"payer_name\":\"uncle tst 4\",\"yeedipay_reference\":\"RZP-CIDF894389589893-0E845C98351D\"},\"order_id\":\"order_TqfHdTz3sgFYvs\",\"provider\":null,\"refund_status\":null,\"reward\":null,\"status\":\"captured\",\"tax\":0,\"upi\":{\"flow\":\"intent\",\"payer_account_type\":\"bank_account\",\"vpa\":\"basireddykarthik551-1@okhdfcbank\"},\"vpa\":\"basireddykarthik551-1@okhdfcbank\",\"wallet\":null}}}}', '2026-10-21 18:57:00'),
(44, 'sig_984dffbdf590220102839cc9de000aa1251524aaf5835ada', 'order.paid', 'order_TqfHdTz3sgFYvs', 'pay_TqfHzajqZNGhAs', 1, 100, 'INR', 1, 'Already paid (idempotent)', '{\"account_id\":\"acc_TnNhPukwTeeNzX\",\"contains\":[\"payment\",\"order\"],\"created_at\":1792609020,\"entity\":\"event\",\"event\":\"order.paid\",\"payload\":{\"order\":{\"entity\":{\"amount\":100,\"amount_due\":0,\"amount_paid\":100,\"attempts\":1,\"created_at\":1792608983,\"currency\":\"INR\",\"entity\":\"order\",\"id\":\"order_TqfHdTz3sgFYvs\",\"notes\":{\"customer_code\":\"CIDF894389589893\",\"payer_contact\":\"\",\"payer_name\":\"uncle tst 4\",\"yeedipay_reference\":\"RZP-CIDF894389589893-0E845C98351D\"},\"offer_id\":null,\"receipt\":\"RZP-CIDF894389589893-0E845C98351D\",\"status\":\"paid\"}},\"payment\":{\"entity\":{\"acquirer_data\":{\"rrn\":\"131668544975\"},\"amount\":100,\"amount_captured\":null,\"amount_refunded\":0,\"amount_transferred\":0,\"authorized_at\":1792609019,\"auto_captured\":true,\"bank\":null,\"base_amount\":100,\"captured\":true,\"captured_at\":1792609019,\"card_id\":null,\"contact\":\"+919398907446\",\"created_at\":1792609003,\"currency\":\"INR\",\"description\":\"Payment to uncle tst 4\",\"email\":\"basireddykarthik551@gmail.com\",\"entity\":\"payment\",\"error_code\":null,\"error_description\":null,\"error_reason\":null,\"error_source\":null,\"error_step\":null,\"fee\":0,\"id\":\"pay_TqfHzajqZNGhAs\",\"international\":false,\"invoice_id\":null,\"late_authorized\":false,\"method\":\"upi\",\"notes\":{\"customer_code\":\"CIDF894389589893\",\"payer_contact\":\"\",\"payer_name\":\"uncle tst 4\",\"yeedipay_reference\":\"RZP-CIDF894389589893-0E845C98351D\"},\"order_id\":\"order_TqfHdTz3sgFYvs\",\"provider\":null,\"refund_status\":null,\"reward\":null,\"status\":\"captured\",\"tax\":0,\"upi\":{\"flow\":\"intent\",\"payer_account_type\":\"bank_account\",\"vpa\":\"basireddykarthik551-1@okhdfcbank\"},\"vpa\":\"basireddykarthik551-1@okhdfcbank\",\"wallet\":null}}}}', '2026-10-21 18:57:01'),
(45, 'sig_3c51403bb060a2bfc62ba7d1abc7aca857fb521b068ab091', 'order.paid', 'order_TqoaqZXLLOyLEi', 'pay_Tqob6xA74w2He1', 1, 100, 'INR', 1, 'Verified capture', '{\"account_id\":\"acc_TnNhPukwTeeNzX\",\"contains\":[\"payment\",\"order\"],\"created_at\":1792641798,\"entity\":\"event\",\"event\":\"order.paid\",\"payload\":{\"order\":{\"entity\":{\"amount\":100,\"amount_due\":0,\"amount_paid\":100,\"attempts\":1,\"created_at\":1792641769,\"currency\":\"INR\",\"entity\":\"order\",\"id\":\"order_TqoaqZXLLOyLEi\",\"notes\":{\"customer_code\":\"CIDF894389589893\",\"payer_contact\":\"\",\"payer_name\":\"uncle tst 4\",\"yeedipay_reference\":\"RZP-CIDF894389589893-75A397C4B32B\"},\"offer_id\":null,\"receipt\":\"RZP-CIDF894389589893-75A397C4B32B\",\"status\":\"paid\"}},\"payment\":{\"entity\":{\"acquirer_data\":{\"rrn\":\"131674560678\"},\"amount\":100,\"amount_captured\":null,\"amount_refunded\":0,\"amount_transferred\":0,\"authorized_at\":1792641798,\"auto_captured\":true,\"bank\":null,\"base_amount\":100,\"captured\":true,\"captured_at\":1792641798,\"card_id\":null,\"contact\":\"+919398907446\",\"created_at\":1792641784,\"currency\":\"INR\",\"description\":\"Payment to uncle tst 4\",\"email\":\"basireddykarthikk551@gmail.com\",\"entity\":\"payment\",\"error_code\":null,\"error_description\":null,\"error_reason\":null,\"error_source\":null,\"error_step\":null,\"fee\":0,\"id\":\"pay_Tqob6xA74w2He1\",\"international\":false,\"invoice_id\":null,\"late_authorized\":false,\"method\":\"upi\",\"notes\":{\"customer_code\":\"CIDF894389589893\",\"payer_contact\":\"\",\"payer_name\":\"uncle tst 4\",\"yeedipay_reference\":\"RZP-CIDF894389589893-75A397C4B32B\"},\"order_id\":\"order_TqoaqZXLLOyLEi\",\"provider\":null,\"refund_status\":null,\"reward\":null,\"status\":\"captured\",\"tax\":0,\"upi\":{\"flow\":\"intent\",\"payer_account_type\":\"bank_account\",\"vpa\":\"basireddykarthik551-1@okhdfcbank\"},\"vpa\":\"basireddykarthik551-1@okhdfcbank\",\"wallet\":null}}}}', '2026-10-22 04:03:19'),
(46, 'sig_3ef9f89f40d71e1de1699259b5dce3519646f7d6a7493bed', 'payment.captured', 'order_TqoaqZXLLOyLEi', 'pay_Tqob6xA74w2He1', 1, 100, 'INR', 1, 'Already paid (idempotent)', '{\"account_id\":\"acc_TnNhPukwTeeNzX\",\"contains\":[\"payment\"],\"created_at\":1792641799,\"entity\":\"event\",\"event\":\"payment.captured\",\"payload\":{\"payment\":{\"entity\":{\"acquirer_data\":{\"rrn\":\"131674560678\"},\"amount\":100,\"amount_refunded\":0,\"amount_transferred\":0,\"bank\":null,\"base_amount\":100,\"captured\":true,\"card_id\":null,\"contact\":\"+919398907446\",\"created_at\":1792641784,\"currency\":\"INR\",\"description\":\"Payment to uncle tst 4\",\"email\":\"basireddykarthikk551@gmail.com\",\"entity\":\"payment\",\"error_code\":null,\"error_description\":null,\"error_reason\":null,\"error_source\":null,\"error_step\":null,\"fee\":0,\"id\":\"pay_Tqob6xA74w2He1\",\"international\":false,\"invoice_id\":null,\"late_authorized\":false,\"method\":\"upi\",\"notes\":{\"customer_code\":\"CIDF894389589893\",\"payer_contact\":\"\",\"payer_name\":\"uncle tst 4\",\"yeedipay_reference\":\"RZP-CIDF894389589893-75A397C4B32B\"},\"order_id\":\"order_TqoaqZXLLOyLEi\",\"provider\":null,\"refund_status\":null,\"reward\":null,\"status\":\"captured\",\"tax\":0,\"upi\":{\"flow\":\"intent\",\"payer_account_type\":\"bank_account\",\"vpa\":\"basireddykarthik551-1@okhdfcbank\"},\"vpa\":\"basireddykarthik551-1@okhdfcbank\",\"wallet\":null}}}}', '2026-10-22 04:03:19'),
(47, 'sig_118d34602bf6f81139d7ae634976cd9fd0e088ed144597a8', 'payment.authorized', 'order_TqoaqZXLLOyLEi', 'pay_Tqob6xA74w2He1', 1, 100, 'INR', 1, 'Already paid (idempotent)', '{\"account_id\":\"acc_TnNhPukwTeeNzX\",\"contains\":[\"payment\"],\"created_at\":1792641798,\"entity\":\"event\",\"event\":\"payment.authorized\",\"payload\":{\"payment\":{\"entity\":{\"acquirer_data\":{\"rrn\":\"131674560678\"},\"amount\":100,\"amount_refunded\":0,\"amount_transferred\":0,\"bank\":null,\"captured\":false,\"card_id\":null,\"contact\":\"+919398907446\",\"created_at\":1792641784,\"currency\":\"INR\",\"description\":\"Payment to uncle tst 4\",\"email\":\"basireddykarthikk551@gmail.com\",\"entity\":\"payment\",\"error_code\":null,\"error_description\":null,\"error_reason\":null,\"error_source\":null,\"error_step\":null,\"fee\":null,\"id\":\"pay_Tqob6xA74w2He1\",\"international\":false,\"invoice_id\":null,\"late_authorized\":false,\"method\":\"upi\",\"notes\":{\"customer_code\":\"CIDF894389589893\",\"payer_contact\":\"\",\"payer_name\":\"uncle tst 4\",\"yeedipay_reference\":\"RZP-CIDF894389589893-75A397C4B32B\"},\"order_id\":\"order_TqoaqZXLLOyLEi\",\"provider\":null,\"refund_status\":null,\"reward\":null,\"status\":\"authorized\",\"tax\":null,\"upi\":{\"flow\":\"intent\",\"payer_account_type\":\"bank_account\",\"vpa\":\"basireddykarthik551-1@okhdfcbank\"},\"vpa\":\"basireddykarthik551-1@okhdfcbank\",\"wallet\":null}}}}', '2026-10-22 04:03:19'),
(48, 'sig_3a1e3afc4ff03984c3eef84dceced7cbdf2b6341ee75ebe8', 'payment.captured', 'order_TqocC2Ar9OI2b5', 'pay_TqocJ2k1cgWebz', 1, 200, 'INR', 1, 'Verified capture', '{\"account_id\":\"acc_TnNhPukwTeeNzX\",\"contains\":[\"payment\"],\"created_at\":1792641862,\"entity\":\"event\",\"event\":\"payment.captured\",\"payload\":{\"payment\":{\"entity\":{\"acquirer_data\":{\"rrn\":\"131674607906\"},\"amount\":200,\"amount_refunded\":0,\"amount_transferred\":0,\"bank\":null,\"base_amount\":200,\"captured\":true,\"card_id\":null,\"contact\":\"+919398907446\",\"created_at\":1792641851,\"currency\":\"INR\",\"description\":\"Payment to uncle tst 4\",\"email\":\"basireddykarthikk551@gmail.com\",\"entity\":\"payment\",\"error_code\":null,\"error_description\":null,\"error_reason\":null,\"error_source\":null,\"error_step\":null,\"fee\":0,\"id\":\"pay_TqocJ2k1cgWebz\",\"international\":false,\"invoice_id\":null,\"late_authorized\":false,\"method\":\"upi\",\"notes\":{\"customer_code\":\"CIDF894389589893\",\"payer_contact\":\"\",\"payer_name\":\"uncle tst 4\",\"yeedipay_reference\":\"RZP-CIDF894389589893-B5DC5B09FF67\"},\"order_id\":\"order_TqocC2Ar9OI2b5\",\"provider\":null,\"refund_status\":null,\"reward\":null,\"status\":\"captured\",\"tax\":0,\"upi\":{\"flow\":\"intent\",\"payer_account_type\":\"bank_account\",\"vpa\":\"basireddykarthik551-1@okhdfcbank\"},\"vpa\":\"basireddykarthik551-1@okhdfcbank\",\"wallet\":null}}}}', '2026-10-22 04:04:22'),
(49, 'sig_49182bf6be54d96ffb8ed9276a60a985b12d2907294241d8', 'payment.authorized', 'order_TqocC2Ar9OI2b5', 'pay_TqocJ2k1cgWebz', 1, 200, 'INR', 1, 'Already paid (idempotent)', '{\"account_id\":\"acc_TnNhPukwTeeNzX\",\"contains\":[\"payment\"],\"created_at\":1792641862,\"entity\":\"event\",\"event\":\"payment.authorized\",\"payload\":{\"payment\":{\"entity\":{\"acquirer_data\":{\"rrn\":\"131674607906\"},\"amount\":200,\"amount_refunded\":0,\"amount_transferred\":0,\"bank\":null,\"captured\":false,\"card_id\":null,\"contact\":\"+919398907446\",\"created_at\":1792641851,\"currency\":\"INR\",\"description\":\"Payment to uncle tst 4\",\"email\":\"basireddykarthikk551@gmail.com\",\"entity\":\"payment\",\"error_code\":null,\"error_description\":null,\"error_reason\":null,\"error_source\":null,\"error_step\":null,\"fee\":null,\"id\":\"pay_TqocJ2k1cgWebz\",\"international\":false,\"invoice_id\":null,\"late_authorized\":false,\"method\":\"upi\",\"notes\":{\"customer_code\":\"CIDF894389589893\",\"payer_contact\":\"\",\"payer_name\":\"uncle tst 4\",\"yeedipay_reference\":\"RZP-CIDF894389589893-B5DC5B09FF67\"},\"order_id\":\"order_TqocC2Ar9OI2b5\",\"provider\":null,\"refund_status\":null,\"reward\":null,\"status\":\"authorized\",\"tax\":null,\"upi\":{\"flow\":\"intent\",\"payer_account_type\":\"bank_account\",\"vpa\":\"basireddykarthik551-1@okhdfcbank\"},\"vpa\":\"basireddykarthik551-1@okhdfcbank\",\"wallet\":null}}}}', '2026-10-22 04:04:22'),
(50, 'sig_5069624bc23792e03579599f9add6dcb42d7b340a66afdaa', 'order.paid', 'order_TqocC2Ar9OI2b5', 'pay_TqocJ2k1cgWebz', 1, 200, 'INR', 1, 'Already paid (idempotent)', '{\"account_id\":\"acc_TnNhPukwTeeNzX\",\"contains\":[\"payment\",\"order\"],\"created_at\":1792641862,\"entity\":\"event\",\"event\":\"order.paid\",\"payload\":{\"order\":{\"entity\":{\"amount\":200,\"amount_due\":0,\"amount_paid\":200,\"attempts\":1,\"created_at\":1792641845,\"currency\":\"INR\",\"entity\":\"order\",\"id\":\"order_TqocC2Ar9OI2b5\",\"notes\":{\"customer_code\":\"CIDF894389589893\",\"payer_contact\":\"\",\"payer_name\":\"uncle tst 4\",\"yeedipay_reference\":\"RZP-CIDF894389589893-B5DC5B09FF67\"},\"offer_id\":null,\"receipt\":\"RZP-CIDF894389589893-B5DC5B09FF67\",\"status\":\"paid\"}},\"payment\":{\"entity\":{\"acquirer_data\":{\"rrn\":\"131674607906\"},\"amount\":200,\"amount_captured\":null,\"amount_refunded\":0,\"amount_transferred\":0,\"authorized_at\":1792641861,\"auto_captured\":true,\"bank\":null,\"base_amount\":200,\"captured\":true,\"captured_at\":1792641861,\"card_id\":null,\"contact\":\"+919398907446\",\"created_at\":1792641851,\"currency\":\"INR\",\"description\":\"Payment to uncle tst 4\",\"email\":\"basireddykarthikk551@gmail.com\",\"entity\":\"payment\",\"error_code\":null,\"error_description\":null,\"error_reason\":null,\"error_source\":null,\"error_step\":null,\"fee\":0,\"id\":\"pay_TqocJ2k1cgWebz\",\"international\":false,\"invoice_id\":null,\"late_authorized\":false,\"method\":\"upi\",\"notes\":{\"customer_code\":\"CIDF894389589893\",\"payer_contact\":\"\",\"payer_name\":\"uncle tst 4\",\"yeedipay_reference\":\"RZP-CIDF894389589893-B5DC5B09FF67\"},\"order_id\":\"order_TqocC2Ar9OI2b5\",\"provider\":null,\"refund_status\":null,\"reward\":null,\"status\":\"captured\",\"tax\":0,\"upi\":{\"flow\":\"intent\",\"payer_account_type\":\"bank_account\",\"vpa\":\"basireddykarthik551-1@okhdfcbank\"},\"vpa\":\"basireddykarthik551-1@okhdfcbank\",\"wallet\":null}}}}', '2026-10-22 04:04:22'),
(51, 'sig_d10256e2239dd15a258d98c11225ce513a4db5e25bbab88c', 'payment.authorized', 'order_TqpgsfrDRI2aft', 'pay_Tqph1vKFJNHPEc', 1, 100, 'INR', 1, 'Authorized, awaiting capture', '{\"account_id\":\"acc_TnNhPukwTeeNzX\",\"contains\":[\"payment\"],\"created_at\":1792645656,\"entity\":\"event\",\"event\":\"payment.authorized\",\"payload\":{\"payment\":{\"entity\":{\"acquirer_data\":{\"rrn\":\"131677372900\"},\"amount\":100,\"amount_refunded\":0,\"amount_transferred\":0,\"bank\":null,\"captured\":false,\"card_id\":null,\"contact\":\"+919398907446\",\"created_at\":1792645641,\"currency\":\"INR\",\"description\":\"Payment to kakuzuSAMA\",\"email\":\"basireddykarthikk551@gmail.com\",\"entity\":\"payment\",\"error_code\":null,\"error_description\":null,\"error_reason\":null,\"error_source\":null,\"error_step\":null,\"fee\":null,\"id\":\"pay_Tqph1vKFJNHPEc\",\"international\":false,\"invoice_id\":null,\"late_authorized\":false,\"method\":\"upi\",\"notes\":{\"customer_code\":\"CIK9392848928934\",\"payer_contact\":\"\",\"payer_name\":\"kakuzuSAMA\",\"yeedipay_reference\":\"RZP-CIK9392848928934-2E2B169189C7\"},\"order_id\":\"order_TqpgsfrDRI2aft\",\"provider\":null,\"refund_status\":null,\"reward\":null,\"status\":\"authorized\",\"tax\":null,\"upi\":{\"flow\":\"intent\",\"payer_account_type\":\"bank_account\",\"vpa\":\"basireddykarthik551-1@okhdfcbank\"},\"vpa\":\"basireddykarthik551-1@okhdfcbank\",\"wallet\":null}}}}', '2026-10-22 05:07:36'),
(52, 'sig_08571c029b3b3f17b44d90b529dc2903d81ea767d6e2691a', 'payment.captured', 'order_TqpgsfrDRI2aft', 'pay_Tqph1vKFJNHPEc', 1, 100, 'INR', 1, 'Verified capture', '{\"account_id\":\"acc_TnNhPukwTeeNzX\",\"contains\":[\"payment\"],\"created_at\":1792645656,\"entity\":\"event\",\"event\":\"payment.captured\",\"payload\":{\"payment\":{\"entity\":{\"acquirer_data\":{\"rrn\":\"131677372900\"},\"amount\":100,\"amount_refunded\":0,\"amount_transferred\":0,\"bank\":null,\"base_amount\":100,\"captured\":true,\"card_id\":null,\"contact\":\"+919398907446\",\"created_at\":1792645641,\"currency\":\"INR\",\"description\":\"Payment to kakuzuSAMA\",\"email\":\"basireddykarthikk551@gmail.com\",\"entity\":\"payment\",\"error_code\":null,\"error_description\":null,\"error_reason\":null,\"error_source\":null,\"error_step\":null,\"fee\":0,\"id\":\"pay_Tqph1vKFJNHPEc\",\"international\":false,\"invoice_id\":null,\"late_authorized\":false,\"method\":\"upi\",\"notes\":{\"customer_code\":\"CIK9392848928934\",\"payer_contact\":\"\",\"payer_name\":\"kakuzuSAMA\",\"yeedipay_reference\":\"RZP-CIK9392848928934-2E2B169189C7\"},\"order_id\":\"order_TqpgsfrDRI2aft\",\"provider\":null,\"refund_status\":null,\"reward\":null,\"status\":\"captured\",\"tax\":0,\"upi\":{\"flow\":\"intent\",\"payer_account_type\":\"bank_account\",\"vpa\":\"basireddykarthik551-1@okhdfcbank\"},\"vpa\":\"basireddykarthik551-1@okhdfcbank\",\"wallet\":null}}}}', '2026-10-22 05:07:36'),
(53, 'sig_07e9b107dce7de9ee7ec49ae383ace9ce702087f1ed910a3', 'order.paid', 'order_TqpgsfrDRI2aft', 'pay_Tqph1vKFJNHPEc', 1, 100, 'INR', 1, 'Already paid (idempotent)', '{\"account_id\":\"acc_TnNhPukwTeeNzX\",\"contains\":[\"payment\",\"order\"],\"created_at\":1792645656,\"entity\":\"event\",\"event\":\"order.paid\",\"payload\":{\"order\":{\"entity\":{\"amount\":100,\"amount_due\":0,\"amount_paid\":100,\"attempts\":1,\"created_at\":1792645633,\"currency\":\"INR\",\"entity\":\"order\",\"id\":\"order_TqpgsfrDRI2aft\",\"notes\":{\"customer_code\":\"CIK9392848928934\",\"payer_contact\":\"\",\"payer_name\":\"kakuzuSAMA\",\"yeedipay_reference\":\"RZP-CIK9392848928934-2E2B169189C7\"},\"offer_id\":null,\"receipt\":\"RZP-CIK9392848928934-2E2B169189C7\",\"status\":\"paid\"}},\"payment\":{\"entity\":{\"acquirer_data\":{\"rrn\":\"131677372900\"},\"amount\":100,\"amount_captured\":null,\"amount_refunded\":0,\"amount_transferred\":0,\"authorized_at\":1792645655,\"auto_captured\":true,\"bank\":null,\"base_amount\":100,\"captured\":true,\"captured_at\":1792645655,\"card_id\":null,\"contact\":\"+919398907446\",\"created_at\":1792645641,\"currency\":\"INR\",\"description\":\"Payment to kakuzuSAMA\",\"email\":\"basireddykarthikk551@gmail.com\",\"entity\":\"payment\",\"error_code\":null,\"error_description\":null,\"error_reason\":null,\"error_source\":null,\"error_step\":null,\"fee\":0,\"id\":\"pay_Tqph1vKFJNHPEc\",\"international\":false,\"invoice_id\":null,\"late_authorized\":false,\"method\":\"upi\",\"notes\":{\"customer_code\":\"CIK9392848928934\",\"payer_contact\":\"\",\"payer_name\":\"kakuzuSAMA\",\"yeedipay_reference\":\"RZP-CIK9392848928934-2E2B169189C7\"},\"order_id\":\"order_TqpgsfrDRI2aft\",\"provider\":null,\"refund_status\":null,\"reward\":null,\"status\":\"captured\",\"tax\":0,\"upi\":{\"flow\":\"intent\",\"payer_account_type\":\"bank_account\",\"vpa\":\"basireddykarthik551-1@okhdfcbank\"},\"vpa\":\"basireddykarthik551-1@okhdfcbank\",\"wallet\":null}}}}', '2026-10-22 05:07:36'),
(54, 'sig_5107bdc952151608242008dc6cb585ee8b44ac43a8b71c54', 'payment.authorized', 'order_TqpiugbnaPrfZB', 'pay_Tqpj51v1ma4dCC', 1, 100, 'INR', 1, 'Authorized, awaiting capture', '{\"account_id\":\"acc_TnNhPukwTeeNzX\",\"contains\":[\"payment\"],\"created_at\":1792645773,\"entity\":\"event\",\"event\":\"payment.authorized\",\"payload\":{\"payment\":{\"entity\":{\"acquirer_data\":{\"rrn\":\"131677460775\"},\"amount\":100,\"amount_refunded\":0,\"amount_transferred\":0,\"bank\":null,\"captured\":false,\"card_id\":null,\"contact\":\"+919398907446\",\"created_at\":1792645758,\"currency\":\"INR\",\"description\":\"Payment to mamiya\",\"email\":\"basireddykarthikk551@gmail.com\",\"entity\":\"payment\",\"error_code\":null,\"error_description\":null,\"error_reason\":null,\"error_source\":null,\"error_step\":null,\"fee\":null,\"id\":\"pay_Tqpj51v1ma4dCC\",\"international\":false,\"invoice_id\":null,\"late_authorized\":false,\"method\":\"upi\",\"notes\":{\"customer_code\":\"C299392\",\"payer_contact\":\"\",\"payer_name\":\"mamiya\",\"yeedipay_reference\":\"RZP-C299392-4BF5D152B5E5\"},\"order_id\":\"order_TqpiugbnaPrfZB\",\"provider\":null,\"refund_status\":null,\"reward\":null,\"status\":\"authorized\",\"tax\":null,\"upi\":{\"flow\":\"intent\",\"payer_account_type\":\"bank_account\",\"vpa\":\"basireddykarthik551-1@okhdfcbank\"},\"vpa\":\"basireddykarthik551-1@okhdfcbank\",\"wallet\":null}}}}', '2026-10-22 05:09:33'),
(55, 'sig_567ead3c716a33f4128292bb26ab364f10e01efbdd821a52', 'payment.captured', 'order_TqpiugbnaPrfZB', 'pay_Tqpj51v1ma4dCC', 1, 100, 'INR', 1, 'Verified capture', '{\"account_id\":\"acc_TnNhPukwTeeNzX\",\"contains\":[\"payment\"],\"created_at\":1792645773,\"entity\":\"event\",\"event\":\"payment.captured\",\"payload\":{\"payment\":{\"entity\":{\"acquirer_data\":{\"rrn\":\"131677460775\"},\"amount\":100,\"amount_refunded\":0,\"amount_transferred\":0,\"bank\":null,\"base_amount\":100,\"captured\":true,\"card_id\":null,\"contact\":\"+919398907446\",\"created_at\":1792645758,\"currency\":\"INR\",\"description\":\"Payment to mamiya\",\"email\":\"basireddykarthikk551@gmail.com\",\"entity\":\"payment\",\"error_code\":null,\"error_description\":null,\"error_reason\":null,\"error_source\":null,\"error_step\":null,\"fee\":0,\"id\":\"pay_Tqpj51v1ma4dCC\",\"international\":false,\"invoice_id\":null,\"late_authorized\":false,\"method\":\"upi\",\"notes\":{\"customer_code\":\"C299392\",\"payer_contact\":\"\",\"payer_name\":\"mamiya\",\"yeedipay_reference\":\"RZP-C299392-4BF5D152B5E5\"},\"order_id\":\"order_TqpiugbnaPrfZB\",\"provider\":null,\"refund_status\":null,\"reward\":null,\"status\":\"captured\",\"tax\":0,\"upi\":{\"flow\":\"intent\",\"payer_account_type\":\"bank_account\",\"vpa\":\"basireddykarthik551-1@okhdfcbank\"},\"vpa\":\"basireddykarthik551-1@okhdfcbank\",\"wallet\":null}}}}', '2026-10-22 05:09:33'),
(56, 'sig_3c885c487d73783a7039c5e28c838e1def179dac3bbfcb28', 'order.paid', 'order_TqpiugbnaPrfZB', 'pay_Tqpj51v1ma4dCC', 1, 100, 'INR', 1, 'Already paid (idempotent)', '{\"account_id\":\"acc_TnNhPukwTeeNzX\",\"contains\":[\"payment\",\"order\"],\"created_at\":1792645773,\"entity\":\"event\",\"event\":\"order.paid\",\"payload\":{\"order\":{\"entity\":{\"amount\":100,\"amount_due\":0,\"amount_paid\":100,\"attempts\":1,\"created_at\":1792645748,\"currency\":\"INR\",\"entity\":\"order\",\"id\":\"order_TqpiugbnaPrfZB\",\"notes\":{\"customer_code\":\"C299392\",\"payer_contact\":\"\",\"payer_name\":\"mamiya\",\"yeedipay_reference\":\"RZP-C299392-4BF5D152B5E5\"},\"offer_id\":null,\"receipt\":\"RZP-C299392-4BF5D152B5E5\",\"status\":\"paid\"}},\"payment\":{\"entity\":{\"acquirer_data\":{\"rrn\":\"131677460775\"},\"amount\":100,\"amount_captured\":null,\"amount_refunded\":0,\"amount_transferred\":0,\"authorized_at\":1792645772,\"auto_captured\":true,\"bank\":null,\"base_amount\":100,\"captured\":true,\"captured_at\":1792645772,\"card_id\":null,\"contact\":\"+919398907446\",\"created_at\":1792645758,\"currency\":\"INR\",\"description\":\"Payment to mamiya\",\"email\":\"basireddykarthikk551@gmail.com\",\"entity\":\"payment\",\"error_code\":null,\"error_description\":null,\"error_reason\":null,\"error_source\":null,\"error_step\":null,\"fee\":0,\"id\":\"pay_Tqpj51v1ma4dCC\",\"international\":false,\"invoice_id\":null,\"late_authorized\":false,\"method\":\"upi\",\"notes\":{\"customer_code\":\"C299392\",\"payer_contact\":\"\",\"payer_name\":\"mamiya\",\"yeedipay_reference\":\"RZP-C299392-4BF5D152B5E5\"},\"order_id\":\"order_TqpiugbnaPrfZB\",\"provider\":null,\"refund_status\":null,\"reward\":null,\"status\":\"captured\",\"tax\":0,\"upi\":{\"flow\":\"intent\",\"payer_account_type\":\"bank_account\",\"vpa\":\"basireddykarthik551-1@okhdfcbank\"},\"vpa\":\"basireddykarthik551-1@okhdfcbank\",\"wallet\":null}}}}', '2026-10-22 05:09:33'),
(57, 'sig_033bc6722e40af57792a3102de53b0cb145546193e429225', 'payment.authorized', 'order_Tqq1joMcHWbTb4', 'pay_Tqq1wKGOKkslFY', 1, 100, 'INR', 1, 'Authorized, awaiting capture', '{\"account_id\":\"acc_TnNhPukwTeeNzX\",\"contains\":[\"payment\"],\"created_at\":1792646843,\"entity\":\"event\",\"event\":\"payment.authorized\",\"payload\":{\"payment\":{\"entity\":{\"acquirer_data\":{\"rrn\":\"131678285849\"},\"amount\":100,\"amount_refunded\":0,\"amount_transferred\":0,\"bank\":null,\"captured\":false,\"card_id\":null,\"contact\":\"+919398907446\",\"created_at\":1792646829,\"currency\":\"INR\",\"description\":\"Payment to ramsam\",\"email\":\"basireddykarthikk551@gmail.com\",\"entity\":\"payment\",\"error_code\":null,\"error_description\":null,\"error_reason\":null,\"error_source\":null,\"error_step\":null,\"fee\":null,\"id\":\"pay_Tqq1wKGOKkslFY\",\"international\":false,\"invoice_id\":null,\"late_authorized\":false,\"method\":\"upi\",\"notes\":{\"customer_code\":\"CIAS9023498934\",\"payer_contact\":\"\",\"payer_name\":\"ramsam\",\"yeedipay_reference\":\"RZP-CIAS9023498934-69F6274ECABE\"},\"order_id\":\"order_Tqq1joMcHWbTb4\",\"provider\":null,\"refund_status\":null,\"reward\":null,\"status\":\"authorized\",\"tax\":null,\"upi\":{\"flow\":\"intent\",\"payer_account_type\":\"bank_account\",\"vpa\":\"basireddykarthik551-1@okhdfcbank\"},\"vpa\":\"basireddykarthik551-1@okhdfcbank\",\"wallet\":null}}}}', '2026-10-22 05:27:23'),
(58, 'sig_345dceb8636d1ffa3f44d40d0b57e6852c9173e66cf27dbc', 'payment.captured', 'order_Tqq1joMcHWbTb4', 'pay_Tqq1wKGOKkslFY', 1, 100, 'INR', 1, 'Verified capture', '{\"account_id\":\"acc_TnNhPukwTeeNzX\",\"contains\":[\"payment\"],\"created_at\":1792646843,\"entity\":\"event\",\"event\":\"payment.captured\",\"payload\":{\"payment\":{\"entity\":{\"acquirer_data\":{\"rrn\":\"131678285849\"},\"amount\":100,\"amount_refunded\":0,\"amount_transferred\":0,\"bank\":null,\"base_amount\":100,\"captured\":true,\"card_id\":null,\"contact\":\"+919398907446\",\"created_at\":1792646829,\"currency\":\"INR\",\"description\":\"Payment to ramsam\",\"email\":\"basireddykarthikk551@gmail.com\",\"entity\":\"payment\",\"error_code\":null,\"error_description\":null,\"error_reason\":null,\"error_source\":null,\"error_step\":null,\"fee\":0,\"id\":\"pay_Tqq1wKGOKkslFY\",\"international\":false,\"invoice_id\":null,\"late_authorized\":false,\"method\":\"upi\",\"notes\":{\"customer_code\":\"CIAS9023498934\",\"payer_contact\":\"\",\"payer_name\":\"ramsam\",\"yeedipay_reference\":\"RZP-CIAS9023498934-69F6274ECABE\"},\"order_id\":\"order_Tqq1joMcHWbTb4\",\"provider\":null,\"refund_status\":null,\"reward\":null,\"status\":\"captured\",\"tax\":0,\"upi\":{\"flow\":\"intent\",\"payer_account_type\":\"bank_account\",\"vpa\":\"basireddykarthik551-1@okhdfcbank\"},\"vpa\":\"basireddykarthik551-1@okhdfcbank\",\"wallet\":null}}}}', '2026-10-22 05:27:23'),
(59, 'sig_1c6cd27d427c255fe88611e5ea3145ec8a19b0e3bcaea373', 'order.paid', 'order_Tqq1joMcHWbTb4', 'pay_Tqq1wKGOKkslFY', 1, 100, 'INR', 1, 'Already paid (idempotent)', '{\"account_id\":\"acc_TnNhPukwTeeNzX\",\"contains\":[\"payment\",\"order\"],\"created_at\":1792646843,\"entity\":\"event\",\"event\":\"order.paid\",\"payload\":{\"order\":{\"entity\":{\"amount\":100,\"amount_due\":0,\"amount_paid\":100,\"attempts\":1,\"created_at\":1792646818,\"currency\":\"INR\",\"entity\":\"order\",\"id\":\"order_Tqq1joMcHWbTb4\",\"notes\":{\"customer_code\":\"CIAS9023498934\",\"payer_contact\":\"\",\"payer_name\":\"ramsam\",\"yeedipay_reference\":\"RZP-CIAS9023498934-69F6274ECABE\"},\"offer_id\":null,\"receipt\":\"RZP-CIAS9023498934-69F6274ECABE\",\"status\":\"paid\"}},\"payment\":{\"entity\":{\"acquirer_data\":{\"rrn\":\"131678285849\"},\"amount\":100,\"amount_captured\":null,\"amount_refunded\":0,\"amount_transferred\":0,\"authorized_at\":1792646842,\"auto_captured\":true,\"bank\":null,\"base_amount\":100,\"captured\":true,\"captured_at\":1792646842,\"card_id\":null,\"contact\":\"+919398907446\",\"created_at\":1792646829,\"currency\":\"INR\",\"description\":\"Payment to ramsam\",\"email\":\"basireddykarthikk551@gmail.com\",\"entity\":\"payment\",\"error_code\":null,\"error_description\":null,\"error_reason\":null,\"error_source\":null,\"error_step\":null,\"fee\":0,\"id\":\"pay_Tqq1wKGOKkslFY\",\"international\":false,\"invoice_id\":null,\"late_authorized\":false,\"method\":\"upi\",\"notes\":{\"customer_code\":\"CIAS9023498934\",\"payer_contact\":\"\",\"payer_name\":\"ramsam\",\"yeedipay_reference\":\"RZP-CIAS9023498934-69F6274ECABE\"},\"order_id\":\"order_Tqq1joMcHWbTb4\",\"provider\":null,\"refund_status\":null,\"reward\":null,\"status\":\"captured\",\"tax\":0,\"upi\":{\"flow\":\"intent\",\"payer_account_type\":\"bank_account\",\"vpa\":\"basireddykarthik551-1@okhdfcbank\"},\"vpa\":\"basireddykarthik551-1@okhdfcbank\",\"wallet\":null}}}}', '2026-10-22 05:27:23'),
(60, 'sig_eb1dcffd1fc0dead2e37642d01a591f69813bc235676a20c', 'settlement.processed', NULL, NULL, 1, NULL, NULL, 1, 'No action', '{\"entity\":\"event\",\"account_id\":\"acc_TnNhPukwTeeNzX\",\"event\":\"settlement.processed\",\"contains\":[\"settlement\"],\"payload\":{\"settlement\":{\"entity\":{\"id\":\"setl_TqvHcZ9at7QsDm\",\"entity\":\"settlement\",\"amount\":15300,\"status\":\"processed\",\"fees\":0,\"tax\":0,\"utr\":\"AXISCN1509134439\",\"created_at\":1792665329}}},\"created_at\":1792668340}', '2026-10-22 11:25:40'),
(61, 'evt_3f000afd9341c3de8eca9370d328f2414056b30d5b66a7b9', 'order.paid', 'order_Tr2TI8jREqAhPl', 'pay_Tr2Uxhd3bklYid', 0, 188895, 'INR', 0, 'Invalid signature', '{\"entity\":\"event\",\"account_id\":\"acc_TnNhPukwTeeNzX\",\"event\":\"order.paid\",\"contains\":[\"payment\",\"order\"],\"payload\":{\"payment\":{\"entity\":{\"id\":\"pay_Tr2Uxhd3bklYid\",\"entity\":\"payment\",\"amount\":188895,\"currency\":\"INR\",\"status\":\"captured\",\"order_id\":\"order_Tr2TI8jREqAhPl\",\"invoice_id\":null,\"international\":false,\"method\":\"upi\",\"amount_refunded\":0,\"refund_status\":null,\"captured\":true,\"description\":\"Order PF-WVR3FB4VJSW2\",\"card_id\":null,\"bank\":null,\"wallet\":null,\"vpa\":\"success@razorpay\",\"email\":\"saikiranavusula89@gmail.com\",\"contact\":\"+919866337105\",\"notes\":{\"order_no\":\"PF-WVR3FB4VJSW2\"},\"fee\":0,\"tax\":0,\"error_code\":null,\"error_description\":null,\"error_source\":null,\"error_step\":null,\"error_reason\":null,\"acquirer_data\":{\"rrn\":\"889175586838\",\"upi_transaction_id\":\"81C241088B6857AD91AEC924A048FA63\"},\"created_at\":1792690737,\"reward\":null,\"authorized_at\":1792690738,\"auto_captured\":true,\"captured_at\":1792690738,\"late_authorized\":false,\"upi\":{\"vpa\":\"success@razorpay\",\"flow\":\"intent\"}}},\"order\":{\"entity\":{\"id\":\"order_Tr2TI8jREqAhPl\",\"entity\":\"order\",\"amount\":188895,\"amount_paid\":188895,\"amount_due\":0,\"currency\":\"INR\",\"receipt\":\"PF-WVR3FB4VJSW2\",\"offer_id\":null,\"status\":\"paid\",\"attempts\":1,\"notes\":{\"order_no\":\"PF-WVR3FB4VJSW2\"},\"created_at\":1792690642,\"description\":null,\"checkout\":null}}},\"created_at\":1792690738}', '2026-10-22 17:38:59'),
(62, 'evt_b177b776a64347ce9470b57ae752c2f1756154a98bee46e9', 'payment.captured', 'order_Tr2TI8jREqAhPl', 'pay_Tr2Uxhd3bklYid', 0, 188895, 'INR', 0, 'Invalid signature', '{\"entity\":\"event\",\"account_id\":\"acc_TnNhPukwTeeNzX\",\"event\":\"payment.captured\",\"contains\":[\"payment\"],\"payload\":{\"payment\":{\"entity\":{\"id\":\"pay_Tr2Uxhd3bklYid\",\"entity\":\"payment\",\"amount\":188895,\"currency\":\"INR\",\"status\":\"captured\",\"order_id\":\"order_Tr2TI8jREqAhPl\",\"invoice_id\":null,\"international\":false,\"method\":\"upi\",\"amount_refunded\":0,\"refund_status\":null,\"captured\":true,\"description\":\"Order PF-WVR3FB4VJSW2\",\"card_id\":null,\"bank\":null,\"wallet\":null,\"vpa\":\"success@razorpay\",\"email\":\"saikiranavusula89@gmail.com\",\"contact\":\"+919866337105\",\"notes\":{\"order_no\":\"PF-WVR3FB4VJSW2\"},\"fee\":0,\"tax\":0,\"error_code\":null,\"error_description\":null,\"error_source\":null,\"error_step\":null,\"error_reason\":null,\"acquirer_data\":{\"rrn\":\"889175586838\",\"upi_transaction_id\":\"81C241088B6857AD91AEC924A048FA63\"},\"created_at\":1792690737,\"reward\":null,\"late_authorized\":false,\"upi\":{\"vpa\":\"success@razorpay\",\"flow\":\"intent\"},\"base_amount\":188895}}},\"created_at\":1792690738}', '2026-10-22 17:38:59'),
(65, 'sig_1d2dcadf3abc22ed5dd8e58265b924b769161f3a995fb072', 'payment.authorized', 'order_TrD2XfUnRKuYAp', 'pay_TrD2jpP3RGuOsf', 1, 100, 'INR', 1, 'Authorized, awaiting capture', '{\"account_id\":\"acc_TnNhPukwTeeNzX\",\"contains\":[\"payment\"],\"created_at\":1792727881,\"entity\":\"event\",\"event\":\"payment.authorized\",\"payload\":{\"payment\":{\"entity\":{\"acquirer_data\":{\"rrn\":\"666245588646\"},\"amount\":100,\"amount_refunded\":0,\"amount_transferred\":0,\"bank\":null,\"captured\":false,\"card_id\":null,\"contact\":\"+919398907446\",\"created_at\":1792727872,\"currency\":\"INR\",\"description\":\"Payment to uncle tst 4\",\"email\":\"basireddykarthikk551@gmail.com\",\"entity\":\"payment\",\"error_code\":null,\"error_description\":null,\"error_reason\":null,\"error_source\":null,\"error_step\":null,\"fee\":null,\"id\":\"pay_TrD2jpP3RGuOsf\",\"international\":false,\"invoice_id\":null,\"late_authorized\":false,\"method\":\"upi\",\"notes\":{\"customer_code\":\"CIDF894389589893\",\"payer_contact\":\"\",\"payer_name\":\"uncle tst 4\",\"yeedipay_reference\":\"RZP-CIDF894389589893-ED0B2E1B638F\"},\"order_id\":\"order_TrD2XfUnRKuYAp\",\"provider\":null,\"refund_status\":null,\"reward\":null,\"status\":\"authorized\",\"tax\":null,\"upi\":{\"flow\":\"intent\",\"payer_account_type\":\"bank_account\",\"vpa\":\"basireddykarthik551-1@okicici\"},\"vpa\":\"basireddykarthik551-1@okicici\",\"wallet\":null}}}}', '2026-10-23 03:58:01'),
(66, 'sig_e3b66e9877ba9cc302d7899d5d6b8c2d8cc0d320c6492209', 'payment.captured', 'order_TrD2XfUnRKuYAp', 'pay_TrD2jpP3RGuOsf', 1, 100, 'INR', 1, 'Verified capture', '{\"account_id\":\"acc_TnNhPukwTeeNzX\",\"contains\":[\"payment\"],\"created_at\":1792727881,\"entity\":\"event\",\"event\":\"payment.captured\",\"payload\":{\"payment\":{\"entity\":{\"acquirer_data\":{\"rrn\":\"666245588646\"},\"amount\":100,\"amount_refunded\":0,\"amount_transferred\":0,\"bank\":null,\"base_amount\":100,\"captured\":true,\"card_id\":null,\"contact\":\"+919398907446\",\"created_at\":1792727872,\"currency\":\"INR\",\"description\":\"Payment to uncle tst 4\",\"email\":\"basireddykarthikk551@gmail.com\",\"entity\":\"payment\",\"error_code\":null,\"error_description\":null,\"error_reason\":null,\"error_source\":null,\"error_step\":null,\"fee\":0,\"id\":\"pay_TrD2jpP3RGuOsf\",\"international\":false,\"invoice_id\":null,\"late_authorized\":false,\"method\":\"upi\",\"notes\":{\"customer_code\":\"CIDF894389589893\",\"payer_contact\":\"\",\"payer_name\":\"uncle tst 4\",\"yeedipay_reference\":\"RZP-CIDF894389589893-ED0B2E1B638F\"},\"order_id\":\"order_TrD2XfUnRKuYAp\",\"provider\":null,\"refund_status\":null,\"reward\":null,\"status\":\"captured\",\"tax\":0,\"upi\":{\"flow\":\"intent\",\"payer_account_type\":\"bank_account\",\"vpa\":\"basireddykarthik551-1@okicici\"},\"vpa\":\"basireddykarthik551-1@okicici\",\"wallet\":null}}}}', '2026-10-23 03:58:01'),
(67, 'sig_16bc018663ac6a10355fdc42c0d1878dbeee093fb7853c47', 'order.paid', 'order_TrD2XfUnRKuYAp', 'pay_TrD2jpP3RGuOsf', 1, 100, 'INR', 1, 'Already paid (idempotent)', '{\"account_id\":\"acc_TnNhPukwTeeNzX\",\"contains\":[\"payment\",\"order\"],\"created_at\":1792727881,\"entity\":\"event\",\"event\":\"order.paid\",\"payload\":{\"order\":{\"entity\":{\"amount\":100,\"amount_due\":0,\"amount_paid\":100,\"attempts\":1,\"created_at\":1792727860,\"currency\":\"INR\",\"entity\":\"order\",\"id\":\"order_TrD2XfUnRKuYAp\",\"notes\":{\"customer_code\":\"CIDF894389589893\",\"payer_contact\":\"\",\"payer_name\":\"uncle tst 4\",\"yeedipay_reference\":\"RZP-CIDF894389589893-ED0B2E1B638F\"},\"offer_id\":null,\"receipt\":\"RZP-CIDF894389589893-ED0B2E1B638F\",\"status\":\"paid\"}},\"payment\":{\"entity\":{\"acquirer_data\":{\"rrn\":\"666245588646\"},\"amount\":100,\"amount_captured\":null,\"amount_refunded\":0,\"amount_transferred\":0,\"authorized_at\":1792727880,\"auto_captured\":true,\"bank\":null,\"base_amount\":100,\"captured\":true,\"captured_at\":1792727880,\"card_id\":null,\"contact\":\"+919398907446\",\"created_at\":1792727872,\"currency\":\"INR\",\"description\":\"Payment to uncle tst 4\",\"email\":\"basireddykarthikk551@gmail.com\",\"entity\":\"payment\",\"error_code\":null,\"error_description\":null,\"error_reason\":null,\"error_source\":null,\"error_step\":null,\"fee\":0,\"id\":\"pay_TrD2jpP3RGuOsf\",\"international\":false,\"invoice_id\":null,\"late_authorized\":false,\"method\":\"upi\",\"notes\":{\"customer_code\":\"CIDF894389589893\",\"payer_contact\":\"\",\"payer_name\":\"uncle tst 4\",\"yeedipay_reference\":\"RZP-CIDF894389589893-ED0B2E1B638F\"},\"order_id\":\"order_TrD2XfUnRKuYAp\",\"provider\":null,\"refund_status\":null,\"reward\":null,\"status\":\"captured\",\"tax\":0,\"upi\":{\"flow\":\"intent\",\"payer_account_type\":\"bank_account\",\"vpa\":\"basireddykarthik551-1@okicici\"},\"vpa\":\"basireddykarthik551-1@okicici\",\"wallet\":null}}}}', '2026-10-23 03:58:01');
INSERT INTO `razorpay_events` (`id`, `event_id`, `event_type`, `rzp_order_id`, `rzp_payment_id`, `signature_valid`, `amount_paise`, `currency`, `processed`, `process_note`, `payload_json`, `created_at`) VALUES
(68, 'sig_2eb608e472e1d138817c0815cb3842a59270f1df69e2e0d3', 'payment.authorized', 'order_TrFQcLRgyGvrRw', 'pay_TrFQp2PuRHA3Ar', 1, 4900, 'INR', 1, 'Authorized, awaiting capture', '{\"account_id\":\"acc_TnNhPukwTeeNzX\",\"contains\":[\"payment\"],\"created_at\":1792736294,\"entity\":\"event\",\"event\":\"payment.authorized\",\"payload\":{\"payment\":{\"entity\":{\"acquirer_data\":{\"rrn\":\"666217181743\"},\"amount\":4900,\"amount_refunded\":0,\"amount_transferred\":0,\"bank\":null,\"captured\":false,\"card_id\":null,\"contact\":\"+919398907446\",\"created_at\":1792736283,\"currency\":\"INR\",\"description\":\"Payment to lollGames\",\"email\":\"basireddykarthikk551@gmail.com\",\"entity\":\"payment\",\"error_code\":null,\"error_description\":null,\"error_reason\":null,\"error_source\":null,\"error_step\":null,\"fee\":null,\"id\":\"pay_TrFQp2PuRHA3Ar\",\"international\":false,\"invoice_id\":null,\"late_authorized\":false,\"method\":\"upi\",\"notes\":{\"customer_code\":\"CGH4345345345\",\"payer_contact\":\"\",\"payer_name\":\"lollGames\",\"yeedipay_reference\":\"RZP-CGH4345345345-86D2D4B0E416\"},\"order_id\":\"order_TrFQcLRgyGvrRw\",\"provider\":null,\"refund_status\":null,\"reward\":null,\"status\":\"authorized\",\"tax\":null,\"upi\":{\"flow\":\"intent\",\"payer_account_type\":\"bank_account\",\"vpa\":\"basireddykarthik551-1@okicici\"},\"vpa\":\"basireddykarthik551-1@okicici\",\"wallet\":null}}}}', '2026-10-23 06:18:14'),
(69, 'sig_78c5454199052c28b427976868f1caa7a836789dc0efdc20', 'payment.captured', 'order_TrFQcLRgyGvrRw', 'pay_TrFQp2PuRHA3Ar', 1, 4900, 'INR', 1, 'Verified capture', '{\"account_id\":\"acc_TnNhPukwTeeNzX\",\"contains\":[\"payment\"],\"created_at\":1792736294,\"entity\":\"event\",\"event\":\"payment.captured\",\"payload\":{\"payment\":{\"entity\":{\"acquirer_data\":{\"rrn\":\"666217181743\"},\"amount\":4900,\"amount_refunded\":0,\"amount_transferred\":0,\"bank\":null,\"base_amount\":4900,\"captured\":true,\"card_id\":null,\"contact\":\"+919398907446\",\"created_at\":1792736283,\"currency\":\"INR\",\"description\":\"Payment to lollGames\",\"email\":\"basireddykarthikk551@gmail.com\",\"entity\":\"payment\",\"error_code\":null,\"error_description\":null,\"error_reason\":null,\"error_source\":null,\"error_step\":null,\"fee\":0,\"id\":\"pay_TrFQp2PuRHA3Ar\",\"international\":false,\"invoice_id\":null,\"late_authorized\":false,\"method\":\"upi\",\"notes\":{\"customer_code\":\"CGH4345345345\",\"payer_contact\":\"\",\"payer_name\":\"lollGames\",\"yeedipay_reference\":\"RZP-CGH4345345345-86D2D4B0E416\"},\"order_id\":\"order_TrFQcLRgyGvrRw\",\"provider\":null,\"refund_status\":null,\"reward\":null,\"status\":\"captured\",\"tax\":0,\"upi\":{\"flow\":\"intent\",\"payer_account_type\":\"bank_account\",\"vpa\":\"basireddykarthik551-1@okicici\"},\"vpa\":\"basireddykarthik551-1@okicici\",\"wallet\":null}}}}', '2026-10-23 06:18:14'),
(70, 'sig_baa6fb9f1b9856326df2c69aa80ad47b2899f4bf17d46e0b', 'order.paid', 'order_TrFQcLRgyGvrRw', 'pay_TrFQp2PuRHA3Ar', 1, 4900, 'INR', 1, 'Already paid (idempotent)', '{\"account_id\":\"acc_TnNhPukwTeeNzX\",\"contains\":[\"payment\",\"order\"],\"created_at\":1792736294,\"entity\":\"event\",\"event\":\"order.paid\",\"payload\":{\"order\":{\"entity\":{\"amount\":4900,\"amount_due\":0,\"amount_paid\":4900,\"attempts\":1,\"created_at\":1792736271,\"currency\":\"INR\",\"entity\":\"order\",\"id\":\"order_TrFQcLRgyGvrRw\",\"notes\":{\"customer_code\":\"CGH4345345345\",\"payer_contact\":\"\",\"payer_name\":\"lollGames\",\"yeedipay_reference\":\"RZP-CGH4345345345-86D2D4B0E416\"},\"offer_id\":null,\"receipt\":\"RZP-CGH4345345345-86D2D4B0E416\",\"status\":\"paid\"}},\"payment\":{\"entity\":{\"acquirer_data\":{\"rrn\":\"666217181743\"},\"amount\":4900,\"amount_captured\":null,\"amount_refunded\":0,\"amount_transferred\":0,\"authorized_at\":1792736293,\"auto_captured\":true,\"bank\":null,\"base_amount\":4900,\"captured\":true,\"captured_at\":1792736293,\"card_id\":null,\"contact\":\"+919398907446\",\"created_at\":1792736283,\"currency\":\"INR\",\"description\":\"Payment to lollGames\",\"email\":\"basireddykarthikk551@gmail.com\",\"entity\":\"payment\",\"error_code\":null,\"error_description\":null,\"error_reason\":null,\"error_source\":null,\"error_step\":null,\"fee\":0,\"id\":\"pay_TrFQp2PuRHA3Ar\",\"international\":false,\"invoice_id\":null,\"late_authorized\":false,\"method\":\"upi\",\"notes\":{\"customer_code\":\"CGH4345345345\",\"payer_contact\":\"\",\"payer_name\":\"lollGames\",\"yeedipay_reference\":\"RZP-CGH4345345345-86D2D4B0E416\"},\"order_id\":\"order_TrFQcLRgyGvrRw\",\"provider\":null,\"refund_status\":null,\"reward\":null,\"status\":\"captured\",\"tax\":0,\"upi\":{\"flow\":\"intent\",\"payer_account_type\":\"bank_account\",\"vpa\":\"basireddykarthik551-1@okicici\"},\"vpa\":\"basireddykarthik551-1@okicici\",\"wallet\":null}}}}', '2026-10-23 06:18:14'),
(71, 'evt_53b822de593bca2fe8d35ff880f682282b8d9d7c7f7c1f0c', 'payment.captured', 'order_TrJH87DMxsKxXf', 'pay_TrJHZAmGj3Atic', 0, 94395, 'INR', 0, 'Invalid signature', '{\"entity\":\"event\",\"account_id\":\"acc_TnNhPukwTeeNzX\",\"event\":\"payment.captured\",\"contains\":[\"payment\"],\"payload\":{\"payment\":{\"entity\":{\"id\":\"pay_TrJHZAmGj3Atic\",\"entity\":\"payment\",\"amount\":94395,\"currency\":\"INR\",\"status\":\"captured\",\"order_id\":\"order_TrJH87DMxsKxXf\",\"invoice_id\":null,\"international\":false,\"method\":\"upi\",\"amount_refunded\":0,\"refund_status\":null,\"captured\":true,\"description\":\"Order PF-EQ2NBSXT24PJ\",\"card_id\":null,\"bank\":null,\"wallet\":null,\"vpa\":\"success@razorpay\",\"email\":\"saikiranavusula89@gmail.com\",\"contact\":\"+919866337105\",\"notes\":{\"order_no\":\"PF-EQ2NBSXT24PJ\"},\"fee\":0,\"tax\":0,\"error_code\":null,\"error_description\":null,\"error_source\":null,\"error_step\":null,\"error_reason\":null,\"acquirer_data\":{\"rrn\":\"330061328191\",\"upi_transaction_id\":\"87130E795106B72CD233C696B56B2F6A\"},\"created_at\":1792749844,\"reward\":null,\"late_authorized\":false,\"upi\":{\"vpa\":\"success@razorpay\",\"flow\":\"intent\"},\"base_amount\":94395}}},\"created_at\":1792749845}', '2026-10-23 10:04:06'),
(72, 'evt_60b1e2df884914630b124983f58093cb85427272ff2b6b5b', 'order.paid', 'order_TrJH87DMxsKxXf', 'pay_TrJHZAmGj3Atic', 0, 94395, 'INR', 0, 'Invalid signature', '{\"entity\":\"event\",\"account_id\":\"acc_TnNhPukwTeeNzX\",\"event\":\"order.paid\",\"contains\":[\"payment\",\"order\"],\"payload\":{\"payment\":{\"entity\":{\"id\":\"pay_TrJHZAmGj3Atic\",\"entity\":\"payment\",\"amount\":94395,\"currency\":\"INR\",\"status\":\"captured\",\"order_id\":\"order_TrJH87DMxsKxXf\",\"invoice_id\":null,\"international\":false,\"method\":\"upi\",\"amount_refunded\":0,\"refund_status\":null,\"captured\":true,\"description\":\"Order PF-EQ2NBSXT24PJ\",\"card_id\":null,\"bank\":null,\"wallet\":null,\"vpa\":\"success@razorpay\",\"email\":\"saikiranavusula89@gmail.com\",\"contact\":\"+919866337105\",\"notes\":{\"order_no\":\"PF-EQ2NBSXT24PJ\"},\"fee\":0,\"tax\":0,\"error_code\":null,\"error_description\":null,\"error_source\":null,\"error_step\":null,\"error_reason\":null,\"acquirer_data\":{\"rrn\":\"330061328191\",\"upi_transaction_id\":\"87130E795106B72CD233C696B56B2F6A\"},\"created_at\":1792749844,\"reward\":null,\"authorized_at\":1792749844,\"auto_captured\":true,\"captured_at\":1792749845,\"late_authorized\":false,\"upi\":{\"vpa\":\"success@razorpay\",\"flow\":\"intent\"}}},\"order\":{\"entity\":{\"id\":\"order_TrJH87DMxsKxXf\",\"entity\":\"order\",\"amount\":94395,\"amount_paid\":94395,\"amount_due\":0,\"currency\":\"INR\",\"receipt\":\"PF-EQ2NBSXT24PJ\",\"offer_id\":null,\"status\":\"paid\",\"attempts\":1,\"notes\":{\"order_no\":\"PF-EQ2NBSXT24PJ\"},\"created_at\":1792749819,\"description\":null,\"checkout\":null}}},\"created_at\":1792749845}', '2026-10-23 10:04:06'),
(75, 'evt_f48119c9875c2acb5b87976a33bb8dd72778f7dec1e613a7', 'payment.captured', 'order_TrJYBELSsrlm29', 'pay_TrJYWrzA5AUFoV', 0, 94395, 'INR', 0, 'Invalid signature', '{\"entity\":\"event\",\"account_id\":\"acc_TnNhPukwTeeNzX\",\"event\":\"payment.captured\",\"contains\":[\"payment\"],\"payload\":{\"payment\":{\"entity\":{\"id\":\"pay_TrJYWrzA5AUFoV\",\"entity\":\"payment\",\"amount\":94395,\"currency\":\"INR\",\"status\":\"captured\",\"order_id\":\"order_TrJYBELSsrlm29\",\"invoice_id\":null,\"international\":false,\"method\":\"upi\",\"amount_refunded\":0,\"refund_status\":null,\"captured\":true,\"description\":\"Order PF-KFZ3JQDUTAGB\",\"card_id\":null,\"bank\":null,\"wallet\":null,\"vpa\":\"saikiran@ptyes\",\"email\":\"saikiranavusula89@gmail.com\",\"contact\":\"+919866337105\",\"notes\":{\"order_no\":\"PF-KFZ3JQDUTAGB\"},\"fee\":0,\"tax\":0,\"error_code\":null,\"error_description\":null,\"error_source\":null,\"error_step\":null,\"error_reason\":null,\"acquirer_data\":{\"rrn\":\"938285271051\",\"upi_transaction_id\":\"A7D02E316BF1F5D2877148BA3A143FCA\"},\"created_at\":1792750807,\"reward\":null,\"late_authorized\":false,\"upi\":{\"vpa\":\"saikiran@ptyes\",\"flow\":\"collect\"},\"base_amount\":94395}}},\"created_at\":1792750808}', '2026-10-23 10:20:09'),
(76, 'evt_4292d185e81c7ee11ace1dc457c771e0e8520eeb62bb2d06', 'order.paid', 'order_TrJYBELSsrlm29', 'pay_TrJYWrzA5AUFoV', 0, 94395, 'INR', 0, 'Invalid signature', '{\"entity\":\"event\",\"account_id\":\"acc_TnNhPukwTeeNzX\",\"event\":\"order.paid\",\"contains\":[\"payment\",\"order\"],\"payload\":{\"payment\":{\"entity\":{\"id\":\"pay_TrJYWrzA5AUFoV\",\"entity\":\"payment\",\"amount\":94395,\"currency\":\"INR\",\"status\":\"captured\",\"order_id\":\"order_TrJYBELSsrlm29\",\"invoice_id\":null,\"international\":false,\"method\":\"upi\",\"amount_refunded\":0,\"refund_status\":null,\"captured\":true,\"description\":\"Order PF-KFZ3JQDUTAGB\",\"card_id\":null,\"bank\":null,\"wallet\":null,\"vpa\":\"saikiran@ptyes\",\"email\":\"saikiranavusula89@gmail.com\",\"contact\":\"+919866337105\",\"notes\":{\"order_no\":\"PF-KFZ3JQDUTAGB\"},\"fee\":0,\"tax\":0,\"error_code\":null,\"error_description\":null,\"error_source\":null,\"error_step\":null,\"error_reason\":null,\"acquirer_data\":{\"rrn\":\"938285271051\",\"upi_transaction_id\":\"A7D02E316BF1F5D2877148BA3A143FCA\"},\"created_at\":1792750807,\"reward\":null,\"authorized_at\":1792750808,\"auto_captured\":true,\"captured_at\":1792750808,\"late_authorized\":false,\"upi\":{\"vpa\":\"saikiran@ptyes\",\"flow\":\"collect\"}}},\"order\":{\"entity\":{\"id\":\"order_TrJYBELSsrlm29\",\"entity\":\"order\",\"amount\":94395,\"amount_paid\":94395,\"amount_due\":0,\"currency\":\"INR\",\"receipt\":\"PF-KFZ3JQDUTAGB\",\"offer_id\":null,\"status\":\"paid\",\"attempts\":1,\"notes\":{\"order_no\":\"PF-KFZ3JQDUTAGB\"},\"created_at\":1792750787,\"description\":null,\"checkout\":null}}},\"created_at\":1792750808}', '2026-10-23 10:20:09'),
(79, 'evt_3ab41190c9251e8a116cf99f03a89c6b0465d4610a495118', 'payment.captured', 'order_TrK4AT0ujUpPYS', 'pay_TrK660XdxP6oLv', 0, 136395, 'INR', 0, 'Invalid signature', '{\"entity\":\"event\",\"account_id\":\"acc_TnNhPukwTeeNzX\",\"event\":\"payment.captured\",\"contains\":[\"payment\"],\"payload\":{\"payment\":{\"entity\":{\"id\":\"pay_TrK660XdxP6oLv\",\"entity\":\"payment\",\"amount\":136395,\"currency\":\"INR\",\"status\":\"captured\",\"order_id\":\"order_TrK4AT0ujUpPYS\",\"invoice_id\":null,\"international\":false,\"method\":\"upi\",\"amount_refunded\":0,\"refund_status\":null,\"captured\":true,\"description\":\"Order PF-MGQTYWAYRHGY\",\"card_id\":null,\"bank\":null,\"wallet\":null,\"vpa\":\"success@razorpay\",\"email\":\"saikiranavusula89@gmail.com\",\"contact\":\"+919866337105\",\"notes\":{\"order_no\":\"PF-MGQTYWAYRHGY\"},\"fee\":0,\"tax\":0,\"error_code\":null,\"error_description\":null,\"error_source\":null,\"error_step\":null,\"error_reason\":null,\"acquirer_data\":{\"rrn\":\"517572040685\",\"upi_transaction_id\":\"940A3874C3AA57E0E94BA578BEFCFF4B\"},\"created_at\":1792752714,\"reward\":null,\"late_authorized\":false,\"upi\":{\"vpa\":\"success@razorpay\",\"flow\":\"intent\"},\"base_amount\":136395}}},\"created_at\":1792752716}', '2026-10-23 10:51:56'),
(80, 'evt_aed471cd6e70647880ca86f834fba7adc27b423980ec0494', 'order.paid', 'order_TrK4AT0ujUpPYS', 'pay_TrK660XdxP6oLv', 0, 136395, 'INR', 0, 'Invalid signature', '{\"entity\":\"event\",\"account_id\":\"acc_TnNhPukwTeeNzX\",\"event\":\"order.paid\",\"contains\":[\"payment\",\"order\"],\"payload\":{\"payment\":{\"entity\":{\"id\":\"pay_TrK660XdxP6oLv\",\"entity\":\"payment\",\"amount\":136395,\"currency\":\"INR\",\"status\":\"captured\",\"order_id\":\"order_TrK4AT0ujUpPYS\",\"invoice_id\":null,\"international\":false,\"method\":\"upi\",\"amount_refunded\":0,\"refund_status\":null,\"captured\":true,\"description\":\"Order PF-MGQTYWAYRHGY\",\"card_id\":null,\"bank\":null,\"wallet\":null,\"vpa\":\"success@razorpay\",\"email\":\"saikiranavusula89@gmail.com\",\"contact\":\"+919866337105\",\"notes\":{\"order_no\":\"PF-MGQTYWAYRHGY\"},\"fee\":0,\"tax\":0,\"error_code\":null,\"error_description\":null,\"error_source\":null,\"error_step\":null,\"error_reason\":null,\"acquirer_data\":{\"rrn\":\"517572040685\",\"upi_transaction_id\":\"940A3874C3AA57E0E94BA578BEFCFF4B\"},\"created_at\":1792752714,\"reward\":null,\"authorized_at\":1792752715,\"auto_captured\":true,\"captured_at\":1792752715,\"late_authorized\":false,\"upi\":{\"vpa\":\"success@razorpay\",\"flow\":\"intent\"}}},\"order\":{\"entity\":{\"id\":\"order_TrK4AT0ujUpPYS\",\"entity\":\"order\",\"amount\":136395,\"amount_paid\":136395,\"amount_due\":0,\"currency\":\"INR\",\"receipt\":\"PF-MGQTYWAYRHGY\",\"offer_id\":null,\"status\":\"paid\",\"attempts\":1,\"notes\":{\"order_no\":\"PF-MGQTYWAYRHGY\"},\"created_at\":1792752604,\"description\":null,\"checkout\":null}}},\"created_at\":1792752716}', '2026-10-23 10:51:56');

-- --------------------------------------------------------

--
-- Table structure for table `razorpay_orders`
--

CREATE TABLE `razorpay_orders` (
  `id` bigint UNSIGNED NOT NULL,
  `local_reference` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `customer_id` bigint UNSIGNED DEFAULT NULL,
  `customer_code` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `txn_reference` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `buyer_name` varchar(180) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `rzp_order_id` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `rzp_payment_id` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `amount_paise` bigint UNSIGNED NOT NULL,
  `captured_amount_paise` bigint UNSIGNED DEFAULT NULL,
  `currency` char(3) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'INR',
  `status` enum('CREATED','PENDING','PAID','FAILED','CANCELLED','REVIEW') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'CREATED',
  `verified` tinyint(1) NOT NULL DEFAULT '0',
  `verification_source` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `verification_note` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `method` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(190) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `contact` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `notes_json` text COLLATE utf8mb4_unicode_ci,
  `live_mode` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `paid_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `razorpay_orders`
--

INSERT INTO `razorpay_orders` (`id`, `local_reference`, `customer_id`, `customer_code`, `txn_reference`, `buyer_name`, `rzp_order_id`, `rzp_payment_id`, `amount_paise`, `captured_amount_paise`, `currency`, `status`, `verified`, `verification_source`, `verification_note`, `method`, `email`, `contact`, `notes_json`, `live_mode`, `created_at`, `updated_at`, `paid_at`) VALUES
(3, 'RZP-CI009988887-771E2663D2D5', 7, 'CI009988887', NULL, 'Uncle test', 'order_TqTIHEt4MIFrXW', 'pay_TqTIpZv5vaxtbi', 100, 100, 'INR', 'PAID', 1, 'WEBHOOK', 'Verified capture', 'upi', 'basireddykarthikk551@gmail.com', '+919398907446', '{\"yeedipay_reference\":\"RZP-CI009988887-771E2663D2D5\",\"customer_code\":\"CI009988887\",\"payer_name\":\"Uncle test\",\"payer_contact\":\"1234945944\"}', 1, '2026-10-21 07:12:40', '2026-10-21 07:13:50', '2026-10-21 07:13:50'),
(4, 'RZP-CI009988887-001C02048C94', 7, 'CI009988887', NULL, 'Uncle test', 'order_TqTk5rJT7wihR9', NULL, 10000, NULL, 'INR', 'CREATED', 0, NULL, NULL, NULL, NULL, NULL, '{\"yeedipay_reference\":\"RZP-CI009988887-001C02048C94\",\"customer_code\":\"CI009988887\",\"payer_name\":\"Uncle test\",\"payer_contact\":\"\"}', 1, '2026-10-21 07:39:00', '2026-10-21 07:39:00', NULL),
(5, 'RZP-CI009988887-209BD902145A', 7, 'CI009988887', NULL, 'Uncle test', 'order_TqTkSNALpOnZel', NULL, 100, NULL, 'INR', 'CREATED', 0, NULL, NULL, NULL, NULL, NULL, '{\"yeedipay_reference\":\"RZP-CI009988887-209BD902145A\",\"customer_code\":\"CI009988887\",\"payer_name\":\"Uncle test\",\"payer_contact\":\"\"}', 1, '2026-10-21 07:39:20', '2026-10-21 07:39:20', NULL),
(6, 'RZP-CI009988887-47DF0B54C6FA', 7, 'CI009988887', NULL, 'Uncle test', 'order_TqTl1GVQpXmJeU', 'pay_TqTl6jhoT9kkF1', 200, 200, 'INR', 'PAID', 1, 'WEBHOOK', 'Verified capture', 'upi', 'basireddykarthikk551@gmail.com', '+919398907446', '{\"yeedipay_reference\":\"RZP-CI009988887-47DF0B54C6FA\",\"customer_code\":\"CI009988887\",\"payer_name\":\"Uncle test\",\"payer_contact\":\"\"}', 1, '2026-10-21 07:39:52', '2026-10-21 07:40:13', '2026-10-21 07:40:13'),
(7, 'RZP-CUST0010-0FCCCB34CF5E', 5, 'CUST0010', NULL, 'Super Chefs', 'order_TqTp3i7AdSARJU', 'pay_TqTp9UJ1gRDT9Q', 100, 100, 'INR', 'PAID', 1, 'WEBHOOK', 'Verified capture', 'upi', 'basireddykarthikk551@gmail.com', '+919398907446', '{\"yeedipay_reference\":\"RZP-CUST0010-0FCCCB34CF5E\",\"customer_code\":\"CUST0010\",\"payer_name\":\"Super Chefs\",\"payer_contact\":\"\"}', 1, '2026-10-21 07:43:42', '2026-10-21 07:44:47', '2026-10-21 07:44:47'),
(8, 'RZP-CUST0010-1E311504DC0C', 5, 'CUST0010', NULL, 'Super Chefs', 'order_TqTt740xK16Jwp', NULL, 100, NULL, 'INR', 'CREATED', 0, NULL, NULL, NULL, NULL, NULL, '{\"yeedipay_reference\":\"RZP-CUST0010-1E311504DC0C\",\"customer_code\":\"CUST0010\",\"payer_name\":\"Super Chefs\",\"payer_contact\":\"\"}', 1, '2026-10-21 07:47:32', '2026-10-21 07:47:32', NULL),
(9, 'RZP-CUST0010-558CB83B757C', 5, 'CUST0010', NULL, 'Super Chefs', 'order_TqU9OuzPzOuUjc', 'pay_TqU9UvZdQTXZ8Z', 100, 100, 'INR', 'PAID', 1, 'WEBHOOK', 'Verified capture', 'upi', 'basireddykarthikk551@gmail.com', '+919398907446', '{\"yeedipay_reference\":\"RZP-CUST0010-558CB83B757C\",\"customer_code\":\"CUST0010\",\"payer_name\":\"Super Chefs\",\"payer_contact\":\"\"}', 1, '2026-10-21 08:02:57', '2026-10-21 08:03:22', '2026-10-21 08:03:22'),
(10, 'RZP-CI009988887-289C5F67B870', 7, 'CI009988887', NULL, 'Uncle test', 'order_TqUFxv9jJNKlCg', 'pay_TqUG6mV408VlNQ', 100, 100, 'INR', 'PAID', 1, 'WEBHOOK', 'Verified capture', 'upi', 'basireddykarthikk551@gmail.com', '+919398907446', '{\"yeedipay_reference\":\"RZP-CI009988887-289C5F67B870\",\"customer_code\":\"CI009988887\",\"payer_name\":\"Uncle test\",\"payer_contact\":\"\"}', 1, '2026-10-21 08:09:10', '2026-10-21 08:09:28', '2026-10-21 08:09:28'),
(11, 'RZP-CUST0010-CF6B0284F839', 5, 'CUST0010', NULL, 'Super Chefs', 'order_TqUHqta6NmBxyn', 'pay_TqUI0xD8EA8AiK', 10000, 10000, 'INR', 'PAID', 1, 'WEBHOOK', 'Verified capture', 'upi', 'kujuduagro@gmail.com', '+917672006760', '{\"yeedipay_reference\":\"RZP-CUST0010-CF6B0284F839\",\"customer_code\":\"CUST0010\",\"payer_name\":\"Super Chefs\",\"payer_contact\":\"\"}', 1, '2026-10-21 08:10:57', '2026-10-21 08:11:16', '2026-10-21 08:11:16'),
(12, 'RZP-CUST0010-165C2240B993', 5, 'CUST0010', NULL, 'Super Chefs', 'order_TqUIAsLKizlhgX', 'pay_TqUIPCmsCZRfc4', 100, 100, 'INR', 'PAID', 1, 'WEBHOOK', 'Verified capture', 'upi', 'basireddykarthik551@gmail.com', '+919398907446', '{\"yeedipay_reference\":\"RZP-CUST0010-165C2240B993\",\"customer_code\":\"CUST0010\",\"payer_name\":\"Super Chefs\",\"payer_contact\":\"\"}', 1, '2026-10-21 08:11:16', '2026-10-21 08:11:52', '2026-10-21 08:11:52'),
(13, 'RZP-CUST0010-F451AB13F6E4', 5, 'CUST0010', NULL, 'Super Chefs', 'order_TqUVR8kPHdY0p7', 'pay_TqUVY3eYMNwGfn', 1000, 1000, 'INR', 'PAID', 1, 'WEBHOOK', 'Verified capture', 'upi', 'kujuduagro@gmail.com', '+917672006760', '{\"yeedipay_reference\":\"RZP-CUST0010-F451AB13F6E4\",\"customer_code\":\"CUST0010\",\"payer_name\":\"Super Chefs\",\"payer_contact\":\"\"}', 1, '2026-10-21 08:23:49', '2026-10-21 08:24:03', '2026-10-21 08:24:03'),
(14, 'RZP-CUST0010-44D99819FE69', 5, 'CUST0010', NULL, 'Super Chefs', 'order_TqUqm0SsJCm7YJ', NULL, 10000, NULL, 'INR', 'CREATED', 0, NULL, NULL, NULL, NULL, NULL, '{\"yeedipay_reference\":\"RZP-CUST0010-44D99819FE69\",\"customer_code\":\"CUST0010\",\"payer_name\":\"Super Chefs\",\"payer_contact\":\"\"}', 1, '2026-10-21 08:44:01', '2026-10-21 08:44:01', NULL),
(15, 'RZP-CUST0010-D8400DB96550', 5, 'CUST0010', NULL, 'Super Chefs', 'order_TqUtXtmpWE4ZVO', 'pay_TqUtrxFo859FwN', 10000, NULL, 'INR', 'FAILED', 0, 'WEBHOOK', 'Payment failed at Razorpay', 'upi', 'clint@gmail.com', '+919989586563', '{\"yeedipay_reference\":\"RZP-CUST0010-D8400DB96550\",\"customer_code\":\"CUST0010\",\"payer_name\":\"Super Chefs\",\"payer_contact\":\"\"}', 1, '2026-10-21 08:46:38', '2026-10-21 08:58:39', NULL),
(16, 'RZP-CUST0010-22E634CF91DB', 5, 'CUST0010', NULL, 'Super Chefs', 'order_TqUtZDshZd5BjM', NULL, 10000, NULL, 'INR', 'CREATED', 0, NULL, NULL, NULL, NULL, NULL, '{\"yeedipay_reference\":\"RZP-CUST0010-22E634CF91DB\",\"customer_code\":\"CUST0010\",\"payer_name\":\"Super Chefs\",\"payer_contact\":\"\"}', 1, '2026-10-21 08:46:40', '2026-10-21 08:46:40', NULL),
(17, 'RZP-CIS83489589845-57244797C1CE', 9, 'CIS83489589845', NULL, 'uncle test 3', 'order_TqZ0uITt1OgzBt', 'pay_TqZ1BpNL3hDTUu', 100, 100, 'INR', 'PAID', 1, 'WEBHOOK', 'Verified capture', 'upi', 'basireddykarthikk551@gmail.com', '+919398907446', '{\"yeedipay_reference\":\"RZP-CIS83489589845-57244797C1CE\",\"customer_code\":\"CIS83489589845\",\"payer_name\":\"uncle test 3\",\"payer_contact\":\"\"}', 1, '2026-10-21 12:48:23', '2026-10-21 12:48:51', '2026-10-21 12:48:51'),
(18, 'RZP-CIS83489589845-CA47A945DB84', 9, 'CIS83489589845', NULL, 'uncle test 3', 'order_TqZ5dm7iYG0XE3', NULL, 100, NULL, 'INR', 'CREATED', 0, NULL, NULL, NULL, NULL, NULL, '{\"yeedipay_reference\":\"RZP-CIS83489589845-CA47A945DB84\",\"customer_code\":\"CIS83489589845\",\"payer_name\":\"uncle test 3\",\"payer_contact\":\"\"}', 1, '2026-10-21 12:52:52', '2026-10-21 12:52:52', NULL),
(19, 'RZP-CIS83489589845-ADBF7B8E06C4', 9, 'CIS83489589845', NULL, 'uncle test 3', 'order_TqZE288KT798xK', NULL, 10000, NULL, 'INR', 'CREATED', 0, NULL, NULL, NULL, NULL, NULL, '{\"yeedipay_reference\":\"RZP-CIS83489589845-ADBF7B8E06C4\",\"customer_code\":\"CIS83489589845\",\"payer_name\":\"uncle test 3\",\"payer_contact\":\"\"}', 1, '2026-10-21 13:00:49', '2026-10-21 13:00:49', NULL),
(20, 'RZP-CIDF894389589893-5F19A3743CC4', 10, 'CIDF894389589893', NULL, 'uncle tst 4', 'order_TqZqGjfqEkEdqA', 'pay_TqZqhOQ9c7gQzU', 100, NULL, 'INR', 'FAILED', 0, 'WEBHOOK', 'Payment failed at Razorpay', 'upi', 'basireddykarthikk551@gmail.com', '+919398907446', '{\"yeedipay_reference\":\"RZP-CIDF894389589893-5F19A3743CC4\",\"customer_code\":\"CIDF894389589893\",\"payer_name\":\"uncle tst 4\",\"payer_contact\":\"\"}', 1, '2026-10-21 13:37:00', '2026-10-21 13:37:40', NULL),
(21, 'RZP-CIDF894389589893-22D3E0EA82CB', 10, 'CIDF894389589893', NULL, 'uncle tst 4', 'order_Tqa4cqrmwxJ4js', NULL, 10000, NULL, 'INR', 'CREATED', 0, NULL, NULL, NULL, NULL, NULL, '{\"yeedipay_reference\":\"RZP-CIDF894389589893-22D3E0EA82CB\",\"customer_code\":\"CIDF894389589893\",\"payer_name\":\"uncle tst 4\",\"payer_contact\":\"\"}', 1, '2026-10-21 13:50:36', '2026-10-21 13:50:36', NULL),
(22, 'RZP-CUST0010-D1BE4BCEDEF8', 5, 'CUST0010', NULL, 'Super Chefs', 'order_Tqa80OjIhjJlGF', NULL, 10000, NULL, 'INR', 'CREATED', 0, NULL, NULL, NULL, NULL, NULL, '{\"yeedipay_reference\":\"RZP-CUST0010-D1BE4BCEDEF8\",\"customer_code\":\"CUST0010\",\"payer_name\":\"Super Chefs\",\"payer_contact\":\"\"}', 1, '2026-10-21 13:53:48', '2026-10-21 13:53:48', NULL),
(23, 'RZP-CUST0010-0B1F6D6E6A23', 5, 'CUST0010', NULL, 'Super Chefs', 'order_TqazPFNpyvy4kU', 'pay_TqazWkp1Vm2XDC', 1000, 1000, 'INR', 'PAID', 1, 'WEBHOOK', 'Verified capture', 'upi', 'kujuduagro@gmail.com', '+917672006760', '{\"yeedipay_reference\":\"RZP-CUST0010-0B1F6D6E6A23\",\"customer_code\":\"CUST0010\",\"payer_name\":\"Super Chefs\",\"payer_contact\":\"\"}', 1, '2026-10-21 14:44:21', '2026-10-21 14:44:36', '2026-10-21 14:44:36'),
(24, 'RZP-CUST0010-98119F00D56A', 5, 'CUST0010', NULL, 'Super Chefs', 'order_Tqb0TxhZIbwLPj', 'pay_Tqb0bJIKbOg4RY', 2300, 2300, 'INR', 'PAID', 1, 'WEBHOOK', 'Verified capture', 'upi', 'kujuduagro@gmail.com', '+917672006760', '{\"yeedipay_reference\":\"RZP-CUST0010-98119F00D56A\",\"customer_code\":\"CUST0010\",\"payer_name\":\"Super Chefs\",\"payer_contact\":\"\"}', 1, '2026-10-21 14:45:22', '2026-10-21 14:45:36', '2026-10-21 14:45:36'),
(25, 'RZP-CIDF894389589893-F7BE7A16E5B3', 10, 'CIDF894389589893', NULL, 'uncle tst 4', 'order_TqeIycuaH6G48B', NULL, 10000, NULL, 'INR', 'CREATED', 0, NULL, NULL, NULL, NULL, NULL, '{\"yeedipay_reference\":\"RZP-CIDF894389589893-F7BE7A16E5B3\",\"customer_code\":\"CIDF894389589893\",\"payer_name\":\"uncle tst 4\",\"payer_contact\":\"\"}', 1, '2026-10-21 17:58:57', '2026-10-21 17:58:57', NULL),
(26, 'RZP-CIDF894389589893-3A6CE2CB4987', 10, 'CIDF894389589893', NULL, 'uncle tst 4', 'order_TqeMnRw8epAsrG', NULL, 100, NULL, 'INR', 'CREATED', 0, NULL, NULL, NULL, NULL, NULL, '{\"yeedipay_reference\":\"RZP-CIDF894389589893-3A6CE2CB4987\",\"customer_code\":\"CIDF894389589893\",\"payer_name\":\"uncle tst 4\",\"payer_contact\":\"\"}', 1, '2026-10-21 18:02:34', '2026-10-21 18:02:34', NULL),
(27, 'RZP-CUST0010-F829E77C3FA4', 5, 'CUST0010', NULL, 'Super Chefs', 'order_TqecrkN0XgXzHJ', 'pay_Tqed2SnGvcmSXa', 100, 100, 'INR', 'PAID', 1, 'WEBHOOK', 'Verified capture', 'upi', 'basireddykarthik551@gmail.com', '+919398907446', '{\"yeedipay_reference\":\"RZP-CUST0010-F829E77C3FA4\",\"customer_code\":\"CUST0010\",\"payer_name\":\"Super Chefs\",\"payer_contact\":\"\"}', 1, '2026-10-21 18:17:47', '2026-10-21 18:18:25', '2026-10-21 18:18:25'),
(28, 'RZP-CIDF894389589893-5D9EC698004A', 10, 'CIDF894389589893', NULL, 'uncle tst 4', 'order_TqeuYzLs9qcumR', NULL, 100, NULL, 'INR', 'CREATED', 0, NULL, NULL, NULL, NULL, NULL, '{\"yeedipay_reference\":\"RZP-CIDF894389589893-5D9EC698004A\",\"customer_code\":\"CIDF894389589893\",\"payer_name\":\"uncle tst 4\",\"payer_contact\":\"\"}', 1, '2026-10-21 18:34:32', '2026-10-21 18:34:32', NULL),
(29, 'RZP-CIDF894389589893-8C5A404C2F5D', 10, 'CIDF894389589893', NULL, 'uncle tst 4', 'order_Tqf9uBUE9qLyML', NULL, 100, NULL, 'INR', 'CREATED', 0, NULL, NULL, NULL, NULL, NULL, '{\"yeedipay_reference\":\"RZP-CIDF894389589893-8C5A404C2F5D\",\"customer_code\":\"CIDF894389589893\",\"payer_name\":\"uncle tst 4\",\"payer_contact\":\"\"}', 1, '2026-10-21 18:49:04', '2026-10-21 18:49:04', NULL),
(30, 'RZP-CIDF894389589893-2875383B6488', 10, 'CIDF894389589893', NULL, 'uncle tst 4', 'order_TqfAPXPAkRpFIg', NULL, 100, NULL, 'INR', 'CREATED', 0, NULL, NULL, NULL, NULL, NULL, '{\"yeedipay_reference\":\"RZP-CIDF894389589893-2875383B6488\",\"customer_code\":\"CIDF894389589893\",\"payer_name\":\"uncle tst 4\",\"payer_contact\":\"\"}', 1, '2026-10-21 18:49:32', '2026-10-21 18:49:32', NULL),
(31, 'RZP-CIDF894389589893-26FC64DFBE7C', 10, 'CIDF894389589893', NULL, 'uncle tst 4', 'order_TqfARUnPbBT0vw', NULL, 100, NULL, 'INR', 'CREATED', 0, NULL, NULL, NULL, NULL, NULL, '{\"yeedipay_reference\":\"RZP-CIDF894389589893-26FC64DFBE7C\",\"customer_code\":\"CIDF894389589893\",\"payer_name\":\"uncle tst 4\",\"payer_contact\":\"\"}', 1, '2026-10-21 18:49:34', '2026-10-21 18:49:34', NULL),
(32, 'RZP-CIDF894389589893-81DD41B5A771', 10, 'CIDF894389589893', NULL, 'uncle tst 4', 'order_TqfATbezZb0sqW', NULL, 100, NULL, 'INR', 'CREATED', 0, NULL, NULL, NULL, NULL, NULL, '{\"yeedipay_reference\":\"RZP-CIDF894389589893-81DD41B5A771\",\"customer_code\":\"CIDF894389589893\",\"payer_name\":\"uncle tst 4\",\"payer_contact\":\"\"}', 1, '2026-10-21 18:49:36', '2026-10-21 18:49:36', NULL),
(33, 'RZP-CIDF894389589893-0EA7EB74E96B', 10, 'CIDF894389589893', NULL, 'uncle tst 4', 'order_TqfDsUCsxOpSW2', NULL, 10000, NULL, 'INR', 'CREATED', 0, NULL, NULL, NULL, NULL, NULL, '{\"yeedipay_reference\":\"RZP-CIDF894389589893-0EA7EB74E96B\",\"customer_code\":\"CIDF894389589893\",\"payer_name\":\"uncle tst 4\",\"payer_contact\":\"\"}', 1, '2026-10-21 18:52:49', '2026-10-21 18:52:49', NULL),
(34, 'RZP-CIDF894389589893-0A6E2CDB8B85', 10, 'CIDF894389589893', NULL, 'uncle tst 4', 'order_TqfHJ9sESRfq1G', NULL, 10000, NULL, 'INR', 'CREATED', 0, NULL, NULL, NULL, NULL, NULL, '{\"yeedipay_reference\":\"RZP-CIDF894389589893-0A6E2CDB8B85\",\"customer_code\":\"CIDF894389589893\",\"payer_name\":\"uncle tst 4\",\"payer_contact\":\"\"}', 1, '2026-10-21 18:56:04', '2026-10-21 18:56:04', NULL),
(35, 'RZP-CIDF894389589893-0E845C98351D', 10, 'CIDF894389589893', NULL, 'uncle tst 4', 'order_TqfHdTz3sgFYvs', 'pay_TqfHzajqZNGhAs', 100, 100, 'INR', 'PAID', 1, 'WEBHOOK', 'Verified capture', 'upi', 'basireddykarthik551@gmail.com', '+919398907446', '{\"yeedipay_reference\":\"RZP-CIDF894389589893-0E845C98351D\",\"customer_code\":\"CIDF894389589893\",\"payer_name\":\"uncle tst 4\",\"payer_contact\":\"\"}', 1, '2026-10-21 18:56:23', '2026-10-21 18:57:00', '2026-10-21 18:57:00'),
(36, 'RZP-CIDF894389589893-75A397C4B32B', 10, 'CIDF894389589893', NULL, 'uncle tst 4', 'order_TqoaqZXLLOyLEi', 'pay_Tqob6xA74w2He1', 100, 100, 'INR', 'PAID', 1, 'WEBHOOK', 'Verified capture', 'upi', 'basireddykarthikk551@gmail.com', '+919398907446', '{\"yeedipay_reference\":\"RZP-CIDF894389589893-75A397C4B32B\",\"customer_code\":\"CIDF894389589893\",\"payer_name\":\"uncle tst 4\",\"payer_contact\":\"\"}', 1, '2026-10-22 04:02:49', '2026-10-22 04:03:19', '2026-10-22 04:03:19'),
(37, 'RZP-CIDF894389589893-B5DC5B09FF67', 10, 'CIDF894389589893', NULL, 'uncle tst 4', 'order_TqocC2Ar9OI2b5', 'pay_TqocJ2k1cgWebz', 200, 200, 'INR', 'PAID', 1, 'WEBHOOK', 'Verified capture', 'upi', 'basireddykarthikk551@gmail.com', '+919398907446', '{\"yeedipay_reference\":\"RZP-CIDF894389589893-B5DC5B09FF67\",\"customer_code\":\"CIDF894389589893\",\"payer_name\":\"uncle tst 4\",\"payer_contact\":\"\"}', 1, '2026-10-22 04:04:05', '2026-10-22 04:04:22', '2026-10-22 04:04:22'),
(38, 'RZP-CIK9392848928934-2E2B169189C7', 11, 'CIK9392848928934', NULL, 'kakuzuSAMA', 'order_TqpgsfrDRI2aft', 'pay_Tqph1vKFJNHPEc', 100, 100, 'INR', 'PAID', 1, 'WEBHOOK', 'Verified capture', 'upi', 'basireddykarthikk551@gmail.com', '+919398907446', '{\"yeedipay_reference\":\"RZP-CIK9392848928934-2E2B169189C7\",\"customer_code\":\"CIK9392848928934\",\"payer_name\":\"kakuzuSAMA\",\"payer_contact\":\"\"}', 1, '2026-10-22 05:07:13', '2026-10-22 05:07:36', '2026-10-22 05:07:36'),
(39, 'RZP-C299392-4BF5D152B5E5', 4, 'C299392', NULL, 'mamiya', 'order_TqpiugbnaPrfZB', 'pay_Tqpj51v1ma4dCC', 100, 100, 'INR', 'PAID', 1, 'WEBHOOK', 'Verified capture', 'upi', 'basireddykarthikk551@gmail.com', '+919398907446', '{\"yeedipay_reference\":\"RZP-C299392-4BF5D152B5E5\",\"customer_code\":\"C299392\",\"payer_name\":\"mamiya\",\"payer_contact\":\"\"}', 1, '2026-10-22 05:09:08', '2026-10-22 05:09:33', '2026-10-22 05:09:33'),
(40, 'RZP-CIAS9023498934-69F6274ECABE', 12, 'CIAS9023498934', NULL, 'ramsam', 'order_Tqq1joMcHWbTb4', 'pay_Tqq1wKGOKkslFY', 100, 100, 'INR', 'PAID', 1, 'WEBHOOK', 'Verified capture', 'upi', 'basireddykarthikk551@gmail.com', '+919398907446', '{\"yeedipay_reference\":\"RZP-CIAS9023498934-69F6274ECABE\",\"customer_code\":\"CIAS9023498934\",\"payer_name\":\"ramsam\",\"payer_contact\":\"\"}', 1, '2026-10-22 05:26:58', '2026-10-22 05:27:23', '2026-10-22 05:27:23'),
(41, 'RZP-CIDF894389589893-ED0B2E1B638F', 10, 'CIDF894389589893', NULL, 'uncle tst 4', 'order_TrD2XfUnRKuYAp', 'pay_TrD2jpP3RGuOsf', 100, 100, 'INR', 'PAID', 1, 'WEBHOOK', 'Verified capture', 'upi', 'basireddykarthikk551@gmail.com', '+919398907446', '{\"yeedipay_reference\":\"RZP-CIDF894389589893-ED0B2E1B638F\",\"customer_code\":\"CIDF894389589893\",\"payer_name\":\"uncle tst 4\",\"payer_contact\":\"\"}', 1, '2026-10-23 03:57:40', '2026-10-23 03:58:01', '2026-10-23 03:58:01'),
(42, 'RZP-CGH4345345345-6DC03155A264', 13, 'CGH4345345345', NULL, 'lollGames', 'order_TrEhuLvhqMrWVV', NULL, 10000, NULL, 'INR', 'CREATED', 0, NULL, NULL, NULL, NULL, NULL, '{\"yeedipay_reference\":\"RZP-CGH4345345345-6DC03155A264\",\"customer_code\":\"CGH4345345345\",\"payer_name\":\"lollGames\",\"payer_contact\":\"\"}', 1, '2026-10-23 05:35:32', '2026-10-23 05:35:32', NULL),
(43, 'RZP-CGH4345345345-8547DF2C22E7', 13, 'CGH4345345345', NULL, 'lollGames', 'order_TrEnysW9hNdqfQ', NULL, 10000, NULL, 'INR', 'CREATED', 0, NULL, NULL, NULL, NULL, NULL, '{\"yeedipay_reference\":\"RZP-CGH4345345345-8547DF2C22E7\",\"customer_code\":\"CGH4345345345\",\"payer_name\":\"lollGames\",\"payer_contact\":\"\"}', 1, '2026-10-23 05:41:17', '2026-10-23 05:41:17', NULL),
(44, 'RZP-CGH4345345345-BF6DEA02E37D', 13, 'CGH4345345345', NULL, 'lollGames', 'order_TrExMD3IYR9V9x', NULL, 10000, NULL, 'INR', 'CREATED', 0, NULL, NULL, NULL, NULL, NULL, '{\"yeedipay_reference\":\"RZP-CGH4345345345-BF6DEA02E37D\",\"customer_code\":\"CGH4345345345\",\"payer_name\":\"lollGames\",\"payer_contact\":\"\"}', 1, '2026-10-23 05:50:09', '2026-10-23 05:50:09', NULL),
(45, 'RZP-CGH4345345345-86D2D4B0E416', 13, 'CGH4345345345', NULL, 'lollGames', 'order_TrFQcLRgyGvrRw', 'pay_TrFQp2PuRHA3Ar', 4900, 4900, 'INR', 'PAID', 1, 'WEBHOOK', 'Verified capture', 'upi', 'basireddykarthikk551@gmail.com', '+919398907446', '{\"yeedipay_reference\":\"RZP-CGH4345345345-86D2D4B0E416\",\"customer_code\":\"CGH4345345345\",\"payer_name\":\"lollGames\",\"payer_contact\":\"\"}', 1, '2026-10-23 06:17:51', '2026-10-23 06:18:14', '2026-10-23 06:18:14'),
(46, 'RZP-CGH4345345345-64784C3FE659', 13, 'CGH4345345345', NULL, 'lollGames', 'order_TrFUoN70x3bGXX', NULL, 4900, NULL, 'INR', 'CREATED', 0, NULL, NULL, NULL, NULL, NULL, '{\"yeedipay_reference\":\"RZP-CGH4345345345-64784C3FE659\",\"customer_code\":\"CGH4345345345\",\"payer_name\":\"lollGames\",\"payer_contact\":\"\"}', 1, '2026-10-23 06:21:49', '2026-10-23 06:21:49', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `razorpay_settings`
--

CREATE TABLE `razorpay_settings` (
  `id` tinyint UNSIGNED NOT NULL DEFAULT '1',
  `enabled` tinyint(1) NOT NULL DEFAULT '0',
  `live_mode` tinyint(1) NOT NULL DEFAULT '0',
  `key_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `key_secret_encrypted` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `webhook_secret_encrypted` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `currency` char(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'INR',
  `button_label` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'YEEDIPAY Payment',
  `min_amount` decimal(14,2) NOT NULL DEFAULT '1.00',
  `max_amount` decimal(14,2) NOT NULL DEFAULT '100000.00',
  `webhook_configured` tinyint(1) NOT NULL DEFAULT '0',
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `razorpay_settings`
--

INSERT INTO `razorpay_settings` (`id`, `enabled`, `live_mode`, `key_id`, `key_secret_encrypted`, `webhook_secret_encrypted`, `currency`, `button_label`, `min_amount`, `max_amount`, `webhook_configured`, `updated_at`) VALUES
(1, 0, 0, '', NULL, NULL, 'INR', 'YEEDIPAY Payment', 1.00, 100000.00, 0, '2026-10-23 10:59:07');

-- --------------------------------------------------------

--
-- Table structure for table `settlements`
--

CREATE TABLE `settlements` (
  `id` bigint UNSIGNED NOT NULL,
  `reference` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `range_start` date NOT NULL,
  `range_end` date NOT NULL,
  `txn_count` int NOT NULL DEFAULT '0',
  `gross_amount` decimal(14,2) NOT NULL DEFAULT '0.00',
  `fee_amount` decimal(14,2) NOT NULL DEFAULT '0.00',
  `tax_amount` decimal(14,2) NOT NULL DEFAULT '0.00',
  `net_amount` decimal(14,2) NOT NULL DEFAULT '0.00',
  `status` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'REQUESTED',
  `bank_ref` varchar(160) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_by` varchar(80) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `settled_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sms_devices`
--

CREATE TABLE `sms_devices` (
  `id` bigint UNSIGNED NOT NULL,
  `device_id` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `sim_label` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mobile_number` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `account_number` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `token_hash` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('ACTIVE','DISABLED') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'ACTIVE',
  `last_seen_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sms_devices`
--

INSERT INTO `sms_devices` (`id`, `device_id`, `sim_label`, `mobile_number`, `account_number`, `token_hash`, `status`, `last_seen_at`, `created_at`, `updated_at`) VALUES
(1, 'SIM-GATEWAY-001', 'Company Dedicated SIM', '+919989222947', NULL, '$2y$10$SWuABL2t8Fbs.SUhM7Yqp.IMr5JBz1UpJUaHetkST8WT9XRhSUO.m', 'ACTIVE', '2026-09-28 17:26:24', '2026-09-07 13:36:13', '2026-09-28 17:26:24');

-- --------------------------------------------------------

--
-- Table structure for table `sms_gateway_settings`
--

CREATE TABLE `sms_gateway_settings` (
  `id` tinyint UNSIGNED NOT NULL,
  `enabled` tinyint(1) NOT NULL DEFAULT '0',
  `gateway_name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Generic SMS Gateway',
  `endpoint_url` text COLLATE utf8mb4_unicode_ci,
  `http_method` varchar(8) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'POST',
  `content_type` varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'json',
  `auth_header_name` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Authorization',
  `auth_prefix` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Bearer ',
  `auth_token_encrypted` text COLLATE utf8mb4_unicode_ci,
  `sender_id` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'YEEDIPAY',
  `request_template` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `otp_message` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `pending_message` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `success_message` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_message` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `expired_message` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `otp_template_id` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `pending_template_id` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `success_template_id` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `failed_template_id` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `expired_template_id` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sms_gateway_settings`
--

INSERT INTO `sms_gateway_settings` (`id`, `enabled`, `gateway_name`, `endpoint_url`, `http_method`, `content_type`, `auth_header_name`, `auth_prefix`, `auth_token_encrypted`, `sender_id`, `request_template`, `otp_message`, `pending_message`, `success_message`, `failed_message`, `expired_message`, `otp_template_id`, `pending_template_id`, `success_template_id`, `failed_template_id`, `expired_template_id`, `updated_at`) VALUES
(1, 0, 'Generic SMS Gateway', NULL, 'POST', 'json', 'Authorization', 'Bearer ', NULL, 'YEEDIPAY', '{\"phone\":\"{phone}\",\"message\":\"{message}\",\"sender_id\":\"{sender_id}\",\"template_id\":\"{template_id}\"}', 'OTP for verification is {otp}. Please do not share this otp with anyone. --JAYALAKSHMI MUTUALLY AIDED COOPERATIVE THRIFT AND CREDIT SOCIETY LTD', 'YEEDIPAY payment initiated. Ref {reference}. Status PENDING. Please wait for verification.', 'Dear Customer, Transaction with reference number {reference} for Rs.{amount} has been credited to the beneficiary account XXXXX{account_tail} on {sms_date} -JAYALAKSHMI MUTUALLY AIDED COOPERATIVE THRIFT AND CREDIT SOCIETY LTD', 'YEEDIPAY payment FAILED. Ref {reference}.', 'YEEDIPAY payment verification window expired. Ref {reference}. Please contact support if payment was made.', '1707173641664963524', '', '1707174530074657515', '', '', '2026-09-29 12:59:51');

-- --------------------------------------------------------

--
-- Table structure for table `sms_outbox`
--

CREATE TABLE `sms_outbox` (
  `id` bigint UNSIGNED NOT NULL,
  `event_key` varchar(180) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(24) COLLATE utf8mb4_unicode_ci NOT NULL,
  `message` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `template_id` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `status` enum('QUEUED','RETRY','SENT','FAILED') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'QUEUED',
  `attempts` int NOT NULL DEFAULT '0',
  `last_error` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `next_attempt_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `sent_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sms_relay_devices`
--

CREATE TABLE `sms_relay_devices` (
  `id` bigint UNSIGNED NOT NULL,
  `device_id` varchar(64) COLLATE utf8mb4_general_ci NOT NULL,
  `device_label` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `api_secret` varchar(128) COLLATE utf8mb4_general_ci NOT NULL,
  `active` tinyint(1) NOT NULL DEFAULT '1',
  `last_seen_at` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sms_relay_devices`
--

INSERT INTO `sms_relay_devices` (`id`, `device_id`, `device_label`, `api_secret`, `active`, `last_seen_at`, `created_at`) VALUES
(1, 'YEEDI-EF427D43', 'BANK PHONE', 'd13e4ec658419fdbb1862194180caaf22d309677c8c5b43a9c7260ff0ca83bbe', 1, NULL, '2026-09-29 10:49:17'),
(2, 'YEEDI-B2D113C3', 'Office parser', '3f318eed78025acdaad425bdf5db907ac562eb726c612c5dbe81bacdbc3ce7bc', 1, NULL, '2026-10-10 02:28:10'),
(3, 'YEEDI-07E65055', 'Office parser', 'e3fc85a5ffd7f992596831bd5f2b935cbb4dfeb088774b032bb321a1ebfb236e', 1, NULL, '2026-10-31 14:18:35');

-- --------------------------------------------------------

--
-- Table structure for table `source_bank_verifications`
--

CREATE TABLE `source_bank_verifications` (
  `id` bigint UNSIGNED NOT NULL,
  `customer_id` bigint UNSIGNED NOT NULL,
  `bank_name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `account_number` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ifsc` varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(24) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'PENDING',
  `verified_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `support_tickets`
--

CREATE TABLE `support_tickets` (
  `id` bigint UNSIGNED NOT NULL,
  `reference` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL,
  `customer_id` bigint UNSIGNED NOT NULL,
  `subject` varchar(220) COLLATE utf8mb4_unicode_ci NOT NULL,
  `category` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'GENERAL',
  `order_reference` varchar(80) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `message` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `attachment_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `attachment_orig` varchar(180) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(24) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'OPEN',
  `priority` varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'NORMAL',
  `assigned_to` varchar(80) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `admin_note` text COLLATE utf8mb4_unicode_ci,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `resolved_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `support_tickets`
--

INSERT INTO `support_tickets` (`id`, `reference`, `customer_id`, `subject`, `category`, `order_reference`, `message`, `attachment_path`, `attachment_orig`, `status`, `priority`, `assigned_to`, `admin_note`, `created_at`, `updated_at`, `resolved_at`) VALUES
(1, 'TKT2026101235070C', 5, 'payment failed', 'PAYMENT', 'e34553453445', 'idk', 'storage/support_tickets/1_f055cc352ac04746.png', 'SMS_RESTRICTIONS_RED_MARK_GUIDE__2_.png', 'OPEN', 'NORMAL', NULL, NULL, '2026-10-12 11:48:24', '2026-10-12 11:48:24', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `support_ticket_replies`
--

CREATE TABLE `support_ticket_replies` (
  `id` bigint UNSIGNED NOT NULL,
  `ticket_id` bigint UNSIGNED NOT NULL,
  `author_type` varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL,
  `author_name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `message` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `system_config`
--

CREATE TABLE `system_config` (
  `id` tinyint UNSIGNED NOT NULL,
  `manual_active_bank_id` bigint UNSIGNED DEFAULT NULL,
  `rotation_enabled` tinyint(1) NOT NULL DEFAULT '0',
  `rotation_started_at` datetime DEFAULT NULL,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `system_config`
--

INSERT INTO `system_config` (`id`, `manual_active_bank_id`, `rotation_enabled`, `rotation_started_at`, `updated_at`) VALUES
(1, 2, 0, '2026-10-14 06:09:58', '2026-10-26 12:23:16');

-- --------------------------------------------------------

--
-- Table structure for table `transactions`
--

CREATE TABLE `transactions` (
  `id` bigint UNSIGNED NOT NULL,
  `customer_id` bigint UNSIGNED NOT NULL,
  `bank_id` bigint UNSIGNED NOT NULL,
  `route_sms_device_row_id` bigint UNSIGNED DEFAULT NULL,
  `route_account_last4` char(4) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `route_reserved_until` datetime DEFAULT NULL,
  `reference` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('PENDING','SUCCESS','FAILED','EXPIRED') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'PENDING',
  `requested_amount` decimal(14,2) DEFAULT NULL,
  `confirmed_amount` decimal(14,2) DEFAULT NULL,
  `intent_uri` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `upi_txn_id` varchar(160) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `rrn` varchar(160) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `payer_vpa` varchar(180) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `confirmation_source` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `raw_confirmation` text COLLATE utf8mb4_unicode_ci,
  `customer_reported_utr` varchar(160) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `customer_reported_email` varchar(180) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `buyer_name` varchar(180) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `verified_utr` varchar(160) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `customer_reported_at` datetime DEFAULT NULL,
  `utr_screenshot_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `utr_screenshot_orig` varchar(180) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `limit_breach` tinyint(1) NOT NULL DEFAULT '0',
  `limit_note` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `service` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'UPI',
  `settlement_status` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'UNSETTLED',
  `invoice_ref` varchar(160) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `settlement_id` bigint UNSIGNED DEFAULT NULL,
  `sms_match` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `adc_payment_id` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `adc_public_token` varchar(128) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `customer_paid_ack_at` datetime DEFAULT NULL,
  `origin_page` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `transactions`
--

INSERT INTO `transactions` (`id`, `customer_id`, `bank_id`, `route_sms_device_row_id`, `route_account_last4`, `route_reserved_until`, `reference`, `status`, `requested_amount`, `confirmed_amount`, `intent_uri`, `upi_txn_id`, `rrn`, `payer_vpa`, `confirmation_source`, `raw_confirmation`, `customer_reported_utr`, `customer_reported_email`, `buyer_name`, `verified_utr`, `customer_reported_at`, `utr_screenshot_path`, `utr_screenshot_orig`, `limit_breach`, `limit_note`, `service`, `settlement_status`, `invoice_ref`, `created_at`, `updated_at`, `settlement_id`, `sms_match`, `adc_payment_id`, `adc_public_token`, `customer_paid_ack_at`, `origin_page`) VALUES
(8, 1, 2, NULL, NULL, NULL, 'YDPT0001JKM092903380306C46A', 'EXPIRED', 180.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=&tr=EZYS9640941904&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Demo Customer', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-09-29 03:38:03', '2026-10-12 12:11:11', NULL, NULL, NULL, NULL, NULL, NULL),
(9, 2, 2, NULL, NULL, NULL, 'YDP33234JKM09290402107AA1A3', 'EXPIRED', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=&tr=EZYS9640941904&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Basireddy Karthik', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-09-29 04:02:10', '2026-10-12 12:11:11', NULL, NULL, NULL, NULL, NULL, NULL),
(10, 2, 3, NULL, NULL, NULL, 'YDP33234KKK09300716300B5828', 'EXPIRED', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=&tr=EZYS9640943427&am=1.00&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Basireddy Karthik', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-09-30 07:16:30', '2026-10-12 12:11:11', NULL, NULL, 'YDP33234KKK09300716300B5828', 'hItRVqv037c_Yg1VYWHoyMNmQwHy2kXL', NULL, NULL),
(11, 2, 2, NULL, NULL, NULL, 'YDP33234JKM093008211525463B', 'PENDING', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=&tr=EZYS9640941904&am=1.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Basireddy Karthik', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-09-30 08:21:15', '2026-10-12 12:11:11', NULL, NULL, 'YDP33234JKM093008211525463B', 'q86DXBqHrI6FFbfz2h51rqY1uYUmZIV7', '2026-09-30 08:22:18', NULL),
(12, 2, 3, NULL, NULL, NULL, 'YDP33234KKK09300824026837EC', 'PENDING', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=&tr=EZYS9640943427&am=1.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Basireddy Karthik', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-09-30 08:24:02', '2026-10-12 12:11:11', NULL, NULL, 'YDP33234KKK09300824026837EC', 'iksWKD-mr5BNDiGuR3v-0ozDmXGLB9Hx', '2026-09-30 08:25:09', NULL),
(13, 2, 3, NULL, NULL, NULL, 'YDP33234KKK09300851195BF925', 'EXPIRED', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=&tr=EZYS9640943427&am=1.00&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Basireddy Karthik', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-09-30 08:51:19', '2026-10-12 12:11:11', NULL, NULL, 'YDP33234KKK09300851195BF925', 'zoeoY09kDwNyVKXU5kr-9GU9-_Lg_i_6', NULL, NULL),
(14, 2, 3, NULL, NULL, NULL, 'YDP33234KKK09300854422B404A', 'PENDING', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=&tr=EZYS9640943427&am=1.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Basireddy Karthik', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-09-30 08:54:42', '2026-10-12 12:11:11', NULL, NULL, 'YDP33234KKK09300854422B404A', 'OuCe1iSb-bCLEFm8X9uWSCRHXGe0toK7', '2026-09-30 08:55:38', NULL),
(15, 2, 3, NULL, NULL, NULL, 'YDP33234KKK093009072914B02E', 'PENDING', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=&tr=EZYS9640943427&am=1.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Basireddy Karthik', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-09-30 09:07:29', '2026-10-12 12:11:11', NULL, NULL, 'YDP33234KKK093009072914B02E', 'ooTqWRQzGLKinYCb3GwyFr4AEGCRkRKZ', '2026-09-30 09:08:30', NULL),
(16, 2, 3, NULL, NULL, NULL, 'YDP33234KKK0930102636DF302E', 'SUCCESS', 1.00, 1.00, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=&tr=EZYS9640943427&am=1.00&cu=INR&mc=1520', '130471863554', '130471863554', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":9,\"account_last4\":\"4270\"}', NULL, NULL, 'Basireddy Karthik', '130471863554', NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-09-30 10:26:36', '2026-10-12 12:11:11', NULL, 'SUCCESS', 'YDP33234KKK0930102636DF302E', 'RUtF-4H2YpkTZREpFNNeD3y3pmXtQPH3', '2026-09-30 10:27:42', NULL),
(17, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK09301032488E6299', 'PENDING', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=&tr=EZYS9640943427&am=1.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-09-30 10:32:48', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK09301032488E6299', '8x_N1P4iFfhJf6UGUHwy4Inz0WalvpOc', '2026-09-30 10:33:01', NULL),
(18, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK0930103445FBCFF6', 'PENDING', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=&tr=EZYS9640943427&am=1.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-09-30 10:34:45', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK0930103445FBCFF6', 'dIt_kzqH77BDhs8zGpvmP062JFB_JYr8', '2026-09-30 10:35:19', NULL),
(19, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK0930103834E61635', 'SUCCESS', 1.00, 1.00, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=&tr=EZYS9640943427&am=1.00&cu=INR&mc=1520', '954149772479', '954149772479', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":13,\"account_last4\":\"4270\"}', NULL, NULL, 'Suresh Sir', '954149772479', NULL, NULL, NULL, 1, 'week successful total 51,233.02 > limit 1,000.00; month successful total 50,969.58 > limit 2,000.00', 'UPI', 'UNSETTLED', NULL, '2026-09-30 10:38:34', '2026-10-12 12:11:11', NULL, 'SUCCESS', 'YDPT0003KKK0930103834E61635', 'eTXfpe0ZCFTNRQ3q4KGTsV_rL3b-VFIK', '2026-09-30 10:39:00', NULL),
(20, 2, 3, NULL, NULL, NULL, 'YDP33234KKK0930104228FBE6A8', 'PENDING', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=&tr=EZYS9640943427&am=1.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Basireddy Karthik', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-09-30 10:42:28', '2026-10-12 12:11:11', NULL, NULL, 'YDP33234KKK0930104228FBE6A8', 'X1ObWUWhSiP2KEjEYBt4AzZ-6JxX_WFA', '2026-09-30 10:42:48', NULL),
(21, 2, 3, NULL, NULL, NULL, 'YDP33234KKK0930104638B43035', 'PENDING', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=&tr=EZYS9640943427&am=1.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Basireddy Karthik', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-09-30 10:46:38', '2026-10-12 12:11:11', NULL, NULL, 'YDP33234KKK0930104638B43035', 'ud_RX8cYeeVFUOTEOh-QB8iGgeirEFAM', '2026-09-30 10:47:55', NULL),
(22, 2, 3, NULL, NULL, NULL, 'YDP33234KKK093011065083B7C2', 'EXPIRED', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=&tr=EZYS9640943427&am=1.00&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Basireddy Karthik', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-09-30 11:06:50', '2026-10-12 12:11:11', NULL, NULL, 'YDP33234KKK093011065083B7C2', 'ROcURzafFXGUGtc7pIIQ35klKbPAwg4p', NULL, NULL),
(23, 2, 3, NULL, NULL, NULL, 'YDP33234KKK0930111903719435', 'PENDING', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=&tr=EZYS9640943427&am=1.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Basireddy Karthik', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-09-30 11:19:03', '2026-10-12 12:11:11', NULL, NULL, 'YDP33234KKK0930111903719435', 'q1Q1Zm2dGxXSYOWw9haEySaJKcIkTTNy', '2026-09-30 11:19:47', NULL),
(24, 2, 3, NULL, NULL, NULL, 'YDP33234KKK0930112713BFA60F', 'PENDING', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=&tr=EZYS9640943427&am=1.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Basireddy Karthik', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-09-30 11:27:13', '2026-10-12 12:11:11', NULL, NULL, 'YDP33234KKK0930112713BFA60F', 'fJw47KX6C6UmqPxTckmCmqPUo7q1Enqz', '2026-09-30 11:27:31', NULL),
(25, 2, 3, NULL, NULL, NULL, 'YDP33234KKK093011514676AFD7', 'PENDING', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=&tr=EZYS9640943427&am=1.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Basireddy Karthik', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-09-30 11:51:46', '2026-10-12 12:11:11', NULL, NULL, 'YDP33234KKK093011514676AFD7', 'SPMrgjhkc9GJx5isecdLFtC6Kct1UEJN', '2026-09-30 11:52:15', NULL),
(26, 2, 3, NULL, NULL, NULL, 'YDP33234KKK093012330672D6D8', 'EXPIRED', 0.97, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=&tr=EZYS9640943427&am=0.97&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Basireddy Karthik', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-09-30 12:33:06', '2026-10-12 12:11:11', NULL, NULL, 'YDP33234KKK093012330672D6D8', 'AyJNicl4C_yOWI5PL9MHfAw29rRds9X7', NULL, NULL),
(27, 2, 3, NULL, NULL, NULL, 'YDP33234KKK0930124119A681F0', 'PENDING', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=1.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Basireddy Karthik', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-09-30 12:41:19', '2026-10-12 12:11:11', NULL, NULL, 'YDP33234KKK0930124119A681F0', 'yzPpX5CRCIwnNUEDLav2TkoFb-WKiVPv', '2026-09-30 12:41:55', NULL),
(28, 2, 3, NULL, NULL, NULL, 'YDP33234KKK09301250319878FB', 'EXPIRED', 0.54, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=0.54&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Basireddy Karthik', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-09-30 12:50:31', '2026-10-12 12:11:11', NULL, NULL, 'YDP33234KKK09301250319878FB', 'mQUp4q3G7Jh9oKo5qMueqXqaoYnoN1U5', NULL, NULL),
(29, 2, 3, NULL, NULL, NULL, 'YDP33234KKK0930125646F714FA', 'EXPIRED', 0.50, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=0.50&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Basireddy Karthik', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-09-30 12:56:46', '2026-10-12 12:11:11', NULL, NULL, 'YDP33234KKK0930125646F714FA', '1QLdHwozkg-vTzKU5dX0uFz35lY3laBQ', NULL, NULL),
(30, 2, 3, NULL, NULL, NULL, 'YDP33234KKK09301300371FADBA', 'EXPIRED', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=1.00&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Basireddy Karthik', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-09-30 13:00:37', '2026-10-12 12:11:11', NULL, NULL, 'YDP33234KKK09301300371FADBA', 'r6iUR6qc7PD4-7hXimU--sfhzL_lEwTA', NULL, NULL),
(31, 2, 3, NULL, NULL, NULL, 'YDP33234KKK0930130323EF2E41', 'EXPIRED', 100.70, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=100.70&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Basireddy Karthik', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-09-30 13:03:23', '2026-10-12 12:11:11', NULL, NULL, 'YDP33234KKK0930130323EF2E41', 'VtisK5DQbBojCgGiJ-mdSfOf6cv8zGec', NULL, NULL),
(32, 2, 3, NULL, NULL, NULL, 'YDP33234KKK09301303401236CB', 'PENDING', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=1.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Basireddy Karthik', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-09-30 13:03:40', '2026-10-12 12:11:11', NULL, NULL, 'YDP33234KKK09301303401236CB', '9MJzhklQZNaRKZ0I-znKq4DdS3FRwc2o', '2026-09-30 13:04:07', NULL),
(33, 2, 3, NULL, NULL, NULL, 'YDP33234KKK0930134718F88B6F', 'SUCCESS', 1.00, 1.00, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=1.00&cu=INR&mc=1520', '130485100257', '130485100257', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":27,\"account_last4\":\"4270\"}', NULL, NULL, 'Basireddy Karthik', '130485100257', NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-09-30 13:47:18', '2026-10-12 12:11:11', NULL, 'SUCCESS', 'YDP33234KKK0930134718F88B6F', 'dqShoLV84WWnVfqJfog_dFmJfr7deMCs', '2026-09-30 13:48:05', NULL),
(34, 2, 3, NULL, NULL, NULL, 'YDP33234KKK09301357484FCBAA', 'SUCCESS', 1.00, 1.00, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=1.00&cu=INR&mc=1520', '130485918374', '130485918374', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":29,\"account_last4\":\"4270\"}', NULL, NULL, 'Basireddy Karthik', '130485918374', NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-09-30 13:57:48', '2026-10-12 12:11:11', NULL, 'SUCCESS', 'YDP33234KKK09301357484FCBAA', 'XzDiJiFkYnLnyKRZxKzJG5kqaIz5BxMQ', '2026-09-30 13:58:07', NULL),
(35, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK093014161277AE7F', 'EXPIRED', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=1.00&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-09-30 14:16:12', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK093014161277AE7F', '-wsBVoDf4YRmWaW3E74GbD17QCynU4An', NULL, NULL),
(36, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK09301416419D502A', 'SUCCESS', 1.21, 1.21, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=1.21&cu=INR&mc=1520', '627323031197', '627323031197', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":31,\"account_last4\":\"4270\"}', NULL, NULL, 'Suresh Sir', '627323031197', NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-09-30 14:16:41', '2026-10-12 12:11:11', NULL, 'SUCCESS', 'YDPT0003KKK09301416419D502A', 'MNCUMVzQaopGuvUntqCSs1g5OcKeo0uU', '2026-09-30 14:17:55', NULL),
(37, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK0930142810867B73', 'SUCCESS', 1.00, 1.00, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=1.00&cu=INR&mc=1520', '365070394548', '365070394548', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":33,\"account_last4\":\"4270\"}', NULL, NULL, 'Suresh Sir', '365070394548', NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-09-30 14:28:10', '2026-10-12 12:11:11', NULL, 'SUCCESS', 'YDPT0003KKK0930142810867B73', 'zrJ3YnQGa-wLkIpmzlfVVTKYyjFDPFp2', '2026-09-30 14:28:50', NULL),
(38, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK0930142940F83BD3', 'SUCCESS', 1.00, 1.00, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=1.00&cu=INR&mc=1520', '663999283777', '663999283777', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":34,\"account_last4\":\"4270\"}', NULL, NULL, 'Suresh Sir', '663999283777', NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-09-30 14:29:40', '2026-10-12 12:11:11', NULL, 'SUCCESS', 'YDPT0003KKK0930142940F83BD3', 'tJlFGTVPayl-_9aUbtwMAMBrIbNAfSgd', '2026-09-30 14:30:29', NULL),
(39, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK093014351980DF7C', 'EXPIRED', 100.69, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=100.69&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-09-30 14:35:19', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK093014351980DF7C', 'w9O8phzaF7oo5dXM6CJSaLJMBCQRGcMn', NULL, NULL),
(40, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK0930144333D5C32A', 'EXPIRED', 1.61, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=1.61&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-09-30 14:43:33', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK0930144333D5C32A', 'IGgz5oIlG9tMyhUJji7ncQyU8NRtb8Ym', NULL, NULL),
(41, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK0930144449C274D1', 'SUCCESS', 9.55, 9.55, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=9.55&cu=INR&mc=1520', '036675937555', '036675937555', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":35,\"account_last4\":\"4270\"}', NULL, NULL, 'Suresh Sir', '036675937555', NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-09-30 14:44:49', '2026-10-12 12:11:11', NULL, 'SUCCESS', 'YDPT0003KKK0930144449C274D1', 'HoCYe72VK8L4IDkw77ZCIxFxlxeZ63-O', '2026-09-30 14:45:22', NULL),
(42, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK0930145303519292', 'EXPIRED', 99.85, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=99.85&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-09-30 14:53:03', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK0930145303519292', '-MDR4ds-p7dHZgLEZS8EqRMVUhNieXR7', NULL, NULL),
(43, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK0930154125F8AB4C', 'SUCCESS', 249.68, 249.68, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=249.68&cu=INR&mc=1520', '405337039985', '405337039985', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":37,\"account_last4\":\"4270\"}', NULL, NULL, 'Suresh Sir', '405337039985', NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-09-30 15:41:25', '2026-10-12 12:11:11', NULL, 'SUCCESS', 'YDPT0003KKK0930154125F8AB4C', 'cDI1-8-060r9xYw2rCB-QoPurxKNHrzc', '2026-09-30 15:41:59', NULL),
(44, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK0930172420A350D1', 'PENDING', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=1.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-09-30 17:24:20', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK0930172420A350D1', 'Iz5KbdSA-OD3AQQR3jgnErQbmQnA_0nJ', '2026-09-30 17:25:34', NULL),
(45, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK0930233558EAAE95', 'SUCCESS', 1.00, 1.00, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=1.00&cu=INR&mc=1520', '627486549260', '627486549260', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":41,\"account_last4\":\"4270\"}', NULL, NULL, 'Suresh Sir', '627486549260', NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-09-30 23:35:58', '2026-10-12 12:11:11', NULL, 'SUCCESS', 'YDPT0003KKK0930233558EAAE95', 'sFMt5A7Ym3EkE_-5mBc-t7qk6inomR9j', '2026-09-30 23:36:33', NULL),
(46, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK1001023720F30D48', 'SUCCESS', 24.62, 24.62, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=24.62&cu=INR&mc=1520', '332520153169', '332520153169', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":43,\"account_last4\":\"4270\"}', NULL, NULL, 'Suresh Sir', '332520153169', NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-01 02:37:20', '2026-10-12 12:11:11', NULL, 'SUCCESS', 'YDPT0003KKK1001023720F30D48', 'LCdJYH10_Ju0ZGZGMHWwXs-11_eAYEzn', '2026-10-01 02:38:00', NULL),
(47, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK100103415110DBAE', 'SUCCESS', 4.76, 4.76, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=4.76&cu=INR&mc=1520', '165337011039', '165337011039', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":45,\"account_last4\":\"4270\"}', NULL, NULL, 'Suresh Sir', '165337011039', NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-01 03:41:51', '2026-10-12 12:11:11', NULL, 'SUCCESS', 'YDPT0003KKK100103415110DBAE', 'GZg5q9BWabqtnwUWsL739oNlYyoeFh4Y', '2026-10-01 03:43:25', NULL),
(48, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK100105060572E24C', 'EXPIRED', 49.59, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=49.59&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-01 05:06:05', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK100105060572E24C', 'YZN4aMxI_nK3CVPbVnOfIkbv7M9HCsV7', NULL, NULL),
(49, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK100105065751873D', 'EXPIRED', 1.78, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=1.78&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-01 05:06:57', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK100105065751873D', '_CLla0BCeXs96IVZ1F_JxBDfn2SqoWiE', NULL, NULL),
(50, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK1001050658AC0C39', 'EXPIRED', 1.53, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=1.53&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-01 05:06:58', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK1001050658AC0C39', 'GUDgBqQTXUX__TpCR3I4m5wA9gHS4N17', NULL, NULL),
(51, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK1001050658F7691D', 'EXPIRED', 1.54, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=1.54&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-01 05:06:58', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK1001050658F7691D', 'SH_k7R2fqiSB9yc5RQ-laB51DA1K6kyQ', NULL, NULL),
(52, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK1001050658DCF58E', 'EXPIRED', 1.74, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=1.74&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-01 05:06:58', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK1001050658DCF58E', 'e4aCMzKxsC1iMTMA53Fp_pMfqtbn1vMG', NULL, NULL),
(53, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK1001050659B1D83F', 'EXPIRED', 1.94, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=1.94&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-01 05:06:59', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK1001050659B1D83F', 'QjJyHsoJMWiQp_74e9ml-oZvmXKlZGat', NULL, NULL),
(54, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK10010506592B7150', 'EXPIRED', 1.58, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=1.58&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-01 05:06:59', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK10010506592B7150', 'XpdjS9NzXH9YWfV8QaI5SQOs7C8C4Esm', NULL, NULL),
(55, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK1001050659F91E8B', 'EXPIRED', 1.72, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=1.72&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-01 05:06:59', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK1001050659F91E8B', 'Qqg8B9Iqp3Iw3nUVS5Nz2QVQM-P-s4dx', NULL, NULL),
(56, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK1001053242971FD4', 'SUCCESS', 1.98, 1.98, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=1.98&cu=INR&mc=1520', '282573129447', '282573129447', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":47,\"account_last4\":\"4270\"}', NULL, NULL, 'Suresh Sir', '282573129447', NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-01 05:32:42', '2026-10-12 12:11:11', NULL, 'SUCCESS', 'YDPT0003KKK1001053242971FD4', '07qcrt-POZm3Y5_zVZT8h92by6h7LBer', '2026-10-01 05:33:03', NULL),
(57, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK1001061645DD97F9', 'EXPIRED', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=1.00&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-01 06:16:45', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK1001061645DD97F9', 'RpViSfGSmM_qEBmsnIZKWpDgdOg7DSKL', NULL, NULL),
(58, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK1001061822DDAE63', 'SUCCESS', 1.00, 1.00, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=1.00&cu=INR&mc=1520', '607742485664', '607742485664', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":49,\"account_last4\":\"4270\"}', NULL, NULL, 'Suresh Sir', '607742485664', NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-01 06:18:22', '2026-10-12 12:11:11', NULL, 'SUCCESS', 'YDPT0003KKK1001061822DDAE63', 'kFZTO3mBvSG8yeXg29qOZZLZ3XFSf09F', '2026-10-01 06:19:51', NULL),
(59, 2, 3, NULL, NULL, NULL, 'YDP33234KKK100107251613D493', 'EXPIRED', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=1.00&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Basireddy Karthik', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-01 07:25:16', '2026-10-12 12:11:11', NULL, NULL, 'YDP33234KKK100107251613D493', 'T-f5LnT37ShKjrBwGJ0Ic860eCbNgxJG', NULL, NULL),
(60, 2, 3, NULL, NULL, NULL, 'YDP33234KKK1001072549BA1849', 'EXPIRED', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=1.00&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Basireddy Karthik', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-01 07:25:49', '2026-10-12 12:11:11', NULL, NULL, 'YDP33234KKK1001072549BA1849', 'SN5yBCUWK6vJwN1vViViBZdv9n2TD1vI', NULL, NULL),
(61, 2, 3, NULL, NULL, NULL, 'YDP33234KKK100107260499AB0D', 'EXPIRED', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=1.00&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Basireddy Karthik', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-01 07:26:04', '2026-10-12 12:11:11', NULL, NULL, 'YDP33234KKK100107260499AB0D', 'UiR88apAr8U5dx_cWQaL0iq6w33cdIWy', NULL, NULL),
(62, 2, 3, NULL, NULL, NULL, 'YDP33234KKK10010727027E6FE8', 'PENDING', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=1.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Basireddy Karthik', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-01 07:27:02', '2026-10-12 12:11:11', NULL, NULL, 'YDP33234KKK10010727027E6FE8', 'royTbAWVtGGRryEqOgFPYMl0cRjopJqu', '2026-10-01 07:27:11', NULL),
(63, 2, 3, NULL, NULL, NULL, 'YDP33234KKK1001072809A53380', 'PENDING', 100.65, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=100.65&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Basireddy Karthik', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-01 07:28:09', '2026-10-12 12:11:11', NULL, NULL, 'YDP33234KKK1001072809A53380', 'POdItLM5NK2KvtikFiaFKW-Cfu86DYwT', '2026-10-01 07:28:36', NULL),
(64, 2, 3, NULL, NULL, NULL, 'YDP33234KKK100107290932D123', 'PENDING', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=1.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Basireddy Karthik', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-01 07:29:09', '2026-10-12 12:11:11', NULL, NULL, 'YDP33234KKK100107290932D123', '33GnnjlXMryyeN7-vxM93ytuC8mNVSVu', '2026-10-01 07:29:47', NULL),
(65, 2, 3, NULL, NULL, NULL, 'YDP33234KKK1001073217E1DB3B', 'SUCCESS', 1.00, 1.00, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=1.00&cu=INR&mc=1520', '627438735361', '627438735361', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":52,\"account_last4\":\"4270\"}', NULL, NULL, 'Basireddy Karthik', '627438735361', NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-01 07:32:17', '2026-10-12 12:11:11', NULL, 'SUCCESS', 'YDP33234KKK1001073217E1DB3B', 'Vt8h4yd4evdNBxdgUOF-ItPMxQ551b5T', '2026-10-01 07:34:06', NULL),
(66, 2, 3, NULL, NULL, NULL, 'YDP33234KKK100107593530D9A1', 'EXPIRED', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=1.00&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Basireddy Karthik', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-01 07:59:35', '2026-10-12 12:11:11', NULL, NULL, 'YDP33234KKK100107593530D9A1', 'VN0OBuh6LJNQICdW9d2tsCHetuQ3BuS6', NULL, NULL),
(67, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK1001080002191485', 'SUCCESS', 1.00, 1.00, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=1.00&cu=INR&mc=1520', '130520558804', '130520558804', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":54,\"account_last4\":\"4270\"}', NULL, NULL, 'Suresh Sir', '130520558804', NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-01 08:00:02', '2026-10-12 12:11:11', NULL, 'SUCCESS', 'YDPT0003KKK1001080002191485', 'Ire0864ZpNIT-V9Zq45l3VGQxECmXr82', '2026-10-01 08:00:23', NULL),
(68, 2, 3, NULL, NULL, NULL, 'YDP33234KKK10010850093ACE62', 'EXPIRED', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=1.00&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Basireddy Karthik', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-01 08:50:09', '2026-10-12 12:11:11', NULL, NULL, 'YDP33234KKK10010850093ACE62', 'v6dmOJkSlFLYlX8hJe5XQxJpGSS_rvWV', NULL, NULL),
(69, 2, 3, NULL, NULL, NULL, 'YDP33234KKK100108503332D4E2', 'SUCCESS', 1.00, 1.00, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=1.00&cu=INR&mc=1520', '130523494726', '130523494726', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":56,\"account_last4\":\"4270\"}', NULL, NULL, 'Basireddy Karthik', '130523494726', NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-01 08:50:33', '2026-10-12 12:11:11', NULL, 'SUCCESS', 'YDP33234KKK100108503332D4E2', 'ikvA6EoPt-VFHAdV_5CX4tCYmo1F6Ixo', '2026-10-01 08:51:01', NULL),
(70, 2, 3, NULL, NULL, NULL, 'YDP33234KKK1001090208AD454A', 'EXPIRED', 100.75, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=100.75&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Basireddy Karthik', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-01 09:02:08', '2026-10-12 12:11:11', NULL, NULL, 'YDP33234KKK1001090208AD454A', 'S2shW3MTS6sqqBBJmx8nBzIUZnrHA7Ih', NULL, NULL),
(71, 2, 3, NULL, NULL, NULL, 'YDP33234KKK10010908120501CC', 'EXPIRED', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=1.00&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Basireddy Karthik', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-01 09:08:12', '2026-10-12 12:11:11', NULL, NULL, 'YDP33234KKK10010908120501CC', 'VOkOmP5jfla_TaDWpktZxy2rHf25Fnzq', NULL, NULL),
(72, 2, 3, NULL, NULL, NULL, 'YDP33234KKK10011228202D3156', 'EXPIRED', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=1.00&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Basireddy Karthik', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-01 12:28:20', '2026-10-12 12:11:11', NULL, NULL, 'YDP33234KKK10011228202D3156', 'odc9AkEMFLgZEto12fdYS3UUGnz8TIwO', NULL, NULL),
(73, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK1001145924EAF4B6', 'EXPIRED', 100.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=100.00&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-01 14:59:24', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK1001145924EAF4B6', 'U845g7WBbU54umG7UtJhp57yPWc607ut', NULL, NULL),
(74, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK1001150333C996F3', 'EXPIRED', 100.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=100.00&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-01 15:03:33', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK1001150333C996F3', 'xSZKqpLSlkMkDLLMWUvB-yhoZ2OcHSqI', NULL, NULL),
(75, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK1001150349525649', 'EXPIRED', 100.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=100.00&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-01 15:03:49', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK1001150349525649', 'qESQ5VGLH49aKEL1GD9mkXzq_McMALJP', NULL, NULL),
(76, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK1001150902107BCB', 'EXPIRED', 100.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=100.00&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-01 15:09:02', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK1001150902107BCB', 'TsDPEVWV_jeIU8TaNTa0MTr769anBuZW', NULL, NULL),
(77, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK1001151300568DEF', 'EXPIRED', 25000.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=25000.00&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-01 15:13:00', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK1001151300568DEF', '9jjRoASB0v1dtt-cmTbkVY0RpiXjq8oT', NULL, NULL),
(78, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK1001151324E5B97F', 'SUCCESS', 499.58, 499.58, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=499.58&cu=INR&mc=1520', '258816025515', '258816025515', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":58,\"account_last4\":\"4270\"}', NULL, NULL, 'Suresh Sir', '258816025515', NULL, NULL, NULL, 1, 'day successful total 533.94 > limit 500.00', 'UPI', 'UNSETTLED', NULL, '2026-10-01 15:13:24', '2026-10-12 12:11:11', NULL, 'SUCCESS', 'YDPT0003KKK1001151324E5B97F', 'yl_Bw-KRRy8ytfg9MOleu9KdqZrqi5w0', '2026-10-01 15:13:55', NULL),
(79, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK1001151450D72576', 'EXPIRED', 499.87, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=499.87&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-01 15:14:50', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK1001151450D72576', '-geezSGtoJ0Bsb-2nzHTD5NwsqMpLcB7', NULL, NULL),
(80, 2, 3, NULL, NULL, NULL, 'YDP33234KKK100115254674CF10', 'SUCCESS', 100.00, 100.00, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=100.00&cu=INR&mc=1520', '646461785311', '646461785311', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":60,\"account_last4\":\"4270\"}', NULL, NULL, 'Basireddy Karthik', '646461785311', NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-01 15:25:46', '2026-10-12 12:11:11', NULL, 'SUCCESS', 'YDP33234KKK100115254674CF10', 'Qo7ySHvBzU5SPgaxv3GmfllbBOQgDX4U', '2026-10-01 15:26:21', NULL),
(81, 2, 3, NULL, NULL, NULL, 'YDP33234KKK100115273998893E', 'EXPIRED', 100.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=100.00&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Basireddy Karthik', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-01 15:27:39', '2026-10-12 12:11:11', NULL, NULL, 'YDP33234KKK100115273998893E', 'uVW1oedYh-0xRg4uP7K-3bl2HduygbTr', NULL, NULL),
(82, 2, 3, NULL, NULL, NULL, 'YDP33234KKK100115310592698F', 'EXPIRED', 100.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=100.00&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Basireddy Karthik', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-01 15:31:05', '2026-10-12 12:11:11', NULL, NULL, 'YDP33234KKK100115310592698F', 'JL4UkziGCeNr4mu4AGi5MxIq3H47mNOD', NULL, NULL),
(83, 2, 3, NULL, NULL, NULL, 'YDP33234KKK1001153440476566', 'EXPIRED', 100.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=100.00&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Basireddy Karthik', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-01 15:34:40', '2026-10-12 12:11:11', NULL, NULL, 'YDP33234KKK1001153440476566', 'Swlh5Xi2EbExtGKS3rpbAkbojeKfhFot', NULL, NULL),
(84, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK10011537164FBC55', 'SUCCESS', 100.00, 100.00, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=100.00&cu=INR&mc=1520', '664002119503', '664002119503', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":62,\"account_last4\":\"4270\"}', NULL, NULL, 'Suresh Sir', '664002119503', NULL, NULL, NULL, 1, 'day successful total 633.94 > limit 500.00', 'UPI', 'UNSETTLED', NULL, '2026-10-01 15:37:16', '2026-10-12 12:11:11', NULL, 'SUCCESS', 'YDPT0003KKK10011537164FBC55', 'pww7c5QKLQCg4mSt5bCs9KowMtpxTzgw', '2026-10-01 15:38:01', NULL),
(85, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK1001153847F39F06', 'EXPIRED', 100.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=100.00&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-01 15:38:47', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK1001153847F39F06', 'lhkFoqF2vArIQkTQKISosCK9r9vMJdrK', NULL, NULL),
(86, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK100115540763EF00', 'EXPIRED', 5000.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=5000.00&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-01 15:54:07', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK100115540763EF00', 'aKla_965hAHY41aPwiWXz6P--KDt77Va', NULL, NULL),
(87, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK10011554255F194C', 'EXPIRED', 499.79, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=499.79&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-01 15:54:25', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK10011554255F194C', 'SqAi6PloTka-kEitjO9ZpI6hEqROvglq', NULL, NULL),
(88, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK10011554581C3657', 'EXPIRED', 500.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=500.00&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-01 15:54:58', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK10011554581C3657', 'rp3pJPJ8U47VjKzltfrhhP7bBI-U4MCj', NULL, NULL),
(89, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK100115551394324B', 'EXPIRED', 499.61, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=499.61&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-01 15:55:13', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK100115551394324B', 's85W-hNqMKO6Cg208F4mRjHDVVPHk7Ez', NULL, NULL),
(90, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK1001162129AECEAA', 'EXPIRED', 500.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=500.00&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-01 16:21:29', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK1001162129AECEAA', 'w51Mw09FXNzZkEdo_xh_S_C2i0MLrPKS', NULL, NULL),
(91, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK1001162146667852', 'EXPIRED', 50000.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=50000.00&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-01 16:21:46', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK1001162146667852', 'X-8YTLX_9536yPNoLdTz0yYWWeX4voXQ', NULL, NULL),
(92, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK1001233030B56B78', 'SUCCESS', 84.72, 84.72, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=84.72&cu=INR&mc=1520', '664175533556', '664175533556', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":64,\"account_last4\":\"4270\"}', NULL, NULL, 'Suresh Sir', '664175533556', NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-01 23:30:30', '2026-10-12 12:11:11', NULL, 'SUCCESS', 'YDPT0003KKK1001233030B56B78', 'b9fOPgIaRayXV3xOrUR2ATm3ODIFpcLy', '2026-10-01 23:31:18', NULL),
(93, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK100200314808917F', 'PENDING', 500.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=500.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-02 00:31:48', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK100200314808917F', '9zhS_kQFVKubzOXJZte0-OEY1rosia6L', '2026-10-02 00:31:54', NULL),
(94, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK100207510678733C', 'SUCCESS', 49.92, 49.92, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=49.92&cu=INR&mc=1520', '627515626118', '627515626118', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":66,\"account_last4\":\"4270\"}', NULL, NULL, 'Suresh Sir', '627515626118', NULL, NULL, NULL, 1, 'week successful total 1,031.02 > limit 1,000.00', 'UPI', 'UNSETTLED', NULL, '2026-10-02 07:51:06', '2026-10-12 12:11:11', NULL, 'SUCCESS', 'YDPT0003KKK100207510678733C', 'Oqt9_QyEpTcvFDYHEOvD1nEhExXFwA2g', '2026-10-02 07:52:00', NULL),
(95, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK1002081338A26BBA', 'EXPIRED', 49.66, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=49.66&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-02 08:13:38', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK1002081338A26BBA', '_JzjN53iIBbfGqM_D81KeADxpdE6mTxj', NULL, NULL),
(96, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK1002081349D94123', 'SUCCESS', 50000.00, 50000.00, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=50000.00&cu=INR&mc=1520', '627515952126', '627515952126', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":68,\"account_last4\":\"4270\"}', NULL, NULL, 'Suresh Sir', '627515952126', NULL, NULL, NULL, 1, 'confirmed amount 50,000.00 > per-txn 10,000.00; day successful total 50,134.64 > limit 500.00; week successful total 51,031.02 > limit 1,000.00; month successful total 50,768.58 > limit 2,000.00', 'UPI', 'UNSETTLED', NULL, '2026-10-02 08:13:49', '2026-10-12 12:11:11', NULL, 'SUCCESS', 'YDPT0003KKK1002081349D94123', 'IWAws7ZxKTZ6951V37xe48UBg29diuoz', '2026-10-02 08:14:21', NULL),
(97, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK10020814285C130B', 'EXPIRED', 50000.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=50000.00&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-02 08:14:28', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK10020814285C130B', 'cG29tm2OhZuUFq2QmS96dtxSaDRpsnu9', NULL, NULL),
(98, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK1002081442E1E028', 'EXPIRED', 49.88, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=49.88&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-02 08:14:42', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK1002081442E1E028', 'GJ7L1RiB1yZCl2Pr4WebC_4aUWr-eEGg', NULL, NULL),
(99, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK1002081453997FC4', 'EXPIRED', 44999.86, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=44999.86&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-02 08:14:53', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK1002081453997FC4', 'dQYNM1Ju_IIiWcTR_og-gnYnFu-uR1Rr', NULL, NULL),
(100, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK100208161106B265', 'EXPIRED', 25000.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=25000.00&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-02 08:16:11', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK100208161106B265', 'yXf9JyGtLZhklVZoAsQZBo9WgS9vHSX2', NULL, NULL),
(101, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK1002102348AE9239', 'EXPIRED', 1.51, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=1.51&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-02 10:23:48', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK1002102348AE9239', 'hZssnFkY5zbVBTs0PcoRK2_6bz-82lKi', NULL, NULL),
(102, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK1002102459DD6B0D', 'EXPIRED', 99.68, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=99.68&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-02 10:24:59', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK1002102459DD6B0D', 'An0h0BDZF79y0H7MCbvRKFyQJpfAsT9T', NULL, NULL),
(103, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK1002154046248C1C', 'PENDING', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=1.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-02 15:40:46', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK1002154046248C1C', 'oCJ4VqAgf5FPKI1LjCKmET2VAjtYuO88', '2026-10-02 15:41:02', NULL),
(104, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK1002154245D3E11D', 'SUCCESS', 1.00, 1.00, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=1.00&cu=INR&mc=1520', '934489621251', '934489621251', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":70,\"account_last4\":\"4270\"}', NULL, NULL, 'Suresh Sir', '934489621251', NULL, NULL, NULL, 1, 'day successful total 50,135.64 > limit 500.00; week successful total 51,032.02 > limit 1,000.00; month successful total 50,769.58 > limit 2,000.00', 'UPI', 'UNSETTLED', NULL, '2026-10-02 15:42:45', '2026-10-12 12:11:11', NULL, 'SUCCESS', 'YDPT0003KKK1002154245D3E11D', 'B-oiJTaJqqav2G3r4n7Ztsjc_pSl0As7', '2026-10-02 15:43:54', NULL);
INSERT INTO `transactions` (`id`, `customer_id`, `bank_id`, `route_sms_device_row_id`, `route_account_last4`, `route_reserved_until`, `reference`, `status`, `requested_amount`, `confirmed_amount`, `intent_uri`, `upi_txn_id`, `rrn`, `payer_vpa`, `confirmation_source`, `raw_confirmation`, `customer_reported_utr`, `customer_reported_email`, `buyer_name`, `verified_utr`, `customer_reported_at`, `utr_screenshot_path`, `utr_screenshot_orig`, `limit_breach`, `limit_note`, `service`, `settlement_status`, `invoice_ref`, `created_at`, `updated_at`, `settlement_id`, `sms_match`, `adc_payment_id`, `adc_public_token`, `customer_paid_ack_at`, `origin_page`) VALUES
(105, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK100215484617C7B3', 'EXPIRED', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=1.00&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-02 15:48:46', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK100215484617C7B3', 'W0RKHHh9LzVqZ4b5nt7HXy32G4boKzoK', NULL, NULL),
(106, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK10021548569DB758', 'EXPIRED', 19.61, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=19.61&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-02 15:48:56', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK10021548569DB758', 'a-YNNLuXw1-IZzAAF-_I0s4-jHcA1Sb3', NULL, NULL),
(107, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK10021555560EE135', 'EXPIRED', 19.93, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=19.93&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-02 15:55:56', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK10021555560EE135', '8GGdNO88-MiJU7sqsF_vt7nu6nwtcwYP', NULL, NULL),
(108, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK100215560514FA1D', 'EXPIRED', 19.83, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=19.83&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-02 15:56:05', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK100215560514FA1D', '5WmFUcbUvq4audjMQ1LVbZWflr-3tdsI', NULL, NULL),
(109, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK100305162423CD32', 'EXPIRED', 100.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=100.00&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-03 05:16:24', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK100305162423CD32', 'BWvtqGrETxVWxPJoC3GotXplusIfPo0Q', NULL, NULL),
(110, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK10030541061C2808', 'SUCCESS', 100.00, 100.00, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=100.00&cu=INR&mc=1520', '833540543378', '833540543378', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":72,\"account_last4\":\"4270\"}', NULL, NULL, 'Suresh Sir', '833540543378', NULL, NULL, NULL, 1, 'week successful total 51,132.02 > limit 1,000.00; month successful total 50,869.58 > limit 2,000.00', 'UPI', 'UNSETTLED', NULL, '2026-10-03 05:41:06', '2026-10-12 12:11:11', NULL, 'SUCCESS', 'YDPT0003KKK10030541061C2808', 'ElknKejbmqfAprLsubZOXtKNXlI6mCnz', '2026-10-03 05:41:51', NULL),
(111, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK1003054536653929', 'EXPIRED', 100.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=100.00&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-03 05:45:36', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK1003054536653929', 'jPFjKxw-c6MwhNCnBpefbCiisp7S4Sv4', NULL, NULL),
(112, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK1003054632BEB56F', 'EXPIRED', 100.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=100.00&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-03 05:46:32', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK1003054632BEB56F', '5yA2rrYQ85F30VZnIGdyU84yIXylNi2M', NULL, NULL),
(113, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK1003055719A650BD', 'EXPIRED', 100.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=100.00&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-03 05:57:19', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK1003055719A650BD', 'pRkayyBPDz6UWhI6pW2PSnq0ASRrumqT', NULL, NULL),
(114, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK1003062425A7EF52', 'SUCCESS', 100.00, 100.00, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=100.00&cu=INR&mc=1520', '627617653604', '627617653604', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":73,\"account_last4\":\"4270\"}', NULL, NULL, 'Suresh Sir', '627617653604', NULL, NULL, NULL, 1, 'week successful total 51,232.02 > limit 1,000.00; month successful total 50,969.58 > limit 2,000.00', 'UPI', 'UNSETTLED', NULL, '2026-10-03 06:24:25', '2026-10-12 12:11:11', NULL, 'SUCCESS', 'YDPT0003KKK1003062425A7EF52', 'HJbgMP7lD2-2lcpAdOSMaRA0n6AK1FLw', '2026-10-03 06:24:46', NULL),
(115, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK100306250495820C', 'EXPIRED', 100.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=100.00&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-03 06:25:04', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK100306250495820C', 'R35b0Y2sKgfgrGey1c48HTwn_i4BqnFR', NULL, NULL),
(116, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK1003063231FCB546', 'PENDING', 100.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=100.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-03 06:32:31', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK1003063231FCB546', 'IQlAZqx-uRMjKTFg9xVOyq8bHP4e1COq', '2026-10-03 06:32:50', NULL),
(117, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK10031047396099C0', 'EXPIRED', 4.77, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=4.77&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-03 10:47:39', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK10031047396099C0', 'LWWbOdLHHGNFhBBJzZKXfkgVxaQTdens', NULL, NULL),
(118, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK1003121146C0A3EF', 'PENDING', 10000.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=10000.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-03 12:11:46', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK1003121146C0A3EF', 'MoHaoJcLNtl3ZqgQtFS3-wbqPs0LlVsO', '2026-10-03 12:11:57', NULL),
(119, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK1003121327BD912F', 'EXPIRED', 100.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=100.00&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-03 12:13:27', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK1003121327BD912F', 'woWWP1xf2BDT4zQLAu4khf3h24IQ_CVn', NULL, NULL),
(120, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK10031214273C1DE3', 'EXPIRED', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=1.00&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-03 12:14:27', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK10031214273C1DE3', 'u4xx_78E0r2MzKY2rtOPvftRNc6kZXRc', NULL, NULL),
(121, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK1004074254591E10', 'EXPIRED', 100.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=100.00&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-04 07:42:54', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK1004074254591E10', 'rPkLSCD1uotnAa8YxjIzDGAQbTWmcXC2', NULL, NULL),
(122, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK10050849201EBB3E', 'PENDING', 100.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=100.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-05 08:49:20', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK10050849201EBB3E', 'dHU1OKDC9AQtCmDsV-ZDQJ2RZlYte1z_', '2026-10-05 08:50:16', NULL),
(123, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK1005085317F16570', 'EXPIRED', 100.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=100.00&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-05 08:53:17', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK1005085317F16570', 'ajgfU43ZdfT_jLzBirr1deavq4ksMUWY', NULL, NULL),
(124, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK10050854339A1622', 'SUCCESS', 49.78, 49.78, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=49.78&cu=INR&mc=1520', '264137245006', '264137245006', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":74,\"account_last4\":\"4270\"}', NULL, NULL, 'Suresh Sir', '264137245006', NULL, NULL, NULL, 1, 'month successful total 51,019.36 > limit 2,000.00', 'UPI', 'UNSETTLED', NULL, '2026-10-05 08:54:33', '2026-10-12 12:11:11', NULL, 'SUCCESS', 'YDPT0003KKK10050854339A1622', 'NQDh1uO0ojfhrEVxL2HpoFzgrQO9Drvr', '2026-10-05 08:55:14', NULL),
(125, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK10050855445615BD', 'EXPIRED', 49.55, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=49.55&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-05 08:55:44', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK10050855445615BD', 'KYalAE-vnz8jA8xn8KZ1JlRvVw7PNF_A', NULL, NULL),
(126, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK10050855551D5A30', 'EXPIRED', 50000.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=50000.00&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-05 08:55:55', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK10050855551D5A30', 'K7rODvYidzFWl8VD4ZPgfEJT3M6DxE_r', NULL, NULL),
(127, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK1005085630F58FE8', 'EXPIRED', 50000.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=50000.00&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-05 08:56:30', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK1005085630F58FE8', 'yfUMdG7CUGCAQ2vP-PPlcUpPiBi2GOIj', NULL, NULL),
(128, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK1005114351392B36', 'SUCCESS', 59.69, 59.69, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=59.69&cu=INR&mc=1520', '725700902531', '725700902531', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":76,\"account_last4\":\"4270\"}', NULL, NULL, 'Suresh Sir', '725700902531', NULL, NULL, NULL, 1, 'month successful total 51,079.05 > limit 2,000.00', 'UPI', 'UNSETTLED', NULL, '2026-10-05 11:43:51', '2026-10-12 12:11:11', NULL, 'SUCCESS', 'YDPT0003KKK1005114351392B36', 'bcEvmfWTUJmqtNC7kjq57u76oSi85V19', '2026-10-05 11:45:54', NULL),
(129, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK1005114603E8CCE7', 'EXPIRED', 59.78, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=59.78&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-05 11:46:03', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK1005114603E8CCE7', 'sTwhufkScU9bUDKE_sJscpULAvMP-DoM', NULL, NULL),
(130, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK100514373974D6B3', 'SUCCESS', 100.00, 100.00, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=100.00&cu=INR&mc=1520', '610036955805', '610036955805', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":77,\"account_last4\":\"4270\"}', NULL, NULL, 'Suresh Sir', '610036955805', NULL, NULL, NULL, 1, 'month successful total 51,179.05 > limit 2,000.00', 'UPI', 'UNSETTLED', NULL, '2026-10-05 14:37:39', '2026-10-12 12:11:11', NULL, 'SUCCESS', 'YDPT0003KKK100514373974D6B3', '-ftjay_J2VlA06aRuTDMfqodiTu9EhH2', '2026-10-05 14:38:15', NULL),
(131, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK1005145209BC80E3', 'EXPIRED', 100.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=100.00&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-05 14:52:09', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK1005145209BC80E3', 'BcaOQMWaq6kvocAXnNHp1UA-xVFzsE8U', NULL, NULL),
(132, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK1005145507454D59', 'EXPIRED', 998.66, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=998.66&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-05 14:55:07', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK1005145507454D59', 'ctyOnPQWoesEdkzMek9Ps9Rrp6tCWibg', NULL, NULL),
(133, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK100514553237C41D', 'PENDING', 25000.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=25000.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-05 14:55:32', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK100514553237C41D', 'IWSCAWoSoaV2NWsIj3sDkmCBdhY94oz0', '2026-10-05 15:00:40', NULL),
(134, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK10051459530D7DCF', 'EXPIRED', 100.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=100.00&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-05 14:59:53', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK10051459530D7DCF', 'dSC3VPiCUjA5MDKoyTmnnMvfx6ttXahb', NULL, NULL),
(135, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK100515010177A9DB', 'EXPIRED', 998.76, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=998.76&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-05 15:01:01', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK100515010177A9DB', '1VN5c7ge3FPseIeg9H4ezsJ9bQU6w9JN', NULL, NULL),
(136, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK10060824451EAD30', 'EXPIRED', 500.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=500.00&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-06 08:24:45', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK10060824451EAD30', 'qTx5aUajaqAHSPwFdkJURE2HB13Xdqte', NULL, NULL),
(137, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK1006085923738F88', 'PENDING', 100.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=100.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-06 08:59:23', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK1006085923738F88', 'KVWUmfJkPiUiQcYZ2P2mxXlHq94RZxx7', '2026-10-06 09:00:22', NULL),
(138, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK10060902107F3D00', 'EXPIRED', 100.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=100.00&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-06 09:02:10', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK10060902107F3D00', 'qC39t3mUgUkv4CMRhnWxx56IfJsDz5qA', NULL, NULL),
(139, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK1006090219D0A6A4', 'EXPIRED', 100.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=100.00&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-06 09:02:19', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK1006090219D0A6A4', 'Q_VqRBaiVJHb8uH6rWdVKpyPrM0zcXiX', NULL, NULL),
(140, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK100609024013D15F', 'SUCCESS', 9.52, 9.52, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=9.52&cu=INR&mc=1520', '425993654202', '425993654202', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":79,\"account_last4\":\"4270\"}', NULL, NULL, 'Suresh Sir', '425993654202', NULL, NULL, NULL, 1, 'month successful total 51,188.57 > limit 2,000.00', 'UPI', 'UNSETTLED', NULL, '2026-10-06 09:02:40', '2026-10-12 12:11:11', NULL, 'SUCCESS', 'YDPT0003KKK100609024013D15F', 'NwsFvHbHUB4IviBBprNvmWuCO2SNXf9B', '2026-10-06 09:02:55', NULL),
(141, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK1006090309B9D87B', 'EXPIRED', 9.83, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=9.83&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-06 09:03:09', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK1006090309B9D87B', 'HSbPQKzacXr7pS_W9UPFM3Z05_LVJpGC', NULL, NULL),
(142, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK1006091830E80C85', 'EXPIRED', 100.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=100.00&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-06 09:18:30', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK1006091830E80C85', 'OEdBl-pddGdfbTtAtnvFbAkVb59Lky1Q', NULL, NULL),
(143, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK100609184107B5ED', 'EXPIRED', 100.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=100.00&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-06 09:18:41', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK100609184107B5ED', 'eFVlBkJHrt3qw3r488o6xGDvpXxYD_ez', NULL, NULL),
(144, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK100609184450CEC6', 'EXPIRED', 100.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=100.00&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-06 09:18:44', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK100609184450CEC6', 'FNcZzGJCYAPaDnA3WBcWd5vGsapQ8yMr', NULL, NULL),
(145, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK1006092214AE4F03', 'SUCCESS', 100.00, 100.00, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=100.00&cu=INR&mc=1520', '126261751757', '126261751757', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":81,\"account_last4\":\"4270\"}', NULL, NULL, 'Suresh Sir', '126261751757', NULL, NULL, NULL, 1, 'month successful total 51,288.57 > limit 2,000.00', 'UPI', 'UNSETTLED', NULL, '2026-10-06 09:22:14', '2026-10-12 12:11:11', NULL, 'SUCCESS', 'YDPT0003KKK1006092214AE4F03', 'J4hNoWFKKLvd52ZZNuFx-N9ViA8dAqKd', '2026-10-06 09:23:04', NULL),
(146, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK1006092320C50412', 'EXPIRED', 100.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=100.00&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-06 09:23:20', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK1006092320C50412', 'r4eiE1lFrJboeE9ppYt9wq4_5SrnVhWI', NULL, NULL),
(147, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK100709450301B952', 'PENDING', 100.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=100.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-07 09:45:03', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK100709450301B952', 'v5RagzZ72-mMdLaChZyXnWA5eC4u9YN4', '2026-10-07 09:46:12', NULL),
(148, 2, 3, NULL, NULL, NULL, 'YDP33234KKK100710203690EE6D', 'SUCCESS', 1.00, 1.00, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=1.00&cu=INR&mc=1520', '130873413198', '130873413198', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":84,\"account_last4\":\"4270\"}', NULL, NULL, 'Basireddy Karthik', '130873413198', NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-07 10:20:36', '2026-10-12 12:11:11', NULL, 'SUCCESS', 'YDP33234KKK100710203690EE6D', 'la7uDsm3FWOXldyH5qoMbhoOjCjHopaL', '2026-10-07 10:21:22', NULL),
(149, 2, 3, NULL, NULL, NULL, 'YDP33234KKK10071022138C3D5D', 'EXPIRED', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=1.00&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Basireddy Karthik', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-07 10:22:13', '2026-10-12 12:11:11', NULL, NULL, 'YDP33234KKK10071022138C3D5D', 'bSDlAO_XtHHg6ibo9XQhrvDH7aa_SOqJ', NULL, NULL),
(150, 2, 3, NULL, NULL, NULL, 'YDP33234KKK100710222863543B', 'EXPIRED', 100.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=100.00&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Basireddy Karthik', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-07 10:22:28', '2026-10-12 12:11:11', NULL, NULL, 'YDP33234KKK100710222863543B', 'icgKRn81zvVhrL-2Y0J7clrKMvTUowMT', NULL, NULL),
(151, 2, 3, NULL, NULL, NULL, 'YDP33234KKK1007102248195CA1', 'PENDING', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=1.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Basireddy Karthik', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-07 10:22:48', '2026-10-12 12:11:11', NULL, NULL, 'YDP33234KKK1007102248195CA1', 'abrJ_1knBzzpV6EgXxTCCRfc5aWbGAmh', '2026-10-07 10:23:04', NULL),
(152, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK1007104141880251', 'SUCCESS', 9.63, 9.63, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=9.63&cu=INR&mc=1520', '628030036872', '628030036872', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":86,\"account_last4\":\"4270\"}', NULL, NULL, 'Suresh Sir', '628030036872', NULL, NULL, NULL, 1, 'month successful total 51,298.20 > limit 2,000.00', 'UPI', 'UNSETTLED', NULL, '2026-10-07 10:41:41', '2026-10-12 12:11:11', NULL, 'SUCCESS', 'YDPT0003KKK1007104141880251', '9xE8FSI9GtU-7QJAnNABHA1-d8k6zxRh', '2026-10-07 10:42:01', NULL),
(153, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK1007105519F65670', 'EXPIRED', 9.60, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=9.60&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-07 10:55:19', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK1007105519F65670', 'hrMGHwkWbubLKfCR_0HdpKosI1AEiKk9', NULL, NULL),
(154, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK10071159299EAA88', 'SUCCESS', 100.00, 100.00, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=100.00&cu=INR&mc=1520', '537040280054', '537040280054', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":88,\"account_last4\":\"4270\"}', NULL, NULL, 'Suresh Sir', '537040280054', NULL, NULL, NULL, 1, 'month successful total 51,398.20 > limit 2,000.00', 'UPI', 'UNSETTLED', NULL, '2026-10-07 11:59:29', '2026-10-12 12:11:11', NULL, 'SUCCESS', 'YDPT0003KKK10071159299EAA88', 'xwsc4R0HCoyf7WHbHiOFnifA8HLNUCJC', '2026-10-07 11:59:51', NULL),
(155, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK10071238103C3234', 'EXPIRED', 100.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=100.00&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-07 12:38:10', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK10071238103C3234', 'RMjoVsF5rVPb_5yJnADJ1RSF3DToYONV', NULL, NULL),
(156, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK100713382122E363', 'PENDING', 100.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=100.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-07 13:38:21', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK100713382122E363', 'jBkdYjxYZ-4egw7NLqfJCMXlnP4eU9Tt', '2026-10-07 13:38:32', NULL),
(157, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK1008050818E67DE0', 'EXPIRED', 100.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=100.00&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-08 05:08:18', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK1008050818E67DE0', 'QwKygv8SYjVWoSKhri4hSucWvHcRlu8z', NULL, NULL),
(158, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK1008054231212990', 'SUCCESS', 74.55, 74.55, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=74.55&cu=INR&mc=1520', '673990181766', '673990181766', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":90,\"account_last4\":\"4270\"}', NULL, NULL, 'Suresh Sir', '673990181766', NULL, NULL, NULL, 1, 'month successful total 51,472.75 > limit 2,000.00', 'UPI', 'UNSETTLED', NULL, '2026-10-08 05:42:31', '2026-10-12 12:11:11', NULL, 'SUCCESS', 'YDPT0003KKK1008054231212990', 'pTYgAeCo3BnKcQGjWB-Fp1_zICnMQ2wn', '2026-10-08 05:42:57', NULL),
(159, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK1008054314F72390', 'EXPIRED', 74.68, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=74.68&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-08 05:43:14', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK1008054314F72390', 'LiiNYhjYis5dplOtkc2dK_BWlwA3gRVU', NULL, NULL),
(160, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK1008054321B55E95', 'EXPIRED', 100.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=100.00&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-08 05:43:21', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK1008054321B55E95', 'moNUEdCWpTWFK2np1GNnHa2R_m_3PMBE', NULL, NULL),
(161, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK10080740448C9D46', 'SUCCESS', 100.00, 100.00, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=100.00&cu=INR&mc=1520', '664781286063', '664781286063', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":96,\"account_last4\":\"4270\"}', NULL, NULL, 'Suresh Sir', '664781286063', NULL, NULL, NULL, 1, 'month successful total 51,572.75 > limit 2,000.00', 'UPI', 'UNSETTLED', NULL, '2026-10-08 07:40:44', '2026-10-12 12:11:11', NULL, 'SUCCESS', 'YDPT0003KKK10080740448C9D46', 'aGz5Y2bG5LnlqXB6rvAhBLTASPWZZzIO', '2026-10-08 07:41:16', NULL),
(162, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK10080756172F1104', 'EXPIRED', 100.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=100.00&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-08 07:56:17', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK10080756172F1104', 'eJlLjoGww6gNHjHqv2dXo1syqT3rinws', NULL, NULL),
(163, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK1008075639A2F5E2', 'EXPIRED', 100.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=100.00&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-08 07:56:39', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK1008075639A2F5E2', 'cC-8Z612mZhgVSRDKSb_t13UKFAWiZ76', NULL, NULL),
(164, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK1008084554C13586', 'PENDING', 100.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=100.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-08 08:45:54', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK1008084554C13586', 'Gfmv-w6_kIOrcsuqxTkG6NiOcw9icvxD', '2026-10-08 08:46:28', NULL),
(165, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK10080928161E4618', 'PENDING', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=1.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-08 09:28:16', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK10080928161E4618', 'E1v1ISyC-UyM7cW-StGPNPM7RZbcY6t4', '2026-10-08 09:28:41', NULL),
(166, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK1008093112F7F03F', 'SUCCESS', 1.00, 1.00, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=1.00&cu=INR&mc=1520', '628194596577', '628194596577', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":98,\"account_last4\":\"4270\"}', NULL, NULL, 'Suresh Sir', '628194596577', NULL, NULL, NULL, 1, 'month successful total 51,573.75 > limit 2,000.00', 'UPI', 'UNSETTLED', NULL, '2026-10-08 09:31:12', '2026-10-12 12:11:11', NULL, 'SUCCESS', 'YDPT0003KKK1008093112F7F03F', 'Tu2Ks_I3gGNMxVRadjHSC2kCr1DZfwrz', '2026-10-08 09:31:30', NULL),
(167, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK1008093245B47F64', 'PENDING', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=1.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-08 09:32:45', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK1008093245B47F64', 'dgnjjZehnjRTTbLUvGFwzwBMUhrkdOvc', '2026-10-08 09:39:48', NULL),
(168, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK1008094037B5B648', 'EXPIRED', 100.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=100.00&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-08 09:40:37', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK1008094037B5B648', 'JdP7ep0RIkw6y2r_viVCBWWfKmwCh-Zc', NULL, NULL),
(169, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK10080941538E18E4', 'SUCCESS', 100.00, 100.00, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=100.00&cu=INR&mc=1520', '628178605988', '628178605988', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":100,\"account_last4\":\"4270\"}', NULL, NULL, 'Suresh Sir', '628178605988', NULL, NULL, NULL, 1, 'month successful total 51,673.75 > limit 2,000.00', 'UPI', 'UNSETTLED', NULL, '2026-10-08 09:41:53', '2026-10-12 12:11:11', NULL, 'SUCCESS', 'YDPT0003KKK10080941538E18E4', 'QQ8ELMTjLq04eTtDDzRRVM_Ax4gtlCsM', '2026-10-08 09:42:26', NULL),
(170, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK1008094221AD5650', 'SUCCESS', 1.00, 1.00, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=1.00&cu=INR&mc=1520', '664799399845', '664799399845', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":102,\"account_last4\":\"4270\"}', NULL, NULL, 'Suresh Sir', '664799399845', NULL, NULL, NULL, 1, 'month successful total 51,674.75 > limit 2,000.00', 'UPI', 'UNSETTLED', NULL, '2026-10-08 09:42:21', '2026-10-12 12:11:11', NULL, 'SUCCESS', 'YDPT0003KKK1008094221AD5650', '6zz8B92wCEmHDf--nmv9jUM9kGzUzbLn', '2026-10-08 09:42:45', NULL),
(171, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK1008094431C1BE71', 'EXPIRED', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=1.00&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-08 09:44:31', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK1008094431C1BE71', 'wwU2hXZl0476HRqSzJbRxKq2c3wLTrC4', NULL, NULL),
(172, 3, 3, NULL, NULL, NULL, 'YDPT0003KKK10080949043F4884', 'EXPIRED', 100.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=100.00&cu=INR&mc=1520', NULL, NULL, NULL, 'PAYMENT_WINDOW', NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-08 09:49:04', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0003KKK10080949043F4884', 'ncBSCJhgeV-aadvIOl2213R5np_midqZ', NULL, NULL),
(173, 3, 2, NULL, NULL, NULL, 'YDPT0003JKM1010082749CB6DE5', 'FAILED', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=1.00&cu=INR&mc=1520', NULL, NULL, NULL, 'CUSTOMER_CANCEL', NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-10 08:27:49', '2026-10-12 12:11:11', NULL, NULL, NULL, NULL, NULL, NULL),
(174, 6, 6, NULL, NULL, NULL, 'YDP28343BAL1011114716D62293', 'PENDING', 99.52, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=BALAJI%20CAFE&tr=EZYS7815867452&am=99.52&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'K K V S TRADERS', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-11 11:47:16', '2026-10-12 12:11:11', NULL, NULL, 'YDP28343BAL1011114716D62293', 'QMBIGbtUXP3IrrvsU7SpjVEZb0FdZ5xv', NULL, NULL),
(175, 5, 3, NULL, NULL, NULL, 'YDPT0010KKK10111525382A967E', 'SUCCESS', 18.93, 18.93, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=18.93&cu=INR&mc=1520', '665020643286', '665020643286', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":104,\"account_last4\":\"4270\"}', NULL, NULL, 'Super Chefs', '665020643286', NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-11 15:25:38', '2026-10-12 12:11:11', NULL, 'SUCCESS', 'YDPT0010KKK10111525382A967E', 'u3EEq13Sbeer8jBpinA-EXTGCJ6tyHqR', '2026-10-11 15:26:29', NULL),
(176, 5, 2, NULL, NULL, NULL, 'YDPT0010JKM10120035489037B0', 'SUCCESS', 49.57, 49.57, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.57&cu=INR&mc=1520', '628539625442', '628539625442', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":106,\"account_last4\":\"4270\"}', NULL, NULL, 'Super Chefs', '628539625442', NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-12 00:35:48', '2026-10-12 12:11:11', NULL, 'SUCCESS', 'YDPT0010JKM10120035489037B0', 'oj2Nfyb19l6G00oqRhZVMU6n32x2Z1S1', '2026-10-12 00:36:34', NULL),
(177, 5, 3, NULL, NULL, NULL, 'YDPT0010KKK10120619453DEAA4', 'PENDING', 99.76, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=99.76&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Super Chefs', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-12 06:19:45', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0010KKK10120619453DEAA4', 'qf_sBCytVANKjCRyaUzeX4gcj4CN5-dz', NULL, NULL),
(178, 5, 3, NULL, NULL, NULL, 'YDPT0010KKK10120620107D45B0', 'PENDING', 1.01, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=1.01&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Super Chefs', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-12 06:20:10', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0010KKK10120620107D45B0', '0S8r4OEetgvGSx3py_DzKt4A2H7HXjpt', NULL, NULL),
(179, 5, 3, NULL, NULL, NULL, 'YDPT0010KKK1012062023E496FA', 'PENDING', 1.02, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=1.02&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Super Chefs', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-12 06:20:23', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0010KKK1012062023E496FA', '2lj6ZjwrlTxQ4fXMK6GxXsl6hih7kd7f', NULL, NULL),
(180, 5, 6, NULL, NULL, NULL, 'YDPT0010BAL1012072928F3F8B5', 'PENDING', 100.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=BALAJI%20CAFE&tr=EZYS7815867452&am=100.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Super Chefs', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-12 07:29:28', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0010BAL1012072928F3F8B5', 'JJE4x-d8ZkM8iPSPd7VCjvE3eW_22YeL', NULL, NULL),
(181, 5, 6, NULL, NULL, NULL, 'YDPT0010BAL10120729337995A6', 'PENDING', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=BALAJI%20CAFE&tr=EZYS7815867452&am=1.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Super Chefs', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-12 07:29:33', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0010BAL10120729337995A6', 'CNKTZQ7amtQqxOsS-3BQCjEYRwbKT46a', NULL, NULL),
(182, 5, 6, NULL, NULL, NULL, 'YDPT0010BAL1012072934EEB88F', 'PENDING', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=BALAJI%20CAFE&tr=EZYS7815867452&am=1.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Super Chefs', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-12 07:29:34', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0010BAL1012072934EEB88F', 'rMoqSEzGEUU0fB2SLxZ4xFxYNVj6RbSI', NULL, NULL),
(183, 5, 3, NULL, NULL, NULL, 'YDPT0010KKK10120834238C1FF8', 'PENDING', 60.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=60.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Super Chefs', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-12 08:34:23', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0010KKK10120834238C1FF8', '4PDxid0d4m1gj7wlrcMGw4NpT6RKIwXs', '2026-10-12 08:35:00', NULL),
(184, 5, 4, NULL, NULL, NULL, 'YDPT0010SIR101209070880EDBB', 'PENDING', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=SIRI%20ENTERPRISES&tr=EZYS8185068451&am=1.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Super Chefs', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-12 09:07:08', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0010SIR101209070880EDBB', 'yRWozU8wAWTERbhf3iqbiwWACLoY3i0N', '2026-10-12 09:07:55', NULL),
(185, 5, 4, NULL, NULL, NULL, 'YDPT0010SIR1012090839DB9542', 'SUCCESS', 1.00, 1.00, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=SIRI%20ENTERPRISES&tr=EZYS8185068451&am=1.00&cu=INR&mc=1520', '788568685867', '788568685867', NULL, 'MANUAL:reference', NULL, NULL, NULL, 'Super Chefs', '788568685867', NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-12 09:08:39', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0010SIR1012090839DB9542', 'qNcxCnwIMoRJzo__y7D2OvKT1HHQyajz', NULL, NULL),
(186, 5, 4, NULL, NULL, NULL, 'YDPT0010SIR101209084359BFAB', 'SUCCESS', 1.00, 1.00, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=SIRI%20ENTERPRISES&tr=EZYS8185068451&am=1.00&cu=INR&mc=1520', '128746559030', '128746559030', NULL, 'MANUAL:reference', NULL, NULL, NULL, 'Super Chefs', '128746559030', NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-12 09:08:43', '2026-10-12 12:11:11', NULL, NULL, 'YDPT0010SIR101209084359BFAB', 'i5MNDYHGrKsEbMRw6b8jaEnnwpH-Fc1I', '2026-10-12 09:09:11', NULL),
(187, 5, 2, NULL, NULL, NULL, 'YDPT0010JKM101209141528A080', 'SUCCESS', 1.00, 1.00, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=1.00&cu=INR&mc=1520', '131158072041', '131158072041', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":108,\"account_last4\":\"4270\"}', NULL, NULL, 'Super Chefs', '131158072041', NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-12 09:14:15', '2026-10-12 12:11:11', NULL, 'SUCCESS', 'YDPT0010JKM101209141528A080', '6m0h2TvroI-1rBl2URcEIsvDTi9Oo_D4', '2026-10-12 09:14:55', NULL),
(188, 5, 2, NULL, NULL, NULL, 'YDPT0010JKM1012095542070A86', 'SUCCESS', 1.00, 1.00, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=1.00&cu=INR&mc=1520', '131160100346', '131160100346', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":110,\"account_last4\":\"4270\"}', NULL, NULL, 'Super Chefs', '131160100346', NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-12 09:55:42', '2026-10-12 12:11:11', NULL, 'SUCCESS', 'YDPT0010JKM1012095542070A86', 'Hvoi9Xsu5E3cuoslFnDmlYA3ctzDGY-q', '2026-10-12 09:56:00', NULL),
(189, 6, 2, NULL, NULL, NULL, 'YDP28343JKM101210033825044E', 'SUCCESS', 100.00, 100.00, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=100.00&cu=INR&mc=1520', '36363673733737', '36363673733737', NULL, 'MANUAL:reference', NULL, '36363673733737', 'tests@gmail.com', 'K K V S TRADERS', '36363673733737', '2026-10-12 11:17:35', NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'ORDER1002', '2026-10-12 10:03:38', '2026-10-12 12:11:11', NULL, NULL, 'YDP28343JKM101210033825044E', 'OCmizO1r0dDscSF7X7542tAO0-YlwUM7', NULL, NULL),
(190, 5, 2, NULL, NULL, NULL, 'YDPT0010JKM10121212167EA7D3', 'PENDING', 10.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=10.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Super Chefs', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-12 12:12:16', '2026-10-12 12:13:08', NULL, NULL, 'YDPT0010JKM10121212167EA7D3', 'Fv2VvIuUb_7oJIiHpCCiiSKBsqHqw7Ic', '2026-10-12 12:13:08', NULL),
(191, 5, 2, NULL, NULL, NULL, 'YDPT0010JKM1012121504AFCA29', 'SUCCESS', 1.00, 1.00, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=1.00&cu=INR&mc=1520', '131167988330', '131167988330', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":112,\"account_last4\":\"4270\"}', NULL, NULL, 'Super Chefs', '131167988330', NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-12 12:15:04', '2026-10-12 12:17:40', NULL, 'SUCCESS', 'YDPT0010JKM1012121504AFCA29', 'AkaCQhUEp7FAON0Dz8MCF3l2n9Z6Y6mF', '2026-10-12 12:15:23', NULL),
(192, 5, 2, NULL, NULL, NULL, 'YDPT0010JKM10121218500D9F3A', 'SUCCESS', 1.00, 1.00, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=1.00&cu=INR&mc=1520', '131168258646', '131168258646', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":116,\"account_last4\":\"4270\"}', NULL, NULL, 'Super Chefs', '131168258646', NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-12 12:18:50', '2026-10-12 12:19:24', NULL, 'SUCCESS', 'YDPT0010JKM10121218500D9F3A', 'ynVhFX0uh7p29P6pkHxucXENr2JkNQGL', '2026-10-12 12:19:08', NULL),
(193, 5, 2, NULL, NULL, NULL, 'YDPT0010JKM1012122628CF93CB', 'PENDING', 100.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=100.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Super Chefs', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-12 12:26:28', '2026-10-12 12:26:28', NULL, NULL, 'YDPT0010JKM1012122628CF93CB', 'jyo0VN2ym7XUaNUjwavORrI2lBGuv1kW', NULL, NULL),
(194, 5, 2, NULL, NULL, NULL, 'YDPT0010JKM10121226484AE57B', 'PENDING', 100.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=100.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Super Chefs', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-12 12:26:48', '2026-10-12 12:26:48', NULL, NULL, 'YDPT0010JKM10121226484AE57B', 'OMLTngh8ff1uT14N2dp9_iAlL27XVH7B', NULL, NULL),
(195, 5, 2, NULL, NULL, NULL, 'YDPT0010JKM101212382028192C', 'PENDING', 100.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=100.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Super Chefs', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-12 12:38:20', '2026-10-12 12:38:20', NULL, NULL, 'YDPT0010JKM101212382028192C', 'fTV9_sqabNvtdmwZweHf3GsmBf65EPzV', NULL, NULL),
(196, 5, 2, NULL, NULL, NULL, 'YDPT0010JKM101212465834B275', 'SUCCESS', 1.00, 1.00, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=1.00&cu=INR&mc=1520', '217906623722', '217906623722', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":118,\"account_last4\":\"4270\"}', NULL, NULL, 'Super Chefs', '217906623722', NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-12 12:46:58', '2026-10-12 12:48:10', NULL, 'SUCCESS', 'YDPT0010JKM101212465834B275', 'mQhfNj5NKSvv3ebhx9FbNAfMsawYZkC_', '2026-10-12 12:48:03', NULL),
(197, 5, 2, NULL, NULL, NULL, 'YDPT0010JKM1012125219BF8E6D', 'PENDING', 100.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=100.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Super Chefs', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-12 12:52:19', '2026-10-12 12:52:19', NULL, NULL, 'YDPT0010JKM1012125219BF8E6D', 'xOsW18a-PxeBCLV0Wkn3676x8E1BXP0a', NULL, NULL),
(198, 5, 2, NULL, NULL, NULL, 'YDPT0010JKM101212523597A3E1', 'PENDING', 200.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=200.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Super Chefs', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-12 12:52:35', '2026-10-12 12:52:39', NULL, NULL, 'YDPT0010JKM101212523597A3E1', 'CZM_6bs37zXc6pD3DQf09Q4-YFS6lZul', '2026-10-12 12:52:39', NULL),
(199, 5, 2, NULL, NULL, NULL, 'YDPT0010JKM1012125605016C63', 'PENDING', 100.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=100.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Super Chefs', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-12 12:56:05', '2026-10-12 12:56:05', NULL, NULL, 'YDPT0010JKM1012125605016C63', 'XI-e1xHYLMUtbeQF0t08i4v7APPkNumk', NULL, NULL),
(200, 5, 2, NULL, NULL, NULL, 'YDPT0010JKM101213033816673E', 'SUCCESS', 25.00, 25.00, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=25.00&cu=INR&mc=1520', '628519690624', '628519690624', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":120,\"account_last4\":\"4270\"}', NULL, NULL, 'Super Chefs', '628519690624', NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-12 13:03:38', '2026-10-12 13:04:24', NULL, 'SUCCESS', 'YDPT0010JKM101213033816673E', 'DO4vz9cBEzNsI8dxbKffBg_aXezIh7hE', '2026-10-12 13:04:03', NULL);
INSERT INTO `transactions` (`id`, `customer_id`, `bank_id`, `route_sms_device_row_id`, `route_account_last4`, `route_reserved_until`, `reference`, `status`, `requested_amount`, `confirmed_amount`, `intent_uri`, `upi_txn_id`, `rrn`, `payer_vpa`, `confirmation_source`, `raw_confirmation`, `customer_reported_utr`, `customer_reported_email`, `buyer_name`, `verified_utr`, `customer_reported_at`, `utr_screenshot_path`, `utr_screenshot_orig`, `limit_breach`, `limit_note`, `service`, `settlement_status`, `invoice_ref`, `created_at`, `updated_at`, `settlement_id`, `sms_match`, `adc_payment_id`, `adc_public_token`, `customer_paid_ack_at`, `origin_page`) VALUES
(201, 5, 2, NULL, NULL, NULL, 'YDPT0010JKM101213043095D427', 'PENDING', 100.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=100.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Super Chefs', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-12 13:04:30', '2026-10-12 13:04:30', NULL, NULL, 'YDPT0010JKM101213043095D427', '82LkT46RBM_ICk8EAiqKv-t-lLTQYCBY', NULL, NULL),
(202, 5, 2, NULL, NULL, NULL, 'YDPT0010JKM101213043959B86F', 'PENDING', 200.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=200.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Super Chefs', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-12 13:04:39', '2026-10-12 13:04:39', NULL, NULL, 'YDPT0010JKM101213043959B86F', 'bFjn8uLeeni3kRFOGPYJlvHlynUsyfEV', NULL, NULL),
(203, 5, 2, NULL, NULL, NULL, 'YDPT0010JKM101213053690E4A1', 'PENDING', 26.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=26.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Super Chefs', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-12 13:05:36', '2026-10-12 13:05:36', NULL, NULL, 'YDPT0010JKM101213053690E4A1', 'L9mL-9OTUEh1Rtp1c-VhGb1HUmuCU2TA', NULL, NULL),
(204, 5, 2, NULL, NULL, NULL, 'YDPT0010JKM1012130542510A2F', 'PENDING', 26.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=26.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Super Chefs', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-12 13:05:42', '2026-10-12 13:05:42', NULL, NULL, 'YDPT0010JKM1012130542510A2F', 'Vo44qEs5u_-mkoj8TakMgAWZboESVaiu', NULL, NULL),
(205, 6, 2, NULL, NULL, NULL, 'YDP28343JKM1012131241AF0113', 'SUCCESS', 10.00, 10.00, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=10.00&cu=INR&mc=1520', '628550679673', '628550679673', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":122,\"account_last4\":\"4270\"}', NULL, NULL, 'K K V S TRADERS', '628550679673', NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-12 13:12:41', '2026-10-12 13:13:22', NULL, 'SUCCESS', 'YDP28343JKM1012131241AF0113', 'Ip6ZP_BbJCiq_1DPNlA2w6EsKe0Hw0gb', '2026-10-12 13:13:22', NULL),
(206, 6, 2, NULL, NULL, NULL, 'YDP28343JKM10121316176E82AB', 'PENDING', 499.99, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=499.99&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'test', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', '202610122152', '2026-10-12 13:16:17', '2026-10-12 13:16:17', NULL, NULL, 'YDP28343JKM10121316176E82AB', 'QUPWeFOBAhMqL0_8zgzLDolIlciHyjE0', NULL, NULL),
(207, 6, 2, NULL, NULL, NULL, 'YDP28343JKM10121317513B8C82', 'PENDING', 499.99, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=499.99&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'test', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', '202610122153', '2026-10-12 13:17:51', '2026-10-12 13:17:51', NULL, NULL, 'YDP28343JKM10121317513B8C82', 'JyX5pd5GE57huRIHhyjxo5az-9MdDaXg', NULL, NULL),
(208, 6, 2, NULL, NULL, NULL, 'YDP28343JKM1012131937F60D73', 'PENDING', 499.97, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=499.97&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'test', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', '202610122154', '2026-10-12 13:19:37', '2026-10-12 13:19:37', NULL, NULL, 'YDP28343JKM1012131937F60D73', 'wTKjGoWel5VvBUsoxPVM9CUhpQ71WkP_', NULL, NULL),
(209, 6, 2, NULL, NULL, NULL, 'YDP28343JKM1012132515A2E709', 'FAILED', 500.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=500.00&cu=INR&mc=1520', NULL, NULL, NULL, 'CUSTOMER_CANCEL', NULL, NULL, NULL, 'K K V S TRADERS', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-12 13:25:15', '2026-10-12 13:25:48', NULL, NULL, 'YDP28343JKM1012132515A2E709', 'pGkKexPEgZrqXjWUK3ovMXSV0lEMoE1r', NULL, NULL),
(210, 6, 2, NULL, NULL, NULL, 'YDP28343JKM1012132535BCBA3A', 'PENDING', 500.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=500.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'test', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', '202610122155', '2026-10-12 13:25:35', '2026-10-12 13:25:35', NULL, NULL, 'YDP28343JKM1012132535BCBA3A', 'lpeFUIbd0XmdbK7pHc64ywa6hYWsz40m', NULL, NULL),
(211, 5, 2, NULL, NULL, NULL, 'YDPT0010JKM1012133923F34CA2', 'PENDING', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=1.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Super Chefs', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-12 13:39:23', '2026-10-12 13:40:06', NULL, NULL, 'YDPT0010JKM1012133923F34CA2', 'x4TW-Ro0Nud6GM9KnsiaYMrd18Vvm0UT', '2026-10-12 13:40:06', NULL),
(212, 5, 2, NULL, NULL, NULL, 'YDPT0010JKM1012134011CDE62B', 'SUCCESS', 1.00, 1.00, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=1.00&cu=INR&mc=1520', '831265737019', '831265737019', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":124,\"account_last4\":\"4270\"}', NULL, NULL, 'Super Chefs', '831265737019', NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-12 13:40:11', '2026-10-12 13:40:45', NULL, 'SUCCESS', 'YDPT0010JKM1012134011CDE62B', 'jtBaOL6EgYoe269tIOzTsBFPM41KoHsc', '2026-10-12 13:40:38', NULL),
(213, 6, 2, NULL, NULL, NULL, 'YDP28343JKM101214005850CCB0', 'SUCCESS', 29.00, 29.00, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=29.00&cu=INR&mc=1520', '665105668122', '665105668122', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":126,\"account_last4\":\"4270\"}', NULL, NULL, 'K K V S TRADERS', '665105668122', NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-12 14:00:58', '2026-10-12 14:01:35', NULL, 'SUCCESS', 'YDP28343JKM101214005850CCB0', 'JxxrJ7ou7MfXt8_rlcPJY7rRApO-m_wz', '2026-10-12 14:01:31', NULL),
(214, 5, 2, NULL, NULL, NULL, 'YDPT0010JKM10130205207D857F', 'PENDING', 10.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=10.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Super Chefs', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-13 02:05:20', '2026-10-13 02:05:20', NULL, NULL, 'YDPT0010JKM10130205207D857F', 'YHzBM_tjTUW3vjobhaLuLuetS47VouqM', NULL, NULL),
(215, 5, 2, NULL, NULL, NULL, 'YDPT0010JKM1013034441EFA805', 'SUCCESS', 78.00, 78.00, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=78.00&cu=INR&mc=1520', '665296615199', '665296615199', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":128,\"account_last4\":\"4270\"}', NULL, NULL, 'Super Chefs', '665296615199', NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-13 03:44:41', '2026-10-13 03:45:41', NULL, 'SUCCESS', 'YDPT0010JKM1013034441EFA805', 'g1W_ywqQsIo8Psk_YCjtILW4x00oO112', '2026-10-13 03:45:12', NULL),
(216, 6, 2, NULL, NULL, NULL, 'YDP28343JKM1013053755283817', 'PENDING', 500.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=500.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'test', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', '202610132156', '2026-10-13 05:37:55', '2026-10-13 05:37:55', NULL, NULL, 'YDP28343JKM1013053755283817', 'uXykvdGtX6T_p0uFF98aPaLPSKsCjFZA', NULL, NULL),
(217, 6, 2, NULL, NULL, NULL, 'YDP28343JKM1013053759CF8FE4', 'PENDING', 400.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=400.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'test', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', '202610132157', '2026-10-13 05:37:59', '2026-10-13 05:37:59', NULL, NULL, 'YDP28343JKM1013053759CF8FE4', '0kfKnSkyVfZfN7i1v4yC0RTgeoYeGbYl', NULL, NULL),
(218, 6, 2, NULL, NULL, NULL, 'YDP28343JKM10130615267FCFC3', 'PENDING', 500.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=500.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'tonny', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', '202610132158', '2026-10-13 06:15:26', '2026-10-13 06:15:26', NULL, NULL, 'YDP28343JKM10130615267FCFC3', 'Ny7N4ELiKsRs02m7nkviaIhC0jUbwj6-', NULL, NULL),
(219, 6, 2, NULL, NULL, NULL, 'YDP28343JKM10130633169A1BBE', 'PENDING', 500.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=500.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'tonny', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', '202610132159', '2026-10-13 06:33:16', '2026-10-13 06:33:16', NULL, NULL, 'YDP28343JKM10130633169A1BBE', 'SaG0javT6eF-flWVXVz68ahzhGO72REZ', NULL, NULL),
(220, 5, 6, NULL, NULL, NULL, 'YDPT0010BAL1013072106A6D8EC', 'PENDING', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay%40icici&pn=BALAJI%20CAFE&cu=INR&am=1.00&tn=YDPT0010BAL1013072106A6D8EC', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Super Chefs', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-13 07:21:06', '2026-10-13 07:21:30', NULL, NULL, 'YDPT0010BAL1013072106A6D8EC', 'evUMBiOTtzXB-N0qSxzmqXXIps2pcT6h', '2026-10-13 07:21:30', NULL),
(221, 5, 6, NULL, NULL, NULL, 'YDPT0010BAL1013085631AF9533', 'PENDING', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay%40icici&pn=BALAJI%20CAFE&cu=INR&am=1.00&tn=YDPT0010BAL1013085631AF9533', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Super Chefs', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-13 08:56:31', '2026-10-13 08:56:57', NULL, NULL, 'YDPT0010BAL1013085631AF9533', 'b01eNWeC2SAcKyBL_teGl4JyGX0xAQM6', '2026-10-13 08:56:57', NULL),
(222, 5, 6, NULL, NULL, NULL, 'YDPT0010BAL1013085840E904BD', 'PENDING', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay%40icici&pn=BALAJI%20CAFE&cu=INR&am=1.00&tn=YDPT0010BAL1013085840E904BD', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Super Chefs', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-13 08:58:40', '2026-10-13 08:59:05', NULL, NULL, 'YDPT0010BAL1013085840E904BD', 'eYnQhm3AEaoQdMp6g-08PDli0_d3SQ-g', '2026-10-13 08:59:05', NULL),
(223, 5, 4, NULL, NULL, NULL, 'YDPT0010SIR101309055833C17B', 'PENDING', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay%40icici&pn=SIRI%20ENTERPRISES&cu=INR&am=1.00&tn=YDPT0010SIR101309055833C17B', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Super Chefs', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-13 09:05:58', '2026-10-13 09:06:27', NULL, NULL, 'YDPT0010SIR101309055833C17B', 'Hl784oaYPnr_NdorEYup81nAPEoPoyN9', '2026-10-13 09:06:27', NULL),
(224, 5, 2, NULL, NULL, NULL, 'YDPT0010JKM10130928072F93D9', 'SUCCESS', 1.00, 1.00, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=1.00&cu=INR&mc=1520', '665254465828', '665254465828', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":130,\"account_last4\":\"4270\"}', NULL, NULL, 'Super Chefs', '665254465828', NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-13 09:28:07', '2026-10-13 09:28:46', NULL, 'SUCCESS', 'YDPT0010JKM10130928072F93D9', 'XOyxMHaNHISVwGSX9p_rxiWiFRH2ATM-', '2026-10-13 09:28:41', NULL),
(225, 5, 2, NULL, NULL, NULL, 'YDPT0010JKM1013093823FC56D2', 'PENDING', 100.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=100.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Super Chefs', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-13 09:38:23', '2026-10-13 09:38:23', NULL, NULL, 'YDPT0010JKM1013093823FC56D2', 'hdbWonAtIyTJS1Zn0-exHX7lK1YUEWyN', NULL, NULL),
(226, 5, 2, NULL, NULL, NULL, 'YDPT0010JKM10130938406A01D1', 'PENDING', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=1.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Super Chefs', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-13 09:38:40', '2026-10-13 09:38:40', NULL, NULL, 'YDPT0010JKM10130938406A01D1', 'lS7Xhze5O2BaLyXmuRxH6Kx78PuuDIGr', NULL, NULL),
(227, 5, 2, NULL, NULL, NULL, 'YDPT0010JKM1013093850CA4DD0', 'PENDING', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=1.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Super Chefs', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-13 09:38:50', '2026-10-13 09:38:50', NULL, NULL, 'YDPT0010JKM1013093850CA4DD0', 'mqTl6yk8uRV1cN2iY_6ktHVX-Us_QAPR', NULL, NULL),
(228, 5, 2, NULL, NULL, NULL, 'YDPT0010JKM10131017480E04DB', 'SUCCESS', 1.00, 1.00, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=1.00&cu=INR&mc=1520', '131216869099', '131216869099', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":132,\"account_last4\":\"4270\"}', NULL, NULL, 'Super Chefs', '131216869099', NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-13 10:17:48', '2026-10-13 10:18:52', NULL, 'SUCCESS', 'YDPT0010JKM10131017480E04DB', 'dwq_L_3b_M0e27I83HzXmKutX7OobXC0', '2026-10-13 10:18:17', NULL),
(229, 5, 2, NULL, NULL, NULL, 'YDPT0010JKM1013101946CFF50E', 'PENDING', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=1.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Super Chefs', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-13 10:19:46', '2026-10-13 10:19:54', NULL, NULL, 'YDPT0010JKM1013101946CFF50E', 'yEa-UFwvjjfJC1VjWQuGOFTcpMV76xJ7', '2026-10-13 10:19:54', NULL),
(230, 5, 2, NULL, NULL, NULL, 'YDPT0010JKM1013102017C3CBC7', 'SUCCESS', 1.00, 1.00, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=1.00&cu=INR&mc=1520', '131216980009', '131216980009', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":134,\"account_last4\":\"4270\"}', NULL, NULL, 'Super Chefs', '131216980009', NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-13 10:20:17', '2026-10-13 10:20:44', NULL, 'SUCCESS', 'YDPT0010JKM1013102017C3CBC7', 'qR5WCoJ9ld6gvsToBBqgjVhGT6jg5YLk', '2026-10-13 10:20:31', NULL),
(231, 5, 2, NULL, NULL, NULL, 'YDPT0010JKM1013103556DC9BB0', 'PENDING', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=1.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Super Chefs', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-13 10:35:56', '2026-10-13 10:35:56', NULL, NULL, 'YDPT0010JKM1013103556DC9BB0', '7TqxOV1z6ZR-GldnOGaDx1tCQN-DfAGF', NULL, NULL),
(232, 5, 2, NULL, NULL, NULL, 'YDPT0010JKM1013105411360B20', 'SUCCESS', 1.00, 1.00, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=1.00&cu=INR&mc=1520', '131218711335', '131218711335', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":136,\"account_last4\":\"4270\"}', NULL, NULL, 'Super Chefs', '131218711335', NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-13 10:54:11', '2026-10-13 10:55:00', NULL, 'SUCCESS', 'YDPT0010JKM1013105411360B20', '9s7faJ6mcR0RizuDiOsac5BDyd7ODj63', '2026-10-13 10:54:42', NULL),
(233, 5, 2, NULL, NULL, NULL, 'YDPT0010JKM1013105424B122D7', 'PENDING', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=1.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Super Chefs', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-13 10:54:24', '2026-10-13 10:54:24', NULL, NULL, 'YDPT0010JKM1013105424B122D7', '5ua_35EUw6Q6kMtzv8ISC--zVkum4DNj', NULL, NULL),
(234, 7, 2, NULL, NULL, NULL, 'YDP88887JKM10131110267FE2F2', 'PENDING', 100.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=100.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Customer Name', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'ORDER1001', '2026-10-13 11:10:26', '2026-10-13 11:10:26', NULL, NULL, 'YDP88887JKM10131110267FE2F2', 'w26hQwLV02N7Ot57-UVRtzMYn1QVUArF', NULL, NULL),
(235, 7, 2, NULL, NULL, NULL, 'YDP88887JKM1013111149D40AEF', 'PENDING', 100.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=100.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Customer Name', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'ORDER1791889909681', '2026-10-13 11:11:49', '2026-10-13 11:11:49', NULL, NULL, 'YDP88887JKM1013111149D40AEF', '2dNs1txk87BBe7zvj2HdazV_QkUxF-iS', NULL, NULL),
(236, 7, 2, NULL, NULL, NULL, 'YDP88887JKM1013111426204B1C', 'PENDING', 100.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=100.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Customer Name', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'ORDER1791890066172', '2026-10-13 11:14:26', '2026-10-13 11:14:26', NULL, NULL, 'YDP88887JKM1013111426204B1C', 'NyPLV2uLCGDz3KlwKqzJm5zEW-xhxmE0', NULL, NULL),
(237, 7, 2, NULL, NULL, NULL, 'YDP88887JKM10131114523485CC', 'PENDING', 100.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=100.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Customer Name', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'ORDER1791890092332', '2026-10-13 11:14:52', '2026-10-13 11:14:52', NULL, NULL, 'YDP88887JKM10131114523485CC', 'wqLDU5_QasypqP4_sBfgEmWhBRABryEk', NULL, NULL),
(238, 7, 2, NULL, NULL, NULL, 'YDP88887JKM1013111558993B6B', 'PENDING', 100.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=100.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Customer Name', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'ORDER1791890158626', '2026-10-13 11:15:58', '2026-10-13 11:15:58', NULL, NULL, 'YDP88887JKM1013111558993B6B', 'DsaI9ddBd9pfpPkPeEv3lxEvxZ-BXE1t', NULL, NULL),
(239, 7, 2, NULL, NULL, NULL, 'YDP88887JKM1013111707397B11', 'SUCCESS', 1.00, 1.00, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=1.00&cu=INR&mc=1520', '131219941765', '131219941765', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":138,\"account_last4\":\"4270\"}', NULL, NULL, 'Uncle test', '131219941765', NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-13 11:17:07', '2026-10-13 11:17:37', NULL, 'SUCCESS', 'YDP88887JKM1013111707397B11', 'X8pucXtC5X-uRDf5DzPn4tKySnJ4erV2', '2026-10-13 11:17:32', NULL),
(240, 5, 2, NULL, NULL, NULL, 'YDPT0010JKM101314043212D193', 'SUCCESS', 36.00, 36.00, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=36.00&cu=INR&mc=1520', '638346933804', '638346933804', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":140,\"account_last4\":\"4270\"}', NULL, NULL, 'Super Chefs', '638346933804', NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-13 14:04:32', '2026-10-13 14:05:17', NULL, 'SUCCESS', 'YDPT0010JKM101314043212D193', 'GBigv9Y2rC1TfqZIM1vHzJ57olkt3IWe', '2026-10-13 14:05:16', NULL),
(241, 7, 6, NULL, NULL, NULL, 'YDP88887BAL1013143037A223F6', 'PENDING', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay%40icici&pn=BALAJI%20CAFE&cu=INR&am=1.00&tn=YDP88887BAL1013143037A223F6', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Uncle test', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-13 14:30:37', '2026-10-13 14:30:57', NULL, NULL, 'YDP88887BAL1013143037A223F6', '7FHEwqOP1DXgAdpj1xdi3WCiK-KU2B1T', '2026-10-13 14:30:57', NULL),
(242, 7, 4, NULL, NULL, NULL, 'YDP88887SIR101314344189AFD5', 'PENDING', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay%40icici&pn=SIRI%20ENTERPRISES&cu=INR&am=1.00&tn=YDP88887SIR101314344189AFD5', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Uncle test', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-13 14:34:41', '2026-10-13 14:34:57', NULL, NULL, 'YDP88887SIR101314344189AFD5', 'uQQGP24gsVC9LDOWyH7npRByGcSkblwn', '2026-10-13 14:34:57', NULL),
(243, 7, 6, NULL, NULL, NULL, 'YDP88887BAL1013143654082C82', 'PENDING', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay%40icici&pn=BALAJI%20CAFE&cu=INR&am=1.00&tn=YDP88887BAL1013143654082C82', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Uncle test', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-13 14:36:54', '2026-10-13 14:37:12', NULL, NULL, 'YDP88887BAL1013143654082C82', '2eUFzBx-utzu4vCdXJKJFv907Rgr3m6x', '2026-10-13 14:37:12', NULL),
(244, 7, 4, NULL, NULL, NULL, 'YDP88887SIR1013143946DB70FC', 'PENDING', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay%40icici&pn=SIRI%20ENTERPRISES&cu=INR&am=1.00&tn=YDP88887SIR1013143946DB70FC', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Uncle test', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-13 14:39:46', '2026-10-13 14:39:46', NULL, NULL, 'YDP88887SIR1013143946DB70FC', 'NBI4x4C2iZWOcErvIJg9HVSt-FQRDCUm', NULL, NULL),
(245, 7, 4, NULL, NULL, NULL, 'YDP88887SIR10131439536A01BC', 'SUCCESS', 1.00, 1.00, 'upi://pay?pa=msgreenrisingagrilimited.eazypay%40icici&pn=SIRI%20ENTERPRISES&cu=INR&am=1.00&tn=YDP88887SIR10131439536A01BC', '131235343790', '131235343790', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":142,\"account_last4\":\"4270\"}', NULL, NULL, 'Uncle test', '131235343790', NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-13 14:39:53', '2026-10-13 14:40:57', NULL, 'SUCCESS', 'YDP88887SIR10131439536A01BC', 'UtiY7QNn_EmXp9S9U8UG0JNHZZ-los_c', '2026-10-13 14:40:03', NULL),
(246, 7, 6, NULL, NULL, NULL, 'YDP88887BAL1013154315CC6829', 'PENDING', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay%40icici&pn=BALAJI%20CAFE&cu=INR&am=1.00&tn=YDP88887BAL1013154315CC6829', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Uncle test', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-13 15:43:15', '2026-10-13 15:44:03', NULL, NULL, 'YDP88887BAL1013154315CC6829', 'CsanSRGHTIF4DHxpf3T0vxpy9cufWcvl', '2026-10-13 15:44:03', NULL),
(247, 7, 2, NULL, NULL, NULL, 'YDP88887JKM1013154824712BFC', 'SUCCESS', 1.00, 1.00, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=1.00&cu=INR&mc=1520', '131240108963', '131240108963', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":146,\"account_last4\":\"4270\"}', NULL, NULL, 'Uncle test', '131240108963', NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-13 15:48:24', '2026-10-13 15:48:54', NULL, 'SUCCESS', 'YDP88887JKM1013154824712BFC', 'VvnYvMKsMeBCz220j1qsZVmtraIafQxJ', '2026-10-13 15:48:43', NULL),
(248, 7, 4, NULL, NULL, NULL, 'YDP88887SIR101405065042F1D9', 'PENDING', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay%40icici&pn=SIRI%20ENTERPRISES&cu=INR&am=1.00&tn=YDP88887SIR101405065042F1D9', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Uncle test', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-14 05:06:50', '2026-10-14 05:07:22', NULL, NULL, 'YDP88887SIR101405065042F1D9', '40-yW65x1aEcjWuwEott9Lcq6F82XLAY', '2026-10-14 05:07:22', NULL),
(249, 7, 4, NULL, NULL, NULL, 'YDP88887SIR1014051719EB3FD8', 'PENDING', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay%40icici&pn=SIRI%20ENTERPRISES&cu=INR&mc=1520&am=1.00&tn=YDP88887SIR1014051719EB3FD8', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Uncle test', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-14 05:17:19', '2026-10-14 05:17:39', NULL, NULL, 'YDP88887SIR1014051719EB3FD8', 'KqpLnFgz7cYtRXwkMVfO1AL1oMs5HjJ5', '2026-10-14 05:17:39', NULL),
(250, 7, 4, NULL, NULL, NULL, 'YDP88887SIR1014060050FFDDC7', 'PENDING', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=SIRI%20ENTERPRISES&tr=EZYS8185068451&am=1.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Uncle test', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-14 06:00:50', '2026-10-14 06:00:50', NULL, NULL, 'YDP88887SIR1014060050FFDDC7', 'tn5AWxrhN6S03OKAekG4hCw_RsYRsl7R', NULL, NULL),
(251, 7, 4, NULL, NULL, NULL, 'YDP88887SIR1014060055257C62', 'PENDING', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=SIRI%20ENTERPRISES&tr=EZYS8185068451&am=1.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Uncle test', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-14 06:00:55', '2026-10-14 06:00:55', NULL, NULL, 'YDP88887SIR1014060055257C62', 'PzSoyUZksmsgPnsMYO5Pzjiyqa2th7_j', NULL, NULL),
(252, 7, 4, NULL, NULL, NULL, 'YDP88887SIR1014060059665E6C', 'SUCCESS', 1.00, 1.00, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=SIRI%20ENTERPRISES&tr=EZYS8185068451&am=1.00&cu=INR&mc=1520', '131258913720', '131258913720', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":148,\"account_last4\":\"4270\"}', NULL, NULL, 'Uncle test', '131258913720', NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-14 06:00:59', '2026-10-14 06:01:29', NULL, 'SUCCESS', 'YDP88887SIR1014060059665E6C', 'VJaIk4pz_42Ro_XlEMVy-j-1I61m3Y6l', '2026-10-14 06:01:14', NULL),
(253, 7, 6, NULL, NULL, NULL, 'YDP88887BAL1014060528EA2517', 'PENDING', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay%40icici&pn=BALAJI%20CAFE&cu=INR&mc=1520&am=1.00&tn=YDP88887BAL1014060528EA2517', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Uncle test', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-14 06:05:28', '2026-10-14 06:05:39', NULL, NULL, 'YDP88887BAL1014060528EA2517', 'bOlaRFtLVtXtn3E52tmLJx6SVwRoe4ye', '2026-10-14 06:05:39', NULL),
(254, 7, 6, NULL, NULL, NULL, 'YDP88887BAL10140606567FB71A', 'SUCCESS', 1.00, 1.00, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=BALAJI%20CAFE&tr=EZYS7815867452&am=1.00&cu=INR&mc=1520', '131259227693', '131259227693', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":150,\"account_last4\":\"4270\"}', NULL, NULL, 'Uncle test', '131259227693', NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-14 06:06:56', '2026-10-14 06:07:18', NULL, 'SUCCESS', 'YDP88887BAL10140606567FB71A', 'L_kWYTRU4LL2JhXDFSAz3Q0R37_t9SkG', '2026-10-14 06:07:09', NULL),
(255, 7, 4, NULL, NULL, NULL, 'YDP88887SIR1014060903B64267', 'SUCCESS', 1.00, 1.00, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=SIRI%20ENTERPRISES&tr=EZYS8185068451&am=1.00&cu=INR&mc=1520', '131259339035', '131259339035', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":152,\"account_last4\":\"4270\"}', NULL, NULL, 'Uncle test', '131259339035', NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-14 06:09:03', '2026-10-14 06:09:30', NULL, 'SUCCESS', 'YDP88887SIR1014060903B64267', 'ezSz9QhrbhUtzqsYzL5Yud0O7793TD0_', '2026-10-14 06:09:14', NULL),
(256, 5, 3, NULL, NULL, NULL, 'YDPT0010KKK1014072727AB93F5', 'PENDING', 10.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=10.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Super Chefs', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-14 07:27:27', '2026-10-14 07:27:55', NULL, NULL, 'YDPT0010KKK1014072727AB93F5', 'Zr30bjx_rxqlRZpNNTb26a55qe6kk_xP', '2026-10-14 07:27:55', NULL),
(257, 7, 3, NULL, NULL, NULL, 'YDP88887KKK10140732247A8761', 'PENDING', 10.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=10.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Uncle test', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-14 07:32:24', '2026-10-14 07:32:52', NULL, NULL, 'YDP88887KKK10140732247A8761', 'tSyhzCajs1IiizteRL-An-cWJFaJgKqT', '2026-10-14 07:32:52', NULL),
(258, 5, 3, NULL, NULL, NULL, 'YDPT0010KKK1014073257A3930D', 'PENDING', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=1.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Super Chefs', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-14 07:32:57', '2026-10-14 07:33:21', NULL, NULL, 'YDPT0010KKK1014073257A3930D', 'KdOkH3XyB-ZlMww6RfXL1pGKYVZPMIka', '2026-10-14 07:33:21', NULL),
(259, 5, 3, NULL, NULL, NULL, 'YDPT0010KKK1014073722A77CF5', 'SUCCESS', 1.00, 1.00, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=1.00&cu=INR&mc=1520', '247523673734', '247523673734', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":154,\"account_last4\":\"4270\"}', NULL, NULL, 'Super Chefs', '247523673734', NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-14 07:37:22', '2026-10-14 07:37:50', NULL, 'SUCCESS', 'YDPT0010KKK1014073722A77CF5', 'IE8g3FR-OAP_YAhQ2dHOYC9YbVeFUckx', '2026-10-14 07:37:39', NULL),
(260, 5, 2, NULL, NULL, NULL, 'YDPT0010JKM1014081349DE19FA', 'SUCCESS', 50.00, 50.00, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=50.00&cu=INR&mc=1520', '211802017305', '211802017305', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":156,\"account_last4\":\"4270\"}', NULL, NULL, 'Super Chefs', '211802017305', NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-14 08:13:49', '2026-10-14 08:14:22', NULL, 'SUCCESS', 'YDPT0010JKM1014081349DE19FA', 'ETqwAb-nXWO-mRSbtDURjkfL6FsLGhza', '2026-10-14 08:14:13', NULL),
(261, 7, 2, NULL, NULL, NULL, 'YDP88887JKM1015130346F40504', 'PENDING', 10.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=10.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Uncle test', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-15 13:03:46', '2026-10-15 13:04:11', NULL, NULL, 'YDP88887JKM1015130346F40504', 'K0Lt8YdF4KyMqShAWcG05HWjHgROLmSg', '2026-10-15 13:04:11', NULL),
(262, 5, 2, NULL, NULL, NULL, 'YDPT0010JKM1015131007875F76', 'PENDING', 100.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=100.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Super Chefs', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-15 13:10:07', '2026-10-15 13:10:31', NULL, NULL, 'YDPT0010JKM1015131007875F76', 'G2nPZT9AXLZJiXUmIZe8TgV7UqJqv7co', '2026-10-15 13:10:31', NULL),
(263, 7, 2, NULL, NULL, NULL, 'YDP88887JKM1015131736A307BD', 'SUCCESS', 1.00, 1.00, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=1.00&cu=INR&mc=1520', '131339823007', '131339823007', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":158,\"account_last4\":\"4270\"}', NULL, NULL, 'Uncle test', '131339823007', NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-15 13:17:36', '2026-10-15 13:18:16', NULL, 'SUCCESS', 'YDP88887JKM1015131736A307BD', '92z1b84RZ8hYljbJ4KC8XKSEBVSpkEOH', '2026-10-15 13:17:57', NULL),
(264, 5, 2, NULL, NULL, NULL, 'YDPT0010JKM101513193481593D', 'SUCCESS', 1.00, 1.00, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=1.00&cu=INR&mc=1520', '131339978627', '131339978627', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":160,\"account_last4\":\"4270\"}', NULL, NULL, 'Super Chefs', '131339978627', NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-15 13:19:34', '2026-10-15 13:20:10', NULL, 'SUCCESS', 'YDPT0010JKM101513193481593D', 'wuWwytF4jAa9o6Lbf_Cpnoj3ZyKANfZ9', '2026-10-15 13:19:55', NULL),
(265, 7, 2, NULL, NULL, NULL, 'YDP88887JKM1015132034A6AC6F', 'PENDING', 10.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=10.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Uncle test', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-15 13:20:34', '2026-10-15 13:20:34', NULL, NULL, 'YDP88887JKM1015132034A6AC6F', '3Rn-LvXDFFM3U-dbcNnxKCAVN3WQLv8t', NULL, NULL),
(266, 7, 2, NULL, NULL, NULL, 'YDP88887JKM1015132114182D02', 'SUCCESS', 15.00, 15.00, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=15.00&cu=INR&mc=1520', '005903055423', '005903055423', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":162,\"account_last4\":\"4270\"}', NULL, NULL, 'Uncle test', '005903055423', NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-15 13:21:14', '2026-10-15 13:21:56', NULL, 'SUCCESS', 'YDP88887JKM1015132114182D02', '7z4Gu-rrxlS_R5igXlNJm9sfWpR7Ucw7', '2026-10-15 13:21:48', NULL),
(267, 5, 2, NULL, NULL, NULL, 'YDPT0010JKM101513240366CF25', 'SUCCESS', 100.00, 100.00, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=100.00&cu=INR&mc=1520', '665445639060', '665445639060', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":164,\"account_last4\":\"4270\"}', NULL, NULL, 'Super Chefs', '665445639060', NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-15 13:24:03', '2026-10-15 13:24:34', NULL, 'SUCCESS', 'YDPT0010JKM101513240366CF25', 'bnfUuf9hQDyIqrpLpSTtgfaxm6_WAfk2', '2026-10-15 13:24:22', NULL),
(268, 8, 2, NULL, NULL, NULL, 'YDP50345JKM1015133843D56BC1', 'PENDING', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=1.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Test', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'ORDER1792071522124', '2026-10-15 13:38:43', '2026-10-15 13:38:43', NULL, NULL, 'YDP50345JKM1015133843D56BC1', 'hHhfnIRi73KVItKv4poxyoP0be1WyV9q', NULL, NULL),
(269, 8, 2, NULL, NULL, NULL, 'YDP50345JKM10151340059968E8', 'PENDING', 10.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=10.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'uncle test 2', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'ORDER1792071605646', '2026-10-15 13:40:05', '2026-10-15 13:40:05', NULL, NULL, 'YDP50345JKM10151340059968E8', 'NNbhhrLW8ykBxznkYOU43tAeT8WyCGSz', NULL, NULL),
(270, 8, 2, NULL, NULL, NULL, 'YDP50345JKM1015134301111F2C', 'PENDING', 10.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=10.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Customer', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'ORDER1792071781241', '2026-10-15 13:43:01', '2026-10-15 13:43:01', NULL, NULL, 'YDP50345JKM1015134301111F2C', 'fr0_U8TtaedM15SrxlR8znwURoAxK9VO', NULL, NULL),
(271, 8, 2, NULL, NULL, NULL, 'YDP50345JKM1015134349F75B8A', 'PENDING', 10.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=10.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Customer', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'ORDER1792071828733', '2026-10-15 13:43:49', '2026-10-15 13:43:49', NULL, NULL, 'YDP50345JKM1015134349F75B8A', 'lDS2uqeKEL5_jQa2ftqwCF_JQC2B5J7m', NULL, NULL),
(272, 8, 2, NULL, NULL, NULL, 'YDP50345JKM1015134418A913F2', 'PENDING', 10.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=10.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Customer', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'ORDER1792071858082', '2026-10-15 13:44:18', '2026-10-15 13:44:18', NULL, NULL, 'YDP50345JKM1015134418A913F2', 'mPo1qQI7UZa9oBve1BGLZ385lZwWZhVV', NULL, NULL),
(273, 8, 2, NULL, NULL, NULL, 'YDP50345JKM1015134426503D8D', 'SUCCESS', 1.00, 1.00, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=1.00&cu=INR&mc=1520', '131342001078', '131342001078', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":166,\"account_last4\":\"4270\"}', NULL, NULL, 'uncle test 2', '131342001078', NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-15 13:44:26', '2026-10-15 13:45:02', NULL, 'SUCCESS', 'YDP50345JKM1015134426503D8D', 'EkLMJ15MLapqCvbwUsQ20Dnc_dfrXLqD', '2026-10-15 13:44:44', NULL),
(274, 8, 2, NULL, NULL, NULL, 'YDP50345JKM101513463081F440', 'PENDING', 10.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=10.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Customer', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'ORDER1792071990556', '2026-10-15 13:46:30', '2026-10-15 13:46:30', NULL, NULL, 'YDP50345JKM101513463081F440', 'rbldK3djTO-iNBDtp4IUzm8Udv1h1Go7', NULL, NULL),
(275, 8, 2, NULL, NULL, NULL, 'YDP50345JKM101513464278466D', 'PENDING', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=1.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'uncle test 2', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-15 13:46:42', '2026-10-15 13:46:47', NULL, NULL, 'YDP50345JKM101513464278466D', 'u-1XCmORh-2-gYYTHsoTOmmjuCfvlECy', '2026-10-15 13:46:47', NULL),
(276, 8, 2, NULL, NULL, NULL, 'YDP50345JKM1015134745E0E40E', 'PENDING', 10.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=10.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Customer', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'ORDER1792072065273', '2026-10-15 13:47:45', '2026-10-15 13:47:45', NULL, NULL, 'YDP50345JKM1015134745E0E40E', '2Sbp8K35pzBr-dxhl2XQZQZ0PgYHDVOY', NULL, NULL),
(277, 8, 2, NULL, NULL, NULL, 'YDP50345JKM10151347566899B0', 'SUCCESS', 1.00, 1.00, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=1.00&cu=INR&mc=1520', '131342272812', '131342272812', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":168,\"account_last4\":\"4270\"}', NULL, NULL, 'uncle test 2', '131342272812', NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-15 13:47:56', '2026-10-15 13:48:24', NULL, 'SUCCESS', 'YDP50345JKM10151347566899B0', 'towm69ads8Z1JON1kL55c-VnJ9-C9l-L', '2026-10-15 13:48:04', NULL),
(278, 5, 2, NULL, NULL, NULL, 'YDPT0010JKM101514351973034D', 'SUCCESS', 76.00, 76.00, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=76.00&cu=INR&mc=1520', '005906645678', '005906645678', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":170,\"account_last4\":\"4270\"}', NULL, NULL, 'Super Chefs', '005906645678', NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-15 14:35:19', '2026-10-15 14:36:02', NULL, 'SUCCESS', 'YDPT0010JKM101514351973034D', 'FE_J9pieYKUasyfzEg9DZ7NB71y9WLYH', '2026-10-15 14:35:47', NULL),
(279, 5, 2, NULL, NULL, NULL, 'YDPT0010JKM1015235407279B6E', 'PENDING', 25.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=25.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Super Chefs', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-15 23:54:07', '2026-10-15 23:55:06', NULL, NULL, 'YDPT0010JKM1015235407279B6E', 'NgVPDLy-TMbLtbtQ9G8oWwGNYNbUlJFM', '2026-10-15 23:55:06', NULL),
(280, 7, 2, NULL, NULL, NULL, 'YDP88887JKM1021064802958889', 'PENDING', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=1.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Uncle test', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-21 06:48:02', '2026-10-21 06:48:06', NULL, NULL, 'YDP88887JKM1021064802958889', 'yvtNvpx8MkwxUYCcyCuS_7W2Yvq_vNKf', '2026-10-21 06:48:06', NULL),
(281, 7, 2, NULL, NULL, NULL, 'YDP88887JKM10210707202BBDCD', 'PENDING', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=1.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Uncle test', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-21 07:07:20', '2026-10-21 07:07:50', NULL, NULL, 'YDP88887JKM10210707202BBDCD', 'y5qqfwrwhM6fhpPUElwkStCtnJ4eb0Ql', '2026-10-21 07:07:50', NULL),
(282, 7, 2, NULL, NULL, NULL, 'YDP88887JKM1021073100D8EAB3', 'PENDING', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=1.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Uncle test', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-21 07:31:00', '2026-10-21 07:31:00', NULL, NULL, 'YDP88887JKM1021073100D8EAB3', 'wXn8ZUcEeEx1cuqcR_m7TwH_0XXj_gKx', NULL, NULL),
(283, 7, 2, NULL, NULL, NULL, 'YDP88887JKM1021073847DAEC7A', 'PENDING', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=1.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Uncle test', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-21 07:38:47', '2026-10-21 07:38:51', NULL, NULL, 'YDP88887JKM1021073847DAEC7A', 'NNRekCYT7cg_oMfb2_ibY_sIuCIRq8zR', '2026-10-21 07:38:51', NULL),
(284, 9, 2, NULL, NULL, NULL, 'YDP89845JKM1021124743AF75FD', 'PENDING', 10.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=10.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Customer', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'ORDER1792586862145', '2026-10-21 12:47:43', '2026-10-21 12:47:43', NULL, NULL, 'YDP89845JKM1021124743AF75FD', 'XH4L6yESh5cg7s29rQN8orRSQFls5tWm', NULL, NULL),
(285, 9, 2, NULL, NULL, NULL, 'YDP89845JKM1021124812045ACD', 'PENDING', 10.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=10.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Customer', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'ORDER1792586891984', '2026-10-21 12:48:12', '2026-10-21 12:48:12', NULL, NULL, 'YDP89845JKM1021124812045ACD', 'eFJWAadajbJuAIKqgDpUpVk8oZpJs5co', NULL, NULL),
(286, 9, 2, NULL, NULL, NULL, 'YDP89845JKM1021125310E57DF0', 'PENDING', 10.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=10.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Customer', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'ORDER1792587189169', '2026-10-21 12:53:10', '2026-10-21 12:53:10', NULL, NULL, 'YDP89845JKM1021125310E57DF0', '0PhqPGbjT0-CFfEco9_M3ne73hOQvgL6', NULL, NULL),
(287, 9, 2, NULL, NULL, NULL, 'YDP89845JKM1021132514D22FBC', 'PENDING', 10.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=10.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Customer', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'ORDER1792589113648', '2026-10-21 13:25:14', '2026-10-21 13:25:14', NULL, NULL, 'YDP89845JKM1021132514D22FBC', 'CN29MzeUkwUH1a7Je4HOZmL5jYOt94yk', NULL, NULL),
(288, 10, 2, NULL, NULL, NULL, 'YDP89893JKM102113364629AAB9', 'PENDING', 10.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=10.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Customer', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'ORDER1792589804899', '2026-10-21 13:36:46', '2026-10-21 13:36:46', NULL, NULL, 'YDP89893JKM102113364629AAB9', 'd_YV7SbmvN1JJDnlct4KL0KJwnz_p3Et', NULL, NULL),
(289, 10, 2, NULL, NULL, NULL, 'YDP89893JKM1021133746B7667A', 'PENDING', 10.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=10.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Customer', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'ORDER1792589864988', '2026-10-21 13:37:46', '2026-10-21 13:37:46', NULL, NULL, 'YDP89893JKM1021133746B7667A', 'Q-B8fx4gYDHo4LE6FCYwcwnjZuCqXhuL', NULL, NULL),
(290, 10, 2, NULL, NULL, NULL, 'YDP89893JKM1021135017256EA7', 'PENDING', 10.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=10.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Customer', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'ORDER1792590615200', '2026-10-21 13:50:17', '2026-10-21 13:50:17', NULL, NULL, 'YDP89893JKM1021135017256EA7', '1fQ_an459JvLqgBxI4ZgvfCr4mKvTaCg', NULL, NULL),
(291, 5, 2, NULL, NULL, NULL, 'YDPT0010JKM10211354105F1985', 'PENDING', 100.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=100.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Super Chefs', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-21 13:54:10', '2026-10-21 13:54:16', NULL, NULL, 'YDPT0010JKM10211354105F1985', 'nzcme4-3sMvjykWFLX1uU3rj7erPphs1', '2026-10-21 13:54:16', NULL),
(292, 5, 2, NULL, NULL, NULL, 'YDPT0010JKM1021135544726F6B', 'PENDING', 100.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=100.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Super Chefs', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-21 13:55:44', '2026-10-21 13:55:52', NULL, NULL, 'YDPT0010JKM1021135544726F6B', '4bwJkO63Qv8It7Fytc7kkuA1vfbrWg9p', '2026-10-21 13:55:52', NULL),
(293, 5, 2, NULL, NULL, NULL, 'YDPT0010JKM1021140430A98485', 'PENDING', 100.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=100.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Super Chefs', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-21 14:04:30', '2026-10-21 14:04:30', NULL, NULL, 'YDPT0010JKM1021140430A98485', '9SiZ-GxQlTwz9Avjzunrlw01wLZTVoaI', NULL, NULL),
(294, 5, 2, NULL, NULL, NULL, 'YDPT0010JKM10211404321AC30F', 'PENDING', 100.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=100.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Super Chefs', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-21 14:04:32', '2026-10-21 14:04:32', NULL, NULL, 'YDPT0010JKM10211404321AC30F', 'FhtMpSZfT84lYL0PcHlM7E3E9jwm7lYc', NULL, NULL),
(295, 5, 2, NULL, NULL, NULL, 'YDPT0010JKM102114043444AA88', 'PENDING', 100.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=100.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Super Chefs', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-21 14:04:34', '2026-10-21 14:04:34', NULL, NULL, 'YDPT0010JKM102114043444AA88', 'oOhHm5FEifJOuc8oI1buu-Tg6tIfjjuc', NULL, NULL),
(296, 5, 2, NULL, NULL, NULL, 'YDPT0010JKM10211404368FAC0C', 'PENDING', 100.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=100.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Super Chefs', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-21 14:04:36', '2026-10-21 14:04:36', NULL, NULL, 'YDPT0010JKM10211404368FAC0C', 't9ES2_Gw6h2mPF6y1RGHvD_cfOgLVo1y', NULL, NULL),
(297, 5, 2, NULL, NULL, NULL, 'YDPT0010JKM10211404426F5F04', 'PENDING', 100.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=100.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Super Chefs', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-21 14:04:42', '2026-10-21 14:04:44', NULL, NULL, 'YDPT0010JKM10211404426F5F04', 'JjbCbZS2mtvJlp9vutwiCrY4RpeBjBxf', '2026-10-21 14:04:44', NULL),
(298, 5, 2, NULL, NULL, NULL, 'YDPT0010JKM10211418255A4AF9', 'PENDING', 100.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=100.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Super Chefs', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-21 14:18:25', '2026-10-21 14:18:33', NULL, NULL, 'YDPT0010JKM10211418255A4AF9', 'KmADWfDHIRZPnFU45A1si8vVPokbwmrE', '2026-10-21 14:18:33', NULL),
(299, 5, 2, NULL, NULL, NULL, 'YDPT0010JKM10211424127DB78E', 'PENDING', 100.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=100.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Super Chefs', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-21 14:24:12', '2026-10-21 14:24:15', NULL, NULL, 'YDPT0010JKM10211424127DB78E', 'o0-xbKiaht_9AhN7mRjIA2Pfyp3qWdYc', '2026-10-21 14:24:15', NULL);
INSERT INTO `transactions` (`id`, `customer_id`, `bank_id`, `route_sms_device_row_id`, `route_account_last4`, `route_reserved_until`, `reference`, `status`, `requested_amount`, `confirmed_amount`, `intent_uri`, `upi_txn_id`, `rrn`, `payer_vpa`, `confirmation_source`, `raw_confirmation`, `customer_reported_utr`, `customer_reported_email`, `buyer_name`, `verified_utr`, `customer_reported_at`, `utr_screenshot_path`, `utr_screenshot_orig`, `limit_breach`, `limit_note`, `service`, `settlement_status`, `invoice_ref`, `created_at`, `updated_at`, `settlement_id`, `sms_match`, `adc_payment_id`, `adc_public_token`, `customer_paid_ack_at`, `origin_page`) VALUES
(300, 5, 2, NULL, NULL, NULL, 'YDPT0010JKM10211443265152D1', 'PENDING', 50.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=50.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Super Chefs', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-21 14:43:26', '2026-10-21 14:43:26', NULL, NULL, 'YDPT0010JKM10211443265152D1', 'CmfIOQ7F2G43orBfeQcP3NSW_P-arZiY', NULL, NULL),
(301, 5, 2, NULL, NULL, NULL, 'YDPT0010JKM1021144335895DF3', 'PENDING', 50.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=50.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Super Chefs', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-21 14:43:35', '2026-10-21 14:43:35', NULL, NULL, 'YDPT0010JKM1021144335895DF3', 'E8w2MR7rnpIGOHVljyf4BZhkj58SXPzG', NULL, NULL),
(302, 5, 2, NULL, NULL, NULL, 'YDPT0010JKM1021144337C6ED7B', 'PENDING', 50.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=50.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Super Chefs', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-21 14:43:37', '2026-10-21 14:43:41', NULL, NULL, 'YDPT0010JKM1021144337C6ED7B', 'X6mo622kYb1YS3f0btBpqJqsCGF7fbd2', '2026-10-21 14:43:41', NULL),
(303, 5, 2, NULL, NULL, NULL, 'YDPT0010JKM102114434816563B', 'PENDING', 100.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=100.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Super Chefs', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-21 14:43:48', '2026-10-21 14:43:48', NULL, NULL, 'YDPT0010JKM102114434816563B', 'TPER2iZH6L4Nj0G4EVaVs7jOYf3C-3Hm', NULL, NULL),
(304, 5, 2, NULL, NULL, NULL, 'YDPT0010JKM1021144359E09CDD', 'PENDING', 100.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=100.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Super Chefs', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-21 14:43:59', '2026-10-21 14:43:59', NULL, NULL, 'YDPT0010JKM1021144359E09CDD', 'n_VJwWrUiOjo2pQxAfQizkCCiUJ1R8ho', NULL, NULL),
(305, 13, 2, NULL, NULL, NULL, 'YDP45345JKM1022105358285621', 'PENDING', 49.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG2610221623576691E4', '2026-10-22 10:53:58', '2026-10-22 10:53:58', NULL, NULL, 'YDP45345JKM1022105358285621', '2spaa4ykgbE4NMUY6_Vvt3Qyy4P-_SHD', NULL, NULL),
(306, 13, 2, NULL, NULL, NULL, 'YDP45345JKM102210540310EBB4', 'PENDING', 49.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG2610221624013BC08E', '2026-10-22 10:54:03', '2026-10-22 10:54:03', NULL, NULL, 'YDP45345JKM102210540310EBB4', 'HJipRFMtlkCCMbX7ubX5_kLfoRVvodUe', NULL, NULL),
(307, 13, 2, NULL, NULL, NULL, 'YDP45345JKM102210540454D27F', 'PENDING', 49.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG2610221624039D530A', '2026-10-22 10:54:04', '2026-10-22 10:54:04', NULL, NULL, 'YDP45345JKM102210540454D27F', '3_26cqETeQBpu4xjR-32NP3YstT0DgfQ', NULL, NULL),
(308, 13, 2, NULL, NULL, NULL, 'YDP45345JKM10221054057A98AC', 'PENDING', 49.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG26102216240371D5D8', '2026-10-22 10:54:05', '2026-10-22 10:54:05', NULL, NULL, 'YDP45345JKM10221054057A98AC', 'Mm-w3bFfsCfeDjO3VsRf1D_iS_Muv8UO', NULL, NULL),
(309, 13, 2, NULL, NULL, NULL, 'YDP45345JKM10221054053C2200', 'PENDING', 49.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG2610221624049829A3', '2026-10-22 10:54:05', '2026-10-22 10:54:05', NULL, NULL, 'YDP45345JKM10221054053C2200', '2dlS1QAr40HKpNaPkTEfQIq9TAwUhK4n', NULL, NULL),
(310, 13, 2, NULL, NULL, NULL, 'YDP45345JKM102210540676197C', 'PENDING', 49.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG2610221624048313F9', '2026-10-22 10:54:06', '2026-10-22 10:54:06', NULL, NULL, 'YDP45345JKM102210540676197C', 'I9dZxb0kpfFUiVkjVjYJCIYV-cWIlk0s', NULL, NULL),
(311, 13, 2, NULL, NULL, NULL, 'YDP45345JKM102210540619B707', 'PENDING', 49.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG261022162405284099', '2026-10-22 10:54:06', '2026-10-22 10:54:06', NULL, NULL, 'YDP45345JKM102210540619B707', 'hwKMnp4I0vwr-pKx-a6c01R4oQJpEiXA', NULL, NULL),
(312, 13, 2, NULL, NULL, NULL, 'YDP45345JKM1022105407B59784', 'PENDING', 49.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG2610221624050E9430', '2026-10-22 10:54:07', '2026-10-22 10:54:07', NULL, NULL, 'YDP45345JKM1022105407B59784', 'ygu7fV2A-7iZ-k5Gi-YUaM0075F296FR', NULL, NULL),
(313, 13, 2, NULL, NULL, NULL, 'YDP45345JKM102211391814C1E0', 'PENDING', 49.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG261022170916ECF5E8', '2026-10-22 11:39:18', '2026-10-22 11:39:18', NULL, NULL, 'YDP45345JKM102211391814C1E0', '8DltEYfVSQtuOwwX5OnJnxaALfw9m9WK', NULL, NULL),
(314, 13, 2, NULL, NULL, NULL, 'YDP45345JKM1022113918FDC659', 'PENDING', 49.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG261022170917452476', '2026-10-22 11:39:18', '2026-10-22 11:39:18', NULL, NULL, 'YDP45345JKM1022113918FDC659', 'CT9CjBtK_ax7_kWaCXUP_4rTX0lXtcjr', NULL, NULL),
(315, 13, 2, NULL, NULL, NULL, 'YDP45345JKM1022113919B992F4', 'PENDING', 49.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG261022170917AA96C1', '2026-10-22 11:39:19', '2026-10-22 11:39:19', NULL, NULL, 'YDP45345JKM1022113919B992F4', 'hxqZK87DUoePHPXTqhfZilkcDJQOKrth', NULL, NULL),
(316, 13, 2, NULL, NULL, NULL, 'YDP45345JKM1022120541B59D3E', 'PENDING', 49.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG261022173540CAB4D2', '2026-10-22 12:05:41', '2026-10-22 12:05:41', NULL, NULL, 'YDP45345JKM1022120541B59D3E', 'ePcc5P9dugjjb2blQHyuLDM_lKJRgu7U', NULL, NULL),
(317, 13, 2, NULL, NULL, NULL, 'YDP45345JKM10221206059A93BF', 'PENDING', 49.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG261022173604090269', '2026-10-22 12:06:05', '2026-10-22 12:06:05', NULL, NULL, 'YDP45345JKM10221206059A93BF', 'aJ9gpy9bXmYzJ-bLIEIwcyhQva_eyASm', NULL, NULL),
(318, 13, 2, NULL, NULL, NULL, 'YDP45345JKM1022120607B96F8D', 'PENDING', 49.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG2610221736069E1068', '2026-10-22 12:06:07', '2026-10-22 12:06:07', NULL, NULL, 'YDP45345JKM1022120607B96F8D', '4IP0rXuKyQwjicTY1GZIZXtheTPypwuN', NULL, NULL),
(319, 13, 2, NULL, NULL, NULL, 'YDP45345JKM1022120611F93D9F', 'PENDING', 49.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG261022173609D277B2', '2026-10-22 12:06:11', '2026-10-22 12:06:11', NULL, NULL, 'YDP45345JKM1022120611F93D9F', 'mf_KSxRjN7rS3UWKjTCvCU9dX1wmdWGI', NULL, NULL),
(320, 13, 2, NULL, NULL, NULL, 'YDP45345JKM1022120613E4C72D', 'PENDING', 49.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG2610221736129CA074', '2026-10-22 12:06:13', '2026-10-22 12:06:13', NULL, NULL, 'YDP45345JKM1022120613E4C72D', 'R3I_eHeGwF5Z3MuUDpI7hrlmU-YddDEO', NULL, NULL),
(321, 13, 2, NULL, NULL, NULL, 'YDP45345JKM102212061505AFE0', 'PENDING', 149.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=149.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG261022173613EAE903', '2026-10-22 12:06:15', '2026-10-22 12:06:15', NULL, NULL, 'YDP45345JKM102212061505AFE0', 'YNkocaj5WguvNL0o_E-NR4mi1DItoKiR', NULL, NULL),
(322, 13, 2, NULL, NULL, NULL, 'YDP45345JKM10221206450DF4ED', 'PENDING', 49.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG26102217364318FF51', '2026-10-22 12:06:45', '2026-10-22 12:06:45', NULL, NULL, 'YDP45345JKM10221206450DF4ED', 'F7SDS-zJ5hu3sCd6-IdpEf6eMZ-tlkgC', NULL, NULL),
(323, 13, 2, NULL, NULL, NULL, 'YDP45345JKM1022120847CF1232', 'PENDING', 49.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG2610221738463FD951', '2026-10-22 12:08:47', '2026-10-22 12:08:47', NULL, NULL, 'YDP45345JKM1022120847CF1232', 'ybEO30QypsXDEeTKUntohyqMN5uj0Ryb', NULL, NULL),
(324, 13, 2, NULL, NULL, NULL, 'YDP45345JKM10221224373CCEC5', 'PENDING', 49.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG26102217543640602E', '2026-10-22 12:24:37', '2026-10-22 12:24:37', NULL, NULL, 'YDP45345JKM10221224373CCEC5', 'I7lxj55Pr5FFHlghObNeltdfRVUcJVx-', NULL, NULL),
(325, 13, 2, NULL, NULL, NULL, 'YDP45345JKM1022122440AAC546', 'PENDING', 149.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=149.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG2610221754392351E2', '2026-10-22 12:24:40', '2026-10-22 12:24:40', NULL, NULL, 'YDP45345JKM1022122440AAC546', 'xkaLH6kzh3OHnXCXXT3SI--EPEWvSA2K', NULL, NULL),
(326, 13, 2, NULL, NULL, NULL, 'YDP45345JKM1022122442D79240', 'PENDING', 149.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=149.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG2610221754408C541F', '2026-10-22 12:24:42', '2026-10-22 12:24:42', NULL, NULL, 'YDP45345JKM1022122442D79240', 'NX-qvCJUURGN0L0_MKUNsq5X65I5ie9t', NULL, NULL),
(327, 13, 2, NULL, NULL, NULL, 'YDP45345JKM1022122442F1F9E1', 'PENDING', 149.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=149.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG261022175441724DF2', '2026-10-22 12:24:42', '2026-10-22 12:24:42', NULL, NULL, 'YDP45345JKM1022122442F1F9E1', 'tt8TNTs2tRKvtGUgxVyoruDXO-k0AlmU', NULL, NULL),
(328, 13, 2, NULL, NULL, NULL, 'YDP45345JKM1022122443005FFE', 'PENDING', 49.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG261022175442C8D43C', '2026-10-22 12:24:43', '2026-10-22 12:24:43', NULL, NULL, 'YDP45345JKM1022122443005FFE', 'X8NoJl9zXYhKvLOlunLLe4PL-YhnFOVt', NULL, NULL),
(329, 13, 2, NULL, NULL, NULL, 'YDP45345JKM10221237101E1697', 'PENDING', 49.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG2610221807091548C4A4', '2026-10-22 12:37:10', '2026-10-22 12:37:10', NULL, NULL, 'YDP45345JKM10221237101E1697', 'DlOyTfBZhnPA_CyyAadUxIH0ZwwU1Hqi', NULL, NULL),
(330, 13, 2, NULL, NULL, NULL, 'YDP45345JKM1022123715457A85', 'PENDING', 49.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG261022180714177AC95E', '2026-10-22 12:37:15', '2026-10-22 12:37:15', NULL, NULL, 'YDP45345JKM1022123715457A85', 'zSWGH1EQ3pE5THzZzJkGw3o2p0B72phf', NULL, NULL),
(331, 13, 2, NULL, NULL, NULL, 'YDP45345JKM1022123716B418DA', 'PENDING', 49.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG261022180714C6732109', '2026-10-22 12:37:16', '2026-10-22 12:37:16', NULL, NULL, 'YDP45345JKM1022123716B418DA', 'sWj2C6Au-xzKWFTfA-aTOqFfjHdI4bZm', NULL, NULL),
(332, 13, 2, NULL, NULL, NULL, 'YDP45345JKM1022123723DCEAB4', 'PENDING', 49.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG261022180722F8E03FFC', '2026-10-22 12:37:23', '2026-10-22 12:37:23', NULL, NULL, 'YDP45345JKM1022123723DCEAB4', '2a-_uaoig-tvw1pGuRkxG5Ya0ITHasPy', NULL, NULL),
(333, 13, 2, NULL, NULL, NULL, 'YDP45345JKM10221237248B6C7A', 'PENDING', 49.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG261022180722988102CF', '2026-10-22 12:37:24', '2026-10-22 12:37:24', NULL, NULL, 'YDP45345JKM10221237248B6C7A', 'dAt6Snr12HCB7CLB5ZkfT5uIgPy50tSG', NULL, NULL),
(334, 13, 2, NULL, NULL, NULL, 'YDP45345JKM102212372408552D', 'PENDING', 49.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG26102218072374360A1C', '2026-10-22 12:37:24', '2026-10-22 12:37:24', NULL, NULL, 'YDP45345JKM102212372408552D', 'ruX7LulpBg4A51BDFYOieG_pE6W3I4ar', NULL, NULL),
(335, 13, 2, NULL, NULL, NULL, 'YDP45345JKM1022124002166904', 'PENDING', 49.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG261022181000175D08B9', '2026-10-22 12:40:02', '2026-10-22 12:40:02', NULL, NULL, 'YDP45345JKM1022124002166904', 'YyymiRFISvgrHgJkQCxu8KT9C8wQJ1bL', NULL, NULL),
(336, 13, 2, NULL, NULL, NULL, 'YDP45345JKM10221240041C502F', 'PENDING', 49.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG261022181002F83E6614', '2026-10-22 12:40:04', '2026-10-22 12:40:04', NULL, NULL, 'YDP45345JKM10221240041C502F', 'wDfnM6h7VImUy-AOZycwDrABnTdQ_-cy', NULL, NULL),
(337, 13, 2, NULL, NULL, NULL, 'YDP45345JKM102212400794CDC3', 'PENDING', 49.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG26102218100594E0D4A4', '2026-10-22 12:40:07', '2026-10-22 12:40:07', NULL, NULL, 'YDP45345JKM102212400794CDC3', 'ECV6l7rabLTo5ccLpD5Esxc55_cgGSOy', NULL, NULL),
(338, 13, 2, NULL, NULL, NULL, 'YDP45345JKM10221240070B9435', 'PENDING', 49.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG26102218100686780A9B', '2026-10-22 12:40:07', '2026-10-22 12:40:07', NULL, NULL, 'YDP45345JKM10221240070B9435', 'FTgbktRn6xSKMCHaqCdO-P9-0evfjEe-', NULL, NULL),
(339, 13, 2, NULL, NULL, NULL, 'YDP45345JKM1022124008FCB812', 'PENDING', 49.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG2610221810062363102B', '2026-10-22 12:40:08', '2026-10-22 12:40:08', NULL, NULL, 'YDP45345JKM1022124008FCB812', 'lThXroUbODXFlhsCJ1WQs7atyn31iJ8J', NULL, NULL),
(340, 13, 2, NULL, NULL, NULL, 'YDP45345JKM102212400890357C', 'PENDING', 49.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG261022181007CA077DC7', '2026-10-22 12:40:08', '2026-10-22 12:40:08', NULL, NULL, 'YDP45345JKM102212400890357C', 'dUN79B0jkYzJ1E2HdFReB6y0A6sMOOIN', NULL, NULL),
(341, 13, 2, NULL, NULL, NULL, 'YDP45345JKM1022124055FB7621', 'PENDING', 49.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG2610221810535608DE', '2026-10-22 12:40:55', '2026-10-22 12:40:55', NULL, NULL, 'YDP45345JKM1022124055FB7621', 'g464yDRxye-wWnyWxtX3NcEoxWAI2wzc', NULL, NULL),
(342, 13, 2, NULL, NULL, NULL, 'YDP45345JKM1022124640066E75', 'PENDING', 49.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG261022181638578A75D7', '2026-10-22 12:46:40', '2026-10-22 12:46:40', NULL, NULL, 'YDP45345JKM1022124640066E75', 'D2kHTci7chmXPn7WuTIg2RMdoOpbDmam', NULL, NULL),
(343, 13, 2, NULL, NULL, NULL, 'YDP45345JKM10221246422BF01A', 'PENDING', 149.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=149.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG261022181640E98407A4', '2026-10-22 12:46:42', '2026-10-22 12:46:42', NULL, NULL, 'YDP45345JKM10221246422BF01A', 'o5FRmyqLSayz8By1hssZxBblalKojR_E', NULL, NULL),
(344, 13, 2, NULL, NULL, NULL, 'YDP45345JKM10221246426CD8A7', 'PENDING', 149.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=149.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG261022181641F3E92E43', '2026-10-22 12:46:42', '2026-10-22 12:46:42', NULL, NULL, 'YDP45345JKM10221246426CD8A7', 'J48LcTG6ZM8xj_TgD88TcrfcTJNwoJAO', NULL, NULL),
(345, 13, 2, NULL, NULL, NULL, 'YDP45345JKM10221246430142D8', 'PENDING', 149.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=149.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG261022181641A3E2CCC2', '2026-10-22 12:46:43', '2026-10-22 12:46:43', NULL, NULL, 'YDP45345JKM10221246430142D8', 'mnxLbw8fVVwxvqqNOrSvVfHLX8Ptcml5', NULL, NULL),
(346, 13, 2, NULL, NULL, NULL, 'YDP45345JKM10221246445E5465', 'PENDING', 149.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=149.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG2610221816429EE0228E', '2026-10-22 12:46:44', '2026-10-22 12:46:44', NULL, NULL, 'YDP45345JKM10221246445E5465', '66ftjI0JBsC-kGCwNzXpUkStVvEnKdH0', NULL, NULL),
(347, 13, 2, NULL, NULL, NULL, 'YDP45345JKM10221246463C530B', 'PENDING', 149.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=149.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG261022181645C84193C5', '2026-10-22 12:46:46', '2026-10-22 12:46:46', NULL, NULL, 'YDP45345JKM10221246463C530B', 'Y8be3dgJKjaqwd9yXLMTVZDFjj2RCPKA', NULL, NULL),
(348, 13, 2, NULL, NULL, NULL, 'YDP45345JKM1022125052D53D3C', 'PENDING', 49.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG261022182050987A2195', '2026-10-22 12:50:52', '2026-10-22 12:50:52', NULL, NULL, 'YDP45345JKM1022125052D53D3C', '2SKpQGLKXj0m_7oZBiLDu3UeSMrvMQrP', NULL, NULL),
(349, 13, 2, NULL, NULL, NULL, 'YDP45345JKM10221250535D17DF', 'PENDING', 49.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG261022182052574EE61B', '2026-10-22 12:50:53', '2026-10-22 12:50:53', NULL, NULL, 'YDP45345JKM10221250535D17DF', 'dOGDKUqCnYCU5qWrZovrtENeFamXIAiG', NULL, NULL),
(350, 13, 2, NULL, NULL, NULL, 'YDP45345JKM1022125444112C68', 'PENDING', 49.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG26102218244227F551F3', '2026-10-22 12:54:44', '2026-10-22 12:54:44', NULL, NULL, 'YDP45345JKM1022125444112C68', '9f-qJgW7ZoOlCYyE76NGuld1Sh0kBjLE', NULL, NULL),
(351, 13, 2, NULL, NULL, NULL, 'YDP45345JKM10221254466C28E2', 'PENDING', 49.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG2610221824440C703890', '2026-10-22 12:54:46', '2026-10-22 12:54:46', NULL, NULL, 'YDP45345JKM10221254466C28E2', 'cp4VGoVT7wbZygIdgWIO7WpRL3v2DCWq', NULL, NULL),
(352, 13, 2, NULL, NULL, NULL, 'YDP45345JKM1022130001545389', 'PENDING', 49.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG2610221829599306A951', '2026-10-22 13:00:01', '2026-10-22 13:00:01', NULL, NULL, 'YDP45345JKM1022130001545389', 'ZIyX8TggvpaPDOili08gr9HFxjw3aw9S', NULL, NULL),
(353, 13, 2, NULL, NULL, NULL, 'YDP45345JKM102213000395BC5B', 'PENDING', 49.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG26102218300212A33580', '2026-10-22 13:00:03', '2026-10-22 13:00:03', NULL, NULL, 'YDP45345JKM102213000395BC5B', 'ygmefuCwAFRHb3SyatDQU9lpaxhzm01u', NULL, NULL),
(354, 13, 2, NULL, NULL, NULL, 'YDP45345JKM10221300047E2EB1', 'PENDING', 49.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG2610221830024A27CE8E', '2026-10-22 13:00:04', '2026-10-22 13:00:04', NULL, NULL, 'YDP45345JKM10221300047E2EB1', '2tAzdXEjC7vG1436T4QnLQ1LrqSA8IR0', NULL, NULL),
(355, 13, 2, NULL, NULL, NULL, 'YDP45345JKM1022130004D9EEBF', 'PENDING', 49.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG26102218300346524E08', '2026-10-22 13:00:04', '2026-10-22 13:00:05', NULL, NULL, 'YDP45345JKM1022130004D9EEBF', '5GedrwyM98bUXr7M44CgxFBKWnSlOrC9', NULL, NULL),
(356, 13, 2, NULL, NULL, NULL, 'YDP45345JKM1022130005CD9FD0', 'PENDING', 49.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG261022183004253877AC', '2026-10-22 13:00:05', '2026-10-22 13:00:05', NULL, NULL, 'YDP45345JKM1022130005CD9FD0', '0s5mKS9Mg-Mm14nDdpim3uIT7GFZMp6E', NULL, NULL),
(357, 13, 2, NULL, NULL, NULL, 'YDP45345JKM1022130005B1865D', 'PENDING', 49.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG261022183004B2ED5761', '2026-10-22 13:00:05', '2026-10-22 13:00:05', NULL, NULL, 'YDP45345JKM1022130005B1865D', 'y962-Hej4T07eVaw79GAxO5UtHr3KE3u', NULL, NULL),
(358, 13, 2, NULL, NULL, NULL, 'YDP45345JKM10221300064E8B7E', 'PENDING', 49.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG2610221830059E86B520', '2026-10-22 13:00:06', '2026-10-22 13:00:06', NULL, NULL, 'YDP45345JKM10221300064E8B7E', 'EJpelZuCL36z4mphBiQEZLTa59VU4sCX', NULL, NULL),
(359, 13, 2, NULL, NULL, NULL, 'YDP45345JKM102213005754CA78', 'PENDING', 49.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG2610221830558633CC75', '2026-10-22 13:00:57', '2026-10-22 13:00:57', NULL, NULL, 'YDP45345JKM102213005754CA78', '3AYcKUweQUnbilCdWnrsNOD4GXXhEwHI', NULL, NULL),
(360, 13, 2, NULL, NULL, NULL, 'YDP45345JKM10230414464EED00', 'PENDING', 49.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG261023094445D86BD8', '2026-10-23 04:14:46', '2026-10-23 04:14:46', NULL, NULL, 'YDP45345JKM10230414464EED00', 'j73kctncBtM10411c_6_osA4cqVQv7vk', NULL, NULL),
(361, 13, 2, NULL, NULL, NULL, 'YDP45345JKM1023041446B6C22C', 'PENDING', 49.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG261023094446C457CA', '2026-10-23 04:14:46', '2026-10-23 04:14:46', NULL, NULL, 'YDP45345JKM1023041446B6C22C', 'qnnQhLuLvwHDAU-77C5Prldwxa5nrS1J', NULL, NULL),
(362, 13, 2, NULL, NULL, NULL, 'YDP45345JKM1023041448620927', 'PENDING', 49.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG26102309444882355F', '2026-10-23 04:14:48', '2026-10-23 04:14:48', NULL, NULL, 'YDP45345JKM1023041448620927', 'orpPuUAH4f1a-y9jUuFETmOzFh4TgSzX', NULL, NULL),
(363, 13, 2, NULL, NULL, NULL, 'YDP45345JKM10230415051067EE', 'PENDING', 49.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG26102309450552FBB8', '2026-10-23 04:15:05', '2026-10-23 04:15:05', NULL, NULL, 'YDP45345JKM10230415051067EE', 'VnKeVVozfmcEGsQpTCQtNU9g_XQSSwP0', NULL, NULL),
(364, 13, 2, NULL, NULL, NULL, 'YDP45345JKM1023041506BB2485', 'PENDING', 49.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG261023094506C94172', '2026-10-23 04:15:06', '2026-10-23 04:15:06', NULL, NULL, 'YDP45345JKM1023041506BB2485', 'd9_UPkSGQO5KDcKlbd4R0c8R-_v_bJO6', NULL, NULL),
(365, 13, 2, NULL, NULL, NULL, 'YDP45345JKM10230415070205BC', 'PENDING', 49.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG261023094507052C3F', '2026-10-23 04:15:07', '2026-10-23 04:15:07', NULL, NULL, 'YDP45345JKM10230415070205BC', '6hee9G8PY49zI4DwlbJSxX1OYz7fxlSm', NULL, NULL),
(366, 13, 2, NULL, NULL, NULL, 'YDP45345JKM1023041507E258AE', 'PENDING', 49.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG26102309450763F29A', '2026-10-23 04:15:07', '2026-10-23 04:15:07', NULL, NULL, 'YDP45345JKM1023041507E258AE', '_WDhW34D0wI-cWOggZ6pA1rRHCGNAbX3', NULL, NULL),
(367, 13, 2, NULL, NULL, NULL, 'YDP45345JKM102304150779EE1B', 'PENDING', 49.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG2610230945071A3659', '2026-10-23 04:15:07', '2026-10-23 04:15:07', NULL, NULL, 'YDP45345JKM102304150779EE1B', 'lLLEOD7IvBYIF_fK0ImwFALwOc262fXY', NULL, NULL),
(368, 13, 2, NULL, NULL, NULL, 'YDP45345JKM1023041507D51F4D', 'PENDING', 49.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG261023094507241A25', '2026-10-23 04:15:07', '2026-10-23 04:15:07', NULL, NULL, 'YDP45345JKM1023041507D51F4D', 'NicCBOiCdhckMrbk3T9ghsMbLeR-dJIe', NULL, NULL),
(369, 13, 2, NULL, NULL, NULL, 'YDP45345JKM1023041507CB7874', 'PENDING', 49.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG2610230945075A846D', '2026-10-23 04:15:07', '2026-10-23 04:15:07', NULL, NULL, 'YDP45345JKM1023041507CB7874', 'WF17RRJm4_aZEy_iKeXyutso0fLRbMCO', NULL, NULL),
(370, 13, 2, NULL, NULL, NULL, 'YDP45345JKM1023041511D85EC3', 'PENDING', 49.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG261023094511BA81DE', '2026-10-23 04:15:11', '2026-10-23 04:15:11', NULL, NULL, 'YDP45345JKM1023041511D85EC3', 'D89YGeN3N6iwthDdT8g-CRqhmg850uD9', NULL, NULL),
(371, 13, 2, NULL, NULL, NULL, 'YDP45345JKM1023042144B8FAE7', 'PENDING', 49.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG261023095144D8B58F', '2026-10-23 04:21:44', '2026-10-23 04:21:44', NULL, NULL, 'YDP45345JKM1023042144B8FAE7', 'zWX9NmWOvhIv8-eRTnpdumLpOHUkIvIY', NULL, NULL),
(372, 13, 2, NULL, NULL, NULL, 'YDP45345JKM1023043402B9636F', 'PENDING', 49.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG26102310040269044C', '2026-10-23 04:34:02', '2026-10-23 04:34:02', NULL, NULL, 'YDP45345JKM1023043402B9636F', 'CgdXh7qP3fX8TVsD-7kiOBcH1Yd7g1WV', NULL, NULL),
(373, 13, 2, NULL, NULL, NULL, 'YDP45345JKM1023043408C092BF', 'PENDING', 149.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=149.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG261023100408EE3340', '2026-10-23 04:34:08', '2026-10-23 04:34:08', NULL, NULL, 'YDP45345JKM1023043408C092BF', '9--r69r1A6G10dcMPYElT9ku8bCwfQcy', NULL, NULL),
(374, 13, 2, NULL, NULL, NULL, 'YDP45345JKM102304352950D3B3', 'PENDING', 149.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=149.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG261023100529E88742', '2026-10-23 04:35:29', '2026-10-23 04:35:29', NULL, NULL, 'YDP45345JKM102304352950D3B3', 'OxyVh7y1u1FalB7VywIlQ5Vv-uuuwi1T', NULL, NULL),
(375, 13, 2, NULL, NULL, NULL, 'YDP45345JKM1023043530784E87', 'PENDING', 149.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=149.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG2610231005307B1080', '2026-10-23 04:35:30', '2026-10-23 04:35:30', NULL, NULL, 'YDP45345JKM1023043530784E87', '6YbhnZNQKBaeEW6IvRkVUbYS1Sds_Hfc', NULL, NULL),
(376, 13, 2, NULL, NULL, NULL, 'YDP45345JKM102304353005B6E1', 'PENDING', 149.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=149.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG261023100530C18661', '2026-10-23 04:35:30', '2026-10-23 04:35:30', NULL, NULL, 'YDP45345JKM102304353005B6E1', 'ZiRqxDf0_mw2tDz1aIzFhD-9zqkkaOyy', NULL, NULL),
(377, 13, 2, NULL, NULL, NULL, 'YDP45345JKM1023043531713E06', 'PENDING', 149.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=149.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG2610231005306A23AC', '2026-10-23 04:35:31', '2026-10-23 04:35:31', NULL, NULL, 'YDP45345JKM1023043531713E06', '65grHlJJx_cur6F0lvWhv64EzMXMbRQr', NULL, NULL),
(378, 13, 2, NULL, NULL, NULL, 'YDP45345JKM10230435313962AD', 'PENDING', 149.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=149.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG261023100531DAA088', '2026-10-23 04:35:31', '2026-10-23 04:35:31', NULL, NULL, 'YDP45345JKM10230435313962AD', '-qck7WMYaOh5p1vJ4ZEtoaJ7N9FqRszP', NULL, NULL),
(379, 13, 2, NULL, NULL, NULL, 'YDP45345JKM10230440257F8A56', 'PENDING', 49.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG261023101025FA49E4', '2026-10-23 04:40:25', '2026-10-23 04:40:25', NULL, NULL, 'YDP45345JKM10230440257F8A56', '8bj0v3nKiPdF03_HN-b0xsYFcFIhYWP4', NULL, NULL),
(380, 13, 2, NULL, NULL, NULL, 'YDP45345JKM1023044026BC9BF5', 'PENDING', 49.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG2610231010260F693B', '2026-10-23 04:40:26', '2026-10-23 04:40:26', NULL, NULL, 'YDP45345JKM1023044026BC9BF5', 'JkR5oLTnRjcx-2tXhJoY5-L8ik--LwM6', NULL, NULL),
(381, 13, 2, NULL, NULL, NULL, 'YDP45345JKM1023044032D75DD3', 'PENDING', 399.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=399.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG261023101032F5E81C', '2026-10-23 04:40:32', '2026-10-23 04:40:33', NULL, NULL, 'YDP45345JKM1023044032D75DD3', 'q90l1_ePViHN_CtK2qPx0dr4m854N3gZ', NULL, NULL),
(382, 13, 2, NULL, NULL, NULL, 'YDP45345JKM10230440378B8E84', 'PENDING', 399.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=399.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG261023101037AD7CEC', '2026-10-23 04:40:37', '2026-10-23 04:40:37', NULL, NULL, 'YDP45345JKM10230440378B8E84', 'VTH5FXOU_ggqYkv1A_rdtnR6Cee6IS_M', NULL, NULL),
(383, 13, 2, NULL, NULL, NULL, 'YDP45345JKM1023044037B7400C', 'PENDING', 399.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=399.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG26102310103783D0B2', '2026-10-23 04:40:37', '2026-10-23 04:40:37', NULL, NULL, 'YDP45345JKM1023044037B7400C', 'JtLa2_ntgnOrtYlSu56tvErhM8TLH1Sd', NULL, NULL),
(384, 13, 2, NULL, NULL, NULL, 'YDP45345JKM1023044038B8ADF4', 'PENDING', 399.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=399.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG261023101037B5A30E', '2026-10-23 04:40:38', '2026-10-23 04:40:38', NULL, NULL, 'YDP45345JKM1023044038B8ADF4', 'leG9S8BkpLGhSyeD2E87pqmSZIDpwbmg', NULL, NULL),
(385, 13, 2, NULL, NULL, NULL, 'YDP45345JKM10230440388362B9', 'PENDING', 399.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=399.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG2610231010381684F1', '2026-10-23 04:40:38', '2026-10-23 04:40:38', NULL, NULL, 'YDP45345JKM10230440388362B9', 'VqDB1ox21B1bn7siwp58Sd8NSmB5y07B', NULL, NULL),
(386, 13, 2, NULL, NULL, NULL, 'YDP45345JKM10230440380405DA', 'PENDING', 399.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=399.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG261023101038C7E8E0', '2026-10-23 04:40:38', '2026-10-23 04:40:38', NULL, NULL, 'YDP45345JKM10230440380405DA', '7qKyvWVcdg7j9Dxw0ghayFJdHSjKN3Pc', NULL, NULL),
(387, 13, 2, NULL, NULL, NULL, 'YDP45345JKM1023044038E00AA2', 'PENDING', 399.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=399.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG26102310103814963C', '2026-10-23 04:40:38', '2026-10-23 04:40:38', NULL, NULL, 'YDP45345JKM1023044038E00AA2', '5U4yWFpeAxy_iyzLQCmb7shq22Lkg0yv', NULL, NULL),
(388, 13, 2, NULL, NULL, NULL, 'YDP45345JKM102304404176DE86', 'PENDING', 399.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=399.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG261023101041CD3ED8', '2026-10-23 04:40:41', '2026-10-23 04:40:41', NULL, NULL, 'YDP45345JKM102304404176DE86', 'YPPTefgxHXbmMZdv_4Ivkafui_1X3hsp', NULL, NULL),
(389, 13, 2, NULL, NULL, NULL, 'YDP45345JKM1023044041F89550', 'PENDING', 399.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=399.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG261023101041784D58', '2026-10-23 04:40:41', '2026-10-23 04:40:41', NULL, NULL, 'YDP45345JKM1023044041F89550', 'jHYHiAHeNU2VI0ADWaIZhbCazpeUkaCA', NULL, NULL),
(390, 13, 2, NULL, NULL, NULL, 'YDP45345JKM102304404108679F', 'PENDING', 399.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=399.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG26102310104170F109', '2026-10-23 04:40:41', '2026-10-23 04:40:41', NULL, NULL, 'YDP45345JKM102304404108679F', '9bwBvNk3HQu1MNEsR_FNtdGXN8z7K-QA', NULL, NULL),
(391, 13, 2, NULL, NULL, NULL, 'YDP45345JKM102304404142C847', 'PENDING', 399.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=399.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG261023101041D126D9', '2026-10-23 04:40:41', '2026-10-23 04:40:41', NULL, NULL, 'YDP45345JKM102304404142C847', 'ZeBTdshJjVIZpRnevO4mFZb2raB4CEZF', NULL, NULL),
(392, 13, 2, NULL, NULL, NULL, 'YDP45345JKM102304461928D3D6', 'PENDING', 149.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=149.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG2610231016192FB17E', '2026-10-23 04:46:19', '2026-10-23 04:46:19', NULL, NULL, 'YDP45345JKM102304461928D3D6', 'A6vvj7_K_DM8NaeIN_XYIeiA4Gx1W7ua', NULL, NULL),
(393, 13, 2, NULL, NULL, NULL, 'YDP45345JKM1023044621B46DC4', 'PENDING', 149.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=149.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG26102310162155887B', '2026-10-23 04:46:21', '2026-10-23 04:46:21', NULL, NULL, 'YDP45345JKM1023044621B46DC4', 'B5p6UvDnx2oWuPSDumQ-QLJ12oE8PzZl', NULL, NULL),
(394, 13, 2, NULL, NULL, NULL, 'YDP45345JKM1023044621EA3445', 'PENDING', 149.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=149.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG261023101621791DFB', '2026-10-23 04:46:21', '2026-10-23 04:46:21', NULL, NULL, 'YDP45345JKM1023044621EA3445', '7zVZwBGQf9ki_jgfgjlTnA879dk7_Sc-', NULL, NULL),
(395, 13, 2, NULL, NULL, NULL, 'YDP45345JKM10230446214CBD43', 'PENDING', 149.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=149.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG2610231016216440D8', '2026-10-23 04:46:21', '2026-10-23 04:46:21', NULL, NULL, 'YDP45345JKM10230446214CBD43', 'dE3_pbRl2VX-LNLuUF0618YcD-MhWugz', NULL, NULL),
(396, 13, 2, NULL, NULL, NULL, 'YDP45345JKM102304462222D3E0', 'PENDING', 149.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=149.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG261023101622466CC5', '2026-10-23 04:46:22', '2026-10-23 04:46:22', NULL, NULL, 'YDP45345JKM102304462222D3E0', 'vMozNw8avmvgSPOslLiZF5aLznp3A7AG', NULL, NULL),
(397, 13, 2, NULL, NULL, NULL, 'YDP45345JKM10230446229E6D3F', 'PENDING', 149.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=149.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG261023101622F6B3DD', '2026-10-23 04:46:22', '2026-10-23 04:46:22', NULL, NULL, 'YDP45345JKM10230446229E6D3F', '5EtAFmPD9bevY6dwak6ELTiuuecONysu', NULL, NULL),
(398, 13, 2, NULL, NULL, NULL, 'YDP45345JKM1023044622B28AA9', 'PENDING', 149.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=149.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG261023101622B9339E', '2026-10-23 04:46:22', '2026-10-23 04:46:22', NULL, NULL, 'YDP45345JKM1023044622B28AA9', 'yAMPEQvUlzpfaLY9dCTuVDK24kt8JFYb', NULL, NULL),
(399, 13, 2, NULL, NULL, NULL, 'YDP45345JKM1023044622A0E5C4', 'PENDING', 149.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=149.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG261023101622133A02', '2026-10-23 04:46:22', '2026-10-23 04:46:22', NULL, NULL, 'YDP45345JKM1023044622A0E5C4', 'kEM9Bmnm1_ecJZxqKsIAEUZa93b6794k', NULL, NULL),
(400, 13, 2, NULL, NULL, NULL, 'YDP45345JKM10230446235EA076', 'PENDING', 149.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=149.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG261023101623DAC5CD', '2026-10-23 04:46:23', '2026-10-23 04:46:23', NULL, NULL, 'YDP45345JKM10230446235EA076', '2XSQMhiH5YgZ5qeTgk_orCGlEdzLf1np', NULL, NULL),
(401, 13, 2, NULL, NULL, NULL, 'YDP45345JKM1023044624783022', 'PENDING', 149.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=149.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG2610231016245AE105', '2026-10-23 04:46:24', '2026-10-23 04:46:24', NULL, NULL, 'YDP45345JKM1023044624783022', 'wkxa0RQ98umF3-Bpg4dIhIANKZyQMpkN', NULL, NULL),
(402, 13, 2, NULL, NULL, NULL, 'YDP45345JKM1023044624ABDA36', 'PENDING', 149.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=149.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG261023101624922996', '2026-10-23 04:46:24', '2026-10-23 04:46:24', NULL, NULL, 'YDP45345JKM1023044624ABDA36', 'gSzmdG7tbcR-WgrN21he1m4Zh1fgsv_Y', NULL, NULL),
(403, 13, 2, NULL, NULL, NULL, 'YDP45345JKM10230454199B850B', 'PENDING', 149.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=149.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG261023102419491B45', '2026-10-23 04:54:19', '2026-10-23 04:54:19', NULL, NULL, 'YDP45345JKM10230454199B850B', 'xMfrZy6F4r5m2tCKO4HeFQQfl37rvwBg', NULL, NULL),
(404, 13, 2, NULL, NULL, NULL, 'YDP45345JKM10230455216C4C09', 'PENDING', 49.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG2610231025219F756F', '2026-10-23 04:55:21', '2026-10-23 04:55:21', NULL, NULL, 'YDP45345JKM10230455216C4C09', 'd67BGJghYJcbtz9fNYEZKnZxmYsfYC9K', NULL, NULL),
(405, 13, 2, NULL, NULL, NULL, 'YDP45345JKM1023050112A4C3DD', 'PENDING', 49.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG2610231031125D1C9E', '2026-10-23 05:01:12', '2026-10-23 05:01:12', NULL, NULL, 'YDP45345JKM1023050112A4C3DD', 'WMWmuvyvggtN5iZjhaKVD-mMexh7wx9B', NULL, NULL);
INSERT INTO `transactions` (`id`, `customer_id`, `bank_id`, `route_sms_device_row_id`, `route_account_last4`, `route_reserved_until`, `reference`, `status`, `requested_amount`, `confirmed_amount`, `intent_uri`, `upi_txn_id`, `rrn`, `payer_vpa`, `confirmation_source`, `raw_confirmation`, `customer_reported_utr`, `customer_reported_email`, `buyer_name`, `verified_utr`, `customer_reported_at`, `utr_screenshot_path`, `utr_screenshot_orig`, `limit_breach`, `limit_note`, `service`, `settlement_status`, `invoice_ref`, `created_at`, `updated_at`, `settlement_id`, `sms_match`, `adc_payment_id`, `adc_public_token`, `customer_paid_ack_at`, `origin_page`) VALUES
(406, 13, 2, NULL, NULL, NULL, 'YDP45345JKM1023050124E6698C', 'PENDING', 49.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG26102310312468E67C', '2026-10-23 05:01:24', '2026-10-23 05:01:24', NULL, NULL, 'YDP45345JKM1023050124E6698C', '2cIcb9xKaZbJ7hsvD404R0IEqUzPBddM', NULL, NULL),
(407, 13, 2, NULL, NULL, NULL, 'YDP45345JKM102305154392BACA', 'PENDING', 49.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG2610231045435D6E1C', '2026-10-23 05:15:43', '2026-10-23 05:15:43', NULL, NULL, 'YDP45345JKM102305154392BACA', 'di94ArdFDGLN6rzkrdFVUvVhl1DBZp4O', NULL, NULL),
(408, 13, 2, NULL, NULL, NULL, 'YDP45345JKM10230523227FC20E', 'PENDING', 49.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG261023105322AEEA43', '2026-10-23 05:23:22', '2026-10-23 05:23:22', NULL, NULL, 'YDP45345JKM10230523227FC20E', 'uR6vDcw7_0K2XnHYajZsnPoRrjxzu1an', NULL, NULL),
(409, 13, 2, NULL, NULL, NULL, 'YDP45345JKM10230523281DEFE2', 'PENDING', 49.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'lollGames', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-23 05:23:28', '2026-10-23 05:23:28', NULL, NULL, 'YDP45345JKM10230523281DEFE2', 'QZOIn8n7hylH9heH21bmWgLJUH6M4-H7', NULL, NULL),
(410, 13, 2, NULL, NULL, NULL, 'YDP45345JKM102305343064493E', 'PENDING', 49.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'lollGames', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-23 05:34:30', '2026-10-23 05:34:30', NULL, NULL, 'YDP45345JKM102305343064493E', 'bhfk0sKZEYd6UIN9xMWXu6wsSICCWdK9', NULL, NULL),
(411, 13, 2, NULL, NULL, NULL, 'YDP45345JKM1023053520D1DB97', 'FAILED', 49.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.00&cu=INR&mc=1520', NULL, NULL, NULL, 'CUSTOMER_CANCEL', NULL, NULL, NULL, 'lollGames', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', NULL, '2026-10-23 05:35:20', '2026-10-23 05:35:24', NULL, NULL, 'YDP45345JKM1023053520D1DB97', 'HWVxtC4rwiIgC8Cu5jEK4pE5BuBtlS6y', NULL, NULL),
(412, 13, 2, NULL, NULL, NULL, 'YDP45345JKM10230535465BC9F4', 'FAILED', 49.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.00&cu=INR&mc=1520', NULL, NULL, NULL, 'CUSTOMER_CANCEL', NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'N/A', 'YG261023110545DA8354', '2026-10-23 05:35:46', '2026-10-23 05:35:53', NULL, NULL, 'YDP45345JKM10230535465BC9F4', 'Zc1yiTiOjXzeC5uVDp-Gpfk3jnYl_WHW', NULL, NULL),
(413, 13, 2, NULL, NULL, NULL, 'YDP45345JKM10230540370D17EA', 'PENDING', 49.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG261023111037E7B289', '2026-10-23 05:40:37', '2026-10-23 05:40:37', NULL, NULL, 'YDP45345JKM10230540370D17EA', 'XQ94qKQiT1LbP5vRwjcz6dRoZoxVQ_d5', NULL, NULL),
(414, 13, 2, NULL, NULL, NULL, 'YDP45345JKM1023055003615DD2', 'PENDING', 49.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG261023112002D045A9', '2026-10-23 05:50:03', '2026-10-23 05:50:03', NULL, NULL, 'YDP45345JKM1023055003615DD2', '5EIdrrxWjShW_IDe2IUAfCExuFh-v_d-', NULL, NULL),
(415, 13, 2, NULL, NULL, NULL, 'YDP45345JKM102305503504DA1D', 'PENDING', 49.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG261023112035C17C3F', '2026-10-23 05:50:35', '2026-10-23 05:50:35', NULL, NULL, 'YDP45345JKM102305503504DA1D', '2WaYx9jwH3-aHIa8VkaJw4MAHJErJu-2', NULL, NULL),
(416, 13, 2, NULL, NULL, NULL, 'YDP45345JKM102306173576F041', 'PENDING', 49.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG261023114734CF5893', '2026-10-23 06:17:35', '2026-10-23 06:17:35', NULL, NULL, 'YDP45345JKM102306173576F041', 'UPrNyJqXZ-Bg0Mg_qDrl10-okxpChkil', NULL, NULL),
(417, 13, 2, NULL, NULL, NULL, 'YDP45345JKM102306174874D789', 'PENDING', 49.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG261023114748FB136F', '2026-10-23 06:17:48', '2026-10-23 06:17:48', NULL, NULL, 'YDP45345JKM102306174874D789', 'K9mLcH2HhKfU2-DIzqxRG3cMDbTYotyX', NULL, NULL),
(418, 13, 2, NULL, NULL, NULL, 'YDP45345JKM102306214398006D', 'PENDING', 49.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG2610231151435C379E', '2026-10-23 06:21:43', '2026-10-23 06:21:43', NULL, NULL, 'YDP45345JKM102306214398006D', 'yaMAZmdj2DVCkNIQLifn-95hG9ruMhnR', NULL, NULL),
(419, 13, 2, NULL, NULL, NULL, 'YDP45345JKM102310591437B05E', 'PENDING', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=1.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'lollGames', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-23 10:59:14', '2026-10-23 10:59:14', NULL, NULL, 'YDP45345JKM102310591437B05E', 'HMIshZyE1IjxaZ8QI5IPjurEy0xN0rXw', NULL, NULL),
(420, 13, 2, NULL, NULL, NULL, 'YDP45345JKM1023110253EB37B6', 'PENDING', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=1.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'lollGames', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-23 11:02:53', '2026-10-23 11:03:13', NULL, NULL, 'YDP45345JKM1023110253EB37B6', 'UcqK3Me1kKd6-qs406pdC7iJ6eml_7CW', '2026-10-23 11:03:13', NULL),
(421, 13, 2, NULL, NULL, NULL, 'YDP45345JKM102311291221100C', 'PENDING', 49.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=49.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mimi', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'YG261023165911960371', '2026-10-23 11:29:12', '2026-10-23 11:29:12', NULL, NULL, 'YDP45345JKM102311291221100C', 'iR4sE1aIHhu6zRoEfDnTsUmDN-otZrfc', NULL, NULL),
(422, 13, 2, NULL, NULL, NULL, 'YDP45345JKM1026101450B764DE', 'PENDING', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=1.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'lollGames', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-26 10:14:50', '2026-10-26 10:15:07', NULL, NULL, 'YDP45345JKM1026101450B764DE', 'RT0KUhDlBBeEVJuNB7ZMrOg5r11LrPal', '2026-10-26 10:15:07', NULL),
(423, 13, 6, NULL, NULL, NULL, 'YDP45345BAL102610173464D3C4', 'PENDING', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=BALAJI%20CAFE&tr=EZYS7815867452&am=1.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'lollGames', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-26 10:17:34', '2026-10-26 10:17:55', NULL, NULL, 'YDP45345BAL102610173464D3C4', '1QI-PiH6DRwvfB2kN5aWLFo7TzhuK4QI', '2026-10-26 10:17:55', NULL),
(424, 13, 2, NULL, NULL, NULL, 'YDP45345JKM102610324894955C', 'PENDING', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=1.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'lollGames', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-26 10:32:48', '2026-10-26 10:32:48', NULL, NULL, 'YDP45345JKM102610324894955C', '_CsZPZMUEqkWZ3bb2uawTIQODwrATTJ0', NULL, NULL),
(425, 13, 2, NULL, NULL, NULL, 'YDP45345JKM1026103328FDD0EB', 'PENDING', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=1.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'lollGames', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-26 10:33:28', '2026-10-26 10:33:40', NULL, NULL, 'YDP45345JKM1026103328FDD0EB', '5GE-quUPH4JXfUC20LGEQwYepYpvrzG9', '2026-10-26 10:33:40', NULL),
(426, 13, 2, NULL, NULL, NULL, 'YDP45345JKM1026113249B7FDA5', 'PENDING', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=1.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'lollGames', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-26 11:32:49', '2026-10-26 11:33:16', NULL, NULL, 'YDP45345JKM1026113249B7FDA5', 'xOMwO_AtTWE3iU8am9z7gY0ZmeyqSGMS', '2026-10-26 11:33:16', NULL),
(427, 13, 2, NULL, NULL, NULL, 'YDP45345JKM1026120039140E71', 'SUCCESS', 1.00, 1.00, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=1.00&cu=INR&mc=1520', '629989971666', '629989971666', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":172,\"account_last4\":\"4270\"}', NULL, NULL, 'lollGames', '629989971666', NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-26 12:00:39', '2026-10-26 12:01:03', NULL, 'SUCCESS', 'YDP45345JKM1026120039140E71', 'L0RKAebl0vm7mnCVbYxBlp4zNkS4bm4E', '2026-10-26 12:01:00', NULL),
(428, 13, 2, NULL, NULL, NULL, 'YDP45345JKM1026120330EDD8A9', 'SUCCESS', 1.00, 1.00, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=1.00&cu=INR&mc=1520', '629996765743', '629996765743', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":174,\"account_last4\":\"4270\"}', NULL, NULL, 'lollGames', '629996765743', NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-26 12:03:30', '2026-10-26 12:04:16', NULL, 'SUCCESS', 'YDP45345JKM1026120330EDD8A9', 'n6YF7wnhknPT7L6ZXaU6BIKTbYDJMrcU', '2026-10-26 12:04:10', NULL),
(429, 13, 3, NULL, NULL, NULL, 'YDP45345KKK102612183755D521', 'SUCCESS', 1.00, 1.00, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=K%20K%20K%20ENTERPRISES&tr=EZYS9640943427&am=1.00&cu=INR&mc=1520', '629935787497', '629935787497', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":176,\"account_last4\":\"4270\"}', NULL, NULL, 'lollGames', '629935787497', NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-26 12:18:37', '2026-10-26 12:19:01', NULL, 'SUCCESS', 'YDP45345KKK102612183755D521', 'gDBHdbVNr6LCJzwIqZvL7WcaPzpuPY2F', '2026-10-26 12:18:55', NULL),
(430, 13, 2, NULL, NULL, NULL, 'YDP45345JKM1026143105BDE552', 'SUCCESS', 10.00, 10.00, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=10.00&cu=INR&mc=1520', '666529910458', '666529910458', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":178,\"account_last4\":\"4270\"}', NULL, NULL, 'lollGames', '666529910458', NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-26 14:31:05', '2026-10-26 14:31:41', NULL, 'SUCCESS', 'YDP45345JKM1026143105BDE552', 'BQXqLe6szDQD5rcmwU_swuCRHCRTXNpa', '2026-10-26 14:31:36', NULL),
(431, 13, 2, NULL, NULL, NULL, 'YDP45345JKM10270153294F46D1', 'PENDING', 100.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=100.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'lollGames', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-27 01:53:29', '2026-10-27 01:53:51', NULL, NULL, 'YDP45345JKM10270153294F46D1', '_xk1N64-3x8bUtG-SwmHUJBIy493fxTU', '2026-10-27 01:53:51', NULL),
(432, 13, 2, NULL, NULL, NULL, 'YDP45345JKM1027021407493514', 'SUCCESS', 10.00, 10.00, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=10.00&cu=INR&mc=1520', '913602408785', '913602408785', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":182,\"account_last4\":\"4270\"}', NULL, NULL, 'lollGames', '913602408785', NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-27 02:14:07', '2026-10-27 02:15:16', NULL, 'SUCCESS', 'YDP45345JKM1027021407493514', 'ruUA0FpUDl9YT7W4S8OqwuCpeo3oa8Md', '2026-10-27 02:15:10', NULL),
(433, 13, 2, NULL, NULL, NULL, 'YDP45345JKM1027143358C859D9', 'SUCCESS', 100.00, 100.00, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=100.00&cu=INR&mc=1520', '666668688869', '666668688869', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":184,\"account_last4\":\"4270\"}', NULL, NULL, 'lollGames', '666668688869', NULL, NULL, NULL, 1, 'week successful total 123.00 > limit 100.00', 'UPI', 'UNSETTLED', NULL, '2026-10-27 14:33:58', '2026-10-27 14:34:27', NULL, 'SUCCESS', 'YDP45345JKM1027143358C859D9', 'O0P8xuAn49_rf07RITAj3LMvu8J49MSQ', '2026-10-27 14:34:27', NULL),
(434, 13, 2, NULL, NULL, NULL, 'YDP45345JKM1028015437F43F35', 'SUCCESS', 30.00, 30.00, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=30.00&cu=INR&mc=1520', '630195904534', '630195904534', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":186,\"account_last4\":\"4270\"}', NULL, NULL, 'lollGames', '630195904534', NULL, NULL, NULL, 1, 'week successful total 153.00 > limit 100.00', 'UPI', 'UNSETTLED', NULL, '2026-10-28 01:54:37', '2026-10-28 01:55:05', NULL, 'SUCCESS', 'YDP45345JKM1028015437F43F35', '_qGU75bNZg9VojaZeiXC7udAXLeNwTlz', '2026-10-28 01:55:01', NULL),
(435, 13, 2, NULL, NULL, NULL, 'YDP45345JKM10280651302E21C9', 'SUCCESS', 28.00, 28.00, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=28.00&cu=INR&mc=1520', '539036708648', '539036708648', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":188,\"account_last4\":\"4270\"}', NULL, NULL, 'lollGames', '539036708648', NULL, NULL, NULL, 1, 'week successful total 181.00 > limit 100.00', 'UPI', 'UNSETTLED', NULL, '2026-10-28 06:51:30', '2026-10-28 06:52:02', NULL, 'SUCCESS', 'YDP45345JKM10280651302E21C9', 'zNgx_vBGNyS_syZRHPypTXCDdpR73bfn', '2026-10-28 06:52:02', NULL),
(436, 5, 2, NULL, NULL, NULL, 'YDPT0010JKM1028082954C8BC17', 'SUCCESS', 65.00, 65.00, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=65.00&cu=INR&mc=1520', '630174012633', '630174012633', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":190,\"account_last4\":\"4270\"}', NULL, NULL, 'Super Chefs', '630174012633', NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-28 08:29:54', '2026-10-28 08:30:49', NULL, 'SUCCESS', 'YDPT0010JKM1028082954C8BC17', '_zHCh4pdEKvBoJNLnACwgv3tZs2yuWX_', '2026-10-28 08:30:49', NULL),
(437, 13, 2, NULL, NULL, NULL, 'YDP45345JKM1028094757C72E54', 'PENDING', 500.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=500.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'lollGames', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-28 09:47:57', '2026-10-28 09:47:57', NULL, NULL, 'YDP45345JKM1028094757C72E54', 'YQgY7oSEocVAbzJMzly7NtEAbHPICEjb', NULL, NULL),
(438, 13, 2, NULL, NULL, NULL, 'YDP45345JKM1028111630C72221', 'SUCCESS', 10.00, 10.00, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=10.00&cu=INR&mc=1520', '116927947791', '116927947791', NULL, 'BANK_SMS_AUTO:reference', '{\"source\":\"BANK_SMS_AMOUNT_MATCH\",\"event_id\":192,\"account_last4\":\"4270\"}', NULL, NULL, 'lollGames', '116927947791', NULL, NULL, NULL, 1, 'week successful total 191.00 > limit 100.00', 'UPI', 'UNSETTLED', NULL, '2026-10-28 11:16:30', '2026-10-28 11:17:07', NULL, 'SUCCESS', 'YDP45345JKM1028111630C72221', 'noliBj9h0LgMNk4VHgZ8XeqX6YJ3qxxw', '2026-10-28 11:17:07', NULL),
(439, 14, 2, NULL, NULL, NULL, 'YDP23434JKM102811210255CFB6', 'PENDING', 100.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=100.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'uncle test 10', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-28 11:21:02', '2026-10-28 11:21:07', NULL, NULL, 'YDP23434JKM102811210255CFB6', 'QPo2v6yzIYpN4MOPps8mB6_mg94iWzbq', '2026-10-28 11:21:07', NULL),
(442, 3, 2, NULL, NULL, NULL, 'YDPT0003JKM1029060016FDE56D', 'PENDING', 100.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=100.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Suresh Sir', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', 'TEST-POSTMAN-001', '2026-10-29 06:00:16', '2026-10-29 06:00:16', NULL, NULL, 'YDPT0003JKM1029060016FDE56D', 'RiR2uQXyQiRhTRwm9WRmq3iG92J9EBag', NULL, NULL),
(443, 13, 2, NULL, NULL, NULL, 'YDP45345JKM1029094955B56812', 'PENDING', 100.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=100.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'lollGames', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-29 09:49:55', '2026-10-29 09:49:55', NULL, NULL, 'YDP45345JKM1029094955B56812', 'stBXYVsDJCBcq4i4Z1f3XLaaZ87G0-Qo', NULL, NULL),
(444, 13, 2, NULL, NULL, NULL, 'YDP45345JKM10290953429F8E7E', 'PENDING', 100.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=100.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'lollGames', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-29 09:53:42', '2026-10-29 09:53:42', NULL, NULL, 'YDP45345JKM10290953429F8E7E', 'mxFFGiQ7cDfsUs86gU96izHmuvmCP8wo', NULL, NULL),
(445, 13, 2, NULL, NULL, NULL, 'YDP45345JKM10290955483102AF', 'PENDING', 100.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=100.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'lollGames', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-29 09:55:48', '2026-10-29 09:55:48', NULL, NULL, 'YDP45345JKM10290955483102AF', 'yHl5rAHacNP5VBkbOWLZ0p-M0R-BoYrW', NULL, NULL),
(446, 17, 2, NULL, NULL, NULL, 'YDPIDRAMJKM103006291965156F', 'PENDING', 100.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=100.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'bamsbam', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-30 06:29:19', '2026-10-30 06:29:19', NULL, NULL, 'YDPIDRAMJKM103006291965156F', 'm51g7q9rONH6WE4oPLT6OoJ2GAhgvaXC', NULL, NULL),
(447, 20, 2, NULL, NULL, NULL, 'DEMOTXN202610311249027D8B0D', 'SUCCESS', 100000.00, 100000.00, 'upi://demo-seed', NULL, NULL, NULL, 'DEMO_SEED', NULL, NULL, NULL, 'Demo Wallet Customer', NULL, NULL, NULL, NULL, 0, '', 'DEMO_SEED', 'UNSETTLED', NULL, '2026-10-31 07:19:02', '2026-10-31 07:19:55', NULL, NULL, NULL, NULL, NULL, NULL),
(448, 20, 2, NULL, NULL, NULL, 'YDPO100KJKM103108105830B962', 'PENDING', 500.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=500.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Demo Wallet Customer', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-31 08:10:58', '2026-10-31 08:10:58', NULL, NULL, 'YDPO100KJKM103108105830B962', 'ULwAh47_k85KKRjvi_4irDhEt7jnzYvr', NULL, NULL),
(449, 20, 2, NULL, NULL, NULL, 'YDPO100KJKM10310822432437C6', 'PENDING', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=1.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Demo Wallet Customer', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-31 08:22:43', '2026-10-31 08:22:43', NULL, NULL, 'YDPO100KJKM10310822432437C6', 'rfL0S6wzd3Tzxxg7skduUHITZzCJrxLI', NULL, NULL),
(450, 20, 2, NULL, NULL, NULL, 'YDPO100KJKM10311000138EE783', 'PENDING', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=1.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Demo Wallet Customer', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-31 10:00:13', '2026-10-31 10:00:13', NULL, NULL, 'YDPO100KJKM10311000138EE783', 'ykf-RfthtabAhlKCBeKZiql8zrTeQBS-', NULL, NULL),
(451, 4, 2, NULL, NULL, NULL, 'YDP99392JKM10311420581C9EA3', 'PENDING', 100.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=100.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'mamiya', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-31 14:20:58', '2026-10-31 14:20:58', NULL, NULL, 'YDP99392JKM10311420581C9EA3', 'bZLJ7NNcxI4gul2rCeY7tAXDlMumKyQg', NULL, 'portal'),
(452, 17, 2, NULL, NULL, NULL, 'YDPIDRAMJKM10311522557181AF', 'PENDING', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=1.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'bamsbam', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-31 15:22:55', '2026-10-31 15:22:55', NULL, NULL, 'YDPIDRAMJKM10311522557181AF', 'g0VPaQ4vZf6Yol12_5FB-auIIY9x1sXG', NULL, 'portal'),
(453, 17, 2, NULL, NULL, NULL, 'YDPIDRAMJKM1031152723B177CB', 'PENDING', 1.00, NULL, 'upi://pay?pa=msgreenrisingagrilimited.eazypay@icici&pn=J%20K%20MERCHANT&tr=EZYS9640941904&am=1.00&cu=INR&mc=1520', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'bamsbam', NULL, NULL, NULL, NULL, 0, '', 'UPI', 'UNSETTLED', NULL, '2026-10-31 15:27:23', '2026-10-31 15:27:23', NULL, NULL, 'YDPIDRAMJKM1031152723B177CB', 'KfNkaSnD_NIz0W4moSfMQI6AODFkQ5Rj', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `wallet_balances`
--

CREATE TABLE `wallet_balances` (
  `customer_id` bigint UNSIGNED NOT NULL,
  `available_balance` decimal(14,2) NOT NULL DEFAULT '0.00',
  `pending_balance` decimal(14,2) NOT NULL DEFAULT '0.00',
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `wallet_balances`
--

INSERT INTO `wallet_balances` (`customer_id`, `available_balance`, `pending_balance`, `updated_at`) VALUES
(3, 0.00, 0.00, '2026-09-30 14:52:34'),
(4, 0.00, 0.00, '2026-10-10 12:34:08'),
(13, 0.00, 0.00, '2026-10-29 12:09:28');

-- --------------------------------------------------------

--
-- Table structure for table `wallet_ledger`
--

CREATE TABLE `wallet_ledger` (
  `id` bigint UNSIGNED NOT NULL,
  `customer_id` bigint UNSIGNED NOT NULL,
  `transaction_id` bigint UNSIGNED DEFAULT NULL,
  `entry_type` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `reference` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `amount` decimal(14,2) NOT NULL,
  `note` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wallet_recharges`
--

CREATE TABLE `wallet_recharges` (
  `id` bigint UNSIGNED NOT NULL,
  `customer_id` bigint UNSIGNED NOT NULL,
  `transaction_id` bigint UNSIGNED DEFAULT NULL,
  `reference` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `amount` decimal(14,2) NOT NULL,
  `status` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'PENDING',
  `bank_id` bigint UNSIGNED DEFAULT NULL,
  `utr` varchar(160) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `credited_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wallet_withdrawals`
--

CREATE TABLE `wallet_withdrawals` (
  `id` bigint UNSIGNED NOT NULL,
  `customer_id` bigint UNSIGNED NOT NULL,
  `reference` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `amount` decimal(14,2) NOT NULL,
  `account_name` varchar(180) COLLATE utf8mb4_unicode_ci NOT NULL,
  `account_number` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ifsc` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'PENDING',
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `withdrawal_email_outbox`
--

CREATE TABLE `withdrawal_email_outbox` (
  `id` bigint UNSIGNED NOT NULL,
  `request_id` bigint UNSIGNED NOT NULL,
  `event` varchar(40) COLLATE utf8mb4_general_ci NOT NULL,
  `recipient` varchar(190) COLLATE utf8mb4_general_ci NOT NULL,
  `subject` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `body` text COLLATE utf8mb4_general_ci NOT NULL,
  `status` varchar(10) COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'PENDING',
  `attempts` int NOT NULL DEFAULT '0',
  `last_error` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `sent_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `withdrawal_requests`
--

CREATE TABLE `withdrawal_requests` (
  `id` bigint UNSIGNED NOT NULL,
  `customer_id` bigint UNSIGNED NOT NULL,
  `reference` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `amount` decimal(14,2) NOT NULL,
  `status` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'REQUESTED',
  `account_holder` varchar(180) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `bank_name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `account_number` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ifsc` varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL,
  `admin_note` text COLLATE utf8mb4_unicode_ci,
  `bank_ref` varchar(160) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `processed_by` varchar(80) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `processed_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `withdrawal_requests_v1`
--

CREATE TABLE `withdrawal_requests_v1` (
  `id` bigint UNSIGNED NOT NULL,
  `request_ref` varchar(40) COLLATE utf8mb4_general_ci NOT NULL,
  `customer_id` bigint UNSIGNED NOT NULL,
  `request_key` varchar(80) COLLATE utf8mb4_general_ci NOT NULL,
  `amount` decimal(14,2) NOT NULL,
  `available_before` decimal(14,2) NOT NULL,
  `company_name` varchar(190) COLLATE utf8mb4_general_ci NOT NULL,
  `account_holder_name` varchar(190) COLLATE utf8mb4_general_ci NOT NULL,
  `account_number_enc` text COLLATE utf8mb4_general_ci NOT NULL,
  `account_last4` char(4) COLLATE utf8mb4_general_ci NOT NULL,
  `bank_name` varchar(190) COLLATE utf8mb4_general_ci NOT NULL,
  `ifsc` varchar(11) COLLATE utf8mb4_general_ci NOT NULL,
  `branch_name` varchar(190) COLLATE utf8mb4_general_ci NOT NULL,
  `branch_address` varchar(500) COLLATE utf8mb4_general_ci NOT NULL,
  `account_type` enum('SAVINGS','CURRENT') COLLATE utf8mb4_general_ci NOT NULL,
  `mobile` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `email` varchar(190) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `status` varchar(40) COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'PENDING_ADMIN_APPROVAL',
  `bank_utr` varchar(120) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `admin_note` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `requested_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `processing_at` datetime DEFAULT NULL,
  `paid_at` datetime DEFAULT NULL,
  `rejected_at` datetime DEFAULT NULL,
  `emailed_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `admin_user` varchar(80) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `admin_approved_at` datetime DEFAULT NULL,
  `admin_remarks` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `super_admin_user` varchar(80) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `super_approved_at` datetime DEFAULT NULL,
  `super_remarks` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `rejection_reason` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `payout_at` datetime DEFAULT NULL,
  `refunded_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `withdrawal_request_history`
--

CREATE TABLE `withdrawal_request_history` (
  `id` bigint UNSIGNED NOT NULL,
  `request_id` bigint UNSIGNED NOT NULL,
  `from_status` varchar(40) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `to_status` varchar(40) COLLATE utf8mb4_general_ci NOT NULL,
  `actor_role` varchar(20) COLLATE utf8mb4_general_ci NOT NULL,
  `actor` varchar(80) COLLATE utf8mb4_general_ci NOT NULL DEFAULT '',
  `remarks` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `withdrawal_wallet_ledger`
--

CREATE TABLE `withdrawal_wallet_ledger` (
  `id` bigint UNSIGNED NOT NULL,
  `request_id` bigint UNSIGNED NOT NULL,
  `customer_id` bigint UNSIGNED NOT NULL,
  `entry_type` varchar(20) COLLATE utf8mb4_general_ci NOT NULL,
  `amount` decimal(14,2) NOT NULL,
  `available_after` decimal(14,2) NOT NULL,
  `note` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin_users`
--
ALTER TABLE `admin_users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `uq_admin_user_email` (`email`);

--
-- Indexes for table `audit_logs`
--
ALTER TABLE `audit_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_audit_action` (`action`),
  ADD KEY `idx_audit_created` (`created_at`);

--
-- Indexes for table `auth_rate_limits`
--
ALTER TABLE `auth_rate_limits`
  ADD PRIMARY KEY (`rate_key`);

--
-- Indexes for table `bank_profiles`
--
ALTER TABLE `bank_profiles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`),
  ADD KEY `idx_bank_enabled` (`enabled`),
  ADD KEY `idx_bank_vpa` (`vpa`),
  ADD KEY `idx_bank_rotation` (`rotation_order`),
  ADD KEY `idx_bank_payment_route` (`route_enabled`,`enabled`,`sms_device_row_id`,`rotation_order`);

--
-- Indexes for table `bank_receiving_accounts`
--
ALTER TABLE `bank_receiving_accounts`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_receiving_account_key` (`account_key`),
  ADD UNIQUE KEY `uq_bank_account_mask` (`bank_name`,`account_last4`),
  ADD KEY `ix_receiving_bank_active` (`bank_name`,`active`,`sort_order`);

--
-- Indexes for table `bank_sms_devices`
--
ALTER TABLE `bank_sms_devices`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_bank_sms_device` (`device_id`);

--
-- Indexes for table `bank_sms_device_accounts`
--
ALTER TABLE `bank_sms_device_accounts`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_device_bank_last4` (`device_row_id`,`bank_code`,`account_last4`),
  ADD KEY `idx_device_accounts` (`device_row_id`);

--
-- Indexes for table `bank_sms_events`
--
ALTER TABLE `bank_sms_events`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_bank_sms_event_id` (`event_id`),
  ADD UNIQUE KEY `uq_bank_sms_reference` (`bank_name`,`reference_no`),
  ADD KEY `ix_bank_sms_match` (`bank_name`,`receiving_account_id`,`amount`,`match_state`),
  ADD KEY `ix_bank_sms_received` (`received_at`),
  ADD KEY `fk_sms_receiving_account` (`receiving_account_id`),
  ADD KEY `fk_sms_payment_order` (`matched_payment_id`);

--
-- Indexes for table `bank_sms_match_attempts`
--
ALTER TABLE `bank_sms_match_attempts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_sms_attempt_event` (`event_id`),
  ADD KEY `idx_sms_attempt_transaction` (`transaction_id`);

--
-- Indexes for table `bank_sms_nonces`
--
ALTER TABLE `bank_sms_nonces`
  ADD PRIMARY KEY (`nonce`);

--
-- Indexes for table `billing_settings`
--
ALTER TABLE `billing_settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `client_api_keys`
--
ALTER TABLE `client_api_keys`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_client_api_key_id` (`key_id`),
  ADD UNIQUE KEY `uq_client_api_secret_hash` (`secret_hash`),
  ADD KEY `idx_client_api_customer` (`customer_code`,`enabled`);

--
-- Indexes for table `client_payment_requests`
--
ALTER TABLE `client_payment_requests`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_client_order` (`api_key_id`,`order_id`),
  ADD UNIQUE KEY `uq_client_transaction` (`transaction_reference`),
  ADD KEY `idx_client_request_created` (`created_at`);

--
-- Indexes for table `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`),
  ADD UNIQUE KEY `account_number` (`account_number`),
  ADD UNIQUE KEY `uq_customer_account` (`account_number`),
  ADD UNIQUE KEY `uq_customer_login_id` (`login_id`),
  ADD KEY `idx_customer_phone` (`phone`),
  ADD KEY `idx_customer_active` (`active`);

--
-- Indexes for table `customer_otps`
--
ALTER TABLE `customer_otps`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_customer_otp` (`customer_id`,`id`);

--
-- Indexes for table `customer_withdrawal_approvals`
--
ALTER TABLE `customer_withdrawal_approvals`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_cwa_request` (`request_id`,`id`);

--
-- Indexes for table `customer_withdrawal_ledger`
--
ALTER TABLE `customer_withdrawal_ledger`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_cwl_request` (`request_id`,`id`),
  ADD KEY `idx_cwl_customer` (`customer_id`,`id`);

--
-- Indexes for table `customer_withdrawal_requests`
--
ALTER TABLE `customer_withdrawal_requests`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_cwr_ref` (`request_ref`),
  ADD UNIQUE KEY `uq_cwr_request_key` (`customer_id`,`request_key`),
  ADD KEY `idx_cwr_customer_status` (`customer_id`,`status`,`requested_at`),
  ADD KEY `idx_cwr_status_date` (`status`,`requested_at`);

--
-- Indexes for table `email_outbox`
--
ALTER TABLE `email_outbox`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `event_key` (`event_key`),
  ADD KEY `idx_email_status` (`status`,`created_at`);

--
-- Indexes for table `fee_entries`
--
ALTER TABLE `fee_entries`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_fee_entry_date` (`entry_date`),
  ADD KEY `idx_fee_entry_customer` (`customer_id`);

--
-- Indexes for table `gsm_gateway_port_map`
--
ALTER TABLE `gsm_gateway_port_map`
  ADD PRIMARY KEY (`port_key`),
  ADD KEY `idx_gsm_port_device` (`device_row_id`,`active`);

--
-- Indexes for table `gst_monthly_summaries`
--
ALTER TABLE `gst_monthly_summaries`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_gst_month` (`month_key`);

--
-- Indexes for table `incoming_sms`
--
ALTER TABLE `incoming_sms`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_message_fingerprint` (`message_fingerprint`),
  ADD KEY `idx_device_received` (`device_id`,`received_at`),
  ADD KEY `idx_status_expiry` (`status`,`expires_at`);

--
-- Indexes for table `kyb_documents`
--
ALTER TABLE `kyb_documents`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_kyb_cust` (`customer_id`),
  ADD KEY `idx_kyb_status` (`status`);

--
-- Indexes for table `merchant_accounts`
--
ALTER TABLE `merchant_accounts`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_merchant_id` (`merchant_id`),
  ADD UNIQUE KEY `uq_merchant_api_key` (`api_key_hash`),
  ADD KEY `idx_merchant_customer` (`customer_id`);

--
-- Indexes for table `merchant_clients`
--
ALTER TABLE `merchant_clients`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_merchant_client_id` (`client_id`);

--
-- Indexes for table `merchant_orders`
--
ALTER TABLE `merchant_orders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_merchant_order` (`merchant_account_id`,`order_id`),
  ADD UNIQUE KEY `uq_merchant_transaction` (`transaction_id`),
  ADD KEY `idx_merchant_order_status` (`status`,`id`);

--
-- Indexes for table `merchant_webhook_deliveries`
--
ALTER TABLE `merchant_webhook_deliveries`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_merchant_webhook_event` (`event_id`),
  ADD KEY `idx_merchant_webhook_pending` (`status`,`next_retry_at`,`id`);

--
-- Indexes for table `otp_codes`
--
ALTER TABLE `otp_codes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_otp_customer` (`customer_id`,`created_at`),
  ADD KEY `idx_otp_exp` (`expires_at`);

--
-- Indexes for table `otp_requests`
--
ALTER TABLE `otp_requests`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `reference_id` (`reference_id`),
  ADD KEY `idx_request_status_expiry` (`status`,`expires_at`),
  ADD KEY `fk_request_sms` (`matched_sms_id`);

--
-- Indexes for table `payout_connectors`
--
ALTER TABLE `payout_connectors`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_payout_connector` (`customer_id`,`bank_id`,`mode`),
  ADD KEY `idx_payout_connector_status` (`status`);

--
-- Indexes for table `portal_bank_sms_events`
--
ALTER TABLE `portal_bank_sms_events`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_bank_sms_utr` (`utr`),
  ADD UNIQUE KEY `uq_bank_sms_android_event` (`device_id`,`android_event_id`),
  ADD KEY `idx_bank_sms_status` (`match_status`,`id`),
  ADD KEY `idx_bank_sms_lookup` (`bank_code`,`amount`,`sms_time`);

--
-- Indexes for table `pricing_overrides`
--
ALTER TABLE `pricing_overrides`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_price_override` (`customer_id`,`charge_key`),
  ADD KEY `idx_price_override_cust` (`customer_id`);

--
-- Indexes for table `pricing_plans`
--
ALTER TABLE `pricing_plans`
  ADD PRIMARY KEY (`plan_key`);

--
-- Indexes for table `qr_payment_orders`
--
ALTER TABLE `qr_payment_orders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_qr_payment_id` (`payment_id`),
  ADD UNIQUE KEY `uq_qr_bank_submitted_utr` (`bank_name`,`submitted_utr`),
  ADD UNIQUE KEY `uq_merchant_order` (`merchant_client_id`,`merchant_order_id`),
  ADD KEY `ix_qr_payment_match` (`status`,`bank_name`,`receiving_account_id`,`amount`,`created_at`,`expires_at`),
  ADD KEY `ix_qr_collision` (`receiving_account_id`,`amount`,`status`,`expires_at`);

--
-- Indexes for table `qr_rotation_logs`
--
ALTER TABLE `qr_rotation_logs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_qr_rotation_slot` (`bank_id`,`slot_started_at`),
  ADD KEY `idx_qr_rotation_started` (`slot_started_at`);

--
-- Indexes for table `razorpay_events`
--
ALTER TABLE `razorpay_events`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_rzp_event_id` (`event_id`),
  ADD KEY `idx_rzp_event_order` (`rzp_order_id`),
  ADD KEY `idx_rzp_event_payment` (`rzp_payment_id`),
  ADD KEY `idx_rzp_event_type` (`event_type`);

--
-- Indexes for table `razorpay_orders`
--
ALTER TABLE `razorpay_orders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_rzp_local_reference` (`local_reference`),
  ADD UNIQUE KEY `uq_rzp_order_id` (`rzp_order_id`),
  ADD UNIQUE KEY `uq_rzp_payment_id` (`rzp_payment_id`),
  ADD KEY `idx_rzp_status` (`status`),
  ADD KEY `idx_rzp_customer` (`customer_id`,`status`),
  ADD KEY `idx_rzp_created` (`created_at`),
  ADD KEY `idx_rzp_txn_ref` (`txn_reference`);

--
-- Indexes for table `razorpay_settings`
--
ALTER TABLE `razorpay_settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `settlements`
--
ALTER TABLE `settlements`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `reference` (`reference`),
  ADD KEY `idx_stl_status` (`status`),
  ADD KEY `idx_stl_created` (`created_at`);

--
-- Indexes for table `sms_devices`
--
ALTER TABLE `sms_devices`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `device_id` (`device_id`);

--
-- Indexes for table `sms_gateway_settings`
--
ALTER TABLE `sms_gateway_settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sms_outbox`
--
ALTER TABLE `sms_outbox`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `event_key` (`event_key`),
  ADD KEY `idx_sms_status_next` (`status`,`next_attempt_at`);

--
-- Indexes for table `sms_relay_devices`
--
ALTER TABLE `sms_relay_devices`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_sms_relay_device_id` (`device_id`);

--
-- Indexes for table `source_bank_verifications`
--
ALTER TABLE `source_bank_verifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_src_bank_cust` (`customer_id`),
  ADD KEY `idx_src_bank_status` (`status`);

--
-- Indexes for table `support_tickets`
--
ALTER TABLE `support_tickets`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `reference` (`reference`),
  ADD KEY `idx_ticket_customer` (`customer_id`),
  ADD KEY `idx_ticket_status` (`status`),
  ADD KEY `idx_ticket_created` (`created_at`);

--
-- Indexes for table `support_ticket_replies`
--
ALTER TABLE `support_ticket_replies`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_reply_ticket` (`ticket_id`);

--
-- Indexes for table `system_config`
--
ALTER TABLE `system_config`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_system_active_bank` (`manual_active_bank_id`);

--
-- Indexes for table `transactions`
--
ALTER TABLE `transactions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `reference` (`reference`),
  ADD UNIQUE KEY `customer_reported_utr` (`customer_reported_utr`),
  ADD UNIQUE KEY `uq_txn_bank_rrn` (`bank_id`,`rrn`),
  ADD UNIQUE KEY `uq_txn_bank_upi` (`bank_id`,`upi_txn_id`),
  ADD KEY `idx_txn_customer_status` (`customer_id`,`status`),
  ADD KEY `idx_txn_bank_status` (`bank_id`,`status`),
  ADD KEY `idx_txn_created` (`created_at`),
  ADD KEY `idx_txn_rrn` (`rrn`),
  ADD KEY `idx_txn_upi` (`upi_txn_id`),
  ADD KEY `idx_txn_limit` (`limit_breach`),
  ADD KEY `idx_txn_settlement` (`settlement_id`),
  ADD KEY `idx_txn_route_amount` (`route_sms_device_row_id`,`status`,`requested_amount`,`route_reserved_until`),
  ADD KEY `idx_txn_bank_amount` (`bank_id`,`status`,`requested_amount`,`created_at`);

--
-- Indexes for table `wallet_balances`
--
ALTER TABLE `wallet_balances`
  ADD PRIMARY KEY (`customer_id`);

--
-- Indexes for table `wallet_ledger`
--
ALTER TABLE `wallet_ledger`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_wallet_entry` (`entry_type`,`reference`),
  ADD KEY `idx_wallet_customer` (`customer_id`,`id`);

--
-- Indexes for table `wallet_recharges`
--
ALTER TABLE `wallet_recharges`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `reference` (`reference`),
  ADD KEY `idx_wr_customer_status` (`customer_id`,`status`),
  ADD KEY `idx_wr_txn` (`transaction_id`),
  ADD KEY `idx_wr_created` (`created_at`);

--
-- Indexes for table `wallet_withdrawals`
--
ALTER TABLE `wallet_withdrawals`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_wallet_withdraw_ref` (`reference`),
  ADD KEY `idx_wallet_withdraw_customer` (`customer_id`,`id`);

--
-- Indexes for table `withdrawal_email_outbox`
--
ALTER TABLE `withdrawal_email_outbox`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_wde_event` (`request_id`,`event`,`recipient`),
  ADD KEY `idx_wde_status` (`status`,`id`);

--
-- Indexes for table `withdrawal_requests`
--
ALTER TABLE `withdrawal_requests`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `reference` (`reference`),
  ADD KEY `idx_wd_customer_status` (`customer_id`,`status`),
  ADD KEY `idx_wd_created` (`created_at`);

--
-- Indexes for table `withdrawal_requests_v1`
--
ALTER TABLE `withdrawal_requests_v1`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_wdv1_ref` (`request_ref`),
  ADD UNIQUE KEY `uq_wdv1_request_key` (`customer_id`,`request_key`),
  ADD KEY `idx_wdv1_customer_status` (`customer_id`,`status`,`requested_at`),
  ADD KEY `idx_wdv1_status_date` (`status`,`requested_at`);

--
-- Indexes for table `withdrawal_request_history`
--
ALTER TABLE `withdrawal_request_history`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_wdh_request` (`request_id`,`id`);

--
-- Indexes for table `withdrawal_wallet_ledger`
--
ALTER TABLE `withdrawal_wallet_ledger`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_wdl_request_entry` (`request_id`,`entry_type`),
  ADD KEY `idx_wdl_customer` (`customer_id`,`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin_users`
--
ALTER TABLE `admin_users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `audit_logs`
--
ALTER TABLE `audit_logs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=224;

--
-- AUTO_INCREMENT for table `bank_profiles`
--
ALTER TABLE `bank_profiles`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `bank_receiving_accounts`
--
ALTER TABLE `bank_receiving_accounts`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `bank_sms_devices`
--
ALTER TABLE `bank_sms_devices`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `bank_sms_device_accounts`
--
ALTER TABLE `bank_sms_device_accounts`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `bank_sms_events`
--
ALTER TABLE `bank_sms_events`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `bank_sms_match_attempts`
--
ALTER TABLE `bank_sms_match_attempts`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `client_api_keys`
--
ALTER TABLE `client_api_keys`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `client_payment_requests`
--
ALTER TABLE `client_payment_requests`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `customers`
--
ALTER TABLE `customers`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `customer_otps`
--
ALTER TABLE `customer_otps`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `customer_withdrawal_approvals`
--
ALTER TABLE `customer_withdrawal_approvals`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `customer_withdrawal_ledger`
--
ALTER TABLE `customer_withdrawal_ledger`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `customer_withdrawal_requests`
--
ALTER TABLE `customer_withdrawal_requests`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `email_outbox`
--
ALTER TABLE `email_outbox`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `fee_entries`
--
ALTER TABLE `fee_entries`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `gst_monthly_summaries`
--
ALTER TABLE `gst_monthly_summaries`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `incoming_sms`
--
ALTER TABLE `incoming_sms`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=163;

--
-- AUTO_INCREMENT for table `kyb_documents`
--
ALTER TABLE `kyb_documents`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `merchant_accounts`
--
ALTER TABLE `merchant_accounts`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `merchant_clients`
--
ALTER TABLE `merchant_clients`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `merchant_orders`
--
ALTER TABLE `merchant_orders`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=143;

--
-- AUTO_INCREMENT for table `merchant_webhook_deliveries`
--
ALTER TABLE `merchant_webhook_deliveries`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `otp_codes`
--
ALTER TABLE `otp_codes`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `otp_requests`
--
ALTER TABLE `otp_requests`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `payout_connectors`
--
ALTER TABLE `payout_connectors`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `portal_bank_sms_events`
--
ALTER TABLE `portal_bank_sms_events`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=193;

--
-- AUTO_INCREMENT for table `pricing_overrides`
--
ALTER TABLE `pricing_overrides`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `qr_payment_orders`
--
ALTER TABLE `qr_payment_orders`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=443;

--
-- AUTO_INCREMENT for table `qr_rotation_logs`
--
ALTER TABLE `qr_rotation_logs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `razorpay_events`
--
ALTER TABLE `razorpay_events`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=83;

--
-- AUTO_INCREMENT for table `razorpay_orders`
--
ALTER TABLE `razorpay_orders`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=47;

--
-- AUTO_INCREMENT for table `settlements`
--
ALTER TABLE `settlements`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sms_devices`
--
ALTER TABLE `sms_devices`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `sms_outbox`
--
ALTER TABLE `sms_outbox`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sms_relay_devices`
--
ALTER TABLE `sms_relay_devices`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `source_bank_verifications`
--
ALTER TABLE `source_bank_verifications`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `support_tickets`
--
ALTER TABLE `support_tickets`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `support_ticket_replies`
--
ALTER TABLE `support_ticket_replies`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `transactions`
--
ALTER TABLE `transactions`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=454;

--
-- AUTO_INCREMENT for table `wallet_ledger`
--
ALTER TABLE `wallet_ledger`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wallet_recharges`
--
ALTER TABLE `wallet_recharges`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wallet_withdrawals`
--
ALTER TABLE `wallet_withdrawals`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `withdrawal_email_outbox`
--
ALTER TABLE `withdrawal_email_outbox`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `withdrawal_requests`
--
ALTER TABLE `withdrawal_requests`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `withdrawal_requests_v1`
--
ALTER TABLE `withdrawal_requests_v1`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `withdrawal_request_history`
--
ALTER TABLE `withdrawal_request_history`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `withdrawal_wallet_ledger`
--
ALTER TABLE `withdrawal_wallet_ledger`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `bank_sms_events`
--
ALTER TABLE `bank_sms_events`
  ADD CONSTRAINT `fk_sms_payment_order` FOREIGN KEY (`matched_payment_id`) REFERENCES `qr_payment_orders` (`id`),
  ADD CONSTRAINT `fk_sms_receiving_account` FOREIGN KEY (`receiving_account_id`) REFERENCES `bank_receiving_accounts` (`id`);

--
-- Constraints for table `client_payment_requests`
--
ALTER TABLE `client_payment_requests`
  ADD CONSTRAINT `fk_client_request_key` FOREIGN KEY (`api_key_id`) REFERENCES `client_api_keys` (`id`);

--
-- Constraints for table `customer_withdrawal_requests`
--
ALTER TABLE `customer_withdrawal_requests`
  ADD CONSTRAINT `fk_cwr_customer` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`);

--
-- Constraints for table `otp_codes`
--
ALTER TABLE `otp_codes`
  ADD CONSTRAINT `fk_otp_customer` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `qr_payment_orders`
--
ALTER TABLE `qr_payment_orders`
  ADD CONSTRAINT `fk_qr_merchant_client` FOREIGN KEY (`merchant_client_id`) REFERENCES `merchant_clients` (`id`),
  ADD CONSTRAINT `fk_qr_receiving_account` FOREIGN KEY (`receiving_account_id`) REFERENCES `bank_receiving_accounts` (`id`);

--
-- Constraints for table `support_tickets`
--
ALTER TABLE `support_tickets`
  ADD CONSTRAINT `fk_ticket_customer` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`);

--
-- Constraints for table `support_ticket_replies`
--
ALTER TABLE `support_ticket_replies`
  ADD CONSTRAINT `fk_reply_ticket` FOREIGN KEY (`ticket_id`) REFERENCES `support_tickets` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `system_config`
--
ALTER TABLE `system_config`
  ADD CONSTRAINT `fk_system_active_bank` FOREIGN KEY (`manual_active_bank_id`) REFERENCES `bank_profiles` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `transactions`
--
ALTER TABLE `transactions`
  ADD CONSTRAINT `fk_txn_bank` FOREIGN KEY (`bank_id`) REFERENCES `bank_profiles` (`id`),
  ADD CONSTRAINT `fk_txn_customer` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`);

--
-- Constraints for table `wallet_balances`
--
ALTER TABLE `wallet_balances`
  ADD CONSTRAINT `fk_wallet_bal_customer` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`);

--
-- Constraints for table `wallet_recharges`
--
ALTER TABLE `wallet_recharges`
  ADD CONSTRAINT `fk_wr_customer` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`),
  ADD CONSTRAINT `fk_wr_txn` FOREIGN KEY (`transaction_id`) REFERENCES `transactions` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `withdrawal_requests`
--
ALTER TABLE `withdrawal_requests`
  ADD CONSTRAINT `fk_wd_customer` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`);

--
-- Constraints for table `withdrawal_requests_v1`
--
ALTER TABLE `withdrawal_requests_v1`
  ADD CONSTRAINT `fk_wdv1_customer` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`);

--
-- Constraints for table `withdrawal_request_history`
--
ALTER TABLE `withdrawal_request_history`
  ADD CONSTRAINT `fk_wdh_request` FOREIGN KEY (`request_id`) REFERENCES `withdrawal_requests_v1` (`id`);

--
-- Constraints for table `withdrawal_wallet_ledger`
--
ALTER TABLE `withdrawal_wallet_ledger`
  ADD CONSTRAINT `fk_wdl_request` FOREIGN KEY (`request_id`) REFERENCES `withdrawal_requests_v1` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
