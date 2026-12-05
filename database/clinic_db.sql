-- MySQL dump 10.13  Distrib 8.0.40, for Win64 (x86_64)
--
-- Host: localhost    Database: clinic_db
-- ------------------------------------------------------
-- Server version	8.0.40

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `appointments`
--

DROP TABLE IF EXISTS `appointments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `appointments` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `time` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `appointment_date` timestamp NULL DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '0',
  `patient_id` int unsigned NOT NULL,
  `doctor_id` int unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `appointments`
--

LOCK TABLES `appointments` WRITE;
/*!40000 ALTER TABLE `appointments` DISABLE KEYS */;
INSERT INTO `appointments` VALUES (1,'admin',NULL,'Monday 08:30 AM-05:00 PM','2026-09-15 17:00:00',0,1,3,'2026-09-13 05:17:58','2026-09-13 05:21:26'),(2,'admin',NULL,'Thursday 08:30 AM-05:00 PM','2026-09-22 17:00:00',0,2,4,'2026-09-13 05:18:52','2026-09-13 05:18:52'),(3,'admin',NULL,'Monday 08:30 AM-05:00 PM','2026-09-22 17:00:00',0,4,3,'2026-09-13 05:19:20','2026-09-13 05:19:20'),(4,'admin',NULL,'Wednesday 08:30 AM-05:00 PM','2026-09-24 17:00:00',0,5,4,'2026-09-13 05:19:44','2026-09-13 05:19:44'),(5,'admin',NULL,'Monday 08:00 AM-05:00 PM','2026-09-29 17:00:00',0,10,1,'2026-09-13 05:20:20','2026-09-13 05:20:20'),(6,'admin',NULL,'Friday 07:30 AM-05:30 PM','2026-09-29 17:00:00',0,2,5,'2026-09-13 05:20:48','2026-09-13 05:20:48'),(7,'admin',NULL,'Wednesday 08:30 AM-05:00 PM','2026-09-25 17:00:00',0,5,3,'2026-09-13 05:21:14','2026-09-13 05:21:14'),(8,'admin',NULL,'Thursday 08:30 AM-05:00 PM','2026-09-27 17:00:00',0,2,3,'2026-09-13 05:21:56','2026-09-13 05:21:56'),(9,'admin',NULL,'Tuesday 08:30 AM-05:00 PM','2026-09-27 17:00:00',0,2,4,'2026-09-13 05:22:26','2026-09-13 05:22:26'),(10,'admin',NULL,'Wednesday 08:30 AM-05:00 PM','2026-09-17 17:00:00',0,4,3,'2026-09-13 05:23:38','2026-09-13 05:23:38');
/*!40000 ALTER TABLE `appointments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `departments`
--

DROP TABLE IF EXISTS `departments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `departments` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `departments`
--

LOCK TABLES `departments` WRITE;
/*!40000 ALTER TABLE `departments` DISABLE KEYS */;
INSERT INTO `departments` VALUES (1,'Genaral Dentistry','2026-09-13 03:05:09','2026-09-13 03:05:09'),(2,'Orthodontics','2026-09-13 03:05:39','2026-09-13 03:05:39'),(3,'Oral Surgery','2026-09-13 03:06:06','2026-09-13 03:06:06'),(4,'Pediatric Dentistry','2026-09-13 03:07:56','2026-09-13 03:07:56'),(5,'Periodontics','2026-09-13 03:08:55','2026-09-13 03:08:55'),(6,'Dental Cleaning','2026-09-13 03:10:03','2026-09-13 03:10:03');
/*!40000 ALTER TABLE `departments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `doctor_referreds`
--

DROP TABLE IF EXISTS `doctor_referreds`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `doctor_referreds` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `doctor_id` int unsigned NOT NULL,
  `invoice_id` int unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `doctor_referreds`
--

LOCK TABLES `doctor_referreds` WRITE;
/*!40000 ALTER TABLE `doctor_referreds` DISABLE KEYS */;
INSERT INTO `doctor_referreds` VALUES (1,2,1,'2026-10-25 03:51:32','2026-10-25 03:51:32');
/*!40000 ALTER TABLE `doctor_referreds` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `doctors`
--

DROP TABLE IF EXISTS `doctors`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `doctors` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `employee_id` int unsigned NOT NULL,
  `fee` double(8,2) NOT NULL,
  `opd_charge` double(8,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `doctors`
--

LOCK TABLES `doctors` WRITE;
/*!40000 ALTER TABLE `doctors` DISABLE KEYS */;
INSERT INTO `doctors` VALUES (1,1,10.00,5.00,'2026-09-13 05:12:06','2026-09-13 05:12:06'),(2,6,20.00,23.00,'2026-09-13 05:13:02','2026-09-13 05:13:02'),(3,6,10.00,9.00,'2026-09-13 05:13:30','2026-09-13 05:13:30'),(4,7,56.00,7.00,'2026-09-13 05:13:44','2026-09-13 05:13:44'),(5,9,12.00,4.00,'2026-09-13 05:13:59','2026-09-13 05:13:59'),(6,9,34.00,23.00,'2026-09-13 05:29:41','2026-09-13 05:29:41'),(7,11,45.00,23.00,'2026-09-13 05:29:59','2026-09-13 05:29:59'),(8,12,34.00,23.00,'2026-09-13 05:30:10','2026-09-13 05:30:10'),(9,13,34.00,23.00,'2026-09-13 05:30:21','2026-09-13 05:30:21'),(10,1,324.00,20.00,'2026-09-13 05:30:33','2026-09-13 05:30:33');
/*!40000 ALTER TABLE `doctors` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `employees`
--

DROP TABLE IF EXISTS `employees`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `employees` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `first_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `middle_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `last_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `education` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `certificate` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `speciality` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `working_day` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `in_time` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `out_time` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `department_id` int unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `employees`
--

LOCK TABLES `employees` WRITE;
/*!40000 ALTER TABLE `employees` DISABLE KEYS */;
INSERT INTO `employees` VALUES (1,'DR.sovan',NULL,'narith','narith234@gmail.com','Svr,Svr','097654321',NULL,NULL,NULL,NULL,'Monday','08:00 AM','05:00 PM','Doctor',1,'2026-09-13 03:25:09','2026-09-13 03:25:09'),(2,'Sok',NULL,'Virun','run45@gmail.com','Svr,Svr','0782764782',NULL,NULL,NULL,NULL,'Tuesday','08:30 AM','01:30 PM','Reception',2,'2026-09-13 03:29:56','2026-09-13 03:29:56'),(3,'Di',NULL,'vantara','tara12@gmail.com','PP','092315673',NULL,NULL,NULL,NULL,'Tuesday,Wednesday,Friday','07:00 AM','05:30 PM','Nurse',6,'2026-09-13 03:33:27','2026-09-13 03:33:27'),(4,'Cham',NULL,'nary','nary34@gmail.com','Kps','093773672',NULL,NULL,NULL,NULL,'Monday,Tuesday,Wednesday,Thursday,Friday,Saturday','08:00 AM','05:00 PM','Nurse',6,'2026-09-13 03:36:43','2026-09-13 03:36:43'),(5,'Sok',NULL,'Vannita','nita25@gmail.com','Svr','082747264',NULL,NULL,NULL,NULL,'Sunday,Monday,Friday,Saturday','08:00 AM','05:00 PM','Nurse',6,'2026-09-13 03:38:25','2026-09-13 03:38:25'),(6,'DR.so',NULL,'vanred','red34@gmail.com','Svr','093748343',NULL,NULL,NULL,NULL,'Monday,Tuesday,Wednesday,Thursday','08:30 AM','05:00 PM','Doctor',4,'2026-09-13 03:47:21','2026-09-13 03:47:21'),(7,'DR.DR.so','van','vanroth','red34@gmail.com','Svr','093748343',NULL,NULL,NULL,NULL,'Monday,Tuesday,Wednesday,Thursday','08:30 AM','05:00 PM','Doctor',4,'2026-09-13 03:47:27','2026-09-13 05:00:43'),(8,'So',NULL,'Vandara','Ra5678@gmail.com','Svr','083878272',NULL,NULL,NULL,NULL,'Sunday,Monday,Tuesday,Wednesday,Thursday,Friday,Saturday','07:30 AM','05:30 PM','Pharmacy',4,'2026-09-13 03:53:13','2026-09-13 03:53:13'),(9,'DR.Da',NULL,'kavin','vin34@gmail.com','Svr','097654321',NULL,NULL,NULL,NULL,'Sunday,Monday,Tuesday,Wednesday,Thursday,Friday,Saturday','07:30 AM','05:30 PM','Doctor',1,'2026-09-13 03:55:48','2026-09-13 03:55:48'),(10,'norith',NULL,'yatith','tith23@gmail.com','Svr','0973863762',NULL,NULL,NULL,NULL,'Sunday,Monday,Tuesday,Wednesday,Thursday,Friday,Saturday','08:00 AM','05:00 PM','Nurse',6,'2026-09-13 05:05:51','2026-09-13 05:05:51'),(11,'DR.fafa',NULL,'tota','toto23@gmail.com','Svr','038497483',NULL,NULL,NULL,NULL,'Sunday,Monday,Tuesday,Wednesday,Thursday,Friday','08:30 AM','05:00 PM','Doctor',4,'2026-09-13 05:25:43','2026-09-13 05:25:43'),(12,'DR.davan',NULL,'sireach','reach20@gmail.com','Svr','0972873821',NULL,NULL,NULL,NULL,'Sunday,Monday','12:30 AM','08:00 PM','Doctor',3,'2026-09-13 05:26:55','2026-09-13 05:26:55'),(13,'DR.soti',NULL,'voth','voth23@gmail.com','Svr','0288748372',NULL,NULL,NULL,NULL,'Sunday,Monday','08:00 AM','05:00 PM','Doctor',2,'2026-09-13 05:28:55','2026-09-13 05:28:55');
/*!40000 ALTER TABLE `employees` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `examination_results`
--

DROP TABLE IF EXISTS `examination_results`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `examination_results` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `test_report_id` int unsigned NOT NULL,
  `macroscopic_result` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `microscopic_result` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `result` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `examination_results_test_report_id_foreign` (`test_report_id`),
  CONSTRAINT `examination_results_test_report_id_foreign` FOREIGN KEY (`test_report_id`) REFERENCES `test_reports` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `examination_results`
--

LOCK TABLES `examination_results` WRITE;
/*!40000 ALTER TABLE `examination_results` DISABLE KEYS */;
/*!40000 ALTER TABLE `examination_results` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `hospitals`
--

DROP TABLE IF EXISTS `hospitals`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hospitals` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slogan` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `logo` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `address` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `contact` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `pan_no` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `registration_no` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `invoice_message` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `website` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `invoice_prefix` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'LWC-',
  `patient_prefix` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'LWC-',
  `tax_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tax_percent` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `hospitals`
--

LOCK TABLES `hospitals` WRITE;
/*!40000 ALTER TABLE `hospitals` DISABLE KEYS */;
INSERT INTO `hospitals` VALUES (1,'Lokanthali Welness Clinic','Enhancing Life, Excelling Incase...','uploads/logo.png','Lokanthali-1, Madhyapur Thimi, Bhaktpur,Nepal ','+9779860479432 ,+9779846288255','lwc2074@gmail.com','123','12345','Invoice','lwc.health.com','Our moto healty life.','LWC-','LWC-','Health Tax',5,NULL,NULL);
/*!40000 ALTER TABLE `hospitals` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `invoice_returns`
--

DROP TABLE IF EXISTS `invoice_returns`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `invoice_returns` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `invoice_id` int unsigned NOT NULL,
  `return_amount` double(8,2) NOT NULL,
  `return_reason` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_id` int unsigned NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `invoice_returns_invoice_id_foreign` (`invoice_id`),
  KEY `invoice_returns_user_id_foreign` (`user_id`),
  CONSTRAINT `invoice_returns_invoice_id_foreign` FOREIGN KEY (`invoice_id`) REFERENCES `invoices` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `invoice_returns_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `invoice_returns`
--

LOCK TABLES `invoice_returns` WRITE;
/*!40000 ALTER TABLE `invoice_returns` DISABLE KEYS */;
/*!40000 ALTER TABLE `invoice_returns` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `invoices`
--

DROP TABLE IF EXISTS `invoices`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `invoices` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int unsigned NOT NULL,
  `invoice_no` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `payment_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Cash',
  `comment` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `total_amount` double(8,2) NOT NULL,
  `sub_total` double(28,21) NOT NULL,
  `tax_amount` double(28,21) NOT NULL,
  `discount` double(8,2) DEFAULT NULL,
  `cash` double(8,2) DEFAULT NULL,
  `patient_id` int unsigned NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `invoices`
--

LOCK TABLES `invoices` WRITE;
/*!40000 ALTER TABLE `invoices` DISABLE KEYS */;
INSERT INTO `invoices` VALUES (1,1,'LWC-1','Cash',NULL,3.15,3.000000000000000000000,0.150000000000000000000,NULL,6.00,3,1,'2026-10-25 03:51:32','2026-10-25 03:51:32',NULL);
/*!40000 ALTER TABLE `invoices` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=36 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES (1,'2013_05_03_144856_create_hospitals_table',1),(2,'2014_10_12_000000_create_users_table',1),(3,'2014_10_12_100000_create_password_resets_table',1),(4,'2016_09_04_000000_create_roles_table',1),(5,'2017_05_03_105229_create_departments_table',1),(6,'2017_05_03_108812_create_employees_table',1),(7,'2017_05_03_113257_create_doctors_table',1),(8,'2017_05_03_113812_create_services_table',1),(9,'2017_05_03_114713_create_patients_table',1),(10,'2017_05_03_144134_create_appointments_table',1),(11,'2017_05_07_103011_create_invoices_table',1),(12,'2017_05_07_103212_create_service_sales_table',1),(13,'2017_05_10_172506_create_temps_table',1),(14,'2017_05_12_115857_create_tests_table',1),(15,'2017_05_12_121150_create_test_references_table',1),(16,'2017_05_13_084837_create_test_test_reference_table',1),(17,'2017_05_13_160840_create_reports_table',1),(18,'2017_05_16_134531_create_opd_sales_table',1),(19,'2017_05_20_112840_create_test_reports_table',1),(20,'2017_05_21_065026_create_test_results_table',1),(21,'2017_05_26_141428_create_invoice_returns_table',1),(22,'2017_05_27_142501_create_doctor_referreds_table',1),(23,'2017_05_29_154917_create_packages_table',1),(24,'2017_05_29_155432_create_package_tests_table',1),(25,'2017_05_29_155748_create_package_sales_table',1),(26,'2017_06_13_061359_create_permission_role_table',1),(27,'2017_06_23_151525_create_reference_results_table',1),(28,'2017_06_23_153028_create_test_examinations_table',1),(29,'2017_06_23_155143_create_examination_results_table',1),(30,'2017_06_23_155601_create_test_antibiotics_table',1),(31,'2017_06_23_155702_create_test_test_antibiotic_table',1),(32,'2017_06_23_164519_create_permissions_table',1),(33,'2017_07_03_143253_create_test_stains_table',1),(34,'2017_07_04_164725_create_test_reference_results_table',1),(35,'2017_07_08_070551_create_test_antibiotic_results_table',1);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `opd_sales`
--

DROP TABLE IF EXISTS `opd_sales`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `opd_sales` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `opd_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `doctor_id` int unsigned NOT NULL,
  `invoice_id` int unsigned NOT NULL,
  `doctor_fee` double(8,4) NOT NULL,
  `opd_charge` double(8,4) NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `opd_sales_doctor_id_foreign` (`doctor_id`),
  KEY `opd_sales_invoice_id_foreign` (`invoice_id`),
  CONSTRAINT `opd_sales_doctor_id_foreign` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `opd_sales_invoice_id_foreign` FOREIGN KEY (`invoice_id`) REFERENCES `invoices` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `opd_sales`
--

LOCK TABLES `opd_sales` WRITE;
/*!40000 ALTER TABLE `opd_sales` DISABLE KEYS */;
/*!40000 ALTER TABLE `opd_sales` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `package_sales`
--

DROP TABLE IF EXISTS `package_sales`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `package_sales` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `package_id` int unsigned NOT NULL,
  `invoice_id` int unsigned NOT NULL,
  `patient_id` int unsigned NOT NULL,
  `package_price` double(8,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `package_sales_package_id_foreign` (`package_id`),
  KEY `package_sales_invoice_id_foreign` (`invoice_id`),
  KEY `package_sales_patient_id_foreign` (`patient_id`),
  CONSTRAINT `package_sales_invoice_id_foreign` FOREIGN KEY (`invoice_id`) REFERENCES `invoices` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `package_sales_package_id_foreign` FOREIGN KEY (`package_id`) REFERENCES `packages` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `package_sales_patient_id_foreign` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `package_sales`
--

LOCK TABLES `package_sales` WRITE;
/*!40000 ALTER TABLE `package_sales` DISABLE KEYS */;
/*!40000 ALTER TABLE `package_sales` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `package_tests`
--

DROP TABLE IF EXISTS `package_tests`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `package_tests` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `package_id` int unsigned NOT NULL,
  `test_id` int unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `package_tests`
--

LOCK TABLES `package_tests` WRITE;
/*!40000 ALTER TABLE `package_tests` DISABLE KEYS */;
/*!40000 ALTER TABLE `package_tests` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `packages`
--

DROP TABLE IF EXISTS `packages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `packages` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `price` double(8,4) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `packages`
--

LOCK TABLES `packages` WRITE;
/*!40000 ALTER TABLE `packages` DISABLE KEYS */;
/*!40000 ALTER TABLE `packages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `password_resets`
--

DROP TABLE IF EXISTS `password_resets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `password_resets` (
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  KEY `password_resets_email_index` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `password_resets`
--

LOCK TABLES `password_resets` WRITE;
/*!40000 ALTER TABLE `password_resets` DISABLE KEYS */;
/*!40000 ALTER TABLE `password_resets` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `patients`
--

DROP TABLE IF EXISTS `patients`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `patients` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `first_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `middle_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `last_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `age` int NOT NULL,
  `phone` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `gender` enum('Male','Female','Other') COLLATE utf8mb4_unicode_ci NOT NULL,
  `birth_date` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `country` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Nepal',
  `state` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Bagmati',
  `district` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Kathmandu',
  `location` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `occupation` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `relative_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `relative_phone` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `marital_status` enum('single','married','other') COLLATE utf8mb4_unicode_ci NOT NULL,
  `blood_group` enum('A+','A-','B+','AB+','AB-','B-','O+','O-') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `patients`
--

LOCK TABLES `patients` WRITE;
/*!40000 ALTER TABLE `patients` DISABLE KEYS */;
INSERT INTO `patients` VALUES (1,'srey',NULL,'roth','roth@gmail.com',22,'098765436','Female','2005-04-08','svay rieng','svr','svr','svay rieng',NULL,NULL,'roth','098765436','married','B-','2026-08-08 02:54:06','2026-08-08 02:54:06',NULL),(2,'reach',NULL,'ny','ny12@gmail.com',30,'0987771234','Male','1998-02-03','PP','PP','Svr','PP',NULL,NULL,'nyreach','0987654326','married','A+','2026-09-13 02:47:33','2026-09-13 02:47:33',NULL),(3,'So',NULL,'nitith','tith23@gmail.com',32,'097876543','Male','1996-06-08','Svr','Svr','Svr','Svr',NULL,NULL,'tithni','083724724','married','B+','2026-09-13 02:50:01','2026-09-13 02:50:01',NULL),(4,'Sok',NULL,'Dara','dara25@gmail.com',20,'07823456','Male','2007-06-21','PP','PP','PP','PP',NULL,NULL,'darata','097487654','married','B+','2026-09-13 02:51:43','2026-09-13 02:51:43',NULL),(5,'Sok',NULL,'naly','naly2@gmail.com',23,'094876543','Female','2026-09-04','PP','PP','PP','PP',NULL,NULL,'nalyly','083872365','single','O+','2026-09-13 02:53:09','2026-09-13 02:53:09',NULL),(6,'Na',NULL,'Sokita','kita34@gamil.com',33,'093754322','Male','1995-11-15','Svr','Svr','Svr','Svr',NULL,NULL,'kita','037654332','single','B+','2026-09-13 02:54:43','2026-09-13 02:54:43',NULL),(7,'van',NULL,'monika','nika19@gmail.com',23,'098765432','Female','2003-09-12','Svr','Svr','Svr','Svr',NULL,NULL,'moni','098765423','single','O+','2026-09-13 02:56:25','2026-09-13 02:56:25',NULL),(8,'Sok',NULL,'San','san29@gmail.com',38,'0838765432','Male','1992-03-28','Svr','Svr','Svr','Svr',NULL,NULL,'san','083976543','married','AB+','2026-09-13 02:59:29','2026-09-13 02:59:29',NULL),(9,'Sada',NULL,'vanna','van34@gmail.com',45,'0981625433','Male','1989-07-04','Kps','Kps','kps','kps',NULL,NULL,'vanna','09848364','single','B-','2026-09-13 03:01:16','2026-09-13 03:01:16',NULL),(10,'san',NULL,'vanyan','yanni35@gmail.com',37,'042756782','Male','1993-03-05','Kps','Kps','Kps','Kps',NULL,NULL,'yanni','083865432','married','B+','2026-09-13 03:02:58','2026-09-13 03:02:58',NULL);
/*!40000 ALTER TABLE `patients` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `permission_role`
--

DROP TABLE IF EXISTS `permission_role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `permission_role` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `role_id` int NOT NULL,
  `permission_id` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=118 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `permission_role`
--

LOCK TABLES `permission_role` WRITE;
/*!40000 ALTER TABLE `permission_role` DISABLE KEYS */;
INSERT INTO `permission_role` VALUES (1,1,1,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(2,1,2,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(3,1,3,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(4,1,4,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(5,1,5,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(6,1,6,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(7,1,7,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(8,1,8,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(9,1,9,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(10,1,10,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(11,1,11,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(12,1,12,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(13,1,13,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(14,1,14,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(15,1,15,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(16,1,16,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(17,1,17,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(18,1,18,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(19,1,19,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(20,1,20,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(21,1,21,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(22,1,22,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(23,1,23,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(24,1,24,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(25,1,25,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(26,1,26,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(27,1,27,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(28,1,28,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(29,1,29,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(30,1,30,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(31,1,31,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(32,1,32,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(33,1,33,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(34,1,34,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(35,1,35,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(36,1,36,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(37,1,37,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(38,1,38,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(39,1,39,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(40,1,40,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(41,1,41,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(42,1,42,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(43,1,43,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(44,1,44,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(45,1,45,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(46,1,46,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(47,1,47,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(48,1,48,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(49,1,49,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(50,1,50,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(51,1,51,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(52,1,52,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(53,1,53,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(54,1,54,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(55,1,55,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(56,1,56,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(57,1,57,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(58,1,58,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(59,1,59,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(60,1,60,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(61,1,61,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(62,1,62,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(63,1,63,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(64,1,64,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(65,1,65,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(66,1,66,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(67,1,67,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(68,1,68,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(69,1,69,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(70,1,70,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(71,1,71,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(72,1,72,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(73,1,73,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(74,1,74,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(75,1,75,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(76,1,76,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(77,1,77,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(78,1,78,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(79,1,79,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(80,1,80,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(81,1,81,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(82,1,82,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(83,1,83,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(84,1,84,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(85,1,85,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(86,1,86,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(87,1,87,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(88,1,88,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(89,1,89,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(90,1,90,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(91,1,91,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(92,1,92,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(93,1,93,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(94,1,94,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(95,1,95,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(96,1,96,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(97,1,97,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(98,1,98,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(99,1,99,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(100,1,100,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(101,1,101,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(102,1,102,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(103,1,103,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(104,1,104,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(105,1,105,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(106,1,106,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(107,1,107,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(108,1,108,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(109,1,109,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(110,1,110,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(111,1,111,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(112,1,112,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(113,1,113,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(114,1,114,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(115,1,115,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(116,1,116,'2026-08-08 02:17:00','2026-08-08 02:17:00'),(117,1,117,'2026-08-08 02:17:00','2026-08-08 02:17:00');
/*!40000 ALTER TABLE `permission_role` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `permissions`
--

DROP TABLE IF EXISTS `permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `permissions` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `object` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `action` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=118 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `permissions`
--

LOCK TABLES `permissions` WRITE;
/*!40000 ALTER TABLE `permissions` DISABLE KEYS */;
INSERT INTO `permissions` VALUES (1,'hospital','backup','hospital.backup','2026-08-08 02:17:00','2026-08-08 02:17:00'),(2,'hospital','backup','hospital.backup.restore','2026-08-08 02:17:00','2026-08-08 02:17:00'),(3,'dashboard','index','dashboard.index','2026-08-08 02:17:00','2026-08-08 02:17:00'),(4,'hospital','setting','hospital.setting','2026-08-08 02:17:00','2026-08-08 02:17:00'),(5,'change','password','change.password','2026-08-08 02:17:00','2026-08-08 02:17:00'),(6,'hospital','update','hospital.update','2026-08-08 02:17:00','2026-08-08 02:17:00'),(7,'tax','update','tax.update','2026-08-08 02:17:00','2026-08-08 02:17:00'),(8,'config','update','config.update','2026-08-08 02:17:00','2026-08-08 02:17:00'),(9,'user','index','user.index','2026-08-08 02:17:00','2026-08-08 02:17:00'),(10,'user','store','user.store','2026-08-08 02:17:00','2026-08-08 02:17:00'),(11,'user','edit','user.edit','2026-08-08 02:17:00','2026-08-08 02:17:00'),(12,'user','delete','user.delete','2026-08-08 02:17:00','2026-08-08 02:17:00'),(13,'department','index','department.index','2026-08-08 02:17:00','2026-08-08 02:17:00'),(14,'department','add','department.add','2026-08-08 02:17:00','2026-08-08 02:17:00'),(15,'department','edit','department.edit','2026-08-08 02:17:00','2026-08-08 02:17:00'),(16,'department','delete','department.delete','2026-08-08 02:17:00','2026-08-08 02:17:00'),(17,'service','index','service.index','2026-08-08 02:17:00','2026-08-08 02:17:00'),(18,'service','add','service.add','2026-08-08 02:17:00','2026-08-08 02:17:00'),(19,'service','edit','service.edit','2026-08-08 02:17:00','2026-08-08 02:17:00'),(20,'service','delete','service.delete','2026-08-08 02:17:00','2026-08-08 02:17:00'),(21,'employee','index','employee.index','2026-08-08 02:17:00','2026-08-08 02:17:00'),(22,'employee','create','employee.create','2026-08-08 02:17:00','2026-08-08 02:17:00'),(23,'employee','store','employee.store','2026-08-08 02:17:00','2026-08-08 02:17:00'),(24,'employee','show','employee.show','2026-08-08 02:17:00','2026-08-08 02:17:00'),(25,'employee','edit','employee.edit','2026-08-08 02:17:00','2026-08-08 02:17:00'),(26,'employee','update','employee.update','2026-08-08 02:17:00','2026-08-08 02:17:00'),(27,'employee','destroy','employee.destroy','2026-08-08 02:17:00','2026-08-08 02:17:00'),(28,'doctor','index','doctor.index','2026-08-08 02:17:00','2026-08-08 02:17:00'),(29,'doctor','create','doctor.create','2026-08-08 02:17:00','2026-08-08 02:17:00'),(30,'doctor','store','doctor.store','2026-08-08 02:17:00','2026-08-08 02:17:00'),(31,'doctor','show','doctor.show','2026-08-08 02:17:00','2026-08-08 02:17:00'),(32,'doctor','edit','doctor.edit','2026-08-08 02:17:00','2026-08-08 02:17:00'),(33,'doctor','update','doctor.update','2026-08-08 02:17:00','2026-08-08 02:17:00'),(34,'doctor','destroy','doctor.destroy','2026-08-08 02:17:00','2026-08-08 02:17:00'),(35,'patient','index','patient.index','2026-08-08 02:17:00','2026-08-08 02:17:00'),(36,'patient','create','patient.create','2026-08-08 02:17:00','2026-08-08 02:17:00'),(37,'patient','store','patient.store','2026-08-08 02:17:00','2026-08-08 02:17:00'),(38,'patient','show','patient.show','2026-08-08 02:17:00','2026-08-08 02:17:00'),(39,'patient','edit','patient.edit','2026-08-08 02:17:00','2026-08-08 02:17:00'),(40,'patient','update','patient.update','2026-08-08 02:17:00','2026-08-08 02:17:00'),(41,'patient','destroy','patient.destroy','2026-08-08 02:17:00','2026-08-08 02:17:00'),(42,'appointment','index','appointment.index','2026-08-08 02:17:00','2026-08-08 02:17:00'),(43,'appointment','create','appointment.create','2026-08-08 02:17:00','2026-08-08 02:17:00'),(44,'appointment','store','appointment.store','2026-08-08 02:17:00','2026-08-08 02:17:00'),(45,'appointment','show','appointment.show','2026-08-08 02:17:00','2026-08-08 02:17:00'),(46,'appointment','edit','appointment.edit','2026-08-08 02:17:00','2026-08-08 02:17:00'),(47,'appointment','update','appointment.update','2026-08-08 02:17:00','2026-08-08 02:17:00'),(48,'appointment','destroy','appointment.destroy','2026-08-08 02:17:00','2026-08-08 02:17:00'),(49,'role','index','role.index','2026-08-08 02:17:00','2026-08-08 02:17:00'),(50,'role','create','role.create','2026-08-08 02:17:00','2026-08-08 02:17:00'),(51,'role','store','role.store','2026-08-08 02:17:00','2026-08-08 02:17:00'),(52,'role','show','role.show','2026-08-08 02:17:00','2026-08-08 02:17:00'),(53,'role','edit','role.edit','2026-08-08 02:17:00','2026-08-08 02:17:00'),(54,'role','update','role.update','2026-08-08 02:17:00','2026-08-08 02:17:00'),(55,'role','destroy','role.destroy','2026-08-08 02:17:00','2026-08-08 02:17:00'),(56,'package','index','package.index','2026-08-08 02:17:00','2026-08-08 02:17:00'),(57,'package','store','package.store','2026-08-08 02:17:00','2026-08-08 02:17:00'),(58,'package','edit','package.edit','2026-08-08 02:17:00','2026-08-08 02:17:00'),(59,'package','test','package.test.delete','2026-08-08 02:17:00','2026-08-08 02:17:00'),(60,'package','delete','package.delete','2026-08-08 02:17:00','2026-08-08 02:17:00'),(61,'appointment','updated','appointment.updated','2026-08-08 02:17:00','2026-08-08 02:17:00'),(62,'invoice','index','invoice.index','2026-08-08 02:17:00','2026-08-08 02:17:00'),(63,'invoice','store','invoice.store','2026-08-08 02:17:00','2026-08-08 02:17:00'),(64,'invoice','patient','invoice.patient','2026-08-08 02:17:00','2026-08-08 02:17:00'),(65,'invoice','remove','invoice.remove','2026-08-08 02:17:00','2026-08-08 02:17:00'),(66,'invoice','sale','invoice.sale','2026-08-08 02:17:00','2026-08-08 02:17:00'),(67,'invoice','opd','invoice.opd','2026-08-08 02:17:00','2026-08-08 02:17:00'),(68,'invoice','report','invoice.report','2026-08-08 02:17:00','2026-08-08 02:17:00'),(69,'invoice','duplicate','invoice.duplicate','2026-08-08 02:17:00','2026-08-08 02:17:00'),(70,'search','invoice','search.invoice','2026-08-08 02:17:00','2026-08-08 02:17:00'),(71,'invoice','return','invoice.return','2026-08-08 02:17:00','2026-08-08 02:17:00'),(72,'opd','index','opd.index','2026-08-08 02:17:00','2026-08-08 02:17:00'),(73,'opd','store','opd.store','2026-08-08 02:17:00','2026-08-08 02:17:00'),(74,'package','sale','package.sale','2026-08-08 02:17:00','2026-08-08 02:17:00'),(75,'package','sale','package.sale','2026-08-08 02:17:00','2026-08-08 02:17:00'),(76,'package','sales','package.sales','2026-08-08 02:17:00','2026-08-08 02:17:00'),(77,'test','index','test.index','2026-08-08 02:17:00','2026-08-08 02:17:00'),(78,'test','status','test.status','2026-08-08 02:17:00','2026-08-08 02:17:00'),(79,'test','store','test.store','2026-08-08 02:17:00','2026-08-08 02:17:00'),(80,'test','edit','test.edit','2026-08-08 02:17:00','2026-08-08 02:17:00'),(81,'test','delete','test.delete','2026-08-08 02:17:00','2026-08-08 02:17:00'),(82,'reference','index','reference.index','2026-08-08 02:17:00','2026-08-08 02:17:00'),(83,'reference','store','reference.store','2026-08-08 02:17:00','2026-08-08 02:17:00'),(84,'reference','update','reference.update','2026-08-08 02:17:00','2026-08-08 02:17:00'),(85,'reference','delete','reference.delete','2026-08-08 02:17:00','2026-08-08 02:17:00'),(86,'antibiotic','store','antibiotic.store','2026-08-08 02:17:00','2026-08-08 02:17:00'),(87,'antibiotic','edit','antibiotic.edit','2026-08-08 02:17:00','2026-08-08 02:17:00'),(88,'haematology','index','haematology.index','2026-08-08 02:17:00','2026-08-08 02:17:00'),(89,'haematology','store','haematology.store','2026-08-08 02:17:00','2026-08-08 02:17:00'),(90,'immunology','index','immunology.index','2026-08-08 02:17:00','2026-08-08 02:17:00'),(91,'immunology','store','immunology.store','2026-08-08 02:17:00','2026-08-08 02:17:00'),(92,'microbiology','index','microbiology.index','2026-08-08 02:17:00','2026-08-08 02:17:00'),(93,'microbiology','store','microbiology.store','2026-08-08 02:17:00','2026-08-08 02:17:00'),(94,'examination','index','examination.index','2026-08-08 02:17:00','2026-08-08 02:17:00'),(95,'examination','store','examination.store','2026-08-08 02:17:00','2026-08-08 02:17:00'),(96,'examination','update','examination.update','2026-08-08 02:17:00','2026-08-08 02:17:00'),(97,'biochemistry','index','biochemistry.index','2026-08-08 02:17:00','2026-08-08 02:17:00'),(98,'biochemistry','store','biochemistry.store','2026-08-08 02:17:00','2026-08-08 02:17:00'),(99,'stain','index','stain.index','2026-08-08 02:17:00','2026-08-08 02:17:00'),(100,'stain','store','stain.store','2026-08-08 02:17:00','2026-08-08 02:17:00'),(101,'stain','edit','stain.edit','2026-08-08 02:17:00','2026-08-08 02:17:00'),(102,'report','index','report.index','2026-08-08 02:17:00','2026-08-08 02:17:00'),(103,'report','status','report.status','2026-08-08 02:17:00','2026-08-08 02:17:00'),(104,'report','edit','report.edit','2026-08-08 02:17:00','2026-08-08 02:17:00'),(105,'report','patient','report.patient','2026-08-08 02:17:00','2026-08-08 02:17:00'),(106,'report','update','report.update','2026-08-08 02:17:00','2026-08-08 02:17:00'),(107,'report','print','report.print','2026-08-08 02:17:00','2026-08-08 02:17:00'),(108,'result','test','result.test','2026-08-08 02:17:00','2026-08-08 02:17:00'),(109,'result','tests','result.tests','2026-08-08 02:17:00','2026-08-08 02:17:00'),(110,'result','store','result.store','2026-08-08 02:17:00','2026-08-08 02:17:00'),(111,'result','edit','result.edit','2026-08-08 02:17:00','2026-08-08 02:17:00'),(112,'report','generate','report.generate','2026-08-08 02:17:00','2026-08-08 02:17:00'),(113,'report','comment','report.comment','2026-08-08 02:17:00','2026-08-08 02:17:00'),(114,'report','result','report.result','2026-08-08 02:17:00','2026-08-08 02:17:00'),(115,'account','service','account.service','2026-08-08 02:17:00','2026-08-08 02:17:00'),(116,'account','opd','account.opd','2026-08-08 02:17:00','2026-08-08 02:17:00'),(117,'account','package','account.package','2026-08-08 02:17:00','2026-08-08 02:17:00');
/*!40000 ALTER TABLE `permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reference_results`
--

DROP TABLE IF EXISTS `reference_results`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reference_results` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `test_report_id` int unsigned NOT NULL,
  `test_reference_id` int unsigned NOT NULL,
  `result` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `flag` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `reference_results_test_report_id_foreign` (`test_report_id`),
  KEY `reference_results_test_reference_id_foreign` (`test_reference_id`),
  CONSTRAINT `reference_results_test_reference_id_foreign` FOREIGN KEY (`test_reference_id`) REFERENCES `test_references` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `reference_results_test_report_id_foreign` FOREIGN KEY (`test_report_id`) REFERENCES `test_reports` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reference_results`
--

LOCK TABLES `reference_results` WRITE;
/*!40000 ALTER TABLE `reference_results` DISABLE KEYS */;
/*!40000 ALTER TABLE `reference_results` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reports`
--

DROP TABLE IF EXISTS `reports`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reports` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `patient_id` int unsigned NOT NULL,
  `doctor_id` int DEFAULT NULL,
  `report` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `result` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `reports_patient_id_foreign` (`patient_id`),
  CONSTRAINT `reports_patient_id_foreign` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reports`
--

LOCK TABLES `reports` WRITE;
/*!40000 ALTER TABLE `reports` DISABLE KEYS */;
/*!40000 ALTER TABLE `reports` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `roles`
--

DROP TABLE IF EXISTS `roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `roles` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `roles`
--

LOCK TABLES `roles` WRITE;
/*!40000 ALTER TABLE `roles` DISABLE KEYS */;
INSERT INTO `roles` VALUES (1,'Superadmin','Role for Super administrator','2026-08-08 02:17:00','2026-08-08 02:17:00');
/*!40000 ALTER TABLE `roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `service_sales`
--

DROP TABLE IF EXISTS `service_sales`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `service_sales` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `service_id` int NOT NULL,
  `service_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `amount` double(28,21) NOT NULL,
  `invoice_id` int unsigned NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `service_sales`
--

LOCK TABLES `service_sales` WRITE;
/*!40000 ALTER TABLE `service_sales` DISABLE KEYS */;
INSERT INTO `service_sales` VALUES (1,2,'Dental Consultation',3.000000000000000000000,1,1,'2026-10-25 03:51:32','2026-10-25 03:51:32');
/*!40000 ALTER TABLE `service_sales` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `services`
--

DROP TABLE IF EXISTS `services`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `services` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `amount` double(28,21) NOT NULL,
  `department_id` int unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `services`
--

LOCK TABLES `services` WRITE;
/*!40000 ALTER TABLE `services` DISABLE KEYS */;
INSERT INTO `services` VALUES (1,'Dental Cleanning',10.000000000000000000000,1,'2026-09-13 03:12:37','2026-09-13 03:12:37'),(2,'Dental Consultation',3.000000000000000000000,1,'2026-09-13 03:14:31','2026-09-13 03:14:31'),(3,'Tooth Extraction',12.000000000000000000000,3,'2026-09-13 03:15:28','2026-09-13 03:15:28'),(4,'Pediatric Dental Care',13.000000000000000000000,4,'2026-09-13 03:16:47','2026-09-13 03:16:47'),(5,'Dentures',30.000000000000000000000,5,'2026-09-13 03:18:05','2026-09-13 03:18:05');
/*!40000 ALTER TABLE `services` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `temps`
--

DROP TABLE IF EXISTS `temps`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `temps` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `service_id` int NOT NULL,
  `service_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `amount` double(28,21) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `temps`
--

LOCK TABLES `temps` WRITE;
/*!40000 ALTER TABLE `temps` DISABLE KEYS */;
/*!40000 ALTER TABLE `temps` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `test_antibiotic_results`
--

DROP TABLE IF EXISTS `test_antibiotic_results`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `test_antibiotic_results` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `test_report_id` int NOT NULL,
  `test_antibiotic_id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `result` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `test_antibiotic_results`
--

LOCK TABLES `test_antibiotic_results` WRITE;
/*!40000 ALTER TABLE `test_antibiotic_results` DISABLE KEYS */;
/*!40000 ALTER TABLE `test_antibiotic_results` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `test_antibiotics`
--

DROP TABLE IF EXISTS `test_antibiotics`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `test_antibiotics` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `test_antibiotics`
--

LOCK TABLES `test_antibiotics` WRITE;
/*!40000 ALTER TABLE `test_antibiotics` DISABLE KEYS */;
/*!40000 ALTER TABLE `test_antibiotics` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `test_examinations`
--

DROP TABLE IF EXISTS `test_examinations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `test_examinations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `test_id` int unsigned NOT NULL,
  `macroscopics` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `microscopics` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `test_examinations_test_id_foreign` (`test_id`),
  CONSTRAINT `test_examinations_test_id_foreign` FOREIGN KEY (`test_id`) REFERENCES `tests` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `test_examinations`
--

LOCK TABLES `test_examinations` WRITE;
/*!40000 ALTER TABLE `test_examinations` DISABLE KEYS */;
/*!40000 ALTER TABLE `test_examinations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `test_reference_results`
--

DROP TABLE IF EXISTS `test_reference_results`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `test_reference_results` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `test_report_id` int NOT NULL,
  `test_reference_id` int NOT NULL,
  `result` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `flag` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `test_reference_results`
--

LOCK TABLES `test_reference_results` WRITE;
/*!40000 ALTER TABLE `test_reference_results` DISABLE KEYS */;
/*!40000 ALTER TABLE `test_reference_results` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `test_references`
--

DROP TABLE IF EXISTS `test_references`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `test_references` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `unit` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `range` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `parent_id` int unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `test_references`
--

LOCK TABLES `test_references` WRITE;
/*!40000 ALTER TABLE `test_references` DISABLE KEYS */;
/*!40000 ALTER TABLE `test_references` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `test_reports`
--

DROP TABLE IF EXISTS `test_reports`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `test_reports` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `report_id` int unsigned NOT NULL,
  `test_id` int unsigned NOT NULL,
  `report_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `sample` tinyint(1) NOT NULL DEFAULT '0',
  `status` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `test_reports_test_id_foreign` (`test_id`),
  KEY `test_reports_report_id_foreign` (`report_id`),
  CONSTRAINT `test_reports_report_id_foreign` FOREIGN KEY (`report_id`) REFERENCES `reports` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `test_reports_test_id_foreign` FOREIGN KEY (`test_id`) REFERENCES `tests` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `test_reports`
--

LOCK TABLES `test_reports` WRITE;
/*!40000 ALTER TABLE `test_reports` DISABLE KEYS */;
/*!40000 ALTER TABLE `test_reports` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `test_results`
--

DROP TABLE IF EXISTS `test_results`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `test_results` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `test_report_id` int unsigned NOT NULL,
  `result` text COLLATE utf8mb4_unicode_ci,
  `status` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `test_results_test_report_id_foreign` (`test_report_id`),
  CONSTRAINT `test_results_test_report_id_foreign` FOREIGN KEY (`test_report_id`) REFERENCES `test_reports` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `test_results`
--

LOCK TABLES `test_results` WRITE;
/*!40000 ALTER TABLE `test_results` DISABLE KEYS */;
/*!40000 ALTER TABLE `test_results` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `test_stains`
--

DROP TABLE IF EXISTS `test_stains`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `test_stains` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `test_id` int unsigned NOT NULL,
  `test_names` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `test_stains_test_id_foreign` (`test_id`),
  CONSTRAINT `test_stains_test_id_foreign` FOREIGN KEY (`test_id`) REFERENCES `tests` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `test_stains`
--

LOCK TABLES `test_stains` WRITE;
/*!40000 ALTER TABLE `test_stains` DISABLE KEYS */;
/*!40000 ALTER TABLE `test_stains` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `test_test_antibiotic`
--

DROP TABLE IF EXISTS `test_test_antibiotic`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `test_test_antibiotic` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `test_id` int NOT NULL,
  `test_antibiotic_id` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `test_test_antibiotic`
--

LOCK TABLES `test_test_antibiotic` WRITE;
/*!40000 ALTER TABLE `test_test_antibiotic` DISABLE KEYS */;
/*!40000 ALTER TABLE `test_test_antibiotic` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `test_test_reference`
--

DROP TABLE IF EXISTS `test_test_reference`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `test_test_reference` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `test_id` int NOT NULL,
  `test_reference_id` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `test_test_reference`
--

LOCK TABLES `test_test_reference` WRITE;
/*!40000 ALTER TABLE `test_test_reference` DISABLE KEYS */;
/*!40000 ALTER TABLE `test_test_reference` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tests`
--

DROP TABLE IF EXISTS `tests`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tests` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `service_id` int unsigned NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `report_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tests`
--

LOCK TABLES `tests` WRITE;
/*!40000 ALTER TABLE `tests` DISABLE KEYS */;
/*!40000 ALTER TABLE `tests` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role_id` int NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Superadmin','admin@gmail.com','$2y$12$o0D51FhbBtfsJnnDE.PnT.C2wM1CW5XeCLHAPivf34fSUg8Z/cDvq',1,NULL,NULL,'2026-08-08 02:46:41'),(2,'Superadmin','admin@admin.com','$2y$12$aUZke3bfpSRZ3chiUVRE9OPsHom9F7vk9OFxtHP.T/5jJoUxUHUAy',1,NULL,'2026-08-08 02:17:01','2026-08-08 02:17:01');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-05 22:00:52
