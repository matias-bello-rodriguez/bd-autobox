SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;
-- MySQL dump 10.13  Distrib 8.0.44, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: auto_box
-- ------------------------------------------------------
-- Server version	8.0.44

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
-- Table structure for table `publicacion_fotos`
--

DROP TABLE IF EXISTS `publicacion_fotos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `publicacion_fotos` (
  `id` int NOT NULL AUTO_INCREMENT,
  `publicacionId` varchar(255) DEFAULT NULL,
  `url` varchar(255) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FK_fdf935f2b458e5fb03f63f3ca64` (`publicacionId`),
  CONSTRAINT `FK_fdf935f2b458e5fb03f63f3ca64` FOREIGN KEY (`publicacionId`) REFERENCES `publicacion` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `publicacion_fotos`
--

LOCK TABLES `publicacion_fotos` WRITE;
/*!40000 ALTER TABLE `publicacion_fotos` DISABLE KEYS */;
INSERT INTO `publicacion_fotos` VALUES (1,'b99902a4-09d6-4294-abcd-38efcf16853a','https://autoboxmobile.s3.sa-east-1.amazonaws.com/vehicles/1768232982_camera_1768232970891.jpg'),(2,'b3dbb734-27ba-4eb0-b9cb-2c42247420e6','file:///var/mobile/Containers/Data/Application/6754364D-57A2-4B88-B403-00041FDFE6EB/Library/Caches/ExponentExperienceData/@anonymous/autobox-ce1d4c38-2013-40f3-b2c5-f0ad5762917b/ImagePicker/E31A008E-9623-4B8B-8541-3E8288D8AA81.jpg'),(3,'23d3b70a-2b21-4e34-b149-6d8deea94dd4','https://autoboxmobile.s3.sa-east-1.amazonaws.com/vehicles/1768234779_camera_1768234770868.jpg'),(4,'72e09a9a-2213-45dd-a6c7-d29cf7bd3ab4','file:///data/user/0/host.exp.exponent/cache/ImagePicker/e64d9763-3b13-4274-b7a7-04f29027d46f.jpeg'),(5,'b02685f4-8757-4841-91cb-328ac6ea509f','file:///var/mobile/Containers/Data/Application/6754364D-57A2-4B88-B403-00041FDFE6EB/Library/Caches/ExponentExperienceData/@anonymous/autobox-ce1d4c38-2013-40f3-b2c5-f0ad5762917b/ImagePicker/1C658FB8-7DA7-4F38-B5FC-7542514FD914.jpg'),(6,'2d63099e-512b-4cd2-a864-b5ebef79d66a','https://autoboxmobile.s3.sa-east-1.amazonaws.com/vehicles/1768420119_camera_1768420111465.jpg'),(7,'3edaa16d-d4a7-41e5-833b-f5efec2f1df8','file:///var/mobile/Containers/Data/Application/6754364D-57A2-4B88-B403-00041FDFE6EB/Library/Caches/ExponentExperienceData/@anonymous/autobox-ce1d4c38-2013-40f3-b2c5-f0ad5762917b/ImagePicker/EB9077D3-A1E1-43AE-9E9E-95B4B0E73FF3.jpg'),(8,'6356a2d1-5a4a-480d-923e-de06f9d6d021','https://autoboxmobile.s3.sa-east-1.amazonaws.com/vehicles/1768420432_camera_1768420425312.jpg'),(9,'3c5764d6-61f7-408c-af4b-0d330d45b1ad','file:///var/mobile/Containers/Data/Application/6754364D-57A2-4B88-B403-00041FDFE6EB/Library/Caches/ExponentExperienceData/@anonymous/autobox-ce1d4c38-2013-40f3-b2c5-f0ad5762917b/ImagePicker/A2498AF5-2CEA-4DD2-AEF8-93A026D5AFE5.jpg'),(10,'b0467b23-b181-4546-ac35-05e38ebe5026','https://autoboxmobile.s3.sa-east-1.amazonaws.com/vehicles/1768421825_camera_1768421809688.jpg'),(11,'020158f6-1524-46aa-a36b-a591708d7b0d','https://autoboxmobile.s3.sa-east-1.amazonaws.com/vehicles/1768422730_camera_1768422719994.jpg'),(12,'1a946947-aa16-43a1-a566-82e2c5f1a81f','https://autoboxmobile.s3.sa-east-1.amazonaws.com/vehicles/1768423070_camera_1768423061291.jpg'),(13,'cb677f8f-724a-44c2-a208-c876f67994fc','file:///var/mobile/Containers/Data/Application/6754364D-57A2-4B88-B403-00041FDFE6EB/Library/Caches/ExponentExperienceData/@anonymous/autobox-ce1d4c38-2013-40f3-b2c5-f0ad5762917b/ImagePicker/699EFBB6-9CE7-469B-BA87-8A4BCB6651D3.jpg'),(14,'2dbc5e59-c849-4a23-b011-46404c69e4a1','https://autoboxmobile.s3.sa-east-1.amazonaws.com/vehicles/1768423938_camera_1768423930564.jpg'),(15,'419a8285-6e04-4f84-874d-ab4ae219e176','https://autoboxmobile.s3.sa-east-1.amazonaws.com/vehicles/1768435487_camera_1768435472381.jpg'),(16,'34a116d5-3724-4e68-94a1-ab1a8e6a106a','https://autoboxmobile.s3.sa-east-1.amazonaws.com/vehicles/1768435806_camera_1768435781118.jpg'),(17,'d79fa02c-5a91-43cd-87ef-cfe93a223585','https://autoboxmobile.s3.sa-east-1.amazonaws.com/vehicles/1768436851_camera_1768436840843.jpg'),(18,'0f1292e7-7d21-42a0-b3a1-4e2f255ca944','https://autoboxmobile.s3.sa-east-1.amazonaws.com/vehicles/1768437494_camera_1768437482276.jpg'),(19,'e39e1b63-5417-4af1-930d-e8ea4922af33','file:///var/mobile/Containers/Data/Application/6754364D-57A2-4B88-B403-00041FDFE6EB/Library/Caches/ExponentExperienceData/@anonymous/autobox-ce1d4c38-2013-40f3-b2c5-f0ad5762917b/ImagePicker/F3E7916E-EB26-4F15-A02A-361F27336C40.jpg');
/*!40000 ALTER TABLE `publicacion_fotos` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-01-31 11:42:42
SET FOREIGN_KEY_CHECKS = 1;