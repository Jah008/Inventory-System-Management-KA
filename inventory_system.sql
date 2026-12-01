-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 01, 2026 at 04:43 AM
-- Server version: 10.11.16-MariaDB
-- PHP Version: 8.3.36

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `inventory_system`
--

-- --------------------------------------------------------

--
-- Table structure for table `api_tokens`
--

CREATE TABLE `api_tokens` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `token_hash` char(64) NOT NULL,
  `session_version` int(11) NOT NULL,
  `expires_at` datetime NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `api_tokens`
--

INSERT INTO `api_tokens` (`id`, `user_id`, `token_hash`, `session_version`, `expires_at`, `created_at`) VALUES
(5, 4, '062cd2e9d83efcf18c473ecee6b042e8577d37abb1629abd751ad34d269dcea7', 1, '2026-12-26 20:30:02', '2026-11-27 02:30:02'),
(12, 1, '99380ed79a62de95157f13e69f9be2438f8e382fd2046ccd7444aca25455a6c5', 1, '2026-12-29 14:47:27', '2026-11-29 20:47:27'),
(13, 1, '4b35ff5accf144dc9cdfa3b30b7f379d6e7bf71816ffb88738709b8d4ac3048d', 1, '2026-12-29 15:34:47', '2026-11-29 21:34:47'),
(20, 1, '17c62f69658d2fda86af8e0c24d25774058a6bcb196224f4937419f9e92fe79d', 1, '2026-12-29 17:48:52', '2026-11-29 23:48:52');

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `description`, `created_at`) VALUES
(1, 'Electronics', 'Electronic devices and accessories', '2026-11-24 04:43:57'),
(2, 'Clothing', 'Clothes and fashion products', '2026-11-24 04:43:57'),
(3, 'Food & Beverages', 'Food items and drinks', '2026-11-24 04:43:57'),
(4, 'Home & Kitchen', 'Household and kitchen products', '2026-11-24 04:43:57'),
(5, 'Accessories', 'General accessoriess', '2026-11-24 04:43:57'),
(7, 'Pharmacy', NULL, '2026-11-25 01:12:02'),
(8, 'Cars', NULL, '2026-11-26 20:06:30');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `category_id` int(11) NOT NULL,
  `sku` varchar(100) NOT NULL,
  `name` varchar(180) NOT NULL,
  `description` text DEFAULT NULL,
  `unit_price` decimal(10,2) NOT NULL DEFAULT 0.00,
  `quantity` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `min_stock_threshold` int(10) UNSIGNED NOT NULL DEFAULT 5,
  `image_path` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `category_id`, `sku`, `name`, `description`, `unit_price`, `quantity`, `min_stock_threshold`, `image_path`, `created_at`, `updated_at`) VALUES
(1, 1, 'ELEC-001', 'Wireless Mouse', 'USB wireless computer mouse', 25.00, 50, 10, 'backend/uploads/products/3f6243591ea74b89f44535de8117e405.jpg', '2026-11-24 04:44:07', '2026-12-01 02:28:11'),
(2, 1, 'ELEC-002', 'Keyboard', 'Standard USB keyboard', 35.00, 30, 5, 'backend/uploads/products/ce1f96ccdf43068d9fc5d74382256f02.jpg', '2026-11-24 04:44:07', '2026-12-01 02:27:34'),
(3, 2, 'CLO-001', 'T-Shirt', 'Basic cotton T-shirt', 15.00, 90, 20, 'backend/uploads/products/03dfb2d36e27cf48328e2159e1a7f735.webp', '2026-11-24 04:44:07', '2026-12-01 02:54:12'),
(4, 3, 'FOOD-001', 'Bottled Water', '500ml bottled water', 2.00, 45, 30, 'backend/uploads/products/869e3e6857fd00828e9bd0354c11f3cf.jpg', '2026-11-24 04:44:07', '2026-11-27 06:43:21'),
(5, 4, 'HOME-001', 'Kitchen Blender', 'Electric kitchen blender', 85.00, 8, 5, 'backend/uploads/products/a2e905e323593fc33d16eb1a3d6c98cc.jpg', '2026-11-24 04:44:07', '2026-12-01 03:09:27'),
(6, 7, 'PROT-001', 'Condom', 'Pa la protection durmax', 5.00, 17, 15, NULL, '2026-11-24 06:25:59', '2026-11-27 01:28:39'),
(7, 3, 'CHORO-1000', 'Chorizzo', 'Goloza', 4.95, 8, 5, 'backend/uploads/products/a99de664eead48fb9246f6e67c99f8d4.jpg', '2026-11-24 06:28:11', '2026-11-30 23:54:28'),
(8, 1, '0001', 'Air Pods Pro (como el de jon que hace beep)', 'tudum', 30.00, 11, 5, 'backend/uploads/products/abaec6f6390ac75ca947675dcafe02b9.jpg', '2026-11-25 01:12:33', '2026-11-30 23:54:36'),
(10, 8, 'TES-001', 'Telsa', 'Fly Fly Cuhh', 50000.00, 10, 5, NULL, '2026-11-26 20:07:04', '2026-11-27 03:09:31');

-- --------------------------------------------------------

--
-- Table structure for table `stock_logs`
--

CREATE TABLE `stock_logs` (
  `id` int(11) NOT NULL,
  `product_id` int(11) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `product_name_snapshot` varchar(180) DEFAULT NULL,
  `sku_snapshot` varchar(100) DEFAULT NULL,
  `user_name_snapshot` varchar(150) DEFAULT NULL,
  `action_type` enum('CREATED','STOCK_IN','STOCK_OUT','UPDATED','DELETED') NOT NULL,
  `quantity_changed` int(11) NOT NULL DEFAULT 0,
  `platform` enum('WEB','MOBILE') NOT NULL DEFAULT 'WEB',
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `stock_logs`
--

INSERT INTO `stock_logs` (`id`, `product_id`, `user_id`, `product_name_snapshot`, `sku_snapshot`, `user_name_snapshot`, `action_type`, `quantity_changed`, `platform`, `created_at`) VALUES
(1, 6, 1, 'Condom', 'PROT-001', 'Jahir Castillo', 'CREATED', 0, 'WEB', '2026-11-24 06:25:59'),
(2, 7, 1, 'Chorizzo', 'CHORO-1000', 'Jahir Castillo', 'CREATED', 6, 'WEB', '2026-11-24 06:28:11'),
(3, 4, 1, 'Bottled Water', 'FOOD-001', 'Jahir Castillo', 'UPDATED', -150, 'WEB', '2026-11-24 06:39:05'),
(4, 8, 1, '1', '1', 'Jahir Castillo', 'CREATED', 1, 'WEB', '2026-11-25 01:12:33'),
(5, 8, 1, 'Air Pods Pro (como el de jon que hace beep)', '0001', 'Jahir Castillo', 'UPDATED', 0, 'WEB', '2026-11-25 01:13:38'),
(6, 6, 1, 'Condom', 'PROT-001', 'Jahir Castillo', 'STOCK_IN', 10, 'WEB', '2026-11-25 01:38:06'),
(7, 3, 1, 'T-Shirt', 'CLO-001', 'Jahir Castillo', 'STOCK_OUT', -10, 'WEB', '2026-11-25 01:39:15'),
(8, 8, 1, 'Air Pods Pro (como el de jon que hace beep)', '0001', 'Jahir Castillo', 'STOCK_IN', 9, 'WEB', '2026-11-25 01:39:35'),
(9, NULL, 1, 'dildo', 'DIL-DOO', 'Jahir Castillo', 'CREATED', 1, 'WEB', '2026-11-25 13:43:14'),
(10, 8, 2, 'Air Pods Pro (como el de jon que hace beep)', '0001', 'Ed Canizalez', 'STOCK_IN', 1, 'WEB', '2026-11-26 19:43:36'),
(11, 8, 2, 'Air Pods Pro (como el de jon que hace bep)', '0001', 'Ed Canizalez', 'UPDATED', 0, 'WEB', '2026-11-26 19:43:54'),
(12, 10, 1, 'Telsa', 'TES-001', 'Jahir Castillo', 'CREATED', 1, 'WEB', '2026-11-26 20:07:04'),
(13, NULL, 1, 'dildo', 'DIL-DOO', 'Jahir Castillo', 'UPDATED', -1, 'WEB', '2026-11-26 20:08:53'),
(14, NULL, 1, 'dildo', 'DIL-DOO', 'Jahir Castillo', 'UPDATED', 6, 'WEB', '2026-11-26 20:09:12'),
(15, NULL, 1, 'asd', '1241', 'Jahir Castillo', 'CREATED', 1234214, 'WEB', '2026-11-26 20:24:47'),
(16, NULL, 1, 'asd', '1241', 'Jahir Castillo', 'DELETED', 0, 'WEB', '2026-11-26 20:24:59'),
(17, 6, 1, 'Condom', 'PROT-001', 'Jahir Castillo', 'UPDATED', 0, 'WEB', '2026-11-26 20:42:30'),
(18, 10, 1, 'Telsa', 'TES-001', 'Jahir Castillo', 'UPDATED', -1, 'WEB', '2026-11-26 20:43:15'),
(19, 10, 1, 'Telsa', 'TES-001', 'Jahir Castillo', 'UPDATED', 5, 'WEB', '2026-11-26 20:43:28'),
(20, 10, 1, 'Telsa', 'TES-001', 'Jahir Castillo', 'STOCK_IN', 2, 'WEB', '2026-11-26 20:43:39'),
(21, 4, 1, 'Bottled Water', 'FOOD-001', 'Jahir Castillo', 'STOCK_OUT', -5, 'WEB', '2026-11-26 20:48:19'),
(22, NULL, 4, 'Ya', 'ELCO0001', 'Nelson', 'CREATED', 1, 'MOBILE', '2026-11-27 00:54:08'),
(23, NULL, 4, 'Ya', 'ELCO0001', 'Nelson', 'STOCK_IN', 1, 'MOBILE', '2026-11-27 01:27:55'),
(24, NULL, 4, 'Ya', 'ELCO0001', 'Nelson', 'STOCK_IN', 1, 'MOBILE', '2026-11-27 01:27:55'),
(25, NULL, 4, 'Ya', 'ELCO0001', 'Nelson', 'STOCK_IN', 1, 'MOBILE', '2026-11-27 01:27:56'),
(26, NULL, 4, 'Ya', 'ELCO0001', 'Nelson', 'STOCK_OUT', -1, 'MOBILE', '2026-11-27 01:27:57'),
(27, NULL, 4, 'Ya', 'ELCO0001', 'Nelson', 'STOCK_IN', 1, 'MOBILE', '2026-11-27 01:27:58'),
(28, NULL, 4, 'Ya', 'ELCO0001', 'Nelson', 'STOCK_IN', 1, 'MOBILE', '2026-11-27 01:27:58'),
(29, NULL, 4, 'Ya', 'ELCO0001', 'Nelson', 'STOCK_IN', 1, 'MOBILE', '2026-11-27 01:27:58'),
(30, NULL, 4, 'Ya', 'ELCO0001', 'Nelson', 'STOCK_IN', 1, 'MOBILE', '2026-11-27 01:27:59'),
(31, NULL, 4, 'Ya', 'ELCO0001', 'Nelson', 'UPDATED', 0, 'MOBILE', '2026-11-27 01:28:04'),
(32, NULL, 4, 'Ya', 'ELCO0001', 'Nelson', 'UPDATED', 0, 'MOBILE', '2026-11-27 01:28:08'),
(33, NULL, 4, 'Ya', 'ELCO0001', 'Nelson', 'UPDATED', 0, 'MOBILE', '2026-11-27 01:28:09'),
(34, NULL, 4, 'Ya', 'ELCO0001', 'Nelson', 'STOCK_OUT', -1, 'MOBILE', '2026-11-27 01:28:15'),
(35, NULL, 4, 'Ya', 'ELCO0001', 'Nelson', 'UPDATED', 0, 'MOBILE', '2026-11-27 01:28:21'),
(36, 6, 4, 'Condom', 'PROT-001', 'Nelson', 'STOCK_IN', 1, 'MOBILE', '2026-11-27 01:28:39'),
(37, 6, 4, 'Condom', 'PROT-001', 'Nelson', 'STOCK_IN', 1, 'MOBILE', '2026-11-27 01:28:39'),
(38, 6, 4, 'Condom', 'PROT-001', 'Nelson', 'UPDATED', 0, 'MOBILE', '2026-11-27 01:28:42'),
(39, NULL, 1, 'Test', 'ELC TEST', 'Jahir Castillo', 'CREATED', 1, 'MOBILE', '2026-11-27 01:30:35'),
(40, NULL, 1, 'Test', 'ELC TEST', 'Jahir Castillo', 'DELETED', 0, 'MOBILE', '2026-11-27 01:30:44'),
(41, NULL, 1, 'Ronia', 'RONNIE', 'Jahir Castillo', 'CREATED', 1, 'MOBILE', '2026-11-27 01:31:51'),
(42, NULL, 1, 'Ronia', 'RONNIE', 'Jahir Castillo', 'STOCK_IN', 1, 'MOBILE', '2026-11-27 01:32:01'),
(43, NULL, 1, 'Ronia', 'RONNIE', 'Jahir Castillo', 'STOCK_IN', 1, 'MOBILE', '2026-11-27 01:32:01'),
(44, NULL, 1, 'Ronia', 'RONNIE', 'Jahir Castillo', 'STOCK_IN', 1, 'MOBILE', '2026-11-27 01:32:02'),
(45, NULL, 1, 'Ronia', 'RONNIE', 'Jahir Castillo', 'DELETED', 0, 'MOBILE', '2026-11-27 01:33:22'),
(46, NULL, 1, 'Ya', 'ELCO0001', 'Jahir Castillo', 'STOCK_IN', 1, 'MOBILE', '2026-11-27 01:36:15'),
(47, NULL, 1, 'Ya', 'ELCO0001', 'Jahir Castillo', 'STOCK_IN', 1, 'MOBILE', '2026-11-27 01:36:16'),
(48, NULL, 1, 'Ya', 'ELCO0001', 'Jahir Castillo', 'STOCK_IN', 1, 'MOBILE', '2026-11-27 01:36:16'),
(49, NULL, 1, 'Ya', 'ELCO0001', 'Jahir Castillo', 'STOCK_IN', 1, 'MOBILE', '2026-11-27 01:36:16'),
(50, NULL, 1, 'Ya', 'ELCO0001', 'Jahir Castillo', 'STOCK_OUT', -1, 'MOBILE', '2026-11-27 01:36:25'),
(51, NULL, 1, 'Ya', 'ELCO0001', 'Jahir Castillo', 'STOCK_OUT', -1, 'MOBILE', '2026-11-27 01:36:27'),
(52, NULL, 1, 'Ya', 'ELCO0001', 'Jahir Castillo', 'STOCK_OUT', -1, 'MOBILE', '2026-11-27 01:36:28'),
(53, NULL, 1, 'Ya', 'ELCO0001', 'Jahir Castillo', 'STOCK_OUT', -1, 'MOBILE', '2026-11-27 01:36:28'),
(54, NULL, 1, 'Verguenza', 'ELCO0001', 'Jahir Castillo', 'UPDATED', 0, 'MOBILE', '2026-11-27 01:36:39'),
(55, NULL, 1, 'Verguen', 'ELCO0001', 'Jahir Castillo', 'UPDATED', 0, 'MOBILE', '2026-11-27 01:36:48'),
(56, NULL, 1, 'Verguen', 'ELCO0001', 'Jahir Castillo', 'STOCK_IN', 1, 'MOBILE', '2026-11-27 01:36:49'),
(57, NULL, 1, 'Dell', '71727', 'Jahir Castillo', 'CREATED', 1, 'MOBILE', '2026-11-27 01:48:36'),
(58, NULL, 1, 'Dell', '71727', 'Jahir Castillo', 'DELETED', 0, 'MOBILE', '2026-11-27 01:48:43'),
(59, NULL, 1, 'Laptop', 'DELL-1002', 'Jahir Castillo', 'CREATED', 2, 'MOBILE', '2026-11-27 02:24:27'),
(60, NULL, 1, 'Laptopp', 'DELL-1002', 'Jahir Castillo', 'UPDATED', 0, 'MOBILE', '2026-11-27 02:29:28'),
(61, NULL, 4, 'Laptopp', 'DELL-1002', 'Nelson', 'STOCK_OUT', -1, 'MOBILE', '2026-11-27 02:30:08'),
(62, 8, 4, 'Air Pods Pro (como el de jon que hace bep)', '0001', 'Nelson', 'STOCK_OUT', -1, 'MOBILE', '2026-11-27 03:07:38'),
(63, 8, 4, 'Air Pods Pro (como el de jon que hace bep)', '0001', 'Nelson', 'STOCK_IN', 1, 'MOBILE', '2026-11-27 03:07:40'),
(64, 10, 4, 'Telsa', 'TES-001', 'Nelson', 'STOCK_IN', 1, 'MOBILE', '2026-11-27 03:09:30'),
(65, 10, 4, 'Telsa', 'TES-001', 'Nelson', 'STOCK_IN', 1, 'MOBILE', '2026-11-27 03:09:30'),
(66, 10, 4, 'Telsa', 'TES-001', 'Nelson', 'STOCK_IN', 1, 'MOBILE', '2026-11-27 03:09:31'),
(67, 7, 4, 'Chorizzo', 'CHORO-1000', 'Dito', 'STOCK_IN', 1, 'MOBILE', '2026-11-27 03:12:27'),
(68, NULL, 4, 'Test', 'TES-0011', 'Dito', 'CREATED', 1, 'MOBILE', '2026-11-27 03:15:46'),
(69, NULL, 4, '1', '1', 'Dito', 'CREATED', 4949, 'MOBILE', '2026-11-27 03:23:45'),
(70, NULL, 4, '1', '1', 'Dito', 'DELETED', 0, 'MOBILE', '2026-11-27 03:24:05'),
(71, 8, 4, 'Air Pods Pro (como el de jon que hace beep)', '0001', 'Dito', 'UPDATED', 0, 'MOBILE', '2026-11-27 03:30:21'),
(72, NULL, 4, 'Laptopp', 'DELL-1002', 'Dito', 'STOCK_OUT', -1, 'MOBILE', '2026-11-27 03:31:07'),
(73, NULL, 4, 'Laptopp', 'DELL-1002', 'Dito', 'STOCK_IN', 1, 'MOBILE', '2026-11-27 03:31:10'),
(74, NULL, 4, 'Test', 'TES-0011', 'Dito', 'STOCK_IN', 1, 'MOBILE', '2026-11-27 03:56:34'),
(75, NULL, 4, 'Test', 'TES-0011', 'Dito', 'STOCK_OUT', -1, 'MOBILE', '2026-11-27 03:56:35'),
(76, NULL, 1, 'dildo', 'DIL-DOO', 'Jahir', 'DELETED', 0, 'WEB', '2026-11-27 06:24:48'),
(77, 8, 1, 'Air Pods Pro (como el de jon que hace beep)', '0001', 'Jahir', 'UPDATED', 0, 'WEB', '2026-11-27 06:25:10'),
(78, NULL, 1, 'Verguen', 'ELCO0001', 'Jahir', 'DELETED', 0, 'WEB', '2026-11-27 06:25:29'),
(79, NULL, 1, 'Test', 'TES-0011', 'Jahir', 'DELETED', 0, 'WEB', '2026-11-27 06:25:34'),
(80, NULL, 4, 'Laptopp', 'DELL-1002', 'Dito', 'STOCK_IN', 1, 'MOBILE', '2026-11-27 06:47:11'),
(81, NULL, 4, 'Laptopp', 'DELL-1002', 'Dito', 'STOCK_OUT', -1, 'MOBILE', '2026-11-27 06:47:13'),
(82, NULL, 4, 'Laptopp', 'DELL-1002', 'Dito', 'STOCK_OUT', -1, 'MOBILE', '2026-11-27 06:47:13'),
(83, NULL, 4, 'Laptopp', 'DELL-1002', 'Dito', 'STOCK_IN', 1, 'MOBILE', '2026-11-27 06:48:05'),
(84, NULL, 4, 'Laptopp', 'DELL-1002', 'Dito', 'STOCK_IN', 1, 'MOBILE', '2026-11-27 06:48:05'),
(85, NULL, 4, 'Laptopp', 'DELL-1002', 'Dito', 'STOCK_IN', 1, 'MOBILE', '2026-11-27 06:48:05'),
(86, NULL, 4, 'Laptopp', 'DELL-1002', 'Dito', 'STOCK_OUT', -1, 'MOBILE', '2026-11-27 06:48:07'),
(87, NULL, 4, 'Laptopp', 'DELL-1002', 'Dito', 'STOCK_OUT', -1, 'MOBILE', '2026-11-27 06:48:08'),
(88, 8, 1, 'Air Pods Pro (como el de jon que hace beep)', '0001', 'Jahir', 'UPDATED', 0, 'WEB', '2026-11-27 14:17:48'),
(89, NULL, 1, 'Postman Test', 'POSTMAN-001', 'Jahir', 'CREATED', 20, 'MOBILE', '2026-11-29 21:17:47'),
(90, NULL, 1, 'Postman Test Product Updated', 'POSTMAN-001', 'Jahir', 'UPDATED', 5, 'MOBILE', '2026-11-29 21:25:24'),
(91, NULL, 1, 'Postman Test Product Updated', 'POSTMAN-001', 'Jahir', 'DELETED', 0, 'MOBILE', '2026-11-29 21:29:47'),
(92, NULL, 1, 'Laptopp', 'DELL-1002', 'Jahir', 'DELETED', 0, 'MOBILE', '2026-11-29 23:31:31'),
(93, NULL, 1, 'Bikini', '2-PIECE', 'Jahir', 'CREATED', 1, 'MOBILE', '2026-11-29 23:49:37'),
(94, NULL, 1, 'Bikini', '2-PIECE', 'Jahir', 'STOCK_OUT', -1, 'MOBILE', '2026-11-29 23:49:46'),
(95, NULL, 1, 'Bikini', '2-PIECE', 'Jahir', 'STOCK_IN', 1, 'MOBILE', '2026-11-29 23:49:48'),
(96, NULL, 1, 'Bikini', '2-PIECE', 'Jahir', 'STOCK_IN', 1, 'MOBILE', '2026-11-29 23:49:49'),
(97, NULL, 1, 'Bikini', '2-PIECE', 'Jahir', 'STOCK_IN', 1, 'MOBILE', '2026-11-29 23:49:49'),
(98, NULL, 1, 'Bikini', '2-PIECE', 'Jahir', 'STOCK_IN', 1, 'MOBILE', '2026-11-29 23:49:49'),
(99, NULL, 1, 'Bikini', '2-PIECE', 'Jahir', 'STOCK_IN', 1, 'MOBILE', '2026-11-29 23:49:50'),
(100, NULL, 1, 'Bikini', '2-PIECE', 'Jahir', 'UPDATED', 0, 'MOBILE', '2026-11-29 23:49:53'),
(101, NULL, 1, 'Bikini', '2-PIECE', 'Jahir', 'STOCK_IN', 1, 'MOBILE', '2026-11-29 23:49:57'),
(102, NULL, 1, 'Bikini', '2-PIECE', 'Jahir', 'STOCK_OUT', -1, 'MOBILE', '2026-11-29 23:55:04'),
(103, NULL, 1, 'Bikini', '2-PIECE', 'Jahir', 'STOCK_OUT', -1, 'MOBILE', '2026-11-29 23:55:04'),
(104, NULL, 1, 'Bikini', '2-PIECE', 'Jahir', 'STOCK_OUT', -1, 'MOBILE', '2026-11-29 23:55:05'),
(105, NULL, 1, 'Bikini', '2-PIECE', 'Jahir', 'STOCK_OUT', -1, 'MOBILE', '2026-11-29 23:55:05'),
(106, NULL, 1, 'Bikini', '2-PIECE', 'Jahir', 'STOCK_OUT', -1, 'MOBILE', '2026-11-29 23:55:06'),
(107, NULL, 1, 'Bikini', '2-PIECE', 'Jahir', 'STOCK_OUT', -1, 'MOBILE', '2026-11-29 23:55:06'),
(108, NULL, 1, 'Bikini', '2-PIECE', 'Jahir', 'STOCK_IN', 1, 'MOBILE', '2026-11-29 23:55:10'),
(109, NULL, 1, 'Bikini', '2-PIECE', 'Jahir', 'STOCK_OUT', -1, 'MOBILE', '2026-11-29 23:55:11'),
(110, NULL, 1, 'Bikini', '2-PIECE', 'Jahir', 'STOCK_IN', 1, 'MOBILE', '2026-11-29 23:55:11'),
(111, NULL, 1, 'Bikini', '2-PIECE', 'Jahir', 'STOCK_OUT', -1, 'MOBILE', '2026-11-29 23:55:15'),
(112, NULL, 1, 'Bikini', '2-PIECE', 'Jahir', 'STOCK_IN', 1, 'MOBILE', '2026-11-29 23:55:16'),
(113, NULL, 1, 'Bikini', '2-PIECE', 'Jahir', 'STOCK_OUT', -1, 'MOBILE', '2026-11-29 23:55:16'),
(114, NULL, 1, 'Bikini', '2-PIECE', 'Jahir', 'STOCK_IN', 1, 'MOBILE', '2026-11-29 23:55:16'),
(115, NULL, 1, 'Bikini', '2-PIECE', 'Jahir', 'STOCK_IN', 1, 'MOBILE', '2026-11-29 23:55:17'),
(116, NULL, 1, 'Bikini', '2-PIECE', 'Jahir', 'STOCK_OUT', -1, 'MOBILE', '2026-11-29 23:55:17'),
(117, NULL, 1, 'Bikini', '2-PIECE', 'Jahir', 'STOCK_IN', 1, 'MOBILE', '2026-11-29 23:55:17'),
(118, NULL, 1, 'Bikini', '2-PIECE', 'Jahir', 'STOCK_IN', 1, 'MOBILE', '2026-11-29 23:55:18'),
(119, NULL, 1, 'Bikini', '2-PIECE', 'Jahir', 'STOCK_OUT', -1, 'MOBILE', '2026-11-29 23:55:24'),
(120, NULL, 1, 'Bikini', '2-PIECE', 'Jahir', 'UPDATED', 0, 'WEB', '2026-11-29 23:57:41'),
(121, NULL, 1, 'Bikini', '2-PIECE', 'Jahir', 'DELETED', 0, 'WEB', '2026-11-29 23:57:46'),
(122, 7, 1, 'Chorizzo', 'CHORO-1000', 'Jahir', 'STOCK_OUT', -1, 'MOBILE', '2026-11-30 23:53:54'),
(123, 7, 1, 'Chorizzo', 'CHORO-1000', 'Jahir', 'STOCK_OUT', -1, 'MOBILE', '2026-11-30 23:53:55'),
(124, 7, 1, 'Chorizzo', 'CHORO-1000', 'Jahir', 'STOCK_OUT', -1, 'MOBILE', '2026-11-30 23:53:56'),
(125, 7, 1, 'Chorizzo', 'CHORO-1000', 'Jahir', 'STOCK_IN', 1, 'MOBILE', '2026-11-30 23:53:58'),
(126, 7, 1, 'Chorizzo', 'CHORO-1000', 'Jahir', 'STOCK_OUT', -1, 'MOBILE', '2026-11-30 23:53:59'),
(127, 7, 1, 'Chorizzo', 'CHORO-1000', 'Jahir', 'STOCK_OUT', -1, 'MOBILE', '2026-11-30 23:54:09'),
(128, 7, 1, 'Chorizzo', 'CHORO-1000', 'Jahir', 'STOCK_OUT', -1, 'MOBILE', '2026-11-30 23:54:10'),
(129, 7, 1, 'Chorizzo', 'CHORO-1000', 'Jahir', 'STOCK_OUT', -1, 'MOBILE', '2026-11-30 23:54:11'),
(130, 7, 1, 'Chorizzo', 'CHORO-1000', 'Jahir', 'STOCK_OUT', -1, 'MOBILE', '2026-11-30 23:54:13'),
(131, 7, 1, 'Chorizzo', 'CHORO-1000', 'Jahir', 'STOCK_IN', 1, 'MOBILE', '2026-11-30 23:54:16'),
(132, 7, 1, 'Chorizzo', 'CHORO-1000', 'Jahir', 'STOCK_IN', 1, 'MOBILE', '2026-11-30 23:54:17'),
(133, 7, 1, 'Chorizzo', 'CHORO-1000', 'Jahir', 'STOCK_IN', 1, 'MOBILE', '2026-11-30 23:54:19'),
(134, 7, 1, 'Chorizzo', 'CHORO-1000', 'Jahir', 'STOCK_IN', 1, 'MOBILE', '2026-11-30 23:54:20'),
(135, 7, 1, 'Chorizzo', 'CHORO-1000', 'Jahir', 'STOCK_IN', 1, 'MOBILE', '2026-11-30 23:54:22'),
(136, 7, 1, 'Chorizzo', 'CHORO-1000', 'Jahir', 'STOCK_OUT', -1, 'MOBILE', '2026-11-30 23:54:25'),
(137, 7, 1, 'Chorizzo', 'CHORO-1000', 'Jahir', 'STOCK_IN', 1, 'MOBILE', '2026-11-30 23:54:27'),
(138, 7, 1, 'Chorizzo', 'CHORO-1000', 'Jahir', 'STOCK_IN', 1, 'MOBILE', '2026-11-30 23:54:28'),
(139, 7, 1, 'Chorizzo', 'CHORO-1000', 'Jahir', 'STOCK_IN', 1, 'MOBILE', '2026-11-30 23:54:28'),
(140, 7, 1, 'Chorizzo', 'CHORO-1000', 'Jahir', 'STOCK_IN', 1, 'MOBILE', '2026-11-30 23:54:28'),
(141, 8, 1, 'Air Pods Pro (como el de jon que hace beep)', '0001', 'Jahir', 'STOCK_OUT', -1, 'MOBILE', '2026-11-30 23:54:32'),
(142, 8, 1, 'Air Pods Pro (como el de jon que hace beep)', '0001', 'Jahir', 'STOCK_OUT', -1, 'MOBILE', '2026-11-30 23:54:32'),
(143, 8, 1, 'Air Pods Pro (como el de jon que hace beep)', '0001', 'Jahir', 'STOCK_OUT', -1, 'MOBILE', '2026-11-30 23:54:32'),
(144, 8, 1, 'Air Pods Pro (como el de jon que hace beep)', '0001', 'Jahir', 'STOCK_OUT', -1, 'MOBILE', '2026-11-30 23:54:32'),
(145, 8, 1, 'Air Pods Pro (como el de jon que hace beep)', '0001', 'Jahir', 'STOCK_OUT', -1, 'MOBILE', '2026-11-30 23:54:33'),
(146, 8, 1, 'Air Pods Pro (como el de jon que hace beep)', '0001', 'Jahir', 'STOCK_OUT', -1, 'MOBILE', '2026-11-30 23:54:33'),
(147, 8, 1, 'Air Pods Pro (como el de jon que hace beep)', '0001', 'Jahir', 'STOCK_OUT', -1, 'MOBILE', '2026-11-30 23:54:33'),
(148, 8, 1, 'Air Pods Pro (como el de jon que hace beep)', '0001', 'Jahir', 'STOCK_OUT', -1, 'MOBILE', '2026-11-30 23:54:33'),
(149, 8, 1, 'Air Pods Pro (como el de jon que hace beep)', '0001', 'Jahir', 'STOCK_OUT', -1, 'MOBILE', '2026-11-30 23:54:34'),
(150, 8, 1, 'Air Pods Pro (como el de jon que hace beep)', '0001', 'Jahir', 'STOCK_IN', 1, 'MOBILE', '2026-11-30 23:54:34'),
(151, 8, 1, 'Air Pods Pro (como el de jon que hace beep)', '0001', 'Jahir', 'STOCK_IN', 1, 'MOBILE', '2026-11-30 23:54:34'),
(152, 8, 1, 'Air Pods Pro (como el de jon que hace beep)', '0001', 'Jahir', 'STOCK_IN', 1, 'MOBILE', '2026-11-30 23:54:34'),
(153, 8, 1, 'Air Pods Pro (como el de jon que hace beep)', '0001', 'Jahir', 'STOCK_IN', 1, 'MOBILE', '2026-11-30 23:54:35'),
(154, 8, 1, 'Air Pods Pro (como el de jon que hace beep)', '0001', 'Jahir', 'STOCK_IN', 1, 'MOBILE', '2026-11-30 23:54:35'),
(155, 8, 1, 'Air Pods Pro (como el de jon que hace beep)', '0001', 'Jahir', 'STOCK_IN', 1, 'MOBILE', '2026-11-30 23:54:36'),
(156, 8, 1, 'Air Pods Pro (como el de jon que hace beep)', '0001', 'Jahir', 'STOCK_IN', 1, 'MOBILE', '2026-11-30 23:54:36'),
(157, 8, 1, 'Air Pods Pro (como el de jon que hace beep)', '0001', 'Jahir', 'STOCK_IN', 1, 'MOBILE', '2026-11-30 23:54:36'),
(158, 8, 1, 'Air Pods Pro (como el de jon que hace beep)', '0001', 'Jahir', 'STOCK_IN', 1, 'MOBILE', '2026-11-30 23:54:36'),
(159, 2, 1, 'Keyboard', 'ELEC-002', 'Jahir', 'UPDATED', 0, 'WEB', '2026-12-01 02:27:34'),
(160, 1, 1, 'Wireless Mouse', 'ELEC-001', 'Jahir', 'UPDATED', 0, 'WEB', '2026-12-01 02:28:11'),
(161, 3, 1, 'T-Shirt', 'CLO-001', 'Jahir', 'UPDATED', 0, 'WEB', '2026-12-01 02:54:03'),
(162, 3, 1, 'T-Shirt', 'CLO-001', 'Jahir', 'UPDATED', 0, 'WEB', '2026-12-01 02:54:12'),
(163, 5, 1, 'Kitchen Blender', 'HOME-001', 'Jahir', 'UPDATED', 0, 'WEB', '2026-12-01 03:09:27');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `full_name` varchar(150) NOT NULL,
  `email` varchar(190) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `role` enum('admin','staff') NOT NULL DEFAULT 'staff',
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `session_version` int(11) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `full_name`, `email`, `password_hash`, `role`, `created_at`, `session_version`) VALUES
(1, 'Jahir', 'jaiic900@gmail.com', '$2y$10$fEnFcFDpbU6QTRiWPVsE9O3XvkUfe1DCoWM65YJqKMTieRNTEttyu', 'admin', '2026-11-24 05:31:37', 1),
(2, 'Ed', 'jahirc900@gmail.com', '$2y$10$ZLC5TU2kljwLuUqzuf6rzuy8Dk6ncis1kJfEat0oyvCGT.fNgGvuu', 'staff', '2026-11-26 19:43:07', 2),
(3, 'Jon Chorizo00', 'chorizo@gmail.com', '$2y$10$xEYBvKvpHrttr5pkbzS6pu1tJRZBqTYcRE9.uh.blXnQbYy70NxO.', 'staff', '2026-11-26 20:03:48', 1),
(4, 'Dito', 'dito@gmail.com', '$2y$10$RqvcJJxPomCgYEfsNgSf1O.wnDi87g4THOjZp8w/SFFNs0cYavsuy', 'staff', '2026-11-27 00:51:26', 2);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `api_tokens`
--
ALTER TABLE `api_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `token_hash` (`token_hash`),
  ADD KEY `idx_api_tokens_user` (`user_id`),
  ADD KEY `idx_api_tokens_expiry` (`expires_at`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `sku` (`sku`),
  ADD KEY `fk_products_categories` (`category_id`);

--
-- Indexes for table `stock_logs`
--
ALTER TABLE `stock_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_stock_product` (`product_id`),
  ADD KEY `idx_stock_user` (`user_id`),
  ADD KEY `idx_stock_created` (`created_at`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `api_tokens`
--
ALTER TABLE `api_tokens`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `stock_logs`
--
ALTER TABLE `stock_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=164;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `api_tokens`
--
ALTER TABLE `api_tokens`
  ADD CONSTRAINT `fk_api_tokens_users` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `fk_products_categories` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `stock_logs`
--
ALTER TABLE `stock_logs`
  ADD CONSTRAINT `fk_stock_products` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_stock_users` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
