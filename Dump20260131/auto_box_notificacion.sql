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
-- Table structure for table `notificacion`
--

DROP TABLE IF EXISTS `notificacion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notificacion` (
  `id` varchar(36) NOT NULL,
  `userId` varchar(255) NOT NULL,
  `title` varchar(100) NOT NULL,
  `message` text NOT NULL,
  `type` enum('crear_pub','crear_insp','crear_pub_insp','agendar_admin','agendar_dueno','agendar_vend','solicitar_mec','rechazo_mec','aceptar_mec_admin','aceptar_mec_vend','aceptar_mec_dueno','finalizado_vend','finalizado_dueno','finalizado_mec','finalizado_admin','cancelado_admin','cancelado_mec','cancelado_vend','cancelado_dueno','reagendar_vend','not_desactivar_pub_admin','not_desactivar_pub_vend','not_desactivar_pub_mec') DEFAULT NULL,
  `read` tinyint NOT NULL DEFAULT '0',
  `relatedId` varchar(255) DEFAULT NULL,
  `createdAt` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  PRIMARY KEY (`id`),
  KEY `FK_50787011f9b1a57fcc291abfa3b` (`userId`),
  CONSTRAINT `FK_50787011f9b1a57fcc291abfa3b` FOREIGN KEY (`userId`) REFERENCES `usuario` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notificacion`
--

LOCK TABLES `notificacion` WRITE;
/*!40000 ALTER TABLE `notificacion` DISABLE KEYS */;
INSERT INTO `notificacion` VALUES ('07ac0f91-76e4-4b2a-9fd7-a74e2b5412fb','293015eb-4dab-4d33-b86b-1c07072e753d','Nueva Publicación','Se ha creado una nueva publicación para el vehículo FWGF47','crear_pub',1,'23d3b70a-2b21-4e34-b149-6d8deea94dd4','2026-01-12 13:19:47.337505'),('0a507d5b-ec28-44b1-acbc-914715d27739','293015eb-4dab-4d33-b86b-1c07072e753d','Nueva Publicación','Se ha creado una nueva publicación para el vehículo DWFG38','crear_pub',1,'3c5764d6-61f7-408c-af4b-0d330d45b1ad','2026-01-14 17:03:35.922276'),('11363f01-9f25-4e9e-aaff-5f0eec068836','293015eb-4dab-4d33-b86b-1c07072e753d','Nueva Publicación','Se ha creado una nueva publicación para el vehículo FWGF49','crear_pub',0,'d79fa02c-5a91-43cd-87ef-cfe93a223585','2026-01-14 21:29:26.586957'),('25340a09-776e-44f3-89e1-9f8eab4f6ee7','293015eb-4dab-4d33-b86b-1c07072e753d','Inspección Agendada','Se ha agendado una inspección.','crear_insp',0,'d2671991-d866-47a5-b21e-68f8b4e0d2e7','2026-01-14 21:39:06.979023'),('40f7393f-9d22-44c2-8812-c49841f893bf','25166109-4740-474a-8d27-28602b7bd881','Inspección Agendada','El usuario Un usuario, agendó una inspección técnica el día 12-01-2026 a las 12:00 p. m. para tu vehículo FWGF32. Haz click para ver detalles o cancelar.','aceptar_mec_dueno',1,'6867cc7f-0ce7-420f-9853-da165f9cf145','2026-01-12 14:09:48.336869'),('44b69dfa-66f3-476a-9b5b-c029fe7141d3','293015eb-4dab-4d33-b86b-1c07072e753d','Nueva Publicación','Se ha creado una nueva publicación para el vehículo FWHF45','crear_pub',1,'b3dbb734-27ba-4eb0-b9cb-2c42247420e6','2026-01-12 12:52:57.049738'),('5e4d49f6-161c-42fd-90d3-04e2241ae8d6','293015eb-4dab-4d33-b86b-1c07072e753d','Nueva Publicación','Se ha creado una nueva publicación para el vehículo FWGF21','crear_pub',1,'020158f6-1524-46aa-a36b-a591708d7b0d','2026-01-14 17:37:01.019628'),('5e972d6d-ceea-4f5c-b710-6a4367200b28','25166109-4740-474a-8d27-28602b7bd881','Inspección Completada','La inspección de tu vehículo FWGF32 ha sido completada. Ya puedes ver los resultados.','finalizado_dueno',1,'6867cc7f-0ce7-420f-9853-da165f9cf145','2026-01-12 14:13:54.992740'),('5e9c700f-6878-4a18-8609-cf252f03fd54','293015eb-4dab-4d33-b86b-1c07072e753d','Inspección Agendada','Se ha agendado una inspección.','crear_insp',0,'975b76c2-cf65-4a8a-8b64-53dbe98dffa2','2026-01-14 21:29:26.631801'),('6ae19a11-9252-4607-b818-285b4986b9e7','293015eb-4dab-4d33-b86b-1c07072e753d','Nueva Publicación','Se ha creado una nueva publicación para el vehículo FWGF53','crear_pub',1,'6356a2d1-5a4a-480d-923e-de06f9d6d021','2026-01-14 16:55:13.143535'),('6e0796e0-bf99-4b21-a4d6-594e13f9e3f0','293015eb-4dab-4d33-b86b-1c07072e753d','Nueva Publicación','Se ha creado una nueva publicación para el vehículo SCFK17','crear_pub',1,'419a8285-6e04-4f84-874d-ab4ae219e176','2026-01-14 21:06:10.098253'),('73e438e7-5ce1-4221-aa90-28126638b7f0','293015eb-4dab-4d33-b86b-1c07072e753d','Nueva Publicación','Se ha creado una nueva publicación para el vehículo FWGF48','crear_pub',1,'3edaa16d-d4a7-41e5-833b-f5efec2f1df8','2026-01-14 16:52:58.520191'),('783c56c7-446e-468a-ac73-556ef0f2f20b','293015eb-4dab-4d33-b86b-1c07072e753d','Nueva Publicación','Se ha creado una nueva publicación para el vehículo FWGF34','crear_pub',1,'2b7cf1ec-2fd2-4892-bcf4-4e604098caaf','2026-01-14 16:39:16.414224'),('8b2f19f9-4e46-4a68-bd13-993ea6bafe81','293015eb-4dab-4d33-b86b-1c07072e753d','Nueva Publicación','Se ha creado una nueva publicación para el vehículo FWGF36','crear_pub',1,'72e09a9a-2213-45dd-a6c7-d29cf7bd3ab4','2026-01-12 13:27:12.034326'),('9b53ef58-b34b-4e12-bf7d-cccf1ce0047b','293015eb-4dab-4d33-b86b-1c07072e753d','Nueva Publicación','Se ha creado una nueva publicación para el vehículo FWGF32','crear_pub',1,'b99902a4-09d6-4294-abcd-38efcf16853a','2026-01-12 12:49:49.986663'),('a87fb4d6-f0e1-4327-a695-1fdddc2460e7','293015eb-4dab-4d33-b86b-1c07072e753d','Nueva Publicación','Se ha creado una nueva publicación para el vehículo FWGF59','crear_pub',1,'b7f80bef-7796-49e5-9b64-60ae43b1c8d1','2026-01-14 16:24:21.173187'),('ac3bb753-cbaa-486d-9c0c-89f4c3377b78','293015eb-4dab-4d33-b86b-1c07072e753d','Inspección Agendada','Se ha agendado una inspección.','crear_insp',1,'6867cc7f-0ce7-420f-9853-da165f9cf145','2026-01-12 12:49:50.035069'),('ad78dabf-7032-4c84-85c2-1a370a7d8545','293015eb-4dab-4d33-b86b-1c07072e753d','Nueva Publicación','Se ha creado una nueva publicación para el vehículo FWGF57','crear_pub',1,'b02685f4-8757-4841-91cb-328ac6ea509f','2026-01-12 13:29:39.885031'),('addcbb96-e32d-42ac-a4aa-c856826e63d3','293015eb-4dab-4d33-b86b-1c07072e753d','Nueva Publicación','Se ha creado una nueva publicación para el vehículo FWGF23','crear_pub',1,'2d63099e-512b-4cd2-a864-b5ebef79d66a','2026-01-14 16:50:01.187187'),('af5736f1-e4ec-47f1-ab61-1676b95fd3c3','293015eb-4dab-4d33-b86b-1c07072e753d','Inspección Agendada','Se ha agendado una inspección.','crear_insp',0,'37d9afb6-a2b5-43e4-a80c-3ee8f64b2826','2026-01-14 21:13:02.183380'),('af9e68d2-19f8-4cca-a7e6-0f00dfceaef4','293015eb-4dab-4d33-b86b-1c07072e753d','Inspección Finalizada','El mecánico ha finalizado la inspección del vehículo FWGF32.','agendar_admin',1,'6867cc7f-0ce7-420f-9853-da165f9cf145','2026-01-12 14:13:54.971308'),('b27e9e90-4a34-4d89-9f92-1a2ad407aa98','293015eb-4dab-4d33-b86b-1c07072e753d','Nueva Publicación','Se ha creado una nueva publicación para el vehículo FWGF33','crear_pub',1,'b0467b23-b181-4546-ac35-05e38ebe5026','2026-01-14 17:17:59.078356'),('b92d1cf0-0303-40e2-80a8-5f50489aee68','293015eb-4dab-4d33-b86b-1c07072e753d','Inspección Agendada','Se ha agendado una inspección.','crear_insp',1,'88312611-e10a-420c-8e8c-7b6329992bf4','2026-01-12 13:19:47.383993'),('bc7f55b7-8e53-4242-be02-2eec2baeaf7f','293015eb-4dab-4d33-b86b-1c07072e753d','Nueva Publicación','Se ha creado una nueva publicación para el vehículo SCFK19','crear_pub',0,'e39e1b63-5417-4af1-930d-e8ea4922af33','2026-01-14 21:40:14.213429'),('bd9617ab-2214-49f5-affc-fb71649eeb8c','15ff6bc8-a2a5-466c-b3ad-57dfd7c8c4c4','Inspección Finalizada','Has finalizado exitosamente la inspección del vehículo FWGF32.','finalizado_mec',1,'6867cc7f-0ce7-420f-9853-da165f9cf145','2026-01-12 14:13:54.989697'),('bfbeb81b-2dcd-4e45-bf5c-20230c315273','15ff6bc8-a2a5-466c-b3ad-57dfd7c8c4c4','Nueva Solicitud de Inspección','Has aceptado la solicitud de inspección para el vehículo FWGF32','solicitar_mec',1,'a9c04bde-8e6f-41f1-8877-697d33c4e74c','2026-01-12 14:05:43.483867'),('c37ed05d-bae1-4260-ab30-89877b123879','293015eb-4dab-4d33-b86b-1c07072e753d','Nueva Publicación','Se ha creado una nueva publicación para el vehículo DWGF12','crear_pub',1,'2dbc5e59-c849-4a23-b011-46404c69e4a1','2026-01-14 17:55:18.535700'),('d7158c0b-6894-4c77-81a3-3bf79651dbff','293015eb-4dab-4d33-b86b-1c07072e753d','Nueva Publicación','Se ha creado una nueva publicación para el vehículo PP3257','crear_pub',1,'cb677f8f-724a-44c2-a208-c876f67994fc','2026-01-14 17:46:46.182667'),('dc444b39-86b5-43a2-8198-39fcd4a26e9f','293015eb-4dab-4d33-b86b-1c07072e753d','Nueva Publicación','Se ha creado una nueva publicación para el vehículo SCFK10','crear_pub',0,'0f1292e7-7d21-42a0-b3a1-4e2f255ca944','2026-01-14 21:39:06.928446'),('dcf4fb42-cb8f-4f77-b877-2a81c8f08c85','293015eb-4dab-4d33-b86b-1c07072e753d','Nueva Publicación','Se ha creado una nueva publicación para el vehículo DWGF21','crear_pub',1,'1a946947-aa16-43a1-a566-82e2c5f1a81f','2026-01-14 17:42:32.248117'),('faa24458-3fa4-4897-9b47-98416c1bcfaf','293015eb-4dab-4d33-b86b-1c07072e753d','Solicitud Aceptada','El mecánico ha aceptado la inspección 6867cc7f-0ce7-420f-9853-da165f9cf145','agendar_admin',1,'6867cc7f-0ce7-420f-9853-da165f9cf145','2026-01-12 14:09:48.316896'),('ff60e3ef-c257-4a34-bba4-ccc00cb6a9f2','293015eb-4dab-4d33-b86b-1c07072e753d','Nueva Publicación','Se ha creado una nueva publicación para el vehículo SCFK29','crear_pub',0,'34a116d5-3724-4e68-94a1-ab1a8e6a106a','2026-01-14 21:13:02.124024');
/*!40000 ALTER TABLE `notificacion` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-01-31 11:42:47
SET FOREIGN_KEY_CHECKS = 1;