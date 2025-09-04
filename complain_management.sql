-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: mysql-latest
-- Generation Time: Aug 25, 2025 at 03:34 PM
-- Server version: 9.4.0
-- PHP Version: 8.2.29

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `complain_management`
--

-- --------------------------------------------------------

--
-- Table structure for table `attachments`
--

CREATE TABLE `attachments` (
  `id` bigint UNSIGNED NOT NULL,
  `complaint_id` bigint UNSIGNED NOT NULL,
  `original_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `file_size` int NOT NULL,
  `path` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `uuid`, `name`, `description`, `created_at`, `updated_at`) VALUES
(1, 'dfc46b8d-cc06-49be-84a3-a523077ab31c', 'Classroom Issues', NULL, '2025-08-25 15:18:57', '2025-08-25 15:18:57'),
(2, 'ee38cd3e-6e29-4f83-a355-26add908335e', 'Library Services', NULL, '2025-08-25 15:18:57', '2025-08-25 15:18:57'),
(3, '41c27922-7262-46a5-9280-5718ac1d72f3', 'Examination & Results', NULL, '2025-08-25 15:18:57', '2025-08-25 15:18:57'),
(4, 'b2a9c866-59d1-4b16-8f0a-0e828028452a', 'Faculty/Teacher Behavior', NULL, '2025-08-25 15:18:57', '2025-08-25 15:18:57'),
(5, '93fcf4c7-9353-4e76-9a37-f64bb3ca01a2', 'Administrative Services', NULL, '2025-08-25 15:18:57', '2025-08-25 15:18:57'),
(6, '3b8558ed-a7e5-4eee-b557-4b504f0251ff', 'Hostel & Accommodation', NULL, '2025-08-25 15:18:57', '2025-08-25 15:18:57'),
(7, '0ce6691e-2df6-41cf-89c4-a1deb9508e77', 'Cafeteria & Food Quality', NULL, '2025-08-25 15:18:57', '2025-08-25 15:18:57'),
(8, '9ae19962-bd3a-407f-8790-e7e4a333048c', 'Transport & Bus Service', NULL, '2025-08-25 15:18:57', '2025-08-25 15:18:57'),
(9, '0721ad90-f069-4895-afba-c2a7368d8722', 'Laboratory Equipment', NULL, '2025-08-25 15:18:57', '2025-08-25 15:18:57'),
(10, '11a39d93-a6be-4345-90d7-5401aac6f7ba', 'Internet & WiFi', NULL, '2025-08-25 15:18:57', '2025-08-25 15:18:57'),
(11, 'e26482ee-5c4f-46f1-a5c4-74f782f01df0', 'Security & Safety', NULL, '2025-08-25 15:18:57', '2025-08-25 15:18:57'),
(12, 'df092516-2733-4f3c-9c9f-59f5b0f78ac1', 'Scholarship & Financial Aid', NULL, '2025-08-25 15:18:57', '2025-08-25 15:18:57'),
(13, '0f3ef42a-ef33-41b3-a755-a87e975656e5', 'Course Registration', NULL, '2025-08-25 15:18:57', '2025-08-25 15:18:57'),
(14, '9d075a06-938a-4b85-bedc-f03c9e0f5691', 'Tuition Fees & Payments', NULL, '2025-08-25 15:18:57', '2025-08-25 15:18:57'),
(15, '03acf011-28a4-49a3-bab2-56c5a394db57', 'Harassment or Misconduct', NULL, '2025-08-25 15:18:57', '2025-08-25 15:18:57'),
(16, '00b1ea10-dbff-4e93-b1c4-dd4d5d3ed48a', 'Health Center', NULL, '2025-08-25 15:18:57', '2025-08-25 15:18:57'),
(17, 'b1e3d9f9-7a5c-463c-9997-5fd8c4437a54', 'Extracurricular Activities', NULL, '2025-08-25 15:18:57', '2025-08-25 15:18:57'),
(18, 'a827df21-b424-43b1-9bd1-1f275253daed', 'IT & Technical Support', NULL, '2025-08-25 15:18:57', '2025-08-25 15:18:57'),
(19, 'd30226d5-0728-4202-82f2-859b5962d6ec', 'Cleanliness & Maintenance', NULL, '2025-08-25 15:18:57', '2025-08-25 15:18:57'),
(20, 'f743019b-d860-4d33-ad03-011ebae6959e', 'Others', NULL, '2025-08-25 15:18:57', '2025-08-25 15:18:57');

-- --------------------------------------------------------

--
-- Table structure for table `comments`
--

CREATE TABLE `comments` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `complaint_id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `comment` varchar(5000) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `comments`
--

INSERT INTO `comments` (`id`, `uuid`, `complaint_id`, `user_id`, `comment`, `created_at`, `updated_at`) VALUES
(1, 'fb1ffc6e-af23-4cfe-a1c3-83f666c2b6c7', 48, 17, 'Quia ratione commodi nostrum sint occaecati veniam. Omnis repellat deleniti qui quia harum quia labore.', '2025-08-25 15:19:00', '2025-08-25 15:19:00'),
(2, '33db7e92-b81c-4468-a09e-b48149902cff', 98, 38, 'Et at dolores necessitatibus est consectetur voluptatem. Consequatur sint in ab quidem amet optio. Esse illum in unde aut accusamus ut.', '2025-08-25 15:19:00', '2025-08-25 15:19:00'),
(3, '590a15d5-31cb-4c8c-a668-02f749d07624', 11, 9, 'Et corporis dolorum alias est quibusdam. Vel excepturi pariatur unde porro sequi beatae dolores. Consequatur ipsum quia nam voluptatum accusantium cupiditate error.', '2025-08-25 15:19:00', '2025-08-25 15:19:00'),
(4, '072a69b0-7a08-4098-b1ce-b0148b7edda8', 56, 27, 'Sit neque saepe molestiae tempora qui. Vitae sed consequatur commodi.', '2025-08-25 15:19:00', '2025-08-25 15:19:00'),
(5, '5c0460a2-6ac0-42f6-9064-b6c1c0693b0a', 29, 1, 'Consequuntur reprehenderit quia voluptas odio asperiores ut corporis. Et qui magni vel sapiente.', '2025-08-25 15:19:00', '2025-08-25 15:19:00'),
(6, '0e5a7252-f7ff-4914-89f8-87da8043f5f8', 89, 13, 'Praesentium voluptas placeat sapiente nemo recusandae aliquam. Facilis quidem recusandae ea modi nobis suscipit.', '2025-08-25 15:19:00', '2025-08-25 15:19:00'),
(7, '2655502b-1bfa-45bd-a8a3-592b216f427a', 35, 45, 'Eaque impedit omnis optio corrupti. Et sunt culpa molestiae.', '2025-08-25 15:19:00', '2025-08-25 15:19:00'),
(8, '18e570c4-5d3d-48cd-8923-c0c0f225255b', 40, 40, 'Nostrum fugiat debitis nihil quos atque veritatis rerum. Quidem nostrum corporis corporis modi.', '2025-08-25 15:19:00', '2025-08-25 15:19:00'),
(9, '5849c907-0ec6-4e22-a7dc-c4f2940deee2', 40, 29, 'Eum qui dolores voluptate aut totam. Et rerum qui et culpa et minima dignissimos.', '2025-08-25 15:19:00', '2025-08-25 15:19:00'),
(10, '1f28d61d-c8db-4907-bc22-91965b4ecdd3', 82, 28, 'Nostrum nihil ut illo vitae non ex. Fugiat est sint asperiores voluptatem est qui excepturi.', '2025-08-25 15:19:00', '2025-08-25 15:19:00'),
(11, 'ef45e839-7560-4eee-9eeb-dd735d30c5f8', 56, 50, 'Earum adipisci veniam nihil non ut. Culpa voluptatem qui nihil ut mollitia delectus. Nemo numquam et ratione nobis eveniet libero.', '2025-08-25 15:19:00', '2025-08-25 15:19:00'),
(12, 'eb083d3b-3d34-4452-8acf-4238081d90a4', 71, 17, 'Aut officia aperiam qui aliquid. Adipisci in qui soluta quas iusto quia tempore. Qui maxime hic et impedit odio.', '2025-08-25 15:19:00', '2025-08-25 15:19:00'),
(13, '7836ecae-42a0-46f8-b311-40c330fa0a09', 34, 23, 'Quis illo non explicabo et corrupti ut odit. Tempore tempore est delectus neque saepe.', '2025-08-25 15:19:00', '2025-08-25 15:19:00'),
(14, '55e4fa55-4326-4b89-9ec8-cce701cc1d99', 29, 28, 'Nobis quaerat corrupti laudantium ducimus voluptatem dignissimos id quod. Tenetur voluptas qui excepturi sed sint.', '2025-08-25 15:19:00', '2025-08-25 15:19:00'),
(15, 'c7d6b134-d694-49e5-83e5-ee8855e8b169', 56, 24, 'Quas est natus non blanditiis. Dolor quo pariatur quia quia facilis eveniet nemo.', '2025-08-25 15:19:00', '2025-08-25 15:19:00'),
(16, '429db2d6-91ad-450f-8f9f-bf61e7d057b8', 31, 14, 'Necessitatibus et quaerat molestiae aut ratione dicta. Voluptatibus et non asperiores qui accusamus voluptatem quae magnam.', '2025-08-25 15:19:00', '2025-08-25 15:19:00'),
(17, '09052bfc-13fe-4acb-a1f0-52f200651d0f', 29, 39, 'Earum eos et earum quo provident. Tenetur aut asperiores qui dolorem eos et temporibus. Harum voluptates dicta voluptatem occaecati eligendi esse consectetur cum.', '2025-08-25 15:19:00', '2025-08-25 15:19:00'),
(18, '8ac06045-d185-4393-aca8-0be2a338c190', 59, 47, 'Ducimus sed molestias voluptatem eius maiores id. Voluptas ad quos omnis sit cum. Facilis sequi dolorem consectetur quas quisquam alias aperiam.', '2025-08-25 15:19:00', '2025-08-25 15:19:00'),
(19, '96673a98-0074-4b81-b438-ca9d8cd03c92', 93, 27, 'Ut molestias eos commodi voluptas accusamus aut. Aut veniam et quod ut in.', '2025-08-25 15:19:00', '2025-08-25 15:19:00'),
(20, '09df6dd5-e291-4b36-af07-00ae2b4d8467', 17, 37, 'Aliquam saepe praesentium nemo natus ipsum saepe quo. Libero voluptates cupiditate consequatur et rerum voluptatem amet.', '2025-08-25 15:19:00', '2025-08-25 15:19:00'),
(21, '9f5df249-35ac-4dae-9e6b-0de4c20f6c5d', 67, 30, 'Pariatur aut sunt esse molestias. Mollitia rerum perferendis officia.', '2025-08-25 15:19:00', '2025-08-25 15:19:00'),
(22, 'c1fd2c34-c5a1-47b6-a7d7-474bd2fc5f85', 82, 4, 'Molestiae qui nobis voluptatem optio quaerat. Soluta nihil molestiae et alias.', '2025-08-25 15:19:00', '2025-08-25 15:19:00'),
(23, '637b269e-aaef-4650-8d87-903ffa223c6d', 81, 25, 'Et at consequatur assumenda exercitationem vero quam quae. Libero suscipit quia laudantium dolor quia et. Eveniet ad et quibusdam voluptatem omnis.', '2025-08-25 15:19:00', '2025-08-25 15:19:00'),
(24, '2ecdf31a-0151-4f69-82cd-32bd89c6dd4e', 61, 32, 'Tempore dolorem quam consequatur quia amet laudantium rerum necessitatibus. Voluptatibus ab ullam voluptas ullam voluptas rerum iure.', '2025-08-25 15:19:00', '2025-08-25 15:19:00'),
(25, '0b3cd71d-8da4-4e08-99d4-cc8106f6c626', 45, 21, 'Pariatur autem ea molestiae voluptatem tempore sit. Quos doloribus rerum quia saepe. Qui distinctio aliquam sed rerum odit et possimus tempore.', '2025-08-25 15:19:00', '2025-08-25 15:19:00'),
(26, '872522bf-bd3c-41a0-8a21-0e8766adc815', 61, 4, 'Earum qui aliquam aliquam sit. Laboriosam vitae earum aut est et possimus.', '2025-08-25 15:19:00', '2025-08-25 15:19:00'),
(27, 'da40b15f-403c-4918-baf0-e70586b7b1c6', 19, 43, 'Et soluta quod omnis qui. Odio cumque est commodi doloribus ut.', '2025-08-25 15:19:00', '2025-08-25 15:19:00'),
(28, 'eea622ac-87f3-4ca6-9b21-681670929fb5', 21, 37, 'Corporis sed reiciendis voluptatem maiores. Corrupti hic assumenda nihil optio aut deserunt quibusdam.', '2025-08-25 15:19:00', '2025-08-25 15:19:00'),
(29, '766206c3-3c64-42ed-b340-93099487fe43', 67, 6, 'Quod voluptates dolores eos suscipit eum ut inventore. Eum exercitationem ex cum ipsam dolores qui.', '2025-08-25 15:19:00', '2025-08-25 15:19:00'),
(30, '9701c0c1-912a-4b48-be9e-e9d404960617', 38, 5, 'Excepturi ut repellat voluptas delectus amet vel dolor et. Minima quia consequatur consequuntur amet.', '2025-08-25 15:19:00', '2025-08-25 15:19:00'),
(31, '347d19b2-b47a-40d0-8f94-a150606f2798', 78, 31, 'Velit blanditiis reprehenderit voluptatem voluptatem voluptatem voluptatem animi. Pariatur aperiam dicta placeat et unde.', '2025-08-25 15:19:00', '2025-08-25 15:19:00'),
(32, 'f1d5095c-cc0e-4f5b-83fc-0f7dfe49ecfa', 55, 46, 'Consequuntur at impedit unde consectetur. Repudiandae ipsam quo eum ut velit.', '2025-08-25 15:19:00', '2025-08-25 15:19:00'),
(33, 'da073a7f-a826-411b-b952-2c15422e40e3', 97, 49, 'Rerum qui sequi rerum dolore dicta perferendis provident. Dolor aperiam et ut.', '2025-08-25 15:19:00', '2025-08-25 15:19:00'),
(34, '7f788970-730b-4786-9624-94815d995eb3', 78, 30, 'Quae unde quis ipsam amet quis omnis omnis. Qui et vitae autem fugit animi tempore quia. Qui nam sit est ullam totam.', '2025-08-25 15:19:00', '2025-08-25 15:19:00'),
(35, '986279c7-332d-42fc-8d84-ca81f829a8bf', 27, 48, 'Tempore nisi nostrum dolores quidem. Quia quis est repellendus voluptatem nostrum aspernatur aliquam. Aliquid doloribus vitae odit rerum tempore rerum quae deleniti.', '2025-08-25 15:19:00', '2025-08-25 15:19:00'),
(36, '7f3f6891-2fdd-4f3f-8099-41fcd5bc7479', 40, 37, 'Quibusdam similique consequatur earum dolorem soluta voluptatem. Dolore sequi inventore cupiditate. Perspiciatis et hic est perspiciatis ratione.', '2025-08-25 15:19:00', '2025-08-25 15:19:00'),
(37, 'f14d7e8b-c7a1-4fbd-a3b0-194b152abc32', 93, 44, 'Maxime minima facere id dolore fugiat ullam consequatur. Est facilis omnis tempora hic fuga ducimus. Explicabo voluptatum fugit nisi consequatur.', '2025-08-25 15:19:00', '2025-08-25 15:19:00'),
(38, '0a24ec04-a5b3-4d61-8c6f-e7773b2dba75', 10, 16, 'Voluptates corporis est blanditiis ab sit pariatur error. Aliquid repellendus ut et voluptatem ducimus inventore molestias. Quod est error ex qui est blanditiis at.', '2025-08-25 15:19:00', '2025-08-25 15:19:00'),
(39, 'e60af65f-e32d-405e-92ed-1123dddcc335', 34, 19, 'Enim cum tenetur officia amet. Est sequi maxime dolorum ut aperiam.', '2025-08-25 15:19:00', '2025-08-25 15:19:00'),
(40, 'a1991f46-e6ee-4227-a1e4-8128d2acaf2a', 15, 21, 'Beatae fugit et hic. Fuga aut doloribus sed quis libero et ex numquam. Nulla possimus ad facere sit quisquam.', '2025-08-25 15:19:00', '2025-08-25 15:19:00'),
(41, '07c57522-6dd0-4bb8-8b16-79cfc18a9ce4', 40, 31, 'Sed nemo sunt sit quaerat repudiandae. Et ea omnis est maiores sed. At qui quis labore.', '2025-08-25 15:19:00', '2025-08-25 15:19:00'),
(42, '79724b69-25a9-4f99-bb28-9c77ae64b41c', 36, 5, 'Quibusdam rem qui quo et asperiores consectetur. Facilis reprehenderit provident voluptates ad ut illum fuga. Et voluptate autem quia eum inventore quidem minus.', '2025-08-25 15:19:00', '2025-08-25 15:19:00'),
(43, 'ac31d198-c6b3-4290-9d5e-2c0c6b106607', 14, 22, 'Voluptatem ut fuga numquam aut aut eos porro. Consequatur quidem corporis et. Non corrupti quo explicabo tempora deleniti.', '2025-08-25 15:19:00', '2025-08-25 15:19:00'),
(44, '37aa5e8b-6992-4bca-aaa8-c37d58ea47fc', 97, 33, 'Ducimus ut iure iste. In dolor ratione a est tenetur eligendi eius.', '2025-08-25 15:19:00', '2025-08-25 15:19:00'),
(45, 'b3d78276-3a3d-4bb9-8e30-53f2d310ae0f', 47, 15, 'Est reiciendis laboriosam dolore similique omnis voluptas sed rem. Ut deserunt tenetur aut porro laboriosam non quidem.', '2025-08-25 15:19:00', '2025-08-25 15:19:00'),
(46, '4bc267ce-5d69-4685-99f9-69c1f56b7e80', 32, 50, 'Facere est sed omnis placeat. Rerum sed ipsa at vel. Corporis consequatur modi incidunt aut quo.', '2025-08-25 15:19:00', '2025-08-25 15:19:00'),
(47, 'e5c189f1-bbe2-46eb-905f-6210e66732bb', 28, 37, 'Nobis iusto repudiandae saepe. Facilis assumenda velit ullam sequi debitis eos. Fugit delectus ut omnis qui fuga debitis inventore.', '2025-08-25 15:19:00', '2025-08-25 15:19:00'),
(48, 'c687bf6b-7bc9-436e-a060-ab33861ad8ae', 34, 16, 'Rerum consequatur nesciunt aliquid voluptates ut quasi. Sed fugiat adipisci illum dolores pariatur. Dicta consequatur et laudantium et velit maiores ipsum.', '2025-08-25 15:19:00', '2025-08-25 15:19:00'),
(49, '27d64eec-6109-4886-a694-df8b747988f8', 12, 32, 'Pariatur laudantium voluptatem fugit vitae. Atque maxime quidem dicta repellat ducimus. Eum aliquid optio voluptatem excepturi sit qui et deserunt.', '2025-08-25 15:19:00', '2025-08-25 15:19:00'),
(50, '3bf1abff-fd34-4bb8-913c-c727e5043ecd', 75, 50, 'Aperiam et neque non laudantium. Quos aut quia modi a. Consequatur et nihil culpa dolorem sed.', '2025-08-25 15:19:00', '2025-08-25 15:19:00'),
(51, 'e60a236f-26d2-4152-9263-76a206481299', 68, 29, 'Corporis sapiente consequatur et laboriosam. Aliquam in qui et.', '2025-08-25 15:19:00', '2025-08-25 15:19:00'),
(52, '6d28fbde-487a-4a33-bc46-9a9819a2a714', 7, 19, 'Officiis dolores id unde reprehenderit. Adipisci quaerat quis est sit. Aliquid odit in qui mollitia et.', '2025-08-25 15:19:00', '2025-08-25 15:19:00'),
(53, '8f1da559-a725-4752-852a-7190354b70ba', 72, 31, 'Est aliquid officia ullam nulla laborum. Beatae excepturi pariatur consequatur quidem ut.', '2025-08-25 15:19:00', '2025-08-25 15:19:00'),
(54, 'faa50074-8db4-4e49-9f16-24d43b18b371', 91, 49, 'Corporis at aspernatur corrupti similique. Ullam beatae nam autem et magnam iure.', '2025-08-25 15:19:00', '2025-08-25 15:19:00'),
(55, 'a51e2f21-e516-45a2-a7fe-4927440235be', 12, 24, 'Autem voluptatem quasi labore qui. Autem voluptas ipsum libero voluptas est.', '2025-08-25 15:19:00', '2025-08-25 15:19:00'),
(56, '10a19805-8e8a-4417-a4cb-753401f306fa', 67, 3, 'Fugit voluptatem qui consequatur perferendis quasi consectetur. Ut vel recusandae incidunt similique nemo.', '2025-08-25 15:19:00', '2025-08-25 15:19:00'),
(57, '8b8dd721-77bf-4454-b665-fe341c502b66', 34, 8, 'Dolorem consectetur omnis quo incidunt odio dolorem. Molestiae maxime molestias dolorem dolore omnis. Vel dolorum maiores et itaque.', '2025-08-25 15:19:00', '2025-08-25 15:19:00'),
(58, '6a9a6beb-ad66-4927-bfb2-08868d85952a', 51, 46, 'Asperiores repudiandae magni nesciunt libero illo cum ut. Libero dolor et similique sit ducimus voluptatibus. Commodi molestiae consequuntur dicta doloremque suscipit aliquam.', '2025-08-25 15:19:00', '2025-08-25 15:19:00'),
(59, '7b5f96d1-bb25-416f-8d9a-a4919a2c4ecb', 43, 25, 'Qui error vel repellat mollitia beatae maiores dolor. Ullam quo et asperiores sit et accusamus. Dolorum ut enim qui eius quidem nobis ex.', '2025-08-25 15:19:01', '2025-08-25 15:19:01'),
(60, 'a1d9d817-262c-4ec6-94d1-770387c14105', 15, 43, 'Id voluptas cupiditate dolorum quidem accusantium. Velit eligendi distinctio hic et voluptatibus quam quas id.', '2025-08-25 15:19:01', '2025-08-25 15:19:01'),
(61, '1f19b5e4-092e-4850-b6df-c19291f4d15a', 16, 17, 'Et vel consequatur aliquam laborum. Laudantium unde officia et at id.', '2025-08-25 15:19:01', '2025-08-25 15:19:01'),
(62, '7aaae223-f25c-4c97-8323-5b28e42bc17e', 94, 46, 'Dolor nesciunt provident doloremque et. Eos qui dolor est accusamus velit mollitia. Adipisci et voluptatibus sint et.', '2025-08-25 15:19:01', '2025-08-25 15:19:01'),
(63, 'b7baa1ed-7f2c-4cbe-8d8f-9e72fd0d48a4', 96, 35, 'Ipsa occaecati assumenda est necessitatibus omnis commodi. Velit beatae illo modi iusto aliquam velit nesciunt quibusdam.', '2025-08-25 15:19:01', '2025-08-25 15:19:01'),
(64, 'c2cc42eb-9d7f-4949-87c4-5eec49939e97', 45, 49, 'Harum dolores voluptatem asperiores qui quam qui ipsa eos. Debitis quo suscipit repellat dolor ut. Eum est corporis dolor cum quasi voluptatem cumque deleniti.', '2025-08-25 15:19:01', '2025-08-25 15:19:01'),
(65, '6d19d2b1-63fa-4d75-94c4-2cb445ed3516', 28, 38, 'Deleniti ullam modi quidem similique fugiat. Aut maiores aut dolorum possimus quae ratione libero. Soluta quia animi nesciunt placeat enim modi alias sint.', '2025-08-25 15:19:01', '2025-08-25 15:19:01'),
(66, '46521304-3b64-426b-a175-f10d523dadbc', 86, 12, 'Quaerat qui nisi sed qui quas quidem rerum. Veritatis ipsam incidunt corrupti maiores. Inventore mollitia aut reiciendis animi omnis molestias illo commodi.', '2025-08-25 15:19:01', '2025-08-25 15:19:01'),
(67, 'a553dcc3-e1b5-4a05-ade8-e497c1182b37', 26, 21, 'Adipisci recusandae ut qui repudiandae molestiae incidunt. Asperiores dolores quidem libero et praesentium.', '2025-08-25 15:19:01', '2025-08-25 15:19:01'),
(68, '072b70d8-d8ba-455c-92db-afed907d571e', 94, 14, 'Id commodi inventore perferendis est voluptatibus. Aut hic dolor exercitationem mollitia provident quod aliquid.', '2025-08-25 15:19:01', '2025-08-25 15:19:01'),
(69, '6d295f5d-6e30-49fe-b041-791c2ff1becc', 100, 20, 'Minus est necessitatibus iusto aspernatur totam. Dolorum cum dolorum expedita et ullam rerum assumenda.', '2025-08-25 15:19:01', '2025-08-25 15:19:01'),
(70, 'a4c8a43e-b27a-445c-a50c-5fc30bf59c0d', 56, 5, 'Molestias cumque saepe praesentium dolor inventore voluptatem eaque. Atque quo explicabo facere.', '2025-08-25 15:19:01', '2025-08-25 15:19:01'),
(71, '90a66c0c-1ab7-4745-b90f-c75c44fee361', 25, 40, 'Nihil aut repellat cupiditate nostrum. Odio eaque corporis aut animi sed tempora.', '2025-08-25 15:19:01', '2025-08-25 15:19:01'),
(72, 'e0464870-349c-4924-92c3-c3742f46de3c', 41, 2, 'Voluptatum perspiciatis sunt sequi possimus nobis. Dicta explicabo autem sit quia optio. Alias ratione soluta earum hic accusantium consectetur dolorem.', '2025-08-25 15:19:01', '2025-08-25 15:19:01'),
(73, '59ddf9a9-acc4-44af-8fce-92cbea5e7c4b', 19, 39, 'Quia ut repellendus in culpa. Enim explicabo dolorem voluptas perspiciatis voluptas porro. Sed optio quia voluptatem eveniet.', '2025-08-25 15:19:01', '2025-08-25 15:19:01'),
(74, '39d19642-d1bf-4561-aed9-211db676879a', 89, 35, 'Corporis aut ullam distinctio nulla corrupti. Repudiandae expedita aspernatur commodi quos tempore fuga placeat.', '2025-08-25 15:19:01', '2025-08-25 15:19:01'),
(75, '02fe7872-b116-4242-afa7-9e8f07ad8568', 50, 48, 'Et cum debitis ut qui laboriosam et quia. Quibusdam similique rem voluptates voluptatem rerum molestiae.', '2025-08-25 15:19:01', '2025-08-25 15:19:01'),
(76, '6c480a63-4b06-4cdb-bac0-ef3f7be2ac9d', 15, 1, 'Vel dignissimos explicabo iusto velit deserunt molestiae aut quia. Sunt architecto repellendus modi facilis.', '2025-08-25 15:19:01', '2025-08-25 15:19:01'),
(77, '415497d8-0400-47bb-bd20-42dbc777b472', 87, 11, 'Nisi voluptatibus aut magni. Dolorum animi aperiam consequatur quaerat voluptate quo aut. Illo totam expedita et dolorem.', '2025-08-25 15:19:01', '2025-08-25 15:19:01'),
(78, '0f90a681-a839-48b7-9311-62d1d56972ce', 43, 39, 'Eveniet tempore explicabo distinctio deleniti ea laborum. Ipsa nulla error ut et laborum tempora. Est aut sint eos quasi similique occaecati ex reprehenderit.', '2025-08-25 15:19:01', '2025-08-25 15:19:01'),
(79, '5436c4ad-35cf-4515-b38d-21cf0d01aa99', 33, 47, 'Eaque quo occaecati libero amet. Veniam consequatur unde omnis et totam odit odio. Laborum veritatis asperiores dolore sit reprehenderit quas.', '2025-08-25 15:19:01', '2025-08-25 15:19:01'),
(80, '787dcf95-c43e-4229-a62e-6bcdb384b9ae', 9, 6, 'Adipisci et voluptatibus ea voluptates saepe dolores. Et vitae sed eos quos mollitia sapiente voluptatum unde.', '2025-08-25 15:19:01', '2025-08-25 15:19:01'),
(81, '5cee4f9a-0269-494b-9195-af6d2758ab0b', 28, 36, 'Repellat voluptatum voluptas corrupti est. Ab aut dolores consequatur consequatur.', '2025-08-25 15:19:01', '2025-08-25 15:19:01'),
(82, '400e7203-1ef4-4acb-a7df-cd62791d9a40', 31, 5, 'Voluptas quia ad temporibus est mollitia quaerat. Aut ea tempora veniam eum quo deleniti.', '2025-08-25 15:19:01', '2025-08-25 15:19:01'),
(83, '687ec016-5723-40a9-9058-4b3ec001b119', 81, 49, 'Vel cupiditate minima ab at. Voluptates soluta ut dolores veniam natus aspernatur. Ad in ducimus minima error quos sed consectetur.', '2025-08-25 15:19:01', '2025-08-25 15:19:01'),
(84, 'ee00c12a-34f0-4a54-9975-d56a551db386', 44, 39, 'Ex neque maiores perferendis quasi sunt. Ex est repellendus voluptatibus velit voluptas dolorem voluptatem. Deserunt laborum totam veniam perspiciatis.', '2025-08-25 15:19:01', '2025-08-25 15:19:01'),
(85, '14c609b3-a999-4ffa-83fa-1b908a413354', 56, 46, 'Amet facere porro accusamus magni assumenda vero. Est cupiditate temporibus nisi rem.', '2025-08-25 15:19:01', '2025-08-25 15:19:01'),
(86, 'f3996fb1-3e16-4154-a3d2-80fac134d89e', 7, 36, 'Error inventore neque qui est sint molestiae a. Magnam quia natus debitis nobis adipisci et facere quasi.', '2025-08-25 15:19:01', '2025-08-25 15:19:01'),
(87, '3fdf96de-19fe-40f2-a0b1-07b5a9508675', 87, 12, 'Expedita soluta modi numquam. Cupiditate in voluptatibus similique hic. Magni aliquid ipsam qui doloribus expedita consequuntur ipsum.', '2025-08-25 15:19:01', '2025-08-25 15:19:01'),
(88, '37327581-7d00-41e5-a2cc-9646b813ffcc', 15, 28, 'Ut odio consequatur architecto maxime unde assumenda adipisci. Quaerat ipsam et qui dolores non. Rerum hic quia doloremque.', '2025-08-25 15:19:01', '2025-08-25 15:19:01'),
(89, 'c427f721-b680-4277-8d9a-54d84f136bef', 31, 19, 'Tenetur ullam ad veniam doloremque. Quidem iure commodi rerum doloribus rerum omnis sunt. Repellendus adipisci nam quidem officiis minima corrupti voluptates nesciunt.', '2025-08-25 15:19:01', '2025-08-25 15:19:01'),
(90, 'a98140c6-2c93-4d80-b179-bdf51986b4e9', 21, 18, 'Natus veritatis dolores est ut ipsum id quasi. Voluptatem sequi perferendis quia quod beatae neque minima. Officiis placeat dolor itaque tenetur similique.', '2025-08-25 15:19:01', '2025-08-25 15:19:01'),
(91, '560630ba-16ab-4ba0-95ad-281133ca9348', 96, 32, 'Doloribus necessitatibus quas beatae voluptatem. Et qui sit quia non omnis modi. Cum dignissimos fuga aut.', '2025-08-25 15:19:01', '2025-08-25 15:19:01'),
(92, 'e9f012e4-c258-41cd-8e71-d368daa0109f', 100, 24, 'Tenetur enim fugit magnam. Minima id quo reiciendis iusto ipsa.', '2025-08-25 15:19:01', '2025-08-25 15:19:01'),
(93, '1e5665ef-f125-4484-8b59-c46ba49649a9', 56, 40, 'Pariatur necessitatibus vitae esse quis unde. Aut et dolores iste nihil accusamus.', '2025-08-25 15:19:01', '2025-08-25 15:19:01'),
(94, 'bd165776-a084-4fce-bde3-f23345fbf6b8', 25, 28, 'Quis labore quia quia aut. Voluptatem tenetur et eum repudiandae.', '2025-08-25 15:19:01', '2025-08-25 15:19:01'),
(95, '9ad4cc53-6f08-448a-b7de-3c088e7fa515', 62, 49, 'Libero asperiores ipsa voluptatem. Quo veritatis molestias rerum asperiores fugiat illo atque repellendus. Adipisci culpa et est officia sed.', '2025-08-25 15:19:01', '2025-08-25 15:19:01'),
(96, '17d86bee-ab50-4dd6-b560-9bf371e5e03b', 23, 32, 'Dolorum quidem voluptatem qui error voluptas sed deleniti. Consequatur minus et sequi quia. Totam iusto natus rerum consequuntur.', '2025-08-25 15:19:01', '2025-08-25 15:19:01'),
(97, '23780507-978a-4cbd-87f9-9d6af9785f02', 12, 12, 'Et reiciendis rem omnis odit sit. Accusantium numquam a eaque quasi dolor. Eos eum saepe ipsum ut et.', '2025-08-25 15:19:01', '2025-08-25 15:19:01'),
(98, '065f49a2-4032-4ab4-aa45-75658ac440d2', 65, 48, 'Modi consequatur hic reiciendis vel architecto consequatur. Odit odit omnis sunt itaque ut et.', '2025-08-25 15:19:01', '2025-08-25 15:19:01'),
(99, 'c403eb83-f68e-4ad7-94e0-7cedfd7eccc2', 98, 11, 'Rem aliquid ipsam sint. Voluptas cumque aut odio eos. Voluptas ipsa eius nisi quia nostrum porro et.', '2025-08-25 15:19:01', '2025-08-25 15:19:01'),
(100, '85c2cb31-1238-4ab5-a8b7-a7d6f4bfdd48', 88, 21, 'Quae ut assumenda a necessitatibus dolorum labore. Voluptas sit magni magnam exercitationem aut sed excepturi. Officiis sunt debitis molestiae ipsum quia cumque illo fuga.', '2025-08-25 15:19:01', '2025-08-25 15:19:01');

-- --------------------------------------------------------

--
-- Table structure for table `complaints`
--

CREATE TABLE `complaints` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(5000) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `category_id` bigint UNSIGNED NOT NULL,
  `department_id` bigint UNSIGNED DEFAULT NULL,
  `urgency` enum('low','medium','high','critical') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'medium',
  `status` enum('new','in_progress','resolved') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'new',
  `assigned_to` bigint UNSIGNED DEFAULT NULL,
  `resolved_at` datetime DEFAULT NULL,
  `resolution_notes` varchar(1000) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `rating` int DEFAULT NULL,
  `feedback` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `complaints`
--

INSERT INTO `complaints` (`id`, `uuid`, `title`, `description`, `user_id`, `category_id`, `department_id`, `urgency`, `status`, `assigned_to`, `resolved_at`, `resolution_notes`, `rating`, `feedback`, `created_at`, `updated_at`) VALUES
(1, 'fd50f3e5-a37d-43a3-bc44-c6eaae30e92f', 'Sunt qui dolorem dignissimos rerum modi incidunt.', 'Consequatur dolore voluptate et quis dolorum quos eaque. Ut omnis perspiciatis eius explicabo. Optio ex enim sed aliquam voluptatem sed. Dolores ratione illum quae est. Sequi qui aut et sequi mollitia dicta laudantium.', 48, 1, 6, 'medium', 'in_progress', 14, '2025-03-11 13:03:01', NULL, 5, 'Voluptatem eius maiores dolore aut sapiente. Eius itaque id aliquam qui soluta accusantium quasi.', '2025-08-25 15:18:58', '2025-08-25 15:18:58'),
(2, '4b0e108e-220c-4d97-b239-f374c2f75645', 'Quia dolorem voluptatem molestias vel vel harum ducimus.', 'Maiores quo veritatis nisi modi. Dolore temporibus perferendis aut commodi. Dolorem ducimus delectus dolores qui enim voluptate nesciunt. Hic rerum consectetur molestias dignissimos labore. Dolore ut vel eveniet aperiam.', 33, 1, 6, 'critical', 'resolved', NULL, NULL, NULL, NULL, 'Laborum minima non consequuntur amet. Iste dolorem et in asperiores autem. Distinctio dolor numquam voluptatem autem quae molestiae.', '2025-08-25 15:18:58', '2025-08-25 15:18:58'),
(3, '52f02215-c168-4541-a2b8-75cd55dfa216', 'Omnis recusandae blanditiis illo debitis voluptatem.', 'Voluptate ea aut optio perferendis consequatur. Omnis tempore maiores sunt quo. Et quidem sunt eum aut qui. Voluptas repellat aut esse voluptatem maiores voluptas. Non quia minus est veniam. Inventore sed recusandae inventore libero labore. Enim vitae et ipsum aut excepturi eligendi.', 7, 8, 14, 'low', 'in_progress', 36, '2025-02-10 02:23:56', 'Rerum et dolorem vel magnam quisquam debitis id sit nulla est necessitatibus hic accusamus.', NULL, NULL, '2025-08-25 15:18:58', '2025-08-25 15:18:58'),
(4, 'bee605fd-e940-45aa-aa47-1cd823bb56cb', 'Aspernatur quis voluptatum consectetur inventore sit iure et.', 'Aut in hic labore dolores qui sit tempore blanditiis. Tempore voluptatem et earum temporibus impedit rerum. Corporis nam aliquam temporibus totam. Numquam dolorum optio dolores et sint voluptatibus.', 46, 8, 14, 'critical', 'new', 25, NULL, NULL, NULL, NULL, '2025-08-25 15:18:58', '2025-08-25 15:18:58'),
(5, '15f4918a-6817-474f-bbd3-a4e8d2167850', 'Voluptatibus enim quia delectus esse hic qui.', 'Aut et dolor laudantium dolores. Exercitationem quae dolor debitis deserunt sint. Blanditiis aliquid a accusamus fuga tempore facere maxime. Voluptates blanditiis ea velit est. Ipsum omnis recusandae at temporibus harum. Dignissimos sequi error rem recusandae et. Facilis velit earum expedita reiciendis.', 41, 17, 9, 'high', 'resolved', 48, NULL, 'Aut aut dolore repellendus vel illo dolorem nostrum commodi fugit autem consequatur alias vitae.', NULL, 'Omnis et fugiat id qui. Inventore pariatur accusamus necessitatibus ipsum aut dolor soluta. Labore ut ratione qui omnis.', '2025-08-25 15:18:58', '2025-08-25 15:18:58'),
(6, '29b5c54f-4479-4ea8-a7f6-64f3585c1f27', 'Voluptates quis quia esse voluptas dolores rem repudiandae.', 'Dignissimos molestiae dignissimos ut autem id iste ab. Nihil consequuntur qui dolorem ut magni consequatur provident qui. Pariatur doloribus ullam culpa. Et tempora accusantium maxime quia recusandae et cupiditate.', 10, 13, 3, 'high', 'in_progress', NULL, '2025-06-26 20:03:55', 'Aut quo in cum et iusto sint dolorem iusto dolorem omnis nulla.', 2, NULL, '2025-08-25 15:18:58', '2025-08-25 15:18:58'),
(7, '0d7afaf3-3af2-4f31-9abd-57603126e441', 'Est dolores commodi et commodi suscipit qui.', 'Quam illo et quia rerum rerum. Labore expedita molestiae sapiente quam ab. Nihil velit facere qui et eos laudantium sit. Culpa autem sapiente ea autem rerum quidem. Illum natus aspernatur id sequi modi et. Quo voluptate ut voluptas totam aut rerum deleniti. Maxime qui ea alias et esse fugiat repellendus.', 49, 17, 9, 'low', 'new', 18, NULL, NULL, 5, 'Nesciunt asperiores exercitationem voluptas. Eaque quam magni eum ut voluptatem alias. Minima odio nesciunt facilis voluptatum natus hic fugiat architecto.', '2025-08-25 15:18:58', '2025-08-25 15:18:58'),
(8, 'd709cdde-b9c8-4648-a82a-21720f14a91e', 'Repudiandae sint et magni sed neque voluptas.', 'Quasi aut nemo qui. Optio et voluptas eos sunt. Ipsa deleniti nulla sit eveniet nobis. Aut porro saepe ut rerum fugiat.', 30, 6, 19, 'medium', 'new', 35, NULL, NULL, 4, NULL, '2025-08-25 15:18:58', '2025-08-25 15:18:58'),
(9, 'a4557831-ed1e-48ad-9f59-3b1e0def6976', 'Est nihil iste enim dolores.', 'Accusantium necessitatibus quia nulla vitae sit molestiae numquam. Ut temporibus sit et omnis corporis. Illum aperiam voluptate rem est itaque facere. In et iure facilis laborum. Aut qui sed porro adipisci laudantium ea voluptas. Enim molestias est aut earum a aperiam maxime. Fuga sed et neque ut.', 1, 19, 17, 'critical', 'new', NULL, NULL, 'Dicta laudantium quibusdam maxime et aliquam eos eius occaecati itaque.', NULL, NULL, '2025-08-25 15:18:58', '2025-08-25 15:18:58'),
(10, '3ada215c-8d52-4f49-9f18-c51bd7fe67ab', 'Ipsum laboriosam quasi dicta iusto.', 'In distinctio fugiat aut tempore ut. Nulla odit expedita nihil magnam corrupti et ratione non. Impedit ut accusantium excepturi earum. Eum laudantium iusto non aut voluptas doloribus veniam.', 19, 13, 8, 'critical', 'resolved', 32, NULL, NULL, NULL, 'Nobis inventore harum explicabo sequi iure. Repellendus mollitia deleniti enim sequi. Tempora ab est assumenda.', '2025-08-25 15:18:58', '2025-08-25 15:18:58'),
(11, '2f730565-f1b4-4c4d-9ebc-cdfb9ced200f', 'Adipisci neque ducimus aut fuga earum earum dolorum.', 'Officia ullam tempora exercitationem ea ea repudiandae ut. Laboriosam atque beatae optio excepturi temporibus quae. Quos officia ipsam numquam eum. Quia quibusdam eaque iusto repellendus error.', 25, 6, 19, 'medium', 'new', NULL, NULL, NULL, 2, NULL, '2025-08-25 15:18:58', '2025-08-25 15:18:58'),
(12, '3acfc7eb-b4ac-44e8-91a8-e07784dd61e1', 'Molestias neque officiis quis sed doloribus.', 'Tenetur libero occaecati ad fuga rerum. Facilis neque velit voluptatem at. Et deleniti ducimus qui et enim consequatur consectetur. Laborum et iusto odit qui quo consequatur. Vel blanditiis aspernatur id corrupti voluptatem eum ea eius. Vel quaerat dolores maxime.', 10, 10, 16, 'high', 'in_progress', NULL, NULL, 'Debitis ex eum dolorum perspiciatis accusantium quidem voluptatem ipsum quas corporis non.', NULL, NULL, '2025-08-25 15:18:58', '2025-08-25 15:18:58'),
(13, '09c0b27b-3b0b-4337-93a7-b4d1f9bfabaa', 'Dicta excepturi at voluptatibus odit doloribus facere nisi.', 'Ipsum officia aspernatur repudiandae sit amet dolor unde. Impedit iure voluptatem et eos et et hic. Sit sed consequuntur qui sequi delectus iure illum. Commodi enim eum consequatur et assumenda. Optio explicabo excepturi fuga ipsum consequatur natus.', 6, 15, 8, 'medium', 'resolved', NULL, NULL, NULL, NULL, NULL, '2025-08-25 15:18:58', '2025-08-25 15:18:58'),
(14, 'b86cd107-0f0b-463a-8c06-f08284d03adf', 'Molestias voluptatem dolor sunt corporis.', 'Quos ipsum nam modi et iusto nulla fugit non. Sapiente blanditiis est qui sint inventore aspernatur. Inventore sint et eius reiciendis facilis. Ut fuga enim harum.', 28, 8, 10, 'low', 'in_progress', NULL, '2025-06-24 04:19:37', NULL, 1, NULL, '2025-08-25 15:18:58', '2025-08-25 15:18:58'),
(15, 'd4597d8e-03c8-4d38-a0e6-6f0485c8b2bb', 'Sapiente est ipsa qui harum tempora quam.', 'Architecto ut tenetur quia dolorum et. Placeat alias officiis ratione sed harum consequatur. Et non rerum omnis doloribus. Unde voluptas quia voluptatem repellendus eos error et illum. Eius occaecati aliquam neque aut et.', 4, 12, 17, 'low', 'new', NULL, NULL, NULL, 5, NULL, '2025-08-25 15:18:58', '2025-08-25 15:18:58'),
(16, '5568eaf4-d663-4b34-81ae-dd4c562044e3', 'Adipisci modi aliquid provident quaerat.', 'Itaque qui itaque repellendus fugiat dolor error ad. Commodi sed sed voluptas sit. Quod soluta aut voluptas est minus soluta rerum. Nulla quas a et dignissimos ullam nostrum.', 19, 16, 14, 'low', 'new', 46, NULL, NULL, 2, 'Et id placeat est quod ea rerum. Odit sit aut molestias harum inventore sed repellendus et. Cum mollitia dolorem dolor delectus enim vel.', '2025-08-25 15:18:58', '2025-08-25 15:18:58'),
(17, 'a0f1b70a-4905-4627-b2b1-747c7c49195a', 'Ut quod et aut nam et.', 'Aut ut in rerum quia quaerat facilis fugit vel. Aliquam ut sint et tenetur dolor voluptatum nihil. Ipsum ut labore odit quos alias. Rerum consequuntur fugit suscipit necessitatibus odio. Laborum eaque culpa et aspernatur deserunt aut.', 38, 3, 7, 'medium', 'resolved', 29, NULL, NULL, 2, NULL, '2025-08-25 15:18:58', '2025-08-25 15:18:58'),
(18, 'da5d2d72-a803-40d7-a93d-89bc85d34bea', 'Maxime libero optio velit facilis.', 'Ab minima accusamus debitis. Voluptate et eligendi ut rerum consequatur. Dolorem quis vel possimus consequatur eaque corrupti et. Consequatur aliquam officia necessitatibus velit.', 47, 11, 15, 'low', 'in_progress', NULL, '2025-05-22 19:30:40', 'Aut molestiae ut voluptatem tempore itaque sit est velit ut et ut.', NULL, 'Rerum velit in maxime aperiam. Voluptatem eaque est quis.', '2025-08-25 15:18:58', '2025-08-25 15:18:58'),
(19, '29240fb6-337b-49b0-b23d-216c1de6028f', 'Quibusdam rem debitis dignissimos pariatur.', 'Sed est libero quidem illo. Distinctio quibusdam suscipit possimus molestiae minima quod non. Temporibus nemo ut asperiores tempore velit. Reiciendis eum voluptatem aut velit in nulla id. Distinctio esse necessitatibus quaerat eveniet dicta. Vel qui iusto quibusdam eligendi nobis. Aliquid iste similique fugiat aut. A sed deserunt debitis beatae.', 27, 5, 1, 'high', 'in_progress', 27, NULL, NULL, NULL, NULL, '2025-08-25 15:18:58', '2025-08-25 15:18:58'),
(20, 'b6996549-4992-4635-b72c-8add7f980a5e', 'Quasi eaque voluptas velit amet est et facilis.', 'Corporis voluptas esse animi libero qui omnis voluptatem. Quo sit sed fugiat unde. Cum accusamus et laborum doloremque. Illo aliquid provident vitae illo voluptate est ut. Aut at dolor rerum sunt magnam ducimus reiciendis. Facere velit perferendis beatae velit recusandae.', 26, 8, 19, 'critical', 'resolved', 24, '2025-05-05 04:11:22', NULL, 3, 'Officiis quia quam eaque praesentium. Natus cum voluptas assumenda laboriosam quibusdam illum. Aliquid occaecati iure quaerat esse veniam alias minima.', '2025-08-25 15:18:58', '2025-08-25 15:18:58'),
(21, 'a1cf05f7-01b4-43c9-bcbc-3905f32f9ffe', 'Mollitia eum occaecati molestias beatae.', 'Est eligendi culpa consequatur rerum illum voluptas. Reiciendis sequi molestiae quia voluptas dolor. Eos odio qui quam ipsa fuga harum. Tempore repudiandae sint eligendi sequi repudiandae fuga est.', 29, 18, 6, 'critical', 'new', 12, '2025-06-03 07:05:46', 'Qui sit accusantium omnis quia quidem ducimus et dolorem autem nihil et.', 1, NULL, '2025-08-25 15:18:58', '2025-08-25 15:18:58'),
(22, '72d5a1ed-ab48-4aeb-862e-6f02fa9e8f09', 'Aut sit harum repellat nemo.', 'Ratione quia eum asperiores blanditiis. Vero eaque accusantium nihil eligendi veniam tenetur. Eum repudiandae asperiores sint sed fuga aperiam. Laboriosam quod culpa impedit.', 17, 5, 3, 'high', 'new', NULL, '2025-08-13 20:08:36', 'Aspernatur commodi unde in quia quis veritatis quia libero illum.', 3, NULL, '2025-08-25 15:18:58', '2025-08-25 15:18:58'),
(23, '8143717b-578e-4c4c-b672-a38238c6ad8d', 'Voluptatum maiores perspiciatis veniam quos.', 'Molestiae natus aliquam ea ut nulla nisi delectus. Dolorum facere cupiditate iste aut et blanditiis ut suscipit. Debitis ut maiores aut eius autem cupiditate nihil. Illo qui atque mollitia recusandae ipsa quod. Consequatur quisquam labore molestias quas dolore repudiandae voluptas. In aut voluptas distinctio corrupti neque. Voluptate eum sit laboriosam officia illum quaerat.', 11, 10, 10, 'critical', 'new', 18, '2025-01-30 03:04:15', NULL, NULL, NULL, '2025-08-25 15:18:58', '2025-08-25 15:18:58'),
(24, '588d89bb-fdae-40e3-8160-4875c380fd0b', 'Repellendus incidunt exercitationem consequatur.', 'Aspernatur et natus dolores fuga. Qui beatae laborum velit. Reiciendis incidunt qui recusandae rem porro quibusdam. Iusto quod cupiditate vel.', 34, 3, 12, 'critical', 'in_progress', 48, NULL, NULL, 1, 'Et veritatis ad dolore hic nam ut qui consequatur. Omnis illo consequuntur similique.', '2025-08-25 15:18:58', '2025-08-25 15:18:58'),
(25, 'cb21f8e4-00ed-4cea-8242-bb8620ec3f28', 'Officia voluptatem dolor a molestiae doloribus dolorum vel.', 'Labore similique ea debitis at. Ut autem repudiandae ipsam cupiditate sapiente dolorum. Dicta non impedit et quia illo quis laborum. Est consequatur possimus vel architecto temporibus. Consequatur et est saepe rerum consequatur nam et est. Minus perferendis nam ratione dolore beatae ipsa quibusdam eos.', 12, 1, 3, 'high', 'resolved', 13, NULL, NULL, NULL, NULL, '2025-08-25 15:18:58', '2025-08-25 15:18:58'),
(26, '8e6c3298-b8ea-48bf-bf98-2c307bba0b61', 'Dolorum consequatur soluta et in.', 'Autem facere eos asperiores ut facere facere. Nihil repellat voluptatibus harum aliquid qui recusandae repellat. Omnis quibusdam accusamus et est cumque. Quaerat et vitae aut et. Sit in hic rem optio. In cum iure voluptatibus velit. Repellendus explicabo maiores eos nobis impedit.', 26, 13, 17, 'medium', 'new', 15, NULL, 'Suscipit hic provident error voluptatem vel sed autem velit distinctio dolores dolor qui quae.', 3, 'Iste magnam cumque reprehenderit enim rerum iure numquam. Et quia voluptates a a libero.', '2025-08-25 15:18:58', '2025-08-25 15:18:58'),
(27, 'c827f319-95a0-4337-9a06-7f74e856997d', 'Eos qui repudiandae velit deserunt similique fugiat id.', 'Et ipsam occaecati sed saepe suscipit animi. Esse et et adipisci impedit eos. Rem maiores aliquam quis asperiores voluptate debitis sit. Officiis pariatur modi nobis nemo quo.', 12, 2, 10, 'critical', 'in_progress', 43, '2025-07-03 16:06:54', NULL, 2, 'Nobis ut nobis nemo. Qui doloribus quis quasi aliquid.', '2025-08-25 15:18:59', '2025-08-25 15:18:59'),
(28, '5d06aec8-63ba-4da3-9c0d-b5ff48eea3cd', 'Quia cumque a ratione minus velit.', 'Quo aliquam sint iusto beatae quia. Sapiente voluptas nihil fuga est quam rerum. Cum dolores et sed. Vel ut dolores ad itaque eos veritatis. Dolore nulla qui quasi quis sunt. Non consequuntur ipsam modi praesentium cumque unde. Et quo qui vitae asperiores suscipit.', 25, 11, 12, 'low', 'resolved', 30, '2025-08-14 22:52:17', NULL, NULL, 'Modi vitae eum maiores corporis. Atque quod deleniti aperiam sit dolor. Et sint ducimus in in.', '2025-08-25 15:18:59', '2025-08-25 15:18:59'),
(29, '3455b9c9-d75d-4a15-aee4-8099f3be2295', 'Doloremque nihil qui quia ipsam natus ab.', 'Blanditiis voluptas sint voluptatem quas laboriosam error dolorem. Quidem voluptatibus voluptas fugit possimus in. Nobis atque distinctio occaecati quia. Natus voluptatem doloribus perspiciatis delectus qui consequatur reiciendis. Quia repudiandae harum occaecati sed. Consequatur nihil fugiat ullam soluta cum occaecati.', 11, 2, 3, 'medium', 'resolved', 22, '2025-02-06 22:34:51', 'Dicta nam enim est neque odit sunt molestiae.', 4, NULL, '2025-08-25 15:18:59', '2025-08-25 15:18:59'),
(30, 'a09ce166-72da-452b-8e13-9573aec95811', 'Sunt illo in rerum ducimus nisi.', 'Quis doloribus est ut sit. Sed est quae porro aliquid sint cumque. Voluptas aliquam ducimus nihil et adipisci asperiores perspiciatis. Officiis non perspiciatis officia quae dolores consectetur quidem. Blanditiis nesciunt dolorem beatae.', 8, 9, 15, 'medium', 'resolved', 17, NULL, NULL, NULL, NULL, '2025-08-25 15:18:59', '2025-08-25 15:18:59'),
(31, '3edb9df7-298a-4087-a4b1-b9f25241c8b9', 'Modi minima assumenda necessitatibus consectetur omnis id non.', 'Tenetur est ut consequatur corrupti ea asperiores. Et aut eius alias eius nam sit corporis sit. Recusandae unde libero tempore. Totam qui at delectus id optio aut enim. Itaque in aut natus recusandae eos. Quis explicabo laborum et reiciendis. A aut laudantium sed aliquid quia velit.', 38, 4, 14, 'medium', 'new', 17, NULL, 'Cumque aut modi cum enim deleniti cupiditate vitae fugiat.', NULL, NULL, '2025-08-25 15:18:59', '2025-08-25 15:18:59'),
(32, 'c8571ab5-b6f6-45ba-a148-7c0d9bf3d483', 'Labore quo nobis rerum deleniti unde qui porro.', 'Eos omnis dolorem sint odio accusantium molestiae. Saepe ullam iure amet dolore eligendi temporibus rerum. Aut deserunt qui rerum repudiandae. Et aliquid dolore consequatur laudantium.', 20, 17, 6, 'low', 'resolved', 9, NULL, NULL, NULL, 'Similique culpa magni eos quia sunt. Dolor doloribus dolor quos alias corporis libero neque. Maxime sed laborum earum quidem delectus quo excepturi.', '2025-08-25 15:18:59', '2025-08-25 15:18:59'),
(33, '3b7c9362-68b8-4bde-b3ab-a5f47eb6d35e', 'Explicabo optio est dolorum possimus.', 'Nostrum officiis voluptas in voluptatem minus. Et adipisci excepturi assumenda placeat numquam beatae numquam sit. Ut iste est ducimus necessitatibus velit rerum omnis. Natus delectus maiores est dicta mollitia. Et nisi qui totam deleniti ex qui in. Ab necessitatibus error saepe neque est ut.', 15, 15, 9, 'medium', 'in_progress', 45, NULL, NULL, NULL, 'Omnis laboriosam similique soluta ea. Aut totam deserunt ab voluptatem rem.', '2025-08-25 15:18:59', '2025-08-25 15:18:59'),
(34, '9eb2f016-cb99-4b9d-a4cf-6215abe2daa9', 'Rem est omnis in deleniti ut.', 'Sapiente est corrupti quia tenetur necessitatibus explicabo voluptatum voluptas. Dicta nihil sed architecto fuga unde quisquam perferendis incidunt. Mollitia autem reprehenderit mollitia pariatur rem quasi. Quo itaque saepe temporibus rerum sit et.', 43, 4, 3, 'low', 'resolved', NULL, NULL, NULL, NULL, NULL, '2025-08-25 15:18:59', '2025-08-25 15:18:59'),
(35, 'f2e8f15f-15b5-46fc-87e6-79181533ffef', 'Dolor quis ut possimus fugit.', 'Est nulla et rerum quod et. Eaque animi exercitationem recusandae quibusdam at animi. Quam delectus corrupti facere ea et rerum nobis. Tempora et iure quis molestiae ad fugit quibusdam. Voluptatum nesciunt distinctio et dolor officiis laborum deserunt rerum. Facere omnis incidunt aspernatur est modi aut ipsum.', 6, 5, 6, 'high', 'in_progress', 31, '2025-06-23 04:05:56', NULL, 2, NULL, '2025-08-25 15:18:59', '2025-08-25 15:18:59'),
(36, '48f51c4b-62df-44ae-9b75-abc60be0e615', 'Quia soluta ratione nobis voluptatum sequi.', 'Ad ut qui corrupti itaque hic distinctio odit. A quas natus eveniet voluptatem sint corrupti possimus voluptas. Quidem atque sequi omnis. Sit porro similique voluptatem enim laboriosam.', 26, 6, 17, 'critical', 'resolved', 44, NULL, 'Quod et aperiam aut et voluptates libero in et laborum minus officia rerum.', NULL, NULL, '2025-08-25 15:18:59', '2025-08-25 15:18:59'),
(37, '0bc63a58-ae83-4490-8873-6a411adf3e6e', 'Quo ex quas et sit.', 'Est excepturi et nobis adipisci eum. Autem inventore aperiam eum tempora ea. Voluptates quibusdam quas illum odio. Quia ad et eum quam aut vel debitis aut. Voluptatum occaecati enim corporis.', 26, 20, 2, 'low', 'in_progress', 1, NULL, NULL, NULL, 'Voluptate omnis saepe totam nulla. Eveniet vero iure rerum fugit qui natus. Cupiditate magnam sint eaque nihil.', '2025-08-25 15:18:59', '2025-08-25 15:18:59'),
(38, '6e42c249-4860-44ae-9bb1-db83089c7b53', 'Quidem enim ea sed.', 'Iste eum recusandae voluptatem voluptatum natus necessitatibus est. Voluptatem necessitatibus aperiam aspernatur exercitationem veritatis delectus dolore aut. Accusamus molestiae quisquam accusamus impedit. Dolores eum voluptas eum voluptatem.', 5, 9, 18, 'medium', 'new', 41, '2025-06-06 04:20:33', NULL, NULL, NULL, '2025-08-25 15:18:59', '2025-08-25 15:18:59'),
(39, '8b7cd0a3-bf48-4a64-b931-52782ea427bc', 'Rerum amet est et doloribus velit consequuntur.', 'Voluptate consequatur nam enim et unde recusandae. At ex rem ut et ad quae ea. Ex exercitationem dignissimos rerum amet. Soluta sit quis eum dolorem velit et. Numquam minus est voluptatem quia tempore. Placeat veritatis eveniet vel aliquid qui in et modi.', 6, 3, 19, 'critical', 'resolved', 18, NULL, NULL, NULL, NULL, '2025-08-25 15:18:59', '2025-08-25 15:18:59'),
(40, '87141d25-a371-4733-913e-357375fc4920', 'Iure recusandae veritatis pariatur voluptatem quos ex.', 'Repellat cum et consequatur dolorem sit. Omnis cupiditate molestiae maiores amet aut ratione officiis. Aut modi non saepe error voluptates maxime. Vel maiores ea qui quod et autem quis culpa. Temporibus ratione debitis consequatur vero consequatur rerum.', 11, 7, 10, 'low', 'in_progress', 6, '2025-02-03 14:37:35', NULL, NULL, 'Odit non nobis earum facere aut. Harum vel dolorem est ipsa qui. Ut a odit soluta cupiditate.', '2025-08-25 15:18:59', '2025-08-25 15:18:59'),
(41, '74271317-e97a-483b-adfa-4546a6924ed2', 'Nulla ab quia recusandae est fugit veritatis voluptas autem.', 'Nostrum velit laudantium voluptates ut esse totam harum. Deleniti tempore libero laudantium numquam tempore. Aut atque accusamus quia id ut harum beatae suscipit. Et facere aliquid nostrum.', 46, 9, 6, 'high', 'resolved', NULL, '2025-05-04 01:37:11', NULL, 2, 'Velit a adipisci quisquam provident. Illum quia quo voluptatibus aperiam et.', '2025-08-25 15:18:59', '2025-08-25 15:18:59'),
(42, '364e0274-0e4f-4cc5-851b-5c10f6e1f0bb', 'Esse quia molestiae reprehenderit quae ut magnam quia.', 'Est voluptates dolores perspiciatis dolor. Harum autem temporibus atque cum ut et sapiente. Est aut labore soluta. Et veniam dicta deleniti distinctio. Harum consequatur ducimus omnis et sit.', 34, 14, 14, 'low', 'in_progress', NULL, '2025-04-20 22:59:02', 'Inventore quas vero ut minima quis deleniti voluptas veritatis amet perspiciatis fugit.', NULL, NULL, '2025-08-25 15:18:59', '2025-08-25 15:18:59'),
(43, 'f77c2a98-e7ac-4fe4-81bc-1590bdfe947f', 'Placeat quia aliquid quibusdam totam neque est.', 'Ipsa voluptatem sunt aut rerum et. Quae velit eaque excepturi accusantium ullam. Sed suscipit magnam tenetur repellendus soluta sit. Ipsam ut corporis sint et consequatur explicabo.', 30, 14, 19, 'low', 'new', 10, NULL, NULL, NULL, 'Qui nemo aut eos omnis. Libero est rerum odit non ut cumque. Quia ipsum dolores omnis earum unde blanditiis.', '2025-08-25 15:18:59', '2025-08-25 15:18:59'),
(44, '33ade771-8d0a-4a08-ad56-f5f4e101a464', 'Ratione nemo eligendi harum quia dolores excepturi sed et.', 'Laboriosam temporibus et architecto facilis tempora omnis. Voluptas aperiam vero rerum optio. Et rerum quae fuga consequatur sint atque. Exercitationem nisi accusamus vel deserunt ex voluptas mollitia. Quo rerum inventore excepturi veritatis delectus ea. Laudantium hic consequatur earum dolorum distinctio doloribus nihil. Omnis ut iste eius distinctio. Maiores libero qui sint blanditiis excepturi.', 14, 17, 15, 'medium', 'new', 1, NULL, 'Vero doloremque cum impedit omnis et sit qui aspernatur perferendis.', NULL, 'Officia qui sint eos est. Sed velit vero sed maiores fugiat harum. Est et porro et reiciendis velit.', '2025-08-25 15:18:59', '2025-08-25 15:18:59'),
(45, 'adee637c-4453-451e-98cf-ab836393edc4', 'Ut officia ut optio et optio omnis provident sapiente.', 'Ut voluptatem omnis vero et illo aperiam. Est quo facere delectus deleniti numquam aut eum. Enim consequatur velit totam eius maxime ut quo. Omnis vitae sed consequatur voluptatem quia saepe. Rerum doloremque accusantium commodi iste.', 50, 9, 11, 'critical', 'in_progress', 47, '2025-08-10 00:03:28', 'Vel sit sunt perspiciatis atque autem et expedita.', 3, 'Ratione deleniti officiis ea impedit. Totam doloremque ipsum fugiat exercitationem id soluta quod. Eligendi eum fugiat rem doloribus quam necessitatibus rerum.', '2025-08-25 15:18:59', '2025-08-25 15:18:59'),
(46, '9b5f1bdc-cbd0-4a2f-aa0c-dac50384f234', 'Rerum voluptas vel dolor labore quidem.', 'Quas rerum nisi nostrum fuga ut nihil. Nobis iure ducimus totam aspernatur autem ullam. Animi distinctio quos inventore quis natus. Quisquam porro eos hic recusandae ut.', 2, 15, 17, 'high', 'new', 16, '2025-08-08 19:45:45', NULL, NULL, NULL, '2025-08-25 15:18:59', '2025-08-25 15:18:59'),
(47, 'b777c6d7-6659-4907-a288-d8b1b20addae', 'Voluptates atque fuga distinctio laudantium quasi quo harum.', 'Autem quidem voluptatem non quia harum enim necessitatibus esse. Sed pariatur unde quo laborum. Ut ipsum distinctio praesentium omnis id. Nostrum odio officia dolor autem ratione magni assumenda. Quo amet ad voluptas veniam consectetur eius quos iure. Esse rerum qui culpa enim. Recusandae id voluptas dolores.', 39, 15, 19, 'medium', 'new', 17, NULL, 'Amet quas modi doloribus eum et sit sed rem.', 5, 'Alias mollitia iure alias aut quis corrupti. Quia qui aliquid ut provident ut blanditiis nisi.', '2025-08-25 15:18:59', '2025-08-25 15:18:59'),
(48, '76eef3b5-d7fa-4e7d-ae26-77fc31d571ac', 'Laborum corrupti praesentium tempora fugit.', 'Rerum vitae optio similique sit voluptas. Aut in mollitia est accusantium dolorem consectetur. Et qui iure totam sed eaque et consequatur. Ad et vel ut perspiciatis. Voluptas deleniti nihil vel sapiente.', 46, 18, 17, 'critical', 'new', 5, '2025-05-06 05:40:13', 'Provident sed et suscipit nemo totam incidunt itaque animi cupiditate.', 3, NULL, '2025-08-25 15:18:59', '2025-08-25 15:18:59'),
(49, 'bc356556-164f-4d95-8fc4-69c8e2ce0444', 'Itaque ea quo totam voluptatem inventore.', 'Id accusamus incidunt aut explicabo iusto eum dolorem. Autem qui ut vero et. Velit eos delectus nam necessitatibus voluptatem quis. Impedit aut culpa maiores incidunt quaerat adipisci quaerat eius. Aliquam sequi ipsa esse soluta. Ut praesentium nisi omnis id. Enim aliquid hic fuga distinctio.', 9, 6, 3, 'high', 'in_progress', 41, NULL, NULL, 1, NULL, '2025-08-25 15:18:59', '2025-08-25 15:18:59'),
(50, 'd95e5998-7ad5-4cb6-a71f-c310d87a7fc1', 'Ducimus eius quasi dolor ut aut.', 'Et ex voluptates distinctio recusandae qui consequatur excepturi deserunt. Sint ipsam est quo aliquid blanditiis libero. Et fugit ut laudantium assumenda praesentium vitae est. Aliquid dolores quo molestiae pariatur rem suscipit. Sed quas eos molestias accusamus veritatis voluptatum voluptates.', 29, 4, 10, 'medium', 'new', NULL, '2025-03-03 15:50:41', NULL, 2, 'Rerum nihil et dicta odit nihil labore. Incidunt animi deserunt nobis at expedita.', '2025-08-25 15:18:59', '2025-08-25 15:18:59'),
(51, '7e4b6b5b-8bea-4040-844f-e67a87148a89', 'Eveniet eos molestiae accusamus tempora maiores ut.', 'Voluptatem earum iure ipsa. Voluptatibus consectetur voluptatum fuga eos quam et. Amet ex ducimus quia cumque aut possimus. Error qui quidem aut culpa laudantium.', 34, 1, 14, 'medium', 'resolved', 19, NULL, 'Sed cumque repellendus voluptatibus similique aut ut sunt totam exercitationem soluta et sed hic.', 2, NULL, '2025-08-25 15:18:59', '2025-08-25 15:18:59'),
(52, '2771ad2b-3ffd-4512-a62b-6284881670ce', 'Facilis et inventore eos.', 'Unde ducimus fugiat atque molestias. Est et quas autem non sed aliquam. Est accusamus eum et quia rerum. Saepe illo ea animi voluptatibus soluta commodi. Quas odit reiciendis minus quia rem quaerat facilis. Voluptas est libero ut autem natus. Voluptatum reiciendis dolore aspernatur labore dicta beatae nam.', 48, 7, 15, 'low', 'resolved', 39, NULL, NULL, NULL, NULL, '2025-08-25 15:18:59', '2025-08-25 15:18:59'),
(53, '70949211-80c2-47ec-8903-b27b99042923', 'Minus laudantium itaque adipisci dolor dolorem ab.', 'Aperiam non rerum est quos in a officiis. Qui et dolorem consequatur in aut sed voluptas. Eos et accusamus suscipit aut et. Aperiam qui odit autem et et. Aut eos minima officiis quae incidunt omnis consequatur.', 26, 19, 8, 'critical', 'in_progress', 18, '2025-05-11 20:13:37', 'Eligendi earum consequuntur repellendus omnis enim aut est fugit molestias animi.', NULL, 'Aspernatur maxime qui quod necessitatibus suscipit ut. Assumenda dolores voluptas quod.', '2025-08-25 15:18:59', '2025-08-25 15:18:59'),
(54, 'db9e2e16-45bc-4bc6-b1fa-f42827af8f2e', 'Nemo possimus maxime fugiat quia assumenda repudiandae.', 'Ullam numquam quaerat in reprehenderit. Voluptatem est accusamus facilis suscipit et voluptas. Qui rem consectetur aut voluptatem aut aut. Rerum quam et autem reiciendis aliquam dicta. Voluptatem quibusdam numquam consequatur reprehenderit occaecati molestiae. Quia aut reprehenderit sit sit voluptas suscipit odit. Eaque aut et sint quam.', 1, 4, 7, 'critical', 'in_progress', NULL, '2025-03-01 19:32:28', NULL, NULL, NULL, '2025-08-25 15:18:59', '2025-08-25 15:18:59'),
(55, '689a4f3f-388d-4658-a23d-5488bc73466e', 'Ut nemo optio doloribus magnam numquam esse dolorum.', 'Qui iste consequatur repudiandae ut. Mollitia ab explicabo earum explicabo dolor voluptatem. Corporis et accusantium similique recusandae aliquid ad. Cum necessitatibus rerum tenetur. Dicta placeat ullam ad incidunt et rem. Tempora voluptatum sed qui eaque iste.', 8, 13, 20, 'critical', 'new', NULL, '2025-03-09 15:07:43', NULL, NULL, NULL, '2025-08-25 15:18:59', '2025-08-25 15:18:59'),
(56, '4f4c45bf-7bf0-4490-8043-8bc7cb5f3b23', 'Ipsum autem consequatur corporis incidunt et consequuntur.', 'Accusamus autem odio consectetur eum. Earum cum nulla quam dolores sit est. Non eaque quo excepturi officiis aut molestiae sed. Et velit veritatis atque vel. Adipisci beatae ab neque qui laboriosam est voluptatem.', 2, 4, 4, 'high', 'new', NULL, '2025-02-23 20:31:37', 'Eveniet dolor quibusdam unde similique ullam perspiciatis.', 5, NULL, '2025-08-25 15:18:59', '2025-08-25 15:18:59'),
(57, '4decd7de-9b34-4c29-9972-44d871f21a8c', 'Nulla unde aliquam sit optio autem repudiandae amet.', 'Dolorum laboriosam beatae dolor illum eos. Ducimus nam qui voluptas. Omnis et voluptatibus fuga ea dolor aut. Reiciendis repudiandae ut ratione doloremque occaecati.', 39, 2, 3, 'critical', 'in_progress', NULL, NULL, NULL, 2, NULL, '2025-08-25 15:18:59', '2025-08-25 15:18:59'),
(58, '1cd8c4ef-77e4-46ea-be0f-11b77b487e5d', 'Molestias perferendis dolorem qui culpa quas assumenda.', 'Fuga ratione officia assumenda at corrupti et. Qui ea magnam est pariatur. Qui repudiandae occaecati pariatur vitae repellat. Sunt vel quo dolor ab sint magnam laborum. Enim velit reprehenderit unde ut.', 26, 3, 7, 'low', 'resolved', 1, '2025-08-11 06:12:57', NULL, NULL, NULL, '2025-08-25 15:18:59', '2025-08-25 15:18:59'),
(59, 'd9e42a22-ae42-4f0c-a284-6700835c3ab6', 'Rerum quis molestiae nesciunt.', 'Delectus autem et fugiat nesciunt. Impedit commodi asperiores placeat magni expedita pariatur. Eum ut consequatur qui. Doloribus qui delectus dolor amet nisi id. Minima vero sequi veniam nesciunt repellendus et quia. Non nulla rerum dolorem aspernatur.', 2, 12, 4, 'medium', 'in_progress', 38, NULL, 'Reprehenderit voluptas error nihil iure excepturi alias accusantium velit.', NULL, 'In molestias vitae non voluptates. Commodi qui molestiae repellat et. Deserunt ad aut eum ad.', '2025-08-25 15:18:59', '2025-08-25 15:18:59'),
(60, '6e70be52-1357-48f7-9af1-ebd02da9f8d8', 'Non quos omnis accusamus commodi eum autem et.', 'Est veniam eius incidunt consequatur eius. Nostrum molestiae et dolorem ut adipisci consequuntur est. Assumenda quia in totam pariatur eveniet. Reprehenderit soluta consequatur enim.', 7, 9, 5, 'critical', 'resolved', 36, '2025-04-19 02:19:09', NULL, 4, NULL, '2025-08-25 15:18:59', '2025-08-25 15:18:59'),
(61, '5bde8bcd-9e25-4e68-b53f-1f01079555d2', 'Ut molestias ipsa vel consequuntur.', 'Consequatur officiis incidunt est totam voluptas. Laborum vero non voluptates temporibus quis eaque. Omnis dignissimos assumenda ea doloremque. Maiores ut qui quia temporibus. Iste sit repudiandae quis optio magni ut. Ab omnis similique voluptatem tempore aut nisi voluptas nobis. Cumque accusamus ut eveniet.', 47, 12, 11, 'critical', 'new', 7, NULL, 'Iure et similique et facere eos ut odit accusamus nihil non voluptas.', 1, 'Voluptates exercitationem cupiditate in accusantium. In error quia eaque dignissimos. Nam nostrum vel et recusandae.', '2025-08-25 15:18:59', '2025-08-25 15:18:59'),
(62, '9206b476-c60b-481d-ac41-0713cab98eb4', 'Quae repellat nihil facere.', 'Nam fugiat porro nobis et non ipsum repudiandae. In et assumenda nesciunt impedit dolores eius. Autem quia et maiores esse quam unde. Et dolorum quibusdam doloribus dolores optio cumque commodi.', 2, 19, 11, 'high', 'new', 7, NULL, 'Eius et esse voluptatem error aut facere sunt est voluptas quia.', 4, NULL, '2025-08-25 15:18:59', '2025-08-25 15:18:59'),
(63, '3c2e9e45-80b4-4864-9c05-180dbea67cd8', 'Qui rerum magnam dolorem aspernatur rem ab.', 'Nihil sed sunt sed iste. Numquam optio exercitationem perferendis itaque repudiandae nemo. Totam quam dignissimos eius vitae. Doloremque doloremque qui doloremque sed praesentium tempore.', 47, 2, 8, 'low', 'in_progress', 25, NULL, NULL, 5, NULL, '2025-08-25 15:18:59', '2025-08-25 15:18:59'),
(64, '4f9000bd-2f68-4241-b884-a7ed48daad4e', 'Id totam veritatis eius dolores et ea.', 'Et dolorem autem similique pariatur eos. Atque adipisci et vero quam sed consequatur. Officiis qui rerum vel dignissimos et. Sunt recusandae pariatur blanditiis repellat autem. Est voluptatum quam voluptatum illum. At illum molestiae cumque totam eos.', 43, 18, 6, 'medium', 'in_progress', 25, NULL, NULL, NULL, NULL, '2025-08-25 15:18:59', '2025-08-25 15:18:59'),
(65, 'b3f6b028-0204-4872-aaac-802e7fce4639', 'Animi labore est natus sapiente.', 'Ullam tenetur dicta eum ut eaque et excepturi perspiciatis. Minima maiores quaerat quae dolor voluptas voluptatem aut. Modi rerum nobis accusamus quas. Et ut itaque porro.', 27, 12, 18, 'low', 'new', 22, '2025-03-21 23:50:57', NULL, NULL, 'Quis consequatur nobis quam iure reiciendis unde. Nisi ea repudiandae fugiat omnis officia dolores tempora. Laboriosam veritatis autem est sed voluptas cum omnis.', '2025-08-25 15:18:59', '2025-08-25 15:18:59'),
(66, 'e0a40d91-cde0-42e8-b3d6-bfa2eca5f535', 'Deserunt blanditiis sed ut iusto id fuga quia.', 'Dignissimos atque qui sit soluta quae voluptates ex. Perspiciatis voluptatum nostrum fugiat amet quod. Consequatur expedita odit iusto odio et illum. Doloribus omnis est tempore eius modi iste unde. Assumenda aliquam sint autem laborum porro adipisci placeat aut.', 49, 18, 19, 'high', 'resolved', 5, NULL, 'Illo quam amet cum nesciunt necessitatibus consequuntur quo qui est voluptate iusto.', NULL, NULL, '2025-08-25 15:18:59', '2025-08-25 15:18:59'),
(67, 'e8689516-a6da-4094-bf3d-86c3e1591fcd', 'Placeat asperiores eum rerum.', 'In error alias suscipit nihil. Cum sapiente assumenda molestiae quod. Mollitia est alias perspiciatis voluptatibus autem. Et aliquam nemo animi animi et quidem.', 15, 13, 1, 'critical', 'new', 35, NULL, 'Consectetur sit veniam non eius repudiandae vel velit.', 1, 'Dolor est illo deleniti vero. Et in consequatur recusandae enim asperiores.', '2025-08-25 15:18:59', '2025-08-25 15:18:59'),
(68, 'f9bd664f-03f7-4763-86ab-519ba958b51f', 'Ab tempora placeat aut aspernatur.', 'Atque officia reprehenderit ipsa. Cumque inventore ut est architecto quis magnam. Iure pariatur nemo ut facilis sint dolorum eos. Tempore blanditiis repudiandae ipsa nihil praesentium adipisci hic molestiae. Exercitationem qui et error sunt ab culpa in.', 50, 1, 14, 'high', 'new', NULL, '2025-05-10 01:29:14', NULL, NULL, NULL, '2025-08-25 15:18:59', '2025-08-25 15:18:59'),
(69, '823d6dda-fee8-4335-85f9-eb8f6ce4f60d', 'Aut nisi sapiente et.', 'Cum sed labore sint numquam et nostrum. Veniam ex sapiente eum. Ea quod perferendis quasi voluptas corrupti aut tempora et. Rerum nemo non et quia est architecto. Soluta rerum atque sunt voluptas cumque molestiae dolores.', 23, 3, 13, 'low', 'in_progress', NULL, NULL, 'Molestias porro culpa provident consectetur esse nihil autem aperiam itaque est praesentium autem.', 1, NULL, '2025-08-25 15:18:59', '2025-08-25 15:18:59'),
(70, '235eb415-3f34-4693-aa26-1a0fb26de60d', 'Quidem sint rerum nobis fugit est aut.', 'Debitis consequuntur architecto odio. Aut debitis odit quae error voluptatem. Qui occaecati tenetur autem id harum. Velit enim est voluptatem vitae occaecati molestias enim repudiandae. Minima eius perspiciatis eligendi et.', 1, 8, 15, 'medium', 'resolved', 49, NULL, 'Corrupti nihil nam qui repellat sed repudiandae inventore.', NULL, 'Voluptatem totam placeat totam dolore laudantium natus. Consequatur hic tenetur numquam. A porro aut neque ipsam.', '2025-08-25 15:18:59', '2025-08-25 15:18:59'),
(71, '5853e193-9320-4247-a0e2-5167a0a906ae', 'Ab excepturi omnis doloremque voluptas fugiat.', 'Similique necessitatibus et doloremque ipsam est ut vel. Quo culpa ut dolorum magnam non. Quam dolores esse nihil voluptas modi suscipit. Voluptatibus consequuntur voluptates sint ipsam omnis. Cumque dicta sequi vel nihil consequatur. Aut nostrum doloremque minima iusto sunt.', 50, 17, 13, 'low', 'resolved', 23, NULL, NULL, NULL, NULL, '2025-08-25 15:18:59', '2025-08-25 15:18:59'),
(72, '91f3c33e-163e-4681-badf-dc2859d27a60', 'Magni unde sed voluptatem nulla porro.', 'Cum quisquam minima consectetur voluptatem eveniet quibusdam. Voluptatem commodi pariatur hic harum saepe quis. Ut et vitae voluptas. Earum deleniti omnis sunt autem amet accusantium dignissimos aut. Totam dolor laboriosam rerum consequatur architecto minima.', 49, 18, 19, 'high', 'new', 26, '2025-04-25 18:08:14', NULL, 3, 'Quos aut eaque corrupti sapiente nihil dicta. Ea modi molestiae error iusto consequatur blanditiis ullam.', '2025-08-25 15:18:59', '2025-08-25 15:18:59'),
(73, '2aa59da3-f1db-4133-a92a-12d22aaeb728', 'Harum est rerum qui aperiam est.', 'Culpa consequatur quo odit dicta voluptatem. Voluptatibus aut repudiandae repudiandae aperiam a. Ad sit libero explicabo numquam doloremque nulla corrupti. Eum rerum omnis et consectetur nihil et quidem. Sed reiciendis quia explicabo culpa. Earum ducimus optio corrupti eum. Illo voluptatibus quis recusandae eum.', 31, 1, 16, 'critical', 'resolved', 16, '2025-06-24 10:38:40', 'Quas veniam sit qui ad ut enim occaecati molestias porro iusto voluptatem.', NULL, NULL, '2025-08-25 15:18:59', '2025-08-25 15:18:59'),
(74, 'ab00a831-9ed9-4aba-a162-7dfe132a2f58', 'Repellat est et et voluptatem.', 'Commodi aliquid quasi nulla omnis sunt dolorum. Ullam impedit exercitationem id eum voluptas provident. Consequatur ducimus iste ut illo rerum facere. Quasi sunt praesentium autem ullam nostrum totam minus. Distinctio amet voluptatem ratione id ratione rerum et. Dolorem repellendus quidem pariatur est earum qui sed quaerat. Fugit et at consequatur porro rerum nobis quos.', 40, 11, 3, 'high', 'new', NULL, NULL, 'Et eum minima quas tempora enim vitae consequatur qui rerum.', NULL, 'Aut mollitia aut vel libero enim distinctio quibusdam. Culpa et illo voluptatem itaque aperiam voluptatem. Sint omnis tenetur fugit quia totam.', '2025-08-25 15:18:59', '2025-08-25 15:18:59'),
(75, '424dd1cf-0fae-48b5-a40b-522724823b71', 'Veritatis et perspiciatis aut soluta repellendus eius nulla.', 'Vel totam quibusdam nam aut. Ad nisi impedit perspiciatis quo. Quaerat totam voluptatem dolores sit. Beatae sunt delectus voluptate dolorem incidunt quam. Dolore molestiae sit quo.', 1, 19, 14, 'high', 'in_progress', 10, '2025-03-17 20:31:02', NULL, NULL, NULL, '2025-08-25 15:18:59', '2025-08-25 15:18:59'),
(76, '0d5ebaf4-c2c9-421d-b2cf-18ed7f555a44', 'Aut voluptatum laudantium deserunt cupiditate dolorem amet modi.', 'Quasi expedita eos nihil dolorem. Non velit corrupti aut sapiente. Repellendus enim possimus aut recusandae nesciunt ipsam. Id eius eum ut nobis. Officiis veniam dolorum incidunt sit voluptatum.', 34, 4, 8, 'medium', 'in_progress', NULL, NULL, 'Quas sit omnis tempora reprehenderit dolorem nihil asperiores nisi vero soluta dolores architecto.', NULL, NULL, '2025-08-25 15:18:59', '2025-08-25 15:18:59'),
(77, 'eae530d2-3fc9-4f15-9b6e-7cf7b7a88a8d', 'Assumenda enim ut iusto vel voluptatum corrupti.', 'Dolores pariatur et ut quibusdam. Ut in quia dolorem consequatur rem. Veritatis et nobis quo ut modi sed. Ab totam neque qui odit et consectetur.', 6, 12, 8, 'critical', 'resolved', 3, '2025-07-14 22:27:26', 'Possimus non error facilis qui qui harum et et ut alias quis doloremque perferendis.', 4, NULL, '2025-08-25 15:18:59', '2025-08-25 15:18:59'),
(78, '59c6a9c7-6fc9-42e9-9a6b-64f6ff98a5bb', 'Aut totam aut sequi omnis.', 'Magnam dolor aut eveniet voluptatem soluta quos mollitia. Repellat cumque et quis non cum voluptatem vero. Veritatis consectetur rerum minima eum molestias ipsum veniam harum. Ab ea molestias sint ipsum quasi vel. Corporis veniam corporis ut aperiam sed mollitia. Vel quis vel totam occaecati reiciendis.', 42, 2, 1, 'medium', 'resolved', 21, '2025-08-12 05:29:20', 'Rerum odio sed consequatur non quia necessitatibus aut nihil rem consectetur qui voluptatem sit.', 1, 'Eligendi omnis facere dicta repudiandae quisquam quasi. Et ratione quos optio consequatur natus.', '2025-08-25 15:18:59', '2025-08-25 15:18:59'),
(79, 'ff56dc67-129e-4706-b085-dbe07c9291a8', 'Perspiciatis voluptatibus libero voluptas voluptatum.', 'Necessitatibus neque aspernatur aspernatur voluptatem reprehenderit. Cumque consequatur fugiat eligendi facilis sit facilis. Cupiditate ab et et. Beatae quis magni vero exercitationem. Sed non deserunt ea occaecati totam. Totam possimus quidem eos excepturi velit. Et ut aut commodi qui.', 41, 16, 6, 'critical', 'resolved', 42, '2025-06-10 00:23:50', 'Enim labore quae velit possimus tempore doloribus qui voluptatem voluptas placeat sit provident.', 3, NULL, '2025-08-25 15:18:59', '2025-08-25 15:18:59'),
(80, '45488f66-ee61-4acc-9e6c-a49922d72db1', 'Est provident dolore assumenda tempora temporibus rerum quaerat.', 'Fugiat atque eaque consequatur rerum. Repellendus repellendus repellat fuga est voluptates. Consectetur modi repudiandae consequatur voluptatibus earum. Pariatur repellat rerum delectus. Molestias hic explicabo id numquam aliquid explicabo est omnis. Aliquid atque aut voluptatum aut et ut aperiam. Recusandae qui vero quia.', 3, 16, 9, 'critical', 'resolved', NULL, NULL, NULL, 3, NULL, '2025-08-25 15:18:59', '2025-08-25 15:18:59'),
(81, '64bae991-ad17-4478-8d90-001388ce7268', 'Nulla odio eaque quibusdam sint.', 'Sit numquam minus quos deleniti voluptatum in omnis cumque. Iste dolores dolor doloribus nulla sit aut perferendis. Ut reprehenderit dolor dolores cupiditate accusantium ab asperiores. Neque rem eligendi reiciendis ratione molestiae. Soluta blanditiis dolores illo quos. Et placeat beatae nam sint expedita repudiandae sint. Sit libero dolor velit iure odio.', 28, 6, 20, 'low', 'resolved', 41, '2025-01-11 20:57:18', 'Sapiente aut minima odio et temporibus provident necessitatibus quae commodi qui error reiciendis.', 4, 'Sapiente sit ipsa voluptatem et architecto. Qui et laudantium dolorem laborum et officia et. Laudantium voluptatum dolores consequatur facilis assumenda illum voluptas iusto.', '2025-08-25 15:18:59', '2025-08-25 15:18:59'),
(82, 'b3c8af87-5926-431a-855e-43a6a74d5740', 'Ut perspiciatis autem dolorum ducimus qui incidunt veniam.', 'Unde quis qui rem sunt dolorem. Qui magnam reiciendis nesciunt repellendus eius odit. Et minima voluptatem temporibus aut corrupti. Assumenda culpa tempore repellat expedita temporibus tempore omnis.', 32, 15, 14, 'low', 'in_progress', NULL, NULL, 'Nemo eos sit eligendi explicabo beatae in ut.', NULL, NULL, '2025-08-25 15:18:59', '2025-08-25 15:18:59'),
(83, '3df4e13d-fcc7-4fe2-9e84-73528989f16c', 'Asperiores quae asperiores saepe est.', 'Vitae unde qui vitae laborum. Quidem iste repudiandae et repudiandae iste. At consequatur sint fugit consequuntur. Iure officia dolor possimus quod maiores quidem. Nobis et ea quis aut voluptatem et. Sunt earum repudiandae officia distinctio temporibus. In molestiae qui asperiores id maxime est et.', 1, 8, 19, 'high', 'in_progress', 33, NULL, NULL, 1, NULL, '2025-08-25 15:18:59', '2025-08-25 15:18:59'),
(84, '48bae4de-e5c6-4afb-9b21-da431ca7f0c1', 'Omnis dolor eveniet non ut.', 'Autem harum rerum quia cumque architecto recusandae velit. Et voluptatum impedit amet voluptas. Illum quo omnis dolore praesentium mollitia aliquam. Eum ratione mollitia nihil rerum beatae. Quo nulla qui earum. Rerum ad numquam et harum deserunt.', 12, 16, 9, 'low', 'new', 16, '2025-06-14 18:55:33', NULL, NULL, 'Cupiditate illo ipsam et non culpa nihil quia. Voluptatem deleniti laboriosam voluptatibus beatae temporibus omnis voluptas voluptatem.', '2025-08-25 15:18:59', '2025-08-25 15:18:59'),
(85, 'fe2ac1a2-799f-4701-859a-af46f85803a4', 'Beatae et hic aut dolores et.', 'Officiis animi velit porro perspiciatis dolorem. Ea qui illum exercitationem culpa cumque. Pariatur tenetur excepturi aspernatur debitis cupiditate. Et dignissimos libero rerum. Commodi corporis culpa modi tempora non consequatur sapiente. Minus eos et repudiandae animi est qui velit at. Sunt quo ratione enim vel unde enim.', 31, 1, 18, 'high', 'resolved', NULL, NULL, 'Delectus est aut enim fugit quasi nobis adipisci esse.', NULL, NULL, '2025-08-25 15:18:59', '2025-08-25 15:18:59'),
(86, '034cdc67-348b-4a84-9382-383fdfba4c08', 'Illum ut doloremque et atque quasi iste totam magnam.', 'Officiis exercitationem ratione ipsa sunt. Sequi magni est tempora fugit cupiditate consequatur. Non laborum in autem cupiditate quia et sint enim. Recusandae qui hic maxime iste dignissimos ea.', 7, 2, 4, 'medium', 'resolved', 30, '2025-05-14 01:36:12', NULL, 2, 'Et exercitationem ratione nihil. Ut aut eum nostrum ut odio architecto.', '2025-08-25 15:18:59', '2025-08-25 15:18:59'),
(87, 'e5f96e75-a3be-4467-8fbd-8215ade54dd3', 'Fugiat aspernatur voluptates quia est qui voluptatem tempore nisi.', 'Saepe voluptatem voluptatem atque est dolorum id. Soluta natus voluptatibus ipsam odio labore vel doloribus voluptates. Iusto qui ab accusamus laborum voluptas blanditiis dolorem. Aut eum non dolor omnis mollitia at omnis. Eos hic odit est cupiditate quia tempora cumque. Dolores enim nostrum ullam consequatur.', 15, 10, 1, 'high', 'new', 31, NULL, 'Alias error autem quo fugit illo veritatis at asperiores animi nesciunt consequatur voluptatibus sequi.', 2, 'Est molestias consequatur quia explicabo. Itaque blanditiis sit maxime id ab vel. Occaecati eum consequatur id provident aut distinctio.', '2025-08-25 15:18:59', '2025-08-25 15:18:59'),
(88, '5e299c30-6bd8-4f23-9979-dbde582e1da4', 'Voluptatum aliquid magni quia sit.', 'Quidem et tempore voluptatem perferendis placeat neque doloribus ipsa. Repudiandae qui sit debitis aliquid cumque aut. Sint perferendis aut est et esse quidem id. Sunt voluptatem totam qui quas enim vero.', 36, 3, 19, 'low', 'resolved', 10, NULL, NULL, NULL, NULL, '2025-08-25 15:18:59', '2025-08-25 15:18:59'),
(89, '90f85619-7916-4f77-baf7-1423e1361a4f', 'Suscipit ut rerum praesentium aut eum.', 'Molestiae et culpa ducimus velit corporis voluptas porro. Laboriosam corrupti corporis ipsa tempora. Officia quis dicta voluptate sit maxime ut ad. Vel voluptate labore rem voluptas repellat. Totam voluptatem odio eligendi. Culpa similique eum ducimus provident eos et ratione. Quasi velit aut ut.', 6, 12, 12, 'medium', 'in_progress', NULL, '2025-05-17 13:29:39', 'Et possimus rerum nesciunt aut consectetur et et aperiam.', NULL, 'Reprehenderit sit qui corrupti sunt sint. Enim saepe inventore rerum ut unde est. Similique sed reprehenderit est qui repellendus vel modi.', '2025-08-25 15:18:59', '2025-08-25 15:18:59'),
(90, '65e51975-b8c9-47c8-9e58-fb6f28e8aebf', 'At qui iste et placeat quibusdam aliquam.', 'Ut eum dolorem dolores beatae culpa. Fugiat asperiores quidem voluptate veritatis optio magnam perspiciatis fuga. Commodi nam non aliquam voluptate modi vel. Placeat qui sint rerum tempora itaque qui quod corrupti. Dolor consequatur consequatur omnis nesciunt fugiat voluptates sequi. Neque atque omnis eaque aspernatur.', 49, 5, 5, 'low', 'in_progress', 30, NULL, NULL, 4, 'Ratione reprehenderit magnam natus laboriosam est velit. Dolor at pariatur autem et vitae harum suscipit ullam. Autem laboriosam reprehenderit pariatur.', '2025-08-25 15:18:59', '2025-08-25 15:18:59'),
(91, 'bfe0d46c-db58-4d73-80c5-0c51f3e7782d', 'Officiis sapiente voluptates numquam officia doloribus.', 'Eum consectetur praesentium placeat soluta architecto in. Accusamus nam omnis aut voluptatem quae. Laudantium quam voluptates et cum eligendi maxime iste. Vel praesentium necessitatibus quia ullam blanditiis.', 27, 4, 7, 'low', 'resolved', 50, NULL, 'Nesciunt tenetur iusto odit nobis velit nihil.', NULL, NULL, '2025-08-25 15:18:59', '2025-08-25 15:18:59'),
(92, '4c776452-f780-4c47-939a-631994e956b6', 'Accusamus dicta quia consectetur voluptatibus.', 'Similique laborum consequatur maiores. Dolorum et reprehenderit assumenda voluptates libero at quia. Eos sit omnis eveniet deserunt esse. Odio quasi sed voluptatem aliquid expedita. Illo minima est est qui ex odit. Aut odio dicta eos.', 26, 17, 17, 'high', 'in_progress', 43, '2025-03-29 15:45:55', NULL, 5, NULL, '2025-08-25 15:18:59', '2025-08-25 15:18:59'),
(93, 'd3bc29df-d3e9-450a-9ea6-3787d9eb9d9c', 'Rerum ipsam earum et delectus.', 'Cum est maxime quas eveniet quia occaecati voluptatum sit. Molestias non cumque at et dolorem et. Iusto eius saepe voluptatibus et voluptates numquam repellat. Quidem molestiae voluptatem tempore explicabo odio modi dolor. Est voluptas eaque voluptas adipisci incidunt. Cum odit nihil quo voluptas quidem. Natus odit quasi voluptas quos ad.', 16, 15, 14, 'medium', 'in_progress', 48, NULL, NULL, NULL, 'Assumenda numquam aut quo assumenda omnis. Est eum magni inventore.', '2025-08-25 15:18:59', '2025-08-25 15:18:59'),
(94, '00723910-ae66-4a34-9fa5-074ba1faf152', 'Saepe illum unde deserunt.', 'Et amet quia dolorem veniam quas corrupti accusamus. Incidunt voluptas molestiae aut sapiente aliquid sed tenetur. Consectetur repellendus ratione tempora eveniet omnis quod voluptas. Ipsa in quia alias repellendus.', 10, 15, 9, 'low', 'in_progress', 11, '2025-07-27 01:52:04', NULL, NULL, 'Facilis vel ipsum dignissimos fugiat molestiae. Praesentium aut quo labore veniam consectetur ex. Eveniet porro maiores iure sint reiciendis velit.', '2025-08-25 15:18:59', '2025-08-25 15:18:59');
INSERT INTO `complaints` (`id`, `uuid`, `title`, `description`, `user_id`, `category_id`, `department_id`, `urgency`, `status`, `assigned_to`, `resolved_at`, `resolution_notes`, `rating`, `feedback`, `created_at`, `updated_at`) VALUES
(95, '83f35ec5-3c6f-4678-9c4b-be2e7ace5f6f', 'Qui fuga et corrupti sed porro.', 'Est dolore perferendis voluptates eum architecto. Consequatur quia tenetur vero architecto officiis ut facere. Dolore quas iure aliquam et sapiente. Deserunt earum provident suscipit nostrum rem cupiditate. Voluptas ut cumque deleniti aut ut eum ullam. Nesciunt aliquid sunt voluptatibus accusantium consequatur qui.', 3, 7, 8, 'high', 'new', NULL, '2025-04-19 23:35:55', 'Esse explicabo minus laboriosam laborum nihil nesciunt esse id.', 3, NULL, '2025-08-25 15:18:59', '2025-08-25 15:18:59'),
(96, '48ce08a0-ec46-49f2-9d45-8d4d6d03467b', 'Recusandae dolores aliquam sint debitis nihil.', 'Sit quo molestiae dolore sed. Non quam velit excepturi reiciendis consequatur. Asperiores maxime delectus suscipit. Repellendus alias doloribus accusamus quia velit quisquam quia. Magni laboriosam quidem dolor labore aut sunt officiis. Animi provident maiores ipsum quo.', 18, 10, 17, 'medium', 'resolved', NULL, NULL, NULL, 1, 'Non rerum placeat eos rerum repellendus est enim asperiores. Consequatur exercitationem fuga odio voluptatem ut nisi amet. Fugit veniam et aut fuga.', '2025-08-25 15:18:59', '2025-08-25 15:18:59'),
(97, 'a96bf9d9-4ee7-4ff5-acdd-d8aa3a2a1c52', 'Quia explicabo reprehenderit facere dolores hic ut molestiae.', 'Sed provident qui at expedita error in molestias. Nesciunt doloremque enim sed. Aut totam ipsa consequatur. Quibusdam est aperiam et incidunt molestias.', 18, 9, 8, 'low', 'in_progress', 8, NULL, 'Consequatur eos vero mollitia eos consequuntur quo consequatur ab consectetur molestias officiis deleniti.', NULL, NULL, '2025-08-25 15:18:59', '2025-08-25 15:18:59'),
(98, 'e3d764b4-26f3-4321-aa77-ab211eedfd4e', 'Voluptatem commodi sed voluptas corrupti.', 'Reiciendis tenetur omnis necessitatibus non veritatis. Velit culpa ducimus sequi dolores vel asperiores. Excepturi ea enim sunt expedita et. Sit voluptate consectetur sapiente reiciendis. Dignissimos commodi magnam quo at saepe iste.', 17, 17, 18, 'low', 'in_progress', NULL, NULL, 'Autem nemo aut facilis et aperiam quasi quisquam.', NULL, NULL, '2025-08-25 15:18:59', '2025-08-25 15:18:59'),
(99, 'd469676a-cb84-4339-b5f4-91c5fc48b651', 'Eos illo qui quaerat quis officiis explicabo accusantium exercitationem.', 'Et saepe hic aliquam. Et libero aperiam cupiditate quos illo molestiae ullam. Ea illo magni doloremque voluptatem. Est dolorem est asperiores molestiae sequi animi. Voluptatem aliquam iste qui dolore. Voluptatum consequatur omnis enim ratione. Officia laborum sint hic et. Consequatur est commodi enim omnis dolor.', 4, 2, 15, 'low', 'resolved', 19, NULL, NULL, 2, 'Vero impedit nulla quam non autem recusandae eos accusantium. Provident labore quia iste nostrum aut sint assumenda.', '2025-08-25 15:18:59', '2025-08-25 15:18:59'),
(100, '8fb8a405-902d-4e10-9d9a-f24b20e9664c', 'Hic voluptas molestiae nulla ut beatae voluptatem.', 'Et consequatur sit ratione quo odio. Sit debitis illum et et odio. Ut et soluta nisi corrupti tempora. Quo nam iure est.', 17, 6, 17, 'high', 'in_progress', 24, '2025-01-22 22:10:43', NULL, NULL, NULL, '2025-08-25 15:18:59', '2025-08-25 15:18:59');

-- --------------------------------------------------------

--
-- Table structure for table `complaint_status_histories`
--

CREATE TABLE `complaint_status_histories` (
  `id` bigint UNSIGNED NOT NULL,
  `complaint_id` bigint UNSIGNED NOT NULL,
  `old_status` enum('new','in_progress','resolved') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `new_status` enum('new','in_progress','resolved') COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `departments`
--

CREATE TABLE `departments` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `departments`
--

INSERT INTO `departments` (`id`, `uuid`, `name`, `description`, `created_at`, `updated_at`) VALUES
(1, 'c4815ceb-e794-4943-8ce0-ca6e45102906', 'Computer Science & Engineering', NULL, '2025-08-25 15:18:57', '2025-08-25 15:18:57'),
(2, 'ec14204d-ce8b-4a75-be1e-bc8042970c8d', 'Electrical & Electronic Engineering', NULL, '2025-08-25 15:18:57', '2025-08-25 15:18:57'),
(3, 'f0915bba-58de-4c0b-8159-e757d3ca436b', 'Mechanical Engineering', NULL, '2025-08-25 15:18:57', '2025-08-25 15:18:57'),
(4, '97b99219-1136-487c-adc8-214f7c3cfd9f', 'Civil Engineering', NULL, '2025-08-25 15:18:57', '2025-08-25 15:18:57'),
(5, '18d50a66-1d96-462f-b93a-36603da5a9aa', 'Architecture', NULL, '2025-08-25 15:18:57', '2025-08-25 15:18:57'),
(6, 'babdc7c1-2ef8-4bd5-a7db-96cc4fa1e894', 'Business Administration', NULL, '2025-08-25 15:18:57', '2025-08-25 15:18:57'),
(7, '0e11fc6e-cafc-4922-9092-875674e0ae1d', 'Economics', NULL, '2025-08-25 15:18:57', '2025-08-25 15:18:57'),
(8, 'dff64c4b-fc07-41cc-8490-6f3b51da2d50', 'English', NULL, '2025-08-25 15:18:57', '2025-08-25 15:18:57'),
(9, 'b6052e9e-ad5d-42b1-8001-013bec1e5109', 'Law', NULL, '2025-08-25 15:18:57', '2025-08-25 15:18:57'),
(10, 'adbd3a75-19a1-4698-8532-38af28f590c4', 'Political Science', NULL, '2025-08-25 15:18:57', '2025-08-25 15:18:57'),
(11, '546a503b-c70b-4035-b98f-7b2c8912fd84', 'Sociology', NULL, '2025-08-25 15:18:57', '2025-08-25 15:18:57'),
(12, '66d3b278-6a93-4f14-ab77-6badf937a462', 'Philosophy', NULL, '2025-08-25 15:18:57', '2025-08-25 15:18:57'),
(13, 'f1238eeb-9521-4128-87fc-166789498bcf', 'Mathematics', NULL, '2025-08-25 15:18:57', '2025-08-25 15:18:57'),
(14, '7f69c637-44c6-45e2-a859-f759942a54e3', 'Physics', NULL, '2025-08-25 15:18:57', '2025-08-25 15:18:57'),
(15, '00672d29-2a82-4671-9c75-74ad7eca1556', 'Chemistry', NULL, '2025-08-25 15:18:57', '2025-08-25 15:18:57'),
(16, 'a022415c-3263-4450-8a3b-dc40781917db', 'Biology', NULL, '2025-08-25 15:18:57', '2025-08-25 15:18:57'),
(17, '75287365-2ee4-4422-86d0-df7c5e6a9885', 'Pharmacy', NULL, '2025-08-25 15:18:57', '2025-08-25 15:18:57'),
(18, '81b19062-52cf-4259-97ff-c750ad9c88cb', 'Public Administration', NULL, '2025-08-25 15:18:57', '2025-08-25 15:18:57'),
(19, 'c067fda5-4407-4cd7-a2ea-b42cb46f75f9', 'Environmental Science', NULL, '2025-08-25 15:18:57', '2025-08-25 15:18:57'),
(20, '02fc7892-ef29-40fb-9d36-d95db3e609fd', 'Psychology', NULL, '2025-08-25 15:18:57', '2025-08-25 15:18:57');

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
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
  `attempts` tinyint UNSIGNED NOT NULL,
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
(4, '2025_08_19_165044_create_categories_table', 1),
(5, '2025_08_19_165318_create_departments_table', 1),
(6, '2025_08_19_165516_create_complaints_table', 1),
(7, '2025_08_19_165957_create_comments_table', 1),
(8, '2025_08_19_170154_create_attachments_table', 1),
(9, '2025_08_20_013905_create_complaint_status_histories_table', 1),
(10, '2025_08_20_014027_create_notifications_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `complaint_id` bigint UNSIGNED DEFAULT NULL,
  `type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `message` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `data` json DEFAULT NULL,
  `read_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('AGviMfBVLsm4C66K5DbjC1Ply0rhSTvOYHg2mJ3F', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiSHpNYWZEczRrNWhidDlma3psbkRCQnpwdUJ1VVF6ZDJTaUJzWkM0YyI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czozMToiaHR0cDovLzEyNy4wLjAuMTo4MDAwL2Rhc2hib2FyZCI7fXM6OToiX3ByZXZpb3VzIjthOjE6e3M6MzoidXJsIjtzOjY5OiJodHRwOi8vMTI3LjAuMC4xOjgwMDAvY29tcGxhaW50cy9kNDY5Njc2YS1jYjg0LTQzMzktYjVmNC05MWM1ZmM0OGI2NTEiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1756135723),
('HuRH6stoIiJlGj7AIIFtuyb4tPMB41TaETrZu8Wm', 61, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiamhqb1RlQWRQTWwyTkZZTmttcmViWUFaSHluZEpNQ3U3b0ZBaEN4QSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fXM6NTA6ImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjtpOjYxO30=', 1756136050);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` enum('student','staff','admin') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'student',
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Kaylee McKenzie', 'cierra.lemke@example.com', '2025-08-25 15:18:56', '$2y$12$92K8SJ7p74Pvy5FYupamOu3f7.AqotRrjpea8Un/NZXx7drRWNyXG', 'student', 'MVjvTyMQe7', '2025-08-25 15:18:56', '2025-08-25 15:18:56'),
(2, 'Bradford Boyer', 'tyrel25@example.org', '2025-08-25 15:18:56', '$2y$12$92K8SJ7p74Pvy5FYupamOu3f7.AqotRrjpea8Un/NZXx7drRWNyXG', 'student', 'pKG2eINPzi', '2025-08-25 15:18:56', '2025-08-25 15:18:56'),
(3, 'Carrie Vandervort', 'kunde.olga@example.org', '2025-08-25 15:18:56', '$2y$12$92K8SJ7p74Pvy5FYupamOu3f7.AqotRrjpea8Un/NZXx7drRWNyXG', 'student', 'J2CrUiqWZU', '2025-08-25 15:18:56', '2025-08-25 15:18:56'),
(4, 'Candida Effertz MD', 'areilly@example.net', '2025-08-25 15:18:56', '$2y$12$92K8SJ7p74Pvy5FYupamOu3f7.AqotRrjpea8Un/NZXx7drRWNyXG', 'student', 'aEJfLUFn1P', '2025-08-25 15:18:56', '2025-08-25 15:18:56'),
(5, 'Ms. Ashtyn Klocko', 'moses93@example.com', '2025-08-25 15:18:56', '$2y$12$92K8SJ7p74Pvy5FYupamOu3f7.AqotRrjpea8Un/NZXx7drRWNyXG', 'student', 'bcrzG0TSQ2', '2025-08-25 15:18:56', '2025-08-25 15:18:56'),
(6, 'Marjory Green', 'brannon03@example.com', '2025-08-25 15:18:56', '$2y$12$92K8SJ7p74Pvy5FYupamOu3f7.AqotRrjpea8Un/NZXx7drRWNyXG', 'student', '9fl0Gq20eW', '2025-08-25 15:18:56', '2025-08-25 15:18:56'),
(7, 'Queenie Renner', 'mcclure.caterina@example.com', '2025-08-25 15:18:56', '$2y$12$92K8SJ7p74Pvy5FYupamOu3f7.AqotRrjpea8Un/NZXx7drRWNyXG', 'student', '50GJAmg0nB', '2025-08-25 15:18:56', '2025-08-25 15:18:56'),
(8, 'Garett McClure', 'quigley.terrill@example.net', '2025-08-25 15:18:56', '$2y$12$92K8SJ7p74Pvy5FYupamOu3f7.AqotRrjpea8Un/NZXx7drRWNyXG', 'student', 'QOUu1yICBs', '2025-08-25 15:18:56', '2025-08-25 15:18:56'),
(9, 'Chelsie Koss II', 'tremaine.aufderhar@example.com', '2025-08-25 15:18:56', '$2y$12$92K8SJ7p74Pvy5FYupamOu3f7.AqotRrjpea8Un/NZXx7drRWNyXG', 'student', 'bMKrip62XW', '2025-08-25 15:18:56', '2025-08-25 15:18:56'),
(10, 'Lazaro Turner V', 'ashly.krajcik@example.net', '2025-08-25 15:18:56', '$2y$12$92K8SJ7p74Pvy5FYupamOu3f7.AqotRrjpea8Un/NZXx7drRWNyXG', 'student', 'se4jsGAmu3', '2025-08-25 15:18:56', '2025-08-25 15:18:56'),
(11, 'Rosie Raynor', 'loy37@example.net', '2025-08-25 15:18:56', '$2y$12$92K8SJ7p74Pvy5FYupamOu3f7.AqotRrjpea8Un/NZXx7drRWNyXG', 'student', 'PcQbR5VW20', '2025-08-25 15:18:56', '2025-08-25 15:18:56'),
(12, 'Prof. Rosemarie Powlowski', 'hwalker@example.org', '2025-08-25 15:18:56', '$2y$12$92K8SJ7p74Pvy5FYupamOu3f7.AqotRrjpea8Un/NZXx7drRWNyXG', 'student', 'So7u0DgqjU', '2025-08-25 15:18:56', '2025-08-25 15:18:56'),
(13, 'Kaylee Marks', 'ortiz.jennifer@example.net', '2025-08-25 15:18:56', '$2y$12$92K8SJ7p74Pvy5FYupamOu3f7.AqotRrjpea8Un/NZXx7drRWNyXG', 'student', 'DqPL91eNXP', '2025-08-25 15:18:56', '2025-08-25 15:18:56'),
(14, 'Mina Roob', 'schuppe.lonzo@example.net', '2025-08-25 15:18:56', '$2y$12$92K8SJ7p74Pvy5FYupamOu3f7.AqotRrjpea8Un/NZXx7drRWNyXG', 'student', 'nEBOlhFvyz', '2025-08-25 15:18:56', '2025-08-25 15:18:56'),
(15, 'Stevie Hammes', 'rath.arielle@example.com', '2025-08-25 15:18:56', '$2y$12$92K8SJ7p74Pvy5FYupamOu3f7.AqotRrjpea8Un/NZXx7drRWNyXG', 'student', 'vRF5FGldBx', '2025-08-25 15:18:56', '2025-08-25 15:18:56'),
(16, 'Beulah Stehr', 'corene41@example.org', '2025-08-25 15:18:56', '$2y$12$92K8SJ7p74Pvy5FYupamOu3f7.AqotRrjpea8Un/NZXx7drRWNyXG', 'student', 's9de5Z099k', '2025-08-25 15:18:56', '2025-08-25 15:18:56'),
(17, 'Jeffry Hickle', 'dhalvorson@example.net', '2025-08-25 15:18:56', '$2y$12$92K8SJ7p74Pvy5FYupamOu3f7.AqotRrjpea8Un/NZXx7drRWNyXG', 'student', 'Hnk9pO1n74', '2025-08-25 15:18:56', '2025-08-25 15:18:56'),
(18, 'Mrs. Alejandra Feil', 'jrippin@example.net', '2025-08-25 15:18:56', '$2y$12$92K8SJ7p74Pvy5FYupamOu3f7.AqotRrjpea8Un/NZXx7drRWNyXG', 'student', '85XorNboE1', '2025-08-25 15:18:56', '2025-08-25 15:18:56'),
(19, 'Rylee Toy', 'felipa09@example.org', '2025-08-25 15:18:56', '$2y$12$92K8SJ7p74Pvy5FYupamOu3f7.AqotRrjpea8Un/NZXx7drRWNyXG', 'student', '4ls16KJT5p', '2025-08-25 15:18:56', '2025-08-25 15:18:56'),
(20, 'Dr. Izaiah Wolf Jr.', 'ikertzmann@example.org', '2025-08-25 15:18:56', '$2y$12$92K8SJ7p74Pvy5FYupamOu3f7.AqotRrjpea8Un/NZXx7drRWNyXG', 'student', 'GMEhpXjaU4', '2025-08-25 15:18:57', '2025-08-25 15:18:57'),
(21, 'Madonna Hermann MD', 'oconner.cletus@example.com', '2025-08-25 15:18:56', '$2y$12$92K8SJ7p74Pvy5FYupamOu3f7.AqotRrjpea8Un/NZXx7drRWNyXG', 'student', 'Q9q6pG8RAr', '2025-08-25 15:18:57', '2025-08-25 15:18:57'),
(22, 'Alvina Lebsack', 'roel.okeefe@example.org', '2025-08-25 15:18:56', '$2y$12$92K8SJ7p74Pvy5FYupamOu3f7.AqotRrjpea8Un/NZXx7drRWNyXG', 'student', 'WVZkn8r832', '2025-08-25 15:18:57', '2025-08-25 15:18:57'),
(23, 'Percy Harber PhD', 'magnolia.king@example.net', '2025-08-25 15:18:56', '$2y$12$92K8SJ7p74Pvy5FYupamOu3f7.AqotRrjpea8Un/NZXx7drRWNyXG', 'student', 'GDnFBxd2GP', '2025-08-25 15:18:57', '2025-08-25 15:18:57'),
(24, 'River Jerde', 'casper.willis@example.com', '2025-08-25 15:18:56', '$2y$12$92K8SJ7p74Pvy5FYupamOu3f7.AqotRrjpea8Un/NZXx7drRWNyXG', 'student', '5hzmQkmrqV', '2025-08-25 15:18:57', '2025-08-25 15:18:57'),
(25, 'Prof. Lupe Bauch', 'wglover@example.net', '2025-08-25 15:18:56', '$2y$12$92K8SJ7p74Pvy5FYupamOu3f7.AqotRrjpea8Un/NZXx7drRWNyXG', 'student', 'Qn9u1f7dNK', '2025-08-25 15:18:57', '2025-08-25 15:18:57'),
(26, 'Prof. Janessa Jacobs', 'elisha99@example.org', '2025-08-25 15:18:56', '$2y$12$92K8SJ7p74Pvy5FYupamOu3f7.AqotRrjpea8Un/NZXx7drRWNyXG', 'student', 'YZm7ARDPtF', '2025-08-25 15:18:57', '2025-08-25 15:18:57'),
(27, 'Lue Schiller', 'denesik.jennie@example.org', '2025-08-25 15:18:56', '$2y$12$92K8SJ7p74Pvy5FYupamOu3f7.AqotRrjpea8Un/NZXx7drRWNyXG', 'student', 'zYm3LtDPxE', '2025-08-25 15:18:57', '2025-08-25 15:18:57'),
(28, 'Ned Witting', 'herzog.greg@example.org', '2025-08-25 15:18:56', '$2y$12$92K8SJ7p74Pvy5FYupamOu3f7.AqotRrjpea8Un/NZXx7drRWNyXG', 'student', 'nPKp7n5kd6', '2025-08-25 15:18:57', '2025-08-25 15:18:57'),
(29, 'Charlotte Carroll', 'von.orie@example.com', '2025-08-25 15:18:56', '$2y$12$92K8SJ7p74Pvy5FYupamOu3f7.AqotRrjpea8Un/NZXx7drRWNyXG', 'student', 'w38T3dFg5m', '2025-08-25 15:18:57', '2025-08-25 15:18:57'),
(30, 'Brittany Beatty', 'amertz@example.com', '2025-08-25 15:18:56', '$2y$12$92K8SJ7p74Pvy5FYupamOu3f7.AqotRrjpea8Un/NZXx7drRWNyXG', 'student', 'sEskUxTgKi', '2025-08-25 15:18:57', '2025-08-25 15:18:57'),
(31, 'Tamara Hartmann', 'eklocko@example.net', '2025-08-25 15:18:56', '$2y$12$92K8SJ7p74Pvy5FYupamOu3f7.AqotRrjpea8Un/NZXx7drRWNyXG', 'student', 'DalcdXi8Uw', '2025-08-25 15:18:57', '2025-08-25 15:18:57'),
(32, 'Chesley Schaden MD', 'davis.nigel@example.net', '2025-08-25 15:18:56', '$2y$12$92K8SJ7p74Pvy5FYupamOu3f7.AqotRrjpea8Un/NZXx7drRWNyXG', 'student', 'Tjl8l2aGB8', '2025-08-25 15:18:57', '2025-08-25 15:18:57'),
(33, 'Mrs. Fatima Hirthe Jr.', 'kilback.piper@example.org', '2025-08-25 15:18:56', '$2y$12$92K8SJ7p74Pvy5FYupamOu3f7.AqotRrjpea8Un/NZXx7drRWNyXG', 'student', 'b452ZQwkYD', '2025-08-25 15:18:57', '2025-08-25 15:18:57'),
(34, 'Otho Trantow IV', 'lawson.cartwright@example.org', '2025-08-25 15:18:56', '$2y$12$92K8SJ7p74Pvy5FYupamOu3f7.AqotRrjpea8Un/NZXx7drRWNyXG', 'student', 'CGVfB13TOK', '2025-08-25 15:18:57', '2025-08-25 15:18:57'),
(35, 'Baylee Robel', 'oflatley@example.net', '2025-08-25 15:18:56', '$2y$12$92K8SJ7p74Pvy5FYupamOu3f7.AqotRrjpea8Un/NZXx7drRWNyXG', 'student', 'OO1D3GLar2', '2025-08-25 15:18:57', '2025-08-25 15:18:57'),
(36, 'Kaylin Russel', 'murphy.schimmel@example.com', '2025-08-25 15:18:56', '$2y$12$92K8SJ7p74Pvy5FYupamOu3f7.AqotRrjpea8Un/NZXx7drRWNyXG', 'student', 'xSwhyDOPkg', '2025-08-25 15:18:57', '2025-08-25 15:18:57'),
(37, 'Zelma Jakubowski Jr.', 'roob.yessenia@example.com', '2025-08-25 15:18:56', '$2y$12$92K8SJ7p74Pvy5FYupamOu3f7.AqotRrjpea8Un/NZXx7drRWNyXG', 'student', '9fFekFZPOX', '2025-08-25 15:18:57', '2025-08-25 15:18:57'),
(38, 'Rubye Veum Sr.', 'lucius.fisher@example.net', '2025-08-25 15:18:56', '$2y$12$92K8SJ7p74Pvy5FYupamOu3f7.AqotRrjpea8Un/NZXx7drRWNyXG', 'student', 'Y7dVEyzRpf', '2025-08-25 15:18:57', '2025-08-25 15:18:57'),
(39, 'Mr. Leon Walsh PhD', 'elnora41@example.com', '2025-08-25 15:18:56', '$2y$12$92K8SJ7p74Pvy5FYupamOu3f7.AqotRrjpea8Un/NZXx7drRWNyXG', 'student', '1v4Y0xXm23', '2025-08-25 15:18:57', '2025-08-25 15:18:57'),
(40, 'Mabelle Kiehn', 'noel67@example.org', '2025-08-25 15:18:56', '$2y$12$92K8SJ7p74Pvy5FYupamOu3f7.AqotRrjpea8Un/NZXx7drRWNyXG', 'student', 'lwIeNKP2rN', '2025-08-25 15:18:57', '2025-08-25 15:18:57'),
(41, 'Jovany Casper', 'ygleichner@example.org', '2025-08-25 15:18:56', '$2y$12$92K8SJ7p74Pvy5FYupamOu3f7.AqotRrjpea8Un/NZXx7drRWNyXG', 'student', '4nWVNmzkxQ', '2025-08-25 15:18:57', '2025-08-25 15:18:57'),
(42, 'Mr. Jaquan Upton DDS', 'harber.anna@example.org', '2025-08-25 15:18:56', '$2y$12$92K8SJ7p74Pvy5FYupamOu3f7.AqotRrjpea8Un/NZXx7drRWNyXG', 'student', 'rICWbKBlSz', '2025-08-25 15:18:57', '2025-08-25 15:18:57'),
(43, 'Chanelle Reichert', 'jgottlieb@example.net', '2025-08-25 15:18:56', '$2y$12$92K8SJ7p74Pvy5FYupamOu3f7.AqotRrjpea8Un/NZXx7drRWNyXG', 'student', 'iuouv0oXwM', '2025-08-25 15:18:57', '2025-08-25 15:18:57'),
(44, 'Minnie Waelchi', 'edward05@example.org', '2025-08-25 15:18:56', '$2y$12$92K8SJ7p74Pvy5FYupamOu3f7.AqotRrjpea8Un/NZXx7drRWNyXG', 'student', 'xwPETmy5l4', '2025-08-25 15:18:57', '2025-08-25 15:18:57'),
(45, 'Mrs. Ofelia Cronin', 'eva63@example.com', '2025-08-25 15:18:56', '$2y$12$92K8SJ7p74Pvy5FYupamOu3f7.AqotRrjpea8Un/NZXx7drRWNyXG', 'student', 'nhFOjRA84D', '2025-08-25 15:18:57', '2025-08-25 15:18:57'),
(46, 'Kiara Gutkowski', 'benedict.considine@example.com', '2025-08-25 15:18:56', '$2y$12$92K8SJ7p74Pvy5FYupamOu3f7.AqotRrjpea8Un/NZXx7drRWNyXG', 'student', '5nJRDpkEyV', '2025-08-25 15:18:57', '2025-08-25 15:18:57'),
(47, 'Sierra Koch I', 'gislason.grayson@example.org', '2025-08-25 15:18:56', '$2y$12$92K8SJ7p74Pvy5FYupamOu3f7.AqotRrjpea8Un/NZXx7drRWNyXG', 'student', 'pUbU9txxXn', '2025-08-25 15:18:57', '2025-08-25 15:18:57'),
(48, 'Prof. Mya Streich', 'kautzer.kendall@example.com', '2025-08-25 15:18:56', '$2y$12$92K8SJ7p74Pvy5FYupamOu3f7.AqotRrjpea8Un/NZXx7drRWNyXG', 'student', 'e9DU3Lduor', '2025-08-25 15:18:57', '2025-08-25 15:18:57'),
(49, 'Prof. Travis Trantow I', 'ualtenwerth@example.com', '2025-08-25 15:18:56', '$2y$12$92K8SJ7p74Pvy5FYupamOu3f7.AqotRrjpea8Un/NZXx7drRWNyXG', 'student', '5kuLNrIvWY', '2025-08-25 15:18:57', '2025-08-25 15:18:57'),
(50, 'Joan DuBuque', 'shanel.rath@example.org', '2025-08-25 15:18:56', '$2y$12$92K8SJ7p74Pvy5FYupamOu3f7.AqotRrjpea8Un/NZXx7drRWNyXG', 'student', 'LzC5425Axy', '2025-08-25 15:18:57', '2025-08-25 15:18:57'),
(51, 'Dallas Kunde', 'klemke@example.org', '2025-08-25 15:19:01', '$2y$12$92K8SJ7p74Pvy5FYupamOu3f7.AqotRrjpea8Un/NZXx7drRWNyXG', 'staff', 'QWSSFc0oLD', '2025-08-25 15:19:01', '2025-08-25 15:19:01'),
(52, 'Mireya Price', 'ydubuque@example.org', '2025-08-25 15:19:01', '$2y$12$92K8SJ7p74Pvy5FYupamOu3f7.AqotRrjpea8Un/NZXx7drRWNyXG', 'staff', '4GfJ0M4d32', '2025-08-25 15:19:01', '2025-08-25 15:19:01'),
(53, 'Fannie Abshire', 'oledner@example.net', '2025-08-25 15:19:01', '$2y$12$92K8SJ7p74Pvy5FYupamOu3f7.AqotRrjpea8Un/NZXx7drRWNyXG', 'staff', 'DoZrHWyrgB', '2025-08-25 15:19:01', '2025-08-25 15:19:01'),
(54, 'Kari Roberts', 'jaiden.marquardt@example.org', '2025-08-25 15:19:01', '$2y$12$92K8SJ7p74Pvy5FYupamOu3f7.AqotRrjpea8Un/NZXx7drRWNyXG', 'staff', 'VC5oHU8ayo', '2025-08-25 15:19:01', '2025-08-25 15:19:01'),
(55, 'Chelsie Langosh', 'marjolaine16@example.com', '2025-08-25 15:19:01', '$2y$12$92K8SJ7p74Pvy5FYupamOu3f7.AqotRrjpea8Un/NZXx7drRWNyXG', 'staff', 'ogH1D27yNq', '2025-08-25 15:19:01', '2025-08-25 15:19:01'),
(56, 'Mrs. Annabell Gorczany', 'sabina.kilback@example.org', '2025-08-25 15:19:01', '$2y$12$92K8SJ7p74Pvy5FYupamOu3f7.AqotRrjpea8Un/NZXx7drRWNyXG', 'staff', 'Q1TKuk4JEI', '2025-08-25 15:19:01', '2025-08-25 15:19:01'),
(57, 'Ms. Verna Satterfield V', 'hcassin@example.org', '2025-08-25 15:19:01', '$2y$12$92K8SJ7p74Pvy5FYupamOu3f7.AqotRrjpea8Un/NZXx7drRWNyXG', 'staff', 'RyewiGhTpW', '2025-08-25 15:19:01', '2025-08-25 15:19:01'),
(58, 'Chelsie Treutel DVM', 'tromp.jo@example.net', '2025-08-25 15:19:01', '$2y$12$92K8SJ7p74Pvy5FYupamOu3f7.AqotRrjpea8Un/NZXx7drRWNyXG', 'staff', '5rowZfXolK', '2025-08-25 15:19:01', '2025-08-25 15:19:01'),
(59, 'Mrs. Kaycee Williamson MD', 'izaiah.leffler@example.org', '2025-08-25 15:19:01', '$2y$12$92K8SJ7p74Pvy5FYupamOu3f7.AqotRrjpea8Un/NZXx7drRWNyXG', 'staff', 'F9RyNz7IHE', '2025-08-25 15:19:01', '2025-08-25 15:19:01'),
(60, 'Roxane Witting', 'daniela.carter@example.com', '2025-08-25 15:19:01', '$2y$12$92K8SJ7p74Pvy5FYupamOu3f7.AqotRrjpea8Un/NZXx7drRWNyXG', 'staff', '97n1LcSnoQ', '2025-08-25 15:19:01', '2025-08-25 15:19:01'),
(61, 'Admin', 'admin@admin.com', '2025-08-25 15:19:01', '$2y$12$92K8SJ7p74Pvy5FYupamOu3f7.AqotRrjpea8Un/NZXx7drRWNyXG', 'admin', 'rqubMyoLZy', '2025-08-25 15:19:01', '2025-08-25 15:19:01');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `attachments`
--
ALTER TABLE `attachments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `attachments_complaint_id_foreign` (`complaint_id`);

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
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `categories_uuid_unique` (`uuid`);

--
-- Indexes for table `comments`
--
ALTER TABLE `comments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `comments_uuid_unique` (`uuid`),
  ADD KEY `comments_user_id_foreign` (`user_id`),
  ADD KEY `comments_complaint_id_created_at_index` (`complaint_id`,`created_at`);

--
-- Indexes for table `complaints`
--
ALTER TABLE `complaints`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `complaints_uuid_unique` (`uuid`),
  ADD KEY `complaints_department_id_foreign` (`department_id`),
  ADD KEY `complaints_status_created_at_index` (`status`,`created_at`),
  ADD KEY `complaints_user_id_status_index` (`user_id`,`status`),
  ADD KEY `complaints_assigned_to_status_index` (`assigned_to`,`status`),
  ADD KEY `complaints_category_id_status_index` (`category_id`,`status`);

--
-- Indexes for table `complaint_status_histories`
--
ALTER TABLE `complaint_status_histories`
  ADD PRIMARY KEY (`id`),
  ADD KEY `complaint_status_histories_complaint_id_created_at_index` (`complaint_id`,`created_at`);

--
-- Indexes for table `departments`
--
ALTER TABLE `departments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `departments_uuid_unique` (`uuid`);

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
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `notifications_complaint_id_foreign` (`complaint_id`),
  ADD KEY `notifications_user_id_read_at_index` (`user_id`,`read_at`),
  ADD KEY `notifications_created_at_index` (`created_at`);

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
-- AUTO_INCREMENT for table `attachments`
--
ALTER TABLE `attachments`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `comments`
--
ALTER TABLE `comments`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=101;

--
-- AUTO_INCREMENT for table `complaints`
--
ALTER TABLE `complaints`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=101;

--
-- AUTO_INCREMENT for table `complaint_status_histories`
--
ALTER TABLE `complaint_status_histories`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `departments`
--
ALTER TABLE `departments`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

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
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=62;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `attachments`
--
ALTER TABLE `attachments`
  ADD CONSTRAINT `attachments_complaint_id_foreign` FOREIGN KEY (`complaint_id`) REFERENCES `complaints` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `comments`
--
ALTER TABLE `comments`
  ADD CONSTRAINT `comments_complaint_id_foreign` FOREIGN KEY (`complaint_id`) REFERENCES `complaints` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `comments_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `complaints`
--
ALTER TABLE `complaints`
  ADD CONSTRAINT `complaints_assigned_to_foreign` FOREIGN KEY (`assigned_to`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `complaints_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `complaints_department_id_foreign` FOREIGN KEY (`department_id`) REFERENCES `departments` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `complaints_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `complaint_status_histories`
--
ALTER TABLE `complaint_status_histories`
  ADD CONSTRAINT `complaint_status_histories_complaint_id_foreign` FOREIGN KEY (`complaint_id`) REFERENCES `complaints` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `notifications_complaint_id_foreign` FOREIGN KEY (`complaint_id`) REFERENCES `complaints` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `notifications_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
