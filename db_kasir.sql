-- phpMyAdmin SQL Dump
-- version 5.1.1deb5ubuntu1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Mar 26, 2025 at 07:25 AM
-- Server version: 8.0.41-0ubuntu0.22.04.1
-- PHP Version: 8.4.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_kasir`
--

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `log`
--

CREATE TABLE `log` (
  `id` int NOT NULL,
  `tanggal` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `tabel` varchar(40) NOT NULL,
  `aksi` varchar(40) NOT NULL COMMENT 'CRUD',
  `user` varchar(40) NOT NULL COMMENT 'admin-id',
  `ip` varchar(100) NOT NULL,
  `keterangan` text NOT NULL COMMENT 'value sebelum Aksi',
  `serial` varchar(250) NOT NULL COMMENT 'https/213',
  `header_agent` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `log`
--

INSERT INTO `log` (`id`, `tanggal`, `tabel`, `aksi`, `user`, `ip`, `keterangan`, `serial`, `header_agent`, `created_at`, `updated_at`) VALUES
(1, '2025-02-19 21:49:52', 'tb_detail_transaksi_pembelian', 'create', '1', '192.168.100.84', '{\"id_barang\":\"00137\",\"nama_barang\":\"tictac\",\"harga\":2000,\"diskon\":0,\"id_sub_transaksi\":505025,\"status\":1,\"qty\":1,\"catatan\":null,\"created_at\":\"2025-02-20 13:49:33\"}', 'http://192.168.100.85/kasir_api/public/save_detail_trans_pembelian', NULL, '2025-02-19 21:49:52', '2025-02-19 21:49:52'),
(2, '2025-02-19 21:57:04', 'tb_detail_transaksi_pembelian', 'create', '1', '192.168.100.84', '{\"id_barang\":\"00137\",\"nama_barang\":\"tictac\",\"harga\":2000,\"diskon\":0,\"id_sub_transaksi\":2225,\"status\":1,\"qty\":1,\"catatan\":null,\"created_at\":\"2025-02-20 13:56:52\"}', 'http://192.168.100.85/kasir_api/public/save_detail_trans_pembelian', NULL, '2025-02-19 21:57:04', '2025-02-19 21:57:04'),
(3, '2025-02-19 21:58:56', 'tb_detail_transaksi_pembelian', 'create', '1', '192.168.100.84', '{\"id_barang\":\"00138\",\"nama_barang\":\"mi nyemek\",\"harga\":18000,\"diskon\":0,\"id_sub_transaksi\":545426,\"status\":1,\"qty\":1,\"catatan\":null,\"created_at\":\"2025-02-20 13:58:44\"}', 'http://192.168.100.85/kasir_api/public/save_detail_trans_pembelian', NULL, '2025-02-19 21:58:56', '2025-02-19 21:58:56'),
(4, '2025-02-19 21:59:16', 'tb_produk', 'update', '1', '192.168.100.84', '{\"stok\":97,\"kode\":\"00138\"}', 'http://192.168.100.85/kasir_api/public/save_pembayaran', NULL, '2025-02-19 21:59:16', '2025-02-19 21:59:16'),
(5, '2025-02-19 22:53:15', 'tb_detail_transaksi_pembelian', 'create', '1', '192.168.100.84', '{\"id_barang\":\"00136\",\"nama_barang\":\"mi banglades dobel\",\"harga\":26000,\"diskon\":0,\"id_sub_transaksi\":131324,\"status\":1,\"qty\":1,\"catatan\":null,\"created_at\":\"2025-02-20 14:52:24\"}', 'http://192.168.100.85/kasir_api/public/save_detail_trans_pembelian', NULL, '2025-02-19 22:53:15', '2025-02-19 22:53:15'),
(6, '2025-02-19 22:53:37', 'tb_detail_transaksi_pembelian', 'create', '1', '192.168.100.84', '{\"id_barang\":\"00132\",\"nama_barang\":\"air mineral\",\"harga\":6000,\"diskon\":0,\"id_sub_transaksi\":363620,\"status\":1,\"qty\":1,\"catatan\":null,\"created_at\":\"2025-02-20 14:52:24\"}', 'http://192.168.100.85/kasir_api/public/save_detail_trans_pembelian', NULL, '2025-02-19 22:53:37', '2025-02-19 22:53:37'),
(7, '2025-02-19 22:53:57', 'tb_produk', 'update', '1', '192.168.100.84', '{\"stok\":96,\"kode\":\"00136\"}', 'http://192.168.100.85/kasir_api/public/save_pembayaran', NULL, '2025-02-19 22:53:57', '2025-02-19 22:53:57'),
(8, '2025-02-19 22:53:57', 'tb_produk', 'update', '1', '192.168.100.84', '{\"stok\":48,\"kode\":\"00132\"}', 'http://192.168.100.85/kasir_api/public/save_pembayaran', NULL, '2025-02-19 22:53:57', '2025-02-19 22:53:57'),
(9, '2025-02-19 22:53:57', 'tb_produk', 'update', '1', '192.168.100.84', '{\"stok\":99,\"kode\":98}', 'http://192.168.100.85/kasir_api/public/save_pembayaran', NULL, '2025-02-19 22:53:57', '2025-02-19 22:53:57'),
(10, '2025-02-19 22:53:57', 'tb_produk', 'update', '1', '192.168.100.84', '{\"stok\":99,\"kode\":124}', 'http://192.168.100.85/kasir_api/public/save_pembayaran', NULL, '2025-02-19 22:53:57', '2025-02-19 22:53:57'),
(11, '2025-02-19 22:53:57', 'tb_produk', 'update', '1', '192.168.100.84', '{\"stok\":60,\"kode\":62}', 'http://192.168.100.85/kasir_api/public/save_pembayaran', NULL, '2025-02-19 22:53:57', '2025-02-19 22:53:57'),
(12, '2025-02-19 22:55:57', 'tb_detail_transaksi_pembelian', 'create', '1', '192.168.100.84', '{\"id_barang\":\"00137\",\"nama_barang\":\"tictac\",\"harga\":2000,\"diskon\":0,\"id_sub_transaksi\":575725,\"status\":1,\"qty\":1,\"catatan\":null,\"created_at\":\"2025-02-20 14:54:01\"}', 'http://192.168.100.85/kasir_api/public/save_detail_trans_pembelian', NULL, '2025-02-19 22:55:57', '2025-02-19 22:55:57');

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL,
  `migration` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_resets_table', 1),
(3, '2019_08_19_000000_create_failed_jobs_table', 1),
(4, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(5, '2014_10_12_100000_create_password_reset_tokens_table', 2);

-- --------------------------------------------------------

--
-- Table structure for table `password_resets`
--

CREATE TABLE `password_resets` (
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `personal_access_tokens`
--

INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES
(247, 'App\\Models\\User', 1, 'my-app-token', '7961b52613d6ea4e6dcf4e90baf9d2dbb2937167ea41c3db687fb8969e35b168', '[\"*\"]', NULL, NULL, '2025-02-18 22:39:53', '2025-02-18 22:39:53'),
(248, 'App\\Models\\User', 1, 'my-app-token', '8b60a2a753a9172c559d3c5a197e046f89f1e85af8222adbf5fbb405a71e7b86', '[\"*\"]', '2025-02-18 23:23:57', NULL, '2025-02-18 23:12:19', '2025-02-18 23:23:57'),
(249, 'App\\Models\\User', 1, 'my-app-token', '7db24108e5680e7ac1395765ab6e6ed6fb6f813fd791b4a842948fe0dde44d1c', '[\"*\"]', '2025-02-19 22:59:12', NULL, '2025-02-19 19:44:08', '2025-02-19 22:59:12'),
(250, 'App\\Models\\User', 1, 'my-app-token', 'f8bb507aa2208d9437c41a91301ef158b6db25f60bdc352c26158f2f15348251', '[\"*\"]', '2025-02-21 00:40:37', NULL, '2025-02-20 23:30:17', '2025-02-21 00:40:37'),
(251, 'App\\Models\\User', 1, 'my-app-token', 'e5781bc0f9e289e88166fa9d90be8e08f8b3cb12639116c68966e74085b5b9fd', '[\"*\"]', '2025-02-21 01:52:09', NULL, '2025-02-21 01:51:16', '2025-02-21 01:52:09'),
(252, 'App\\Models\\User', 1, 'my-app-token', '46db9530516698e4c1f2d29b06fd7f780ce0019f430fd59d7fe91b1b178c9ca4', '[\"*\"]', '2025-02-23 17:42:25', NULL, '2025-02-23 17:41:24', '2025-02-23 17:42:25'),
(253, 'App\\Models\\User', 1, 'my-app-token', '96977c536be010ca3d4589491348d22df7476699b743bd798f8249cf1afe24af', '[\"*\"]', '2025-02-23 19:48:12', NULL, '2025-02-23 19:12:47', '2025-02-23 19:48:12'),
(254, 'App\\Models\\User', 1, 'my-app-token', '6940592e20493dfaaea55c54520024e496e2b2ac248418d9bb6d1190716b4a77', '[\"*\"]', '2025-02-23 20:25:00', NULL, '2025-02-23 20:00:10', '2025-02-23 20:25:00');

-- --------------------------------------------------------

--
-- Table structure for table `tb_detail_transaksi_pembelian`
--

CREATE TABLE `tb_detail_transaksi_pembelian` (
  `id_transaksi` int DEFAULT NULL,
  `id_barang` varchar(100) DEFAULT NULL,
  `nama_barang` varchar(200) DEFAULT NULL,
  `harga` int DEFAULT NULL,
  `id_sub_transaksi` int DEFAULT NULL,
  `diskon` int DEFAULT NULL,
  `status` int DEFAULT NULL COMMENT '1 : belum lunas,\r\n2 : telah lunas\r\n3 : sudah pesan tapi belum lunas',
  `qty` int DEFAULT NULL,
  `catatan` varchar(100) DEFAULT NULL,
  `id_transaksi_mobile` int DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `tb_detail_transaksi_pembelian`
--

INSERT INTO `tb_detail_transaksi_pembelian` (`id_transaksi`, `id_barang`, `nama_barang`, `harga`, `id_sub_transaksi`, `diskon`, `status`, `qty`, `catatan`, `id_transaksi_mobile`, `created_at`, `updated_at`) VALUES
(1, '00004', NULL, 5000, NULL, 0, 2, 1, NULL, 40, '2023-10-15 09:30:49', NULL),
(2, '00003', NULL, 5000, NULL, 0, 2, 1, NULL, 41, '2023-10-15 09:32:30', NULL),
(3, '00004', NULL, 5000, NULL, 0, 2, 1, NULL, 42, '2023-10-15 09:35:33', NULL),
(4, '00003', NULL, 5000, NULL, 0, 2, 1, NULL, 43, '2023-10-15 09:37:06', NULL),
(5, '00004', NULL, 5000, NULL, 0, 2, 1, NULL, 44, '2023-10-15 09:38:38', NULL),
(6, '00004', NULL, 5000, NULL, 0, 2, 1, NULL, 45, '2023-10-15 09:48:34', NULL),
(7, '089686010343', NULL, 5000, NULL, 0, 2, 1, NULL, 46, '2023-10-15 09:49:36', NULL),
(8, '00004', NULL, 5000, NULL, 0, 2, 1, NULL, 47, '2023-10-15 09:57:07', NULL),
(9, '00004', NULL, 5000, NULL, 0, 2, 1, NULL, 48, '2023-10-15 10:02:15', NULL),
(10, '00003', NULL, 5000, NULL, 0, 2, 1, NULL, 49, '2023-10-15 10:06:12', NULL),
(11, '00004', NULL, 5000, NULL, 0, 2, 1, NULL, 50, '2023-10-15 10:11:50', NULL),
(12, '00004', NULL, 5000, NULL, 0, 2, 1, NULL, 51, '2023-10-15 10:13:02', NULL),
(13, '00004', NULL, 5000, NULL, 0, 2, 1, NULL, 52, '2023-10-15 10:24:56', NULL),
(14, '00003', NULL, 5000, NULL, 0, 2, 1, NULL, 53, '2023-10-15 10:26:08', NULL),
(15, '00066', NULL, 18000, NULL, 0, 2, 1, NULL, 54, '2023-10-15 10:40:51', NULL),
(16, '00004', NULL, 5000, NULL, 0, 2, 1, NULL, 55, '2023-10-15 10:42:54', NULL),
(17, '00004', NULL, 5000, NULL, 0, 2, 1, NULL, 56, '2023-10-15 11:45:32', NULL),
(19, '00004', NULL, 5000, NULL, 0, 2, 1, NULL, 58, '2023-10-16 09:24:59', NULL),
(19, '00004', NULL, 5000, NULL, 0, 2, 1, NULL, 58, '2023-10-16 09:33:27', NULL),
(20, '00005', NULL, 5000, NULL, 0, 2, 1, NULL, 59, '2023-10-16 10:04:08', NULL),
(21, '00004', NULL, 5000, NULL, 0, 2, 1, NULL, 60, '2023-10-16 10:40:10', NULL),
(22, '00066', NULL, 18000, NULL, 0, 2, 1, NULL, 61, '2023-10-16 10:42:12', NULL),
(23, '00057', NULL, 18000, NULL, 0, 2, 1, NULL, 62, '2023-10-16 10:45:05', NULL),
(24, '00072', NULL, 6000, NULL, 0, 2, 1, NULL, 63, '2023-10-16 10:46:58', NULL),
(25, '00003', NULL, 10000, NULL, 0, 2, 2, NULL, 64, '2023-10-16 17:24:12', NULL),
(26, '00081', NULL, 8000, NULL, 0, 2, 1, NULL, 1, '2023-10-17 09:33:26', NULL),
(27, '00077', NULL, 5000, NULL, 0, 2, 1, NULL, 2, '2023-10-17 09:34:12', NULL),
(28, '00077', NULL, 5000, NULL, 0, 2, 1, NULL, 3, '2023-10-17 09:39:09', NULL),
(29, '00077', NULL, 5000, NULL, 0, 2, 1, NULL, 4, '2023-10-17 09:41:06', NULL),
(30, '00076', NULL, 5000, NULL, 0, 2, 1, NULL, 5, '2023-10-17 09:42:17', NULL),
(31, '00062', NULL, 8000, NULL, 0, 2, 1, NULL, 6, '2023-10-17 21:30:17', NULL),
(32, '00076', NULL, 5000, NULL, 0, 2, 1, NULL, 7, '2023-10-17 21:30:34', NULL),
(34, '00076', NULL, 5000, NULL, 0, 2, 1, NULL, 2, '2023-10-18 10:51:18', NULL),
(34, '00079', NULL, 10000, NULL, 0, 2, 1, NULL, 2, '2023-10-18 10:52:40', NULL),
(35, '00076', NULL, 5000, NULL, 0, 2, 1, NULL, 1, '2023-10-19 11:10:54', NULL),
(36, '00078', NULL, 10000, NULL, 0, 2, 1, NULL, 2, '2023-10-19 11:11:42', NULL),
(37, '00076', NULL, 5000, NULL, 0, 2, 1, NULL, 3, '2023-10-19 11:32:43', NULL),
(38, '00079', NULL, 10000, NULL, 0, 2, 1, NULL, 4, '2023-10-19 11:35:03', NULL),
(39, '00076', NULL, 5000, NULL, 0, 2, 1, NULL, 5, '2023-10-20 16:17:38', NULL),
(40, '00080', NULL, 10000, NULL, 0, 2, 1, NULL, 6, '2023-10-20 16:18:03', NULL),
(41, '00077', NULL, 5000, NULL, 0, 2, 1, NULL, 7, '2023-10-20 16:23:06', NULL),
(41, '00081', NULL, 8000, NULL, 0, 2, 1, NULL, 7, '2023-10-20 16:23:13', NULL),
(42, '00077', NULL, 5000, NULL, 0, 2, 1, NULL, 8, '2023-10-20 16:45:36', NULL),
(43, '00077', NULL, 5000, NULL, 0, 2, 1, NULL, 9, '2023-10-20 16:49:22', NULL),
(44, '00078', NULL, 10000, NULL, 0, 2, 1, NULL, 10, '2023-10-20 16:51:27', NULL),
(45, '00077', NULL, 5000, NULL, 0, 2, 1, NULL, 11, '2023-10-20 16:51:40', NULL),
(46, '00080', NULL, 10000, NULL, 0, 2, 1, NULL, 12, '2023-10-20 16:54:49', NULL),
(47, '00077', NULL, 5000, NULL, 0, 2, 1, NULL, 13, '2023-10-20 16:55:58', NULL),
(48, '00080', NULL, 10000, NULL, 0, 2, 1, NULL, 14, '2023-10-20 16:56:12', NULL),
(49, '00077', NULL, 5000, NULL, 0, 2, 1, NULL, 15, '2023-10-20 16:57:37', NULL),
(49, '00080', NULL, 20000, NULL, 0, 2, 2, NULL, 15, '2023-10-20 16:58:04', NULL),
(50, '00077', NULL, 5000, NULL, 0, 2, 1, NULL, 16, '2023-10-20 17:28:01', NULL),
(51, '00079', NULL, 20000, NULL, 0, 2, 2, NULL, 17, '2023-10-20 17:32:19', NULL),
(51, '00080', NULL, 10000, NULL, 0, 2, 1, NULL, 17, '2023-10-20 17:32:30', NULL),
(52, '00062', NULL, 8000, NULL, 0, 2, 1, NULL, 18, '2023-10-20 21:28:15', NULL),
(53, '00078', NULL, 10000, NULL, 0, 2, 1, NULL, 19, '2023-10-20 21:28:25', NULL),
(53, '00080', NULL, 10000, NULL, 0, 2, 1, NULL, 19, '2023-10-20 21:28:43', NULL),
(54, '00078', NULL, 10000, NULL, 0, 2, 1, NULL, 20, '2023-10-20 21:29:02', NULL),
(55, '00062', NULL, 8000, NULL, 0, 2, 1, NULL, 21, '2023-10-20 21:29:21', NULL),
(56, '00080', NULL, 10000, NULL, 0, 2, 1, NULL, 22, '2023-10-20 21:29:50', NULL),
(57, '00097', NULL, 10000, NULL, 0, 2, 1, NULL, 23, '2023-10-20 21:30:06', NULL),
(58, '00076', NULL, 5000, NULL, 0, 2, 1, NULL, 24, '2023-10-21 09:49:03', NULL),
(59, '00078', NULL, 10000, NULL, 0, 2, 1, NULL, 25, '2023-10-21 10:12:36', NULL),
(60, '00062', NULL, 8000, NULL, NULL, 2, 1, NULL, 26, '2023-10-21 10:13:04', NULL),
(61, '00078', NULL, 10000, NULL, NULL, 2, 1, NULL, 27, '2023-10-21 10:25:42', NULL),
(61, '00062', NULL, 8000, NULL, NULL, 2, 1, NULL, 27, '2023-10-21 10:25:42', NULL),
(62, '00078', NULL, 10000, NULL, 0, 2, 1, NULL, 28, '2023-10-21 10:40:37', NULL),
(62, '00062', NULL, 8000, NULL, 0, 2, 1, NULL, 28, '2023-10-21 10:42:48', NULL),
(63, '00062', NULL, 8000, NULL, NULL, 2, 1, NULL, 29, '2023-10-21 10:41:10', NULL),
(64, '00062', NULL, 8000, NULL, NULL, 2, 1, NULL, 30, '2023-10-21 10:51:54', NULL),
(65, '00078', NULL, 10000, NULL, 0, 2, 1, NULL, 31, '2023-10-21 10:57:36', NULL),
(66, '00078', NULL, 10000, NULL, NULL, 2, 1, NULL, 32, '2023-10-21 10:58:22', NULL),
(67, '00080', NULL, 10000, NULL, NULL, 2, 1, NULL, 33, '2023-10-21 10:59:41', NULL),
(68, '00062', NULL, 8000, NULL, 0, 2, 1, NULL, 34, '2023-10-21 11:01:34', NULL),
(69, '00079', NULL, 10000, NULL, NULL, 2, 1, NULL, 35, '2023-10-21 11:03:23', NULL),
(70, '00062', NULL, 8000, NULL, NULL, 2, 1, NULL, 36, '2023-10-21 11:04:40', NULL),
(71, '00062', NULL, 8000, NULL, 0, 2, 1, NULL, 37, '2023-10-21 11:05:27', NULL),
(71, '34', NULL, 5000, NULL, 0, 2, 1, NULL, 37, '2023-10-21 11:09:18', NULL),
(72, '00062', NULL, 8000, NULL, NULL, 2, 1, NULL, 38, '2023-10-21 11:10:05', NULL),
(72, '34', NULL, 5000, NULL, NULL, 2, 1, NULL, 38, '2023-10-21 11:10:05', NULL),
(73, '00077', NULL, 5000, NULL, NULL, 2, 1, NULL, 39, '2023-10-21 11:10:56', NULL),
(74, '00076', NULL, 5000, NULL, 0, 2, 1, NULL, 40, '2023-10-21 11:51:21', NULL),
(75, '00078', NULL, 10000, NULL, 0, 2, 1, NULL, 41, '2023-10-21 13:21:02', NULL),
(76, '00076', NULL, 5000, NULL, 0, 2, 1, NULL, 42, '2023-10-21 14:14:01', NULL),
(77, '00076', NULL, 5000, NULL, 0, 2, 1, NULL, 43, '2023-10-23 10:27:25', NULL),
(78, '00076', NULL, 5000, NULL, 0, 2, 1, NULL, 44, '2023-10-23 10:31:30', NULL),
(79, '00078', NULL, 10000, NULL, 0, 2, 1, NULL, 45, '2023-10-23 10:32:58', NULL),
(80, '00076', NULL, 5000, NULL, 0, 2, 1, NULL, 46, '2023-10-23 10:33:52', NULL),
(81, '00076', NULL, 5000, NULL, 0, 2, 1, NULL, 47, '2023-10-23 11:39:32', NULL),
(82, '00137', 'tictac', 2000, 7725, 0, 2, 1, NULL, 1, '2025-02-20 12:04:56', NULL),
(82, '00137', 'tictac', 2000, 505025, 0, 2, 1, NULL, 1, '2025-02-20 13:49:33', NULL),
(83, '00137', 'tictac', 2000, 2225, 0, 2, 1, NULL, 2, '2025-02-20 13:56:52', NULL),
(84, '00138', 'mi nyemek', 18000, 545426, 0, 2, 1, NULL, 3, '2025-02-20 13:58:44', NULL),
(85, '00136', 'mi banglades dobel', 26000, 131324, 0, 2, 1, NULL, 4, '2025-02-20 14:52:24', NULL),
(85, '00132', 'air mineral', 6000, 363620, 0, 2, 1, NULL, 4, '2025-02-20 14:52:24', NULL),
(86, '00137', 'tictac', 2000, 575725, 0, 2, 1, NULL, 5, '2025-02-20 14:54:01', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tb_jurnal`
--

CREATE TABLE `tb_jurnal` (
  `id` int NOT NULL,
  `tgl_trans` datetime DEFAULT NULL,
  `kode` varchar(30) DEFAULT NULL,
  `keterangan` varchar(200) DEFAULT NULL,
  `jumlah` int DEFAULT NULL,
  `debet` int DEFAULT NULL,
  `kredit` int DEFAULT NULL,
  `user_id` int DEFAULT NULL,
  `saldo` int DEFAULT NULL,
  `isLock` int DEFAULT NULL,
  `qty` int DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `bidang_id` int DEFAULT NULL,
  `status_bayar` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `tb_jurnal`
--

INSERT INTO `tb_jurnal` (`id`, `tgl_trans`, `kode`, `keterangan`, `jumlah`, `debet`, `kredit`, `user_id`, `saldo`, `isLock`, `qty`, `created_at`, `updated_at`, `bidang_id`, `status_bayar`) VALUES
(7, '2023-10-19 16:52:56', 'Saldo Awal', 'Saldo Awal', 100000, 100000, 0, 1, 100000, NULL, 1, '2023-10-19 08:56:11', '2023-10-20 08:56:11', NULL, NULL),
(8, '2023-10-19 16:51:40', '00077', 'kopi bali', 5000, 5000, 0, 1, 105000, NULL, 1, '2023-10-19 08:56:11', '2023-10-20 08:56:11', NULL, 1),
(9, '2023-10-19 16:54:49', '00080', 'es Cocolate', 10000, 10000, 0, 1, 115000, NULL, 1, '2023-10-19 08:56:11', '2023-10-20 08:56:11', NULL, 1),
(49, '2023-10-19 16:54:49', 'Saldo Akhir', 'Saldo Akhir', 115000, 115000, 0, 1, 115000, NULL, NULL, '2023-10-20 17:41:28', '2023-10-20 17:41:28', NULL, 1),
(142, '2023-10-20 17:28:01', 'Saldo Awal', 'Saldo Awal', 115000, 115000, 0, 1, 115000, NULL, NULL, '2023-10-20 21:41:14', '2023-10-20 21:41:14', NULL, 1),
(143, '2023-10-20 17:28:01', '00077', 'kopi bali', 5000, 5000, 0, 1, 120000, NULL, 1, '2023-10-20 21:41:14', '2023-10-20 21:41:14', NULL, 1),
(144, '2023-10-20 17:32:19', '00079', 'Millo', 20000, 20000, 0, 1, 140000, NULL, 2, '2023-10-20 21:41:14', '2023-10-20 21:41:14', NULL, 1),
(145, '2023-10-20 17:32:30', '00080', 'es Cocolate', 10000, 10000, 0, 1, 150000, NULL, 1, '2023-10-20 21:41:14', '2023-10-20 21:41:14', NULL, 1),
(146, '2023-10-20 21:28:15', '00062', 'mi goreng', 8000, 8000, 0, 1, 158000, NULL, 1, '2023-10-20 21:41:14', '2023-10-20 21:41:14', NULL, 1),
(147, '2023-10-20 21:28:25', '00078', 'es goodday', 10000, 10000, 0, 1, 168000, NULL, 1, '2023-10-20 21:41:14', '2023-10-20 21:41:14', NULL, 1),
(148, '2023-10-20 21:28:43', '00080', 'es Cocolate', 10000, 10000, 0, 1, 178000, NULL, 1, '2023-10-20 21:41:14', '2023-10-20 21:41:14', NULL, 1),
(149, '2023-10-20 21:29:02', '00078', 'es goodday', 10000, 10000, 0, 1, 188000, NULL, 1, '2023-10-20 21:41:14', '2023-10-20 21:41:14', NULL, 1),
(150, '2023-10-20 21:29:21', '00062', 'mi goreng', 8000, 8000, 0, 1, 196000, NULL, 1, '2023-10-20 21:41:14', '2023-10-20 21:41:14', NULL, 1),
(151, '2023-10-20 21:29:50', '00080', 'es Cocolate', 10000, 10000, 0, 1, 206000, NULL, 1, '2023-10-20 21:41:14', '2023-10-20 21:41:14', NULL, 1),
(152, '2023-10-20 21:30:06', '00097', 'teh tarik', 10000, 10000, 0, 1, 216000, NULL, 1, '2023-10-20 21:41:14', '2023-10-20 21:41:14', NULL, 1),
(153, '2023-10-20 21:30:06', 'Saldo Akhir', 'Saldo Akhir', 216000, 216000, 0, 1, 216000, NULL, NULL, '2023-10-21 10:07:21', '2023-10-21 10:07:21', NULL, 1),
(156, '2023-10-20 21:30:06', 'Saldo Akhir', 'Saldo Akhir', 216000, 216000, 0, 1, 216000, NULL, NULL, '2023-10-21 11:15:07', '2023-10-21 11:15:07', NULL, 1),
(179, '2023-10-20 21:30:06', 'Saldo Akhir', 'Saldo Akhir', 216000, 216000, 0, 1, 216000, NULL, NULL, '2023-10-23 10:29:30', '2023-10-23 10:29:30', NULL, 1),
(180, '2023-10-21 09:49:03', 'Saldo Awal', 'Saldo Awal', 216000, 216000, 0, 1, 216000, NULL, NULL, '2023-10-23 10:29:30', '2023-10-23 10:29:30', NULL, 1),
(181, '2023-10-21 09:49:03', '00076', 'es energen', 5000, 5000, 0, 1, 221000, NULL, 1, '2023-10-23 10:29:30', '2023-10-23 10:29:30', NULL, 1),
(182, '2023-10-21 10:13:04', '00062', 'mi goreng', 8000, 8000, 0, 1, 229000, NULL, 1, '2023-10-23 10:29:30', '2023-10-23 10:29:30', NULL, 1),
(183, '2023-10-21 10:25:42', '00078', 'es goodday', 10000, 10000, 0, 1, 239000, NULL, 1, '2023-10-23 10:29:30', '2023-10-23 10:29:30', NULL, 1),
(184, '2023-10-21 10:25:42', '00062', 'mi goreng', 8000, 8000, 0, 1, 247000, NULL, 1, '2023-10-23 10:29:30', '2023-10-23 10:29:30', NULL, 1),
(185, '2023-10-21 10:26:21', '00078', 'es goodday', 10000, 10000, 0, 1, 257000, NULL, 1, '2023-10-23 10:29:30', '2023-10-23 10:29:30', NULL, 1),
(186, '2023-10-21 10:41:10', '00062', 'mi goreng', 8000, 8000, 0, 1, 265000, NULL, 1, '2023-10-23 10:29:30', '2023-10-23 10:29:30', NULL, 1),
(187, '2023-10-21 10:41:10', '00078', 'es goodday', 10000, 10000, 0, 1, 275000, NULL, 0, '2023-10-23 10:29:30', '2023-10-23 10:29:30', NULL, 1),
(188, '2023-10-21 10:51:54', '00062', 'mi goreng', 8000, 8000, 0, 1, 283000, NULL, 1, '2023-10-23 10:29:30', '2023-10-23 10:29:30', NULL, 1),
(189, '2023-10-21 10:57:31', '00078', 'es goodday', 10000, 10000, 0, 1, 293000, NULL, 1, '2023-10-23 10:29:30', '2023-10-23 10:29:30', NULL, 1),
(190, '2023-10-21 10:57:31', '00062', 'mi goreng', 8000, 8000, 0, 1, 301000, NULL, 1, '2023-10-23 10:29:30', '2023-10-23 10:29:30', NULL, 1),
(191, '2023-10-21 10:58:22', '00078', 'es goodday', 10000, 10000, 0, 1, 311000, NULL, 1, '2023-10-23 10:29:30', '2023-10-23 10:29:30', NULL, 1),
(192, '2023-10-21 10:59:41', '00080', 'es Cocolate', 10000, 10000, 0, 1, 321000, NULL, 1, '2023-10-23 10:29:30', '2023-10-23 10:29:30', NULL, 1),
(193, '2023-10-21 11:01:28', '00078', 'es goodday', 10000, 10000, 0, 1, 331000, NULL, 1, '2023-10-23 10:29:30', '2023-10-23 10:29:30', NULL, 1),
(194, '2023-10-21 11:03:23', '00079', 'Millo', 10000, 10000, 0, 1, 341000, NULL, 1, '2023-10-23 10:29:30', '2023-10-23 10:29:30', NULL, 1),
(195, '2023-10-21 11:04:40', '00062', 'mi goreng', 8000, 8000, 0, 1, 349000, NULL, 1, '2023-10-23 10:29:30', '2023-10-23 10:29:30', NULL, 1),
(196, '2023-10-21 11:05:20', '00062', 'mi goreng', 8000, 8000, 0, 1, 357000, NULL, 1, '2023-10-23 10:29:30', '2023-10-23 10:29:30', NULL, 1),
(197, '2023-10-21 11:10:05', '00062', 'mi goreng', 8000, 8000, 0, 1, 365000, NULL, 1, '2023-10-23 10:29:30', '2023-10-23 10:29:30', NULL, 1),
(198, '2023-10-21 11:10:05', '34', 'es susu putih', 5000, 5000, 0, 1, 370000, NULL, 1, '2023-10-23 10:29:30', '2023-10-23 10:29:30', NULL, 1),
(199, '2023-10-21 11:10:56', '00077', 'kopi bali', 5000, 5000, 0, 1, 375000, NULL, 1, '2023-10-23 10:29:30', '2023-10-23 10:29:30', NULL, 1),
(200, '2023-10-21 11:11:32', '00062', 'mi goreng', 8000, 8000, 0, 1, 383000, NULL, 1, '2023-10-23 10:29:30', '2023-10-23 10:29:30', NULL, 1),
(201, '2023-10-21 11:11:32', '34', 'es susu putih', 5000, 5000, 0, 1, 388000, NULL, 1, '2023-10-23 10:29:30', '2023-10-23 10:29:30', NULL, 1),
(202, '2023-10-21 11:51:21', '00076', 'es energen', 5000, 5000, 0, 1, 393000, NULL, 1, '2023-10-23 10:29:30', '2023-10-23 10:29:30', NULL, 1),
(203, '2023-10-21 13:21:02', '00078', 'es goodday', 10000, 10000, 0, 1, 403000, NULL, 1, '2023-10-23 10:29:30', '2023-10-23 10:29:30', NULL, 1),
(204, '2023-10-21 14:14:01', '00076', 'es energen', 5000, 5000, 0, 1, 408000, NULL, 1, '2023-10-23 10:29:30', '2023-10-23 10:29:30', NULL, 1),
(205, '2023-10-21 14:14:01', 'Saldo Akhir', 'Saldo Akhir', 408000, 408000, 0, 1, 408000, NULL, NULL, '2023-10-23 11:50:07', '2023-10-23 11:50:07', NULL, 1),
(206, '2023-10-23 10:27:25', 'Saldo Awal', 'Saldo Awal', 408000, 408000, 0, 1, 408000, NULL, NULL, '2023-10-23 11:50:07', '2023-10-23 11:50:07', NULL, 1),
(207, '2023-10-23 10:27:25', '00076', 'es energen', 5000, 5000, 0, 1, 413000, NULL, 1, '2023-10-23 11:50:07', '2023-10-23 11:50:07', NULL, 1),
(208, '2023-10-23 10:31:30', '00076', 'es energen', 5000, 5000, 0, 1, 418000, NULL, 1, '2023-10-23 11:50:07', '2023-10-23 11:50:07', NULL, 1),
(209, '2023-10-23 10:32:58', '00078', 'es goodday', 10000, 10000, 0, 1, 428000, NULL, 1, '2023-10-23 11:50:07', '2023-10-23 11:50:07', NULL, 1),
(210, '2023-10-23 10:33:52', '00076', 'es energen', 5000, 5000, 0, 1, 433000, NULL, 1, '2023-10-23 11:50:07', '2023-10-23 11:50:07', NULL, 1),
(211, '2023-10-23 11:46:15', '00004', 'nugget ayam', 5000, 5000, 0, 1, 438000, NULL, 1, '2023-10-23 11:50:07', '2023-10-23 11:50:07', NULL, 1),
(212, '2023-10-23 11:46:15', '00076', 'es energen', 5000, 5000, 0, 1, 443000, NULL, 1, '2023-10-23 11:50:07', '2023-10-23 11:50:07', NULL, 1);

-- --------------------------------------------------------

--
-- Table structure for table `tb_kategori`
--

CREATE TABLE `tb_kategori` (
  `id` int NOT NULL,
  `nama_kategori` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `tb_kategori`
--

INSERT INTO `tb_kategori` (`id`, `nama_kategori`, `created_at`, `updated_at`) VALUES
(11, 'Minuman', '2023-08-05 01:56:28', '2023-08-05 01:56:28'),
(13, 'Makanan', '2023-08-27 07:34:13', '2023-08-27 07:34:13'),
(16, 'Lainnya', '2023-09-17 20:22:22', '2023-09-17 20:22:22'),
(17, 'toping', '2023-09-17 20:41:04', '2023-09-17 20:41:04'),
(18, 'Buah', '2023-10-03 13:24:05', '2023-10-03 13:24:05'),
(19, 'sayur', '2023-10-03 14:15:14', '2023-10-03 14:15:14'),
(20, 'cemilan', '2023-10-06 00:47:58', '2023-10-06 00:47:58');

-- --------------------------------------------------------

--
-- Table structure for table `tb_pembayaran`
--

CREATE TABLE `tb_pembayaran` (
  `id` int NOT NULL,
  `dibayar` int DEFAULT NULL,
  `kembalian` int DEFAULT NULL,
  `total` int DEFAULT NULL,
  `id_transaksi` int DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `tb_pembayaran`
--

INSERT INTO `tb_pembayaran` (`id`, `dibayar`, `kembalian`, `total`, `id_transaksi`, `updated_at`, `created_at`) VALUES
(1, 5000, 0, 5000, 1, '2023-10-15 01:31:28', '2023-10-15 01:31:28'),
(2, 5000, 0, 5000, 2, '2023-10-15 01:32:43', '2023-10-15 01:32:43'),
(3, 5000, 0, 5000, 3, '2023-10-15 01:35:48', '2023-10-15 01:35:48'),
(4, 5000, 0, 5000, 4, '2023-10-15 01:37:21', '2023-10-15 01:37:21'),
(5, 5000, 0, 5000, 5, '2023-10-15 01:38:52', '2023-10-15 01:38:52'),
(6, 5000, 0, 5000, 6, '2023-10-15 01:48:48', '2023-10-15 01:48:48'),
(7, 5000, 0, 5000, 7, '2023-10-15 01:49:50', '2023-10-15 01:49:50'),
(8, 5000, 0, 5000, 8, '2023-10-15 01:57:21', '2023-10-15 01:57:21'),
(9, 5000, 0, 5000, 9, '2023-10-15 02:02:28', '2023-10-15 02:02:28'),
(10, 5000, 0, 5000, 10, '2023-10-15 02:06:26', '2023-10-15 02:06:26'),
(11, 5000, 0, 5000, 11, '2023-10-15 02:12:04', '2023-10-15 02:12:04'),
(12, 5000, 0, 5000, 12, '2023-10-15 02:13:15', '2023-10-15 02:13:15'),
(13, 5000, 0, 5000, 13, '2023-10-15 02:25:09', '2023-10-15 02:25:09'),
(14, 5000, 0, 5000, 14, '2023-10-15 02:26:21', '2023-10-15 02:26:21'),
(15, 18000, 0, 18000, 15, '2023-10-15 02:41:12', '2023-10-15 02:41:12'),
(16, 5000, 0, 5000, 16, '2023-10-15 02:43:08', '2023-10-15 02:43:08'),
(17, 5000, 0, 5000, 17, '2023-10-15 03:45:45', '2023-10-15 03:45:45'),
(18, 5000, 0, 5000, 18, '2023-10-16 01:28:11', '2023-10-16 01:28:11'),
(19, 5000, 0, 5000, 19, '2023-10-16 01:33:45', '2023-10-16 01:33:45'),
(20, 5000, 0, 5000, 20, '2023-10-16 02:04:25', '2023-10-16 02:04:25'),
(21, 5000, 0, 5000, 21, '2023-10-16 02:40:57', '2023-10-16 02:40:57'),
(22, 18000, 0, 18000, 22, '2023-10-16 02:42:34', '2023-10-16 02:42:34'),
(23, 18000, 0, 18000, 23, '2023-10-16 02:45:21', '2023-10-16 02:45:21'),
(24, 6000, 0, 6000, 24, '2023-10-16 02:47:15', '2023-10-16 02:47:15'),
(25, 10000, 0, 10000, 25, '2023-10-16 09:24:34', '2023-10-16 09:24:34'),
(26, 8000, 0, 8000, 26, '2023-10-17 01:33:55', '2023-10-17 01:33:55'),
(27, 5000, 0, 5000, 27, '2023-10-17 01:36:51', '2023-10-17 01:36:51'),
(28, 5000, 0, 5000, 28, '2023-10-17 01:39:20', '2023-10-17 01:39:20'),
(29, 5000, 0, 5000, 29, '2023-10-17 01:41:18', '2023-10-17 01:41:18'),
(30, 5000, 0, 5000, 30, '2023-10-17 01:42:30', '2023-10-17 01:42:30'),
(31, 8000, 0, 8000, 31, '2023-10-17 13:30:34', '2023-10-17 13:30:34'),
(32, 5000, 0, 5000, 32, '2023-10-17 13:30:58', '2023-10-17 13:30:58'),
(33, 5000, 0, 5000, 33, '2023-10-18 02:51:50', '2023-10-18 02:51:50'),
(34, 10000, 0, 10000, 34, '2023-10-18 02:52:56', '2023-10-18 02:52:56'),
(35, 5000, 0, 5000, 35, '2023-10-19 03:11:16', '2023-10-19 03:11:16'),
(36, 10000, 0, 10000, 36, '2023-10-19 03:31:15', '2023-10-19 03:31:15'),
(37, 5000, 0, 5000, 37, '2023-10-19 03:32:57', '2023-10-19 03:32:57'),
(38, 10000, 0, 10000, 38, '2023-10-19 03:35:19', '2023-10-19 03:35:19'),
(39, 5000, 0, 5000, 39, '2023-10-20 08:18:06', '2023-10-20 08:18:06'),
(40, 10000, 0, 10000, 40, '2023-10-20 08:18:19', '2023-10-20 08:18:19'),
(41, 13000, 0, 13000, 41, '2023-10-20 08:23:26', '2023-10-20 08:23:26'),
(42, 5000, 0, 5000, 42, '2023-10-20 08:45:49', '2023-10-20 08:45:49'),
(43, 5000, 0, 5000, 43, '2023-10-20 08:49:35', '2023-10-20 08:49:35'),
(44, 10000, 0, 10000, 44, '2023-10-20 08:51:40', '2023-10-20 08:51:40'),
(45, 5000, 0, 5000, 45, '2023-10-20 08:54:34', '2023-10-20 08:54:34'),
(46, 10000, 0, 10000, 46, '2023-10-20 08:55:01', '2023-10-20 08:55:01'),
(47, 5000, 0, 5000, 47, '2023-10-20 08:56:11', '2023-10-20 08:56:11'),
(48, 10000, 0, 10000, 48, '2023-10-20 08:56:50', '2023-10-20 08:56:50'),
(49, 25000, 0, 25000, 49, '2023-10-20 08:58:20', '2023-10-20 08:58:20'),
(50, 5000, 0, 5000, 50, '2023-10-20 17:28:14', '2023-10-20 17:28:14'),
(51, 30000, 0, 30000, 51, '2023-10-20 17:32:46', '2023-10-20 17:32:46'),
(52, 8000, 0, 8000, 52, '2023-10-20 21:28:25', '2023-10-20 21:28:25'),
(53, 20000, 0, 20000, 53, '2023-10-20 21:28:53', '2023-10-20 21:28:53'),
(54, 10000, 0, 10000, 54, '2023-10-20 21:29:15', '2023-10-20 21:29:15'),
(55, 8000, 0, 8000, 55, '2023-10-20 21:29:42', '2023-10-20 21:29:42'),
(56, 10000, 0, 10000, 56, '2023-10-20 21:30:05', '2023-10-20 21:30:05'),
(57, 10000, 0, 10000, 57, '2023-10-20 21:30:15', '2023-10-20 21:30:15'),
(58, 5000, 0, 5000, 58, '2023-10-21 09:49:28', '2023-10-21 09:49:28'),
(59, 8000, 0, 8000, 60, '2023-10-21 10:25:09', '2023-10-21 10:25:09'),
(60, 18000, 0, 18000, 61, '2023-10-21 10:26:00', '2023-10-21 10:26:00'),
(61, 10000, 0, 10000, 25, '2023-10-21 10:26:26', '2023-10-21 10:26:26'),
(62, 18000, 0, 18000, 63, '2023-10-21 10:42:31', '2023-10-21 10:42:31'),
(63, 8000, 0, 8000, 64, '2023-10-21 10:52:17', '2023-10-21 10:52:17'),
(64, 18000, 0, 18000, 28, '2023-10-21 10:57:36', '2023-10-21 10:57:36'),
(65, 10000, 0, 10000, 66, '2023-10-21 10:58:59', '2023-10-21 10:58:59'),
(66, 10000, 0, 10000, 67, '2023-10-21 11:00:02', '2023-10-21 11:00:02'),
(67, 10000, 0, 10000, 31, '2023-10-21 11:01:33', '2023-10-21 11:01:33'),
(68, 10000, 0, 10000, 69, '2023-10-21 11:03:46', '2023-10-21 11:03:46'),
(69, 8000, 0, 8000, 70, '2023-10-21 11:04:54', '2023-10-21 11:04:54'),
(70, 8000, 0, 8000, 34, '2023-10-21 11:05:25', '2023-10-21 11:05:25'),
(71, 13000, 0, 13000, 72, '2023-10-21 11:10:27', '2023-10-21 11:10:27'),
(72, 5000, 0, 5000, 73, '2023-10-21 11:11:09', '2023-10-21 11:11:09'),
(73, 13000, 0, 13000, 37, '2023-10-21 11:11:36', '2023-10-21 11:11:36'),
(74, 5000, 0, 5000, 74, '2023-10-21 11:51:35', '2023-10-21 11:51:35'),
(75, 10000, 0, 10000, 75, '2023-10-21 13:21:30', '2023-10-21 13:21:30'),
(76, 5000, 0, 5000, 76, '2023-10-21 14:14:29', '2023-10-21 14:14:29'),
(77, 5000, 0, 5000, 77, '2023-10-23 10:29:30', '2023-10-23 10:29:30'),
(78, 5000, 0, 5000, 78, '2023-10-23 10:31:49', '2023-10-23 10:31:49'),
(79, 10000, 0, 10000, 79, '2023-10-23 10:33:13', '2023-10-23 10:33:13'),
(80, 5000, 0, 5000, 80, '2023-10-23 10:35:12', '2023-10-23 10:35:12'),
(81, 5000, 0, 5000, 47, '2023-10-23 11:46:21', '2023-10-23 11:46:21'),
(82, 15000, 1000, 14000, 82, '2025-02-20 05:51:29', '2025-02-20 05:51:29'),
(83, 5000, 3000, 2000, 83, '2025-02-20 05:57:28', '2025-02-20 05:57:28'),
(84, 18000, 0, 18000, 84, '2025-02-20 05:59:16', '2025-02-20 05:59:16'),
(85, 55000, 3000, 52000, 85, '2025-02-20 06:53:57', '2025-02-20 06:53:57'),
(86, 10000, 0, 10000, 5, '2025-02-20 06:59:12', '2025-02-20 06:59:12');

-- --------------------------------------------------------

--
-- Table structure for table `tb_penerimaan`
--

CREATE TABLE `tb_penerimaan` (
  `id` int NOT NULL,
  `nilai` int DEFAULT NULL,
  `keterangan` varchar(500) DEFAULT NULL,
  `status` int DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `tb_penerimaan`
--

INSERT INTO `tb_penerimaan` (`id`, `nilai`, `keterangan`, `status`, `created_at`, `updated_at`) VALUES
(1, 1000000, 'modal awal', NULL, '2023-10-03 14:19:43', '2023-10-03 14:19:43'),
(2, 20000, 'kas', NULL, '2023-10-15 02:53:26', '2023-10-15 02:53:26'),
(3, 50000, 'kas', NULL, '2023-10-15 02:57:47', '2023-10-15 02:57:47'),
(4, 5000, 'kas', NULL, '2023-10-15 03:03:59', '2023-10-15 03:03:59');

-- --------------------------------------------------------

--
-- Table structure for table `tb_pengeluaran`
--

CREATE TABLE `tb_pengeluaran` (
  `id` int NOT NULL,
  `nilai` int DEFAULT NULL,
  `keterangan` varchar(200) DEFAULT NULL,
  `status` int DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `tb_pengeluaran`
--

INSERT INTO `tb_pengeluaran` (`id`, `nilai`, `keterangan`, `status`, `created_at`, `updated_at`) VALUES
(1, 50000, 'kas', NULL, '2023-10-15 02:54:45', '2023-10-15 02:54:45'),
(2, 5000, 'kas', NULL, '2023-10-15 02:59:36', '2023-10-15 02:59:36'),
(3, 5000, 'kas', NULL, '2023-10-15 03:02:16', '2023-10-15 03:02:16'),
(4, 5000, 'hutang', NULL, '2023-10-15 03:10:47', '2023-10-15 03:10:47');

-- --------------------------------------------------------

--
-- Table structure for table `tb_produk`
--

CREATE TABLE `tb_produk` (
  `id` int NOT NULL,
  `kode` varchar(20) DEFAULT NULL,
  `nama_barang` varchar(100) DEFAULT NULL,
  `id_kategori` int DEFAULT NULL,
  `harga_jual` bigint DEFAULT NULL,
  `harga_grosir` int DEFAULT NULL,
  `harga_beli` int DEFAULT NULL,
  `stok` int DEFAULT NULL,
  `satuan` varchar(20) DEFAULT NULL,
  `gambar` varchar(255) DEFAULT NULL,
  `harga_shopee_food` int DEFAULT NULL,
  `harga_go_food` int DEFAULT NULL,
  `gambar_mobile` varchar(200) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `tb_produk`
--

INSERT INTO `tb_produk` (`id`, `kode`, `nama_barang`, `id_kategori`, `harga_jual`, `harga_grosir`, `harga_beli`, `stok`, `satuan`, `gambar`, `harga_shopee_food`, `harga_go_food`, `gambar_mobile`, `created_at`) VALUES
(51, '089686010343', 'sosis', 17, 5000, NULL, 2000, -4, NULL, NULL, NULL, NULL, NULL, '2023-09-22 21:25:00'),
(52, '00003', 'teh', 11, 5000, NULL, 2000, 64, NULL, NULL, NULL, NULL, NULL, '2023-09-22 22:23:00'),
(53, '00004', 'nugget ayam', 13, 5000, NULL, 2000, 72, NULL, NULL, NULL, NULL, NULL, '2023-09-22 21:25:00'),
(54, '00005', 'telur', 17, 5000, NULL, 2000, 76, NULL, NULL, NULL, NULL, NULL, '2023-10-06 08:35:00'),
(56, '00066', 'Mie Bangladesh', 13, 18000, NULL, 8750, 48, NULL, NULL, NULL, NULL, NULL, '2023-09-22 22:22:00'),
(67, '00057', 'Mie Nyemek', 13, 18000, NULL, 8750, 42, NULL, NULL, NULL, NULL, NULL, '2023-09-22 22:22:00'),
(71, '00062', 'mi goreng', 13, 8000, NULL, 2750, 59, NULL, NULL, NULL, NULL, NULL, '2023-10-09 14:26:00'),
(73, '00072', 'Kornet', 17, 6000, NULL, 3000, 78, NULL, NULL, NULL, NULL, NULL, '2023-09-22 21:23:00'),
(74, '00073', 'bakso', 17, 5000, NULL, 2000, 97, NULL, NULL, NULL, NULL, NULL, '2023-09-22 21:26:00'),
(75, '00074', 'keju', 17, 4000, NULL, 2000, 100, NULL, NULL, NULL, NULL, NULL, '2023-09-22 21:26:00'),
(76, '00076', 'es energen', 11, 5000, NULL, 2000, 36, NULL, NULL, NULL, NULL, NULL, '2023-10-09 14:13:00'),
(77, '00077', 'kopi bali', 11, 5000, NULL, 3000, 37, NULL, NULL, NULL, NULL, NULL, '2023-10-09 14:11:00'),
(78, '00078', 'es goodday', 11, 10000, NULL, 2000, 84, NULL, NULL, NULL, NULL, NULL, '2023-10-09 14:10:00'),
(79, '00079', 'Millo', 11, 10000, NULL, 3000, 81, NULL, NULL, NULL, NULL, NULL, '2023-10-09 14:20:00'),
(80, '00080', 'es Cocolate', 11, 10000, NULL, 2000, 78, NULL, NULL, NULL, NULL, NULL, '2023-10-09 14:08:00'),
(81, '00081', 'hot Beng beng', 11, 8000, NULL, 3000, 88, NULL, NULL, NULL, NULL, NULL, '2023-10-09 14:19:00'),
(82, '00017', 'ayam', 13, 3000, NULL, 1000, 11, NULL, NULL, NULL, NULL, NULL, '2023-09-23 02:37:00'),
(83, '4', 'mi ayam bawang', 13, 8000, NULL, 2650, 61, NULL, NULL, NULL, NULL, NULL, '2023-10-07 00:23:00'),
(85, '00087', 'pop ice strawberry', 11, 8000, NULL, 1150, 49, NULL, NULL, NULL, NULL, NULL, '2023-09-29 15:53:00'),
(86, '00088', 'pop ice coklat', 11, 8000, NULL, 1150, 29, NULL, NULL, NULL, NULL, NULL, '2023-09-29 15:53:00'),
(87, '00089', 'pop ice vanilla latte', 11, 8000, NULL, 1150, 10, NULL, NULL, NULL, NULL, NULL, '2023-09-29 02:02:00'),
(88, '27', 'milky orange', 11, 5000, NULL, 1230, 50, NULL, NULL, NULL, NULL, NULL, '2023-09-29 15:52:00'),
(89, '00091', 'jeruk peras', 11, 5000, NULL, 1230, 46, NULL, NULL, NULL, NULL, NULL, '2023-09-29 02:05:00'),
(90, '34', 'es susu putih', 11, 5000, NULL, 1300, 91, NULL, NULL, NULL, NULL, NULL, '2023-10-09 14:23:00'),
(91, '12', 'ABC item', 11, 5000, NULL, 520, 32, NULL, NULL, NULL, NULL, NULL, '2023-09-29 15:51:00'),
(92, '00094', 'nutrisari sirsak', 11, 5000, NULL, 1230, 10, NULL, NULL, NULL, NULL, NULL, '2023-09-29 02:20:00'),
(93, '22', 'Energen vanilla', 11, 5000, NULL, 1800, 28, NULL, NULL, NULL, NULL, NULL, '2023-09-29 15:50:00'),
(94, '18', 'matcha', 11, 10, NULL, 1800, 29, NULL, NULL, NULL, NULL, NULL, '2023-09-29 15:50:00'),
(95, '00097', 'teh tarik', 11, 10000, NULL, 2050, 37, NULL, NULL, NULL, NULL, NULL, '2023-10-09 14:14:00'),
(96, '00098', 'white coffe', 11, 5000, NULL, 1250, 99, NULL, NULL, NULL, NULL, NULL, '2023-10-09 14:22:00'),
(97, '00099', 'sweet guava', 11, 5000, NULL, 1230, 10, NULL, NULL, NULL, NULL, NULL, '2023-09-29 02:31:00'),
(98, '00100', 'nutrisari cincau', 11, 5000, NULL, 1230, 18, NULL, NULL, NULL, NULL, NULL, '2023-09-29 15:47:00'),
(99, '00101', 'lemon tea', 11, 5000, NULL, 1230, 45, NULL, NULL, NULL, NULL, NULL, '2023-09-29 15:46:00'),
(100, '00102', 'jeruk nipis', 11, 5000, NULL, 1230, 20, NULL, NULL, NULL, NULL, NULL, '2023-09-29 15:45:00'),
(101, '00103', 'extrajoss', 11, 5000, NULL, 1340, 90, NULL, NULL, NULL, NULL, NULL, '2023-09-29 15:45:00'),
(102, '33', 'kukubima', 11, 7000, NULL, 100, 23, NULL, NULL, NULL, NULL, NULL, '2023-10-03 22:21:00'),
(103, '-1', 'josua', 11, 7000, NULL, 2000, 69, NULL, NULL, NULL, NULL, NULL, '2023-10-06 00:55:00'),
(104, '00104', 'es teh', 11, 5000, NULL, 2000, 77, NULL, NULL, NULL, NULL, NULL, '2023-10-06 00:55:00'),
(105, '00105', 'teh anget', 11, 5000, NULL, 2000, 100, NULL, NULL, NULL, NULL, NULL, '2023-10-06 00:55:00'),
(106, '00106', 'teh panas', 11, 5000, NULL, 2000, 98, NULL, NULL, NULL, NULL, NULL, '2023-10-06 00:56:00'),
(107, '00107', 'kapal api', 11, 5000, NULL, 2000, 100, NULL, NULL, NULL, NULL, NULL, '2023-10-06 08:32:00'),
(108, '00108', 'usus', 20, 3000, NULL, 1000, 93, NULL, NULL, NULL, NULL, NULL, '2023-10-06 08:48:00'),
(109, '00109', 'kerupuk', 20, 3000, NULL, 1000, 96, NULL, NULL, NULL, NULL, NULL, '2023-10-06 08:48:00'),
(110, '00110', 'keripik balado', 20, 3000, NULL, 1000, 93, NULL, NULL, NULL, NULL, NULL, '2023-10-06 08:48:00'),
(111, '00111', 'mineral', 11, 6000, NULL, 2000, 97, NULL, NULL, NULL, NULL, NULL, '2023-10-06 08:47:00'),
(112, '00112', 'kukubima susu', 11, 8000, NULL, 2000, 100, NULL, NULL, NULL, NULL, NULL, '2023-10-06 08:50:00'),
(113, '00113', 'mi telor', 13, 13000, NULL, 2000, 99, NULL, NULL, NULL, NULL, NULL, '2023-10-06 09:46:00'),
(114, '00114', 'mi kornet', 13, 14000, NULL, 2000, 100, NULL, NULL, NULL, NULL, NULL, '2023-10-06 09:47:00'),
(115, '00115', 'mi bakso', 13, 13000, NULL, 1000, 91, NULL, NULL, NULL, NULL, NULL, '2023-10-06 09:47:00'),
(116, '00116', 'mi naget', 13, 13000, NULL, 2000, 100, NULL, NULL, NULL, NULL, NULL, '2023-10-06 09:47:00'),
(117, '00117', 'mi keju', 13, 13000, NULL, 2000, 100, NULL, NULL, NULL, NULL, NULL, '2023-10-06 09:48:00'),
(118, '00118', 'lumring', 20, 5000, NULL, 2000, 98, NULL, NULL, NULL, NULL, NULL, '2023-10-07 02:05:00'),
(119, '00119', 'mi kari ayam', 13, 8000, NULL, 2000, 88, NULL, NULL, NULL, NULL, NULL, '2023-10-07 02:05:00'),
(120, '00120', 'naget', 17, 5000, NULL, 2000, 98, NULL, NULL, NULL, NULL, NULL, '2023-10-07 02:06:00'),
(121, '00121', 'telor merica', 13, 6000, NULL, 2000, 96, NULL, NULL, NULL, NULL, NULL, '2023-10-07 02:07:00'),
(122, '00122', 'nasi', 13, 5000, NULL, 2000, 98, NULL, NULL, NULL, NULL, NULL, '2023-10-07 02:11:00'),
(123, '00123', 'hot cocolatos', 11, 8000, NULL, 2000, 100, NULL, NULL, NULL, NULL, NULL, '2023-10-09 14:09:00'),
(124, '00124', 'hot goodday capucino', 11, 7000, NULL, 2000, 99, NULL, NULL, NULL, NULL, NULL, '2023-10-09 14:10:00'),
(125, '00125', 'es energen', 11, 7000, NULL, 2000, 100, NULL, NULL, NULL, NULL, NULL, '2023-10-09 14:16:00'),
(126, '00126', 'es bengbeng', 11, 10000, NULL, 2000, 100, NULL, NULL, NULL, NULL, NULL, '2023-10-09 14:20:00'),
(127, '00127', 'hot milo', 11, 8000, NULL, 2000, 100, NULL, NULL, NULL, NULL, NULL, '2023-10-09 14:21:00'),
(128, '00128', 'es white coffe', 11, 7000, NULL, 2000, 100, NULL, NULL, NULL, NULL, NULL, '2023-10-09 14:22:00'),
(129, '00129', 'hot susu', 11, 5000, NULL, 2000, 100, NULL, NULL, NULL, NULL, NULL, '2023-10-09 14:24:00'),
(130, '00130', 'mi goreng dobel', 13, 16000, NULL, 2000, 96, NULL, NULL, NULL, NULL, NULL, '2023-10-09 14:27:00'),
(131, '00131', 'mie aceh', 13, 8000, NULL, 2750, 94, NULL, NULL, NULL, NULL, NULL, '2023-10-09 15:10:00'),
(132, '00132', 'air mineral', 11, 6000, NULL, 2083, 48, NULL, NULL, NULL, NULL, NULL, '2023-10-09 15:15:00'),
(133, '00133', 'tictac', 20, 2000, NULL, 920, 42, NULL, NULL, NULL, NULL, NULL, '2023-10-09 16:11:00'),
(134, '00134', 'nutrisari', 11, 5000, NULL, 2000, 86, NULL, NULL, NULL, NULL, NULL, '2023-10-09 20:02:00'),
(135, '00135', 'mi nyemek dobel', 13, 26000, NULL, 2000, 100, NULL, NULL, NULL, NULL, NULL, '2023-10-09 23:53:00'),
(136, '00136', 'mi banglades dobel', 13, 26000, NULL, 2000, 96, NULL, NULL, NULL, NULL, NULL, '2023-10-09 23:54:00'),
(137, '00137', 'tictac', 20, 2000, NULL, 1000, 97, NULL, NULL, NULL, NULL, NULL, '2023-10-09 23:54:00'),
(138, '00138', 'mi nyemek', 13, 18000, NULL, 2000, 97, NULL, NULL, NULL, NULL, NULL, '2023-10-09 23:55:00');

-- --------------------------------------------------------

--
-- Table structure for table `tb_sub_detail_transaksi_pembelian`
--

CREATE TABLE `tb_sub_detail_transaksi_pembelian` (
  `id_sub_transaksi` int DEFAULT NULL,
  `id_transaksi` int DEFAULT NULL,
  `id_transaksi_mobile` int DEFAULT NULL,
  `id_barang` int DEFAULT NULL,
  `harga` int DEFAULT NULL,
  `diskon` int DEFAULT NULL,
  `status` int DEFAULT NULL,
  `qty` int DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `is_sync` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `tb_sub_detail_transaksi_pembelian`
--

INSERT INTO `tb_sub_detail_transaksi_pembelian` (`id_sub_transaksi`, `id_transaksi`, `id_transaksi_mobile`, `id_barang`, `harga`, `diskon`, `status`, `qty`, `created_at`, `is_sync`) VALUES
(131324, 85, 4, 98, 5000, NULL, 2, 1, '2025-02-20 06:53:15', NULL),
(131324, 85, 4, 124, 7000, NULL, 2, 1, '2025-02-20 06:53:15', NULL),
(363620, 85, 4, 62, 8000, NULL, 2, 1, '2025-02-20 06:53:37', NULL),
(575725, 86, 5, 62, 8000, NULL, 2, 1, '2025-02-20 06:55:57', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tb_sync`
--

CREATE TABLE `tb_sync` (
  `id` int NOT NULL,
  `user_id` int DEFAULT NULL,
  `name` varchar(50) DEFAULT NULL,
  `email` varchar(50) DEFAULT NULL,
  `gender` varchar(20) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `tb_sync`
--

INSERT INTO `tb_sync` (`id`, `user_id`, `name`, `email`, `gender`, `created_at`, `updated_at`) VALUES
(7, 1, 'fitra@mbc.com', 'fitra@gmail.com', 'male', '2023-04-03 02:34:49', '2023-04-03 02:34:49'),
(8, 1, 'yoga', 'yoga@gmail.com', 'male', '2023-04-03 02:34:49', '2023-04-03 02:34:49');

-- --------------------------------------------------------

--
-- Table structure for table `tb_transaksi`
--

CREATE TABLE `tb_transaksi` (
  `id` int NOT NULL,
  `tgl_trans` datetime DEFAULT NULL,
  `kode` varchar(30) DEFAULT NULL,
  `keterangan` varchar(200) DEFAULT NULL,
  `jumlah` int DEFAULT NULL,
  `debet` int DEFAULT NULL,
  `kredit` int DEFAULT NULL,
  `user_id` int DEFAULT NULL,
  `saldo` int DEFAULT NULL,
  `isLock` int DEFAULT NULL,
  `qty` int DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `bidang_id` int DEFAULT NULL,
  `status_bayar` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `tb_transaksi`
--

INSERT INTO `tb_transaksi` (`id`, `tgl_trans`, `kode`, `keterangan`, `jumlah`, `debet`, `kredit`, `user_id`, `saldo`, `isLock`, `qty`, `created_at`, `updated_at`, `bidang_id`, `status_bayar`) VALUES
(1, '2023-10-19 16:52:56', 'Saldo Awal', 'Saldo Awal', 100000, 100000, NULL, 1, 100000, 1, 1, '2023-10-19 17:27:25', '2023-10-20 08:56:11', NULL, 1),
(2, '2023-10-19 16:51:40', '00077', 'kopi bali', 5000, 5000, 0, 1, 105000, 1, 1, '2023-10-19 08:54:34', '2023-10-20 08:56:11', NULL, 1),
(3, '2023-10-19 16:54:49', '00080', 'es Cocolate', 10000, 10000, 0, 1, 115000, 1, 1, '2023-10-19 08:55:01', '2023-10-20 08:56:11', NULL, 1),
(10, '2023-10-19 16:54:49', 'Saldo Akhir', 'Saldo Akhir', 115000, 0, 0, 1, 115000, 1, NULL, '2023-10-20 17:28:14', '2023-10-20 17:28:14', NULL, 1),
(11, '2023-10-20 17:28:01', 'Saldo Awal', 'Saldo Awal', 115000, 0, 0, 1, 115000, 1, NULL, '2023-10-20 17:28:14', '2023-10-20 17:41:29', NULL, 1),
(12, '2023-10-20 17:28:01', '00077', 'kopi bali', 5000, 5000, 0, 1, 120000, 1, 1, '2023-10-20 17:28:15', '2023-10-20 17:41:29', NULL, 1),
(13, '2023-10-20 17:32:19', '00079', 'Millo', 20000, 20000, 0, 1, 140000, 1, 2, '2023-10-20 17:32:46', '2023-10-20 17:41:29', NULL, 1),
(14, '2023-10-20 17:32:30', '00080', 'es Cocolate', 10000, 10000, 0, 1, 150000, 1, 1, '2023-10-20 17:32:46', '2023-10-20 17:41:29', NULL, 1),
(15, '2023-10-20 21:28:15', '00062', 'mi goreng', 8000, 8000, 0, 1, 158000, 1, 1, '2023-10-20 21:28:25', '2023-10-20 21:41:12', NULL, 1),
(16, '2023-10-20 21:28:25', '00078', 'es goodday', 10000, 10000, 0, 1, 168000, 1, 1, '2023-10-20 21:28:53', '2023-10-20 21:41:12', NULL, 1),
(17, '2023-10-20 21:28:43', '00080', 'es Cocolate', 10000, 10000, 0, 1, 178000, 1, 1, '2023-10-20 21:28:53', '2023-10-20 21:41:13', NULL, 1),
(18, '2023-10-20 21:29:02', '00078', 'es goodday', 10000, 10000, 0, 1, 188000, 1, 1, '2023-10-20 21:29:15', '2023-10-20 21:41:13', NULL, 1),
(19, '2023-10-20 21:29:21', '00062', 'mi goreng', 8000, 8000, 0, 1, 196000, 1, 1, '2023-10-20 21:29:42', '2023-10-20 21:41:13', NULL, 1),
(20, '2023-10-20 21:29:50', '00080', 'es Cocolate', 10000, 10000, 0, 1, 206000, 1, 1, '2023-10-20 21:30:06', '2023-10-20 21:41:14', NULL, 1),
(21, '2023-10-20 21:30:06', '00097', 'teh tarik', 10000, 10000, 0, 1, 216000, 1, 1, '2023-10-20 21:30:15', '2023-10-20 21:41:14', NULL, 1),
(22, '2023-10-20 21:30:06', 'Saldo Akhir', 'Saldo Akhir', 216000, 0, 0, 1, 216000, 1, NULL, '2023-10-21 09:49:28', '2023-10-21 09:49:28', NULL, 1),
(23, '2023-10-21 09:49:03', 'Saldo Awal', 'Saldo Awal', 216000, 0, 0, 1, 216000, 1, NULL, '2023-10-21 09:49:28', '2023-10-21 10:07:21', NULL, 1),
(24, '2023-10-21 09:49:03', '00076', 'es energen', 5000, 5000, 0, 1, 221000, 1, 1, '2023-10-21 09:49:28', '2023-10-21 10:07:21', NULL, 1),
(25, '2023-10-21 10:13:04', '00062', 'mi goreng', 8000, 8000, 0, 1, 229000, 1, 1, '2023-10-21 10:25:09', '2023-10-21 11:15:07', NULL, 1),
(27, '2023-10-21 10:25:42', '00078', 'es goodday', 10000, 10000, 0, 1, 239000, 1, 1, '2023-10-21 10:26:01', '2023-10-21 11:15:07', NULL, 1),
(28, '2023-10-21 10:25:42', '00062', 'mi goreng', 8000, 8000, 0, 1, 247000, 1, 1, '2023-10-21 10:26:01', '2023-10-21 11:15:07', NULL, 1),
(30, '2023-10-21 10:26:21', '00078', 'es goodday', 10000, 10000, 0, 1, 257000, 1, 1, '2023-10-21 10:26:26', '2023-10-21 11:15:07', NULL, 1),
(31, '2023-10-21 10:41:10', '00062', 'mi goreng', 8000, 8000, 0, 1, 265000, 1, 1, '2023-10-21 10:42:31', '2023-10-21 11:15:07', NULL, 1),
(32, '2023-10-21 10:41:10', '00078', 'es goodday', 10000, 10000, 0, 1, 275000, 1, 0, '2023-10-21 10:42:31', '2023-10-21 11:15:07', NULL, 1),
(33, '2023-10-21 10:51:54', '00062', 'mi goreng', 8000, 8000, 0, 1, 283000, 1, 1, '2023-10-21 10:52:17', '2023-10-21 11:15:07', NULL, 1),
(35, '2023-10-21 10:57:31', '00078', 'es goodday', 10000, 10000, 0, 1, 293000, 1, 1, '2023-10-21 10:57:36', '2023-10-21 11:15:07', NULL, 1),
(36, '2023-10-21 10:57:31', '00062', 'mi goreng', 8000, 8000, 0, 1, 301000, 1, 1, '2023-10-21 10:57:37', '2023-10-21 11:15:07', NULL, 1),
(37, '2023-10-21 10:58:22', '00078', 'es goodday', 10000, 10000, 0, 1, 311000, 1, 1, '2023-10-21 10:58:59', '2023-10-21 11:15:07', NULL, 1),
(38, '2023-10-21 10:59:41', '00080', 'es Cocolate', 10000, 10000, 0, 1, 321000, 1, 1, '2023-10-21 11:00:02', '2023-10-21 11:15:07', NULL, 1),
(39, '2023-10-21 11:01:28', '00078', 'es goodday', 10000, 10000, 0, 1, 331000, 1, 1, '2023-10-21 11:01:33', '2023-10-21 11:15:07', NULL, 1),
(41, '2023-10-21 11:03:23', '00079', 'Millo', 10000, 10000, 0, 1, 341000, 1, 1, '2023-10-21 11:03:46', '2023-10-21 11:15:07', NULL, 1),
(42, '2023-10-21 11:04:40', '00062', 'mi goreng', 8000, 8000, 0, 1, 349000, 1, 1, '2023-10-21 11:04:54', '2023-10-21 11:15:07', NULL, 1),
(43, '2023-10-21 11:05:20', '00062', 'mi goreng', 8000, 8000, 0, 1, 357000, 1, 1, '2023-10-21 11:05:25', '2023-10-21 11:15:07', NULL, 1),
(44, '2023-10-21 11:10:05', '00062', 'mi goreng', 8000, 8000, 0, 1, 365000, 1, 1, '2023-10-21 11:10:27', '2023-10-21 11:15:07', NULL, 1),
(45, '2023-10-21 11:10:05', '34', 'es susu putih', 5000, 5000, 0, 1, 370000, 1, 1, '2023-10-21 11:10:27', '2023-10-21 11:15:07', NULL, 1),
(46, '2023-10-21 11:10:56', '00077', 'kopi bali', 5000, 5000, 0, 1, 375000, 1, 1, '2023-10-21 11:11:09', '2023-10-21 11:15:07', NULL, 1),
(47, '2023-10-21 11:11:32', '00062', 'mi goreng', 8000, 8000, 0, 1, 383000, 1, 1, '2023-10-21 11:11:36', '2023-10-21 11:15:07', NULL, 1),
(48, '2023-10-21 11:11:32', '34', 'es susu putih', 5000, 5000, 0, 1, 388000, 1, 1, '2023-10-21 11:11:36', '2023-10-21 11:15:07', NULL, 1),
(49, '2023-10-21 11:51:21', '00076', 'es energen', 5000, 5000, 0, 1, 393000, 1, 1, '2023-10-21 11:51:35', '2023-10-23 10:29:30', NULL, 1),
(50, '2023-10-21 13:21:02', '00078', 'es goodday', 10000, 10000, 0, 1, 403000, 1, 1, '2023-10-21 13:21:30', '2023-10-23 10:29:30', NULL, 1),
(51, '2023-10-21 14:14:01', '00076', 'es energen', 5000, 5000, 0, 1, 408000, 1, 1, '2023-10-21 14:14:29', '2023-10-23 10:29:30', NULL, 1),
(52, '2023-10-21 14:14:01', 'Saldo Akhir', 'Saldo Akhir', 408000, 0, 0, 1, 408000, 1, NULL, '2023-10-23 10:29:30', '2023-10-23 10:29:30', NULL, 1),
(53, '2023-10-23 10:27:25', 'Saldo Awal', 'Saldo Awal', 408000, 0, 0, 1, 408000, 1, NULL, '2023-10-23 10:29:30', '2023-10-23 11:50:07', NULL, 1),
(54, '2023-10-23 10:27:25', '00076', 'es energen', 5000, 5000, 0, 1, 413000, 1, 1, '2023-10-23 10:29:30', '2023-10-23 11:50:07', NULL, 1),
(55, '2023-10-23 10:31:30', '00076', 'es energen', 5000, 5000, 0, 1, 418000, 1, 1, '2023-10-23 10:31:49', '2023-10-23 11:50:07', NULL, 1),
(56, '2023-10-23 10:32:58', '00078', 'es goodday', 10000, 10000, 0, 1, 428000, 1, 1, '2023-10-23 10:33:14', '2023-10-23 11:50:07', NULL, 1),
(57, '2023-10-23 10:33:52', '00076', 'es energen', 5000, 5000, 0, 1, 433000, 1, 1, '2023-10-23 10:35:13', '2023-10-23 11:50:07', NULL, 1),
(58, '2023-10-23 11:46:15', '00004', 'nugget ayam', 5000, 5000, 0, 1, 438000, 1, 1, '2023-10-23 11:46:21', '2023-10-23 11:50:07', NULL, 1),
(59, '2023-10-23 11:46:15', '00076', 'es energen', 5000, 5000, 0, 1, 443000, 1, 1, '2023-10-23 11:46:21', '2023-10-23 11:50:07', NULL, 1);

-- --------------------------------------------------------

--
-- Table structure for table `tb_transaksi_pembelian`
--

CREATE TABLE `tb_transaksi_pembelian` (
  `id` int NOT NULL,
  `keterangan` varchar(100) DEFAULT NULL,
  `total` int DEFAULT NULL,
  `id_pembeli` int DEFAULT NULL,
  `status_bayar` int DEFAULT NULL COMMENT '1:tunai, 2: e-wallet',
  `updated_at` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `tb_transaksi_pembelian`
--

INSERT INTO `tb_transaksi_pembelian` (`id`, `keterangan`, `total`, `id_pembeli`, `status_bayar`, `updated_at`, `created_at`) VALUES
(1, NULL, 5000, 1, 1, NULL, '2023-10-15 09:31:22'),
(2, NULL, 5000, 1, 1, NULL, '2023-10-15 09:32:38'),
(3, NULL, 5000, 1, 1, NULL, '2023-10-15 09:35:41'),
(4, NULL, 5000, 1, 1, NULL, '2023-10-15 09:37:15'),
(5, NULL, 5000, 1, 1, NULL, '2023-10-15 09:38:47'),
(6, NULL, 5000, 1, 1, NULL, '2023-10-15 09:48:42'),
(7, NULL, 5000, 1, 1, NULL, '2023-10-15 09:49:43'),
(8, NULL, 5000, 1, 1, NULL, '2023-10-15 09:57:15'),
(9, NULL, 5000, 1, 1, NULL, '2023-10-15 10:02:23'),
(10, NULL, 5000, 1, 1, NULL, '2023-10-15 10:06:21'),
(11, NULL, 5000, 1, 1, NULL, '2023-10-15 10:11:58'),
(12, NULL, 5000, 1, 1, NULL, '2023-10-15 10:13:10'),
(13, NULL, 5000, 1, 1, NULL, '2023-10-15 10:25:04'),
(14, NULL, 5000, 1, 1, NULL, '2023-10-15 10:26:15'),
(15, NULL, 18000, 1, 1, NULL, '2023-10-15 10:41:06'),
(16, NULL, 5000, 1, 1, NULL, '2023-10-15 10:43:03'),
(17, NULL, 5000, 1, 1, NULL, '2023-10-15 11:45:42'),
(18, NULL, 5000, 1, 1, NULL, '2023-10-16 09:27:44'),
(19, NULL, 5000, 1, 1, NULL, '2023-10-16 09:33:39'),
(20, NULL, 5000, 1, 1, NULL, '2023-10-16 10:04:18'),
(21, NULL, 5000, 1, 1, NULL, '2023-10-16 10:40:46'),
(22, NULL, 18000, 1, 1, NULL, '2023-10-16 10:42:25'),
(23, NULL, 18000, 1, 1, NULL, '2023-10-16 10:45:15'),
(24, NULL, 6000, 1, 1, NULL, '2023-10-16 10:47:08'),
(25, NULL, 10000, 1, 1, NULL, '2023-10-16 17:24:28'),
(26, NULL, 8000, 1, 1, NULL, '2023-10-17 09:33:49'),
(27, NULL, 5000, 1, 1, NULL, '2023-10-17 09:36:46'),
(28, NULL, 5000, 1, 1, NULL, '2023-10-17 09:39:16'),
(29, NULL, 5000, 1, 1, NULL, '2023-10-17 09:41:13'),
(30, NULL, 5000, 1, 1, NULL, '2023-10-17 09:42:26'),
(31, NULL, 8000, 1, 1, NULL, '2023-10-17 21:30:26'),
(32, NULL, 5000, 1, 1, NULL, '2023-10-17 21:30:54'),
(33, NULL, 5000, 1, 1, NULL, '2023-10-18 10:51:30'),
(34, NULL, 10000, 1, 1, NULL, '2023-10-18 10:52:50'),
(35, NULL, 5000, 1, 1, NULL, '2023-10-19 11:11:10'),
(36, NULL, 10000, 1, 1, NULL, '2023-10-19 11:31:06'),
(37, NULL, 5000, 1, 1, NULL, '2023-10-19 11:32:52'),
(38, NULL, 10000, 1, 1, NULL, '2023-10-19 11:35:14'),
(39, NULL, 5000, 1, 1, NULL, '2023-10-20 16:17:57'),
(40, NULL, 10000, 1, 1, NULL, '2023-10-20 16:18:11'),
(41, NULL, 13000, 1, 1, NULL, '2023-10-20 16:23:20'),
(42, NULL, 5000, 1, 1, NULL, '2023-10-20 16:45:43'),
(43, NULL, 5000, 1, 1, NULL, '2023-10-20 16:49:30'),
(44, NULL, 10000, 1, 1, NULL, '2023-10-20 16:51:35'),
(45, NULL, 5000, 1, 1, NULL, '2023-10-20 16:54:27'),
(46, NULL, 10000, 1, 1, NULL, '2023-10-20 16:54:56'),
(47, NULL, 5000, 1, 1, NULL, '2023-10-20 16:56:07'),
(48, NULL, 10000, 1, 1, NULL, '2023-10-20 16:56:46'),
(49, NULL, 25000, 1, 1, NULL, '2023-10-20 16:58:12'),
(50, NULL, 5000, 1, 1, NULL, '2023-10-20 17:28:09'),
(51, NULL, 30000, 1, 1, NULL, '2023-10-20 17:32:36'),
(52, NULL, 8000, 1, 1, NULL, '2023-10-20 21:28:22'),
(53, NULL, 20000, 1, 1, NULL, '2023-10-20 21:28:50'),
(54, NULL, 10000, 1, 1, NULL, '2023-10-20 21:29:12'),
(55, NULL, 8000, 1, 1, NULL, '2023-10-20 21:29:39'),
(56, NULL, 10000, 1, 1, NULL, '2023-10-20 21:30:02'),
(57, NULL, 10000, 1, 1, NULL, '2023-10-20 21:30:12'),
(58, NULL, 5000, 1, 1, NULL, '2023-10-21 09:49:17'),
(59, NULL, 36000, 1, NULL, NULL, '2023-10-21 10:12:49'),
(60, NULL, 8000, 1, 1, NULL, '2023-10-21 10:25:01'),
(61, NULL, 18000, 1, 1, NULL, '2023-10-21 10:25:55'),
(62, NULL, 26000, 1, NULL, NULL, '2023-10-21 10:40:50'),
(63, NULL, 18000, 1, 1, NULL, '2023-10-21 10:42:19'),
(64, NULL, 8000, 1, 1, NULL, '2023-10-21 10:52:12'),
(65, NULL, 30000, 1, NULL, NULL, '2023-10-21 10:58:05'),
(66, NULL, 10000, 1, 1, NULL, '2023-10-21 10:58:52'),
(67, NULL, 10000, 1, 1, NULL, '2023-10-21 10:59:58'),
(68, NULL, 26000, 1, NULL, NULL, '2023-10-21 11:03:10'),
(69, NULL, 10000, 1, 1, NULL, '2023-10-21 11:03:42'),
(70, NULL, 8000, 1, 1, NULL, '2023-10-21 11:04:49'),
(71, NULL, 31000, 1, NULL, NULL, '2023-10-21 11:09:33'),
(72, NULL, 13000, 1, 1, NULL, '2023-10-21 11:10:23'),
(73, NULL, 5000, 1, 1, NULL, '2023-10-21 11:11:05'),
(74, NULL, 5000, 1, 1, NULL, '2023-10-21 11:51:30'),
(75, NULL, 10000, 1, 1, NULL, '2023-10-21 13:21:24'),
(76, NULL, 5000, 1, 1, NULL, '2023-10-21 14:14:15'),
(77, NULL, 5000, 1, 1, NULL, '2023-10-23 10:29:18'),
(78, NULL, 5000, 1, 1, NULL, '2023-10-23 10:31:43'),
(79, NULL, 10000, 1, 1, NULL, '2023-10-23 10:33:09'),
(80, NULL, 5000, 1, 1, NULL, '2023-10-23 10:35:06'),
(81, NULL, 5000, 1, NULL, NULL, '2023-10-23 11:39:50'),
(82, NULL, 14000, 1, 1, NULL, '2025-02-20 13:51:00'),
(83, NULL, 2000, 1, 1, NULL, '2025-02-20 13:57:05'),
(84, NULL, 18000, 1, 1, NULL, '2025-02-20 13:58:57'),
(85, NULL, 52000, 1, 1, NULL, '2025-02-20 14:53:40'),
(86, NULL, 10000, 1, 1, NULL, '2025-02-20 14:56:04');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `level` int DEFAULT NULL COMMENT '1=admin,2=kasir',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `level`, `created_at`, `updated_at`) VALUES
(1, 'Fitra', 'fitra@mbc.com', '2022-08-12 23:52:17', '$2y$10$pHiQNRL6ZGglwtIPSeU8qen.fejCvr/ysYLZLeK/hSpow/HY1uIZa', NULL, 1, '2022-08-12 23:52:17', '2022-08-12 23:52:17'),
(2, 'abi', 'abi@gmail.com', NULL, '$2y$10$nFyTi1uchREKkmooONosFOhx0t5kBaTVWu2Ot5yOzE3V8PMCbHVKK', NULL, 1, '2023-09-23 18:08:56', '2023-09-23 18:08:56'),
(3, 'kasir 1', 'kasir1@gmail.com', NULL, '$2y$10$K1PfCymirWFNP.KeDxGgvubYxgew8Y6kqZmmPJ8Nu/x.1n7hTKwIy', NULL, 2, '2023-09-23 20:58:33', '2023-09-23 20:58:33'),
(4, 'kasir 3', 'kasir2@gmail.com', NULL, '$2y$10$K1PfCymirWFNP.KeDxGgvubYxgew8Y6kqZmmPJ8Nu/x.1n7hTKwIy', NULL, 2, '2023-09-23 20:58:33', '2023-09-23 20:58:33');

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_produk`
-- (See below for the actual view)
--
CREATE TABLE `v_produk` (
`id` int
,`kode` varchar(20)
,`nama_barang` varchar(100)
,`id_kategori` int
,`harga_jual` bigint
,`harga_grosir` int
,`harga_beli` int
,`stok` int
,`satuan` varchar(20)
,`created_at` datetime
,`nama_kategori` varchar(50)
,`gambar` varchar(255)
,`gambar_mobile` varchar(200)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_produk2`
-- (See below for the actual view)
--
CREATE TABLE `v_produk2` (
`id` int
,`kode` varchar(20)
,`nama_barang` varchar(100)
,`id_kategori` int
,`harga_jual` bigint
,`harga_grosir` int
,`harga_beli` int
,`stok` int
,`satuan` varchar(20)
,`created_at` datetime
,`nama_kategori` varchar(50)
,`gambar` varchar(255)
,`gambar_mobile` varchar(200)
,`harga_shopee_food` int
,`harga_go_food` int
);

-- --------------------------------------------------------

--
-- Structure for view `v_produk`
--
DROP TABLE IF EXISTS `v_produk`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_produk`  AS SELECT `tb_produk`.`id` AS `id`, `tb_produk`.`kode` AS `kode`, `tb_produk`.`nama_barang` AS `nama_barang`, `tb_produk`.`id_kategori` AS `id_kategori`, `tb_produk`.`harga_jual` AS `harga_jual`, `tb_produk`.`harga_grosir` AS `harga_grosir`, `tb_produk`.`harga_beli` AS `harga_beli`, `tb_produk`.`stok` AS `stok`, `tb_produk`.`satuan` AS `satuan`, `tb_produk`.`created_at` AS `created_at`, `tb_kategori`.`nama_kategori` AS `nama_kategori`, `tb_produk`.`gambar` AS `gambar`, `tb_produk`.`gambar_mobile` AS `gambar_mobile` FROM (`tb_produk` left join `tb_kategori` on((`tb_produk`.`id_kategori` = `tb_kategori`.`id`))) ;

-- --------------------------------------------------------

--
-- Structure for view `v_produk2`
--
DROP TABLE IF EXISTS `v_produk2`;

CREATE ALGORITHM=UNDEFINED DEFINER=`phpmyadmin`@`localhost` SQL SECURITY DEFINER VIEW `v_produk2`  AS SELECT `tb_produk`.`id` AS `id`, `tb_produk`.`kode` AS `kode`, `tb_produk`.`nama_barang` AS `nama_barang`, `tb_produk`.`id_kategori` AS `id_kategori`, `tb_produk`.`harga_jual` AS `harga_jual`, `tb_produk`.`harga_grosir` AS `harga_grosir`, `tb_produk`.`harga_beli` AS `harga_beli`, `tb_produk`.`stok` AS `stok`, `tb_produk`.`satuan` AS `satuan`, `tb_produk`.`created_at` AS `created_at`, `tb_kategori`.`nama_kategori` AS `nama_kategori`, `tb_produk`.`gambar` AS `gambar`, `tb_produk`.`gambar_mobile` AS `gambar_mobile`, `tb_produk`.`harga_shopee_food` AS `harga_shopee_food`, `tb_produk`.`harga_go_food` AS `harga_go_food` FROM (`tb_produk` left join `tb_kategori` on((`tb_produk`.`id_kategori` = `tb_kategori`.`id`))) ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `log`
--
ALTER TABLE `log`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_resets`
--
ALTER TABLE `password_resets`
  ADD KEY `password_resets_email_index` (`email`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indexes for table `tb_jurnal`
--
ALTER TABLE `tb_jurnal`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tb_kategori`
--
ALTER TABLE `tb_kategori`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tb_pembayaran`
--
ALTER TABLE `tb_pembayaran`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tb_penerimaan`
--
ALTER TABLE `tb_penerimaan`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tb_pengeluaran`
--
ALTER TABLE `tb_pengeluaran`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tb_produk`
--
ALTER TABLE `tb_produk`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_kategori_fk` (`id_kategori`);

--
-- Indexes for table `tb_sync`
--
ALTER TABLE `tb_sync`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tb_transaksi`
--
ALTER TABLE `tb_transaksi`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tb_transaksi_pembelian`
--
ALTER TABLE `tb_transaksi_pembelian`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `log`
--
ALTER TABLE `log`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=255;

--
-- AUTO_INCREMENT for table `tb_jurnal`
--
ALTER TABLE `tb_jurnal`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=213;

--
-- AUTO_INCREMENT for table `tb_kategori`
--
ALTER TABLE `tb_kategori`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `tb_pembayaran`
--
ALTER TABLE `tb_pembayaran`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=87;

--
-- AUTO_INCREMENT for table `tb_penerimaan`
--
ALTER TABLE `tb_penerimaan`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `tb_pengeluaran`
--
ALTER TABLE `tb_pengeluaran`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `tb_produk`
--
ALTER TABLE `tb_produk`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=139;

--
-- AUTO_INCREMENT for table `tb_transaksi`
--
ALTER TABLE `tb_transaksi`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=60;

--
-- AUTO_INCREMENT for table `tb_transaksi_pembelian`
--
ALTER TABLE `tb_transaksi_pembelian`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=87;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
