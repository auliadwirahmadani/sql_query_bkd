-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 01, 2026 at 08:41 AM
-- Server version: 26.10.0
-- PHP Version: 8.3.37

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `tesbkd`
--

-- --------------------------------------------------------

--
-- Table structure for table `absensi`
--

CREATE TABLE `absensi` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `tanggal` date NOT NULL,
  `status` enum('H','I','TK') COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `absensi`
--

INSERT INTO `absensi` (`id`, `user_id`, `tanggal`, `status`, `created_at`, `updated_at`) VALUES
(1, 1, '2026-12-01', 'H', '2026-12-01 08:38:06', '2026-12-01 08:38:06'),
(2, 1, '2026-12-02', 'H', '2026-12-01 08:38:06', '2026-12-01 08:38:06'),
(3, 1, '2026-12-03', 'H', '2026-12-01 08:38:06', '2026-12-01 08:38:06'),
(4, 2, '2026-12-01', 'H', '2026-12-01 08:38:06', '2026-12-01 08:38:06'),
(5, 2, '2026-12-02', 'I', '2026-12-01 08:38:06', '2026-12-01 08:38:06'),
(6, 2, '2026-12-03', 'H', '2026-12-01 08:38:06', '2026-12-01 08:38:06'),
(7, 3, '2026-12-01', 'H', '2026-12-01 08:38:06', '2026-12-01 08:38:06'),
(8, 3, '2026-12-02', 'H', '2026-12-01 08:38:06', '2026-12-01 08:38:06'),
(9, 3, '2026-12-03', 'TK', '2026-12-01 08:38:06', '2026-12-01 08:38:06'),
(10, 4, '2026-12-01', 'I', '2026-12-01 08:38:06', '2026-12-01 08:38:06'),
(11, 4, '2026-12-02', 'H', '2026-12-01 08:38:06', '2026-12-01 08:38:06'),
(12, 5, '2026-12-01', 'H', '2026-12-01 08:38:06', '2026-12-01 08:38:06'),
(13, 6, '2026-12-01', 'H', '2026-12-01 08:38:06', '2026-12-01 08:38:06'),
(14, 7, '2026-12-01', 'H', '2026-12-01 08:38:06', '2026-12-01 08:38:06'),
(15, 7, '2026-12-02', 'H', '2026-12-01 08:38:06', '2026-12-01 08:38:06'),
(16, 8, '2026-12-01', 'H', '2026-12-01 08:38:06', '2026-12-01 08:38:06'),
(17, 8, '2026-12-02', 'I', '2026-12-01 08:38:06', '2026-12-01 08:38:06'),
(18, 9, '2026-12-01', 'TK', '2026-12-01 08:38:06', '2026-12-01 08:38:06'),
(19, 9, '2026-12-02', 'H', '2026-12-01 08:38:06', '2026-12-01 08:38:06'),
(20, 10, '2026-12-01', 'H', '2026-12-01 08:38:06', '2026-12-01 08:38:06'),
(21, 26, '2026-12-01', 'I', '2026-12-01 08:38:06', '2026-12-01 08:38:06'),
(22, 26, '2026-12-02', 'TK', '2026-12-01 08:38:06', '2026-12-01 08:38:06');

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` smallint UNSIGNED NOT NULL,
  `reserved_at` int UNSIGNED DEFAULT NULL,
  `available_at` int UNSIGNED NOT NULL,
  `created_at` int UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_12_01_073745_users', 1),
(5, '2026_12_01_073832_absensi', 1);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` enum('admin','operator','user') COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `last_login_at` timestamp NULL DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `role`, `is_active`, `last_login_at`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Hendra Wijaya', 'hendra.wijaya@gmail.com', 'admin', 1, '2026-12-01 01:15:00', '2026-12-01 08:38:06', '$2y$12$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', NULL, '2026-12-01 08:38:06', '2026-12-01 08:38:06'),
(2, 'Siti Rahmawati', 'siti.rahmawati@gmail.com', 'operator', 1, '2026-12-01 01:20:00', '2026-12-01 08:38:06', '$2y$12$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', NULL, '2026-12-01 08:38:06', '2026-12-01 08:38:06'),
(3, 'Agus Pratama', 'agus.pratama@gmail.com', 'operator', 1, '2026-12-01 01:35:00', '2026-12-01 08:38:06', '$2y$12$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', NULL, '2026-12-01 08:38:06', '2026-12-01 08:38:06'),
(4, 'Dewi Kartika', 'dewi.kartika@gmail.com', 'operator', 1, NULL, '2026-12-01 08:38:06', '$2y$12$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', NULL, '2026-12-01 08:38:06', '2026-12-01 08:38:06'),
(5, 'Fajar Nugroho', 'fajar.nugroho@gmail.com', 'operator', 1, '2026-11-30 09:45:00', '2026-12-01 08:38:06', '$2y$12$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', NULL, '2026-12-01 08:38:06', '2026-12-01 08:38:06'),
(6, 'Rina Kusuma', 'rina.kusuma@gmail.com', 'operator', 1, NULL, '2026-12-01 08:38:06', '$2y$12$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', NULL, '2026-12-01 08:38:06', '2026-12-01 08:38:06'),
(7, 'Budi Santoso', 'budi.santoso@gmail.com', 'user', 1, '2026-12-01 00:55:00', '2026-12-01 08:38:06', '$2y$12$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', NULL, '2026-12-01 08:38:06', '2026-12-01 08:38:06'),
(8, 'Nurul Hidayah', 'nurul.hidayah@gmail.com', 'user', 1, '2026-12-01 01:02:00', '2026-12-01 08:38:06', '$2y$12$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', NULL, '2026-12-01 08:38:06', '2026-12-01 08:38:06'),
(9, 'Rizky Ramadhan', 'rizky.ramadhan@gmail.com', 'user', 1, NULL, '2026-12-01 08:38:06', '$2y$12$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', NULL, '2026-12-01 08:38:06', '2026-12-01 08:38:06'),
(10, 'Putri Anggraini', 'putri.anggraini@gmail.com', 'user', 1, '2026-12-01 01:10:00', '2026-12-01 08:38:06', '$2y$12$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', NULL, '2026-12-01 08:38:06', '2026-12-01 08:38:06'),
(11, 'Ahmad Fauzi', 'ahmad.fauzi@gmail.com', 'user', 1, NULL, '2026-12-01 08:38:06', '$2y$12$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', NULL, '2026-12-01 08:38:06', '2026-12-01 08:38:06'),
(12, 'Maya Sari', 'maya.sari@gmail.com', 'user', 1, '2026-12-01 00:50:00', '2026-12-01 08:38:06', '$2y$12$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', NULL, '2026-12-01 08:38:06', '2026-12-01 08:38:06'),
(13, 'Dimas Saputra', 'dimas.saputra@gmail.com', 'user', 1, '2026-11-29 02:12:00', '2026-12-01 08:38:06', '$2y$12$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', NULL, '2026-12-01 08:38:06', '2026-12-01 08:38:06'),
(14, 'Lestari Wulandari', 'lestari.wulandari@gmail.com', 'user', 1, NULL, '2026-12-01 08:38:06', '$2y$12$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', NULL, '2026-12-01 08:38:06', '2026-12-01 08:38:06'),
(15, 'Eko Prasetyo', 'eko.prasetyo@gmail.com', 'user', 1, '2026-12-01 01:05:00', '2026-12-01 08:38:06', '$2y$12$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', NULL, '2026-12-01 08:38:06', '2026-12-01 08:38:06'),
(16, 'Indah Permata', 'indah.permata@gmail.com', 'user', 1, NULL, '2026-12-01 08:38:06', '$2y$12$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', NULL, '2026-12-01 08:38:06', '2026-12-01 08:38:06'),
(17, 'Arif Hidayat', 'arif.hidayat@gmail.com', 'user', 1, '2026-12-01 01:18:00', '2026-12-01 08:38:06', '$2y$12$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', NULL, '2026-12-01 08:38:06', '2026-12-01 08:38:06'),
(18, 'Fitri Handayani', 'fitri.handayani@gmail.com', 'user', 1, '2026-12-01 01:25:00', '2026-12-01 08:38:06', '$2y$12$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', NULL, '2026-12-01 08:38:06', '2026-12-01 08:38:06'),
(19, 'Wahyu Setiawan', 'wahyu.setiawan@gmail.com', 'user', 1, NULL, '2026-12-01 08:38:06', '$2y$12$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', NULL, '2026-12-01 08:38:06', '2026-12-01 08:38:06'),
(20, 'Citra Melati', 'citra.melati@gmail.com', 'user', 1, '2026-12-01 01:11:00', '2026-12-01 08:38:06', '$2y$12$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', NULL, '2026-12-01 08:38:06', '2026-12-01 08:38:06'),
(21, 'Ilham Maulana', 'ilham.maulana@gmail.com', 'user', 1, NULL, '2026-12-01 08:38:06', '$2y$12$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', NULL, '2026-12-01 08:38:06', '2026-12-01 08:38:06'),
(22, 'Nadia Safitri', 'nadia.safitri@gmail.com', 'user', 1, '2026-12-01 00:58:00', '2026-12-01 08:38:06', '$2y$12$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', NULL, '2026-12-01 08:38:06', '2026-12-01 08:38:06'),
(23, 'Bagus Kurniawan', 'bagus.kurniawan@gmail.com', 'user', 1, '2026-11-28 03:00:00', '2026-12-01 08:38:06', '$2y$12$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', NULL, '2026-12-01 08:38:06', '2026-12-01 08:38:06'),
(24, 'Ratna Purnama', 'ratna.purnama@gmail.com', 'user', 1, NULL, '2026-12-01 08:38:06', '$2y$12$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', NULL, '2026-12-01 08:38:06', '2026-12-01 08:38:06'),
(25, 'Yoga Permana', 'yoga.permana@gmail.com', 'user', 1, '2026-12-01 01:30:00', '2026-12-01 08:38:06', '$2y$12$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', NULL, '2026-12-01 08:38:06', '2026-12-01 08:38:06'),
(26, 'Tania Puspita', 'tania.puspita@gmail.com', 'user', 1, NULL, '2026-12-01 08:38:06', '$2y$12$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', NULL, '2026-12-01 08:38:06', '2026-12-01 08:38:06');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `absensi`
--
ALTER TABLE `absensi`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `absensi_user_id_tanggal_unique` (`user_id`,`tanggal`);

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`),
  ADD KEY `failed_jobs_connection_queue_failed_at_index` (`connection`,`queue`,`failed_at`);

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
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `absensi`
--
ALTER TABLE `absensi`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `absensi`
--
ALTER TABLE `absensi`
  ADD CONSTRAINT `absensi_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
