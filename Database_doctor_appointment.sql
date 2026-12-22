-- MySQL dump 10.13  Distrib 8.0.33, for Win64 (x86_64)
--
-- Host: localhost    Database: doctor_appointments
-- ------------------------------------------------------
-- Server version	8.0.33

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
  `id` int NOT NULL AUTO_INCREMENT,
  `doctor_id` int DEFAULT NULL,
  `patient_name` varchar(100) DEFAULT NULL,
  `scheduled_at` datetime DEFAULT NULL,
  `status` enum('pending','completed','cancelled','no_show') DEFAULT NULL,
  `branch` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `doctor_id` (`doctor_id`),
  CONSTRAINT `appointments_ibfk_1` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=69 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `appointments`
--

LOCK TABLES `appointments` WRITE;
/*!40000 ALTER TABLE `appointments` DISABLE KEYS */;
INSERT INTO `appointments` VALUES (1,1,'Maria Dela Cruz','2026-06-23 08:00:00','completed','Makati'),(2,1,'Jose Ramos','2026-06-23 09:00:00','completed','Makati'),(3,1,'Ana Villanueva','2026-06-23 10:00:00','pending','Makati'),(4,1,'Carlos Mendoza','2026-06-22 08:00:00','completed','Makati'),(5,1,'Linda Santos','2026-06-22 09:00:00','no_show','Makati'),(6,1,'Ramon Torres','2026-06-21 08:00:00','completed','Makati'),(7,1,'Nora Aquino','2026-06-20 10:00:00','cancelled','Makati'),(8,1,'Ben Castillo','2026-06-19 09:00:00','completed','Makati'),(9,1,'Eva Morales','2026-06-18 08:00:00','completed','Makati'),(10,1,'Tony Navarro','2026-06-10 09:00:00','completed','Makati'),(11,1,'Rosa Bautista','2026-06-05 08:00:00','no_show','Makati'),(12,1,'Mike Lozano','2026-05-30 09:00:00','completed','Makati'),(13,2,'Pedro Pascual','2026-06-23 09:30:00','pending','Makati'),(14,2,'Susan Herrera','2026-06-23 11:00:00','completed','Makati'),(15,2,'Greg Abad','2026-06-22 10:00:00','completed','Makati'),(16,2,'Tina Francisco','2026-06-22 14:00:00','cancelled','Makati'),(17,2,'Leo Domingo','2026-06-21 09:00:00','completed','Makati'),(18,2,'Rita Cabrera','2026-06-20 11:00:00','completed','Makati'),(19,2,'Noel Aguilar','2026-06-18 09:30:00','no_show','Makati'),(20,2,'Cora Espino','2026-06-15 10:00:00','completed','Makati'),(21,2,'Dante Rivera','2026-06-10 09:00:00','completed','Makati'),(22,7,'Lito Valdez','2026-06-23 08:00:00','completed','Makati'),(23,7,'Mia Soriano','2026-06-23 10:00:00','no_show','Makati'),(24,7,'Ray Gutierrez','2026-06-22 09:00:00','completed','Makati'),(25,7,'Nina Salazar','2026-06-21 10:00:00','pending','Makati'),(26,7,'Vic Lacson','2026-06-19 09:00:00','completed','Makati'),(27,7,'Amy Padilla','2026-06-15 08:00:00','cancelled','Makati'),(28,3,'Baby Juan Reyes','2026-06-23 09:00:00','completed','Quezon City'),(29,3,'Kyla Manalo','2026-06-23 10:30:00','completed','Quezon City'),(30,3,'Ian Ocampo','2026-06-23 13:00:00','pending','Quezon City'),(31,3,'Mae Vergara','2026-06-22 08:30:00','completed','Quezon City'),(32,3,'Sam Diaz','2026-06-22 11:00:00','no_show','Quezon City'),(33,3,'Pia Mercado','2026-06-21 09:00:00','completed','Quezon City'),(34,3,'Eli Panganiban','2026-06-20 10:00:00','completed','Quezon City'),(35,3,'Luz Almario','2026-06-18 09:00:00','cancelled','Quezon City'),(36,3,'Dino Estrada','2026-06-15 10:00:00','completed','Quezon City'),(37,3,'Gina Tolentino','2026-06-10 08:30:00','completed','Quezon City'),(38,4,'Jess Buenaventura','2026-06-23 09:00:00','cancelled','Quezon City'),(39,4,'Trish Evangelista','2026-06-23 11:00:00','completed','Quezon City'),(40,4,'Nico Bello','2026-06-22 10:00:00','completed','Quezon City'),(41,4,'Cel Andrade','2026-06-21 09:30:00','no_show','Quezon City'),(42,4,'Omar Dela Rosa','2026-06-20 10:00:00','completed','Quezon City'),(43,4,'Faye Coronel','2026-06-18 09:00:00','pending','Quezon City'),(44,4,'Bert Infante','2026-06-15 10:00:00','completed','Quezon City'),(45,4,'Lyn Delos Santos','2026-06-10 09:00:00','completed','Quezon City'),(46,8,'Ron Serrano','2026-06-23 08:00:00','completed','Quezon City'),(47,8,'Ara Magno','2026-06-23 10:00:00','pending','Quezon City'),(48,8,'Dan Reyes','2026-06-22 09:00:00','completed','Quezon City'),(49,8,'Vic Cordero','2026-06-21 08:30:00','no_show','Quezon City'),(50,8,'Sol Peralta','2026-06-19 10:00:00','completed','Quezon City'),(51,8,'Ed Basco','2026-06-15 09:00:00','cancelled','Quezon City'),(52,5,'Vicky Bernardo','2026-06-23 09:00:00','completed','BGC'),(53,5,'Jen Palma','2026-06-23 11:00:00','no_show','BGC'),(54,5,'Clara Sison','2026-06-22 10:00:00','completed','BGC'),(55,5,'Beth Oreta','2026-06-21 09:00:00','pending','BGC'),(56,5,'Grace Lacerna','2026-06-20 08:00:00','completed','BGC'),(57,5,'Mayet Barroso','2026-06-18 10:00:00','cancelled','BGC'),(58,5,'Weng Gatmaitan','2026-06-15 09:00:00','completed','BGC'),(59,5,'Dang Dimacali','2026-06-10 10:00:00','completed','BGC'),(60,6,'Ronnie Chua','2026-06-23 08:30:00','completed','BGC'),(61,6,'Manny Ong','2026-06-23 10:00:00','cancelled','BGC'),(62,6,'Aldo Yu','2026-06-22 09:00:00','completed','BGC'),(63,6,'Hans Ko','2026-06-22 11:00:00','no_show','BGC'),(64,6,'Bong Dy','2026-06-21 08:00:00','completed','BGC'),(65,6,'Kit Lim','2026-06-20 09:30:00','pending','BGC'),(66,6,'Roy Go','2026-06-18 10:00:00','completed','BGC'),(67,6,'Jay Tan','2026-06-15 08:30:00','completed','BGC'),(68,6,'Leo Sy','2026-06-10 09:00:00','no_show','BGC');
/*!40000 ALTER TABLE `appointments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `doctors`
--

DROP TABLE IF EXISTS `doctors`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `doctors` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) DEFAULT NULL,
  `specialty` varchar(100) DEFAULT NULL,
  `branch` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `doctors`
--

LOCK TABLES `doctors` WRITE;
/*!40000 ALTER TABLE `doctors` DISABLE KEYS */;
INSERT INTO `doctors` VALUES (1,'Dr. Santos','Internal Medicine','Makati'),(2,'Dr. Reyes','Cardiology','Makati'),(3,'Dr. Cruz','Pediatrics','Quezon City'),(4,'Dr. Lim','Dermatology','Quezon City'),(5,'Dr. Garcia','OB-GYN','BGC'),(6,'Dr. Tan','Orthopedics','BGC'),(7,'Dr. Flores','Neurology','Makati'),(8,'Dr. Ramos','ENT','Quezon City');
/*!40000 ALTER TABLE `doctors` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-06-23 16:20:14
