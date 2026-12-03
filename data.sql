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
INSERT INTO `admindata` VALUES (_binary '\«\"˝\Ô\Â|\Ò¥\ˆ\◊U#Æ˘','rama','velagalaramadevi14@gmail.com',_binary '$2b$12$UZtvLWj4W1L8h3mIjJv04O0vR.ZFED2sKP/HXFOvtnVgijJDQS5e2','abc colony',NULL,NULL,NULL,NULL,'active');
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
  `item_category` enum('home_appliences','fashion','toys','Electronics','sports','groceries') DEFAULT NULL,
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
INSERT INTO `items` VALUES (_binary '!∑M\Á\–\Ò¥\ˆ\◊U#Æ˘','JLab JBuds','Brand	JLab\r\nColour	Graphite\r\nEar Placement	Over Ear\r\nForm Factor	Over Ear\r\nImpedance	16 Ohms','About this item\r\nSMART ANC HEADPHONES: Smart Active Noise Cancellation adjusts to the environment and continually learns how to best cancel noises, offering the best audio experience. Activate the Smart Active Noise Cancelling to eliminate external distractions up to 25 dB or switch to Be Aware mode to remain connected to your environment\r\nIMMERSIVE LAB QUALITY SOUND: Active noise-cancelling headphones with exceptional sound quality via 40mm drivers, bringing depth and clarity to your music. Enjoy immersive sound with Spatial Audio, compatible with applications such as Dolby Atmos, Tempest 3D AudioTech and Windows Sonic\r\nLONG BATTERY LIFE & COMFORT: Over-ear headphones that let you enjoy up to 70+ Hours of Bluetooth 5.3 playtime. Turn ANC on and you\'ll get up to 40+ hours of playtime, so you can enjoy uninterrupted music sessions or calls. The 1‚Äù Cloud Foam ergonomically shaped cushions and adjustable hinges further customise your comfort for any travel, gym workout, or work commute\r\nBLUETOOTH MULTIPOINT & EASY CONNECTION: Seamlessly connect to and toggle between two devices simultaneously using Bluetooth Multipoint. Wireless Share Mode allows you to share audio wirelessly between two Lux foldable Bluetooth headphones. Effortless pairing with an Android device with Google Fast Pair. Plus locate your overhead noise cancelling headset with Google Find My Device\r\nCRYSTAL CLEAR CALLS: Furnished with cutting-edge noise-cancelling microphones, these wireless headphones ensure crystal clear and uninterrupted communication during calls, ensuring exceptional clarity and eliminating external disturbances for an impeccable conversation experience',1800.0000,1,'D1pD2n.jpg','Electronics',_binary '\«\"˝\Ô\Â|\Ò¥\ˆ\◊U#Æ˘'),(_binary '=\Ì≤\ˆ\Á\Œ\Ò¥\ˆ\◊U#Æ˘','SOLARA Cold Press Juicer for Home With Automatic Fruit Cutting, Masticating Juicer Machine (10% More Juice), All-in-One Cold-Press Juicers, Slow Juicer for Fruits & Vegetables, Black','Brand	SOLARA\r\nColour	Black\r\nSpecial Feature	Indicator Light, Pulp Control, Whole Fruit Processing\r\nProduct Dimensions	20D x 20W x 40H Centimeters\r\nMaterial	Plastic','About this item\r\nPowerful 150W Copper Motor (Low-Speed Juicing) : Experience quiet yet powerful performance with our robust AC copper motor. This cold press juicer for home operates at a low speed to extract maximum juice while preserving nutrients, enzymes, and freshness. Ideal as a slow juicer and vegetable juicer machine for home, it delivers results with minimal oxidation.\r\nEnhanced Juice Yield with Masticating Technology : SOLARA‚Äôs advanced slow juicer cold pressed system delivers up to 10% more juice than conventional juicers. As a high-efficiency juicer for home, it produces less waste, more nutrition, and richer flavor making it the perfect cold press juicer for home use.\r\nBuilt-In Safety with TOPSET Locking Mechanism : Your safety comes first with this slow juicer‚Äôs smart TOPSET locking mechanism. It operates only when properly assembled, ensuring safe, worry-free usage every time making it an excellent choice for families looking for a juicer for home or a reliable vegetable juicer machine for home.\r\nEasy Cleaning with Premium Stainless-Steel Strainer :Designed for hassle-free maintenance, this cold press juicer for home includes a high-quality stainless-steel strainer that resists fiber buildup. Whether you\'re juicing leafy greens or hard vegetables, this slow juicer cold pressed system ensures easy and hygienic cleanup perfect for regular home use.\r\nSlim & Portable Design :Compact and space-saving, this slow juicer is perfect for modern kitchens. Its sleek design fits easily on countertops without sacrificing performance. Whether you\'re new to juicing or upgrading your juicer for home, this vegetable juicer machine for home delivers professional results in a compact frame.',7980.0000,0,'S9xQ9r.jpg','home_appliences',_binary '\«\"˝\Ô\Â|\Ò¥\ˆ\◊U#Æ˘'),(_binary 'W\ÚÑM\Á\œ\Ò¥\ˆ\◊U#Æ˘','Toy Imagin','Compatible Mountings	Tripod\r\nSupported File Format	JPEG, MP4\r\nBrand	Toy Imagine\r\nMaximum Webcam Image Resolution	48 MP\r\nForm Factor	Kid-Friendly Digital Camera\r\nEffective Still Resolution	48 MP\r\nSpecial Feature	Inbuilt Games\r\nColour	Camera with Tripod (Dino)\r\nScreen Size	2 Inches\r\nItem Weight	249 Grams','About this item\r\nCool Dino Design for Kids: Fun and colorful dino-themed digital camera with a cool design that kids love. Soft cartoon-style look suitable for boys and girls\r\nAdjustable Photo Resolution up to 48MP & HD Video Recording: Kids can capture photos with selectable resolution from 1MP up to 48MP via camera settings and record fun HD videos using easy-to-use controls, encouraging creativity and storytelling\r\nInbuilt Games, Filters & Frames: Comes with fun built-in games plus creative photo filters and frames to keep kids entertained and inspired\r\nTFT Color Screen, Tripod Support & Accessories: Bright TFT color screen for easy viewing, tripod included for steady shots and hands-free recording, Type-C to Micro-USB charging cable, camera body with removable dino-design silicone case, lanyard, and user manual\r\nBirthday Gift for Kids (6‚Äì12 Years): A fun, educational digital toy camera with assorted colors, suitable as a birthday or special gift for kids aged 6 to 12 years\r\nUSB Rechargeable with 2-Inch Display: Easy USB rechargeable battery system eliminates the need for constant battery replacements, featuring a 2-inch screen for convenient photo and video preview\r\nMemory Capacity Support: Supports up to 32GB memory card capacity for storing thousands of photos and videos, allowing kids to capture and save their favorite moments',1499.0000,1,'R5sC9o.jpg','toys',_binary '\«\"˝\Ô\Â|\Ò¥\ˆ\◊U#Æ˘'),(_binary 'sÖ—µ\Á\–\Ò¥\ˆ\◊U#Æ˘','Boldfit Ru','Material typeSole EVA TPR / Upper - Mesh\r\nClosure typeLace-Up\r\nHeel typeFlat\r\nWater resistance levelNot Water Resistant\r\nSole materialEVA TPR\r\nStyleRunning Shoes\r\nCountry of OriginBangladesh','About this item\r\nBREATHABLE MESH UPPER & LIGHTWEIGHT DESIGN: Engineered with a premium breathable mesh outer layer, the Boldfit PaceX Shoes for Men Sports and training activities ensure maximum airflow to keep your feet cool and dry. This lightweight performance design offers all-day running comfort, making them the perfect casual shoes for men looking for an effortless stride.\r\nRESPONSIVE EVA TPR SOLE FOR ELITE GRIP: Built for ultimate stability on Indian roads and tracks, the hybrid EVA TPR sole combines the featherlight cushioning of an EVA midsole with the high-traction, non-slip grip of a Thermoplastic Rubber (TPR) outsole. These sports shoes for men provide reliable control whether you are sprinting outdoors or hitting the gym floor.\r\nHIGH ENERGY RETURN & SHOCK ABSORPTION: Take your daily workouts further with a responsive cushioned midsole designed for high energy return. These running shoes for boys and men offer exceptional shock absorption support, minimizing joint impact, reducing foot fatigue, and keeping you energized through long-distance road running or high-intensity training sessions.\r\nFLEXIBLE OUTSOLE FOR NATURAL AGILITY: Experience unhindered foot movement. The highly flexible outsole mimics the natural ergonomics of your feet, promoting smooth heel-to-toe transitions. Whether used as training shoes, marathon shoes, or everyday walking shoes, they adapt seamlessly to your active lifestyle.\r\nVERSATILE GYM, SPORTS & CASUAL WEAR: The Boldfit PaceX seamlessly bridges high-performance athletic functionality with sleek aesthetics. An excellent choice if you\'re searching for stylish sneakers for men, gym shoes for men, or versatile black running shoes that pair effortlessly with sportswear, jeans, and everyday casual outfits.',2499.0000,2,'V4aF0u.jpg','sports',_binary '\«\"˝\Ô\Â|\Ò¥\ˆ\◊U#Æ˘'),(_binary '°\˜/\ƒ\Á\“\Ò¥\ˆ\◊U#Æ˘','Pushp Whol','Brand	Pushp Brand\r\nVariety	jeera\r\nItem Form	Whole\r\nNet Quantity	1000.0 Grams\r\nNumber of Items	1','About this item\r\nüåø Premium Whole Cumin (Jeera) Seeds ‚Äì Carefully selected, sun-dried, and cleaned for bold aroma and taste in every seed.\r\nüçõ Ideal for Cooking, Tadka & Seasoning ‚Äì Perfect for dals, curries, sabzis, biryanis, chutneys, and spice blends.\r\n‚úÖ 100% Natural & Unadulterated ‚Äì No preservatives, no artificial colors ‚Äì just pure, high-oil content cumin.\r\nüßÇ Rich in Aroma & Essential Oils ‚Äì Enhances flavor with natural volatile oils that release when roasted or tempered.\r\nü©∫ Supports Digestion & Wellness ‚Äì Traditionally known to aid digestion, improve appetite, and support immunity.\r\nüì¶ 1kg Pouch (Pack of 1) ‚Äì Hygienically packed to preserve freshness and extend shelf life.',469.0000,4,'M0xB8m.jpg','groceries',_binary '\«\"˝\Ô\Â|\Ò¥\ˆ\◊U#Æ˘'),(_binary '\ÕG<W\Á\Œ\Ò¥\ˆ\◊U#Æ˘','GoSriKi Wo','Material compositionViscose Blend\r\nSleeve type3/4 Sleeve\r\nLengthCalf Length\r\nNeck styleV-Neck\r\nPatternFloral\r\nStyleAnarkali\r\nCountry of OriginIndia','About this item\r\nKurta and Bottom Fabric: Rayon Blend || Kurta Set Color :- Yellow\r\nStyle: Anarkali || Length: Calf Length || Sleeves: 3/4 Sleeves || Size Chart- Kurta-S-36 in, M-38 in , L-40 in , XL-42 in , XXL-44 in,Pant :- S-28 in, M-30 in , L-32 in, XL- 34 in , XXL- 36 in,For More Please refer to the size Chart below.\r\nThis set includes: 1 Kurta and 1 Pant with Dupatta || Work :- Printed || Neck Style:- V-Neck\r\nColour Declaration : There might be slight variation in the actual color of the product due to different screen resolutions.\r\nOcassion: Traditional wear, Casual Wear, party wear, evening wear,Please Click On Brand Name \"GoSriKi\" For More Products.',679.0000,2,'Z0eO1f.jpg','fashion',_binary '\«\"˝\Ô\Â|\Ò¥\ˆ\◊U#Æ˘');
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
  `itemcategory` enum('home_appliences','fashion','toys','Electronics','sports','groceries') DEFAULT NULL,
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
INSERT INTO `order_items` VALUES (1,1,_binary '!∑M\Á\–\Ò¥\ˆ\◊U#Æ˘','JLab JBuds',1800.00,5,9000.00,'Electronics','D1pD2n.jpg'),(2,1,_binary '=\Ì≤\ˆ\Á\Œ\Ò¥\ˆ\◊U#Æ˘','SOLARA Cold Press Juicer for Home With Automatic Fruit Cutting, Masticating Juicer Machine (10% More Juice), All-in-One Cold-Press Juicers, Slow Juicer for Fruits & Vegetables, Black',7980.00,1,7980.00,'home_appliences','S9xQ9r.jpg'),(3,2,_binary '\ÕG<W\Á\Œ\Ò¥\ˆ\◊U#Æ˘','GoSriKi Wo',679.00,1,679.00,'fashion','Z0eO1f.jpg');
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
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (1,'order_U6H3aRdcIdeA9I','pay_U6H3xIciZcer9Z',17869.0000,40,849.00,_binary 'Gë\“\È\È\\\Ò¥\ˆ\◊U#Æ˘',16980.0000,'paid','2026-11-30 11:09:10'),(2,'order_U75s74QUglxksm','pay_U75sodytDhIhmD',752.9500,40,33.95,_binary 'Gë\“\È\È\\\Ò¥\ˆ\◊U#Æ˘',679.0000,'paid','2026-12-02 12:51:57');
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
INSERT INTO `userdata` VALUES (_binary 'Gë\“\È\È\\\Ò¥\ˆ\◊U#Æ˘','rama','velagalaramadevi7@gmail.com','abc colony','9703692271',_binary '$2b$12$doaifndxlG7slo57rOPmi.cYaV2Yfdmw0lI2OTnz7wYxCpP/qhWZC','female',NULL,NULL,'active');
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

-- Dump completed on 2026-12-03 13:01:57
