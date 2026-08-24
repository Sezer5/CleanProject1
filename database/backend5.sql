-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Anamakine: 127.0.0.1
-- Üretim Zamanı: 24 Ağu 2026, 13:16:09
-- Sunucu sürümü: 10.4.32-MariaDB
-- PHP Sürümü: 8.3.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Veritabanı: `backend5`
--

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `colors`
--

CREATE TABLE `colors` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Tablo döküm verisi `colors`
--

INSERT INTO `colors` (`id`, `name`, `slug`, `created_at`, `updated_at`) VALUES
(2, 'Red', 'red', '2026-08-21 05:33:19', '2026-08-21 05:36:01'),
(3, 'Green', 'green', '2026-08-21 05:50:37', '2026-08-21 05:50:37'),
(4, 'Blue', 'blue', '2026-08-21 05:52:38', '2026-08-21 05:52:38'),
(5, 'Yellow', 'yellow', '2026-08-21 05:52:46', '2026-08-21 05:52:46'),
(6, 'Gray', 'gray', '2026-08-21 05:52:52', '2026-08-21 05:52:52'),
(7, 'Black', 'black', '2026-08-21 05:52:59', '2026-08-21 05:52:59'),
(8, 'Brown', 'brown', '2026-08-21 05:53:05', '2026-08-21 05:53:05'),
(9, 'Purple', 'purple', '2026-08-21 05:53:13', '2026-08-21 05:53:13'),
(10, 'Orange', 'orange', '2026-08-21 05:53:31', '2026-08-21 05:53:31');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `color_product`
--

CREATE TABLE `color_product` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `color_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Tablo döküm verisi `color_product`
--

INSERT INTO `color_product` (`id`, `color_id`, `product_id`, `created_at`, `updated_at`) VALUES
(1, 2, 1, NULL, NULL),
(2, 3, 1, NULL, NULL),
(3, 4, 2, NULL, NULL),
(4, 5, 2, NULL, NULL),
(5, 6, 3, NULL, NULL),
(6, 7, 3, NULL, NULL),
(7, 9, 4, NULL, NULL),
(8, 10, 4, NULL, NULL),
(9, 8, 5, NULL, NULL),
(10, 9, 5, NULL, NULL),
(11, 10, 5, NULL, NULL),
(12, 5, 6, NULL, NULL),
(13, 6, 6, NULL, NULL),
(14, 7, 6, NULL, NULL),
(15, 4, 7, NULL, NULL),
(16, 5, 7, NULL, NULL),
(17, 6, 7, NULL, NULL),
(18, 7, 7, NULL, NULL),
(19, 4, 8, NULL, NULL),
(20, 5, 8, NULL, NULL),
(21, 6, 8, NULL, NULL),
(22, 7, 8, NULL, NULL),
(23, 8, 8, NULL, NULL),
(24, 2, 9, NULL, NULL),
(25, 3, 9, NULL, NULL),
(26, 4, 9, NULL, NULL),
(27, 8, 10, NULL, NULL),
(28, 9, 10, NULL, NULL),
(29, 10, 10, NULL, NULL),
(30, 3, 11, NULL, NULL),
(31, 5, 11, NULL, NULL),
(32, 8, 11, NULL, NULL),
(33, 9, 11, NULL, NULL);

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` varchar(255) NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` smallint(5) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `job_batches`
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
-- Tablo için tablo yapısı `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Tablo döküm verisi `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_08_21_060118_create_roles_table', 1),
(5, '2026_08_21_060126_create_role_users_table', 1),
(6, '2026_08_21_071804_create_colors_table', 2),
(7, '2026_08_21_071810_create_sizes_table', 2),
(8, '2026_08_21_071817_create_products_table', 2),
(9, '2026_08_21_071842_create_color_product_table', 2),
(10, '2026_08_21_071909_create_product_size_table', 2);

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `products`
--

CREATE TABLE `products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `quantity` int(11) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `thumbnail` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Tablo döküm verisi `products`
--

INSERT INTO `products` (`id`, `name`, `slug`, `quantity`, `price`, `thumbnail`, `description`, `created_at`, `updated_at`) VALUES
(1, 'Men 1', 'men-1', 12, 12.33, 'storage/images/products/zFJfpdIgdyss1TVAuhCFJ8k0BEhUAYNFMPrPUu49.jpg', 'Ipsum sit sed elementum semper. Vivamus sit. Ipsum lorem. Eiusmod lorem semper. Vivamus eiusmod ipsum.', '2026-08-21 07:54:48', '2026-08-21 07:54:48'),
(2, 'Men 2', 'men-2', 13, 13.44, 'storage/images/products/xHFL7biNLUF1HrvwlFgz9urQBHU0PcVITX3YJk8P.jpg', 'Consectetur sed leo ipsum vivamus elementum ipsum eiusmod elit. Leo semper sit elementum tellus. Eiusmod.', '2026-08-21 07:55:16', '2026-08-21 07:55:16'),
(3, 'Men 3', 'men-3', 14, 14.34, 'storage/images/products/5JmwADP7ZvA6kHwB50Ih1gioWX91w1yZnuqI7QtH.jpg', 'Sit ipsum sed eiusmod nisi porttitor tellus elementum vendor. Sed elit ipsum consectetur vivamus eiusmod.', '2026-08-21 07:55:44', '2026-08-21 07:55:44'),
(4, 'Men 4', 'men-4', 17, 15.43, 'storage/images/products/RQpB8Lojd1TrTz95dVX0CytOVm13aqL2xLjv8p8B.jpg', 'Ipsum sed lorem ipsum vendor sed nisi elementum vendor. Tellus sed vendor sit lorem. Vivamus.', '2026-08-21 07:56:30', '2026-08-21 07:56:30'),
(5, 'Women 1', 'women-1', 21, 21.30, 'storage/images/products/6NRbTOGfdwwBI1H6snIgzJp4Hu2V0iKsYCI5gwc9.jpg', 'Aenean vivamus aenean nisi porttitor. Semper. Vivamus aenean consectetur lorem. Porttitor vendor semper porttitor semper.', '2026-08-21 07:57:00', '2026-08-21 07:57:00'),
(6, 'Women 2', 'women-2', 23, 22.30, 'storage/images/products/Tu6FtAkegRYDvkdwV5vlCHFSK6ID3DRjbSvWS8FR.jpg', 'Dolor porttitor eiusmod elementum consectetur sit vivamus lorem. Leo. Elementum. Dolor leo ipsum sed elit.', '2026-08-21 07:57:37', '2026-08-21 07:57:37'),
(7, 'Women 3', 'women-3', 26, 25.50, 'storage/images/products/S916o1LeDmBYhZj9pycMAeZUK04hr4DjRJyEgA3J.jpg', 'Nisi leo tellus semper sed. Tellus elementum. Vendor leo eiusmod leo porttitor ipsum consectetur. Sit.', '2026-08-21 07:58:09', '2026-08-21 07:58:09'),
(8, 'Women 4', 'women-4', 31, 28.50, 'storage/images/products/C1gG9tTfQ33E2n4gy0PhjPVv9wSlLxTKGLd3nf8l.jpg', 'Tellus vivamus vendor nisi ipsum eiusmod lorem. Elementum sit porttitor elit vendor tellus nisi. Ipsum.', '2026-08-21 07:58:39', '2026-08-21 07:58:39'),
(9, 'Old Men 1', 'old-men-1', 19, 19.99, 'storage/images/products/nnNokTiiuOuwamoZM85Aow4rBOrQtFhBNQ3dFfSt.jpg', 'Eiusmod leo semper lorem elit porttitor. Dolor aenean elementum tellus. Vivamus porttitor eiusmod dolor leo.', '2026-08-21 07:59:21', '2026-08-21 07:59:21'),
(10, 'Old Men 2', 'old-men-2', 21, 21.30, 'storage/images/products/Y446nVvVseXq6P4yGLUovE2PuNZwv3SdXBzYpOLC.jpg', 'Lorem eiusmod tellus elementum aenean lorem. Vivamus sed elit. Dolor semper vendor aenean eiusmod nisi.', '2026-08-21 07:59:50', '2026-08-21 07:59:50'),
(11, 'Old Men 3', 'old-men-3', 32, 24.30, 'storage/images/products/oqLyxl3igNsc1JGiWhJfH5VBFXi1J6zPKaoIXfAc.jpg', 'Elit consectetur elementum leo vendor sed semper lorem semper. Vendor porttitor lorem ipsum lorem tellus.', '2026-08-21 08:00:27', '2026-08-21 08:00:27');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `product_size`
--

CREATE TABLE `product_size` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `size_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Tablo döküm verisi `product_size`
--

INSERT INTO `product_size` (`id`, `product_id`, `size_id`, `created_at`, `updated_at`) VALUES
(1, 1, 2, NULL, NULL),
(2, 1, 3, NULL, NULL),
(3, 2, 4, NULL, NULL),
(4, 2, 5, NULL, NULL),
(5, 3, 6, NULL, NULL),
(6, 3, 7, NULL, NULL),
(7, 4, 8, NULL, NULL),
(8, 4, 9, NULL, NULL),
(9, 5, 7, NULL, NULL),
(10, 5, 8, NULL, NULL),
(11, 5, 9, NULL, NULL),
(12, 6, 4, NULL, NULL),
(13, 6, 5, NULL, NULL),
(14, 6, 6, NULL, NULL),
(15, 7, 4, NULL, NULL),
(16, 7, 5, NULL, NULL),
(17, 7, 6, NULL, NULL),
(18, 7, 7, NULL, NULL),
(19, 8, 3, NULL, NULL),
(20, 8, 4, NULL, NULL),
(21, 8, 5, NULL, NULL),
(22, 8, 6, NULL, NULL),
(23, 8, 7, NULL, NULL),
(24, 9, 2, NULL, NULL),
(25, 9, 3, NULL, NULL),
(26, 9, 4, NULL, NULL),
(27, 10, 4, NULL, NULL),
(28, 10, 5, NULL, NULL),
(29, 10, 6, NULL, NULL),
(30, 10, 8, NULL, NULL),
(31, 11, 4, NULL, NULL),
(32, 11, 8, NULL, NULL),
(33, 11, 9, NULL, NULL);

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `roles`
--

CREATE TABLE `roles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Tablo döküm verisi `roles`
--

INSERT INTO `roles` (`id`, `name`, `created_at`, `updated_at`) VALUES
(1, 'admin', NULL, NULL);

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `role_user`
--

CREATE TABLE `role_user` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `role_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Tablo döküm verisi `role_user`
--

INSERT INTO `role_user` (`id`, `role_id`, `user_id`, `created_at`, `updated_at`) VALUES
(1, 1, 1, NULL, NULL);

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `sessions`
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
-- Tablo döküm verisi `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('bM63LiANDB7Vv7tONAlqjvDw9tmbdL9BOjl38Jhw', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiJacVlKTjZDa3pJV0VVZTFNWGg1RlE4Ykd6cnZpVkswWHJjcUNpV2ltIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwXC9hZG1pblwvaW5kZXgiLCJyb3V0ZSI6ImFkbWluLmluZGV4In0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfSwibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiOjF9', 1787552702),
('ivVQTcjcQokrKc3srApGREYZ2mdZpQZmPyhU4E15', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiJXbWhyU1plbUI3M0FLY01QTXNxYTh4cTU3b002VHA2VXJWSzd1NmpmIiwiX2ZsYXNoIjp7Im5ldyI6W10sIm9sZCI6W119LCJfcHJldmlvdXMiOnsidXJsIjoiaHR0cDpcL1wvMTI3LjAuMC4xOjgwMDBcL2FkbWluXC9sb2dpbiIsInJvdXRlIjoiYWRtaW4ubG9naW4ifX0=', 1787567675),
('Nh4tHYkcXqwKcpbpS4OD7Or7o72NNLVrIihihzDQ', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiJHNXNPaTdxUERHRVNFNHRHVlFtNDVyd3N5SG93Ym5sM1VoNExCMXhPIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwXC9hZG1pblwvaW5kZXgiLCJyb3V0ZSI6ImFkbWluLmluZGV4In0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfSwibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiOjF9', 1787574635),
('PePpumnPBoefOAbzoULq83AsRuUvSoTq8ZxSJ02d', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiI4SndrcENQUzlhcDZueTdpWmxsdWl5cjkwbFRBTVpDeTZVaFpsVFlXIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwXC9hZG1pblwvcHJvZHVjdCIsInJvdXRlIjoiYWRtaW4ucHJvZHVjdC5pbmRleCJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX0sImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjoxfQ==', 1787310027);

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `sizes`
--

CREATE TABLE `sizes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Tablo döküm verisi `sizes`
--

INSERT INTO `sizes` (`id`, `name`, `slug`, `created_at`, `updated_at`) VALUES
(2, 'XXS', 'xxs', '2026-08-21 05:37:33', '2026-08-21 05:37:33'),
(3, 'XS', 'xs', '2026-08-21 05:53:41', '2026-08-21 05:53:41'),
(4, 'S', 's', '2026-08-21 05:53:46', '2026-08-21 05:53:46'),
(5, 'M', 'm', '2026-08-21 05:53:52', '2026-08-21 05:53:52'),
(6, 'L', 'l', '2026-08-21 05:53:58', '2026-08-21 05:53:58'),
(7, 'XL', 'xl', '2026-08-21 05:54:05', '2026-08-21 05:54:05'),
(8, 'XXL', 'xxl', '2026-08-21 05:54:12', '2026-08-21 05:54:12'),
(9, 'XXXL', 'xxxl', '2026-08-21 05:54:19', '2026-08-21 05:54:19');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `address` varchar(255) DEFAULT NULL,
  `country` varchar(255) DEFAULT NULL,
  `zip_code` varchar(255) DEFAULT NULL,
  `profile_image` varchar(255) DEFAULT NULL,
  `profile_completed` varchar(255) NOT NULL DEFAULT '0',
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Tablo döküm verisi `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `address`, `country`, `zip_code`, `profile_image`, `profile_completed`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Adam Johnson', 'admin@email.com', '3451 Pine Rd', 'Turkey', '37837', '', '0', NULL, '$2y$12$1pftaDWwI.xIKhXwJOR6G.YaqsoUjPgtG4OPKUrWfEqPd7D5wn4E.', NULL, NULL, '2026-08-21 03:35:34'),
(2, 'Sezer Ünalmış', 'unalmissezer@gmail.com', NULL, NULL, NULL, NULL, '0', NULL, '$2y$12$1CYBUeSv2W9Q2ABCBuD42.qyxWz9VuAYnS6EmbeweDMNTm7BCgqDe', NULL, '2026-08-24 09:57:56', '2026-08-24 09:57:56');

--
-- Dökümü yapılmış tablolar için indeksler
--

--
-- Tablo için indeksler `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);

--
-- Tablo için indeksler `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);

--
-- Tablo için indeksler `colors`
--
ALTER TABLE `colors`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `color_product`
--
ALTER TABLE `color_product`
  ADD PRIMARY KEY (`id`),
  ADD KEY `color_product_color_id_foreign` (`color_id`),
  ADD KEY `color_product_product_id_foreign` (`product_id`);

--
-- Tablo için indeksler `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`),
  ADD KEY `failed_jobs_connection_queue_failed_at_index` (`connection`,`queue`,`failed_at`);

--
-- Tablo için indeksler `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Tablo için indeksler `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Tablo için indeksler `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `product_size`
--
ALTER TABLE `product_size`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_size_product_id_foreign` (`product_id`),
  ADD KEY `product_size_size_id_foreign` (`size_id`);

--
-- Tablo için indeksler `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `role_user`
--
ALTER TABLE `role_user`
  ADD PRIMARY KEY (`id`),
  ADD KEY `role_user_role_id_foreign` (`role_id`),
  ADD KEY `role_user_user_id_foreign` (`user_id`);

--
-- Tablo için indeksler `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Tablo için indeksler `sizes`
--
ALTER TABLE `sizes`
  ADD PRIMARY KEY (`id`);

--
-- Tablo için indeksler `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- Dökümü yapılmış tablolar için AUTO_INCREMENT değeri
--

--
-- Tablo için AUTO_INCREMENT değeri `colors`
--
ALTER TABLE `colors`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Tablo için AUTO_INCREMENT değeri `color_product`
--
ALTER TABLE `color_product`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- Tablo için AUTO_INCREMENT değeri `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- Tablo için AUTO_INCREMENT değeri `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- Tablo için AUTO_INCREMENT değeri `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Tablo için AUTO_INCREMENT değeri `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- Tablo için AUTO_INCREMENT değeri `product_size`
--
ALTER TABLE `product_size`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- Tablo için AUTO_INCREMENT değeri `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Tablo için AUTO_INCREMENT değeri `role_user`
--
ALTER TABLE `role_user`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Tablo için AUTO_INCREMENT değeri `sizes`
--
ALTER TABLE `sizes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- Tablo için AUTO_INCREMENT değeri `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Dökümü yapılmış tablolar için kısıtlamalar
--

--
-- Tablo kısıtlamaları `color_product`
--
ALTER TABLE `color_product`
  ADD CONSTRAINT `color_product_color_id_foreign` FOREIGN KEY (`color_id`) REFERENCES `colors` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `color_product_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Tablo kısıtlamaları `product_size`
--
ALTER TABLE `product_size`
  ADD CONSTRAINT `product_size_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `product_size_size_id_foreign` FOREIGN KEY (`size_id`) REFERENCES `sizes` (`id`) ON DELETE CASCADE;

--
-- Tablo kısıtlamaları `role_user`
--
ALTER TABLE `role_user`
  ADD CONSTRAINT `role_user_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_user_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
