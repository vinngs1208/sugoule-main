-- MySQL dump 10.13  Distrib 8.0.36, for macos14 (arm64)
--
-- Host: 127.0.0.1    Database: store
-- ------------------------------------------------------
-- Server version	8.0.36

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
-- Table structure for table `Cart`
--

DROP TABLE IF EXISTS `Cart`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Cart` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `UserId` int NOT NULL,
  `ShippingId` int DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `UserId` (`UserId`),
  KEY `ShippingId` (`ShippingId`),
  CONSTRAINT `Cart_ibfk_1` FOREIGN KEY (`UserId`) REFERENCES `User` (`Id`),
  CONSTRAINT `Cart_ibfk_2` FOREIGN KEY (`ShippingId`) REFERENCES `Shipping` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Cart`
--

LOCK TABLES `Cart` WRITE;
/*!40000 ALTER TABLE `Cart` DISABLE KEYS */;
INSERT INTO `Cart` VALUES (1,17,0),(2,18,0),(3,16,0),(5,20,NULL),(6,21,NULL),(7,22,NULL),(8,23,NULL),(9,24,NULL),(10,26,NULL),(11,28,NULL),(12,29,NULL);
/*!40000 ALTER TABLE `Cart` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `CartProduct`
--

DROP TABLE IF EXISTS `CartProduct`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `CartProduct` (
  `CartId` int NOT NULL,
  `ProductId` int NOT NULL,
  KEY `CartId` (`CartId`),
  KEY `ProductId` (`ProductId`),
  CONSTRAINT `CartProduct_ibfk_1` FOREIGN KEY (`CartId`) REFERENCES `Cart` (`Id`),
  CONSTRAINT `CartProduct_ibfk_2` FOREIGN KEY (`ProductId`) REFERENCES `Product` (`Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `CartProduct`
--

LOCK TABLES `CartProduct` WRITE;
/*!40000 ALTER TABLE `CartProduct` DISABLE KEYS */;
INSERT INTO `CartProduct` VALUES (1,8),(1,7),(1,17),(1,14);
/*!40000 ALTER TABLE `CartProduct` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Order`
--

DROP TABLE IF EXISTS `Order`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Order` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `UserId` int NOT NULL,
  `Status` varchar(255) NOT NULL DEFAULT 'processing',
  `Total` decimal(10,2) NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `UserId` (`UserId`),
  CONSTRAINT `Order_ibfk_1` FOREIGN KEY (`UserId`) REFERENCES `User` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=53 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Order`
--

LOCK TABLES `Order` WRITE;
/*!40000 ALTER TABLE `Order` DISABLE KEYS */;
INSERT INTO `Order` VALUES (8,1,'processing',209.48),(9,1,'processing',579.47),(15,18,'processing',2469.96),(16,16,'processing',648.48),(17,16,'processing',889.47),(18,16,'processing',549.48),(19,18,'processing',3372.95),(20,16,'processing',2159.97),(21,16,'processing',119.99),(22,18,'processing',218.99),(23,20,'processing',1389.48),(24,21,'processing',949.46),(25,16,'processing',549.48),(26,16,'processing',119.99),(27,22,'processing',1559.46),(28,16,'processing',4522.89),(29,16,'processing',388.97),(30,16,'processing',218.99),(31,23,'processing',768.47),(32,23,'processing',2584.46),(33,24,'processing',678.98),(34,24,'processing',2148.48),(35,24,'processing',29.40),(36,24,'processing',19.90),(37,24,'processing',36.89),(38,24,'processing',18.89),(39,24,'processing',36.89),(40,24,'processing',16.50),(41,24,'processing',19.90),(42,24,'processing',8.99),(43,24,'processing',12.90),(44,24,'processing',36.89),(45,24,'processing',28.79),(46,26,'processing',36.40),(47,24,'processing',41.20),(48,24,'processing',36.89),(49,24,'processing',78.80),(50,24,'processing',29.80),(51,28,'processing',36.40),(52,29,'processing',56.20);
/*!40000 ALTER TABLE `Order` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `OrderProduct`
--

DROP TABLE IF EXISTS `OrderProduct`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `OrderProduct` (
  `OrderId` int NOT NULL,
  `ProductId` int NOT NULL,
  KEY `OrderId` (`OrderId`),
  KEY `ProductId` (`ProductId`),
  CONSTRAINT `OrderProduct_ibfk_1` FOREIGN KEY (`OrderId`) REFERENCES `Order` (`Id`),
  CONSTRAINT `OrderProduct_ibfk_2` FOREIGN KEY (`ProductId`) REFERENCES `Product` (`Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `OrderProduct`
--

LOCK TABLES `OrderProduct` WRITE;
/*!40000 ALTER TABLE `OrderProduct` DISABLE KEYS */;
INSERT INTO `OrderProduct` VALUES (8,6),(8,8),(9,16),(9,11),(9,8),(15,11),(15,10),(15,12),(15,6),(16,5),(16,8),(16,7),(17,8),(17,12),(17,17),(18,7),(18,8),(19,8),(19,12),(19,10),(19,11),(19,9),(19,14),(19,5),(20,7),(20,11),(20,10),(21,6),(22,5),(22,6),(23,10),(23,8),(24,16),(24,12),(24,6),(24,8),(25,8),(25,7),(26,6),(27,10),(27,16),(27,8),(27,15),(28,5),(28,6),(28,7),(28,8),(28,9),(28,10),(28,11),(28,12),(28,13),(28,14),(28,15),(28,16),(28,17),(29,5),(29,6),(29,16),(29,15),(30,5),(30,6),(31,5),(31,6),(31,8),(31,7),(32,5),(32,7),(32,10),(32,12),(32,14),(33,5),(33,6),(33,7),(34,8),(34,9),(34,10),(35,6),(35,13),(36,7),(37,9),(37,10),(38,8),(38,10),(39,9),(39,10),(40,6),(41,17),(42,10),(43,5),(44,9),(44,10),(45,8),(45,8),(45,10),(46,6),(46,7),(47,15),(47,14),(47,13),(48,10),(48,9),(49,12),(49,11),(50,8),(50,7),(51,6),(51,7),(52,12),(52,13),(52,15);
/*!40000 ALTER TABLE `OrderProduct` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Product`
--

DROP TABLE IF EXISTS `Product`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Product` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(255) NOT NULL,
  `Description` varchar(255) NOT NULL,
  `Price` decimal(10,2) NOT NULL,
  `Image` varchar(255) NOT NULL,
  `Category` varchar(255) NOT NULL,
  `product_id` varchar(255) NOT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Product`
--

LOCK TABLES `Product` WRITE;
/*!40000 ALTER TABLE `Product` DISABLE KEYS */;
INSERT INTO `Product` VALUES (5,'香蕉','富含钾，甜美可口，是一种营养丰富的水果，可以满足味蕾和健康的生活方式。',12.90,'product-images/bananas.jpg','水果','3'),(6,'牛奶','牛奶是营养丰富的食品，是蛋白质、钙和其他必需维生素和矿物质的重要来源。',16.50,'product-images/milk.jpg','乳制品','4'),(7,'鸡蛋','鸡蛋营养丰富且用途广泛，是早餐或烘焙的理想选择，为您的餐点增添美味。',19.90,'product-images/eggs.jpg','乳制品','5'),(8,'面包','面包是健康和舒适的主食，它柔软的质地和多样的口味使其能搭配任何餐点。',9.90,'product-images/bread.jpg','面包','6'),(9,'奶酪','多种口味和质地的食物，能为您的菜肴增添奶油和咸味，沉浸在奶酪的世界中。',27.90,'product-images/cheese.jpg','乳制品','7'),(10,'鸡肉','鸡肉鲜嫩且富含蛋白质，是一种多用途的白肉，提供瘦肉且美味的日常餐饮选择。',8.99,'product-images/chicken.jpg','肉类','8'),(11,'牛肉','品尝牛肉的丰富口感，这是一种多汁的红肉，为您的最爱食谱带来丰盛的味道。',49.90,'product-images/beef.jpg','肉类','9'),(12,'三文鱼','享受三文鱼的美味，以丰富的omega-3脂肪酸而闻名，有助于心脏和大脑健康。',28.90,'product-images/salmon.jpg','鱼类','10'),(13,'苹果','享受苹果的脆爽和清新，可作为饭后水果和为食谱增添甜美风味。',12.90,'product-images/apples.jpg','水果','1'),(14,'橙子','体验橙子的刺激，这是一种富含维生素C的柑橘类水果，带来清爽的柑橘风味。',13.90,'product-images/oranges.jpg','水果','2'),(15,'葡萄','享受葡萄的甜美，这是一种多用途的水果，适合零食或添加到沙拉和甜点中。',14.40,'product-images/grapes.jpg','水果','15'),(16,'西红柿','西红柿用途广泛，颜色鲜艳，是一种基本食材，能为您的沙拉等增添酸味和咸味。',5.29,'product-images/tomatoes.jpg','蔬菜','16'),(17,'草莓','草莓甜美多汁，是一种令人愉悦的水果，为您的甜点和零食增添风味。',19.90,'product-images/strawberries.jpg','水果','17');
/*!40000 ALTER TABLE `Product` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Shipping`
--

DROP TABLE IF EXISTS `Shipping`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Shipping` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `UserId` int DEFAULT NULL,
  `Full_Name` varchar(255) DEFAULT NULL,
  `Street_Address` varchar(255) DEFAULT NULL,
  `City` varchar(255) DEFAULT NULL,
  `State_Province` varchar(255) DEFAULT NULL,
  `Postal_Code` varchar(255) DEFAULT NULL,
  `Country` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `UserId` (`UserId`),
  CONSTRAINT `Shipping_ibfk_1` FOREIGN KEY (`UserId`) REFERENCES `User` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=43 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Shipping`
--

LOCK TABLES `Shipping` WRITE;
/*!40000 ALTER TABLE `Shipping` DISABLE KEYS */;
INSERT INTO `Shipping` VALUES (10,17,'Teddy G','Langas','Nakuru','Mombasa','20200','Kenya'),(11,18,'James W','Kiamunyi','Molo','Rift-Valley','20100','Kenya'),(13,20,'John Kelly','Mangu','Kericho','Rift-Valley','011000','South Africa'),(14,21,'Motty Blue','Wall street','New York','Boston','120543','United States'),(31,16,'John Foe','Kiamunyi','Meru','Central','40320','Kenya'),(32,22,'Joe Kamau','Karen','Nairobi','Central','00100','Kenya'),(34,23,'Kate Mambo','Kiamunyi','Mombasa','Mombasa','00500','Kenya'),(40,24,'vincent','w23','shanghai','shanghai','200433','china'),(41,28,'bob ng','w45','zhuhai','guangzhou','223344','china'),(42,29,'lim xi xi','No. 2345','Seoul','Seoul','127899','South Korea');
/*!40000 ALTER TABLE `Shipping` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `User`
--

DROP TABLE IF EXISTS `User`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `User` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(255) NOT NULL,
  `Email` varchar(255) NOT NULL,
  `Password` varchar(255) NOT NULL,
  `Phone` varchar(20) NOT NULL,
  PRIMARY KEY (`Id`),
  UNIQUE KEY `unique_email` (`Email`)
) ENGINE=InnoDB AUTO_INCREMENT=30 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `User`
--

LOCK TABLES `User` WRITE;
/*!40000 ALTER TABLE `User` DISABLE KEYS */;
INSERT INTO `User` VALUES (16,'John Foe','johnfoe@gmail.com','$2b$12$6lafyk5ULE2xwv.FqyzyHuntN8VMwNRkae7mForvet9FgCz/p.0Aq','0790320320'),(17,'Teddy Gift','teddyg@you.com','$2b$12$AH3cEuTI0ru3Amkj3LIVJOp40QTycsjIfT9I9WqQsxsTrezUCiG1a','0790192324'),(18,'James W','wjames@you.com','$2b$12$7OIWlRTvdlnv6UEZ7Y888uwqADlhEHj6b9NOmAtDwkV2ZHt5nUly6','0722123123'),(19,'Gregory Remmie','remmiegreg@you.com','$2b$12$hZGNYxCVEaX7qH.TNt4GhuAgI5rKEDmHE6dFlyseEKU0g5v6GnoNy','0741123123'),(20,'Kelly John','johnkelly@you.com','$2b$12$HqVye1GyzqVucrGFUzeyDOGH.Wy.m8FCMCvbZDUnfzUXkqy4oMoPy','0790234234'),(21,'Motty Blue','mottyb@you.com','$2b$12$7YvOEYT0H2oF8VG9C1UzTeKO62OTWc2niFOczWQd89FoodvO/RCS6','0102030405'),(22,'Joe Kamau','joekamau@gmail.com','$2b$12$IMrW/4bFYS8Orff8MJA2g.AFHK4VAnzV90D7anpWR7rFimMT2ox.C','0790500500'),(23,'Kate Mambo','mambokate@you.com','$2b$12$xKRNgh//QHxoeVqlvEvdceUVjLCl9a4xjwGM7sIm3G91xGf2SwgBC','0790192324'),(24,'vincent','vngs2012186@gmail.com','$2b$12$7o5zns84Kjaa8E1jZ3XlQeHTK5eRat/Jn3SXP6w8Ww1qymL95wFTG','66649734'),(26,'admin','admin@frb.com','$2b$12$y2/1Pkt6zyp9istz/c1qHeCVPol8L7/t.7fJKOUJaiRdED/tEodR.','1234'),(27,'Wu','abc@123.com','$2b$12$3xldwNIx4QazPjPAyzbE/.9a6Gmb1RMwi4A0tDn7iXe2ImYdGLw5O','5678934'),(28,'bob','bob123@gmail.com','$2b$12$MUC7WwXiUrEA7xfKryZk1u0E/493IlyOldYLbKW3HHeK1WVvHGEZ.','123456'),(29,'Lim','zxc@123.com','$2b$12$McIZ21kQupqNazux4kVlteID1r79KPwrhlCxKDKUK0iKOnfcGQF8O','5467389');
/*!40000 ALTER TABLE `User` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2024-06-27 18:22:17
