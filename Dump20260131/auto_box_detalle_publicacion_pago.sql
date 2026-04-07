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
-- Table structure for table `detalle_publicacion_pago`
--

DROP TABLE IF EXISTS `detalle_publicacion_pago`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `detalle_publicacion_pago` (
  `id` varchar(36) NOT NULL,
  `publicacionId` varchar(255) DEFAULT NULL,
  `pagoId` varchar(255) DEFAULT NULL,
  `monto` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FK_cd6c5b329d86805745062d3bd39` (`publicacionId`),
  KEY `FK_3dd30bde7605b0ff55716ae3f31` (`pagoId`),
  CONSTRAINT `FK_3dd30bde7605b0ff55716ae3f31` FOREIGN KEY (`pagoId`) REFERENCES `pago` (`id`),
  CONSTRAINT `FK_cd6c5b329d86805745062d3bd39` FOREIGN KEY (`publicacionId`) REFERENCES `publicacion` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detalle_publicacion_pago`
--

LOCK TABLES `detalle_publicacion_pago` WRITE;
/*!40000 ALTER TABLE `detalle_publicacion_pago` DISABLE KEYS */;
INSERT INTO `detalle_publicacion_pago` VALUES ('1de060f9-814c-4e61-839d-d4724d24b307','b3dbb734-27ba-4eb0-b9cb-2c42247420e6','eb54f230-e9a3-4443-aaa6-7d7bb4da72d8',20000),('3c711c21-9306-448a-a473-d9bb97bee0cb','23d3b70a-2b21-4e34-b149-6d8deea94dd4','3f2fa084-8037-486c-819e-b453d2738f39',20000),('c494ff76-9d27-47e4-b9b2-aea8a0f690f5','b02685f4-8757-4841-91cb-328ac6ea509f','a504eea1-93eb-4df0-89e4-675f6bfd0376',20000),('e519369a-8f23-4fde-a978-66121b738670','72e09a9a-2213-45dd-a6c7-d29cf7bd3ab4','3abd5ba3-7872-4f29-99ba-2ecc92154800',20000),('e6522bf3-14b5-46c4-a6ab-bd66840be99f','b99902a4-09d6-4294-abcd-38efcf16853a','791b5d68-4bf7-40af-8ade-042c268b48a7',20000);
/*!40000 ALTER TABLE `detalle_publicacion_pago` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-01-31 11:42:45
SET FOREIGN_KEY_CHECKS = 1;