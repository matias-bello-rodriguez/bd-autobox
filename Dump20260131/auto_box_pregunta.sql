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
-- Table structure for table `pregunta`
--

DROP TABLE IF EXISTS `pregunta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pregunta` (
  `id` int NOT NULL AUTO_INCREMENT,
  `pregunta` varchar(255) NOT NULL,
  `subseccionId` int DEFAULT NULL,
  `posicion` int DEFAULT NULL,
  `escala` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FK_62890a0e526273b3a7bb4355ac4` (`subseccionId`),
  CONSTRAINT `FK_62890a0e526273b3a7bb4355ac4` FOREIGN KEY (`subseccionId`) REFERENCES `subseccion_inspeccion` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=46 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pregunta`
--

LOCK TABLES `pregunta` WRITE;
/*!40000 ALTER TABLE `pregunta` DISABLE KEYS */;
INSERT INTO `pregunta` VALUES (1,'1.1. Revisar que la pintura del auto sea de la misma tonalidad en sus distintos paneles',1,1,10),(2,'1.2. Revisar líneas de paneles, luces, plásticos y ajuste de puertas',1,2,10),(3,'1.3. Revisar descuadres en trenes delantero/lateral/trasero',1,3,10),(4,'1.4. Evidencia de uso de masilla o repintados (medición espesor / auto-lak test)',1,4,10),(5,'1.5. Estado general de la carrocería y techo (abollones significativos)',1,5,10),(6,'1.6. Estado de llantas y discos de freno',1,6,10),(7,'1.7. Prueba de suspensión (empujar lateralmente y observar rebote)',1,7,10),(8,'1.8. Desgaste y condición de los neumáticos',1,8,10),(9,'1.9. Inspección parte inferior: chasis, filtraciones, óxido',1,9,10),(10,'1.10. Estado de vidrios y verificación de grabado de la patente',1,10,10),(11,'1.11. Disponibilidad y estado de rueda de repuesto, gata hidráulica y accesorios',2,11,10),(12,'2.1. Revisión del maletero: buscar descuadres que indiquen choque oculto',3,1,10),(13,'2.2. Dirección hidráulica: ruido o resistencia al girar',3,2,10),(14,'2.3. Test de testigos del tablero al girar la llave',3,3,10),(15,'2.4. Pedal de embrague: fuerza y corrección',3,4,10),(16,'2.5. Aire acondicionado: funcionamiento y enfriamiento',3,5,10),(17,'2.6. Cinturones de seguridad: estado y funcionamiento',3,6,10),(18,'2.7. Cierre centralizado, alarma, alza vidrios y demás eléctricos',3,7,10),(19,'2.8. Bocina, espejos, guantera y viseras',3,8,10),(20,'2.9. Tapices y paneles interiores (remover cubreasientos si aplica)',3,9,10),(21,'2.10. Luces direccionales, intermitentes y limpiaparabrisas (con agua)',3,10,10),(22,'2.11. Tapa de combustible: estado y cierre',4,11,10),(23,'2.12. Conexión del scanner y registro OBD',4,12,10),(24,'2.13. Registro fotográfico del panel que muestre el kilometraje',4,13,10),(25,'3.1. Filtraciones, sellos o reparaciones artesanales (silicona, parches)',5,1,10),(26,'3.2. Estado del aceite (varilla): nivel y aspecto',5,2,10),(27,'3.3. Estado del refrigerante (depósito de expansión)',5,3,10),(28,'3.4. Estado de correas de accesorios (visual)',5,4,10),(29,'3.5. Mangueras: flexibilidad y estado (no endurecidas ni agrietadas)',5,5,10),(30,'3.6. Revisar conectores eléctricos y componentes bajo capó (sin desconectarlos)',5,6,10),(31,'3.7. Tornillería y pernos: originales y sin sujeciones alternativas',5,7,10),(32,'3.8. Líneas y componentes frontales (signos de choque en interior del capó)',5,8,10),(33,'3.9. Humos de escape al arrancar (color y persistencia)',5,9,10),(34,'3.10. Nivel y consistencia de líquidos (dirección / frenos) con tester',5,10,10),(35,'3.11. Radiador y electroventiladores: estado y funcionamiento',6,11,10),(36,'3.12. Números de serie (motor / VIN / chasis): manipulación o intervención',6,12,10),(37,'3.13. Batería y bornes: corrosión y estado general',6,13,10),(38,'3.14. Sistema de carga (batería/alternador) - medición con tester',6,14,10),(39,'4.1. Aceleración y vibraciones a velocidad',7,1,10),(40,'4.2. Frenos: respuesta y recorrido del pedal',7,2,10),(41,'4.3. Dirección y estabilidad (soltar volante brevemente)',7,3,10),(42,'4.4. Temperatura del motor en conducción (aguja)',7,4,10),(43,'4.5. Cambio de marchas y embrague (suavidad)',7,5,10),(44,'4.6. Prueba de fuerza en subida',7,6,10),(45,'4.7. Ruidos y signos inusuales (golpeteos, zumbidos)',7,7,10);
/*!40000 ALTER TABLE `pregunta` ENABLE KEYS */;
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