CREATE DATABASE  IF NOT EXISTS `grupo06_sistema_restaurante` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `grupo06_sistema_restaurante`;
-- MySQL dump 10.13  Distrib 8.0.30, for Win64 (x86_64)
--
-- Host: localhost    Database: grupo06_sistema_restaurante
-- ------------------------------------------------------
-- Server version	8.0.30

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
-- Table structure for table `catalogo`
--

DROP TABLE IF EXISTS `catalogo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `catalogo` (
  `idCatalogo` int NOT NULL AUTO_INCREMENT,
  `descripcion` text,
  `estado` varchar(45) DEFAULT '1',
  PRIMARY KEY (`idCatalogo`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `catalogo`
--

LOCK TABLES `catalogo` WRITE;
/*!40000 ALTER TABLE `catalogo` DISABLE KEYS */;
INSERT INTO `catalogo` VALUES (1,'Estado Mesa','1'),(2,'Categoría Plato','1'),(3,'Estado Pedido','1'),(4,'Método Pago','1'),(5,'Unidad de Medida','1');
/*!40000 ALTER TABLE `catalogo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `datacatalogo`
--

DROP TABLE IF EXISTS `datacatalogo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `datacatalogo` (
  `idDataCatalogo` int NOT NULL AUTO_INCREMENT,
  `descripcion` text,
  `estado` varchar(45) DEFAULT '1',
  `idCatalogo` int NOT NULL,
  PRIMARY KEY (`idDataCatalogo`),
  KEY `idCatalogo` (`idCatalogo`),
  CONSTRAINT `datacatalogo_ibfk_1` FOREIGN KEY (`idCatalogo`) REFERENCES `catalogo` (`idCatalogo`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `datacatalogo`
--

LOCK TABLES `datacatalogo` WRITE;
/*!40000 ALTER TABLE `datacatalogo` DISABLE KEYS */;
INSERT INTO `datacatalogo` VALUES (1,'Disponible','1',1),(2,'Ocupada','1',1),(3,'Reservada','1',1),(4,'Entradas','1',2),(5,'Platos de Fondo','1',2),(6,'Bebidas','1',2),(7,'En Proceso','1',3),(8,'Servido','1',3),(9,'Pagado','1',3),(10,'Efectivo','1',4),(11,'Tarjeta Crédito/Débito','1',4),(12,'Yape','1',4),(13,'Plin','1',4),(14,'Transferencia','1',4),(15,'Unidad (und)','1',5),(16,'Kilogramo (kg)','1',5),(17,'Gramo (g)','1',5),(18,'Litro (L)','1',5),(19,'Mililitro (ml)','1',5);
/*!40000 ALTER TABLE `datacatalogo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `detalle_pedido`
--

DROP TABLE IF EXISTS `detalle_pedido`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `detalle_pedido` (
  `idDetalle` int NOT NULL AUTO_INCREMENT,
  `idPedido` int NOT NULL,
  `idPlato` int NOT NULL,
  `cantidad` int NOT NULL,
  `precioUnitario` decimal(10,2) NOT NULL,
  `subtotal` decimal(10,2) NOT NULL,
  PRIMARY KEY (`idDetalle`),
  KEY `idPedido` (`idPedido`),
  KEY `idPlato` (`idPlato`),
  CONSTRAINT `detalle_pedido_ibfk_1` FOREIGN KEY (`idPedido`) REFERENCES `pedido` (`idPedido`),
  CONSTRAINT `detalle_pedido_ibfk_2` FOREIGN KEY (`idPlato`) REFERENCES `plato` (`idPlato`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detalle_pedido`
--

LOCK TABLES `detalle_pedido` WRITE;
/*!40000 ALTER TABLE `detalle_pedido` DISABLE KEYS */;
INSERT INTO `detalle_pedido` VALUES (1,1,1,1,38.00,38.00),(2,1,3,1,45.00,45.00),(3,2,2,1,22.00,22.00),(4,2,1,1,38.00,38.00),(5,3,4,2,42.00,84.00);
/*!40000 ALTER TABLE `detalle_pedido` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ingrediente`
--

DROP TABLE IF EXISTS `ingrediente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ingrediente` (
  `idIngrediente` int NOT NULL AUTO_INCREMENT,
  `idUnidadMedida` int NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `stockActual` decimal(10,2) NOT NULL DEFAULT '0.00',
  `stockMinimo` decimal(10,2) NOT NULL DEFAULT '5.00',
  PRIMARY KEY (`idIngrediente`),
  KEY `idUnidadMedida` (`idUnidadMedida`),
  CONSTRAINT `ingrediente_ibfk_1` FOREIGN KEY (`idUnidadMedida`) REFERENCES `datacatalogo` (`idDataCatalogo`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ingrediente`
--

LOCK TABLES `ingrediente` WRITE;
/*!40000 ALTER TABLE `ingrediente` DISABLE KEYS */;
INSERT INTO `ingrediente` VALUES (1,16,'Pescado Corvina / Perico',15.00,5.00),(2,17,'Limón Sutil',500.00,100.00),(3,16,'Carne de Res (Lomo)',20.00,6.00),(4,16,'Arroz Extra',50.00,15.00),(5,18,'Maíz Morado',30.00,10.00);
/*!40000 ALTER TABLE `ingrediente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `mesa`
--

DROP TABLE IF EXISTS `mesa`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mesa` (
  `idMesa` int NOT NULL AUTO_INCREMENT,
  `idEstadoMesa` int NOT NULL,
  `numeroMesa` varchar(10) NOT NULL,
  `capacidad` int DEFAULT '4',
  `ubicacion` varchar(50) DEFAULT 'Salón Principal',
  PRIMARY KEY (`idMesa`),
  KEY `idEstadoMesa` (`idEstadoMesa`),
  CONSTRAINT `mesa_ibfk_1` FOREIGN KEY (`idEstadoMesa`) REFERENCES `datacatalogo` (`idDataCatalogo`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mesa`
--

LOCK TABLES `mesa` WRITE;
/*!40000 ALTER TABLE `mesa` DISABLE KEYS */;
INSERT INTO `mesa` VALUES (1,1,'MESA-01',2,'Terraza'),(2,2,'MESA-02',4,'Salón Principal'),(3,1,'MESA-03',6,'VIP'),(4,2,'MESA-04',4,'Salón Principal'),(5,3,'MESA-05',8,'Terraza');
/*!40000 ALTER TABLE `mesa` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `mesero`
--

DROP TABLE IF EXISTS `mesero`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mesero` (
  `idMesero` int NOT NULL AUTO_INCREMENT,
  `idUsuario` int NOT NULL,
  `codigoMesero` varchar(20) NOT NULL,
  `turno` varchar(20) DEFAULT 'Mañana',
  `estado` varchar(45) DEFAULT '1',
  PRIMARY KEY (`idMesero`),
  KEY `idUsuario` (`idUsuario`),
  CONSTRAINT `mesero_ibfk_1` FOREIGN KEY (`idUsuario`) REFERENCES `usuario` (`idUsuario`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mesero`
--

LOCK TABLES `mesero` WRITE;
/*!40000 ALTER TABLE `mesero` DISABLE KEYS */;
INSERT INTO `mesero` VALUES (1,2,'MES-001','Tarde','1'),(2,3,'MES-002','Noche','1'),(3,1,'MES-003','Mañana','1'),(4,4,'MES-004','Tarde','1'),(5,5,'MES-005','Noche','1');
/*!40000 ALTER TABLE `mesero` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `opcion`
--

DROP TABLE IF EXISTS `opcion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `opcion` (
  `idOpcion` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(45) DEFAULT NULL,
  `estado` varchar(45) DEFAULT '1',
  `ruta` text,
  `tipo` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`idOpcion`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `opcion`
--

LOCK TABLES `opcion` WRITE;
/*!40000 ALTER TABLE `opcion` DISABLE KEYS */;
INSERT INTO `opcion` VALUES (1,'Gestión Usuarios','1','crudUsuario','1'),(2,'Platos y Bebidas','1','crudPlato','1'),(3,'Comandas','1','registroComanda','1'),(4,'Control Mesas','1','controlMesas','1'),(5,'Cierre Caja','1','cierreCaja','1');
/*!40000 ALTER TABLE `opcion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pedido`
--

DROP TABLE IF EXISTS `pedido`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pedido` (
  `idPedido` int NOT NULL AUTO_INCREMENT,
  `idMesa` int NOT NULL,
  `idMesero` int NOT NULL,
  `idEstadoPedido` int NOT NULL,
  `fechaHora` datetime DEFAULT CURRENT_TIMESTAMP,
  `total` decimal(10,2) DEFAULT '0.00',
  PRIMARY KEY (`idPedido`),
  KEY `idMesa` (`idMesa`),
  KEY `idMesero` (`idMesero`),
  KEY `idEstadoPedido` (`idEstadoPedido`),
  CONSTRAINT `pedido_ibfk_1` FOREIGN KEY (`idMesa`) REFERENCES `mesa` (`idMesa`),
  CONSTRAINT `pedido_ibfk_2` FOREIGN KEY (`idMesero`) REFERENCES `mesero` (`idMesero`),
  CONSTRAINT `pedido_ibfk_3` FOREIGN KEY (`idEstadoPedido`) REFERENCES `datacatalogo` (`idDataCatalogo`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pedido`
--

LOCK TABLES `pedido` WRITE;
/*!40000 ALTER TABLE `pedido` DISABLE KEYS */;
INSERT INTO `pedido` VALUES (1,2,1,7,'2026-03-18 13:00:00',83.00),(2,4,2,8,'2026-03-18 13:15:00',60.00),(3,1,1,9,'2026-03-18 12:30:00',105.00),(4,5,3,7,'2026-03-18 14:00:00',42.00),(5,3,2,9,'2026-03-18 11:45:00',128.00);
/*!40000 ALTER TABLE `pedido` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `plato`
--

DROP TABLE IF EXISTS `plato`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `plato` (
  `idPlato` int NOT NULL AUTO_INCREMENT,
  `idCategoria` int NOT NULL,
  `codigo` varchar(20) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `precio` decimal(10,2) NOT NULL,
  `estado` varchar(45) DEFAULT '1',
  PRIMARY KEY (`idPlato`),
  KEY `idCategoria` (`idCategoria`),
  CONSTRAINT `plato_ibfk_1` FOREIGN KEY (`idCategoria`) REFERENCES `datacatalogo` (`idDataCatalogo`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `plato`
--

LOCK TABLES `plato` WRITE;
/*!40000 ALTER TABLE `plato` DISABLE KEYS */;
INSERT INTO `plato` VALUES (1,4,'ENT-01','Cebiche Clásico',38.00,'1'),(2,4,'ENT-02','Causa Rellena de Pollo',22.00,'1'),(3,5,'PLT-01','Lomo Saltado Tradicional',45.00,'1'),(4,5,'PLT-02','Arroz con Mariscos',42.00,'1'),(5,6,'BEB-01','Chicha Morada 1L',18.00,'1');
/*!40000 ALTER TABLE `plato` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reserva`
--

DROP TABLE IF EXISTS `reserva`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reserva` (
  `idReserva` int NOT NULL AUTO_INCREMENT,
  `idUsuario` int NOT NULL,
  `idMesa` int NOT NULL,
  `idEstadoReserva` int NOT NULL,
  `fechaReserva` datetime NOT NULL,
  `numeroPersonas` int NOT NULL,
  PRIMARY KEY (`idReserva`),
  KEY `idUsuario` (`idUsuario`),
  KEY `idMesa` (`idMesa`),
  KEY `idEstadoReserva` (`idEstadoReserva`),
  CONSTRAINT `reserva_ibfk_1` FOREIGN KEY (`idUsuario`) REFERENCES `usuario` (`idUsuario`),
  CONSTRAINT `reserva_ibfk_2` FOREIGN KEY (`idMesa`) REFERENCES `mesa` (`idMesa`),
  CONSTRAINT `reserva_ibfk_3` FOREIGN KEY (`idEstadoReserva`) REFERENCES `datacatalogo` (`idDataCatalogo`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reserva`
--

LOCK TABLES `reserva` WRITE;
/*!40000 ALTER TABLE `reserva` DISABLE KEYS */;
INSERT INTO `reserva` VALUES (1,5,3,1,'2026-03-20 20:00:00',6),(2,4,1,2,'2026-03-21 13:30:00',2),(3,2,2,1,'2026-03-22 21:00:00',4),(4,3,5,3,'2026-03-23 14:00:00',8),(5,1,4,1,'2026-03-24 19:30:00',4);
/*!40000 ALTER TABLE `reserva` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rol`
--

DROP TABLE IF EXISTS `rol`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rol` (
  `idRol` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(45) DEFAULT NULL,
  `estado` varchar(45) DEFAULT '1',
  PRIMARY KEY (`idRol`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rol`
--

LOCK TABLES `rol` WRITE;
/*!40000 ALTER TABLE `rol` DISABLE KEYS */;
INSERT INTO `rol` VALUES (1,'Administrador','1'),(2,'Mesero','1'),(3,'Cajero','1'),(4,'Cocinero','1'),(5,'Cliente','1');
/*!40000 ALTER TABLE `rol` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rol_has_opcion`
--

DROP TABLE IF EXISTS `rol_has_opcion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rol_has_opcion` (
  `idrol` int NOT NULL,
  `idopcion` int NOT NULL,
  PRIMARY KEY (`idrol`,`idopcion`),
  KEY `idopcion` (`idopcion`),
  CONSTRAINT `rol_has_opcion_ibfk_1` FOREIGN KEY (`idrol`) REFERENCES `rol` (`idRol`),
  CONSTRAINT `rol_has_opcion_ibfk_2` FOREIGN KEY (`idopcion`) REFERENCES `opcion` (`idOpcion`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rol_has_opcion`
--

LOCK TABLES `rol_has_opcion` WRITE;
/*!40000 ALTER TABLE `rol_has_opcion` DISABLE KEYS */;
INSERT INTO `rol_has_opcion` VALUES (1,1),(1,2),(2,3),(2,4),(3,5);
/*!40000 ALTER TABLE `rol_has_opcion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuario`
--

DROP TABLE IF EXISTS `usuario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuario` (
  `idUsuario` int NOT NULL AUTO_INCREMENT,
  `nombres` varchar(100) DEFAULT NULL,
  `apellidos` varchar(100) DEFAULT NULL,
  `dni` varchar(8) DEFAULT NULL,
  `login` varchar(15) DEFAULT NULL,
  `password` varchar(200) DEFAULT NULL,
  `correo` varchar(45) DEFAULT NULL,
  `fechaRegistro` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`idUsuario`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuario`
--

LOCK TABLES `usuario` WRITE;
/*!40000 ALTER TABLE `usuario` DISABLE KEYS */;
INSERT INTO `usuario` VALUES (1,'Administrador','Restobar','11223344','admin','$2a$10$AEHJ2pMn4iZc7J3gxDAV4e6NeVIHZ/OV06Mu4WymMEez385y2OVIW','admin@restobar.com','2026-01-01 08:00:00'),(2,'Carlos','Mendoza','22334455','cmendoza','$2a$10$AEHJ2pMn4iZc7J3gxDAV4e6NeVIHZ/OV06Mu4WymMEez385y2OVIW','cmendoza@restobar.com','2026-01-02 08:00:00'),(3,'Sofía','Vargas','33445566','svargas','$2a$10$AEHJ2pMn4iZc7J3gxDAV4e6NeVIHZ/OV06Mu4WymMEez385y2OVIW','svargas@restobar.com','2026-01-03 08:00:00'),(4,'Luis','Ramirez','44556677','lramirez','$2a$10$AEHJ2pMn4iZc7J3gxDAV4e6NeVIHZ/OV06Mu4WymMEez385y2OVIW','lramirez@gmail.com','2026-01-04 08:00:00'),(5,'Andrea','Paredes','55667788','aparedes','$2a$10$AEHJ2pMn4iZc7J3gxDAV4e6NeVIHZ/OV06Mu4WymMEez385y2OVIW','aparedes@gmail.com','2026-01-05 08:00:00');
/*!40000 ALTER TABLE `usuario` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuario_has_rol`
--

DROP TABLE IF EXISTS `usuario_has_rol`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuario_has_rol` (
  `idUsuario` int NOT NULL,
  `idRol` int NOT NULL,
  PRIMARY KEY (`idUsuario`,`idRol`),
  KEY `idRol` (`idRol`),
  CONSTRAINT `usuario_has_rol_ibfk_1` FOREIGN KEY (`idUsuario`) REFERENCES `usuario` (`idUsuario`),
  CONSTRAINT `usuario_has_rol_ibfk_2` FOREIGN KEY (`idRol`) REFERENCES `rol` (`idRol`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuario_has_rol`
--

LOCK TABLES `usuario_has_rol` WRITE;
/*!40000 ALTER TABLE `usuario_has_rol` DISABLE KEYS */;
INSERT INTO `usuario_has_rol` VALUES (1,1),(2,2),(3,2),(4,3),(5,5);
/*!40000 ALTER TABLE `usuario_has_rol` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-12 16:23:34
