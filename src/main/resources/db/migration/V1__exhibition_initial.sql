-- MySQL dump 10.13  Distrib 26.10.0, for macos27.2 (arm64)
--
-- ------------------------------------------------------
-- Server version	8.0.36

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `boards`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `boards` (
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `author_user_id` binary(16) NOT NULL,
  `exhibition_id` binary(16) NOT NULL,
  `id` binary(16) NOT NULL,
  `title` varchar(200) NOT NULL,
  `content` text NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FKgrafuw8h1k4s2wmr6fxsh46hy` (`author_user_id`),
  KEY `FKlkwojc8fa7yfdfkeq8wbsma7q` (`exhibition_id`),
  CONSTRAINT `FKgrafuw8h1k4s2wmr6fxsh46hy` FOREIGN KEY (`author_user_id`) REFERENCES `users` (`id`),
  CONSTRAINT `FKlkwojc8fa7yfdfkeq8wbsma7q` FOREIGN KEY (`exhibition_id`) REFERENCES `exhibition_services` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
--


--
-- Table structure for table `categories`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categories` (
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `exhibition_id` binary(16) NOT NULL,
  `id` binary(16) NOT NULL,
  `name` varchar(128) NOT NULL,
  `slug` varchar(160) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_categories_exhibition_name` (`exhibition_id`,`name`),
  UNIQUE KEY `uk_categories_exhibition_slug` (`exhibition_id`,`slug`),
  KEY `FKl5s7yc221to8rsbdg2764waik` (`exhibition_id`),
  CONSTRAINT `FKl5s7yc221to8rsbdg2764waik` FOREIGN KEY (`exhibition_id`) REFERENCES `exhibition_services` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
--


--
-- Table structure for table `event_periods`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `event_periods` (
  `created_at` datetime(6) NOT NULL,
  `end_time` datetime(6) NOT NULL,
  `start_time` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `exhibition_id` binary(16) NOT NULL,
  `id` binary(16) NOT NULL,
  `name` varchar(50) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FK5k7rvx0mj6sgb0xk2bsvl8omc` (`exhibition_id`),
  CONSTRAINT `FK5k7rvx0mj6sgb0xk2bsvl8omc` FOREIGN KEY (`exhibition_id`) REFERENCES `exhibition_services` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
--


--
-- Table structure for table `exhibition_services`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `exhibition_services` (
  `popup_enabled` bit(1) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `id` binary(16) NOT NULL,
  `intro_video_media_id` binary(16) DEFAULT NULL,
  `logo_media_id` binary(16) DEFAULT NULL,
  `popup_image_media_id` binary(16) DEFAULT NULL,
  `slug` varchar(64) NOT NULL,
  `name` varchar(128) NOT NULL,
  `intro_title` varchar(200) DEFAULT NULL,
  `description` text,
  `intro_description` text,
  `popup_url` text,
  `domain` varchar(255) DEFAULT NULL,
  `banner_enabled` bit(1) NOT NULL,
  `custom_domain` varchar(255) DEFAULT NULL,
  `default_domain` varchar(255) DEFAULT NULL,
  `banner_media_id` binary(16) DEFAULT NULL,
  `default_to_latest_event_period` bit(1) NOT NULL,
  `show_awards` bit(1) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKaibbuv1kc3540quil0mp97xhb` (`slug`),
  UNIQUE KEY `UKfndjp472pw55drbi8yny90h20` (`name`),
  UNIQUE KEY `domain` (`domain`),
  UNIQUE KEY `UK47p9acvlrmboxblalim904mg4` (`custom_domain`),
  UNIQUE KEY `UKomn5dgnd8afu5jpt2auvyutur` (`default_domain`),
  KEY `FKgqbpf45d1565m7am3mpum4rsh` (`intro_video_media_id`),
  KEY `FKq1i7auvq5gt8fon37vhdd2bht` (`logo_media_id`),
  KEY `FK4ps99cxqrl5qc6kn3h37vrpee` (`popup_image_media_id`),
  KEY `FKdq84t3b2m2segtag8e8l5lrrf` (`banner_media_id`),
  CONSTRAINT `FK4ps99cxqrl5qc6kn3h37vrpee` FOREIGN KEY (`popup_image_media_id`) REFERENCES `media_assets` (`id`),
  CONSTRAINT `FKdq84t3b2m2segtag8e8l5lrrf` FOREIGN KEY (`banner_media_id`) REFERENCES `media_assets` (`id`),
  CONSTRAINT `FKgqbpf45d1565m7am3mpum4rsh` FOREIGN KEY (`intro_video_media_id`) REFERENCES `media_assets` (`id`),
  CONSTRAINT `FKq1i7auvq5gt8fon37vhdd2bht` FOREIGN KEY (`logo_media_id`) REFERENCES `media_assets` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
--


--
-- Table structure for table `item_classification_map`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `item_classification_map` (
  `created_at` datetime(6) NOT NULL,
  `classification_id` binary(16) NOT NULL,
  `id` binary(16) NOT NULL,
  `item_id` binary(16) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_item_classification_map_item_classification` (`item_id`,`classification_id`),
  KEY `FKso31o8uft96rx59xnsyqoo2x7` (`classification_id`),
  CONSTRAINT `FKg20shjljfx04y427hwfmkki5r` FOREIGN KEY (`item_id`) REFERENCES `items` (`id`),
  CONSTRAINT `FKso31o8uft96rx59xnsyqoo2x7` FOREIGN KEY (`classification_id`) REFERENCES `item_classifications` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
--


--
-- Table structure for table `item_classifications`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `item_classifications` (
  `created_at` datetime(6) NOT NULL,
  `exhibition_id` binary(16) NOT NULL,
  `id` binary(16) NOT NULL,
  `name` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_item_classification_exhibition_name` (`exhibition_id`,`name`),
  CONSTRAINT `FK2225lkvkwg8vgkiv59d6uii16` FOREIGN KEY (`exhibition_id`) REFERENCES `exhibition_services` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
--


--
-- Table structure for table `item_likes`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `item_likes` (
  `created_at` datetime(6) NOT NULL,
  `id` binary(16) NOT NULL,
  `item_id` binary(16) NOT NULL,
  `user_id` binary(16) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_item_likes_item_user` (`item_id`,`user_id`),
  KEY `FKawwautk2buy54joa1h2db0d11` (`user_id`),
  CONSTRAINT `FKawwautk2buy54joa1h2db0d11` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  CONSTRAINT `FKgu3xn8p6hh5gd14avjx8adowk` FOREIGN KEY (`item_id`) REFERENCES `items` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
--


--
-- Table structure for table `items`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `items` (
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `category_id` binary(16) NOT NULL,
  `event_period_id` binary(16) DEFAULT NULL,
  `exhibition_id` binary(16) NOT NULL,
  `id` binary(16) NOT NULL,
  `poster_media_id` binary(16) DEFAULT NULL,
  `presentation_video_media_id` binary(16) DEFAULT NULL,
  `thumbnail_media_id` binary(16) DEFAULT NULL,
  `title` varchar(200) NOT NULL,
  `advisor_names` text,
  `description` text,
  `participant_names` text,
  `participant_emails` text,
  `awarded` bit(1) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FKjcdcde7htb3tyjgouo4g9xbmr` (`category_id`),
  KEY `FKt70tae28ak3xilm6lgvoxlryl` (`event_period_id`),
  KEY `FKjrlunpdrhqqm1eu0mttufgx1n` (`exhibition_id`),
  KEY `FKppvgvqncb61qfq6dkegwicr68` (`poster_media_id`),
  KEY `FK9q6325ryu8518wkbqvr1ornxu` (`presentation_video_media_id`),
  KEY `FKaswyj3gndareh5yyf7d3w44va` (`thumbnail_media_id`),
  CONSTRAINT `FK9q6325ryu8518wkbqvr1ornxu` FOREIGN KEY (`presentation_video_media_id`) REFERENCES `media_assets` (`id`),
  CONSTRAINT `FKaswyj3gndareh5yyf7d3w44va` FOREIGN KEY (`thumbnail_media_id`) REFERENCES `media_assets` (`id`),
  CONSTRAINT `FKjcdcde7htb3tyjgouo4g9xbmr` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`),
  CONSTRAINT `FKjrlunpdrhqqm1eu0mttufgx1n` FOREIGN KEY (`exhibition_id`) REFERENCES `exhibition_services` (`id`),
  CONSTRAINT `FKppvgvqncb61qfq6dkegwicr68` FOREIGN KEY (`poster_media_id`) REFERENCES `media_assets` (`id`),
  CONSTRAINT `FKt70tae28ak3xilm6lgvoxlryl` FOREIGN KEY (`event_period_id`) REFERENCES `event_periods` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
--


--
-- Table structure for table `media_assets`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `media_assets` (
  `created_at` datetime(6) NOT NULL,
  `size` bigint NOT NULL,
  `exhibition_id` binary(16) NOT NULL,
  `id` binary(16) NOT NULL,
  `item_id` binary(16) DEFAULT NULL,
  `media_type` varchar(50) NOT NULL,
  `object_key` varchar(255) NOT NULL,
  `board_id` binary(16) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FKa7cfyn3aqc9rjlu2b6c9rv3lx` (`exhibition_id`),
  KEY `FKsmk5g7u0jbedgdrt4wyyewxle` (`item_id`),
  KEY `FKhi604v2rg5l9f5huapmxf4hhk` (`board_id`),
  CONSTRAINT `FKa7cfyn3aqc9rjlu2b6c9rv3lx` FOREIGN KEY (`exhibition_id`) REFERENCES `exhibition_services` (`id`),
  CONSTRAINT `FKhi604v2rg5l9f5huapmxf4hhk` FOREIGN KEY (`board_id`) REFERENCES `boards` (`id`),
  CONSTRAINT `FKsmk5g7u0jbedgdrt4wyyewxle` FOREIGN KEY (`item_id`) REFERENCES `items` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
--


--
-- Table structure for table `user_exhibition_admin`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_exhibition_admin` (
  `id` binary(16) NOT NULL,
  `exhibition_id` binary(16) NOT NULL,
  `user_id` binary(16) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_user_exhibition_admin_user_exhibition` (`user_id`,`exhibition_id`),
  KEY `FKe314tg2qq72mfft8r08m6g5fv` (`exhibition_id`),
  CONSTRAINT `FKe314tg2qq72mfft8r08m6g5fv` FOREIGN KEY (`exhibition_id`) REFERENCES `exhibition_services` (`id`),
  CONSTRAINT `FKfae1m3bml467h4578eccb6o02` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
--


--
-- Table structure for table `users`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `created_at` datetime(6) NOT NULL,
  `last_login_at` datetime(6) DEFAULT NULL,
  `updated_at` datetime(6) NOT NULL,
  `id` binary(16) NOT NULL,
  `role` varchar(20) NOT NULL,
  `name` varchar(100) NOT NULL,
  `ci` varchar(200) NOT NULL,
  `email` varchar(200) DEFAULT NULL,
  `department` varchar(100) DEFAULT NULL,
  `phone_number` varchar(30) DEFAULT NULL,
  `registration_completed` bit(1) NOT NULL,
  `student_number` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_users_ci` (`ci`),
  UNIQUE KEY `uk_users_email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
--

/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-22  2:00:25
