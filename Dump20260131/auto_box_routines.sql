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
-- Temporary view structure for view `vista_horarios_disponibles`
--

DROP TABLE IF EXISTS `vista_horarios_disponibles`;
/*!50001 DROP VIEW IF EXISTS `vista_horarios_disponibles`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vista_horarios_disponibles` AS SELECT 
 1 AS `usuario_id`,
 1 AS `nombre_completo`,
 1 AS `email`,
 1 AS `rol`,
 1 AS `dia_semana`,
 1 AS `nombre_dia`,
 1 AS `horaInicio`,
 1 AS `horaFin`,
 1 AS `activo`*/;
SET character_set_client = @saved_cs_client;

--
-- Final view structure for view `vista_horarios_disponibles`
--

/*!50001 DROP VIEW IF EXISTS `vista_horarios_disponibles`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vista_horarios_disponibles` AS select `u`.`id` AS `usuario_id`,concat(`u`.`primerNombre`,' ',`u`.`primerApellido`) AS `nombre_completo`,`u`.`email` AS `email`,`u`.`rol` AS `rol`,`uh`.`dia_semana` AS `dia_semana`,(case when (`uh`.`dia_semana` = 1) then 'Lunes' when (`uh`.`dia_semana` = 2) then 'Martes' when (`uh`.`dia_semana` = 3) then 'Miércoles' when (`uh`.`dia_semana` = 4) then 'Jueves' when (`uh`.`dia_semana` = 5) then 'Viernes' when (`uh`.`dia_semana` = 6) then 'Sábado' when (`uh`.`dia_semana` = 7) then 'Domingo' end) AS `nombre_dia`,`uh`.`horaInicio` AS `horaInicio`,`uh`.`horaFin` AS `horaFin`,`uh`.`activo` AS `activo` from (`usuario_horario` `uh` join `usuario` `u` on((`uh`.`usuarioId` = `u`.`id`))) where (`uh`.`activo` = 1) order by `u`.`primerApellido`,`u`.`primerNombre`,`uh`.`dia_semana`,`uh`.`horaInicio` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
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