-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 03-10-2025 a las 23:33:55
-- Versión del servidor: 10.4.27-MariaDB
-- Versión de PHP: 8.2.0

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `finance_bd`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `failed_jobs`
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
-- Estructura de tabla para la tabla `gasto`
--

CREATE TABLE `gasto` (
  `ID_GST` bigint(20) UNSIGNED NOT NULL,
  `MON_GST` decimal(10,1) NOT NULL,
  `CPT_GST` varchar(250) DEFAULT NULL,
  `NUM_MES_GST` int(11) NOT NULL,
  `LIT_MES_GST` varchar(30) NOT NULL,
  `GES_GST` int(11) NOT NULL,
  `FEC_GST` date DEFAULT NULL,
  `HOR_GST` time NOT NULL,
  `ID_TG` bigint(20) UNSIGNED DEFAULT NULL,
  `ID_USU` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `gasto`
--

INSERT INTO `gasto` (`ID_GST`, `MON_GST`, `CPT_GST`, `NUM_MES_GST`, `LIT_MES_GST`, `GES_GST`, `FEC_GST`, `HOR_GST`, `ID_TG`, `ID_USU`, `created_at`, `updated_at`) VALUES
(1, '10.0', 'Ejemplo 10', 10, 'OCTUBRE', 2025, '2025-10-01', '00:00:00', NULL, 1, '2025-10-01 21:12:36', '2025-10-01 21:12:36'),
(2, '10.0', 'Ejemplo 10', 10, 'OCTUBRE', 2025, '2025-10-01', '17:13:47', NULL, 1, '2025-10-01 21:13:47', '2025-10-01 21:13:47'),
(3, '10.0', 'Ejemplo 10', 10, 'OCTUBRE', 2025, '2025-10-01', '17:15:04', NULL, 1, '2025-10-01 21:15:04', '2025-10-01 21:15:04'),
(4, '10.0', 'Ejemplo 10', 10, 'OCTUBRE', 2025, '2025-10-01', '17:18:33', NULL, 1, '2025-10-01 21:18:33', '2025-10-01 21:18:33'),
(5, '10.1', 'Ejemplo 10', 10, 'OCTUBRE', 2025, '2025-10-01', '17:18:43', NULL, 1, '2025-10-01 21:18:43', '2025-10-01 21:18:43'),
(6, '10.1', 'Ejemplo 10', 10, 'OCTUBRE', 2025, '2025-10-01', '17:18:47', NULL, 1, '2025-10-01 21:18:47', '2025-10-01 21:18:47'),
(7, '10.2', 'Ejemplo 10', 10, 'OCTUBRE', 2025, '2025-10-01', '17:19:02', NULL, 1, '2025-10-01 21:19:02', '2025-10-01 21:19:02');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ingreso`
--

CREATE TABLE `ingreso` (
  `ID_IGR` bigint(20) UNSIGNED NOT NULL,
  `MON_IGR` int(11) NOT NULL,
  `CPT_IGR` varchar(250) DEFAULT NULL,
  `NUM_MES_IGR` int(11) NOT NULL,
  `LIT_MES_IGR` varchar(30) NOT NULL,
  `GES_IGR` int(11) NOT NULL,
  `FEC_IGR` date NOT NULL,
  `HOR_IGR` time NOT NULL,
  `ID_TI` bigint(20) UNSIGNED DEFAULT NULL,
  `ID_USU` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_reset_tokens_table', 1),
(3, '2019_08_19_000000_create_failed_jobs_table', 1),
(4, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(5, '2025_10_01_191958_create_tipo_gasto_table', 2),
(6, '2025_10_01_192011_create_tipo_ingreso_table', 2),
(7, '2025_10_01_192834_create_gasto_table', 2),
(8, '2025_10_01_192847_create_ingreso_table', 2);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `personal_access_tokens`
--

INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES
(1, 'App\\Models\\User', 1, 'auth-token', '9ffd60f02dfc6d7ff6793f68031e4a914171e0dcca4522289442cc967d1a7d37', '[\"*\"]', NULL, NULL, '2025-10-01 19:16:50', '2025-10-01 19:16:50'),
(2, 'App\\Models\\User', 1, 'auth-token', 'fe2d96210a06b764f147b559fb172d2b217990e2397ad765e54990c83c5fd942', '[\"*\"]', NULL, NULL, '2025-10-01 19:18:55', '2025-10-01 19:18:55'),
(3, 'App\\Models\\User', 1, 'auth-token', '789a29ab5656f7eaf55b75785fc5fed0e9c055d6c3aa63b93c2e058323e45b88', '[\"*\"]', NULL, NULL, '2025-10-01 19:19:48', '2025-10-01 19:19:48'),
(4, 'App\\Models\\User', 1, 'auth-token', '979c0b4d0d71806567f8f804cc9970aeae5ed671fc5e86b5c464dc6aeb62edca', '[\"*\"]', NULL, NULL, '2025-10-01 19:26:44', '2025-10-01 19:26:44'),
(5, 'App\\Models\\User', 1, 'auth-token', '63ed2d194341d01d6146739379e94c116e6f82b8e703c3bef9c934d97cb3417d', '[\"*\"]', NULL, NULL, '2025-10-01 19:28:37', '2025-10-01 19:28:37');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tipo_gasto`
--

CREATE TABLE `tipo_gasto` (
  `ID_TG` bigint(20) UNSIGNED NOT NULL,
  `NOM_TG` varchar(200) NOT NULL,
  `EST_TG` varchar(10) NOT NULL DEFAULT 'ACTIVO',
  `ID_USU` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tipo_ingreso`
--

CREATE TABLE `tipo_ingreso` (
  `ID_TI` bigint(20) UNSIGNED NOT NULL,
  `NOM_TI` varchar(200) NOT NULL,
  `EST_TI` varchar(10) NOT NULL DEFAULT 'ACTIVO',
  `ID_USU` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `users`
--

CREATE TABLE `users` (
  `ID_USU` bigint(20) UNSIGNED NOT NULL,
  `NOM_USU` varchar(255) NOT NULL,
  `PAT_USU` varchar(255) NOT NULL,
  `MAT_USU` varchar(255) NOT NULL,
  `USU_USU` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `users`
--

INSERT INTO `users` (`ID_USU`, `NOM_USU`, `PAT_USU`, `MAT_USU`, `USU_USU`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Juan', 'Perez', 'Perez', 'juan', NULL, '$2y$12$5HeGAEfg/nMYQBNZdI3dP.MF/tUKuaMFgMCrS3NXiDXoSY3cf7yfS', NULL, '2025-10-01 00:17:17', '2025-10-01 00:17:17'),
(2, 'Luis', 'Gutierrez', 'Gutierrez', 'luis', NULL, '$2y$12$xVX00axa3FQUSmtr.wxLIuGyCqMuJa5tsnTtdr7CTlx9Owe7HXcEq', NULL, '2025-10-01 00:31:56', '2025-10-01 00:31:56'),
(3, 'Marco', 'Conde', 'Conde', 'marco', NULL, '$2y$12$mvHCE9nmbHdTZ28vnBSSdOClzoFThR25XPJylqV4oHY9Ecj49Wbme', NULL, '2025-10-01 00:32:15', '2025-10-01 00:32:15'),
(4, 'Miguel', 'Perez', 'Lopez', 'miguel', NULL, '$2y$12$6Jk5K6vNYAFqRViQz3mwg.tHZLac3xvnxC1aGtqjUgzO0dwfh7En6', NULL, '2025-10-01 00:53:29', '2025-10-01 00:53:29'),
(7, 'Armando', 'Perez', 'Lopez', 'armando', NULL, '$2y$12$CQ8EZEGSFXcWCcplYeAI.OdPcjOpsI4M9tl2cP4Wy63TcfWUcqP6q', NULL, '2025-10-02 00:29:42', '2025-10-02 00:29:42'),
(8, 'Gabriel', 'Davalos', 'Lopez', 'gabriel', NULL, '$2y$12$SZSaoS8z3YlIrcL4inwsDONZlqxrI5gl..mu5y05CiiRwM.34vsfS', NULL, '2025-10-02 00:40:21', '2025-10-02 00:40:21');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indices de la tabla `gasto`
--
ALTER TABLE `gasto`
  ADD PRIMARY KEY (`ID_GST`);

--
-- Indices de la tabla `ingreso`
--
ALTER TABLE `ingreso`
  ADD PRIMARY KEY (`ID_IGR`);

--
-- Indices de la tabla `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indices de la tabla `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indices de la tabla `tipo_gasto`
--
ALTER TABLE `tipo_gasto`
  ADD PRIMARY KEY (`ID_TG`);

--
-- Indices de la tabla `tipo_ingreso`
--
ALTER TABLE `tipo_ingreso`
  ADD PRIMARY KEY (`ID_TI`);

--
-- Indices de la tabla `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`ID_USU`),
  ADD UNIQUE KEY `users_email_unique` (`USU_USU`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `gasto`
--
ALTER TABLE `gasto`
  MODIFY `ID_GST` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de la tabla `ingreso`
--
ALTER TABLE `ingreso`
  MODIFY `ID_IGR` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de la tabla `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `tipo_gasto`
--
ALTER TABLE `tipo_gasto`
  MODIFY `ID_TG` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `tipo_ingreso`
--
ALTER TABLE `tipo_ingreso`
  MODIFY `ID_TI` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `users`
--
ALTER TABLE `users`
  MODIFY `ID_USU` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
