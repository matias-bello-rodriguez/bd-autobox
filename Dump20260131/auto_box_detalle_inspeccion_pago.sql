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
-- Table structure for table `detalle_inspeccion_pago`
--

DROP TABLE IF EXISTS `detalle_inspeccion_pago`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `detalle_inspeccion_pago` (
  `id` varchar(36) NOT NULL,
  `inspeccionId` varchar(255) DEFAULT NULL,
  `pagoId` varchar(255) DEFAULT NULL,
  `monto` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FK_26e7fda47488d19be58397477e5` (`inspeccionId`),
  KEY `FK_736f23a19f77de41e25d825722f` (`pagoId`),
  CONSTRAINT `FK_26e7fda47488d19be58397477e5` FOREIGN KEY (`inspeccionId`) REFERENCES `inspeccion` (`id`),
  CONSTRAINT `FK_736f23a19f77de41e25d825722f` FOREIGN KEY (`pagoId`) REFERENCES `pago` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detalle_inspeccion_pago`
--

LOCK TABLES `detalle_inspeccion_pago` WRITE;
/*!40000 ALTER TABLE `detalle_inspeccion_pago` DISABLE KEYS */;
INSERT INTO `detalle_inspeccion_pago` VALUES ('9718ab6a-687d-44d9-ab2b-2ca0d8d2afec','975b76c2-cf65-4a8a-8b64-53dbe98dffa2','58bfc778-8038-4134-9979-445a0a7d4782',40000),('9bdf8089-8484-40f1-864f-798bce66f303','88312611-e10a-420c-8e8c-7b6329992bf4','3f2fa084-8037-486c-819e-b453d2738f39',40000),('bd2929cf-228d-4d22-b804-ac51084a1037','6867cc7f-0ce7-420f-9853-da165f9cf145','791b5d68-4bf7-40af-8ade-042c268b48a7',40000),('d996db1e-72c7-4f1d-b8fd-50e1f176e15a','37d9afb6-a2b5-43e4-a80c-3ee8f64b2826','17129308-03c2-47cb-a45b-0ddf6c32f9ba',40000),('fcf66951-ec38-435f-bfb7-51f5c4fa4549','d2671991-d866-47a5-b21e-68f8b4e0d2e7','d006b12f-8a56-4056-89e6-2fd8b437a6e3',40000);
/*!40000 ALTER TABLE `detalle_inspeccion_pago` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-01-31 11:42:44

SET FOREIGN_KEY_CHECKS = 1;