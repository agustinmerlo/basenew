-- MySQL dump 10.13  Distrib 8.0.44, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: barber_clase_v2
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
-- Table structure for table `auth_group`
--

DROP TABLE IF EXISTS `auth_group`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_group` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_group`
--

LOCK TABLES `auth_group` WRITE;
/*!40000 ALTER TABLE `auth_group` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_group` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_group_permissions`
--

DROP TABLE IF EXISTS `auth_group_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_group_permissions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `group_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_group_permissions`
--

LOCK TABLES `auth_group_permissions` WRITE;
/*!40000 ALTER TABLE `auth_group_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_group_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_permission`
--

DROP TABLE IF EXISTS `auth_permission`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_permission` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `content_type_id` int NOT NULL,
  `codename` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`),
  CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=69 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_permission`
--

LOCK TABLES `auth_permission` WRITE;
/*!40000 ALTER TABLE `auth_permission` DISABLE KEYS */;
INSERT INTO `auth_permission` VALUES (1,'Can add log entry',1,'add_logentry'),(2,'Can change log entry',1,'change_logentry'),(3,'Can delete log entry',1,'delete_logentry'),(4,'Can view log entry',1,'view_logentry'),(5,'Can add permission',2,'add_permission'),(6,'Can change permission',2,'change_permission'),(7,'Can delete permission',2,'delete_permission'),(8,'Can view permission',2,'view_permission'),(9,'Can add group',3,'add_group'),(10,'Can change group',3,'change_group'),(11,'Can delete group',3,'delete_group'),(12,'Can view group',3,'view_group'),(13,'Can add user',4,'add_user'),(14,'Can change user',4,'change_user'),(15,'Can delete user',4,'delete_user'),(16,'Can view user',4,'view_user'),(17,'Can add content type',5,'add_contenttype'),(18,'Can change content type',5,'change_contenttype'),(19,'Can delete content type',5,'delete_contenttype'),(20,'Can view content type',5,'view_contenttype'),(21,'Can add Token',6,'add_token'),(22,'Can change Token',6,'change_token'),(23,'Can delete Token',6,'delete_token'),(24,'Can view Token',6,'view_token'),(25,'Can add Token',7,'add_tokenproxy'),(26,'Can change Token',7,'change_tokenproxy'),(27,'Can delete Token',7,'delete_tokenproxy'),(28,'Can view Token',7,'view_tokenproxy'),(29,'Can add barber',8,'add_barber'),(30,'Can change barber',8,'change_barber'),(31,'Can delete barber',8,'delete_barber'),(32,'Can view barber',8,'view_barber'),(33,'Can add session',9,'add_session'),(34,'Can change session',9,'change_session'),(35,'Can delete session',9,'delete_session'),(36,'Can view session',9,'view_session'),(37,'Can add task',10,'add_task'),(38,'Can change task',10,'change_task'),(39,'Can delete task',10,'delete_task'),(40,'Can view task',10,'view_task'),(41,'Can add Servicio',11,'add_servicio'),(42,'Can change Servicio',11,'change_servicio'),(43,'Can delete Servicio',11,'delete_servicio'),(44,'Can view Servicio',11,'view_servicio'),(45,'Can add Reserva',12,'add_reserva'),(46,'Can change Reserva',12,'change_reserva'),(47,'Can delete Reserva',12,'delete_reserva'),(48,'Can view Reserva',12,'view_reserva'),(49,'Can add Movimiento de Caja',13,'add_movimientocaja'),(50,'Can change Movimiento de Caja',13,'change_movimientocaja'),(51,'Can delete Movimiento de Caja',13,'delete_movimientocaja'),(52,'Can view Movimiento de Caja',13,'view_movimientocaja'),(53,'Can add Cierre de Caja',14,'add_cierrecaja'),(54,'Can change Cierre de Caja',14,'change_cierrecaja'),(55,'Can delete Cierre de Caja',14,'delete_cierrecaja'),(56,'Can view Cierre de Caja',14,'view_cierrecaja'),(57,'Can add Turno de Caja',15,'add_turnocaja'),(58,'Can change Turno de Caja',15,'change_turnocaja'),(59,'Can delete Turno de Caja',15,'delete_turnocaja'),(60,'Can view Turno de Caja',15,'view_turnocaja'),(61,'Can add Proveedor',16,'add_proveedor'),(62,'Can change Proveedor',16,'change_proveedor'),(63,'Can delete Proveedor',16,'delete_proveedor'),(64,'Can view Proveedor',16,'view_proveedor'),(65,'Can add Perfil de Usuario',17,'add_userprofile'),(66,'Can change Perfil de Usuario',17,'change_userprofile'),(67,'Can delete Perfil de Usuario',17,'delete_userprofile'),(68,'Can view Perfil de Usuario',17,'view_userprofile');
/*!40000 ALTER TABLE `auth_permission` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_user`
--

DROP TABLE IF EXISTS `auth_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_user` (
  `id` int NOT NULL AUTO_INCREMENT,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user`
--

LOCK TABLES `auth_user` WRITE;
/*!40000 ALTER TABLE `auth_user` DISABLE KEYS */;
INSERT INTO `auth_user` VALUES (1,'pbkdf2_sha256$1000000$HgnfoGjL6X7KoWK8DxHT9D$2gaMGmFw2RpKC/4pmw+20VVhsgnfFc0fKKwjCWlfIIM=',NULL,0,'jutu','','','damiancruz5@gmail.com',0,1,'2025-11-16 04:09:13.622498'),(2,'pbkdf2_sha256$1000000$lKWVBY531K6hzAART6XCH1$orN0dT8Q2ZOT8gGiRcd9fYYt7nzJeqll2bZSJ42sGYE=',NULL,1,'agusmerlo','','','merloa@gmail.com',1,1,'2025-11-16 04:12:39.116987'),(6,'pbkdf2_sha256$1000000$96nuhxrzcbnoPgC3udRzNQ$ZAgSYOopgW7Gwm/OGy5nvtC/MtvmnKUsgzYAse5NF+Q=',NULL,0,'juan','juan','','damiancruzok@gmail.com',0,1,'2025-11-16 04:55:37.069430'),(7,'pbkdf2_sha256$1000000$2fKbFgZoE3oZSNH3YMwEtJ$qVlL2bWq2hjE1o0fl2bgCojcZuWx+cSBL3nKfYuQsZQ=',NULL,0,'main213','','','damiancruz@gmail.com',0,1,'2025-11-16 04:57:55.898453');
/*!40000 ALTER TABLE `auth_user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_user_groups`
--

DROP TABLE IF EXISTS `auth_user_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_user_groups` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `group_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`),
  CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user_groups`
--

LOCK TABLES `auth_user_groups` WRITE;
/*!40000 ALTER TABLE `auth_user_groups` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_user_groups` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_user_user_permissions`
--

DROP TABLE IF EXISTS `auth_user_user_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_user_user_permissions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user_user_permissions`
--

LOCK TABLES `auth_user_user_permissions` WRITE;
/*!40000 ALTER TABLE `auth_user_user_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_user_user_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `authtoken_token`
--

DROP TABLE IF EXISTS `authtoken_token`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `authtoken_token` (
  `key` varchar(40) NOT NULL,
  `created` datetime(6) NOT NULL,
  `user_id` int NOT NULL,
  PRIMARY KEY (`key`),
  UNIQUE KEY `user_id` (`user_id`),
  CONSTRAINT `authtoken_token_user_id_35299eff_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `authtoken_token`
--

LOCK TABLES `authtoken_token` WRITE;
/*!40000 ALTER TABLE `authtoken_token` DISABLE KEYS */;
INSERT INTO `authtoken_token` VALUES ('1819608964c7ecd78abdd3071f88bbf28c518c44','2025-11-16 04:09:14.057194',1),('54528b95c74f706290a287cffdf36a350a5eb3ef','2025-11-16 04:57:56.303290',7),('8950b963094b774419e8f56b07d560a3c3caa204','2025-11-16 04:13:26.615039',2),('bc7f161851406a29eded29121bffafd915061289','2025-11-16 04:56:32.359499',6);
/*!40000 ALTER TABLE `authtoken_token` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `barbers_barber`
--

DROP TABLE IF EXISTS `barbers_barber`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `barbers_barber` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `specialty` varchar(200) NOT NULL,
  `work_schedule` varchar(200) NOT NULL,
  `photo` varchar(100) DEFAULT NULL,
  `is_deleted` tinyint(1) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `user_id` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `barbers_barber`
--

LOCK TABLES `barbers_barber` WRITE;
/*!40000 ALTER TABLE `barbers_barber` DISABLE KEYS */;
INSERT INTO `barbers_barber` VALUES (1,'juan','','','barbers/web2.png',0,'2025-11-16 04:55:37.474521','2025-11-16 04:55:37.474521',6);
/*!40000 ALTER TABLE `barbers_barber` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `caja_cierrecaja`
--

DROP TABLE IF EXISTS `caja_cierrecaja`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `caja_cierrecaja` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `fecha_cierre` date NOT NULL,
  `fecha_desde` date NOT NULL,
  `fecha_hasta` date NOT NULL,
  `total_ingresos` decimal(10,2) NOT NULL,
  `total_egresos` decimal(10,2) NOT NULL,
  `saldo_neto` decimal(10,2) NOT NULL,
  `efectivo_contado` decimal(10,2) DEFAULT NULL,
  `diferencia` decimal(10,2) NOT NULL,
  `observaciones` longtext,
  `fecha_creacion` datetime(6) NOT NULL,
  `usuario_cierre_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `caja_cierrecaja_usuario_cierre_id_91b4cf06_fk_auth_user_id` (`usuario_cierre_id`),
  CONSTRAINT `caja_cierrecaja_usuario_cierre_id_91b4cf06_fk_auth_user_id` FOREIGN KEY (`usuario_cierre_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `caja_cierrecaja`
--

LOCK TABLES `caja_cierrecaja` WRITE;
/*!40000 ALTER TABLE `caja_cierrecaja` DISABLE KEYS */;
/*!40000 ALTER TABLE `caja_cierrecaja` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `caja_movimientocaja`
--

DROP TABLE IF EXISTS `caja_movimientocaja`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `caja_movimientocaja` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `tipo` varchar(10) NOT NULL,
  `monto` decimal(10,2) NOT NULL,
  `descripcion` longtext,
  `metodo_pago` varchar(20) NOT NULL,
  `categoria` varchar(50) NOT NULL,
  `fecha` date NOT NULL,
  `hora` time(6) NOT NULL,
  `barbero_id` int DEFAULT NULL,
  `comprobante` varchar(100) DEFAULT NULL,
  `fecha_actualizacion` datetime(6) NOT NULL,
  `fecha_creacion` datetime(6) NOT NULL,
  `reserva_id` bigint DEFAULT NULL,
  `usuario_registro_id` int DEFAULT NULL,
  `turno_id` bigint DEFAULT NULL,
  `es_editable` tinyint(1) NOT NULL,
  `cierre_caja_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `caja_movimientocaja_barbero_id_6e347a8b_fk_auth_user_id` (`barbero_id`),
  KEY `caja_movimientocaja_reserva_id_8a1feed6_fk_reservas_reserva_id` (`reserva_id`),
  KEY `caja_movimientocaja_usuario_registro_id_4255117e_fk_auth_user_id` (`usuario_registro_id`),
  KEY `caja_movimi_fecha_396846_idx` (`fecha` DESC,`hora` DESC),
  KEY `caja_movimi_tipo_643bb4_idx` (`tipo`,`categoria`),
  KEY `caja_movimientocaja_turno_id_f9bad641_fk_caja_turnocaja_id` (`turno_id`),
  CONSTRAINT `caja_movimientocaja_barbero_id_6e347a8b_fk_auth_user_id` FOREIGN KEY (`barbero_id`) REFERENCES `auth_user` (`id`),
  CONSTRAINT `caja_movimientocaja_reserva_id_8a1feed6_fk_reservas_reserva_id` FOREIGN KEY (`reserva_id`) REFERENCES `reservas_reserva` (`id`),
  CONSTRAINT `caja_movimientocaja_turno_id_f9bad641_fk_caja_turnocaja_id` FOREIGN KEY (`turno_id`) REFERENCES `caja_turnocaja` (`id`),
  CONSTRAINT `caja_movimientocaja_usuario_registro_id_4255117e_fk_auth_user_id` FOREIGN KEY (`usuario_registro_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=52 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `caja_movimientocaja`
--

LOCK TABLES `caja_movimientocaja` WRITE;
/*!40000 ALTER TABLE `caja_movimientocaja` DISABLE KEYS */;
INSERT INTO `caja_movimientocaja` VALUES (1,'ingreso',1200.00,'Seña reserva #1 - hoak juaf - barba','transferencia','servicios','2025-11-16','02:10:54.975714',1,'comprobantes/2025/11/16/web2.png','2025-11-16 05:10:54.975714','2025-11-16 05:10:54.974713',1,NULL,2,0,NULL),(2,'ingreso',2800.00,'Saldo reserva #1 - hoak juaf - barba','efectivo','servicios','2025-11-16','02:11:53.074920',1,'','2025-11-16 05:11:53.074920','2025-11-16 05:11:53.074920',1,NULL,2,0,NULL),(3,'ingreso',1200.00,'Seña reserva #4 - hoak juaf - barba','transferencia','servicios','2025-11-16','03:06:59.663045',1,'comprobantes/2025/11/16/cadro.png','2025-11-16 06:06:59.663045','2025-11-16 06:06:59.662046',4,NULL,4,0,NULL),(4,'ingreso',1200.00,'Seña reserva #3 - hoak juaf - barba','transferencia','servicios','2025-11-16','03:07:06.263569',1,'comprobantes/2025/11/16/web1.png','2025-11-16 06:07:06.263569','2025-11-16 06:07:06.263569',3,NULL,4,0,NULL),(5,'ingreso',2800.00,'Saldo reserva #4 - hoak juaf - barba','efectivo','servicios','2025-11-16','03:07:17.021549',1,'','2025-11-16 06:07:17.021549','2025-11-16 06:07:17.021549',4,NULL,4,0,NULL),(6,'ingreso',2800.00,'Saldo reserva #3 - hoak juaf - barba','efectivo','servicios','2025-11-16','03:07:20.519504',1,'','2025-11-16 06:07:20.519504','2025-11-16 06:07:20.518503',3,NULL,4,0,NULL),(7,'ingreso',3000.00,'Seña reserva #6 - hoak juaf - corte','transferencia','servicios','2025-11-16','03:13:37.441737',1,'comprobantes/2025/11/16/web2_eTDcltQ.png','2025-11-16 06:13:37.441737','2025-11-16 06:13:37.441737',6,NULL,4,0,NULL),(8,'ingreso',900.00,'Seña reserva #5 - hoak juaf - cejas','transferencia','servicios','2025-11-16','03:29:35.325286',1,'comprobantes/2025/11/16/web1_HLyQkFA.png','2025-11-16 06:29:35.325286','2025-11-16 06:29:35.325286',5,NULL,4,0,NULL),(9,'ingreso',3600.00,'Seña reserva #2 - hoak juaf - barba','transferencia','servicios','2025-11-16','03:32:37.222438',1,'comprobantes/2025/11/16/web2_lPCUgSu.png','2025-11-16 06:32:37.222438','2025-11-16 06:32:37.221438',2,NULL,5,0,NULL),(10,'ingreso',7000.00,'Saldo reserva #6 - hoak juaf - corte','efectivo','servicios','2025-11-16','03:33:00.701266',1,'','2025-11-16 06:33:00.701266','2025-11-16 06:33:00.701266',6,NULL,5,0,NULL),(11,'ingreso',2100.00,'Saldo reserva #5 - hoak juaf - cejas','mercadopago','servicios','2025-11-16','03:36:24.340181',1,'','2025-11-16 06:36:24.340181','2025-11-16 06:36:24.340181',5,NULL,5,0,NULL),(12,'ingreso',3000.00,'Seña de reserva #7 - hoak juaf','mercadopago','sena_reserva','2025-11-16','21:52:58.799514',1,'','2025-11-17 00:52:58.799514','2025-11-17 00:52:58.799514',7,NULL,5,0,NULL),(13,'ingreso',3000.00,'Seña reserva #7 - hoak juaf - corte','transferencia','servicios','2025-11-16','21:52:58.809516',1,'comprobantes/2025/11/16/web2_xX2hgDC.png','2025-11-17 00:52:58.809516','2025-11-17 00:52:58.809516',7,NULL,5,0,NULL),(14,'ingreso',3000.00,'Seña de reserva #9 - hoak juaf','mercadopago','sena_reserva','2025-11-16','22:21:21.278779',1,'','2025-11-17 01:21:21.278779','2025-11-17 01:21:21.277779',9,NULL,5,0,NULL),(15,'ingreso',3000.00,'Seña reserva #9 - hoak juaf - corte','seña','servicios','2025-11-16','22:21:21.287782',1,'comprobantes/2025/11/16/web1_GEqVNyP.png','2025-11-17 01:21:21.287782','2025-11-17 01:21:21.287782',9,NULL,5,0,NULL),(16,'ingreso',3000.00,'Seña de reserva #8 - hoak juaf','mercadopago','sena_reserva','2025-11-16','22:23:21.792590',1,'','2025-11-17 01:23:21.792590','2025-11-17 01:23:21.792590',8,NULL,6,0,NULL),(17,'ingreso',3000.00,'Seña reserva #8 - hoak juaf - corte','seña','servicios','2025-11-16','22:23:21.802592',1,'comprobantes/2025/11/16/cadro_OjtoHcF.png','2025-11-17 01:23:21.802592','2025-11-17 01:23:21.802592',8,NULL,6,0,NULL),(18,'ingreso',7000.00,'Pago de servicio - Reserva #9 - hoak juaf','efectivo','servicios','2025-11-16','22:26:36.026327',1,'','2025-11-17 01:26:36.026327','2025-11-17 01:26:36.026327',9,NULL,6,0,NULL),(19,'ingreso',7000.00,'Saldo reserva #9 - hoak juaf - corte','efectivo','servicios','2025-11-16','22:26:36.037330',1,'','2025-11-17 01:26:36.037330','2025-11-17 01:26:36.036330',9,NULL,6,0,NULL),(20,'egreso',1000.00,'nose','efectivo','gastos','2025-11-16','22:27:02.446512',NULL,'','2025-11-17 01:27:02.446512','2025-11-17 01:27:02.446512',NULL,NULL,6,0,NULL),(21,'ingreso',7000.00,'Pago de servicio - Reserva #7 - hoak juaf','efectivo','servicios','2025-11-16','22:34:40.951180',1,'','2025-11-17 01:34:40.951180','2025-11-17 01:34:40.950180',7,NULL,6,0,NULL),(22,'ingreso',7000.00,'Saldo reserva #7 - hoak juaf - corte','efectivo','servicios','2025-11-16','22:34:40.962183',1,'','2025-11-17 01:34:40.962183','2025-11-17 01:34:40.962183',7,NULL,6,0,NULL),(23,'ingreso',3600.00,'Seña de reserva #2 - hoak juaf','mercadopago','sena_reserva','2025-11-16','22:43:11.132596',1,'','2025-11-17 01:43:11.132596','2025-11-17 01:43:11.132596',2,NULL,7,0,NULL),(24,'ingreso',8400.00,'Pago de servicio - Reserva #2 - hoak juaf','efectivo','servicios','2025-11-16','22:43:11.143599',1,'','2025-11-17 01:43:11.143599','2025-11-17 01:43:11.143599',2,NULL,7,0,NULL),(25,'ingreso',8400.00,'Saldo reserva #2 - hoak juaf - barba','efectivo','servicios','2025-11-16','22:43:11.152601',1,'','2025-11-17 01:43:11.152601','2025-11-17 01:43:11.152601',2,NULL,7,0,NULL),(26,'ingreso',7000.00,'Pago de servicio - Reserva #8 - hoak juaf','efectivo','servicios','2025-11-16','22:45:58.871591',1,'','2025-11-17 01:45:58.871591','2025-11-17 01:45:58.870590',8,NULL,7,0,NULL),(27,'ingreso',7000.00,'Saldo reserva #8 - hoak juaf - corte','efectivo','servicios','2025-11-16','22:45:58.881593',1,'','2025-11-17 01:45:58.881593','2025-11-17 01:45:58.881593',8,NULL,7,0,NULL),(28,'ingreso',3000.00,'Seña de reserva #10 - hoak juaf','mercadopago','sena_reserva','2025-11-16','22:55:36.391914',1,'','2025-11-17 01:55:36.391914','2025-11-17 01:55:36.391914',10,NULL,7,0,NULL),(29,'ingreso',3000.00,'Seña reserva #10 - hoak juaf - corte','seña','servicios','2025-11-16','22:55:36.403916',1,'comprobantes/2025/11/16/cadro_vwpyamH.png','2025-11-17 01:55:36.403916','2025-11-17 01:55:36.403916',10,NULL,7,0,NULL),(30,'ingreso',7000.00,'Pago de servicio - Reserva #10 - hoak juaf','efectivo','servicios','2025-11-16','23:57:58.656403',1,'','2025-11-17 02:57:58.656403','2025-11-17 02:57:58.656403',10,NULL,8,0,NULL),(31,'ingreso',7000.00,'Saldo reserva #10 - hoak juaf - corte','efectivo','servicios','2025-11-16','23:57:58.667405',1,'','2025-11-17 02:57:58.667405','2025-11-17 02:57:58.667405',10,NULL,8,0,NULL),(32,'ingreso',900.00,'Seña de reserva #12 - hoak juaf','mercadopago','sena_reserva','2025-11-17','00:06:05.079057',1,'','2025-11-17 03:06:05.079057','2025-11-17 03:06:05.079057',12,NULL,8,0,NULL),(33,'ingreso',900.00,'Seña reserva #12 - hoak juaf - cejas','seña','servicios','2025-11-17','00:06:05.089060',1,'comprobantes/2025/11/17/cadro.png','2025-11-17 03:06:05.089060','2025-11-17 03:06:05.089060',12,NULL,8,0,NULL),(34,'ingreso',2100.00,'Pago de servicio - Reserva #12 - hoak juaf','efectivo','servicios','2025-11-17','00:06:17.837703',1,'','2025-11-17 03:06:17.837703','2025-11-17 03:06:17.837703',12,NULL,8,0,NULL),(35,'ingreso',2100.00,'Saldo reserva #12 - hoak juaf - cejas','efectivo','servicios','2025-11-17','00:06:17.849706',1,'','2025-11-17 03:06:17.849706','2025-11-17 03:06:17.849706',12,NULL,8,0,NULL),(36,'ingreso',3000.00,'Seña de reserva #11 - hoak juaf','mercadopago','sena_reserva','2025-11-17','00:08:56.375178',1,'','2025-11-17 03:08:56.375178','2025-11-17 03:08:56.375178',11,NULL,8,0,NULL),(37,'ingreso',3000.00,'Seña reserva #11 - hoak juaf - corte','seña','servicios','2025-11-17','00:08:56.385181',1,'comprobantes/2025/11/17/web1.png','2025-11-17 03:08:56.385181','2025-11-17 03:08:56.385181',11,NULL,8,0,NULL),(38,'ingreso',7000.00,'Pago de servicio - Reserva #11 - hoak juaf','efectivo','servicios','2025-11-17','00:17:10.666627',1,'','2025-11-17 03:17:10.666627','2025-11-17 03:17:10.666627',11,NULL,8,0,NULL),(39,'ingreso',7000.00,'Saldo reserva #11 - hoak juaf - corte','efectivo','servicios','2025-11-17','00:17:10.676629',1,'','2025-11-17 03:17:10.676629','2025-11-17 03:17:10.676629',11,NULL,8,0,NULL),(40,'ingreso',3000.00,'Seña de reserva #14 - hoak juaf','mercadopago','sena_reserva','2025-11-17','00:19:00.682156',1,'','2025-11-17 03:19:00.682156','2025-11-17 03:19:00.682156',14,NULL,8,0,NULL),(41,'ingreso',3000.00,'Seña reserva #14 - hoak juaf - corte','seña','servicios','2025-11-17','00:19:00.696160',1,'comprobantes/2025/11/17/web2_hEzPj8O.png','2025-11-17 03:19:00.696160','2025-11-17 03:19:00.696160',14,NULL,8,0,NULL),(42,'ingreso',7000.00,'Pago de servicio - Reserva #14 - hoak juaf','efectivo','servicios','2025-11-17','00:20:23.742863',1,'','2025-11-17 03:20:23.742863','2025-11-17 03:20:23.742863',14,NULL,8,0,NULL),(43,'ingreso',7000.00,'Saldo reserva #14 - hoak juaf - corte','efectivo','servicios','2025-11-17','00:20:23.753866',1,'','2025-11-17 03:20:23.753866','2025-11-17 03:20:23.753866',14,NULL,8,0,NULL),(44,'ingreso',900.00,'Seña de reserva #13 - hoak juaf','mercadopago','sena_reserva','2025-11-17','00:42:11.924637',1,'','2025-11-17 03:42:11.924637','2025-11-17 03:42:11.924637',13,NULL,8,0,NULL),(45,'ingreso',900.00,'Seña reserva #13 - hoak juaf - cejas','seña','servicios','2025-11-17','00:42:11.934638',1,'comprobantes/2025/11/17/web2.png','2025-11-17 03:42:11.934638','2025-11-17 03:42:11.934638',13,NULL,8,0,NULL),(46,'ingreso',2100.00,'Pago de servicio - Reserva #13 - hoak juaf','efectivo','servicios','2025-11-17','00:42:24.121962',1,'','2025-11-17 03:42:24.121962','2025-11-17 03:42:24.121962',13,NULL,8,0,NULL),(47,'ingreso',2100.00,'Saldo reserva #13 - hoak juaf - cejas','efectivo','servicios','2025-11-17','00:42:24.132964',1,'','2025-11-17 03:42:24.132964','2025-11-17 03:42:24.132964',13,NULL,8,0,NULL),(48,'ingreso',1200.00,'Seña de reserva #15 - hoak juaf','mercadopago','sena_reserva','2025-11-17','00:53:04.365164',1,'','2025-11-17 03:53:04.365164','2025-11-17 03:53:04.365164',15,NULL,8,0,NULL),(49,'ingreso',1200.00,'Seña reserva #15 - hoak juaf - barba','seña','servicios','2025-11-17','00:53:04.375166',1,'comprobantes/2025/11/17/web2_xukKxM9.png','2025-11-17 03:53:04.375166','2025-11-17 03:53:04.375166',15,NULL,8,0,NULL),(50,'ingreso',3000.00,'Seña de reserva #16 - hoak juaf','mercadopago','sena_reserva','2025-11-17','01:16:11.432921',1,'','2025-11-17 04:16:11.432921','2025-11-17 04:16:11.432921',16,NULL,9,0,NULL),(51,'ingreso',3000.00,'Seña reserva #16 - hoak juaf - corte','seña','servicios','2025-11-17','01:16:11.444924',1,'comprobantes/2025/11/17/web2_tTGaOM6.png','2025-11-17 04:16:11.444924','2025-11-17 04:16:11.444924',16,NULL,9,0,NULL);
/*!40000 ALTER TABLE `caja_movimientocaja` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `caja_turnocaja`
--

DROP TABLE IF EXISTS `caja_turnocaja`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `caja_turnocaja` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `estado` varchar(10) NOT NULL,
  `fecha_apertura` datetime(6) NOT NULL,
  `monto_apertura` decimal(10,2) NOT NULL,
  `monto_cierre_efectivo` decimal(10,2) DEFAULT NULL,
  `fecha_cierre` datetime(6) DEFAULT NULL,
  `observaciones_cierre` longtext,
  `total_ingresos_efectivo` decimal(10,2) NOT NULL,
  `total_egresos_efectivo` decimal(10,2) NOT NULL,
  `efectivo_esperado` decimal(10,2) NOT NULL,
  `fecha_creacion` datetime(6) NOT NULL,
  `fecha_actualizacion` datetime(6) NOT NULL,
  `usuario_apertura_id` int DEFAULT NULL,
  `usuario_cierre_id` int DEFAULT NULL,
  `transferencia_esperada` decimal(10,2) NOT NULL,
  `mercadopago_esperado` decimal(10,2) NOT NULL,
  `seña_esperada` decimal(10,2) NOT NULL,
  `monto_cierre_transferencia` decimal(10,2) DEFAULT NULL,
  `monto_cierre_mercadopago` decimal(10,2) DEFAULT NULL,
  `monto_cierre_seña` decimal(10,2) DEFAULT NULL,
  `diferencia_transferencia` decimal(10,2) NOT NULL,
  `diferencia_mercadopago` decimal(10,2) NOT NULL,
  `diferencia_seña` decimal(10,2) NOT NULL,
  `diferencia_total` decimal(10,2) NOT NULL,
  `diferencia_efectivo` decimal(10,2) NOT NULL DEFAULT '0.00',
  PRIMARY KEY (`id`),
  KEY `caja_turnocaja_usuario_apertura_id_d4871ba5_fk_auth_user_id` (`usuario_apertura_id`),
  KEY `caja_turnocaja_usuario_cierre_id_edca7c5a_fk_auth_user_id` (`usuario_cierre_id`),
  CONSTRAINT `caja_turnocaja_usuario_apertura_id_d4871ba5_fk_auth_user_id` FOREIGN KEY (`usuario_apertura_id`) REFERENCES `auth_user` (`id`),
  CONSTRAINT `caja_turnocaja_usuario_cierre_id_edca7c5a_fk_auth_user_id` FOREIGN KEY (`usuario_cierre_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `caja_turnocaja`
--

LOCK TABLES `caja_turnocaja` WRITE;
/*!40000 ALTER TABLE `caja_turnocaja` DISABLE KEYS */;
INSERT INTO `caja_turnocaja` VALUES (1,'cerrado','2025-11-16 04:20:47.581813',100.00,NULL,'2025-11-16 05:10:35.221468','',0.00,0.00,100.00,'2025-11-16 04:20:47.582813','2025-11-16 05:10:35.226468',NULL,NULL,0.00,0.00,0.00,NULL,NULL,NULL,0.00,0.00,0.00,0.00,0.00),(2,'cerrado','2025-11-16 05:10:43.139423',100.00,NULL,'2025-11-16 05:12:24.649258','',2800.00,0.00,2900.00,'2025-11-16 05:10:43.141424','2025-11-16 05:12:24.654259',NULL,NULL,0.00,0.00,0.00,NULL,NULL,NULL,0.00,0.00,0.00,0.00,0.00),(3,'cerrado','2025-11-16 05:12:51.926027',1000.00,NULL,'2025-11-16 05:18:22.118579','',0.00,0.00,1000.00,'2025-11-16 05:12:51.928020','2025-11-16 05:18:22.123578',NULL,NULL,0.00,0.00,0.00,NULL,NULL,NULL,0.00,0.00,0.00,0.00,0.00),(4,'cerrado','2025-11-16 06:06:46.900573',1111.00,NULL,'2025-11-16 06:31:59.205279','',5600.00,0.00,6711.00,'2025-11-16 06:06:46.901573','2025-11-16 06:31:59.210280',NULL,NULL,0.00,0.00,0.00,NULL,NULL,NULL,0.00,0.00,0.00,0.00,0.00),(5,'cerrado','2025-11-16 06:32:26.928696',1000.00,8000.00,'2025-11-17 01:21:45.402288','',7000.00,0.00,8000.00,'2025-11-16 06:32:26.930697','2025-11-17 01:21:45.402288',NULL,NULL,6600.00,8100.00,3000.00,6600.00,8100.00,3000.00,0.00,0.00,0.00,0.00,0.00),(6,'cerrado','2025-11-17 01:23:12.444401',1999.00,28999.00,'2025-11-17 01:42:37.867599','',28000.00,1000.00,28999.00,'2025-11-17 01:23:12.445401','2025-11-17 01:42:37.867599',NULL,NULL,0.00,3000.00,3000.00,0.00,0.00,3000.00,0.00,-3000.00,0.00,-3000.00,0.00),(7,'cerrado','2025-11-17 01:42:49.607951',1000.00,31800.00,'2025-11-17 02:57:31.327912','',30800.00,0.00,31800.00,'2025-11-17 01:42:49.608952','2025-11-17 02:57:31.327912',NULL,NULL,0.00,6600.00,3000.00,0.00,0.00,3000.00,0.00,-6600.00,0.00,-6600.00,0.00),(8,'cerrado','2025-11-17 02:57:45.132894',1000.00,51400.00,'2025-11-17 04:01:22.956551','',50400.00,0.00,51400.00,'2025-11-17 02:57:45.134894','2025-11-17 04:01:22.956551',NULL,NULL,0.00,9000.00,9000.00,0.00,0.00,9000.00,0.00,-9000.00,0.00,-9000.00,0.00),(9,'cerrado','2025-11-17 04:15:26.825800',1000.00,1000.00,'2025-11-17 04:16:39.345715','',0.00,0.00,1000.00,'2025-11-17 04:15:26.826800','2025-11-17 04:16:39.345715',NULL,NULL,0.00,3000.00,3000.00,0.00,0.00,3000.00,0.00,-3000.00,0.00,-3000.00,0.00);
/*!40000 ALTER TABLE `caja_turnocaja` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_admin_log`
--

DROP TABLE IF EXISTS `django_admin_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_admin_log` (
  `id` int NOT NULL AUTO_INCREMENT,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint unsigned NOT NULL,
  `change_message` longtext NOT NULL,
  `content_type_id` int DEFAULT NULL,
  `user_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  KEY `django_admin_log_user_id_c564eba6_fk_auth_user_id` (`user_id`),
  CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`),
  CONSTRAINT `django_admin_log_chk_1` CHECK ((`action_flag` >= 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_admin_log`
--

LOCK TABLES `django_admin_log` WRITE;
/*!40000 ALTER TABLE `django_admin_log` DISABLE KEYS */;
/*!40000 ALTER TABLE `django_admin_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_content_type`
--

DROP TABLE IF EXISTS `django_content_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_content_type` (
  `id` int NOT NULL AUTO_INCREMENT,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_content_type`
--

LOCK TABLES `django_content_type` WRITE;
/*!40000 ALTER TABLE `django_content_type` DISABLE KEYS */;
INSERT INTO `django_content_type` VALUES (1,'admin','logentry'),(3,'auth','group'),(2,'auth','permission'),(4,'auth','user'),(6,'authtoken','token'),(7,'authtoken','tokenproxy'),(8,'barbers','barber'),(14,'caja','cierrecaja'),(13,'caja','movimientocaja'),(15,'caja','turnocaja'),(5,'contenttypes','contenttype'),(16,'proveedores','proveedor'),(12,'reservas','reserva'),(11,'servicios','servicio'),(9,'sessions','session'),(10,'tasks','task'),(17,'usuarios','userprofile');
/*!40000 ALTER TABLE `django_content_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_migrations`
--

DROP TABLE IF EXISTS `django_migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_migrations` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=48 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_migrations`
--

LOCK TABLES `django_migrations` WRITE;
/*!40000 ALTER TABLE `django_migrations` DISABLE KEYS */;
INSERT INTO `django_migrations` VALUES (1,'contenttypes','0001_initial','2025-11-16 03:53:02.868441'),(2,'auth','0001_initial','2025-11-16 03:53:03.782283'),(3,'admin','0001_initial','2025-11-16 03:53:03.928316'),(4,'admin','0002_logentry_remove_auto_add','2025-11-16 03:53:03.934317'),(5,'admin','0003_logentry_add_action_flag_choices','2025-11-16 03:53:03.939319'),(6,'contenttypes','0002_remove_content_type_name','2025-11-16 03:53:04.076349'),(7,'auth','0002_alter_permission_name_max_length','2025-11-16 03:53:04.149366'),(8,'auth','0003_alter_user_email_max_length','2025-11-16 03:53:04.167371'),(9,'auth','0004_alter_user_username_opts','2025-11-16 03:53:04.173371'),(10,'auth','0005_alter_user_last_login_null','2025-11-16 03:53:04.233385'),(11,'auth','0006_require_contenttypes_0002','2025-11-16 03:53:04.235385'),(12,'auth','0007_alter_validators_add_error_messages','2025-11-16 03:53:04.242387'),(13,'auth','0008_alter_user_username_max_length','2025-11-16 03:53:04.305401'),(14,'auth','0009_alter_user_last_name_max_length','2025-11-16 03:53:04.368415'),(15,'auth','0010_alter_group_name_max_length','2025-11-16 03:53:04.385419'),(16,'auth','0011_update_proxy_permissions','2025-11-16 03:53:04.391420'),(17,'auth','0012_alter_user_first_name_max_length','2025-11-16 03:53:04.458436'),(18,'authtoken','0001_initial','2025-11-16 03:53:04.552457'),(19,'authtoken','0002_auto_20160226_1747','2025-11-16 03:53:04.567461'),(20,'authtoken','0003_tokenproxy','2025-11-16 03:53:04.570461'),(21,'authtoken','0004_alter_tokenproxy_options','2025-11-16 03:53:04.576463'),(22,'barbers','0001_initial','2025-11-16 03:53:04.599467'),(23,'barbers','0002_barber_delete_servicio','2025-11-16 03:53:04.632475'),(24,'barbers','0003_add_timestamps','2025-11-16 04:02:17.491661'),(25,'barbers','0004_alter_barber_created_at_alter_barber_updated_at','2025-11-16 04:02:17.496661'),(26,'barbers','0005_barber_user','2025-11-16 04:02:17.498661'),(27,'reservas','0001_initial','2025-11-16 04:02:37.414196'),(28,'reservas','0002_remove_reserva_barbero_id_reserva_barbero_and_more','2025-11-16 04:02:37.514170'),(29,'reservas','0003_reserva_fecha_pago_reserva_metodo_pago_and_more','2025-11-16 04:02:37.685522'),(30,'reservas','0004_reserva_estado_pago_alter_reserva_comprobante_and_more','2025-11-16 04:02:37.998841'),(31,'caja','0001_initial','2025-11-16 04:02:38.019846'),(32,'caja','0002_cierrecaja_remove_movimientocaja_created_at_and_more','2025-11-16 04:02:38.600978'),(33,'caja','0003_auto_20251114_0119','2025-11-16 04:02:38.603978'),(34,'caja','0004_agregar_sistema_turnos','2025-11-16 04:02:38.929051'),(35,'proveedores','0001_initial','2025-11-16 04:02:38.982063'),(36,'proveedores','0002_remove_proveedor_proveedores_active_764457_idx_and_more','2025-11-16 04:02:39.117094'),(37,'proveedores','0003_proveedor_direccion_alter_proveedor_tipo','2025-11-16 04:02:39.166105'),(38,'proveedores','0004_alter_proveedor_tipo','2025-11-16 04:02:39.169106'),(39,'servicios','0001_initial','2025-11-16 04:02:39.192111'),(40,'servicios','0002_alter_servicio_options_remove_servicio_imagen_and_more','2025-11-16 04:02:39.489178'),(41,'sessions','0001_initial','2025-11-16 04:02:39.526186'),(42,'tasks','0001_initial','2025-11-16 04:02:39.549191'),(43,'usuarios','0001_initial','2025-11-16 04:02:39.569196'),(44,'usuarios','0002_userprofile_delete_task','2025-11-16 04:02:39.684222'),(47,'caja','0005_agregar_metodos_pago_multiples','2025-11-17 00:37:04.542372');
/*!40000 ALTER TABLE `django_migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_session`
--

DROP TABLE IF EXISTS `django_session`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL,
  PRIMARY KEY (`session_key`),
  KEY `django_session_expire_date_a5c62663` (`expire_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_session`
--

LOCK TABLES `django_session` WRITE;
/*!40000 ALTER TABLE `django_session` DISABLE KEYS */;
/*!40000 ALTER TABLE `django_session` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `proveedores_proveedor`
--

DROP TABLE IF EXISTS `proveedores_proveedor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `proveedores_proveedor` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(200) NOT NULL,
  `company` varchar(200) NOT NULL,
  `email` varchar(254) NOT NULL,
  `phone` varchar(50) NOT NULL,
  `notes` longtext NOT NULL,
  `active` tinyint(1) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `tipo` varchar(50) NOT NULL,
  `direccion` varchar(300) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `proveedores_proveedor`
--

LOCK TABLES `proveedores_proveedor` WRITE;
/*!40000 ALTER TABLE `proveedores_proveedor` DISABLE KEYS */;
/*!40000 ALTER TABLE `proveedores_proveedor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reservas_reserva`
--

DROP TABLE IF EXISTS `reservas_reserva`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reservas_reserva` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `nombre_cliente` varchar(100) NOT NULL,
  `apellido_cliente` varchar(100) NOT NULL,
  `telefono_cliente` varchar(20) NOT NULL,
  `email_cliente` varchar(254) NOT NULL,
  `fecha` date NOT NULL,
  `horario` time(6) NOT NULL,
  `barbero_nombre` varchar(100) NOT NULL,
  `servicios` json NOT NULL,
  `total` decimal(10,2) NOT NULL,
  `seña` decimal(10,2) NOT NULL,
  `duracion_total` int NOT NULL,
  `comprobante` varchar(100) DEFAULT NULL,
  `estado` varchar(20) NOT NULL,
  `fecha_creacion` datetime(6) NOT NULL,
  `fecha_confirmacion` datetime(6) DEFAULT NULL,
  `notas_admin` longtext NOT NULL,
  `barbero_id` int DEFAULT NULL,
  `fecha_pago` datetime(6) DEFAULT NULL,
  `metodo_pago` varchar(20) NOT NULL,
  `saldo_pagado` decimal(10,2) NOT NULL,
  `estado_pago` varchar(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `reservas_reserva_barbero_id_20fe23b5_fk_auth_user_id` (`barbero_id`),
  KEY `reservas_re_fecha_9c6f76_idx` (`fecha`,`barbero_id`),
  KEY `reservas_re_email_c_b373e7_idx` (`email_cliente`),
  KEY `reservas_re_estado_7c17e1_idx` (`estado`),
  KEY `reservas_re_estado__fac4b1_idx` (`estado_pago`),
  CONSTRAINT `reservas_reserva_barbero_id_20fe23b5_fk_auth_user_id` FOREIGN KEY (`barbero_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reservas_reserva`
--

LOCK TABLES `reservas_reserva` WRITE;
/*!40000 ALTER TABLE `reservas_reserva` DISABLE KEYS */;
INSERT INTO `reservas_reserva` VALUES (1,'hoak','juaf','+543873233232','damiancruz@gmail.com','2025-11-20','10:00:00.000000','juan','[{\"id\": 1, \"activo\": true, \"imagen\": \"\", \"nombre\": \"barba\", \"precio\": \"4000.00\", \"cantidad\": 1, \"duracion\": \"60 min\", \"creado_en\": \"2025-11-16T01:44:16.351302-03:00\", \"descripcion\": \"\", \"actualizado_en\": \"2025-11-16T01:44:16.351302-03:00\", \"duracion_display\": \"60 min\"}]',4000.00,1200.00,60,'comprobantes/2025/11/16/web2.png','confirmada','2025-11-16 04:58:33.279520','2025-11-16 05:10:54.969712','',1,'2025-11-16 05:11:53.062000','efectivo',2800.00,'pagado'),(2,'hoak','juaf','+543873233232','damiancruz@gmail.com','2025-11-20','17:00:00.000000','juan','[{\"id\": 1, \"activo\": true, \"imagen\": \"\", \"nombre\": \"barba\", \"precio\": \"4000.00\", \"cantidad\": 3, \"duracion\": \"60 min\", \"creado_en\": \"2025-11-16T01:44:16.351302-03:00\", \"descripcion\": \"\", \"actualizado_en\": \"2025-11-16T01:44:16.351302-03:00\", \"duracion_display\": \"60 min\"}]',12000.00,3600.00,180,'comprobantes/2025/11/16/web2_lPCUgSu.png','confirmada','2025-11-16 05:17:02.309505','2025-11-16 06:32:37.215437','',1,'2025-11-17 01:43:11.116000','efectivo',8400.00,'pagado'),(3,'hoak','juaf','+543873233232','damiancruz@gmail.com','2025-11-19','11:00:00.000000','juan','[{\"id\": 1, \"activo\": true, \"imagen\": \"\", \"nombre\": \"barba\", \"precio\": \"4000.00\", \"cantidad\": 1, \"duracion\": \"60 min\", \"creado_en\": \"2025-11-16T01:44:16.351302-03:00\", \"descripcion\": \"\", \"actualizado_en\": \"2025-11-16T01:44:16.351302-03:00\", \"duracion_display\": \"60 min\"}]',4000.00,1200.00,60,'comprobantes/2025/11/16/web1.png','confirmada','2025-11-16 05:17:26.474635','2025-11-16 06:07:06.239563','',1,'2025-11-16 06:07:20.504000','efectivo',2800.00,'pagado'),(4,'hoak','juaf','+543873233232','damiancruz@gmail.com','2025-11-18','11:00:00.000000','juan','[{\"id\": 1, \"activo\": true, \"imagen\": \"\", \"nombre\": \"barba\", \"precio\": \"4000.00\", \"cantidad\": 1, \"duracion\": \"60 min\", \"creado_en\": \"2025-11-16T01:44:16.351302-03:00\", \"descripcion\": \"\", \"actualizado_en\": \"2025-11-16T01:44:16.351302-03:00\", \"duracion_display\": \"60 min\"}]',4000.00,1200.00,60,'comprobantes/2025/11/16/cadro.png','confirmada','2025-11-16 05:17:54.040593','2025-11-16 06:06:59.656043','',1,'2025-11-16 06:07:17.008000','efectivo',2800.00,'pagado'),(5,'hoak','juaf','+543873233232','damiancruz@gmail.com','2025-11-18','10:00:00.000000','juan','[{\"id\": 3, \"activo\": true, \"imagen\": \"\", \"nombre\": \"cejas\", \"precio\": \"3000.00\", \"cantidad\": 1, \"duracion\": \"30 min\", \"creado_en\": \"2025-11-16T03:09:22.838488-03:00\", \"descripcion\": \"\", \"actualizado_en\": \"2025-11-16T03:09:22.838488-03:00\", \"duracion_display\": \"30 min\"}]',3000.00,900.00,30,'comprobantes/2025/11/16/web1_HLyQkFA.png','confirmada','2025-11-16 06:12:07.840774','2025-11-16 06:29:35.319286','',1,'2025-11-16 06:36:24.325000','mercadopago',2100.00,'pagado'),(6,'hoak','juaf','+543873233232','damiancruz@gmail.com','2025-11-17','09:00:00.000000','juan','[{\"id\": 2, \"activo\": true, \"imagen\": \"\", \"nombre\": \"corte\", \"precio\": \"10000.00\", \"cantidad\": 1, \"duracion\": \"60 min\", \"creado_en\": \"2025-11-16T03:08:52.133702-03:00\", \"descripcion\": \"\", \"actualizado_en\": \"2025-11-16T03:08:52.133702-03:00\", \"duracion_display\": \"60 min\"}]',10000.00,3000.00,60,'comprobantes/2025/11/16/web2_eTDcltQ.png','confirmada','2025-11-16 06:12:32.544024','2025-11-16 06:13:37.434736','',1,'2025-11-16 06:33:00.685000','efectivo',7000.00,'pagado'),(7,'hoak','juaf','+543873233232','damiancruz@gmail.com','2025-11-18','09:00:00.000000','juan','[{\"id\": 2, \"activo\": true, \"imagen\": \"\", \"nombre\": \"corte\", \"precio\": \"10000.00\", \"cantidad\": 1, \"duracion\": \"60 min\", \"creado_en\": \"2025-11-16T03:08:52.133702-03:00\", \"descripcion\": \"\", \"actualizado_en\": \"2025-11-16T03:08:52.133702-03:00\", \"duracion_display\": \"60 min\"}]',10000.00,3000.00,60,'comprobantes/2025/11/16/web2_xX2hgDC.png','confirmada','2025-11-17 00:52:16.046783','2025-11-17 00:52:58.792512','',1,'2025-11-17 01:34:40.935000','efectivo',7000.00,'pagado'),(8,'hoak','juaf','+543873233232','damiancruz@gmail.com','2025-11-21','10:00:00.000000','juan','[{\"id\": 2, \"activo\": true, \"imagen\": \"\", \"nombre\": \"corte\", \"precio\": \"10000.00\", \"cantidad\": 1, \"duracion\": \"60 min\", \"creado_en\": \"2025-11-16T03:08:52.133702-03:00\", \"descripcion\": \"\", \"actualizado_en\": \"2025-11-16T03:08:52.133702-03:00\", \"duracion_display\": \"60 min\"}]',10000.00,3000.00,60,'comprobantes/2025/11/16/cadro_OjtoHcF.png','confirmada','2025-11-17 01:20:36.930266','2025-11-17 01:23:21.786043','',1,'2025-11-17 01:45:58.853000','efectivo',7000.00,'pagado'),(9,'hoak','juaf','+543873233232','damiancruz@gmail.com','2025-11-26','11:00:00.000000','juan','[{\"id\": 2, \"activo\": true, \"imagen\": \"\", \"nombre\": \"corte\", \"precio\": \"10000.00\", \"cantidad\": 1, \"duracion\": \"60 min\", \"creado_en\": \"2025-11-16T03:08:52.133702-03:00\", \"descripcion\": \"\", \"actualizado_en\": \"2025-11-16T03:08:52.133702-03:00\", \"duracion_display\": \"60 min\"}]',10000.00,3000.00,60,'comprobantes/2025/11/16/web1_GEqVNyP.png','confirmada','2025-11-17 01:20:59.968160','2025-11-17 01:21:21.271778','',1,'2025-11-17 01:26:36.010000','efectivo',7000.00,'pagado'),(10,'hoak','juaf','+543873233232','damiancruz@gmail.com','2025-11-20','12:00:00.000000','juan','[{\"id\": 2, \"activo\": true, \"imagen\": \"\", \"nombre\": \"corte\", \"precio\": \"10000.00\", \"cantidad\": 1, \"duracion\": \"60 min\", \"creado_en\": \"2025-11-16T03:08:52.133702-03:00\", \"descripcion\": \"\", \"actualizado_en\": \"2025-11-16T03:08:52.133702-03:00\", \"duracion_display\": \"60 min\"}]',10000.00,3000.00,60,'comprobantes/2025/11/16/cadro_vwpyamH.png','confirmada','2025-11-17 01:55:21.154494','2025-11-17 01:55:36.384913','',1,'2025-11-17 02:57:58.641000','efectivo',7000.00,'pagado'),(11,'hoak','juaf','+543873233232','damiancruz@gmail.com','2025-11-27','10:00:00.000000','juan','[{\"id\": 2, \"activo\": true, \"imagen\": \"\", \"nombre\": \"corte\", \"precio\": \"10000.00\", \"cantidad\": 1, \"duracion\": \"60 min\", \"creado_en\": \"2025-11-16T03:08:52.133702-03:00\", \"descripcion\": \"\", \"actualizado_en\": \"2025-11-16T03:08:52.133702-03:00\", \"duracion_display\": \"60 min\"}]',10000.00,3000.00,60,'comprobantes/2025/11/17/web1.png','confirmada','2025-11-17 03:05:27.180733','2025-11-17 03:08:56.369177','',1,'2025-11-17 03:17:10.637000','efectivo',7000.00,'pagado'),(12,'hoak','juaf','+543873233232','damiancruz@gmail.com','2025-11-21','11:00:00.000000','juan','[{\"id\": 3, \"activo\": true, \"imagen\": \"\", \"nombre\": \"cejas\", \"precio\": \"3000.00\", \"cantidad\": 1, \"duracion\": \"30 min\", \"creado_en\": \"2025-11-16T03:09:22.838488-03:00\", \"descripcion\": \"\", \"actualizado_en\": \"2025-11-16T03:09:22.838488-03:00\", \"duracion_display\": \"30 min\"}]',3000.00,900.00,30,'comprobantes/2025/11/17/cadro.png','confirmada','2025-11-17 03:05:46.767745','2025-11-17 03:06:05.072055','',1,'2025-11-17 03:06:17.822000','efectivo',2100.00,'pagado'),(13,'hoak','juaf','+543873233232','damiancruz@gmail.com','2025-11-26','17:00:00.000000','juan','[{\"id\": 3, \"activo\": true, \"imagen\": \"\", \"nombre\": \"cejas\", \"precio\": \"3000.00\", \"cantidad\": 1, \"duracion\": \"30 min\", \"creado_en\": \"2025-11-16T03:09:22.838488-03:00\", \"descripcion\": \"\", \"actualizado_en\": \"2025-11-16T03:09:22.838488-03:00\", \"duracion_display\": \"30 min\"}]',3000.00,900.00,30,'comprobantes/2025/11/17/web2.png','confirmada','2025-11-17 03:18:22.893216','2025-11-17 03:42:11.916634','',1,'2025-11-17 03:42:24.107000','efectivo',2100.00,'pagado'),(14,'hoak','juaf','+543873233232','damiancruz@gmail.com','2025-11-27','11:00:00.000000','juan','[{\"id\": 2, \"activo\": true, \"imagen\": \"\", \"nombre\": \"corte\", \"precio\": \"10000.00\", \"cantidad\": 1, \"duracion\": \"60 min\", \"creado_en\": \"2025-11-16T03:08:52.133702-03:00\", \"descripcion\": \"\", \"actualizado_en\": \"2025-11-16T03:08:52.133702-03:00\", \"duracion_display\": \"60 min\"}]',10000.00,3000.00,60,'comprobantes/2025/11/17/web2_hEzPj8O.png','confirmada','2025-11-17 03:18:43.922969','2025-11-17 03:19:00.673155','',1,'2025-11-17 03:20:23.725000','efectivo',7000.00,'pagado'),(15,'hoak','juaf','+543873233232','damiancruz@gmail.com','2025-11-19','12:00:00.000000','juan','[{\"id\": 1, \"activo\": true, \"imagen\": \"\", \"nombre\": \"barba\", \"precio\": \"4000.00\", \"cantidad\": 1, \"duracion\": \"60 min\", \"creado_en\": \"2025-11-16T01:44:16.351302-03:00\", \"descripcion\": \"\", \"actualizado_en\": \"2025-11-16T01:44:16.351302-03:00\", \"duracion_display\": \"60 min\"}]',4000.00,1200.00,60,'comprobantes/2025/11/17/web2_xukKxM9.png','confirmada','2025-11-17 03:51:58.398882','2025-11-17 03:53:04.355161','',1,NULL,'',0.00,'parcial'),(16,'hoak','juaf','+543873233232','damiancruz@gmail.com','2025-11-26','10:00:00.000000','juan','[{\"id\": 2, \"activo\": true, \"imagen\": \"\", \"nombre\": \"corte\", \"precio\": \"10000.00\", \"cantidad\": 1, \"duracion\": \"60 min\", \"creado_en\": \"2025-11-16T03:08:52.133702-03:00\", \"descripcion\": \"\", \"actualizado_en\": \"2025-11-16T03:08:52.133702-03:00\", \"duracion_display\": \"60 min\"}]',10000.00,3000.00,60,'comprobantes/2025/11/17/web2_tTGaOM6.png','confirmada','2025-11-17 03:55:03.982436','2025-11-17 04:16:11.424919','',1,NULL,'',0.00,'parcial');
/*!40000 ALTER TABLE `reservas_reserva` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `servicios_servicio`
--

DROP TABLE IF EXISTS `servicios_servicio`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `servicios_servicio` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `precio` decimal(10,2) NOT NULL,
  `duracion` int NOT NULL,
  `activo` tinyint(1) NOT NULL,
  `actualizado_en` datetime(6) NOT NULL,
  `creado_en` datetime(6) NOT NULL,
  `descripcion` longtext,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `servicios_servicio`
--

LOCK TABLES `servicios_servicio` WRITE;
/*!40000 ALTER TABLE `servicios_servicio` DISABLE KEYS */;
INSERT INTO `servicios_servicio` VALUES (1,'barba',4000.00,60,1,'2025-11-16 04:44:16.351302','2025-11-16 04:44:16.351302',''),(2,'corte',10000.00,60,1,'2025-11-16 06:08:52.133702','2025-11-16 06:08:52.133702',''),(3,'cejas',3000.00,30,1,'2025-11-16 06:09:22.838488','2025-11-16 06:09:22.838488','');
/*!40000 ALTER TABLE `servicios_servicio` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tasks_task`
--

DROP TABLE IF EXISTS `tasks_task`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tasks_task` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `title` varchar(200) NOT NULL,
  `description` longtext NOT NULL,
  `done` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tasks_task`
--

LOCK TABLES `tasks_task` WRITE;
/*!40000 ALTER TABLE `tasks_task` DISABLE KEYS */;
/*!40000 ALTER TABLE `tasks_task` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuarios_userprofile`
--

DROP TABLE IF EXISTS `usuarios_userprofile`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuarios_userprofile` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `role` varchar(20) NOT NULL,
  `telefono` varchar(20) NOT NULL,
  `direccion` varchar(300) NOT NULL,
  `fecha_nacimiento` date DEFAULT NULL,
  `avatar` varchar(100) DEFAULT NULL,
  `activo` tinyint(1) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `user_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `user_id` (`user_id`),
  CONSTRAINT `usuarios_userprofile_user_id_e7be0e00_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuarios_userprofile`
--

LOCK TABLES `usuarios_userprofile` WRITE;
/*!40000 ALTER TABLE `usuarios_userprofile` DISABLE KEYS */;
INSERT INTO `usuarios_userprofile` VALUES (1,'cliente','','',NULL,'',1,'2025-11-16 04:09:14.049192','2025-11-16 04:09:14.051193',1),(2,'admin','','',NULL,'',1,'2025-11-16 04:12:39.512073','2025-11-16 04:12:39.516074',2),(6,'barbero','','',NULL,'',1,'2025-11-16 04:55:37.470520','2025-11-16 04:55:37.472521',6),(7,'cliente','','',NULL,'',1,'2025-11-16 04:57:56.297288','2025-11-16 04:57:56.299289',7);
/*!40000 ALTER TABLE `usuarios_userprofile` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-11-17  1:21:29
