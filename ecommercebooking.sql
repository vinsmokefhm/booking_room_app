-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 22 Feb 2023 pada 00.36
-- Versi server: 10.4.24-MariaDB
-- Versi PHP: 8.1.6

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `ecommercebooking`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `bookings`
--

CREATE TABLE `bookings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `time_from` datetime DEFAULT NULL,
  `time_to` datetime DEFAULT NULL,
  `additional_information` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` tinyint(4) NOT NULL,
  `customer_id` bigint(20) UNSIGNED NOT NULL,
  `room_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `categories`
--

CREATE TABLE `categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `countries`
--

CREATE TABLE `countries` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `shortcode` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `countries`
--

INSERT INTO `countries` (`id`, `name`, `shortcode`, `created_at`, `updated_at`) VALUES
(1, 'Afghanistan', 'AF', NULL, NULL),
(2, 'Albania', 'AL', NULL, NULL),
(3, 'Algeria', 'DZ', NULL, NULL),
(4, 'American Samoa', 'AS', NULL, NULL),
(5, 'Andorra', 'AD', NULL, NULL),
(6, 'Angola', 'AO', NULL, NULL),
(7, 'Anguilla', 'AI', NULL, NULL),
(8, 'Antarctica', 'AQ', NULL, NULL),
(9, 'Antigua and Barbuda', 'AG', NULL, NULL),
(10, 'Argentina', 'AR', NULL, NULL),
(11, 'Armenia', 'AM', NULL, NULL),
(12, 'Aruba', 'AW', NULL, NULL),
(13, 'Australia', 'AU', NULL, NULL),
(14, 'Austria', 'AT', NULL, NULL),
(15, 'Azerbaijan', 'AZ', NULL, NULL),
(16, 'Bahamas', 'BS', NULL, NULL),
(17, 'Bahrain', 'BH', NULL, NULL),
(18, 'Bangladesh', 'BD', NULL, NULL),
(19, 'Barbados', 'BB', NULL, NULL),
(20, 'Belarus', 'BY', NULL, NULL),
(21, 'Belgium', 'BE', NULL, NULL),
(22, 'Belize', 'BZ', NULL, NULL),
(23, 'Benin', 'BJ', NULL, NULL),
(24, 'Bermuda', 'BM', NULL, NULL),
(25, 'Bhutan', 'BT', NULL, NULL),
(26, 'Bolivia', 'BO', NULL, NULL),
(27, 'Bosnia and Herzegovina', 'BA', NULL, NULL),
(28, 'Botswana', 'BW', NULL, NULL),
(29, 'Bouvet Island', 'BV', NULL, NULL),
(30, 'Brazil', 'BR', NULL, NULL),
(31, 'British Antarctic Territory', 'BQ', NULL, NULL),
(32, 'British Indian Ocean Territory', 'IO', NULL, NULL),
(33, 'British Virgin Islands', 'VG', NULL, NULL),
(34, 'Brunei', 'BN', NULL, NULL),
(35, 'Bulgaria', 'BG', NULL, NULL),
(36, 'Burkina Faso', 'BF', NULL, NULL),
(37, 'Burundi', 'BI', NULL, NULL),
(38, 'Cambodia', 'KH', NULL, NULL),
(39, 'Cameroon', 'CM', NULL, NULL),
(40, 'Canada', 'CA', NULL, NULL),
(41, 'Canton and Enderbury Islands', 'CT', NULL, NULL),
(42, 'Cape Verde', 'CV', NULL, NULL),
(43, 'Cayman Islands', 'KY', NULL, NULL),
(44, 'Central African Republic', 'CF', NULL, NULL),
(45, 'Chad', 'TD', NULL, NULL),
(46, 'Chile', 'CL', NULL, NULL),
(47, 'China', 'CN', NULL, NULL),
(48, 'Christmas Island', 'CX', NULL, NULL),
(49, 'Cocos [Keeling] Islands', 'CC', NULL, NULL),
(50, 'Colombia', 'CO', NULL, NULL),
(51, 'Comoros', 'KM', NULL, NULL),
(52, 'Congo - Brazzaville', 'CG', NULL, NULL),
(53, 'Congo - Kinshasa', 'CD', NULL, NULL),
(54, 'Cook Islands', 'CK', NULL, NULL),
(55, 'Costa Rica', 'CR', NULL, NULL),
(56, 'Croatia', 'HR', NULL, NULL),
(57, 'Cuba', 'CU', NULL, NULL),
(58, 'Cyprus', 'CY', NULL, NULL),
(59, 'Czech Republic', 'CZ', NULL, NULL),
(60, 'Côte d’Ivoire', 'CI', NULL, NULL),
(61, 'Denmark', 'DK', NULL, NULL),
(62, 'Djibouti', 'DJ', NULL, NULL),
(63, 'Dominica', 'DM', NULL, NULL),
(64, 'Dominican Republic', 'DO', NULL, NULL),
(65, 'Dronning Maud Land', 'NQ', NULL, NULL),
(66, 'East Germany', 'DD', NULL, NULL),
(67, 'Ecuador', 'EC', NULL, NULL),
(68, 'Egypt', 'EG', NULL, NULL),
(69, 'El Salvador', 'SV', NULL, NULL),
(70, 'Equatorial Guinea', 'GQ', NULL, NULL),
(71, 'Eritrea', 'ER', NULL, NULL),
(72, 'Estonia', 'EE', NULL, NULL),
(73, 'Ethiopia', 'ET', NULL, NULL),
(74, 'Falkland Islands', 'FK', NULL, NULL),
(75, 'Faroe Islands', 'FO', NULL, NULL),
(76, 'Fiji', 'FJ', NULL, NULL),
(77, 'Finland', 'FI', NULL, NULL),
(78, 'France', 'FR', NULL, NULL),
(79, 'French Guiana', 'GF', NULL, NULL),
(80, 'French Polynesia', 'PF', NULL, NULL),
(81, 'French Southern Territories', 'TF', NULL, NULL),
(82, 'French Southern and Antarctic Territories', 'FQ', NULL, NULL),
(83, 'Gabon', 'GA', NULL, NULL),
(84, 'Gambia', 'GM', NULL, NULL),
(85, 'Georgia', 'GE', NULL, NULL),
(86, 'Germany', 'DE', NULL, NULL),
(87, 'Ghana', 'GH', NULL, NULL),
(88, 'Gibraltar', 'GI', NULL, NULL),
(89, 'Greece', 'GR', NULL, NULL),
(90, 'Greenland', 'GL', NULL, NULL),
(91, 'Grenada', 'GD', NULL, NULL),
(92, 'Guadeloupe', 'GP', NULL, NULL),
(93, 'Guam', 'GU', NULL, NULL),
(94, 'Guatemala', 'GT', NULL, NULL),
(95, 'Guernsey', 'GG', NULL, NULL),
(96, 'Guinea', 'GN', NULL, NULL),
(97, 'Guinea-Bissau', 'GW', NULL, NULL),
(98, 'Guyana', 'GY', NULL, NULL),
(99, 'Haiti', 'HT', NULL, NULL),
(100, 'Heard Island and McDonald Islands', 'HM', NULL, NULL),
(101, 'Honduras', 'HN', NULL, NULL),
(102, 'Hong Kong SAR China', 'HK', NULL, NULL),
(103, 'Hungary', 'HU', NULL, NULL),
(104, 'Iceland', 'IS', NULL, NULL),
(105, 'India', 'IN', NULL, NULL),
(106, 'Indonesia', 'ID', NULL, NULL),
(107, 'Iran', 'IR', NULL, NULL),
(108, 'Iraq', 'IQ', NULL, NULL),
(109, 'Ireland', 'IE', NULL, NULL),
(110, 'Isle of Man', 'IM', NULL, NULL),
(111, 'Israel', 'IL', NULL, NULL),
(112, 'Italy', 'IT', NULL, NULL),
(113, 'Jamaica', 'JM', NULL, NULL),
(114, 'Japan', 'JP', NULL, NULL),
(115, 'Jersey', 'JE', NULL, NULL),
(116, 'Johnston Island', 'JT', NULL, NULL),
(117, 'Jordan', 'JO', NULL, NULL),
(118, 'Kazakhstan', 'KZ', NULL, NULL),
(119, 'Kenya', 'KE', NULL, NULL),
(120, 'Kiribati', 'KI', NULL, NULL),
(121, 'Kuwait', 'KW', NULL, NULL),
(122, 'Kyrgyzstan', 'KG', NULL, NULL),
(123, 'Laos', 'LA', NULL, NULL),
(124, 'Latvia', 'LV', NULL, NULL),
(125, 'Lebanon', 'LB', NULL, NULL),
(126, 'Lesotho', 'LS', NULL, NULL),
(127, 'Liberia', 'LR', NULL, NULL),
(128, 'Libya', 'LY', NULL, NULL),
(129, 'Liechtenstein', 'LI', NULL, NULL),
(130, 'Lithuania', 'LT', NULL, NULL),
(131, 'Luxembourg', 'LU', NULL, NULL),
(132, 'Macau SAR China', 'MO', NULL, NULL),
(133, 'Macedonia', 'MK', NULL, NULL),
(134, 'Madagascar', 'MG', NULL, NULL),
(135, 'Malawi', 'MW', NULL, NULL),
(136, 'Malaysia', 'MY', NULL, NULL),
(137, 'Maldives', 'MV', NULL, NULL),
(138, 'Mali', 'ML', NULL, NULL),
(139, 'Malta', 'MT', NULL, NULL),
(140, 'Marshall Islands', 'MH', NULL, NULL),
(141, 'Martinique', 'MQ', NULL, NULL),
(142, 'Mauritania', 'MR', NULL, NULL),
(143, 'Mauritius', 'MU', NULL, NULL),
(144, 'Mayotte', 'YT', NULL, NULL),
(145, 'Metropolitan France', 'FX', NULL, NULL),
(146, 'Mexico', 'MX', NULL, NULL),
(147, 'Micronesia', 'FM', NULL, NULL),
(148, 'Midway Islands', 'MI', NULL, NULL),
(149, 'Moldova', 'MD', NULL, NULL),
(150, 'Monaco', 'MC', NULL, NULL),
(151, 'Mongolia', 'MN', NULL, NULL),
(152, 'Montenegro', 'ME', NULL, NULL),
(153, 'Montserrat', 'MS', NULL, NULL),
(154, 'Morocco', 'MA', NULL, NULL),
(155, 'Mozambique', 'MZ', NULL, NULL),
(156, 'Myanmar [Burma]', 'MM', NULL, NULL),
(157, 'Namibia', 'NA', NULL, NULL),
(158, 'Nauru', 'NR', NULL, NULL),
(159, 'Nepal', 'NP', NULL, NULL),
(160, 'Netherlands', 'NL', NULL, NULL),
(161, 'Netherlands Antilles', 'AN', NULL, NULL),
(162, 'Neutral Zone', 'NT', NULL, NULL),
(163, 'New Caledonia', 'NC', NULL, NULL),
(164, 'New Zealand', 'NZ', NULL, NULL),
(165, 'Nicaragua', 'NI', NULL, NULL),
(166, 'Niger', 'NE', NULL, NULL),
(167, 'Nigeria', 'NG', NULL, NULL),
(168, 'Niue', 'NU', NULL, NULL),
(169, 'Norfolk Island', 'NF', NULL, NULL),
(170, 'North Korea', 'KP', NULL, NULL),
(171, 'North Vietnam', 'VD', NULL, NULL),
(172, 'Northern Mariana Islands', 'MP', NULL, NULL),
(173, 'Norway', 'NO', NULL, NULL),
(174, 'Oman', 'OM', NULL, NULL),
(175, 'Pacific Islands Trust Territory', 'PC', NULL, NULL),
(176, 'Pakistan', 'PK', NULL, NULL),
(177, 'Palau', 'PW', NULL, NULL),
(178, 'Palestinian Territories', 'PS', NULL, NULL),
(179, 'Panama', 'PA', NULL, NULL),
(180, 'Panama Canal Zone', 'PZ', NULL, NULL),
(181, 'Papua New Guinea', 'PG', NULL, NULL),
(182, 'Paraguay', 'PY', NULL, NULL),
(183, 'People\'s Democratic Republic of Yemen', 'YD', NULL, NULL),
(184, 'Peru', 'PE', NULL, NULL),
(185, 'Philippines', 'PH', NULL, NULL),
(186, 'Pitcairn Islands', 'PN', NULL, NULL),
(187, 'Poland', 'PL', NULL, NULL),
(188, 'Portugal', 'PT', NULL, NULL),
(189, 'Puerto Rico', 'PR', NULL, NULL),
(190, 'Qatar', 'QA', NULL, NULL),
(191, 'Romania', 'RO', NULL, NULL),
(192, 'Russia', 'RU', NULL, NULL),
(193, 'Rwanda', 'RW', NULL, NULL),
(194, 'Réunion', 'RE', NULL, NULL),
(195, 'Saint Barthélemy', 'BL', NULL, NULL),
(196, 'Saint Helena', 'SH', NULL, NULL),
(197, 'Saint Kitts and Nevis', 'KN', NULL, NULL),
(198, 'Saint Lucia', 'LC', NULL, NULL),
(199, 'Saint Martin', 'MF', NULL, NULL),
(200, 'Saint Pierre and Miquelon', 'PM', NULL, NULL),
(201, 'Saint Vincent and the Grenadines', 'VC', NULL, NULL),
(202, 'Samoa', 'WS', NULL, NULL),
(203, 'San Marino', 'SM', NULL, NULL),
(204, 'Saudi Arabia', 'SA', NULL, NULL),
(205, 'Senegal', 'SN', NULL, NULL),
(206, 'Serbia', 'RS', NULL, NULL),
(207, 'Serbia and Montenegro', 'CS', NULL, NULL),
(208, 'Seychelles', 'SC', NULL, NULL),
(209, 'Sierra Leone', 'SL', NULL, NULL),
(210, 'Singapore', 'SG', NULL, NULL),
(211, 'Slovakia', 'SK', NULL, NULL),
(212, 'Slovenia', 'SI', NULL, NULL),
(213, 'Solomon Islands', 'SB', NULL, NULL),
(214, 'Somalia', 'SO', NULL, NULL),
(215, 'South Africa', 'ZA', NULL, NULL),
(216, 'South Georgia and the South Sandwich Islands', 'GS', NULL, NULL),
(217, 'South Korea', 'KR', NULL, NULL),
(218, 'Spain', 'ES', NULL, NULL),
(219, 'Sri Lanka', 'LK', NULL, NULL),
(220, 'Sudan', 'SD', NULL, NULL),
(221, 'Suriname', 'SR', NULL, NULL),
(222, 'Svalbard and Jan Mayen', 'SJ', NULL, NULL),
(223, 'Swaziland', 'SZ', NULL, NULL),
(224, 'Sweden', 'SE', NULL, NULL),
(225, 'Switzerland', 'CH', NULL, NULL),
(226, 'Syria', 'SY', NULL, NULL),
(227, 'São Tomé and Príncipe', 'ST', NULL, NULL),
(228, 'Taiwan', 'TW', NULL, NULL),
(229, 'Tajikistan', 'TJ', NULL, NULL),
(230, 'Tanzania', 'TZ', NULL, NULL),
(231, 'Thailand', 'TH', NULL, NULL),
(232, 'Timor-Leste', 'TL', NULL, NULL),
(233, 'Togo', 'TG', NULL, NULL),
(234, 'Tokelau', 'TK', NULL, NULL),
(235, 'Tonga', 'TO', NULL, NULL),
(236, 'Trinidad and Tobago', 'TT', NULL, NULL),
(237, 'Tunisia', 'TN', NULL, NULL),
(238, 'Turkey', 'TR', NULL, NULL),
(239, 'Turkmenistan', 'TM', NULL, NULL),
(240, 'Turks and Caicos Islands', 'TC', NULL, NULL),
(241, 'Tuvalu', 'TV', NULL, NULL),
(242, 'U.S. Minor Outlying Islands', 'UM', NULL, NULL),
(243, 'U.S. Miscellaneous Pacific Islands', 'PU', NULL, NULL),
(244, 'U.S. Virgin Islands', 'VI', NULL, NULL),
(245, 'Uganda', 'UG', NULL, NULL),
(246, 'Ukraine', 'UA', NULL, NULL),
(247, 'Union of Soviet Socialist Republics', 'SU', NULL, NULL),
(248, 'United Arab Emirates', 'AE', NULL, NULL),
(249, 'United Kingdom', 'GB', NULL, NULL),
(250, 'United States', 'US', NULL, NULL),
(251, 'Unknown or Invalid Region', 'ZZ', NULL, NULL),
(252, 'Uruguay', 'UY', NULL, NULL),
(253, 'Uzbekistan', 'UZ', NULL, NULL),
(254, 'Vanuatu', 'VU', NULL, NULL),
(255, 'Vatican City', 'VA', NULL, NULL),
(256, 'Venezuela', 'VE', NULL, NULL),
(257, 'Vietnam', 'VN', NULL, NULL),
(258, 'Wake Island', 'WK', NULL, NULL),
(259, 'Wallis and Futuna', 'WF', NULL, NULL),
(260, 'Western Sahara', 'EH', NULL, NULL),
(261, 'Yemen', 'YE', NULL, NULL),
(262, 'Zambia', 'ZM', NULL, NULL),
(263, 'Zimbabwe', 'ZW', NULL, NULL),
(264, 'Åland Islands', 'AX', NULL, NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `customers`
--

CREATE TABLE `customers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `first_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `address` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `country_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2013_03_31_072425_create_countries_table', 1),
(2, '2014_10_12_000000_create_users_table', 1),
(3, '2014_10_12_100000_create_password_resets_table', 1),
(4, '2019_08_19_000000_create_failed_jobs_table', 1),
(5, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(6, '2022_02_04_020715_create_permissions_table', 1),
(7, '2022_02_04_020803_create_roles_table', 1),
(8, '2022_02_04_020910_create_role_user_table', 1),
(9, '2022_02_04_021018_create_permission_role_table', 1),
(10, '2022_03_31_072925_create_customers_table', 1),
(11, '2022_03_31_073111_create_categories_table', 1),
(12, '2022_03_31_073243_create_rooms_table', 1),
(13, '2022_03_31_073333_create_bookings_table', 1);

-- --------------------------------------------------------

--
-- Struktur dari tabel `password_resets`
--

CREATE TABLE `password_resets` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `permissions`
--

CREATE TABLE `permissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `permissions`
--

INSERT INTO `permissions` (`id`, `title`, `created_at`, `updated_at`) VALUES
(1, 'user_management_access', NULL, NULL),
(2, 'user_management_create', NULL, NULL),
(3, 'user_management_edit', NULL, NULL),
(4, 'user_management_view', NULL, NULL),
(5, 'user_management_delete', NULL, NULL),
(6, 'permission_access', NULL, NULL),
(7, 'permission_create', NULL, NULL),
(8, 'permission_edit', NULL, NULL),
(9, 'permission_view', NULL, NULL),
(10, 'permission_delete', NULL, NULL),
(11, 'role_access', NULL, NULL),
(12, 'role_create', NULL, NULL),
(13, 'role_edit', NULL, NULL),
(14, 'role_view', NULL, NULL),
(15, 'role_delete', NULL, NULL),
(16, 'user_access', NULL, NULL),
(17, 'user_create', NULL, NULL),
(18, 'user_edit', NULL, NULL),
(19, 'user_view', NULL, NULL),
(20, 'user_delete', NULL, NULL),
(21, 'country_access', NULL, NULL),
(22, 'country_create', NULL, NULL),
(23, 'country_edit', NULL, NULL),
(24, 'country_view', NULL, NULL),
(25, 'country_delete', NULL, NULL),
(26, 'category_access', NULL, NULL),
(27, 'category_create', NULL, NULL),
(28, 'category_edit', NULL, NULL),
(29, 'category_view', NULL, NULL),
(30, 'category_delete', NULL, NULL),
(31, 'room_access', NULL, NULL),
(32, 'room_create', NULL, NULL),
(33, 'room_edit', NULL, NULL),
(34, 'room_view', NULL, NULL),
(35, 'room_delete', NULL, NULL),
(36, 'customer_access', NULL, NULL),
(37, 'customer_create', NULL, NULL),
(38, 'customer_edit', NULL, NULL),
(39, 'customer_view', NULL, NULL),
(40, 'customer_delete', NULL, NULL),
(41, 'booking_access', NULL, NULL),
(42, 'booking_create', NULL, NULL),
(43, 'booking_edit', NULL, NULL),
(44, 'booking_view', NULL, NULL),
(45, 'booking_delete', NULL, NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `permission_role`
--

CREATE TABLE `permission_role` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `permission_id` bigint(20) UNSIGNED DEFAULT NULL,
  `role_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `permission_role`
--

INSERT INTO `permission_role` (`id`, `permission_id`, `role_id`, `created_at`, `updated_at`) VALUES
(1, 1, 1, NULL, NULL),
(2, 2, 1, NULL, NULL),
(3, 3, 1, NULL, NULL),
(4, 4, 1, NULL, NULL),
(5, 5, 1, NULL, NULL),
(6, 6, 1, NULL, NULL),
(7, 7, 1, NULL, NULL),
(8, 8, 1, NULL, NULL),
(9, 9, 1, NULL, NULL),
(10, 10, 1, NULL, NULL),
(11, 11, 1, NULL, NULL),
(12, 12, 1, NULL, NULL),
(13, 13, 1, NULL, NULL),
(14, 14, 1, NULL, NULL),
(15, 15, 1, NULL, NULL),
(16, 16, 1, NULL, NULL),
(17, 17, 1, NULL, NULL),
(18, 18, 1, NULL, NULL),
(19, 19, 1, NULL, NULL),
(20, 20, 1, NULL, NULL),
(21, 21, 1, NULL, NULL),
(22, 22, 1, NULL, NULL),
(23, 23, 1, NULL, NULL),
(24, 24, 1, NULL, NULL),
(25, 25, 1, NULL, NULL),
(26, 26, 1, NULL, NULL),
(27, 27, 1, NULL, NULL),
(28, 28, 1, NULL, NULL),
(29, 29, 1, NULL, NULL),
(30, 30, 1, NULL, NULL),
(31, 31, 1, NULL, NULL),
(32, 32, 1, NULL, NULL),
(33, 33, 1, NULL, NULL),
(34, 34, 1, NULL, NULL),
(35, 35, 1, NULL, NULL),
(36, 36, 1, NULL, NULL),
(37, 37, 1, NULL, NULL),
(38, 38, 1, NULL, NULL),
(39, 39, 1, NULL, NULL),
(40, 40, 1, NULL, NULL),
(41, 41, 1, NULL, NULL),
(42, 42, 1, NULL, NULL),
(43, 43, 1, NULL, NULL),
(44, 44, 1, NULL, NULL),
(45, 45, 1, NULL, NULL),
(46, 1, 2, NULL, NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `roles`
--

CREATE TABLE `roles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `roles`
--

INSERT INTO `roles` (`id`, `title`, `created_at`, `updated_at`) VALUES
(1, 'admin', NULL, NULL),
(2, 'user', NULL, NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `role_user`
--

CREATE TABLE `role_user` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `role_id` bigint(20) UNSIGNED DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `role_user`
--

INSERT INTO `role_user` (`id`, `role_id`, `user_id`, `created_at`, `updated_at`) VALUES
(1, 1, 1, NULL, NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `rooms`
--

CREATE TABLE `rooms` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `room_number` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `floor` int(11) DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `price` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `capacity` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `category_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'admin', 'admin@example.com', NULL, '$2y$10$BbPnNQ1w1bzKqW8RPZz11ugoTH56syiB/W3Ls4fVuNgR0yj0CPxp.', NULL, NULL, NULL);

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `bookings`
--
ALTER TABLE `bookings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `bookings_customer_id_foreign` (`customer_id`),
  ADD KEY `bookings_room_id_foreign` (`room_id`),
  ADD KEY `bookings_deleted_at_index` (`deleted_at`);

--
-- Indeks untuk tabel `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `categories_slug_unique` (`slug`);

--
-- Indeks untuk tabel `countries`
--
ALTER TABLE `countries`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `customers_country_id_foreign` (`country_id`),
  ADD KEY `customers_deleted_at_index` (`deleted_at`);

--
-- Indeks untuk tabel `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indeks untuk tabel `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `password_resets`
--
ALTER TABLE `password_resets`
  ADD KEY `password_resets_email_index` (`email`);

--
-- Indeks untuk tabel `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `permission_role`
--
ALTER TABLE `permission_role`
  ADD PRIMARY KEY (`id`),
  ADD KEY `permission_role_permission_id_foreign` (`permission_id`),
  ADD KEY `permission_role_role_id_foreign` (`role_id`);

--
-- Indeks untuk tabel `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indeks untuk tabel `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `role_user`
--
ALTER TABLE `role_user`
  ADD PRIMARY KEY (`id`),
  ADD KEY `role_user_role_id_foreign` (`role_id`),
  ADD KEY `role_user_user_id_foreign` (`user_id`);

--
-- Indeks untuk tabel `rooms`
--
ALTER TABLE `rooms`
  ADD PRIMARY KEY (`id`),
  ADD KEY `rooms_category_id_foreign` (`category_id`),
  ADD KEY `rooms_deleted_at_index` (`deleted_at`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `bookings`
--
ALTER TABLE `bookings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `countries`
--
ALTER TABLE `countries`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=265;

--
-- AUTO_INCREMENT untuk tabel `customers`
--
ALTER TABLE `customers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT untuk tabel `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=46;

--
-- AUTO_INCREMENT untuk tabel `permission_role`
--
ALTER TABLE `permission_role`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=47;

--
-- AUTO_INCREMENT untuk tabel `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT untuk tabel `role_user`
--
ALTER TABLE `role_user`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `rooms`
--
ALTER TABLE `rooms`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `bookings`
--
ALTER TABLE `bookings`
  ADD CONSTRAINT `bookings_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `bookings_room_id_foreign` FOREIGN KEY (`room_id`) REFERENCES `rooms` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `customers`
--
ALTER TABLE `customers`
  ADD CONSTRAINT `customers_country_id_foreign` FOREIGN KEY (`country_id`) REFERENCES `countries` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `permission_role`
--
ALTER TABLE `permission_role`
  ADD CONSTRAINT `permission_role_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `permission_role_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `role_user`
--
ALTER TABLE `role_user`
  ADD CONSTRAINT `role_user_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_user_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `rooms`
--
ALTER TABLE `rooms`
  ADD CONSTRAINT `rooms_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
