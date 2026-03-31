CREATE DATABASE  IF NOT EXISTS `guest_house` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `guest_house`;
-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: localhost    Database: guest_house
-- ------------------------------------------------------
-- Server version	8.0.45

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
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categories` (
  `CategoryID` varchar(20) NOT NULL,
  `CategoryName` varchar(25) NOT NULL,
  `MaxOccupancy` int NOT NULL,
  `Description` text,
  PRIMARY KEY (`CategoryID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories`
--

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` VALUES ('LRG','Large Room',4,'King size bed with bathtub, sofabed, a large desk and balcony. Extra bed or crib available upon request.'),('MED','Medium Room',3,'Queen size bed with shower, small desk and balcony. Extra bed or crib available upon request.'),('SML','Small Room',2,'Standard room with shower and Queen size bed'),('TW','Twin Room',2,'Standard room with shower and twin beds');
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `guests`
--

DROP TABLE IF EXISTS `guests`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `guests` (
  `GuestID` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(25) NOT NULL,
  `Surname` varchar(25) NOT NULL,
  `Email` varchar(45) NOT NULL,
  `PhoneNumber` varchar(25) NOT NULL,
  `Country` varchar(25) DEFAULT NULL,
  `City` varchar(25) NOT NULL,
  `Postcode` varchar(20) DEFAULT NULL,
  `AddressLine` varchar(60) DEFAULT NULL,
  `ID_number` varchar(40) DEFAULT NULL,
  PRIMARY KEY (`GuestID`),
  KEY `fk_id_guests_idx` (`ID_number`),
  CONSTRAINT `fk_id_guests` FOREIGN KEY (`ID_number`) REFERENCES `id_documents` (`ID_number`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `guests`
--

LOCK TABLES `guests` WRITE;
/*!40000 ALTER TABLE `guests` DISABLE KEYS */;
INSERT INTO `guests` VALUES (1,'Mark','Reynolds','mark.reynolds@gmail.com','+44 7700900123','United Kingdom','London','W1S1SR','48 Bond Street','550022123'),(2,'Marie','Pivot','marie.pivot@orange.fr','+33 612334455','France','Paris','755001','2 Rue de la Paix','EF1234567'),(3,'Hanna','Frank','hanna.frank12@web.de','+49 1122558892','Germany','Berlin','10115','12 Hauptstasse','C12345690'),(4,'Elena','Ricci','elena.ricci@libero.it','+39 3337289456','Italy','Roma','00184','Via Roma 190','YA1567830'),(5,'John','Smith','john.smith33@gmail.com','+1 3055550171','USA','Miami','33101','123 Maple Street','A99887700');
/*!40000 ALTER TABLE `guests` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `id_documents`
--

DROP TABLE IF EXISTS `id_documents`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `id_documents` (
  `ID_number` varchar(40) NOT NULL,
  `ID_type` varchar(25) NOT NULL,
  `Nationality` varchar(25) NOT NULL,
  `ExpiryDate` date NOT NULL,
  PRIMARY KEY (`ID_number`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `id_documents`
--

LOCK TABLES `id_documents` WRITE;
/*!40000 ALTER TABLE `id_documents` DISABLE KEYS */;
INSERT INTO `id_documents` VALUES ('550022123','Passport','British','2027-01-20'),('A99887700','Passport','Canadian','2029-05-16'),('C12345690','ID Card','German','2028-03-04'),('EF1234567','ID Card','French','2030-02-01'),('YA1567830','ID Card','Italian','2027-04-10');
/*!40000 ALTER TABLE `id_documents` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `invoices`
--

DROP TABLE IF EXISTS `invoices`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `invoices` (
  `InvoiceNumber` int NOT NULL AUTO_INCREMENT,
  `ReservationID` varchar(45) NOT NULL,
  `TotalAmount` decimal(7,2) NOT NULL,
  PRIMARY KEY (`InvoiceNumber`),
  KEY `fk_reservation_invoice_idx` (`ReservationID`),
  CONSTRAINT `fk_reservation_invoice` FOREIGN KEY (`ReservationID`) REFERENCES `reservations` (`ReservationID`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `invoices`
--

LOCK TABLES `invoices` WRITE;
/*!40000 ALTER TABLE `invoices` DISABLE KEYS */;
INSERT INTO `invoices` VALUES (1,'MR001MED',700.00),(2,'MP002SML',250.00),(3,'HF003TW',500.00),(4,'ER004MED',1050.00),(5,'JS005LRG',1200.00);
/*!40000 ALTER TABLE `invoices` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `multi_res`
--

DROP TABLE IF EXISTS `multi_res`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `multi_res` (
  `ReservationID` varchar(45) NOT NULL,
  `RoomNumber` int NOT NULL,
  PRIMARY KEY (`ReservationID`,`RoomNumber`),
  KEY `FK_multiRes_Room_idx` (`RoomNumber`),
  CONSTRAINT `FK_multiRes_Res` FOREIGN KEY (`ReservationID`) REFERENCES `reservations` (`ReservationID`),
  CONSTRAINT `FK_multiRes_Room` FOREIGN KEY (`RoomNumber`) REFERENCES `rooms` (`RoomNumber`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `multi_res`
--

LOCK TABLES `multi_res` WRITE;
/*!40000 ALTER TABLE `multi_res` DISABLE KEYS */;
/*!40000 ALTER TABLE `multi_res` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reservations`
--

DROP TABLE IF EXISTS `reservations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reservations` (
  `ReservationID` varchar(45) NOT NULL,
  `RoomNumber` int DEFAULT NULL,
  `GuestID` int NOT NULL,
  `CheckIn` datetime NOT NULL,
  `CheckOut` datetime NOT NULL,
  PRIMARY KEY (`ReservationID`),
  KEY `fk_guests_reservations_idx` (`GuestID`),
  KEY `fk_rooms_reservations_idx` (`RoomNumber`),
  CONSTRAINT `fk_guests_reservations` FOREIGN KEY (`GuestID`) REFERENCES `guests` (`GuestID`),
  CONSTRAINT `fk_rooms_reservations` FOREIGN KEY (`RoomNumber`) REFERENCES `rooms` (`RoomNumber`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reservations`
--

LOCK TABLES `reservations` WRITE;
/*!40000 ALTER TABLE `reservations` DISABLE KEYS */;
INSERT INTO `reservations` VALUES ('ER004MED',5,4,'2026-04-15 14:00:00','2026-04-18 12:00:00'),('HF003TW',3,3,'2026-05-23 14:00:00','2026-05-25 12:00:00'),('JS005LRG',6,5,'2026-06-01 14:00:00','2026-06-04 12:00:00'),('MP002SML',1,2,'2026-05-01 14:00:00','2026-05-02 12:00:00'),('MR001MED',4,1,'2026-04-12 14:00:00','2026-04-14 12:00:00');
/*!40000 ALTER TABLE `reservations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rooms`
--

DROP TABLE IF EXISTS `rooms`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rooms` (
  `RoomNumber` int NOT NULL,
  `CategoryID` varchar(20) NOT NULL,
  `Floor` int DEFAULT NULL,
  `PricePerNight` decimal(6,2) NOT NULL,
  PRIMARY KEY (`RoomNumber`),
  KEY `fk_categories_rooms_idx` (`CategoryID`),
  CONSTRAINT `fk_categories_rooms` FOREIGN KEY (`CategoryID`) REFERENCES `categories` (`CategoryID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rooms`
--

LOCK TABLES `rooms` WRITE;
/*!40000 ALTER TABLE `rooms` DISABLE KEYS */;
INSERT INTO `rooms` VALUES (1,'SML',1,250.00),(2,'SML',1,250.00),(3,'TW',1,250.00),(4,'MED',2,350.00),(5,'MED',2,350.00),(6,'LRG',2,400.00);
/*!40000 ALTER TABLE `rooms` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'guest_house'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-03-31 18:47:01
