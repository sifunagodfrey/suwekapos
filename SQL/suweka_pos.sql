-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Feb 20, 2026 at 02:35 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `suweka_pos`
--

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('9qXpBSZw46uekoiqBuhFCAM8wlcaCkHgww9YZksT', 1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', 'YTo1OntzOjY6Il90b2tlbiI7czo0MDoiOVFYSnJSVWZPUHBlWVhvYk05aU1yOWQxUmVrSTVPOVRtbHltclc3ZSI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czo0MzoiaHR0cDovL2xvY2FsaG9zdC9zdXdla2Fwb3MvbWFuYWdlL2Rhc2hib2FyZCI7fXM6OToiX3ByZXZpb3VzIjthOjI6e3M6MzoidXJsIjtzOjQzOiJodHRwOi8vbG9jYWxob3N0L3N1d2VrYXBvcy9tYW5hZ2UvZGFzaGJvYXJkIjtzOjU6InJvdXRlIjtzOjE1OiJhZG1pbi5kYXNoYm9hcmQiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX1zOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToxO30=', 1771594120),
('bpaoF4qJEOqaPiME7YxpR1fjEy0d5VpPHwUprMr1', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicjZ6MkVrQWFCVWN5NWJLMmlNajdqeFdTaXFJMWJQcTRHRFlQU3VIUiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjY6Imh0dHA6Ly9sb2NhbGhvc3Qvc3V3ZWthcG9zIjtzOjU6InJvdXRlIjtzOjQ6ImhvbWUiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771578181),
('IXBJn6B3KbWhDselsGIqdTR3CDO71CS8lJSUOwMY', 1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', 'YTo1OntzOjY6Il90b2tlbiI7czo0MDoiTzIxZGtCTTJUR3RNZWdubW9Nc2IzUHo5Y3NmYmt3OGZPSnk4UmtmdCI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czo0MzoiaHR0cDovL2xvY2FsaG9zdC9zdXdla2Fwb3MvbWFuYWdlL2Rhc2hib2FyZCI7fXM6OToiX3ByZXZpb3VzIjthOjI6e3M6MzoidXJsIjtzOjQzOiJodHRwOi8vbG9jYWxob3N0L3N1d2VrYXBvcy9tYW5hZ2UvZGFzaGJvYXJkIjtzOjU6InJvdXRlIjtzOjE1OiJhZG1pbi5kYXNoYm9hcmQiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX1zOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToxO30=', 1771591792),
('KW6Fl3X5wBizELgKk9MJMwzyNt9VH6tCYa8NIFib', NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibFMyTDl2V2xDcTg1MFJUZ3BaMjNRbDM3TlhRallSdWlnTFdRQWNhMSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjY6Imh0dHA6Ly9sb2NhbGhvc3Qvc3V3ZWthcG9zIjtzOjU6InJvdXRlIjtzOjQ6ImhvbWUiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771577571),
('m3ZpYZbAblimuh5uqTGxpeOtD1OX7XDCT8kjzfF9', 1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoibWd2WjZsd1l0ZEFTZW9EZEVZdzNRdmVTZGkzbVkxNVhUN01kUDNyWSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDM6Imh0dHA6Ly9sb2NhbGhvc3Qvc3V3ZWthcG9zL21hbmFnZS9kYXNoYm9hcmQiO3M6NToicm91dGUiO3M6MTU6ImFkbWluLmRhc2hib2FyZCI7fXM6NTA6ImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjtpOjE7fQ==', 1771594106),
('ZaTt1Uzl2IvXC6bVY1RTI38SgTa5BzOPPI0hA385', 1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiYWU0ZDdyeTFCMkd1eFdjWWFEMzVOcXpudEZoVVBRSTRuaGNFa3d1byI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDI6Imh0dHA6Ly9sb2NhbGhvc3Qvc3V3ZWthcG9zL2FkbWluL2Rhc2hib2FyZCI7czo1OiJyb3V0ZSI7czoxNToiYWRtaW4uZGFzaGJvYXJkIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTt9', 1771584946);

-- --------------------------------------------------------

--
-- Table structure for table `su_accounts`
--

CREATE TABLE `su_accounts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(150) NOT NULL,
  `type` enum('cash','bank','income','expense','equity','asset','liability') NOT NULL,
  `code` varchar(60) DEFAULT NULL,
  `opening_balance` decimal(14,2) NOT NULL DEFAULT 0.00,
  `current_balance` decimal(14,2) NOT NULL DEFAULT 0.00,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `su_activity_logs`
--

CREATE TABLE `su_activity_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` bigint(20) UNSIGNED DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `action` varchar(80) NOT NULL,
  `module` varchar(80) NOT NULL,
  `record_type` varchar(190) DEFAULT NULL,
  `record_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `meta` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`meta`)),
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `su_attendances`
--

CREATE TABLE `su_attendances` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` bigint(20) UNSIGNED NOT NULL,
  `employee_id` bigint(20) UNSIGNED NOT NULL,
  `date` date NOT NULL,
  `clock_in` datetime DEFAULT NULL,
  `clock_out` datetime DEFAULT NULL,
  `status` enum('present','absent','late','half_day','on_leave') NOT NULL DEFAULT 'present',
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `su_attributes`
--

CREATE TABLE `su_attributes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(80) NOT NULL,
  `slug` varchar(120) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `su_attribute_values`
--

CREATE TABLE `su_attribute_values` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `attribute_id` bigint(20) UNSIGNED NOT NULL,
  `value` varchar(120) NOT NULL,
  `slug` varchar(150) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `su_brands`
--

CREATE TABLE `su_brands` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(150) NOT NULL,
  `slug` varchar(190) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `su_categories`
--

CREATE TABLE `su_categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` bigint(20) UNSIGNED NOT NULL,
  `parent_id` bigint(20) UNSIGNED DEFAULT NULL,
  `name` varchar(150) NOT NULL,
  `slug` varchar(190) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `su_channels`
--

CREATE TABLE `su_channels` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(120) NOT NULL,
  `code` varchar(60) NOT NULL,
  `type` enum('online','offline') NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `su_channel_products`
--

CREATE TABLE `su_channel_products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `channel_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `synced_at` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `su_customers`
--

CREATE TABLE `su_customers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(150) NOT NULL,
  `email` varchar(190) DEFAULT NULL,
  `phone` varchar(30) DEFAULT NULL,
  `loyalty_points` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `su_customer_addresses`
--

CREATE TABLE `su_customer_addresses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `customer_id` bigint(20) UNSIGNED NOT NULL,
  `label` varchar(60) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `city` varchar(100) DEFAULT NULL,
  `country` varchar(100) DEFAULT NULL,
  `is_default` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `su_departments`
--

CREATE TABLE `su_departments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(120) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `su_designations`
--

CREATE TABLE `su_designations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(120) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `su_employees`
--

CREATE TABLE `su_employees` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` bigint(20) UNSIGNED NOT NULL,
  `store_id` bigint(20) UNSIGNED DEFAULT NULL,
  `department_id` bigint(20) UNSIGNED DEFAULT NULL,
  `designation_id` bigint(20) UNSIGNED DEFAULT NULL,
  `shift_id` bigint(20) UNSIGNED DEFAULT NULL,
  `name` varchar(150) NOT NULL,
  `email` varchar(190) DEFAULT NULL,
  `phone` varchar(30) DEFAULT NULL,
  `salary` decimal(14,2) NOT NULL DEFAULT 0.00,
  `hire_date` date DEFAULT NULL,
  `status` enum('active','inactive','terminated') NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `su_employee_leaves`
--

CREATE TABLE `su_employee_leaves` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` bigint(20) UNSIGNED NOT NULL,
  `employee_id` bigint(20) UNSIGNED NOT NULL,
  `leave_type_id` bigint(20) UNSIGNED NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `status` enum('requested','approved','rejected','cancelled') NOT NULL DEFAULT 'requested',
  `reason` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `su_failed_jobs`
--

CREATE TABLE `su_failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `su_jobs`
--

CREATE TABLE `su_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `su_job_batches`
--

CREATE TABLE `su_job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `su_leave_types`
--

CREATE TABLE `su_leave_types` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(120) NOT NULL,
  `max_days_per_year` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `su_model_has_permissions`
--

CREATE TABLE `su_model_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(190) NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` bigint(20) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `su_model_has_roles`
--

CREATE TABLE `su_model_has_roles` (
  `role_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(190) NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` bigint(20) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `su_model_has_roles`
--

INSERT INTO `su_model_has_roles` (`role_id`, `model_type`, `model_id`, `tenant_id`) VALUES
(1, 'App\\Models\\User', 1, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `su_orders`
--

CREATE TABLE `su_orders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` bigint(20) UNSIGNED NOT NULL,
  `store_id` bigint(20) UNSIGNED NOT NULL,
  `channel_id` bigint(20) UNSIGNED DEFAULT NULL,
  `customer_id` bigint(20) UNSIGNED DEFAULT NULL,
  `order_number` varchar(80) NOT NULL,
  `channel` enum('pos','ecommerce','mobile','api') NOT NULL DEFAULT 'pos',
  `status` enum('pending','paid','partially_paid','cancelled','refunded') NOT NULL DEFAULT 'paid',
  `payment_status` enum('unpaid','partial','paid','refunded') NOT NULL DEFAULT 'paid',
  `subtotal` decimal(14,2) NOT NULL DEFAULT 0.00,
  `tax` decimal(14,2) NOT NULL DEFAULT 0.00,
  `discount` decimal(14,2) NOT NULL DEFAULT 0.00,
  `total` decimal(14,2) NOT NULL DEFAULT 0.00,
  `notes` varchar(255) DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `ordered_at` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `su_order_fulfillments`
--

CREATE TABLE `su_order_fulfillments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `type` enum('pickup','delivery','shipment') NOT NULL,
  `status` enum('pending','packed','shipped','delivered','ready_for_pickup','picked_up','cancelled') NOT NULL DEFAULT 'pending',
  `tracking_number` varchar(120) DEFAULT NULL,
  `carrier` varchar(120) DEFAULT NULL,
  `shipped_at` datetime DEFAULT NULL,
  `delivered_at` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `su_order_items`
--

CREATE TABLE `su_order_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `variant_id` bigint(20) UNSIGNED DEFAULT NULL,
  `quantity` decimal(14,3) NOT NULL,
  `unit_price` decimal(14,2) NOT NULL DEFAULT 0.00,
  `tax` decimal(14,2) NOT NULL DEFAULT 0.00,
  `discount` decimal(14,2) NOT NULL DEFAULT 0.00,
  `total` decimal(14,2) NOT NULL DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `su_order_returns`
--

CREATE TABLE `su_order_returns` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `reference` varchar(80) NOT NULL,
  `status` enum('requested','approved','rejected','received','refunded') NOT NULL DEFAULT 'requested',
  `reason` varchar(255) DEFAULT NULL,
  `refund_amount` decimal(14,2) NOT NULL DEFAULT 0.00,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `su_password_reset_tokens`
--

CREATE TABLE `su_password_reset_tokens` (
  `email` varchar(190) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `su_payments`
--

CREATE TABLE `su_payments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `method` enum('cash','card','mpesa','bank','gift_card','credit') NOT NULL DEFAULT 'cash',
  `amount` decimal(14,2) NOT NULL DEFAULT 0.00,
  `reference` varchar(120) DEFAULT NULL,
  `status` enum('pending','paid','failed','refunded') NOT NULL DEFAULT 'paid',
  `paid_at` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `su_payrolls`
--

CREATE TABLE `su_payrolls` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` bigint(20) UNSIGNED NOT NULL,
  `employee_id` bigint(20) UNSIGNED NOT NULL,
  `period_start` date NOT NULL,
  `period_end` date NOT NULL,
  `gross_pay` decimal(14,2) NOT NULL DEFAULT 0.00,
  `deductions` decimal(14,2) NOT NULL DEFAULT 0.00,
  `net_pay` decimal(14,2) NOT NULL DEFAULT 0.00,
  `status` enum('draft','paid') NOT NULL DEFAULT 'paid',
  `paid_at` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `su_payroll_items`
--

CREATE TABLE `su_payroll_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `payroll_id` bigint(20) UNSIGNED NOT NULL,
  `type` enum('earning','deduction') NOT NULL,
  `name` varchar(120) NOT NULL,
  `amount` decimal(14,2) NOT NULL DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `su_permissions`
--

CREATE TABLE `su_permissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` bigint(20) UNSIGNED DEFAULT NULL,
  `name` varchar(190) NOT NULL,
  `slug` varchar(190) NOT NULL,
  `module` varchar(80) NOT NULL,
  `action` varchar(80) NOT NULL,
  `guard_name` varchar(50) NOT NULL DEFAULT 'web',
  `description` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `su_personal_access_tokens`
--

CREATE TABLE `su_personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(190) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `su_products`
--

CREATE TABLE `su_products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` bigint(20) UNSIGNED NOT NULL,
  `category_id` bigint(20) UNSIGNED DEFAULT NULL,
  `brand_id` bigint(20) UNSIGNED DEFAULT NULL,
  `unit_id` bigint(20) UNSIGNED DEFAULT NULL,
  `warranty_id` bigint(20) UNSIGNED DEFAULT NULL,
  `name` varchar(190) NOT NULL,
  `slug` varchar(220) NOT NULL,
  `sku` varchar(120) DEFAULT NULL,
  `barcode` varchar(120) DEFAULT NULL,
  `type` enum('simple','variant') NOT NULL DEFAULT 'simple',
  `cost_price` decimal(14,2) NOT NULL DEFAULT 0.00,
  `selling_price` decimal(14,2) NOT NULL DEFAULT 0.00,
  `tax_rate` decimal(6,3) NOT NULL DEFAULT 0.000,
  `track_stock` tinyint(1) NOT NULL DEFAULT 1,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `expires_at` date DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `su_product_attribute_values`
--

CREATE TABLE `su_product_attribute_values` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `attribute_id` bigint(20) UNSIGNED NOT NULL,
  `attribute_value_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `su_product_media`
--

CREATE TABLE `su_product_media` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `url` varchar(500) NOT NULL,
  `type` enum('image','video','file') NOT NULL DEFAULT 'image',
  `is_primary` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `su_product_stocks`
--

CREATE TABLE `su_product_stocks` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `variant_id` bigint(20) UNSIGNED DEFAULT NULL,
  `store_id` bigint(20) UNSIGNED NOT NULL,
  `warehouse_id` bigint(20) UNSIGNED DEFAULT NULL,
  `quantity` decimal(14,3) NOT NULL DEFAULT 0.000,
  `reserved_quantity` decimal(14,3) NOT NULL DEFAULT 0.000,
  `reorder_level` decimal(14,3) NOT NULL DEFAULT 0.000,
  `updated_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `su_product_variants`
--

CREATE TABLE `su_product_variants` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `sku` varchar(120) DEFAULT NULL,
  `barcode` varchar(120) DEFAULT NULL,
  `cost_price` decimal(14,2) NOT NULL DEFAULT 0.00,
  `selling_price` decimal(14,2) NOT NULL DEFAULT 0.00,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `su_product_variant_attribute_values`
--

CREATE TABLE `su_product_variant_attribute_values` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `variant_id` bigint(20) UNSIGNED NOT NULL,
  `attribute_id` bigint(20) UNSIGNED NOT NULL,
  `attribute_value_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `su_purchases`
--

CREATE TABLE `su_purchases` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` bigint(20) UNSIGNED NOT NULL,
  `store_id` bigint(20) UNSIGNED NOT NULL,
  `supplier_id` bigint(20) UNSIGNED DEFAULT NULL,
  `reference` varchar(80) NOT NULL,
  `status` enum('draft','received','cancelled') NOT NULL DEFAULT 'received',
  `subtotal` decimal(14,2) NOT NULL DEFAULT 0.00,
  `tax` decimal(14,2) NOT NULL DEFAULT 0.00,
  `discount` decimal(14,2) NOT NULL DEFAULT 0.00,
  `total` decimal(14,2) NOT NULL DEFAULT 0.00,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `purchased_at` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `su_purchase_items`
--

CREATE TABLE `su_purchase_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `purchase_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `variant_id` bigint(20) UNSIGNED DEFAULT NULL,
  `quantity` decimal(14,3) NOT NULL,
  `unit_cost` decimal(14,2) NOT NULL DEFAULT 0.00,
  `tax` decimal(14,2) NOT NULL DEFAULT 0.00,
  `discount` decimal(14,2) NOT NULL DEFAULT 0.00,
  `total` decimal(14,2) NOT NULL DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `su_roles`
--

CREATE TABLE `su_roles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` bigint(20) UNSIGNED DEFAULT NULL,
  `name` varchar(150) NOT NULL,
  `slug` varchar(150) NOT NULL,
  `guard_name` varchar(50) NOT NULL DEFAULT 'web',
  `description` varchar(255) DEFAULT NULL,
  `is_system` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `su_roles`
--

INSERT INTO `su_roles` (`id`, `tenant_id`, `name`, `slug`, `guard_name`, `description`, `is_system`, `created_at`, `updated_at`) VALUES
(1, NULL, 'Super Admin', 'super-admin', 'web', 'System Super Administrator', 1, '2026-02-20 06:07:39', '2026-02-20 06:07:39');

-- --------------------------------------------------------

--
-- Table structure for table `su_role_has_permissions`
--

CREATE TABLE `su_role_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `role_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `su_sessions`
--

CREATE TABLE `su_sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `su_shifts`
--

CREATE TABLE `su_shifts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(120) NOT NULL,
  `start_time` time NOT NULL,
  `end_time` time NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `su_stock_adjustments`
--

CREATE TABLE `su_stock_adjustments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` bigint(20) UNSIGNED NOT NULL,
  `store_id` bigint(20) UNSIGNED NOT NULL,
  `warehouse_id` bigint(20) UNSIGNED DEFAULT NULL,
  `reference` varchar(80) NOT NULL,
  `type` enum('increase','decrease') NOT NULL,
  `reason` varchar(255) DEFAULT NULL,
  `status` enum('draft','posted','cancelled') NOT NULL DEFAULT 'posted',
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `su_stock_adjustment_items`
--

CREATE TABLE `su_stock_adjustment_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `adjustment_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `variant_id` bigint(20) UNSIGNED DEFAULT NULL,
  `quantity` decimal(14,3) NOT NULL,
  `unit_cost` decimal(14,2) NOT NULL DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `su_stock_transfers`
--

CREATE TABLE `su_stock_transfers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` bigint(20) UNSIGNED NOT NULL,
  `reference` varchar(80) NOT NULL,
  `from_store_id` bigint(20) UNSIGNED NOT NULL,
  `from_warehouse_id` bigint(20) UNSIGNED DEFAULT NULL,
  `to_store_id` bigint(20) UNSIGNED NOT NULL,
  `to_warehouse_id` bigint(20) UNSIGNED DEFAULT NULL,
  `status` enum('draft','in_transit','received','cancelled') NOT NULL DEFAULT 'received',
  `note` varchar(255) DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `su_stock_transfer_items`
--

CREATE TABLE `su_stock_transfer_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `transfer_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `variant_id` bigint(20) UNSIGNED DEFAULT NULL,
  `quantity` decimal(14,3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `su_stores`
--

CREATE TABLE `su_stores` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(150) NOT NULL,
  `code` varchar(50) NOT NULL,
  `phone` varchar(30) DEFAULT NULL,
  `email` varchar(190) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `city` varchar(100) DEFAULT NULL,
  `country` varchar(100) DEFAULT NULL,
  `is_default` tinyint(1) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `su_suppliers`
--

CREATE TABLE `su_suppliers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(150) NOT NULL,
  `email` varchar(190) DEFAULT NULL,
  `phone` varchar(30) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `su_tenants`
--

CREATE TABLE `su_tenants` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(150) NOT NULL,
  `slug` varchar(150) NOT NULL,
  `domain` varchar(190) DEFAULT NULL,
  `status` enum('active','suspended','closed') NOT NULL DEFAULT 'active',
  `plan_code` varchar(80) DEFAULT NULL,
  `trial_ends_at` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `su_transactions`
--

CREATE TABLE `su_transactions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` bigint(20) UNSIGNED NOT NULL,
  `account_id` bigint(20) UNSIGNED NOT NULL,
  `related_type` varchar(190) DEFAULT NULL,
  `related_id` bigint(20) UNSIGNED DEFAULT NULL,
  `direction` enum('debit','credit') NOT NULL,
  `amount` decimal(14,2) NOT NULL DEFAULT 0.00,
  `reference` varchar(120) DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `transacted_at` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `su_units`
--

CREATE TABLE `su_units` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(80) NOT NULL,
  `short_name` varchar(20) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `su_users`
--

CREATE TABLE `su_users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` bigint(20) UNSIGNED DEFAULT NULL,
  `store_id` bigint(20) UNSIGNED DEFAULT NULL,
  `employee_id` bigint(20) UNSIGNED DEFAULT NULL,
  `name` varchar(150) NOT NULL,
  `email` varchar(190) DEFAULT NULL,
  `phone` varchar(30) DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `status` enum('active','suspended','invited') NOT NULL DEFAULT 'active',
  `last_login_at` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `su_users`
--

INSERT INTO `su_users` (`id`, `tenant_id`, `store_id`, `employee_id`, `name`, `email`, `phone`, `email_verified_at`, `password`, `remember_token`, `status`, `last_login_at`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, NULL, NULL, NULL, 'Sifuna Godfrey', 'sifuna.godfreyw@gmail.com', NULL, NULL, '$2y$12$nQhDK0UqjYPi8sS6dDFmOOPNCU8anDhy0BMcmF/xzjygGzttLtaCa', NULL, 'active', NULL, '2026-02-20 06:07:40', '2026-02-20 06:07:40', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `su_warehouses`
--

CREATE TABLE `su_warehouses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` bigint(20) UNSIGNED NOT NULL,
  `store_id` bigint(20) UNSIGNED DEFAULT NULL,
  `name` varchar(150) NOT NULL,
  `code` varchar(50) NOT NULL,
  `address` varchar(255) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `su_warranties`
--

CREATE TABLE `su_warranties` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tenant_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(120) NOT NULL,
  `duration_days` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `su_accounts`
--
ALTER TABLE `su_accounts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `su_accounts_tenant_id_index` (`tenant_id`);

--
-- Indexes for table `su_activity_logs`
--
ALTER TABLE `su_activity_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `su_activity_logs_tenant_id_index` (`tenant_id`),
  ADD KEY `su_activity_logs_user_id_index` (`user_id`),
  ADD KEY `su_activity_logs_module_action_index` (`module`,`action`);

--
-- Indexes for table `su_attendances`
--
ALTER TABLE `su_attendances`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `su_attendances_unique` (`employee_id`,`date`),
  ADD KEY `su_attendances_tenant_id_index` (`tenant_id`);

--
-- Indexes for table `su_attributes`
--
ALTER TABLE `su_attributes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `su_attributes_tenant_slug_unique` (`tenant_id`,`slug`),
  ADD KEY `su_attributes_tenant_id_index` (`tenant_id`);

--
-- Indexes for table `su_attribute_values`
--
ALTER TABLE `su_attribute_values`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `su_attr_values_attr_slug_unique` (`attribute_id`,`slug`),
  ADD KEY `su_attribute_values_attribute_id_index` (`attribute_id`);

--
-- Indexes for table `su_brands`
--
ALTER TABLE `su_brands`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `su_brands_tenant_slug_unique` (`tenant_id`,`slug`),
  ADD KEY `su_brands_tenant_id_index` (`tenant_id`);

--
-- Indexes for table `su_categories`
--
ALTER TABLE `su_categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `su_categories_tenant_slug_unique` (`tenant_id`,`slug`),
  ADD KEY `su_categories_tenant_id_index` (`tenant_id`),
  ADD KEY `su_categories_parent_id_index` (`parent_id`);

--
-- Indexes for table `su_channels`
--
ALTER TABLE `su_channels`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `su_channels_tenant_code_unique` (`tenant_id`,`code`),
  ADD KEY `su_channels_tenant_id_index` (`tenant_id`);

--
-- Indexes for table `su_channel_products`
--
ALTER TABLE `su_channel_products`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `su_channel_products_unique` (`channel_id`,`product_id`),
  ADD KEY `su_channel_products_channel_id_index` (`channel_id`),
  ADD KEY `su_channel_products_product_id_index` (`product_id`);

--
-- Indexes for table `su_customers`
--
ALTER TABLE `su_customers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `su_customers_tenant_id_index` (`tenant_id`),
  ADD KEY `su_customers_phone_index` (`phone`),
  ADD KEY `su_customers_email_index` (`email`);

--
-- Indexes for table `su_customer_addresses`
--
ALTER TABLE `su_customer_addresses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `su_customer_addresses_customer_id_index` (`customer_id`);

--
-- Indexes for table `su_departments`
--
ALTER TABLE `su_departments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `su_departments_tenant_id_index` (`tenant_id`);

--
-- Indexes for table `su_designations`
--
ALTER TABLE `su_designations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `su_designations_tenant_id_index` (`tenant_id`);

--
-- Indexes for table `su_employees`
--
ALTER TABLE `su_employees`
  ADD PRIMARY KEY (`id`),
  ADD KEY `su_employees_tenant_id_index` (`tenant_id`),
  ADD KEY `su_employees_store_id_index` (`store_id`),
  ADD KEY `su_employees_department_id_fk` (`department_id`),
  ADD KEY `su_employees_designation_id_fk` (`designation_id`),
  ADD KEY `su_employees_shift_id_fk` (`shift_id`);

--
-- Indexes for table `su_employee_leaves`
--
ALTER TABLE `su_employee_leaves`
  ADD PRIMARY KEY (`id`),
  ADD KEY `su_employee_leaves_tenant_id_index` (`tenant_id`),
  ADD KEY `su_employee_leaves_employee_id_fk` (`employee_id`),
  ADD KEY `su_employee_leaves_leave_type_id_fk` (`leave_type_id`);

--
-- Indexes for table `su_failed_jobs`
--
ALTER TABLE `su_failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `su_failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `su_jobs`
--
ALTER TABLE `su_jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `su_jobs_queue_index` (`queue`);

--
-- Indexes for table `su_job_batches`
--
ALTER TABLE `su_job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `su_leave_types`
--
ALTER TABLE `su_leave_types`
  ADD PRIMARY KEY (`id`),
  ADD KEY `su_leave_types_tenant_id_index` (`tenant_id`);

--
-- Indexes for table `su_model_has_permissions`
--
ALTER TABLE `su_model_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`model_id`,`model_type`),
  ADD KEY `su_mhp_model_lookup` (`model_id`,`model_type`),
  ADD KEY `su_mhp_tenant_id_index` (`tenant_id`);

--
-- Indexes for table `su_model_has_roles`
--
ALTER TABLE `su_model_has_roles`
  ADD PRIMARY KEY (`role_id`,`model_id`,`model_type`),
  ADD KEY `su_mhr_model_lookup` (`model_id`,`model_type`),
  ADD KEY `su_mhr_tenant_id_index` (`tenant_id`);

--
-- Indexes for table `su_orders`
--
ALTER TABLE `su_orders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `su_orders_tenant_order_number_unique` (`tenant_id`,`order_number`),
  ADD KEY `su_orders_tenant_id_index` (`tenant_id`),
  ADD KEY `su_orders_store_id_index` (`store_id`),
  ADD KEY `su_orders_customer_id_index` (`customer_id`),
  ADD KEY `su_orders_channel_id_index` (`channel_id`),
  ADD KEY `su_orders_created_by_fk` (`created_by`);

--
-- Indexes for table `su_order_fulfillments`
--
ALTER TABLE `su_order_fulfillments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `su_fulfillments_order_id_index` (`order_id`);

--
-- Indexes for table `su_order_items`
--
ALTER TABLE `su_order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `su_order_items_order_id_index` (`order_id`),
  ADD KEY `su_order_items_product_id_index` (`product_id`),
  ADD KEY `su_order_items_variant_id_index` (`variant_id`);

--
-- Indexes for table `su_order_returns`
--
ALTER TABLE `su_order_returns`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `su_order_returns_order_ref_unique` (`order_id`,`reference`),
  ADD KEY `su_order_returns_order_id_index` (`order_id`);

--
-- Indexes for table `su_password_reset_tokens`
--
ALTER TABLE `su_password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `su_payments`
--
ALTER TABLE `su_payments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `su_payments_order_id_index` (`order_id`),
  ADD KEY `su_payments_method_index` (`method`);

--
-- Indexes for table `su_payrolls`
--
ALTER TABLE `su_payrolls`
  ADD PRIMARY KEY (`id`),
  ADD KEY `su_payrolls_tenant_id_index` (`tenant_id`),
  ADD KEY `su_payrolls_employee_id_fk` (`employee_id`);

--
-- Indexes for table `su_payroll_items`
--
ALTER TABLE `su_payroll_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `su_payroll_items_payroll_id_index` (`payroll_id`);

--
-- Indexes for table `su_permissions`
--
ALTER TABLE `su_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `su_permissions_tenant_slug_guard_unique` (`tenant_id`,`slug`,`guard_name`),
  ADD KEY `su_permissions_module_action_index` (`module`,`action`),
  ADD KEY `su_permissions_tenant_id_index` (`tenant_id`);

--
-- Indexes for table `su_personal_access_tokens`
--
ALTER TABLE `su_personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `su_pat_token_unique` (`token`),
  ADD KEY `su_pat_tokenable_lookup` (`tokenable_type`,`tokenable_id`);

--
-- Indexes for table `su_products`
--
ALTER TABLE `su_products`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `su_products_tenant_slug_unique` (`tenant_id`,`slug`),
  ADD UNIQUE KEY `su_products_tenant_sku_unique` (`tenant_id`,`sku`),
  ADD UNIQUE KEY `su_products_tenant_barcode_unique` (`tenant_id`,`barcode`),
  ADD KEY `su_products_tenant_id_index` (`tenant_id`),
  ADD KEY `su_products_category_id_index` (`category_id`),
  ADD KEY `su_products_brand_id_index` (`brand_id`),
  ADD KEY `su_products_unit_id_index` (`unit_id`),
  ADD KEY `su_products_warranty_id_index` (`warranty_id`);

--
-- Indexes for table `su_product_attribute_values`
--
ALTER TABLE `su_product_attribute_values`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `su_pav_unique` (`product_id`,`attribute_id`,`attribute_value_id`),
  ADD KEY `su_pav_product_id_index` (`product_id`),
  ADD KEY `su_pav_attribute_id_index` (`attribute_id`),
  ADD KEY `su_pav_attribute_value_id_index` (`attribute_value_id`);

--
-- Indexes for table `su_product_media`
--
ALTER TABLE `su_product_media`
  ADD PRIMARY KEY (`id`),
  ADD KEY `su_product_media_product_id_index` (`product_id`);

--
-- Indexes for table `su_product_stocks`
--
ALTER TABLE `su_product_stocks`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `su_stock_unique` (`store_id`,`warehouse_id`,`product_id`,`variant_id`),
  ADD KEY `su_product_stocks_tenant_id_index` (`tenant_id`),
  ADD KEY `su_product_stocks_product_id_index` (`product_id`),
  ADD KEY `su_product_stocks_variant_id_index` (`variant_id`),
  ADD KEY `su_product_stocks_store_id_index` (`store_id`),
  ADD KEY `su_product_stocks_warehouse_id_index` (`warehouse_id`);

--
-- Indexes for table `su_product_variants`
--
ALTER TABLE `su_product_variants`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `su_variants_product_sku_unique` (`product_id`,`sku`),
  ADD UNIQUE KEY `su_variants_product_barcode_unique` (`product_id`,`barcode`),
  ADD KEY `su_product_variants_product_id_index` (`product_id`);

--
-- Indexes for table `su_product_variant_attribute_values`
--
ALTER TABLE `su_product_variant_attribute_values`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `su_vav_unique` (`variant_id`,`attribute_id`),
  ADD KEY `su_vav_variant_id_index` (`variant_id`),
  ADD KEY `su_vav_attribute_id_index` (`attribute_id`),
  ADD KEY `su_vav_attribute_value_id_index` (`attribute_value_id`);

--
-- Indexes for table `su_purchases`
--
ALTER TABLE `su_purchases`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `su_purchases_tenant_ref_unique` (`tenant_id`,`reference`),
  ADD KEY `su_purchases_tenant_id_index` (`tenant_id`),
  ADD KEY `su_purchases_store_id_index` (`store_id`),
  ADD KEY `su_purchases_supplier_id_index` (`supplier_id`),
  ADD KEY `su_purchases_created_by_fk` (`created_by`);

--
-- Indexes for table `su_purchase_items`
--
ALTER TABLE `su_purchase_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `su_purchase_items_purchase_id_index` (`purchase_id`),
  ADD KEY `su_purchase_items_product_id_index` (`product_id`),
  ADD KEY `su_purchase_items_variant_id_index` (`variant_id`);

--
-- Indexes for table `su_roles`
--
ALTER TABLE `su_roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `su_roles_tenant_slug_guard_unique` (`tenant_id`,`slug`,`guard_name`),
  ADD KEY `su_roles_tenant_id_index` (`tenant_id`);

--
-- Indexes for table `su_role_has_permissions`
--
ALTER TABLE `su_role_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`role_id`),
  ADD KEY `su_rhp_role_id_index` (`role_id`);

--
-- Indexes for table `su_sessions`
--
ALTER TABLE `su_sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `su_sessions_user_id_index` (`user_id`),
  ADD KEY `su_sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `su_shifts`
--
ALTER TABLE `su_shifts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `su_shifts_tenant_id_index` (`tenant_id`);

--
-- Indexes for table `su_stock_adjustments`
--
ALTER TABLE `su_stock_adjustments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `su_stock_adjustments_tenant_ref_unique` (`tenant_id`,`reference`),
  ADD KEY `su_stock_adjustments_tenant_id_index` (`tenant_id`),
  ADD KEY `su_stock_adjustments_store_id_index` (`store_id`),
  ADD KEY `su_stock_adjustments_warehouse_id_index` (`warehouse_id`),
  ADD KEY `su_stock_adjustments_created_by_index` (`created_by`);

--
-- Indexes for table `su_stock_adjustment_items`
--
ALTER TABLE `su_stock_adjustment_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `su_sai_adjustment_id_index` (`adjustment_id`),
  ADD KEY `su_sai_product_id_index` (`product_id`),
  ADD KEY `su_sai_variant_id_index` (`variant_id`);

--
-- Indexes for table `su_stock_transfers`
--
ALTER TABLE `su_stock_transfers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `su_stock_transfers_tenant_ref_unique` (`tenant_id`,`reference`),
  ADD KEY `su_stock_transfers_tenant_id_index` (`tenant_id`),
  ADD KEY `su_stock_transfers_from_store_index` (`from_store_id`),
  ADD KEY `su_stock_transfers_to_store_index` (`to_store_id`),
  ADD KEY `su_stock_transfers_from_wh_fk` (`from_warehouse_id`),
  ADD KEY `su_stock_transfers_to_wh_fk` (`to_warehouse_id`),
  ADD KEY `su_stock_transfers_created_by_fk` (`created_by`);

--
-- Indexes for table `su_stock_transfer_items`
--
ALTER TABLE `su_stock_transfer_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `su_sti_transfer_id_index` (`transfer_id`),
  ADD KEY `su_sti_product_id_index` (`product_id`),
  ADD KEY `su_sti_variant_id_index` (`variant_id`);

--
-- Indexes for table `su_stores`
--
ALTER TABLE `su_stores`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `su_stores_tenant_code_unique` (`tenant_id`,`code`),
  ADD KEY `su_stores_tenant_id_index` (`tenant_id`);

--
-- Indexes for table `su_suppliers`
--
ALTER TABLE `su_suppliers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `su_suppliers_tenant_id_index` (`tenant_id`);

--
-- Indexes for table `su_tenants`
--
ALTER TABLE `su_tenants`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `su_tenants_slug_unique` (`slug`),
  ADD UNIQUE KEY `su_tenants_domain_unique` (`domain`);

--
-- Indexes for table `su_transactions`
--
ALTER TABLE `su_transactions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `su_transactions_tenant_id_index` (`tenant_id`),
  ADD KEY `su_transactions_account_id_index` (`account_id`),
  ADD KEY `su_transactions_related_lookup` (`related_type`,`related_id`),
  ADD KEY `su_transactions_created_by_index` (`created_by`);

--
-- Indexes for table `su_units`
--
ALTER TABLE `su_units`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `su_units_tenant_short_unique` (`tenant_id`,`short_name`),
  ADD KEY `su_units_tenant_id_index` (`tenant_id`);

--
-- Indexes for table `su_users`
--
ALTER TABLE `su_users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `su_users_email_unique` (`email`),
  ADD UNIQUE KEY `su_users_phone_unique` (`phone`),
  ADD KEY `su_users_tenant_id_index` (`tenant_id`),
  ADD KEY `su_users_store_id_index` (`store_id`),
  ADD KEY `su_users_employee_id_index` (`employee_id`);

--
-- Indexes for table `su_warehouses`
--
ALTER TABLE `su_warehouses`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `su_warehouses_tenant_code_unique` (`tenant_id`,`code`),
  ADD KEY `su_warehouses_tenant_id_index` (`tenant_id`),
  ADD KEY `su_warehouses_store_id_index` (`store_id`);

--
-- Indexes for table `su_warranties`
--
ALTER TABLE `su_warranties`
  ADD PRIMARY KEY (`id`),
  ADD KEY `su_warranties_tenant_id_index` (`tenant_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `su_accounts`
--
ALTER TABLE `su_accounts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `su_activity_logs`
--
ALTER TABLE `su_activity_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `su_attendances`
--
ALTER TABLE `su_attendances`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `su_attributes`
--
ALTER TABLE `su_attributes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `su_attribute_values`
--
ALTER TABLE `su_attribute_values`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `su_brands`
--
ALTER TABLE `su_brands`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `su_categories`
--
ALTER TABLE `su_categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `su_channels`
--
ALTER TABLE `su_channels`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `su_channel_products`
--
ALTER TABLE `su_channel_products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `su_customers`
--
ALTER TABLE `su_customers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `su_customer_addresses`
--
ALTER TABLE `su_customer_addresses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `su_departments`
--
ALTER TABLE `su_departments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `su_designations`
--
ALTER TABLE `su_designations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `su_employees`
--
ALTER TABLE `su_employees`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `su_employee_leaves`
--
ALTER TABLE `su_employee_leaves`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `su_failed_jobs`
--
ALTER TABLE `su_failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `su_jobs`
--
ALTER TABLE `su_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `su_leave_types`
--
ALTER TABLE `su_leave_types`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `su_orders`
--
ALTER TABLE `su_orders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `su_order_fulfillments`
--
ALTER TABLE `su_order_fulfillments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `su_order_items`
--
ALTER TABLE `su_order_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `su_order_returns`
--
ALTER TABLE `su_order_returns`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `su_payments`
--
ALTER TABLE `su_payments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `su_payrolls`
--
ALTER TABLE `su_payrolls`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `su_payroll_items`
--
ALTER TABLE `su_payroll_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `su_permissions`
--
ALTER TABLE `su_permissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `su_personal_access_tokens`
--
ALTER TABLE `su_personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `su_products`
--
ALTER TABLE `su_products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `su_product_attribute_values`
--
ALTER TABLE `su_product_attribute_values`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `su_product_media`
--
ALTER TABLE `su_product_media`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `su_product_stocks`
--
ALTER TABLE `su_product_stocks`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `su_product_variants`
--
ALTER TABLE `su_product_variants`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `su_product_variant_attribute_values`
--
ALTER TABLE `su_product_variant_attribute_values`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `su_purchases`
--
ALTER TABLE `su_purchases`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `su_purchase_items`
--
ALTER TABLE `su_purchase_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `su_roles`
--
ALTER TABLE `su_roles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `su_shifts`
--
ALTER TABLE `su_shifts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `su_stock_adjustments`
--
ALTER TABLE `su_stock_adjustments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `su_stock_adjustment_items`
--
ALTER TABLE `su_stock_adjustment_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `su_stock_transfers`
--
ALTER TABLE `su_stock_transfers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `su_stock_transfer_items`
--
ALTER TABLE `su_stock_transfer_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `su_stores`
--
ALTER TABLE `su_stores`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `su_suppliers`
--
ALTER TABLE `su_suppliers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `su_tenants`
--
ALTER TABLE `su_tenants`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `su_transactions`
--
ALTER TABLE `su_transactions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `su_units`
--
ALTER TABLE `su_units`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `su_users`
--
ALTER TABLE `su_users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `su_warehouses`
--
ALTER TABLE `su_warehouses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `su_warranties`
--
ALTER TABLE `su_warranties`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `su_accounts`
--
ALTER TABLE `su_accounts`
  ADD CONSTRAINT `su_accounts_tenant_id_fk` FOREIGN KEY (`tenant_id`) REFERENCES `su_tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `su_activity_logs`
--
ALTER TABLE `su_activity_logs`
  ADD CONSTRAINT `su_activity_logs_tenant_id_fk` FOREIGN KEY (`tenant_id`) REFERENCES `su_tenants` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `su_activity_logs_user_id_fk` FOREIGN KEY (`user_id`) REFERENCES `su_users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `su_attendances`
--
ALTER TABLE `su_attendances`
  ADD CONSTRAINT `su_attendances_employee_id_fk` FOREIGN KEY (`employee_id`) REFERENCES `su_employees` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `su_attendances_tenant_id_fk` FOREIGN KEY (`tenant_id`) REFERENCES `su_tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `su_attributes`
--
ALTER TABLE `su_attributes`
  ADD CONSTRAINT `su_attributes_tenant_id_fk` FOREIGN KEY (`tenant_id`) REFERENCES `su_tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `su_attribute_values`
--
ALTER TABLE `su_attribute_values`
  ADD CONSTRAINT `su_attribute_values_attribute_id_fk` FOREIGN KEY (`attribute_id`) REFERENCES `su_attributes` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `su_brands`
--
ALTER TABLE `su_brands`
  ADD CONSTRAINT `su_brands_tenant_id_fk` FOREIGN KEY (`tenant_id`) REFERENCES `su_tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `su_categories`
--
ALTER TABLE `su_categories`
  ADD CONSTRAINT `su_categories_parent_id_fk` FOREIGN KEY (`parent_id`) REFERENCES `su_categories` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `su_categories_tenant_id_fk` FOREIGN KEY (`tenant_id`) REFERENCES `su_tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `su_channels`
--
ALTER TABLE `su_channels`
  ADD CONSTRAINT `su_channels_tenant_id_fk` FOREIGN KEY (`tenant_id`) REFERENCES `su_tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `su_channel_products`
--
ALTER TABLE `su_channel_products`
  ADD CONSTRAINT `su_channel_products_channel_id_fk` FOREIGN KEY (`channel_id`) REFERENCES `su_channels` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `su_channel_products_product_id_fk` FOREIGN KEY (`product_id`) REFERENCES `su_products` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `su_customers`
--
ALTER TABLE `su_customers`
  ADD CONSTRAINT `su_customers_tenant_id_fk` FOREIGN KEY (`tenant_id`) REFERENCES `su_tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `su_customer_addresses`
--
ALTER TABLE `su_customer_addresses`
  ADD CONSTRAINT `su_customer_addresses_customer_id_fk` FOREIGN KEY (`customer_id`) REFERENCES `su_customers` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `su_departments`
--
ALTER TABLE `su_departments`
  ADD CONSTRAINT `su_departments_tenant_id_fk` FOREIGN KEY (`tenant_id`) REFERENCES `su_tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `su_designations`
--
ALTER TABLE `su_designations`
  ADD CONSTRAINT `su_designations_tenant_id_fk` FOREIGN KEY (`tenant_id`) REFERENCES `su_tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `su_employees`
--
ALTER TABLE `su_employees`
  ADD CONSTRAINT `su_employees_department_id_fk` FOREIGN KEY (`department_id`) REFERENCES `su_departments` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `su_employees_designation_id_fk` FOREIGN KEY (`designation_id`) REFERENCES `su_designations` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `su_employees_shift_id_fk` FOREIGN KEY (`shift_id`) REFERENCES `su_shifts` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `su_employees_store_id_fk` FOREIGN KEY (`store_id`) REFERENCES `su_stores` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `su_employees_tenant_id_fk` FOREIGN KEY (`tenant_id`) REFERENCES `su_tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `su_employee_leaves`
--
ALTER TABLE `su_employee_leaves`
  ADD CONSTRAINT `su_employee_leaves_employee_id_fk` FOREIGN KEY (`employee_id`) REFERENCES `su_employees` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `su_employee_leaves_leave_type_id_fk` FOREIGN KEY (`leave_type_id`) REFERENCES `su_leave_types` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `su_employee_leaves_tenant_id_fk` FOREIGN KEY (`tenant_id`) REFERENCES `su_tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `su_leave_types`
--
ALTER TABLE `su_leave_types`
  ADD CONSTRAINT `su_leave_types_tenant_id_fk` FOREIGN KEY (`tenant_id`) REFERENCES `su_tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `su_model_has_permissions`
--
ALTER TABLE `su_model_has_permissions`
  ADD CONSTRAINT `su_mhp_permission_id_fk` FOREIGN KEY (`permission_id`) REFERENCES `su_permissions` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `su_mhp_tenant_id_fk` FOREIGN KEY (`tenant_id`) REFERENCES `su_tenants` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `su_model_has_roles`
--
ALTER TABLE `su_model_has_roles`
  ADD CONSTRAINT `su_mhr_role_id_fk` FOREIGN KEY (`role_id`) REFERENCES `su_roles` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `su_mhr_tenant_id_fk` FOREIGN KEY (`tenant_id`) REFERENCES `su_tenants` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `su_orders`
--
ALTER TABLE `su_orders`
  ADD CONSTRAINT `su_orders_channel_id_fk` FOREIGN KEY (`channel_id`) REFERENCES `su_channels` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `su_orders_created_by_fk` FOREIGN KEY (`created_by`) REFERENCES `su_users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `su_orders_customer_id_fk` FOREIGN KEY (`customer_id`) REFERENCES `su_customers` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `su_orders_store_id_fk` FOREIGN KEY (`store_id`) REFERENCES `su_stores` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `su_orders_tenant_id_fk` FOREIGN KEY (`tenant_id`) REFERENCES `su_tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `su_order_fulfillments`
--
ALTER TABLE `su_order_fulfillments`
  ADD CONSTRAINT `su_fulfillments_order_id_fk` FOREIGN KEY (`order_id`) REFERENCES `su_orders` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `su_order_items`
--
ALTER TABLE `su_order_items`
  ADD CONSTRAINT `su_order_items_order_id_fk` FOREIGN KEY (`order_id`) REFERENCES `su_orders` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `su_order_items_product_id_fk` FOREIGN KEY (`product_id`) REFERENCES `su_products` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `su_order_items_variant_id_fk` FOREIGN KEY (`variant_id`) REFERENCES `su_product_variants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `su_order_returns`
--
ALTER TABLE `su_order_returns`
  ADD CONSTRAINT `su_order_returns_order_id_fk` FOREIGN KEY (`order_id`) REFERENCES `su_orders` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `su_payments`
--
ALTER TABLE `su_payments`
  ADD CONSTRAINT `su_payments_order_id_fk` FOREIGN KEY (`order_id`) REFERENCES `su_orders` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `su_payrolls`
--
ALTER TABLE `su_payrolls`
  ADD CONSTRAINT `su_payrolls_employee_id_fk` FOREIGN KEY (`employee_id`) REFERENCES `su_employees` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `su_payrolls_tenant_id_fk` FOREIGN KEY (`tenant_id`) REFERENCES `su_tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `su_payroll_items`
--
ALTER TABLE `su_payroll_items`
  ADD CONSTRAINT `su_payroll_items_payroll_id_fk` FOREIGN KEY (`payroll_id`) REFERENCES `su_payrolls` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `su_permissions`
--
ALTER TABLE `su_permissions`
  ADD CONSTRAINT `su_permissions_tenant_id_fk` FOREIGN KEY (`tenant_id`) REFERENCES `su_tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `su_products`
--
ALTER TABLE `su_products`
  ADD CONSTRAINT `su_products_brand_id_fk` FOREIGN KEY (`brand_id`) REFERENCES `su_brands` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `su_products_category_id_fk` FOREIGN KEY (`category_id`) REFERENCES `su_categories` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `su_products_tenant_id_fk` FOREIGN KEY (`tenant_id`) REFERENCES `su_tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `su_products_unit_id_fk` FOREIGN KEY (`unit_id`) REFERENCES `su_units` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `su_products_warranty_id_fk` FOREIGN KEY (`warranty_id`) REFERENCES `su_warranties` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `su_product_attribute_values`
--
ALTER TABLE `su_product_attribute_values`
  ADD CONSTRAINT `su_pav_attribute_id_fk` FOREIGN KEY (`attribute_id`) REFERENCES `su_attributes` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `su_pav_attribute_value_id_fk` FOREIGN KEY (`attribute_value_id`) REFERENCES `su_attribute_values` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `su_pav_product_id_fk` FOREIGN KEY (`product_id`) REFERENCES `su_products` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `su_product_media`
--
ALTER TABLE `su_product_media`
  ADD CONSTRAINT `su_product_media_product_id_fk` FOREIGN KEY (`product_id`) REFERENCES `su_products` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `su_product_stocks`
--
ALTER TABLE `su_product_stocks`
  ADD CONSTRAINT `su_product_stocks_product_id_fk` FOREIGN KEY (`product_id`) REFERENCES `su_products` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `su_product_stocks_store_id_fk` FOREIGN KEY (`store_id`) REFERENCES `su_stores` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `su_product_stocks_tenant_id_fk` FOREIGN KEY (`tenant_id`) REFERENCES `su_tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `su_product_stocks_variant_id_fk` FOREIGN KEY (`variant_id`) REFERENCES `su_product_variants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `su_product_stocks_warehouse_id_fk` FOREIGN KEY (`warehouse_id`) REFERENCES `su_warehouses` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `su_product_variants`
--
ALTER TABLE `su_product_variants`
  ADD CONSTRAINT `su_product_variants_product_id_fk` FOREIGN KEY (`product_id`) REFERENCES `su_products` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `su_product_variant_attribute_values`
--
ALTER TABLE `su_product_variant_attribute_values`
  ADD CONSTRAINT `su_vav_attribute_id_fk` FOREIGN KEY (`attribute_id`) REFERENCES `su_attributes` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `su_vav_attribute_value_id_fk` FOREIGN KEY (`attribute_value_id`) REFERENCES `su_attribute_values` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `su_vav_variant_id_fk` FOREIGN KEY (`variant_id`) REFERENCES `su_product_variants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `su_purchases`
--
ALTER TABLE `su_purchases`
  ADD CONSTRAINT `su_purchases_created_by_fk` FOREIGN KEY (`created_by`) REFERENCES `su_users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `su_purchases_store_id_fk` FOREIGN KEY (`store_id`) REFERENCES `su_stores` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `su_purchases_supplier_id_fk` FOREIGN KEY (`supplier_id`) REFERENCES `su_suppliers` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `su_purchases_tenant_id_fk` FOREIGN KEY (`tenant_id`) REFERENCES `su_tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `su_purchase_items`
--
ALTER TABLE `su_purchase_items`
  ADD CONSTRAINT `su_purchase_items_product_id_fk` FOREIGN KEY (`product_id`) REFERENCES `su_products` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `su_purchase_items_purchase_id_fk` FOREIGN KEY (`purchase_id`) REFERENCES `su_purchases` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `su_purchase_items_variant_id_fk` FOREIGN KEY (`variant_id`) REFERENCES `su_product_variants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `su_roles`
--
ALTER TABLE `su_roles`
  ADD CONSTRAINT `su_roles_tenant_id_fk` FOREIGN KEY (`tenant_id`) REFERENCES `su_tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `su_role_has_permissions`
--
ALTER TABLE `su_role_has_permissions`
  ADD CONSTRAINT `su_rhp_permission_id_fk` FOREIGN KEY (`permission_id`) REFERENCES `su_permissions` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `su_rhp_role_id_fk` FOREIGN KEY (`role_id`) REFERENCES `su_roles` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `su_sessions`
--
ALTER TABLE `su_sessions`
  ADD CONSTRAINT `su_sessions_user_id_fk` FOREIGN KEY (`user_id`) REFERENCES `su_users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `su_shifts`
--
ALTER TABLE `su_shifts`
  ADD CONSTRAINT `su_shifts_tenant_id_fk` FOREIGN KEY (`tenant_id`) REFERENCES `su_tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `su_stock_adjustments`
--
ALTER TABLE `su_stock_adjustments`
  ADD CONSTRAINT `su_stock_adjustments_created_by_fk` FOREIGN KEY (`created_by`) REFERENCES `su_users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `su_stock_adjustments_store_id_fk` FOREIGN KEY (`store_id`) REFERENCES `su_stores` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `su_stock_adjustments_tenant_id_fk` FOREIGN KEY (`tenant_id`) REFERENCES `su_tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `su_stock_adjustments_warehouse_id_fk` FOREIGN KEY (`warehouse_id`) REFERENCES `su_warehouses` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `su_stock_adjustment_items`
--
ALTER TABLE `su_stock_adjustment_items`
  ADD CONSTRAINT `su_sai_adjustment_id_fk` FOREIGN KEY (`adjustment_id`) REFERENCES `su_stock_adjustments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `su_sai_product_id_fk` FOREIGN KEY (`product_id`) REFERENCES `su_products` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `su_sai_variant_id_fk` FOREIGN KEY (`variant_id`) REFERENCES `su_product_variants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `su_stock_transfers`
--
ALTER TABLE `su_stock_transfers`
  ADD CONSTRAINT `su_stock_transfers_created_by_fk` FOREIGN KEY (`created_by`) REFERENCES `su_users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `su_stock_transfers_from_store_fk` FOREIGN KEY (`from_store_id`) REFERENCES `su_stores` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `su_stock_transfers_from_wh_fk` FOREIGN KEY (`from_warehouse_id`) REFERENCES `su_warehouses` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `su_stock_transfers_tenant_id_fk` FOREIGN KEY (`tenant_id`) REFERENCES `su_tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `su_stock_transfers_to_store_fk` FOREIGN KEY (`to_store_id`) REFERENCES `su_stores` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `su_stock_transfers_to_wh_fk` FOREIGN KEY (`to_warehouse_id`) REFERENCES `su_warehouses` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `su_stock_transfer_items`
--
ALTER TABLE `su_stock_transfer_items`
  ADD CONSTRAINT `su_sti_product_id_fk` FOREIGN KEY (`product_id`) REFERENCES `su_products` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `su_sti_transfer_id_fk` FOREIGN KEY (`transfer_id`) REFERENCES `su_stock_transfers` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `su_sti_variant_id_fk` FOREIGN KEY (`variant_id`) REFERENCES `su_product_variants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `su_stores`
--
ALTER TABLE `su_stores`
  ADD CONSTRAINT `su_stores_tenant_id_fk` FOREIGN KEY (`tenant_id`) REFERENCES `su_tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `su_suppliers`
--
ALTER TABLE `su_suppliers`
  ADD CONSTRAINT `su_suppliers_tenant_id_fk` FOREIGN KEY (`tenant_id`) REFERENCES `su_tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `su_transactions`
--
ALTER TABLE `su_transactions`
  ADD CONSTRAINT `su_transactions_account_id_fk` FOREIGN KEY (`account_id`) REFERENCES `su_accounts` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `su_transactions_created_by_fk` FOREIGN KEY (`created_by`) REFERENCES `su_users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `su_transactions_tenant_id_fk` FOREIGN KEY (`tenant_id`) REFERENCES `su_tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `su_units`
--
ALTER TABLE `su_units`
  ADD CONSTRAINT `su_units_tenant_id_fk` FOREIGN KEY (`tenant_id`) REFERENCES `su_tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `su_users`
--
ALTER TABLE `su_users`
  ADD CONSTRAINT `su_users_store_id_fk` FOREIGN KEY (`store_id`) REFERENCES `su_stores` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `su_users_tenant_id_fk` FOREIGN KEY (`tenant_id`) REFERENCES `su_tenants` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `su_warehouses`
--
ALTER TABLE `su_warehouses`
  ADD CONSTRAINT `su_warehouses_store_id_fk` FOREIGN KEY (`store_id`) REFERENCES `su_stores` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `su_warehouses_tenant_id_fk` FOREIGN KEY (`tenant_id`) REFERENCES `su_tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `su_warranties`
--
ALTER TABLE `su_warranties`
  ADD CONSTRAINT `su_warranties_tenant_id_fk` FOREIGN KEY (`tenant_id`) REFERENCES `su_tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
