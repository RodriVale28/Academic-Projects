-- MySQL dump 10.13  Distrib 8.0.42, for Win64 (x86_64)
--
-- Host: localhost    Database: quecourt
-- ------------------------------------------------------
-- Server version	9.3.0-commercial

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
-- Table structure for table `buildings`
--

DROP TABLE IF EXISTS `buildings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `buildings` (
  `BuildingID` int NOT NULL,
  `Name` varchar(25) DEFAULT NULL,
  `Address` varchar(50) DEFAULT NULL,
  `City` varchar(25) DEFAULT NULL,
  `ZipCode` int DEFAULT NULL,
  `YearOpened` int DEFAULT NULL,
  PRIMARY KEY (`BuildingID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `buildings`
--

LOCK TABLES `buildings` WRITE;
/*!40000 ALTER TABLE `buildings` DISABLE KEYS */;
INSERT INTO `buildings` VALUES (1,'Central Court','123 Main St','Metropolis',12345,1990),(2,'North Wing','456 North St','Metropolis',12345,1985),(3,'East Wing','789 East St','Metropolis',12345,2000),(4,'West Wing','101 West St','Gotham',54321,1980),(5,'South Wing','202 South St','Gotham',54321,1995),(6,'Downtown Plaza','303 Downtown Ave','Star City',67890,2010),(7,'Uptown Complex','404 Uptown Rd','Star City',67890,2005),(8,'Harbor Building','505 Harbor Blvd','Coast City',11223,1998),(9,'Riverside','606 Riverside Dr','Coast City',11223,1988),(10,'Mountain View','707 Mountain Rd','Smallville',33445,1975);
/*!40000 ALTER TABLE `buildings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `casefiling`
--

DROP TABLE IF EXISTS `casefiling`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `casefiling` (
  `DocumentID` int NOT NULL,
  `CaseID` int DEFAULT NULL,
  `Status` varchar(20) DEFAULT NULL,
  `DateSubmitted` date DEFAULT NULL,
  `FileType` varchar(25) DEFAULT NULL,
  `ReviewedByEID` int DEFAULT NULL,
  PRIMARY KEY (`DocumentID`),
  KEY `ReviewedByEID` (`ReviewedByEID`),
  KEY `CaseID` (`CaseID`),
  CONSTRAINT `casefiling_ibfk_1` FOREIGN KEY (`ReviewedByEID`) REFERENCES `employees` (`EmployeeID`),
  CONSTRAINT `casefiling_ibfk_2` FOREIGN KEY (`CaseID`) REFERENCES `cases` (`CaseID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `casefiling`
--

LOCK TABLES `casefiling` WRITE;
/*!40000 ALTER TABLE `casefiling` DISABLE KEYS */;
INSERT INTO `casefiling` VALUES (1,1,'Reviewed','2023-01-16','Complaint',2),(2,2,'Pending','2023-03-02','Motion',4),(3,3,'Reviewed','2023-01-11','Petition',6),(4,4,'Reviewed','2023-02-06','Complaint',8),(5,5,'Pending','2023-04-02','Motion',10),(6,6,'Pending','2023-02-21','Petition',2),(7,7,'Reviewed','2023-01-26','Complaint',4),(8,8,'Pending','2023-03-11','Motion',6),(9,9,'Reviewed','2023-01-06','Petition',8),(10,10,'Pending','2023-04-11','Complaint',10);
/*!40000 ALTER TABLE `casefiling` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cases`
--

DROP TABLE IF EXISTS `cases`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cases` (
  `CaseID` int NOT NULL,
  `CaseType` varchar(25) DEFAULT NULL,
  `Description` varchar(50) DEFAULT NULL,
  `Ruling` varchar(25) DEFAULT NULL,
  `Findings` varchar(25) DEFAULT NULL,
  `Status` varchar(20) DEFAULT NULL,
  `DateFiled` date DEFAULT NULL,
  `DateClosed` date DEFAULT NULL,
  `judge_id` int DEFAULT NULL,
  PRIMARY KEY (`CaseID`),
  KEY `fk_judge` (`judge_id`),
  CONSTRAINT `fk_judge` FOREIGN KEY (`judge_id`) REFERENCES `judges` (`JudgeID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cases`
--

LOCK TABLES `cases` WRITE;
/*!40000 ALTER TABLE `cases` DISABLE KEYS */;
INSERT INTO `cases` VALUES (1,'Criminal','Robbery case','Guilty','Evidence confirmed','Closed','2023-01-15','2023-02-15',2),(2,'Civil','Property dispute','Pending','Awaiting evidence','Open','2023-03-01',NULL,6),(3,'Family','Divorce case','Settled','Agreement reached','Closed','2023-01-10','2023-01-20',10),(4,'Criminal','Assault','Guilty','Witness testimony','Closed','2023-02-05','2023-03-05',8),(5,'Civil','Contract breach','Pending','Investigation ongoing','Open','2023-04-01',NULL,6),(6,'Family','Custody','Pending','Mediation needed','Open','2023-02-20',NULL,4),(7,'Criminal','Fraud','Guilty','Financial records','Closed','2023-01-25','2023-02-25',8),(8,'Civil','Land dispute','Pending','Title search','Open','2023-03-10',NULL,6),(9,'Family','Adoption','Settled','Legal paperwork','Closed','2023-01-05','2023-01-25',4),(10,'Criminal','Homicide','Pending','Investigation','Open','2023-04-10',NULL,2),(11,'Civil','Property Duspite','Pending','Investigation ongoing','Open','2023-02-24',NULL,6);
/*!40000 ALTER TABLE `cases` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `courtrooms`
--

DROP TABLE IF EXISTS `courtrooms`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `courtrooms` (
  `CourtRoomID` int NOT NULL,
  `RoomType` varchar(20) DEFAULT NULL,
  `FloorNumber` int DEFAULT NULL,
  `Capacity` int DEFAULT NULL,
  `BuildingID` int DEFAULT NULL,
  PRIMARY KEY (`CourtRoomID`),
  KEY `BuildingID` (`BuildingID`),
  CONSTRAINT `courtrooms_ibfk_1` FOREIGN KEY (`BuildingID`) REFERENCES `buildings` (`BuildingID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `courtrooms`
--

LOCK TABLES `courtrooms` WRITE;
/*!40000 ALTER TABLE `courtrooms` DISABLE KEYS */;
INSERT INTO `courtrooms` VALUES (1,'Criminal',1,50,1),(2,'Civil',2,30,1),(3,'Family',1,20,2),(4,'Criminal',3,60,3),(5,'Civil',2,25,4),(6,'Family',1,15,5),(7,'Criminal',2,55,6),(8,'Civil',3,35,7),(9,'Family',2,18,8),(10,'Criminal',1,45,9);
/*!40000 ALTER TABLE `courtrooms` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `employees`
--

DROP TABLE IF EXISTS `employees`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `employees` (
  `EmployeeID` int NOT NULL,
  `Name` varchar(50) DEFAULT NULL,
  `Position` varchar(25) DEFAULT NULL,
  `Education` varchar(50) DEFAULT NULL,
  `Certification` varchar(50) DEFAULT NULL,
  `CriminalRecord` varchar(10) DEFAULT NULL,
  `BuildingID` int DEFAULT NULL,
  PRIMARY KEY (`EmployeeID`),
  KEY `BuildingID` (`BuildingID`),
  CONSTRAINT `employees_ibfk_1` FOREIGN KEY (`BuildingID`) REFERENCES `buildings` (`BuildingID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `employees`
--

LOCK TABLES `employees` WRITE;
/*!40000 ALTER TABLE `employees` DISABLE KEYS */;
INSERT INTO `employees` VALUES (1,'Alice Johnson','Clerk','Bachelor of Law','None','No',1),(2,'Bob Smith','Judge','Juris Doctor','State Bar','No',1),(3,'Carol White','Clerk','Bachelor of Law','None','No',2),(4,'David Brown','Judge','Juris Doctor','State Bar','No',3),(5,'Eve Davis','Clerk','Bachelor of Law','None','No',4),(6,'Frank Miller','Judge','Juris Doctor','State Bar','No',5),(7,'Grace Lee','Clerk','Bachelor of Law','None','No',6),(8,'Henry Wilson','Judge','Juris Doctor','State Bar','No',7),(9,'Ivy Clark','Clerk','Bachelor of Law','None','No',8),(10,'Jack Turner','Judge','Juris Doctor','State Bar','No',9),(11,'Laura Adams','Clerk','Bachelor of Law','None','No',2),(12,'Michael Lee','Judge','Juris Doctor','State Bar','No',3),(13,'Samantha Green','Clerk','Bachelor of Law','None','No',4);
/*!40000 ALTER TABLE `employees` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `judges`
--

DROP TABLE IF EXISTS `judges`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `judges` (
  `JudgeID` int NOT NULL,
  `Specialty` varchar(35) DEFAULT NULL,
  `Date` date DEFAULT NULL,
  PRIMARY KEY (`JudgeID`),
  CONSTRAINT `judges_ibfk_1` FOREIGN KEY (`JudgeID`) REFERENCES `employees` (`EmployeeID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `judges`
--

LOCK TABLES `judges` WRITE;
/*!40000 ALTER TABLE `judges` DISABLE KEYS */;
INSERT INTO `judges` VALUES (2,'Criminal Law','2023-01-01'),(4,'Family Law','2023-02-01'),(6,'Civil Law','2023-03-01'),(8,'Criminal Law','2023-04-01'),(10,'Family Law','2023-05-01');
/*!40000 ALTER TABLE `judges` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lawyers`
--

DROP TABLE IF EXISTS `lawyers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `lawyers` (
  `LawyerID` int NOT NULL,
  `Name` varchar(50) DEFAULT NULL,
  `BarID` int DEFAULT NULL,
  `Specialty` varchar(35) DEFAULT NULL,
  `LicenseState` varchar(25) DEFAULT NULL,
  `Firm` varchar(25) DEFAULT NULL,
  `PhoneNumber` varchar(15) DEFAULT NULL,
  PRIMARY KEY (`LawyerID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lawyers`
--

LOCK TABLES `lawyers` WRITE;
/*!40000 ALTER TABLE `lawyers` DISABLE KEYS */;
INSERT INTO `lawyers` VALUES (1,'Legal Eagles',101,'Criminal','NY','Eagles Law','555-1234'),(2,'Justice Partners',102,'Civil','CA','Justice Law','555-2345'),(3,'Family First',103,'Family','TX','Family Law Co','555-3456'),(4,'Justice League',104,'Criminal','FL','League Law','555-4567'),(5,'Settlement Experts',105,'Civil','IL','Settlement Law','555-5678'),(6,'Custody Care',106,'Family','WA','Custody Law','555-6789'),(7,'Criminal Defense',107,'Criminal','NY','Defense Law','555-7890'),(8,'Civil Rights',108,'Civil','MD','Rights Law','555-8901'),(9,'Family Justice',109,'Family','GA','Justice Family','555-9012'),(10,'Crime Fighters',110,'Criminal','NV','Crime Law','555-0123');
/*!40000 ALTER TABLE `lawyers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `libraries`
--

DROP TABLE IF EXISTS `libraries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `libraries` (
  `LibraryID` int NOT NULL,
  `BuildingID` int DEFAULT NULL,
  `Detention` varchar(50) DEFAULT NULL,
  `Meeting` varchar(50) DEFAULT NULL,
  `Office` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`LibraryID`),
  KEY `BuildingID` (`BuildingID`),
  CONSTRAINT `libraries_ibfk_1` FOREIGN KEY (`BuildingID`) REFERENCES `buildings` (`BuildingID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `libraries`
--

LOCK TABLES `libraries` WRITE;
/*!40000 ALTER TABLE `libraries` DISABLE KEYS */;
INSERT INTO `libraries` VALUES (1,1,'No','Yes','Yes'),(2,2,'Yes','No','Yes'),(3,3,'No','Yes','No'),(4,4,'Yes','No','Yes'),(5,5,'No','Yes','Yes'),(6,6,'Yes','Yes','No'),(7,7,'No','No','Yes'),(8,8,'Yes','Yes','Yes'),(9,9,'No','Yes','No'),(10,10,'Yes','No','Yes');
/*!40000 ALTER TABLE `libraries` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `parties`
--

DROP TABLE IF EXISTS `parties`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `parties` (
  `PartyID` int NOT NULL,
  `Name` varchar(50) DEFAULT NULL,
  `Role` varchar(15) DEFAULT NULL,
  `PhoneNumber` varchar(15) DEFAULT NULL,
  `Address` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`PartyID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `parties`
--

LOCK TABLES `parties` WRITE;
/*!40000 ALTER TABLE `parties` DISABLE KEYS */;
INSERT INTO `parties` VALUES (1,'John Doe','Plaintiff','555-0001','123 Elm St'),(2,'Jane Roe','Defendant','555-0002','456 Oak St'),(3,'Michael Smith','Plaintiff','555-0003','789 Maple St'),(4,'Sara Johnson','Defendant','555-0004','321 Pine St'),(5,'Kevin Lee','Plaintiff','555-0005','654 Spruce St'),(6,'Linda Kim','Defendant','555-0006','987 Cedar St'),(7,'Anthony Brown','Plaintiff','555-0007','213 Birch St'),(8,'Emily Davis','Defendant','555-0008','546 Walnut St'),(9,'Chris Wilson','Plaintiff','555-0009','879 Chestnut St'),(10,'Laura Martin','Defendant','555-0010','135 Aspen St');
/*!40000 ALTER TABLE `parties` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payroll`
--

DROP TABLE IF EXISTS `payroll`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payroll` (
  `EmployeeID` int NOT NULL,
  `HoursWorked` decimal(5,2) DEFAULT NULL,
  `TotalSalary` decimal(10,2) DEFAULT NULL,
  `PayrollDate` date DEFAULT NULL,
  PRIMARY KEY (`EmployeeID`),
  CONSTRAINT `payroll_ibfk_1` FOREIGN KEY (`EmployeeID`) REFERENCES `employees` (`EmployeeID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payroll`
--

LOCK TABLES `payroll` WRITE;
/*!40000 ALTER TABLE `payroll` DISABLE KEYS */;
INSERT INTO `payroll` VALUES (1,40.00,2000.00,'2023-07-31'),(2,38.50,1900.00,'2023-07-31'),(3,42.00,2100.00,'2023-07-31'),(4,36.00,1800.00,'2023-07-31'),(5,40.00,2000.00,'2023-07-31'),(6,39.00,1950.00,'2023-07-31'),(7,41.50,2075.00,'2023-07-31'),(8,37.00,1850.00,'2023-07-31'),(9,40.00,2000.00,'2023-07-31'),(10,43.00,2150.00,'2023-07-31');
/*!40000 ALTER TABLE `payroll` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `threatincident`
--

DROP TABLE IF EXISTS `threatincident`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `threatincident` (
  `ThreatID` int NOT NULL,
  `Date` date DEFAULT NULL,
  `Severity` varchar(20) DEFAULT NULL,
  `Location` varchar(50) DEFAULT NULL,
  `ReportedByEID` int DEFAULT NULL,
  PRIMARY KEY (`ThreatID`),
  KEY `ReportedByEID` (`ReportedByEID`),
  CONSTRAINT `threatincident_ibfk_1` FOREIGN KEY (`ReportedByEID`) REFERENCES `employees` (`EmployeeID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `threatincident`
--

LOCK TABLES `threatincident` WRITE;
/*!40000 ALTER TABLE `threatincident` DISABLE KEYS */;
INSERT INTO `threatincident` VALUES (1,'2023-02-15','High','123 Elm St',1),(2,'2023-03-10','Medium','456 Oak St',3),(3,'2023-01-20','Low','789 Maple St',5),(4,'2023-02-25','High','321 Pine St',7),(5,'2023-03-15','Medium','654 Spruce St',9),(6,'2023-01-30','Low','987 Cedar St',2),(7,'2023-02-18','High','213 Birch St',4),(8,'2023-03-22','Medium','546 Walnut St',6),(9,'2023-01-25','Low','879 Chestnut St',8),(10,'2023-04-05','High','135 Aspen St',10),(11,'2023-02-15','High','123 Elm St',1),(12,'2023-05-19','Medium','456 Oak St',3);
/*!40000 ALTER TABLE `threatincident` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-10-21 15:47:49
