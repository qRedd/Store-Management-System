CREATE DATABASE  IF NOT EXISTS `proiect_magazin` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `proiect_magazin`;
-- MySQL dump 10.13  Distrib 8.0.41, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: proiect_magazin
-- ------------------------------------------------------
-- Server version	8.0.41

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
-- Table structure for table `clienti`
--

DROP TABLE IF EXISTS `clienti`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `clienti` (
  `id_client` int NOT NULL AUTO_INCREMENT,
  `nume` varchar(50) DEFAULT NULL,
  `prenume` varchar(50) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `telefon` varchar(15) DEFAULT NULL,
  `adresa` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id_client`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `clienti`
--

LOCK TABLES `clienti` WRITE;
/*!40000 ALTER TABLE `clienti` DISABLE KEYS */;
INSERT INTO `clienti` VALUES (1,'Popescu','Ion','ion.popescu@gmail.com','0722111222','Bucuresti, Sector 6, Bd. Iuliu Maniu 10'),(2,'Ionescu','Maria','maria.ionescu@yahoo.com','0744333444','Cluj-Napoca, Str. Libertatii 5'),(3,'Vasilescu','Andrei','andrei.v@proton.com','0766555666','Timisoara, Bld. Victoriei 22'),(4,'Dumitru','Elena','elena.d@gmail.com','0777888999','Iasi, Str. Pacurari 15'),(5,'Stoica','Alexandru','alex.stoica@outlook.com','0755112233','Brasov, Str. Lunga 100'),(6,'Mihai','Cristina','cris.mihai@gmail.com','0733445566','Sibiu, Str. Principala 1'),(7,'Radu','George','geo.radu@yahoo.com','0722998877','Constanta, Str. Marii 12'),(8,'Stan','Mihaela','mihaela.stan@gmail.com','0766123456','Oradea, Bd. Decebal 30'),(9,'Gheorghe','Paul','paul.gh@firma.ro','0744555666','Craiova, Str. Unirii 8'),(10,'Matei','Oana','oana.matei@gmail.com','0721000111','Galati, Str. Domneasca 50'),(11,'Enache','Vlad','vlad.enache@tech.ro','0755999000','Pitesti, Str. Eroilor 2'),(12,'Lazar','Camelia','cami.lazar@yahoo.com','0733111222','Ploiesti, Bd. Republicii 10'),(13,'Marin','Lucian','lucian.marin@gmail.com','0722333444','Arad, Str. Revolutiei 4'),(14,'Diaconu','Simona','simona.d@yahoo.com','0744222111','Bacau, Str. Marasesti 9'),(15,'Florea','Costin','costin.florea@gmail.com','0766777888','Baia Mare, Bd. Bucuresti 1'),(16,'Nistor','Diana','diana.n@outlook.com','0755444333','Buzau, Str. Unirii 14'),(17,'Dobre','Stefan','stefan.dobre@gmail.com','0721999888','Suceava, Str. Stefan cel Mare 3'),(18,'Oprea','Adrian','adi.oprea@yahoo.com','0733555777','Botosani, Calea Nationala 20'),(19,'Manole','Roxana','roxy.m@gmail.com','0744111000','Satu Mare, Str. Careiului 7'),(20,'Stanciu','Florin','florin.stanciu@proton.com','0766222333','Ramnicu Valcea, Calea lui Traian 5'),(21,'Toma','Alina','alina.toma@gmail.com','0722444555','Targu Mures, Str. Gheorghe Doja 12'),(22,'Voicu','Victor','victor.v@yahoo.com','0733666888','Focsani, Bd. Unirii 33'),(23,'Albu','Daniela','dana.albu@gmail.com','0755888999','Piatra Neamt, Str. Decebal 2'),(24,'Serban','Marius','marius.s@firma.ro','0744000111','Braila, Calea Calarasilor 10'),(25,'Ungureanu','Ioana','ioana.u@gmail.com','0721333222','Targoviste, Str. Domneasca 8'),(26,'Munteanu','Razvan','razvan.m@yahoo.com','0766444555','Alba Iulia, Bd. Transilvaniei 1'),(27,'Rus','Gabriela','gabi.rus@outlook.com','0755777666','Zalau, Bd. Mihai Viteazul 4'),(28,'Cojocaru','Emil','emil.c@gmail.com','0733222444','Slatina, Str. Ecaterina Teodoroiu 6'),(29,'Preda','Nicoleta','nico.preda@gmail.com','0744999888','Tulcea, Str. Babadag 15'),(30,'Dragan','Silviu','silviu.dragan@yahoo.com','0722111555','Giurgiu, Str. Bucuresti 20');
/*!40000 ALTER TABLE `clienti` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `comenzi`
--

DROP TABLE IF EXISTS `comenzi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `comenzi` (
  `id_comanda` int NOT NULL AUTO_INCREMENT,
  `id_client` int NOT NULL,
  `id_produs` int NOT NULL,
  `cantitate` int DEFAULT '1',
  `data_plasarii` datetime DEFAULT CURRENT_TIMESTAMP,
  `status_comanda` enum('In procesare','Expediata','Livrata','Anulata') DEFAULT 'In procesare',
  `metoda_plata` enum('Card','Ramburs','OP') DEFAULT 'Ramburs',
  PRIMARY KEY (`id_comanda`),
  KEY `FK_Comenzi_Clienti` (`id_client`),
  KEY `FK_Comenzi_Produse` (`id_produs`),
  CONSTRAINT `FK_Comenzi_Clienti` FOREIGN KEY (`id_client`) REFERENCES `clienti` (`id_client`) ON DELETE CASCADE,
  CONSTRAINT `FK_Comenzi_Produse` FOREIGN KEY (`id_produs`) REFERENCES `produse` (`id_produs`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `comenzi`
--

LOCK TABLES `comenzi` WRITE;
/*!40000 ALTER TABLE `comenzi` DISABLE KEYS */;
INSERT INTO `comenzi` VALUES (1,1,2,1,'2025-01-05 10:30:00','Livrata','Card'),(2,2,5,1,'2025-01-08 14:20:00','Livrata','Ramburs'),(3,3,13,1,'2025-01-12 09:15:00','Expediata','OP'),(4,4,7,1,'2025-01-15 11:00:00','In procesare','Card'),(5,5,1,1,'2025-01-20 16:45:00','Anulata','Ramburs'),(6,6,11,2,'2025-02-01 10:00:00','Livrata','Card'),(7,7,15,1,'2025-02-03 12:30:00','Livrata','Card'),(8,8,3,1,'2025-02-10 08:45:00','Expediata','Ramburs'),(9,9,14,2,'2025-02-14 18:20:00','In procesare','OP'),(10,10,8,1,'2025-02-15 09:10:00','Livrata','Card'),(11,11,12,1,'2025-02-20 14:50:00','Livrata','Card'),(12,12,4,1,'2025-02-25 11:15:00','In procesare','OP'),(13,13,20,1,'2025-03-01 13:00:00','Livrata','Card'),(14,14,9,1,'2025-03-05 15:30:00','Anulata','Ramburs'),(15,15,25,1,'2025-03-10 10:20:00','Expediata','Card'),(16,16,6,1,'2025-03-12 17:00:00','Livrata','Ramburs'),(17,17,18,1,'2025-03-15 09:30:00','In procesare','Card'),(18,18,2,1,'2025-04-01 11:45:00','Livrata','OP'),(19,19,30,1,'2025-04-05 14:10:00','In procesare','Card'),(20,20,1,1,'2025-04-10 16:20:00','Expediata','Ramburs'),(21,21,22,1,'2025-04-12 10:05:00','Livrata','Card'),(22,22,10,1,'2025-04-15 13:50:00','Livrata','Card'),(23,23,28,1,'2025-04-20 09:00:00','Anulata','Ramburs'),(24,24,19,2,'2025-04-25 15:00:00','In procesare','OP'),(25,25,29,1,'2025-05-01 08:30:00','Livrata','Card'),(26,26,17,1,'2025-05-05 12:00:00','Expediata','Card'),(27,27,26,1,'2025-05-10 16:45:00','Livrata','Ramburs'),(28,28,21,2,'2025-05-15 11:30:00','In procesare','Card'),(29,29,24,1,'2025-05-20 09:15:00','Livrata','OP');
/*!40000 ALTER TABLE `comenzi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `produse`
--

DROP TABLE IF EXISTS `produse`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `produse` (
  `id_produs` int NOT NULL AUTO_INCREMENT,
  `denumire` varchar(100) DEFAULT NULL,
  `pret` decimal(19,4) DEFAULT NULL,
  `categorie` varchar(50) DEFAULT NULL,
  `descriere` text,
  `stoc` int DEFAULT NULL,
  PRIMARY KEY (`id_produs`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `produse`
--

LOCK TABLES `produse` WRITE;
/*!40000 ALTER TABLE `produse` DISABLE KEYS */;
INSERT INTO `produse` VALUES (1,'Laptop Lenovo Legion 5',4800.0000,'Laptop','AMD Ryzen 7, RTX 3060, 16GB RAM',8),(2,'Laptop Apple MacBook Air M2',5999.9900,'Laptop','13.6 inch, 8GB RAM, 256GB SSD',13),(3,'Laptop ASUS TUF Gaming F15',3900.5000,'Laptop','Intel i5, GTX 1650, 144Hz',19),(4,'Laptop Dell XPS 13 Plus',8500.0000,'Laptop','OLED 3.5K, i7-1260p, 32GB RAM',5),(5,'Laptop HP Pavilion 15',2600.0000,'Laptop','Office use, i5, 512GB SSD',13),(6,'Laptop Acer Nitro 5',3200.0000,'Laptop','Budget Gaming, i5, GTX 1650',20),(7,'Laptop MSI Katana',5200.0000,'Laptop','i7 12th Gen, RTX 3050 Ti',7),(8,'Laptop MacBook Pro 14',11000.0000,'Laptop','M2 Pro, 16GB RAM, 512GB SSD',4),(9,'Mouse Logitech G502',350.0000,'Periferice','Senzor Hero 25K, Wireless',45),(10,'Tastatura Redragon Kumara',250.0000,'Periferice','Mecanica, Switch Blue, RGB',30),(11,'Casti HyperX Cloud II',450.0000,'Periferice','Surround 7.1, Rosu',20),(12,'Mouse Razer Basilisk',299.9900,'Periferice','Ergonomic, Bluetooth',18),(13,'Webcam Logitech C920',380.0000,'Periferice','Full HD 1080p, Stereo Audio',25),(14,'Tastatura Corsair K70',800.0000,'Periferice','Premium, Cherry MX Red',10),(15,'Microfon Blue Yeti',650.0000,'Periferice','USB, Streaming, Black',12),(16,'Mousepad SteelSeries QcK',80.0000,'Periferice','Large, Cloth, Black',100),(17,'SSD Samsung 970 EVO 1TB',420.0000,'Componente','NVMe M.2, 3500MB/s',40),(18,'Procesor Intel i5-13600K',1650.0000,'Componente','LGA1700, 14 Core, 5.1GHz',12),(19,'Placa Video RTX 4060',1800.0000,'Componente','8GB GDDR6, DLSS 3.0',7),(20,'RAM Corsair 32GB DDR5',550.0000,'Componente','5600MHz Kit Dual Channel',22),(21,'Sursa Seasonic 750W',450.0000,'Componente','Gold 80+, Modulara',15),(22,'Carcasa NZXT H510',350.0000,'Componente','Mid Tower, White, Tempered Glass',10),(23,'HDD Seagate Barracuda 2TB',280.0000,'Componente','7200rpm, SATA 3',35),(24,'Cooler CPU Noctua NH-D15',480.0000,'Componente','Silent, Dual Fan',9),(25,'Monitor LG UltraGear 27',1200.0000,'Monitor','IPS, 144Hz, 1ms, G-Sync',10),(26,'Monitor Dell Ultrasharp 24',950.0000,'Monitor','IPS, USB-C, Color Accurate',8),(27,'Monitor Samsung Odyssey G5',1300.0000,'Monitor','Curved, 144Hz, VA Panel',6),(28,'Monitor BenQ ZOWIE XL2411K',1100.0000,'Monitor','TN, 144Hz, DyAc for CS:GO',11),(29,'Monitor Philips Office 22',450.0000,'Monitor','Full HD, 75Hz, Low Blue Light',20),(30,'Monitor ASUS ProArt 27',2100.0000,'Monitor','4K, 100% sRGB, Designer',3);
/*!40000 ALTER TABLE `produse` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-01-01 19:28:00
