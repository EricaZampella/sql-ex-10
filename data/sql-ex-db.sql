-- MySQL dump 10.13  Distrib 8.0.43, for Win64 (x86_64)
--
-- Host: localhost    Database: salesdb
-- ------------------------------------------------------
-- Server version	8.0.43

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
-- Table structure for table `customers`
--

DROP TABLE IF EXISTS `customers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customers` (
  `customerid` int NOT NULL,
  `firstname` varchar(50) DEFAULT NULL,
  `lastname` varchar(50) DEFAULT NULL,
  `country` varchar(50) DEFAULT NULL,
  `score` int DEFAULT NULL,
  PRIMARY KEY (`customerid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customers`
--

LOCK TABLES `customers` WRITE;
/*!40000 ALTER TABLE `customers` DISABLE KEYS */;
INSERT INTO `customers` VALUES (1,'Jossef','Goldberg','Germany',350),(2,'Kevin','Brown','USA',900),(3,'Mary',NULL,'USA',750),(4,'Mark','Schwarz','Germany',500),(5,'Anna','Adams','USA',NULL);
/*!40000 ALTER TABLE `customers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `employees`
--

DROP TABLE IF EXISTS `employees`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `employees` (
  `employeeid` int NOT NULL,
  `firstname` varchar(50) DEFAULT NULL,
  `lastname` varchar(50) DEFAULT NULL,
  `department` varchar(50) DEFAULT NULL,
  `birthdate` date DEFAULT NULL,
  `gender` char(1) DEFAULT NULL,
  `salary` int DEFAULT NULL,
  `managerid` int DEFAULT NULL,
  PRIMARY KEY (`employeeid`),
  KEY `managerid` (`managerid`),
  CONSTRAINT `fk_employees_manager` FOREIGN KEY (`managerid`) REFERENCES `employees` (`employeeid`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `employees`
--

LOCK TABLES `employees` WRITE;
/*!40000 ALTER TABLE `employees` DISABLE KEYS */;
INSERT INTO `employees` VALUES (1,'Frank','Lee','Marketing','1988-12-05','M',55000,NULL),(2,'Kevin','Brown','Marketing','1972-11-25','M',65000,1),(3,'Mary',NULL,'Sales','1986-01-05','F',75000,1),(4,'Michael','Ray','Sales','1977-02-10','M',90000,2),(5,'Carol','Baker','Sales','1982-02-11','F',55000,3);
/*!40000 ALTER TABLE `employees` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `orderid` int NOT NULL,
  `productid` int DEFAULT NULL,
  `customerid` int DEFAULT NULL,
  `salespersonid` int DEFAULT NULL,
  `orderdate` date DEFAULT NULL,
  `shipdate` date DEFAULT NULL,
  `orderstatus` varchar(50) DEFAULT NULL,
  `shipaddress` varchar(255) DEFAULT NULL,
  `billaddress` varchar(255) DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  `sales` int DEFAULT NULL,
  `creationtime` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`orderid`),
  KEY `productid` (`productid`),
  KEY `customerid` (`customerid`),
  KEY `salespersonid` (`salespersonid`),
  CONSTRAINT `fk_orders_customer` FOREIGN KEY (`customerid`) REFERENCES `customers` (`customerid`) ON DELETE SET NULL,
  CONSTRAINT `fk_orders_employee` FOREIGN KEY (`salespersonid`) REFERENCES `employees` (`employeeid`) ON DELETE SET NULL,
  CONSTRAINT `fk_orders_product` FOREIGN KEY (`productid`) REFERENCES `products` (`productid`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (1,101,2,3,'2025-01-01','2025-01-05','Delivered','9833 Mt. Dias Blv.','1226 Shoe St.',1,10,'2025-01-01 11:34:56'),(2,102,3,3,'2025-01-05','2025-01-10','Shipped','250 Race Court',NULL,1,15,'2025-01-05 22:22:04'),(3,101,1,5,'2025-01-10','2025-01-25','Delivered','8157 W. Book','8157 W. Book',2,20,'2025-01-10 17:24:08'),(4,105,1,3,'2025-01-20','2025-01-25','Shipped','5724 Victory Lane','',2,60,'2025-01-20 04:50:33'),(5,104,2,5,'2025-02-01','2025-02-05','Delivered',NULL,NULL,1,25,'2025-02-01 13:02:41'),(6,104,3,5,'2025-02-05','2025-02-10','Delivered','1792 Belmont Rd.',NULL,2,50,'2025-02-06 14:34:57'),(7,102,1,1,'2025-02-15','2025-02-27','Delivered','136 Balboa Court','',2,30,'2025-02-16 05:22:01'),(8,101,4,3,'2025-02-18','2025-02-27','Shipped','2947 Vine Lane','4311 Clay Rd',3,90,'2025-02-18 09:45:22'),(9,101,2,3,'2025-03-10','2025-03-15','Shipped','3768 Door Way','',2,20,'2025-03-10 11:59:04'),(10,102,3,5,'2025-03-15','2025-03-20','Shipped',NULL,NULL,0,60,'2025-03-16 22:25:15');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders_archive`
--

DROP TABLE IF EXISTS `orders_archive`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders_archive` (
  `orderid` int DEFAULT NULL,
  `productid` int DEFAULT NULL,
  `customerid` int DEFAULT NULL,
  `salespersonid` int DEFAULT NULL,
  `orderdate` date DEFAULT NULL,
  `shipdate` date DEFAULT NULL,
  `orderstatus` varchar(50) DEFAULT NULL,
  `shipaddress` varchar(255) DEFAULT NULL,
  `billaddress` varchar(255) DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  `sales` int DEFAULT NULL,
  `creationtime` timestamp NULL DEFAULT NULL,
  KEY `productid` (`productid`),
  KEY `customerid` (`customerid`),
  KEY `salespersonid` (`salespersonid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders_archive`
--

LOCK TABLES `orders_archive` WRITE;
/*!40000 ALTER TABLE `orders_archive` DISABLE KEYS */;
INSERT INTO `orders_archive` VALUES (1,101,2,3,'2024-04-01','2024-04-05','Shipped','123 Main St','456 Billing St',1,10,'2024-04-01 10:34:56'),(2,102,3,3,'2024-04-05','2024-04-10','Shipped','456 Elm St','789 Billing St',1,15,'2024-04-05 21:22:04'),(3,101,1,4,'2024-04-10','2024-04-25','Shipped','789 Maple St','789 Maple St',2,20,'2024-04-10 16:24:08'),(4,105,1,3,'2024-04-20','2024-04-25','Shipped','987 Victory Lane','',2,60,'2024-04-20 03:50:33'),(4,105,1,3,'2024-04-20','2024-04-25','Delivered','987 Victory Lane','',2,60,'2024-04-20 12:50:33'),(5,104,2,5,'2024-05-01','2024-05-05','Shipped','345 Oak St','678 Pine St',1,25,'2024-05-01 12:02:41'),(6,104,3,5,'2024-05-05','2024-05-10','Delivered','543 Belmont Rd.',NULL,2,50,'2024-05-06 13:34:57'),(6,104,3,5,'2024-05-05','2024-05-10','Delivered','543 Belmont Rd.','3768 Door Way',2,50,'2024-05-07 11:22:05'),(6,101,3,5,'2024-05-05','2024-05-10','Delivered','543 Belmont Rd.','3768 Door Way',2,50,'2024-05-12 18:36:55'),(7,102,3,5,'2024-06-15','2024-06-20','Shipped','111 Main St','222 Billing St',0,60,'2024-06-16 21:25:15');
/*!40000 ALTER TABLE `orders_archive` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products` (
  `productid` int NOT NULL,
  `product` varchar(50) DEFAULT NULL,
  `category` varchar(50) DEFAULT NULL,
  `price` int DEFAULT NULL,
  PRIMARY KEY (`productid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES (101,'Bottle','Accessories',10),(102,'Tire','Accessories',15),(103,'Socks','Clothing',20),(104,'Caps','Clothing',25),(105,'Gloves','Clothing',30);
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-11-10 18:05:56
