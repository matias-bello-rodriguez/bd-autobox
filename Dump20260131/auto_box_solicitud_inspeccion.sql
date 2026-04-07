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
-- Table structure for table `solicitud_inspeccion`
--

DROP TABLE IF EXISTS `solicitud_inspeccion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `solicitud_inspeccion` (
  `id` varchar(36) NOT NULL,
  `mecanicoId` varchar(36) NOT NULL,
  `publicacionId` varchar(36) DEFAULT NULL,
  `vehiculoId` varchar(36) DEFAULT NULL,
  `inspeccionId` varchar(36) DEFAULT NULL,
  `estado` enum('pendiente','aceptada','rechazada') DEFAULT 'pendiente',
  `fechaSolicitud` datetime DEFAULT CURRENT_TIMESTAMP,
  `fechaRespuesta` datetime DEFAULT NULL,
  `fechaProgramada` datetime DEFAULT NULL,
  `mensaje` varchar(500) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `mecanicoId` (`mecanicoId`),
  KEY `publicacionId` (`publicacionId`),
  KEY `vehiculoId` (`vehiculoId`),
  KEY `inspeccionId` (`inspeccionId`),
  CONSTRAINT `solicitud_inspeccion_ibfk_1` FOREIGN KEY (`mecanicoId`) REFERENCES `usuario` (`id`),
  CONSTRAINT `solicitud_inspeccion_ibfk_2` FOREIGN KEY (`publicacionId`) REFERENCES `publicacion` (`id`),
  CONSTRAINT `solicitud_inspeccion_ibfk_3` FOREIGN KEY (`vehiculoId`) REFERENCES `vehiculo` (`id`),
  CONSTRAINT `solicitud_inspeccion_ibfk_4` FOREIGN KEY (`inspeccionId`) REFERENCES `inspeccion` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `solicitud_inspeccion`
--

LOCK TABLES `solicitud_inspeccion` WRITE;
/*!40000 ALTER TABLE `solicitud_inspeccion` DISABLE KEYS */;
INSERT INTO `solicitud_inspeccion` VALUES ('2e8cb0fe-b93e-4c83-ac30-715e17c55bce','15ff6bc8-a2a5-466c-b3ad-57dfd7c8c4c4','8509fcba-c162-4a1a-83e4-0c910cf6f042',NULL,'5468df53-f8d9-4bad-847b-c685786be4e4','aceptada','2025-12-24 07:12:59','2025-12-24 07:13:15',NULL,NULL),('4efcb527-ff98-42fc-98b9-40a560d8998d','15ff6bc8-a2a5-466c-b3ad-57dfd7c8c4c4','8509fcba-c162-4a1a-83e4-0c910cf6f042',NULL,'02c65134-d74d-47de-812f-03801a538259','aceptada','2025-12-24 07:22:33','2025-12-24 07:23:09',NULL,NULL),('5d038cd9-5399-489a-98b8-d1fbefe85292','15ff6bc8-a2a5-466c-b3ad-57dfd7c8c4c4','8263d011-000f-4952-b858-9e6bd1352f12',NULL,'244f005c-00b4-40a1-9523-49d4ca89c881','aceptada','2025-12-24 03:54:10','2025-12-24 03:54:26',NULL,NULL),('6657bf0e-bb81-4d3f-a3e3-950c0ab32ab2','15ff6bc8-a2a5-466c-b3ad-57dfd7c8c4c4','febfc2d3-af7b-4b21-b287-636637f081ff',NULL,'2d96c53c-f0b2-4523-b1cb-eb0a50d81c58','aceptada','2025-12-24 02:23:48','2025-12-24 02:23:59',NULL,NULL),('87f69071-ac18-4ddf-b042-a72ff2f992c4','15ff6bc8-a2a5-466c-b3ad-57dfd7c8c4c4','6fa41b60-620e-4ce7-b0c3-5cc60b48d314',NULL,'07f381ca-9456-4bac-bb1b-d5056a77b2d4','aceptada','2025-12-24 03:12:45','2025-12-24 03:12:56',NULL,NULL),('8e2dcdd0-68b4-4481-955b-dfaa53bd28a6','15ff6bc8-a2a5-466c-b3ad-57dfd7c8c4c4','f3252512-a3fd-4cb6-99f4-4ffe43e885c6',NULL,'22170a3d-2bb5-4283-90c8-eb06e99dac20','rechazada','2025-12-24 02:11:06','2025-12-24 02:23:33',NULL,NULL),('9fdf7a80-0a55-4758-ab3d-e284dbb427b0','15ff6bc8-a2a5-466c-b3ad-57dfd7c8c4c4','86b69093-ac7e-4d15-9070-486395e1aed9',NULL,'5eaf71e2-7577-4e10-bc3f-c6d3fad6c88e','aceptada','2025-12-24 04:52:30','2025-12-24 04:52:48',NULL,NULL),('a9c04bde-8e6f-41f1-8877-697d33c4e74c','15ff6bc8-a2a5-466c-b3ad-57dfd7c8c4c4','b99902a4-09d6-4294-abcd-38efcf16853a',NULL,'6867cc7f-0ce7-420f-9853-da165f9cf145','aceptada','2026-01-12 14:05:43','2026-01-12 14:09:48',NULL,NULL),('c2bb12c5-59c2-4040-9c0d-b9754c31177e','15ff6bc8-a2a5-466c-b3ad-57dfd7c8c4c4','29f64d89-3883-4672-9f9a-ec9658e41025',NULL,'1293fca5-e5c8-4184-bee1-d5a55340a57b','rechazada','2025-12-24 03:27:53','2025-12-24 03:28:10',NULL,NULL),('cdef916d-1319-48ca-bab3-1e5280ca2c35','15ff6bc8-a2a5-466c-b3ad-57dfd7c8c4c4','8509fcba-c162-4a1a-83e4-0c910cf6f042',NULL,'02c65134-d74d-47de-812f-03801a538259','pendiente','2025-12-24 07:22:26',NULL,NULL,NULL),('f1757063-cf4d-4cdc-a060-d72b5e4a12ea','15ff6bc8-a2a5-466c-b3ad-57dfd7c8c4c4','f3252512-a3fd-4cb6-99f4-4ffe43e885c6',NULL,'22170a3d-2bb5-4283-90c8-eb06e99dac20','rechazada','2025-12-24 02:40:22','2025-12-24 02:40:51',NULL,NULL),('f4b73e69-f71f-4805-bf13-38f90b4b2b85','15ff6bc8-a2a5-466c-b3ad-57dfd7c8c4c4','29f64d89-3883-4672-9f9a-ec9658e41025',NULL,'1293fca5-e5c8-4184-bee1-d5a55340a57b','aceptada','2025-12-24 03:28:39','2025-12-24 03:28:52',NULL,NULL);
/*!40000 ALTER TABLE `solicitud_inspeccion` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-01-31 11:42:43
SET FOREIGN_KEY_CHECKS = 1;