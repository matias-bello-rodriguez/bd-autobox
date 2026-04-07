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
-- Table structure for table `inspeccion`
--

DROP TABLE IF EXISTS `inspeccion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `inspeccion` (
  `id` varchar(36) NOT NULL,
  `solicitanteId` varchar(255) DEFAULT NULL,
  `publicacionId` varchar(255) DEFAULT NULL,
  `horarioId` int DEFAULT NULL,
  `mecanicoId` varchar(255) DEFAULT NULL,
  `estado_insp` enum('Pendiente','Confirmada','En_sucursal','Finalizada','Rechazada','Postergada') NOT NULL DEFAULT 'Pendiente',
  `estado_pago` enum('Confirmado','Incompleto','Cancelado') DEFAULT NULL,
  `fechaProgramada` datetime DEFAULT NULL,
  `fechaCompletada` datetime DEFAULT NULL,
  `fechaCreacion` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `observacion` varchar(255) DEFAULT NULL,
  `valor` int DEFAULT NULL,
  `updatedAt` datetime(6) DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
  `answers` json DEFAULT NULL,
  `comments` json DEFAULT NULL,
  `cancellationReason` varchar(50) DEFAULT NULL,
  `rating` tinyint DEFAULT NULL,
  `pagada` tinyint(1) DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `FK_ef512394e2ae490dd0511f46c09` (`solicitanteId`),
  KEY `FK_09fbbb22dbb58a869b44ffb85dc` (`publicacionId`),
  KEY `FK_c5783cbb30c586c82ed27a6c15b` (`horarioId`),
  KEY `FK_c8329e107e653ed81159b99deb5` (`mecanicoId`),
  CONSTRAINT `FK_09fbbb22dbb58a869b44ffb85dc` FOREIGN KEY (`publicacionId`) REFERENCES `publicacion` (`id`),
  CONSTRAINT `FK_c5783cbb30c586c82ed27a6c15b` FOREIGN KEY (`horarioId`) REFERENCES `horario_sede` (`id`),
  CONSTRAINT `FK_c8329e107e653ed81159b99deb5` FOREIGN KEY (`mecanicoId`) REFERENCES `usuario` (`id`),
  CONSTRAINT `FK_ef512394e2ae490dd0511f46c09` FOREIGN KEY (`solicitanteId`) REFERENCES `usuario` (`id`),
  CONSTRAINT `inspeccion_chk_1` CHECK ((`rating` between 1 and 5))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inspeccion`
--

LOCK TABLES `inspeccion` WRITE;
/*!40000 ALTER TABLE `inspeccion` DISABLE KEYS */;
INSERT INTO `inspeccion` VALUES ('37d9afb6-a2b5-43e4-a80c-3ee8f64b2826','25166109-4740-474a-8d27-28602b7bd881','34a116d5-3724-4e68-94a1-ab1a8e6a106a',231,NULL,'Pendiente','Confirmado','2026-01-15 13:00:00',NULL,'2026-01-14 21:13:02.163067',NULL,40000,'2026-01-14 21:13:02.163067',NULL,NULL,NULL,NULL,0),('6867cc7f-0ce7-420f-9853-da165f9cf145',NULL,'b99902a4-09d6-4294-abcd-38efcf16853a',145,'15ff6bc8-a2a5-466c-b3ad-57dfd7c8c4c4','Finalizada','Confirmado','2026-01-12 12:00:00','2026-01-12 14:13:55','2026-01-12 12:49:50.024180',NULL,40000,'2026-01-13 15:28:45.000000','{\"1.1\": \"a\", \"1.2\": \"a\", \"1.3\": \"a\", \"1.4\": \"a\", \"1.5\": \"a\", \"1.6\": \"b\", \"1.7\": \"b\", \"1.8\": \"b\", \"1.9\": \"b\", \"2.1\": \"b\", \"2.2\": \"c\", \"2.3\": \"b\", \"2.4\": \"b\", \"2.5\": \"b\", \"2.7\": \"b\", \"2.8\": \"b\", \"2.9\": \"b\", \"3.1\": \"a\", \"3.2\": \"b\", \"3.3\": \"b\", \"3.4\": \"c\", \"3.5\": \"b\", \"3.6\": \"b\", \"3.7\": \"c\", \"3.8\": \"b\", \"3.9\": \"b\", \"4.1\": \"b\", \"4.2\": \"b\", \"4.3\": \"b\", \"4.4\": \"b\", \"4.5\": \"b\", \"4.6\": \"b\", \"4.7\": \"b\", \"1.10\": \"b\", \"1.11\": \"b\", \"2.10\": \"b\", \"2.11\": \"c\", \"2.12\": \"a\", \"3.10\": \"b\", \"3.11\": \"b\", \"3.12\": \"b\", \"3.13\": \"b\", \"3.14\": \"b\"}',NULL,NULL,NULL,1),('88312611-e10a-420c-8e8c-7b6329992bf4',NULL,'23d3b70a-2b21-4e34-b149-6d8deea94dd4',174,NULL,'Pendiente','Confirmado','2026-01-13 12:30:00',NULL,'2026-01-12 13:19:47.373993',NULL,40000,'2026-01-12 13:19:47.373993',NULL,NULL,NULL,NULL,0),('975b76c2-cf65-4a8a-8b64-53dbe98dffa2','25166109-4740-474a-8d27-28602b7bd881','d79fa02c-5a91-43cd-87ef-cfe93a223585',232,NULL,'Pendiente','Confirmado','2026-01-15 13:30:00',NULL,'2026-01-14 21:29:26.616753',NULL,40000,'2026-01-14 21:29:26.616753',NULL,NULL,NULL,NULL,0),('d2671991-d866-47a5-b21e-68f8b4e0d2e7','25166109-4740-474a-8d27-28602b7bd881','0f1292e7-7d21-42a0-b3a1-4e2f255ca944',230,NULL,'Pendiente','Confirmado','2026-01-15 12:30:00',NULL,'2026-01-14 21:39:06.966013',NULL,40000,'2026-01-14 21:39:06.966013',NULL,NULL,NULL,NULL,0);
/*!40000 ALTER TABLE `inspeccion` ENABLE KEYS */;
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