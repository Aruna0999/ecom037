-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: ecom037
-- ------------------------------------------------------
-- Server version	8.0.46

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
-- Table structure for table `admindata`
--

DROP TABLE IF EXISTS `admindata`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admindata` (
  `adminid` binary(16) NOT NULL,
  `admin_username` varchar(50) NOT NULL,
  `admin_useremail` varchar(50) NOT NULL,
  `admin_userpassword` varbinary(255) NOT NULL,
  `admin_useraddress` tinytext NOT NULL,
  `admin_profile_image` varchar(20) DEFAULT NULL,
  `admin_phone_no` varchar(12) DEFAULT NULL,
  `otp` char(6) DEFAULT NULL,
  `otp_expiry_time` datetime DEFAULT NULL,
  `account_status` enum('active','inactive') DEFAULT NULL,
  PRIMARY KEY (`adminid`),
  UNIQUE KEY `admin_useremail` (`admin_useremail`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admindata`
--

LOCK TABLES `admindata` WRITE;
/*!40000 ALTER TABLE `admindata` DISABLE KEYS */;
INSERT INTO `admindata` VALUES (_binary '—LP\å~\ñ³\\—˜™:f','Aruna','aruna319355@gmail.com',_binary '$2b$12$.0UZtb6Xl65I6mY91b9u7.11PcS5bAijA5ihNfsb5L0dF1InnWqia','abc colony',NULL,NULL,NULL,NULL,'active');
/*!40000 ALTER TABLE `admindata` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cart`
--

DROP TABLE IF EXISTS `cart`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cart` (
  `cart_id` binary(16) NOT NULL,
  `itemid` binary(16) DEFAULT NULL,
  `userid` binary(16) DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  PRIMARY KEY (`cart_id`),
  KEY `itemid` (`itemid`),
  KEY `userid` (`userid`),
  CONSTRAINT `cart_ibfk_1` FOREIGN KEY (`itemid`) REFERENCES `items` (`itemid`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `cart_ibfk_2` FOREIGN KEY (`userid`) REFERENCES `userdata` (`userid`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cart`
--

LOCK TABLES `cart` WRITE;
/*!40000 ALTER TABLE `cart` DISABLE KEYS */;
/*!40000 ALTER TABLE `cart` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `items`
--

DROP TABLE IF EXISTS `items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `items` (
  `itemid` binary(16) NOT NULL,
  `itemname` varchar(255) NOT NULL,
  `item_description` longtext,
  `item_about` longtext,
  `item_price` decimal(20,4) NOT NULL,
  `item_stock` int unsigned DEFAULT '1',
  `item_imagename` varchar(20) NOT NULL,
  `item_category` enum('home_appliences','fashion','toys','Electronics','sports') DEFAULT NULL,
  `added_by` binary(16) NOT NULL,
  PRIMARY KEY (`itemid`),
  UNIQUE KEY `item_imagename` (`item_imagename`),
  KEY `added_by` (`added_by`),
  CONSTRAINT `items_ibfk_1` FOREIGN KEY (`added_by`) REFERENCES `admindata` (`adminid`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `items`
--

LOCK TABLES `items` WRITE;
/*!40000 ALTER TABLE `items` DISABLE KEYS */;
INSERT INTO `items` VALUES (_binary ':Þ¶\ç\Î\ñ³\\—˜™:f','Matrix Bla','Top highlights\r\nCase diameter42 Millimetres\r\nBand colourSilver\r\nBand material typeStainless Steel\r\nWarranty typeManufacturer\r\nWatch movement typeQuartz\r\nItem weight0.12 Kilograms\r\nCountry of OriginIndia','About this item\r\nStone-Studded Shining Dial with Day & Date Feature: The dial boasts a shimmering finish enhanced with finely placed stones, offering a luxurious and eye-catching appeal. It also features a functional Day & Date display, adding practical value to its elegant design â€” ideal for those who seek both style and utility.\r\nPremium Stainless Steel Shining Strap: Designed with a high-polish stainless steel strap, this watch ensures a sleek and durable fit that complements formal and festive wear. Its shine-coated surface adds a touch of glamour, making it a standout accessory for every occasion.\r\nReliable Japanese Quartz Movement: Powered by Japanese Quartz machinery, the watch delivers precise timekeeping and low maintenance. Ideal for users who prefer accuracy, consistency, and trusted performance in their everyday watch.\r\nDurable Stainless Steel Case & 1-Year Warranty: Encased in a sturdy stainless steel case that offers protection from daily wear and tear, while the product is covered under a 1-year manufacturer warranty against any manufacturing defects, giving you complete peace of mind.\r\nPerfect Valentineâ€™s Day Gift for Him â€“ An ideal Valentine gift watch for boyfriend, husband or fiancÃ©; a romantic Valentineâ€™s Day present that expresses love, care and commitment, making it a meaningful gift for Valentine, anniversary or special romantic occasion heâ€™ll cherish and wear every day',1000.0000,4,'H1mT0k.png','fashion',_binary '—LP\å~\ñ³\\—˜™:f'),(_binary '¯o\Ë\ç\Í\ñ³\\—˜™:f','headphones','Colour: Black\r\nBrand	Sony\r\nColour	Black\r\nEar Placement	On Ear\r\nForm Factor	On Ear\r\nNoise Control	Passive Noise Cancellation','About this item\r\nINTRODUCING SONY WH-CH530 WIRELESS BLUETOOTH HEADPHONES: Enjoy rich, balanced sound with DSEE audio upscaling, up to 55-hour battery life, lightweight comfort, AI-powered clear calls, and personalised listening with the Sony | Sound Connect app\r\nHIGH-QUALITY SOUND, TAILORED TO YOU: DSEE upscales compressed music, personalise your sound with the 10-band EQ, and experience immersive listening with 360 Reality Audio Certified\r\nLISTEN IN COMFORT, AND STYLE: The light 150g wireless headphones feature soft ear pads for lasting comfort and are available in a range of colours â€“ perfect for commuting, work, study, travel, and everyday listening\r\nPOWER FOR DAYS: 55 hours of battery life, with up to 90 minutes of playback from just a 3-minute quick charge ensure uninterrupted listening, wherever your day takes you\r\nAI-POWERED CLEAR CALLS, AUTOMATIC CONNECTION: AI noise reduction technology keeps conversations clear, and with Multipoint Connection, seamlessly switch between two devices for meetings and catch-ups\r\nYOU\'RE IN CONTROL: Use convenient on-ear buttons or the Sony | Sony Connect app where you can set volume limits with Safe Listening, connect quickly with Swift Pair and Fast Pair, enjoy Auracast support, and more\r\nIN THE BOX: Sony WH-CH530 Wireless Headphones, user guide, and documents (USB Type-C charging cable not included)\r\nRICH SOUND WITH DSEE: Enjoy rich, balanced sound across music, podcasts, videos, and more. DSEE helps restore high-frequency detail lost during compression, bringing more clarity and fullness to streamed and downloaded music for a listening experience that feels closer to the original recording.\r\nCHOOSE FROM SIX COLORS: Black, White, Pink, Cobalt, Coral, and Mint â€” to match your look.\r\nLISTENING LEVELS YOU CONTROL: Maximum volume control lets you choose from five listening levels in the Sony | Sound Connect app, giving you more flexibility to match different listening needs and environments. Itâ€™s an easy way to manage volume during longer listening sessions while keeping sound convenient and personal.',999.0000,4,'Y6mL3u.jpg','Electronics',_binary '—LP\å~\ñ³\\—˜™:f'),(_binary '\è2¶ý\ç\Ð\ñ³\\—˜™:f','shoes','Top highlights\r\nMaterial typeMesh\r\nClosure typeLace-Up\r\nHeel typeFlat\r\nWater resistance levelNot Water Resistant\r\nSole materialEthylene Vinyl Acetate\r\nStyleRunning\r\nCountry of OriginIndia','Lightweight & Breathable : Exclusive design and durable materials every step feels light and breezy. Breathable, free-moving fabrics which adjust according to your foot and creates an astoundingly easy-going experience.\r\nNon Slip & Shockproof : Great engineering strikes a balance in style, made in the potent design and latest fashion trends. Made for long-term wear, with extra emphasis on providing cushion to the feet, removing heel strain.\r\nComfort Sole & Flexible Walk : The outsoles are made by an air cushion, doubling the effect of shock absorption. Besides, these shoes perform excellent in durability and are also slip resistant. It provides push cushioning comfort for foot pain relief and helps relieve pressure while conforming to your every step',2000.0000,5,'Z9qO9i.jpg','sports',_binary '—LP\å~\ñ³\\—˜™:f'),(_binary 'þÃŒb\ç\Ó\ñ³\\—˜™:f','handbag','Closure typeZipper\r\nOuter materialFaux Leather\r\nStyleFella Satchel\r\nCare instructionsWipe clean with a damp cloth for faux leather parts. Machine washable in cold water for polyester parts. Avoid ironing.\r\nOccasion typeAll Season\r\nNumber of pockets1\r\nCountry of OriginIndia','About this item\r\n\r\nWith this gorgeous bag by Lavie, complete your ensemble. Your belongings can be arranged in an orderly manner thanks to the design and divisions.\r\nThis handbag\'s well-stitched inside lining makes it easy to reach and store, and it is made of soft, premium monogram printed material.\r\nWith its top zipper and three internal compartment with inside pockets, our Fella 3c dome provides plenty of space to hold all of your necessities.\r\nIt Also Features a top handle with an adjustable and detachable sling strap for your comfort\r\nAll of your necessities for your upcoming excursion will fit within this stylish and useful dome by Lavie.',900.0000,5,'C2yX6i.jpg','fashion',_binary '—LP\å~\ñ³\\—˜™:f');
/*!40000 ALTER TABLE `items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_items`
--

DROP TABLE IF EXISTS `order_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_items` (
  `order_details_id` int NOT NULL AUTO_INCREMENT,
  `orderid` int unsigned DEFAULT NULL,
  `itemid` binary(16) DEFAULT NULL,
  `itemname` longtext,
  `itemprice` decimal(10,2) DEFAULT NULL,
  `itemquantity` int DEFAULT NULL,
  `total` decimal(10,2) DEFAULT NULL,
  `itemcategory` enum('home_appliences','fashion','toys','Electronics','sports','grocery') DEFAULT NULL,
  `itemimage` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`order_details_id`),
  KEY `orderid` (`orderid`),
  KEY `itemid` (`itemid`),
  CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`orderid`) REFERENCES `orders` (`orderid`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`itemid`) REFERENCES `items` (`itemid`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_items`
--

LOCK TABLES `order_items` WRITE;
/*!40000 ALTER TABLE `order_items` DISABLE KEYS */;
INSERT INTO `order_items` VALUES (1,2,_binary 'þÃŒb\ç\Ó\ñ³\\—˜™:f','handbag',900.00,1,900.00,'fashion','C2yX6i.jpg'),(2,2,_binary ':Þ¶\ç\Î\ñ³\\—˜™:f','Matrix Bla',1000.00,2,2000.00,'fashion','H1mT0k.png'),(3,3,_binary '¯o\Ë\ç\Í\ñ³\\—˜™:f','headphones',999.00,1,999.00,'Electronics','Y6mL3u.jpg');
/*!40000 ALTER TABLE `order_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `orderid` int unsigned NOT NULL AUTO_INCREMENT,
  `razorpay_ordid` varchar(255) DEFAULT NULL,
  `razorpay_paymentid` varchar(255) DEFAULT NULL,
  `grand_total` decimal(20,4) DEFAULT NULL,
  `delivery` int DEFAULT NULL,
  `tax` decimal(10,2) DEFAULT NULL,
  `userid` binary(16) DEFAULT NULL,
  `sub_total` decimal(20,4) DEFAULT NULL,
  `status` varchar(10) DEFAULT 'paid',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`orderid`),
  KEY `userid` (`userid`),
  CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`userid`) REFERENCES `userdata` (`userid`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (2,'order_U756HxmKgxJ09g','pay_U756TiZO0iKvhy',3085.0000,40,145.00,_binary '0;ûÀ\éb\ñº¿—˜™:f',2900.0000,'paid','2026-12-02 12:06:12'),(3,'order_U75mYomm80GZY1','pay_U75mjl90VXMbNy',1088.9500,40,49.95,_binary '0;ûÀ\éb\ñº¿—˜™:f',999.0000,'paid','2026-12-02 12:46:13');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `userdata`
--

DROP TABLE IF EXISTS `userdata`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `userdata` (
  `userid` binary(16) NOT NULL,
  `username` varchar(50) NOT NULL,
  `useremail` varchar(50) NOT NULL,
  `useraddress` varchar(70) NOT NULL,
  `userphone` varchar(20) DEFAULT NULL,
  `userpassword` varbinary(255) NOT NULL,
  `usergender` enum('male','female','other') DEFAULT NULL,
  `otp` char(6) DEFAULT NULL,
  `otp_expiry_time` datetime DEFAULT NULL,
  `account_status` enum('active','inactive') DEFAULT NULL,
  PRIMARY KEY (`userid`),
  UNIQUE KEY `useremail` (`useremail`),
  UNIQUE KEY `userphone` (`userphone`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `userdata`
--

LOCK TABLES `userdata` WRITE;
/*!40000 ALTER TABLE `userdata` DISABLE KEYS */;
INSERT INTO `userdata` VALUES (_binary '0;ûÀ\éb\ñº¿—˜™:f','Aruna jyothi','aruna319355@gmail.com','abc colony','91 7207642566',_binary '$2b$12$lb.w4moyUi.cjMCuTcXUhurgd/ozWbup1VwmW1G0LRSRDBFe98NKG','female',NULL,NULL,'active');
/*!40000 ALTER TABLE `userdata` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-03 13:02:05
