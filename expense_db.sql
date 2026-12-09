-- MySQL dump 10.13  Distrib 8.4.13, for Linux (x86_64)
--
-- Host: localhost    Database: expense_db
-- ------------------------------------------------------
-- Server version	8.4.13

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
-- Table structure for table `approval_histories`
--

DROP TABLE IF EXISTS `approval_histories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `approval_histories` (
  `history_id` int NOT NULL AUTO_INCREMENT,
  `expense_id` int NOT NULL,
  `approver_user_id` int NOT NULL,
  `action` varchar(20) NOT NULL,
  `comment` varchar(500) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`history_id`),
  KEY `idx_approval_histories_expense_id` (`expense_id`),
  KEY `idx_approval_histories_approver` (`approver_user_id`),
  CONSTRAINT `fk_approval_histories_approver` FOREIGN KEY (`approver_user_id`) REFERENCES `users` (`user_id`),
  CONSTRAINT `fk_approval_histories_expense` FOREIGN KEY (`expense_id`) REFERENCES `expenses` (`expense_id`) ON DELETE CASCADE,
  CONSTRAINT `chk_approval_histories_action` CHECK ((`action` in (_utf8mb4'SUBMIT',_utf8mb4'APPROVE',_utf8mb4'REJECT')))
) ENGINE=InnoDB AUTO_INCREMENT=40 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `approval_histories`
--

LOCK TABLES `approval_histories` WRITE;
/*!40000 ALTER TABLE `approval_histories` DISABLE KEYS */;
INSERT INTO `approval_histories` VALUES (1,2,1,'SUBMIT',NULL,'2026-11-16 16:57:41'),(2,3,1,'SUBMIT',NULL,'2026-11-26 15:25:47'),(3,5,1,'SUBMIT',NULL,'2026-11-26 15:29:19'),(4,5,2,'APPROVE',NULL,'2026-11-26 17:29:59'),(5,3,2,'APPROVE',NULL,'2026-11-26 17:30:44'),(6,7,1,'SUBMIT',NULL,'2026-11-26 17:35:47'),(7,7,2,'APPROVE','問題なし','2026-11-26 17:36:59'),(8,2,2,'APPROVE',NULL,'2026-11-26 17:42:58'),(9,5,5,'APPROVE',NULL,'2026-11-26 17:49:48'),(10,8,1,'SUBMIT',NULL,'2026-11-26 17:52:11'),(11,8,2,'REJECT','領収書が不鮮明','2026-11-26 17:52:48'),(12,8,1,'SUBMIT',NULL,'2026-11-26 17:54:14'),(13,9,1,'SUBMIT',NULL,'2026-11-26 17:56:04'),(14,9,2,'REJECT',NULL,'2026-11-26 17:56:25'),(15,8,5,'REJECT',NULL,'2026-11-26 17:59:29'),(16,9,1,'SUBMIT',NULL,'2026-11-26 18:02:37'),(17,9,5,'APPROVE',NULL,'2026-11-26 18:03:27'),(18,10,1,'SUBMIT',NULL,'2026-11-26 18:12:06'),(19,10,2,'APPROVE','差し戻します','2026-11-26 18:12:29'),(20,11,1,'SUBMIT',NULL,'2026-11-26 18:13:00'),(21,11,2,'REJECT','差し戻します','2026-11-26 18:13:19'),(22,12,1,'SUBMIT',NULL,'2026-11-26 18:14:30'),(23,12,2,'REJECT','差し戻します','2026-11-26 18:14:49'),(24,12,1,'SUBMIT',NULL,'2026-11-26 18:18:54'),(25,13,3,'SUBMIT',NULL,'2026-11-26 19:24:47'),(26,14,1,'SUBMIT',NULL,'2026-11-26 19:41:48'),(27,14,5,'APPROVE',NULL,'2026-11-26 19:43:04'),(28,14,5,'APPROVE',NULL,'2026-11-26 19:44:59'),(29,15,1,'SUBMIT',NULL,'2026-11-26 19:51:31'),(30,16,1,'SUBMIT',NULL,'2026-11-26 19:58:56'),(31,16,2,'APPROVE',NULL,'2026-11-26 20:00:02'),(32,16,2,'APPROVE',NULL,'2026-11-26 20:00:04'),(33,15,2,'APPROVE',NULL,'2026-11-26 20:04:07'),(34,15,2,'APPROVE',NULL,'2026-11-26 20:04:10'),(35,17,1,'SUBMIT',NULL,'2026-11-26 20:14:10'),(36,17,2,'REJECT','差し戻します','2026-11-26 20:15:16'),(37,19,1,'SUBMIT',NULL,'2026-11-26 21:34:07'),(38,19,2,'APPROVE',NULL,'2026-11-26 21:34:24'),(39,19,2,'APPROVE',NULL,'2026-11-26 21:34:27');
/*!40000 ALTER TABLE `approval_histories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `approval_routes`
--

DROP TABLE IF EXISTS `approval_routes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `approval_routes` (
  `route_id` int NOT NULL AUTO_INCREMENT,
  `dept_id` int NOT NULL,
  `step_number` int NOT NULL,
  `approver_user_id` int NOT NULL,
  PRIMARY KEY (`route_id`),
  UNIQUE KEY `uk_approval_routes_dept_step` (`dept_id`,`step_number`),
  KEY `idx_approval_routes_approver` (`approver_user_id`),
  CONSTRAINT `fk_approval_routes_approver` FOREIGN KEY (`approver_user_id`) REFERENCES `users` (`user_id`),
  CONSTRAINT `fk_approval_routes_department` FOREIGN KEY (`dept_id`) REFERENCES `departments` (`dept_id`),
  CONSTRAINT `chk_approval_routes_step` CHECK ((`step_number` >= 1))
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `approval_routes`
--

LOCK TABLES `approval_routes` WRITE;
/*!40000 ALTER TABLE `approval_routes` DISABLE KEYS */;
INSERT INTO `approval_routes` VALUES (1,1,1,2),(2,1,2,5),(3,2,1,4),(4,2,2,5);
/*!40000 ALTER TABLE `approval_routes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `audit_logs`
--

DROP TABLE IF EXISTS `audit_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `audit_logs` (
  `log_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `action` varchar(100) NOT NULL,
  `target_table` varchar(64) NOT NULL,
  `target_id` int NOT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`log_id`),
  KEY `idx_audit_logs_user_id` (`user_id`),
  KEY `idx_audit_logs_created_at` (`created_at`),
  CONSTRAINT `fk_audit_logs_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=180 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `audit_logs`
--

LOCK TABLES `audit_logs` WRITE;
/*!40000 ALTER TABLE `audit_logs` DISABLE KEYS */;
INSERT INTO `audit_logs` VALUES (1,1,'LOGIN','users',1,'2026-11-16 17:07:33'),(2,1,'LOGIN','users',1,'2026-11-20 15:32:12'),(3,1,'LOGIN','users',1,'2026-11-20 21:27:11'),(4,1,'LOGIN','users',1,'2026-11-26 14:42:44'),(5,3,'LOGIN','users',3,'2026-11-26 14:44:44'),(6,2,'LOGIN','users',2,'2026-11-26 14:45:20'),(7,1,'LOGIN','users',1,'2026-11-26 14:47:01'),(8,1,'PASSWORD_CHANGE','users',1,'2026-11-26 14:48:15'),(9,1,'LOGIN','users',1,'2026-11-26 14:48:37'),(10,1,'LOGIN','users',1,'2026-11-26 14:49:07'),(11,1,'PASSWORD_CHANGE','users',1,'2026-11-26 14:49:20'),(12,1,'LOGIN','users',1,'2026-11-26 14:50:17'),(13,1,'LOGIN','users',1,'2026-11-26 14:51:28'),(14,1,'LOGIN','users',1,'2026-11-26 14:52:12'),(15,1,'LOGIN','users',1,'2026-11-26 14:52:46'),(16,1,'LOGIN','users',1,'2026-11-26 14:57:53'),(17,1,'LOGIN','users',1,'2026-11-26 14:59:30'),(18,1,'LOGIN','users',1,'2026-11-26 15:01:47'),(19,1,'EXPENSE_CREATE','expenses',3,'2026-11-26 15:06:04'),(20,1,'LOGIN','users',1,'2026-11-26 15:06:47'),(21,1,'EXPENSE_CREATE','expenses',4,'2026-11-26 15:09:04'),(22,1,'LOGIN','users',1,'2026-11-26 15:10:17'),(23,1,'LOGIN','users',1,'2026-11-26 15:11:55'),(24,1,'LOGIN','users',1,'2026-11-26 15:13:12'),(25,1,'LOGIN','users',1,'2026-11-26 15:16:12'),(26,1,'EXPENSE_UPDATE','expenses',3,'2026-11-26 15:16:43'),(27,1,'EXPENSE_UPDATE','expenses',4,'2026-11-26 15:17:07'),(28,1,'LOGIN','users',1,'2026-11-26 15:22:17'),(29,1,'LOGIN','users',1,'2026-11-26 15:24:39'),(30,1,'EXPENSE_SUBMIT','expenses',3,'2026-11-26 15:25:47'),(31,1,'LOGIN','users',1,'2026-11-26 15:27:38'),(32,1,'EXPENSE_CREATE','expenses',5,'2026-11-26 15:28:45'),(33,1,'EXPENSE_UPDATE','expenses',5,'2026-11-26 15:29:13'),(34,1,'EXPENSE_SUBMIT','expenses',5,'2026-11-26 15:29:19'),(35,1,'LOGIN','users',1,'2026-11-26 17:05:46'),(36,1,'EXPENSE_UPDATE','expenses',4,'2026-11-26 17:07:20'),(37,1,'EXPENSE_UPDATE','expenses',4,'2026-11-26 17:07:43'),(38,1,'LOGIN','users',1,'2026-11-26 17:08:21'),(39,1,'EXPENSE_UPDATE','expenses',4,'2026-11-26 17:09:10'),(40,1,'EXPENSE_UPDATE','expenses',4,'2026-11-26 17:09:59'),(41,1,'EXPENSE_UPDATE','expenses',4,'2026-11-26 17:10:21'),(42,1,'EXPENSE_DELETE','expenses',4,'2026-11-26 17:13:29'),(43,1,'EXPENSE_CREATE','expenses',6,'2026-11-26 17:14:51'),(44,1,'EXPENSE_UPDATE','expenses',6,'2026-11-26 17:15:09'),(45,1,'EXPENSE_UPDATE','expenses',6,'2026-11-26 17:15:58'),(46,1,'LOGIN','users',1,'2026-11-26 17:17:38'),(47,1,'EXPENSE_UPDATE','expenses',6,'2026-11-26 17:18:51'),(48,1,'EXPENSE_UPDATE','expenses',6,'2026-11-26 17:18:57'),(49,1,'EXPENSE_UPDATE','expenses',6,'2026-11-26 17:19:35'),(50,1,'EXPENSE_DELETE','expenses',6,'2026-11-26 17:19:42'),(51,2,'LOGIN','users',2,'2026-11-26 17:22:37'),(52,1,'LOGIN','users',1,'2026-11-26 17:23:21'),(53,2,'LOGIN','users',2,'2026-11-26 17:24:04'),(54,5,'LOGIN','users',5,'2026-11-26 17:25:07'),(55,2,'LOGIN','users',2,'2026-11-26 17:25:36'),(56,2,'EXPENSE_APPROVE','expenses',5,'2026-11-26 17:29:59'),(57,2,'EXPENSE_APPROVE','expenses',3,'2026-11-26 17:30:44'),(58,1,'LOGIN','users',1,'2026-11-26 17:35:20'),(59,1,'EXPENSE_CREATE','expenses',7,'2026-11-26 17:35:40'),(60,1,'EXPENSE_SUBMIT','expenses',7,'2026-11-26 17:35:47'),(61,2,'LOGIN','users',2,'2026-11-26 17:36:43'),(62,2,'EXPENSE_APPROVE','expenses',7,'2026-11-26 17:36:59'),(63,1,'LOGIN','users',1,'2026-11-26 17:37:25'),(64,2,'LOGIN','users',2,'2026-11-26 17:40:32'),(65,2,'EXPENSE_APPROVE','expenses',2,'2026-11-26 17:42:58'),(66,2,'LOGIN','users',2,'2026-11-26 17:48:26'),(67,5,'LOGIN','users',5,'2026-11-26 17:48:51'),(68,5,'EXPENSE_APPROVE','expenses',5,'2026-11-26 17:49:48'),(69,1,'LOGIN','users',1,'2026-11-26 17:50:01'),(70,1,'EXPENSE_CREATE','expenses',8,'2026-11-26 17:52:04'),(71,1,'EXPENSE_UPDATE','expenses',8,'2026-11-26 17:52:09'),(72,1,'EXPENSE_SUBMIT','expenses',8,'2026-11-26 17:52:11'),(73,2,'LOGIN','users',2,'2026-11-26 17:52:23'),(74,2,'EXPENSE_REJECT','expenses',8,'2026-11-26 17:52:48'),(75,1,'LOGIN','users',1,'2026-11-26 17:53:15'),(76,1,'EXPENSE_UPDATE','expenses',8,'2026-11-26 17:53:59'),(77,1,'EXPENSE_SUBMIT','expenses',8,'2026-11-26 17:54:14'),(78,2,'LOGIN','users',2,'2026-11-26 17:54:24'),(79,1,'LOGIN','users',1,'2026-11-26 17:55:08'),(80,1,'EXPENSE_CREATE','expenses',9,'2026-11-26 17:55:59'),(81,1,'EXPENSE_UPDATE','expenses',9,'2026-11-26 17:56:03'),(82,1,'EXPENSE_SUBMIT','expenses',9,'2026-11-26 17:56:04'),(83,2,'LOGIN','users',2,'2026-11-26 17:56:11'),(84,2,'EXPENSE_REJECT','expenses',9,'2026-11-26 17:56:25'),(85,5,'LOGIN','users',5,'2026-11-26 17:59:13'),(86,5,'EXPENSE_REJECT','expenses',8,'2026-11-26 17:59:29'),(87,1,'LOGIN','users',1,'2026-11-26 18:02:16'),(88,1,'EXPENSE_UPDATE','expenses',9,'2026-11-26 18:02:35'),(89,1,'EXPENSE_SUBMIT','expenses',9,'2026-11-26 18:02:37'),(90,5,'LOGIN','users',5,'2026-11-26 18:02:54'),(91,5,'EXPENSE_APPROVE','expenses',9,'2026-11-26 18:03:27'),(92,1,'LOGIN','users',1,'2026-11-26 18:03:53'),(93,2,'LOGIN','users',2,'2026-11-26 18:08:36'),(94,1,'LOGIN','users',1,'2026-11-26 18:11:45'),(95,1,'EXPENSE_CREATE','expenses',10,'2026-11-26 18:12:00'),(96,1,'EXPENSE_UPDATE','expenses',10,'2026-11-26 18:12:05'),(97,1,'EXPENSE_SUBMIT','expenses',10,'2026-11-26 18:12:06'),(98,2,'LOGIN','users',2,'2026-11-26 18:12:12'),(99,2,'EXPENSE_APPROVE','expenses',10,'2026-11-26 18:12:29'),(100,1,'LOGIN','users',1,'2026-11-26 18:12:43'),(101,1,'EXPENSE_CREATE','expenses',11,'2026-11-26 18:12:59'),(102,1,'EXPENSE_SUBMIT','expenses',11,'2026-11-26 18:13:00'),(103,2,'LOGIN','users',2,'2026-11-26 18:13:09'),(104,2,'EXPENSE_REJECT','expenses',11,'2026-11-26 18:13:19'),(105,1,'LOGIN','users',1,'2026-11-26 18:14:07'),(106,1,'EXPENSE_CREATE','expenses',12,'2026-11-26 18:14:23'),(107,1,'EXPENSE_UPDATE','expenses',12,'2026-11-26 18:14:29'),(108,1,'EXPENSE_SUBMIT','expenses',12,'2026-11-26 18:14:30'),(109,2,'LOGIN','users',2,'2026-11-26 18:14:39'),(110,2,'EXPENSE_REJECT','expenses',12,'2026-11-26 18:14:49'),(111,1,'LOGIN','users',1,'2026-11-26 18:17:36'),(112,1,'EXPENSE_UPDATE','expenses',12,'2026-11-26 18:18:20'),(113,1,'EXPENSE_SUBMIT','expenses',12,'2026-11-26 18:18:54'),(114,2,'LOGIN','users',2,'2026-11-26 18:19:02'),(115,5,'LOGIN','users',5,'2026-11-26 18:19:12'),(116,3,'LOGIN','users',3,'2026-11-26 19:23:43'),(117,3,'EXPENSE_CREATE','expenses',13,'2026-11-26 19:24:25'),(118,3,'EXPENSE_UPDATE','expenses',13,'2026-11-26 19:24:42'),(119,3,'EXPENSE_SUBMIT','expenses',13,'2026-11-26 19:24:47'),(120,4,'LOGIN','users',4,'2026-11-26 19:25:05'),(121,2,'LOGIN','users',2,'2026-11-26 19:25:21'),(122,1,'LOGIN','users',1,'2026-11-26 19:26:00'),(123,2,'LOGIN','users',2,'2026-11-26 19:33:53'),(124,5,'LOGIN','users',5,'2026-11-26 19:34:41'),(125,3,'LOGIN','users',3,'2026-11-26 19:34:52'),(126,2,'LOGIN','users',2,'2026-11-26 19:36:16'),(127,1,'LOGIN','users',1,'2026-11-26 19:41:23'),(128,1,'EXPENSE_CREATE','expenses',14,'2026-11-26 19:41:40'),(129,1,'EXPENSE_UPDATE','expenses',14,'2026-11-26 19:41:46'),(130,1,'EXPENSE_SUBMIT','expenses',14,'2026-11-26 19:41:48'),(131,5,'LOGIN','users',5,'2026-11-26 19:42:15'),(132,5,'EXPENSE_APPROVE','expenses',14,'2026-11-26 19:43:04'),(133,5,'EXPENSE_APPROVE','expenses',14,'2026-11-26 19:44:59'),(134,1,'LOGIN','users',1,'2026-11-26 19:48:38'),(135,5,'LOGIN','users',5,'2026-11-26 19:49:58'),(136,1,'LOGIN','users',1,'2026-11-26 19:51:10'),(137,1,'EXPENSE_CREATE','expenses',15,'2026-11-26 19:51:24'),(138,1,'EXPENSE_UPDATE','expenses',15,'2026-11-26 19:51:29'),(139,1,'EXPENSE_SUBMIT','expenses',15,'2026-11-26 19:51:31'),(140,5,'LOGIN','users',5,'2026-11-26 19:51:52'),(141,1,'LOGIN','users',1,'2026-11-26 19:53:49'),(142,1,'EXPENSE_CREATE','expenses',16,'2026-11-26 19:54:13'),(143,1,'EXPENSE_UPDATE','expenses',16,'2026-11-26 19:55:14'),(144,1,'EXPENSE_UPDATE','expenses',16,'2026-11-26 19:56:20'),(145,1,'LOGIN','users',1,'2026-11-26 19:58:23'),(146,1,'EXPENSE_SUBMIT','expenses',16,'2026-11-26 19:58:56'),(147,2,'LOGIN','users',2,'2026-11-26 19:59:43'),(148,2,'EXPENSE_APPROVE','expenses',16,'2026-11-26 20:00:02'),(149,2,'EXPENSE_APPROVE','expenses',16,'2026-11-26 20:00:04'),(150,2,'LOGIN','users',2,'2026-11-26 20:03:43'),(151,2,'EXPENSE_APPROVE','expenses',15,'2026-11-26 20:04:07'),(152,2,'EXPENSE_APPROVE','expenses',15,'2026-11-26 20:04:10'),(153,1,'LOGIN','users',1,'2026-11-26 20:05:12'),(154,1,'EXPENSE_UPDATE','expenses',11,'2026-11-26 20:06:40'),(155,1,'EXPENSE_UPDATE','expenses',1,'2026-11-26 20:11:35'),(156,1,'EXPENSE_CREATE','expenses',17,'2026-11-26 20:13:29'),(157,1,'EXPENSE_UPDATE','expenses',17,'2026-11-26 20:13:48'),(158,2,'LOGIN','users',2,'2026-11-26 20:13:56'),(159,1,'LOGIN','users',1,'2026-11-26 20:14:06'),(160,1,'EXPENSE_SUBMIT','expenses',17,'2026-11-26 20:14:10'),(161,2,'LOGIN','users',2,'2026-11-26 20:14:15'),(162,2,'EXPENSE_REJECT','expenses',17,'2026-11-26 20:15:16'),(163,1,'LOGIN','users',1,'2026-11-26 20:26:36'),(164,1,'EXPENSE_CREATE','expenses',18,'2026-11-26 20:28:10'),(165,1,'EXPENSE_DELETE','expenses',18,'2026-11-26 20:28:19'),(166,1,'EXPENSE_UPDATE','expenses',17,'2026-11-26 20:43:56'),(167,1,'EXPENSE_UPDATE','expenses',1,'2026-11-26 20:44:10'),(168,1,'LOGIN','users',1,'2026-11-26 21:31:39'),(169,1,'EXPENSE_UPDATE','expenses',1,'2026-11-26 21:31:59'),(170,1,'EXPENSE_CREATE','expenses',19,'2026-11-26 21:34:00'),(171,1,'EXPENSE_UPDATE','expenses',19,'2026-11-26 21:34:05'),(172,1,'EXPENSE_SUBMIT','expenses',19,'2026-11-26 21:34:07'),(173,2,'LOGIN','users',2,'2026-11-26 21:34:13'),(174,2,'EXPENSE_APPROVE','expenses',19,'2026-11-26 21:34:24'),(175,2,'EXPENSE_APPROVE','expenses',19,'2026-11-26 21:34:27'),(176,1,'LOGIN','users',1,'2026-11-27 20:05:43'),(177,1,'LOGIN','users',1,'2026-12-06 17:14:06'),(178,1,'LOGIN','users',1,'2026-12-06 17:31:55'),(179,1,'LOGIN','users',1,'2026-12-06 17:44:23');
/*!40000 ALTER TABLE `audit_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `departments`
--

DROP TABLE IF EXISTS `departments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `departments` (
  `dept_id` int NOT NULL AUTO_INCREMENT,
  `dept_name` varchar(100) NOT NULL,
  PRIMARY KEY (`dept_id`),
  UNIQUE KEY `uk_departments_dept_name` (`dept_name`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `departments`
--

LOCK TABLES `departments` WRITE;
/*!40000 ALTER TABLE `departments` DISABLE KEYS */;
INSERT INTO `departments` VALUES (1,'営業部'),(3,'経理部'),(2,'開発部');
/*!40000 ALTER TABLE `departments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `expense_categories`
--

DROP TABLE IF EXISTS `expense_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `expense_categories` (
  `category_id` int NOT NULL AUTO_INCREMENT,
  `category_name` varchar(50) NOT NULL,
  PRIMARY KEY (`category_id`),
  UNIQUE KEY `uk_expense_categories_name` (`category_name`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `expense_categories`
--

LOCK TABLES `expense_categories` WRITE;
/*!40000 ALTER TABLE `expense_categories` DISABLE KEYS */;
INSERT INTO `expense_categories` VALUES (5,'その他'),(1,'交通費'),(2,'会議費'),(3,'宿泊費'),(4,'消耗品費');
/*!40000 ALTER TABLE `expense_categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `expense_details`
--

DROP TABLE IF EXISTS `expense_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `expense_details` (
  `detail_id` int NOT NULL AUTO_INCREMENT,
  `expense_id` int NOT NULL,
  `expense_date` date NOT NULL,
  `category_id` int NOT NULL,
  `tax_id` int NOT NULL,
  `amount` int NOT NULL,
  `memo` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`detail_id`),
  KEY `idx_expense_details_expense_id` (`expense_id`),
  KEY `idx_expense_details_category_id` (`category_id`),
  KEY `idx_expense_details_tax_id` (`tax_id`),
  CONSTRAINT `fk_expense_details_category` FOREIGN KEY (`category_id`) REFERENCES `expense_categories` (`category_id`),
  CONSTRAINT `fk_expense_details_expense` FOREIGN KEY (`expense_id`) REFERENCES `expenses` (`expense_id`) ON DELETE CASCADE,
  CONSTRAINT `fk_expense_details_tax` FOREIGN KEY (`tax_id`) REFERENCES `tax_rates` (`tax_id`),
  CONSTRAINT `chk_expense_details_amount` CHECK ((`amount` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=37 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `expense_details`
--

LOCK TABLES `expense_details` WRITE;
/*!40000 ALTER TABLE `expense_details` DISABLE KEYS */;
INSERT INTO `expense_details` VALUES (2,2,'2026-11-16',1,1,3500,'サンプル申請'),(6,3,'2026-11-25',1,1,2000,'電車'),(9,5,'2026-11-26',1,1,1500,'電車'),(14,7,'2026-11-26',1,1,2000,''),(16,8,'2026-11-26',1,1,2200,''),(18,9,'2026-11-26',1,1,3000,'電車'),(19,10,'2026-11-26',1,1,1000,''),(22,12,'2026-11-26',1,1,2000,'tesutodayo'),(23,13,'2026-11-26',1,1,1500,''),(24,14,'2026-11-26',1,1,1300,''),(25,15,'2026-11-26',1,1,2300,''),(28,16,'2026-11-26',1,1,2200,''),(29,11,'2026-11-26',1,1,1000,''),(33,17,'2026-11-26',1,1,1200,''),(35,1,'2026-11-16',1,1,3000,'サンプル下書き'),(36,19,'2026-11-26',1,1,2000,'');
/*!40000 ALTER TABLE `expense_details` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `expenses`
--

DROP TABLE IF EXISTS `expenses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `expenses` (
  `expense_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `title` varchar(100) NOT NULL,
  `status` varchar(20) NOT NULL,
  `total_amount` int NOT NULL DEFAULT '0',
  `submitted_at` datetime DEFAULT NULL,
  `version` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`expense_id`),
  KEY `idx_expenses_user_id` (`user_id`),
  KEY `idx_expenses_status` (`status`),
  CONSTRAINT `fk_expenses_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`),
  CONSTRAINT `chk_expenses_status` CHECK ((`status` in (_utf8mb4'DRAFT',_utf8mb4'PENDING',_utf8mb4'APPROVED',_utf8mb4'REJECTED'))),
  CONSTRAINT `chk_expenses_total_amount` CHECK ((`total_amount` >= 0)),
  CONSTRAINT `chk_expenses_version` CHECK ((`version` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `expenses`
--

LOCK TABLES `expenses` WRITE;
/*!40000 ALTER TABLE `expenses` DISABLE KEYS */;
INSERT INTO `expenses` VALUES (1,1,'営業交通費（サンプル下書き）1','DRAFT',3000,NULL,3),(2,1,'顧客訪問交通費（サンプル申請）','PENDING',3500,'2026-11-16 16:57:41',1),(3,1,'交通費テスト','PENDING',2000,'2026-11-26 15:25:47',3),(5,1,'申請テスト','APPROVED',1500,'2026-11-26 15:29:19',4),(7,1,'テスト申請１','PENDING',2000,'2026-11-26 17:35:47',2),(8,1,'テストテスト','REJECTED',2200,'2026-11-26 17:54:14',6),(9,1,'テスト３','APPROVED',3000,'2026-11-26 18:02:37',6),(10,1,'テスト４','PENDING',1000,'2026-11-26 18:12:06',3),(11,1,'テスト５変更','REJECTED',1000,'2026-11-26 18:13:00',3),(12,1,'テスト6','PENDING',2000,'2026-11-26 18:18:54',5),(13,3,'テスト１１','PENDING',1500,'2026-11-26 19:24:47',2),(14,1,'テスト１３３','APPROVED',1300,'2026-11-26 19:41:48',4),(15,1,'テスト３３','APPROVED',2300,'2026-11-26 19:51:31',4),(16,1,'下書き１変更別','APPROVED',2200,'2026-11-26 19:58:56',5),(17,1,'さしもどし','REJECTED',1200,'2026-11-26 20:14:10',4),(19,1,'てすと','APPROVED',2000,'2026-11-26 21:34:07',4);
/*!40000 ALTER TABLE `expenses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `positions`
--

DROP TABLE IF EXISTS `positions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `positions` (
  `position_id` int NOT NULL AUTO_INCREMENT,
  `position_name` varchar(100) NOT NULL,
  `rank_level` int NOT NULL,
  PRIMARY KEY (`position_id`),
  UNIQUE KEY `uk_positions_position_name` (`position_name`),
  CONSTRAINT `chk_positions_rank_level` CHECK ((`rank_level` >= 1))
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `positions`
--

LOCK TABLES `positions` WRITE;
/*!40000 ALTER TABLE `positions` DISABLE KEYS */;
INSERT INTO `positions` VALUES (1,'一般社員',1),(2,'係長',2),(3,'課長',3),(4,'部長',4);
/*!40000 ALTER TABLE `positions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `receipt_images`
--

DROP TABLE IF EXISTS `receipt_images`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `receipt_images` (
  `image_id` int NOT NULL AUTO_INCREMENT,
  `expense_id` int NOT NULL,
  `file_path` varchar(500) NOT NULL,
  `uploaded_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`image_id`),
  KEY `idx_receipt_images_expense_id` (`expense_id`),
  CONSTRAINT `fk_receipt_images_expense` FOREIGN KEY (`expense_id`) REFERENCES `expenses` (`expense_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `receipt_images`
--

LOCK TABLES `receipt_images` WRITE;
/*!40000 ALTER TABLE `receipt_images` DISABLE KEYS */;
INSERT INTO `receipt_images` VALUES (1,5,'5/e3ee0c2c-8db9-4462-8d6f-47330addc4ca.png','2026-11-26 15:29:13'),(7,8,'8/e3f573b0-4571-423a-87b8-c2f24f488448.jpg','2026-11-26 17:52:09'),(8,9,'9/bbe353a1-1ac8-4877-9902-60d9967940dc.jpg','2026-11-26 17:56:03'),(9,10,'10/999efae3-3eea-408b-b9d1-9468e296f857.jpg','2026-11-26 18:12:05'),(10,12,'12/322600c9-1d9d-4ce4-9ef9-6f764074d929.jpg','2026-11-26 18:14:29'),(11,13,'13/e7c6dd95-021f-47ae-b589-9cf102303464.jpg','2026-11-26 19:24:42'),(12,14,'14/d6c21058-e410-4fed-9eca-09a4301a20a5.jpg','2026-11-26 19:41:46'),(13,15,'15/3227300d-28bd-4576-9988-e141175d841d.jpg','2026-11-26 19:51:29'),(14,17,'17/fa008df1-8dac-42ad-aa04-0780f76c10bd.jpg','2026-11-26 20:13:48'),(15,19,'19/6860f2c0-9f23-49db-8649-77164784d7f7.jpg','2026-11-26 21:34:05');
/*!40000 ALTER TABLE `receipt_images` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tax_rates`
--

DROP TABLE IF EXISTS `tax_rates`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tax_rates` (
  `tax_id` int NOT NULL AUTO_INCREMENT,
  `rate_percent` decimal(5,2) NOT NULL,
  `description` varchar(100) NOT NULL,
  PRIMARY KEY (`tax_id`),
  CONSTRAINT `chk_tax_rates_percent` CHECK (((`rate_percent` >= 0) and (`rate_percent` <= 100)))
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tax_rates`
--

LOCK TABLES `tax_rates` WRITE;
/*!40000 ALTER TABLE `tax_rates` DISABLE KEYS */;
INSERT INTO `tax_rates` VALUES (1,10.00,'標準税率 10%'),(2,8.00,'軽減税率 8%'),(3,0.00,'非課税 0%');
/*!40000 ALTER TABLE `tax_rates` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `user_id` int NOT NULL AUTO_INCREMENT,
  `user_name` varchar(50) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `dept_id` int NOT NULL,
  `position_id` int NOT NULL,
  `role` varchar(20) NOT NULL,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `uk_users_user_name` (`user_name`),
  UNIQUE KEY `uk_users_email` (`email`),
  KEY `idx_users_dept_id` (`dept_id`),
  KEY `idx_users_position_id` (`position_id`),
  CONSTRAINT `fk_users_department` FOREIGN KEY (`dept_id`) REFERENCES `departments` (`dept_id`),
  CONSTRAINT `fk_users_position` FOREIGN KEY (`position_id`) REFERENCES `positions` (`position_id`),
  CONSTRAINT `chk_users_role` CHECK ((`role` in (_utf8mb4'USER',_utf8mb4'APPROVER')))
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'yamada','yamada@example.com','$2a$10$0FLEwAfTy2R1PtrtyrWkZuo8YbQcY/SBepJ3S6w8CauPpo97kDyJm',1,1,'USER'),(2,'sato','sato@example.com','$2a$10$z0f6h8JZpV0jl/STC/WEr.5v3p7nxIDQpGHP.2V6ALLJGM6qPcLGW',1,3,'APPROVER'),(3,'takahashi','takahashi@example.com','$2a$10$4E8/fC3LQOKOQwTnsLVmeuNGkksZMWgVLdmBP/eNLB9Vl0uiIJiri',2,1,'USER'),(4,'ito','ito@example.com','$2a$10$xGKij9d5JT6NXC93RuJPJu/oe5g3ByYq4FjzKVrjNAHZ9TpbGTQEC',2,3,'APPROVER'),(5,'suzuki','suzuki@example.com','$2a$10$z0f6h8JZpV0jl/STC/WEr.5v3p7nxIDQpGHP.2V6ALLJGM6qPcLGW',3,4,'APPROVER');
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

-- Dump completed on 2026-12-06 18:33:10
