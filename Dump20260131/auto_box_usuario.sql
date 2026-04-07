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
-- Table structure for table `usuario`
--

DROP TABLE IF EXISTS `usuario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuario` (
  `id` varchar(36) NOT NULL,
  `rut` varchar(20) DEFAULT NULL,
  `primerNombre` varchar(50) DEFAULT NULL,
  `segundoNombre` varchar(50) DEFAULT NULL,
  `primerApellido` varchar(50) DEFAULT NULL,
  `segundoApellido` varchar(50) DEFAULT NULL,
  `email` varchar(100) NOT NULL,
  `rol` enum('Usuario','Mecánico','Administrador') NOT NULL DEFAULT 'Usuario',
  `fechaCreacion` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `fechaNacimiento` date DEFAULT NULL,
  `saldo` int NOT NULL DEFAULT '0',
  `foto_url` varchar(255) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `pushToken` varchar(255) DEFAULT NULL,
  `activo` tinyint(1) DEFAULT '1',
  `reset_token` varchar(255) DEFAULT NULL,
  `reset_token_expires` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `IDX_2863682842e688ca198eb25c12` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuario`
--

LOCK TABLES `usuario` WRITE;
/*!40000 ALTER TABLE `usuario` DISABLE KEYS */;
INSERT INTO `usuario` VALUES ('15ff6bc8-a2a5-466c-b3ad-57dfd7c8c4c4','20.489.786-7','Matias',NULL,'Bello',NULL,'matias@gmail.com','Mecánico','2025-12-20 12:06:30.416506',NULL,0,NULL,'$2b$10$GU1iv2tzbBT9byDgI1TlKuuEIZTi.Xtu/JV44WTAQMjWgEp4/jP32','+56 9 4247 2339',NULL,1,NULL,NULL),('25166109-4740-474a-8d27-28602b7bd881','20.489.786-7','Mati','Nicolas','Bello','Rodríguez','mati@gmail.com','Usuario','2025-12-20 11:56:31.003485',NULL,7706554,'https://autoboxmobile.s3.sa-east-1.amazonaws.com/users/1768231973_avatar_25166109-4740-474a-8d27-28602b7bd881_1768231974584.jpg','$2b$10$vg1ppyWjwHr7/4qMjnvqC.cBL2kwk2bndzVQYa2OSVTSINMWh8C4a','+56 9 4247 2330',NULL,1,NULL,NULL),('293015eb-4dab-4d33-b86b-1c07072e753d','20489786-7','Matias','Nicolas','Bello','Rodriguez','ma.bellor@duocuc.cl','Administrador','2025-12-20 01:20:45.647635',NULL,0,NULL,'$2b$10$3SgnXc8Fvlh9uOf1Z2SGheWRwwDfUA5vg6/UqP8ejIl0otnO/j8gy','+56 9 42472330',NULL,1,'543138','2026-01-14 15:51:05'),('5e75270e-3768-45b1-83e0-1428054c0ab7','4.629.625-7','Irene',NULL,'Neira',NULL,'irene@gmail.com','Mecánico','2025-12-24 01:50:47.468545',NULL,0,'','$2b$10$fX70HM0W0WOiqQUd7JtlHusWEWoEFRF/IXAudRMTZUCyCGDDGx7Ji','+56 9 4247 2330',NULL,1,NULL,NULL),('ebc5614d-e964-49b8-9fcb-25aa32a6db5c','19.110.894-9','Rayen','Millaray','Contreras','Pereira','rayenmcp@gmail.com','Usuario','2025-12-22 15:41:23.283473',NULL,99760000,NULL,'$2b$10$yZgWuM7WB2QQ5C0NKvHC2undKFo45llOu0KHIjJDZ7c2dClth.hvy','+56 9 9635 4473',NULL,1,NULL,NULL);
/*!40000 ALTER TABLE `usuario` ENABLE KEYS */;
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