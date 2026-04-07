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
-- Table structure for table `publicacion_usuario_like`
--

DROP TABLE IF EXISTS `publicacion_usuario_like`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `publicacion_usuario_like` (
  `usuarioId` varchar(36) NOT NULL,
  `publicacionId` varchar(36) NOT NULL,
  `fechaCreacion` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  PRIMARY KEY (`usuarioId`,`publicacionId`),
  KEY `IDX_like_usuario` (`usuarioId`),
  KEY `IDX_like_publicacion` (`publicacionId`),
  CONSTRAINT `FK_like_publicacion` FOREIGN KEY (`publicacionId`) REFERENCES `publicacion` (`id`) ON DELETE CASCADE,
  CONSTRAINT `FK_like_usuario` FOREIGN KEY (`usuarioId`) REFERENCES `usuario` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `publicacion_usuario_like`
--

LOCK TABLES `publicacion_usuario_like` WRITE;
/*!40000 ALTER TABLE `publicacion_usuario_like` DISABLE KEYS */;
INSERT INTO `publicacion_usuario_like` VALUES ('25166109-4740-474a-8d27-28602b7bd881','0f1292e7-7d21-42a0-b3a1-4e2f255ca944','2026-01-15 21:26:05.000000'),('25166109-4740-474a-8d27-28602b7bd881','d79fa02c-5a91-43cd-87ef-cfe93a223585','2026-01-15 21:21:21.000000'),('ebc5614d-e964-49b8-9fcb-25aa32a6db5c','b02685f4-8757-4841-91cb-328ac6ea509f','2026-01-13 15:39:49.000000');
/*!40000 ALTER TABLE `publicacion_usuario_like` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-01-31 11:42:46
SET FOREIGN_KEY_CHECKS = 1;