/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19  Distrib 10.11.16-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: banco_jogos
-- ------------------------------------------------------
-- Server version	10.11.16-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `banco_jogos`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `banco_jogos` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */;

USE `banco_jogos`;

--
-- Table structure for table `console`
--

DROP TABLE IF EXISTS `console`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `console` (
  `id_console` int(11) NOT NULL AUTO_INCREMENT,
  `nome` varchar(60) NOT NULL,
  `ano` smallint(6) NOT NULL,
  `fabricante` varchar(60) NOT NULL,
  `altura_mm` decimal(5,1) DEFAULT NULL CHECK (`altura_mm` > 0),
  `largura_mm` decimal(5,1) DEFAULT NULL CHECK (`largura_mm` > 0),
  `espessura_mm` decimal(4,1) DEFAULT NULL CHECK (`espessura_mm` > 0),
  PRIMARY KEY (`id_console`),
  UNIQUE KEY `uq_console_nome` (`nome`),
  CONSTRAINT `ck_console_ano` CHECK (`ano` between 1970 and 2100)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `console`
--

LOCK TABLES `console` WRITE;
/*!40000 ALTER TABLE `console` DISABLE KEYS */;
INSERT INTO `console` VALUES
(1,'Super Nintendo',1990,'Nintendo',178.0,127.0,38.0),
(2,'Mega Drive',1988,'Sega',205.0,140.0,22.0),
(3,'PlayStation 2',2000,'Sony',190.0,135.0,14.0),
(4,'GameCube',2001,'Nintendo',190.0,135.0,14.0),
(5,'Xbox 360',2005,'Microsoft',187.0,133.0,14.0),
(6,'PlayStation 3',2006,'Sony',170.0,135.0,14.0),
(7,'Wii',2006,'Nintendo',190.0,135.0,14.0),
(8,'PlayStation 4',2013,'Sony',170.0,135.0,12.0),
(9,'Nintendo Switch',2017,'Nintendo',170.0,105.0,11.0),
(10,'PlayStation 5',2020,'Sony',170.0,135.0,12.0),
(11,'Xbox One',2013,'Microsoft',171.0,135.0,12.0),
(12,'Nintendo DS',2004,'Nintendo',125.0,135.0,14.0);
/*!40000 ALTER TABLE `console` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `desenvolvedora`
--

DROP TABLE IF EXISTS `desenvolvedora`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `desenvolvedora` (
  `id_desenvolvedora` int(11) NOT NULL AUTO_INCREMENT,
  `nome` varchar(80) NOT NULL,
  `ainda_existe` tinyint(1) NOT NULL DEFAULT 1,
  `descricao` text DEFAULT NULL,
  PRIMARY KEY (`id_desenvolvedora`),
  UNIQUE KEY `uq_desenvolvedora_nome` (`nome`)
) ENGINE=InnoDB AUTO_INCREMENT=104 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `desenvolvedora`
--

LOCK TABLES `desenvolvedora` WRITE;
/*!40000 ALTER TABLE `desenvolvedora` DISABLE KEYS */;
INSERT INTO `desenvolvedora` VALUES
(16,'Naughty Dog',1,'Estúdio da Sony criador de Crash Bandicoot, Uncharted e The Last of Us.'),
(21,'Bungie',1,'Estúdio americano criador de Halo e Destiny.'),
(22,'Epic Games',1,'Criadora da Unreal Engine, de Gears of War e Fortnite.'),
(27,'Nintendo EPD',1,NULL),
(28,'PlatinumGames',1,NULL),
(29,'Virtuos',1,NULL),
(30,'Beenox',1,NULL),
(32,'DICE',1,NULL),
(33,'Spiders',1,NULL),
(34,'High Moon Studios',1,NULL),
(35,'Rocksteady Studios',1,'Estúdio britânico da série Batman: Arkham.'),
(36,'NetherRealm Studios',1,'Estúdio da Warner Bros. de Mortal Kombat e Injustice.'),
(37,'Rare',1,NULL),
(38,'4J Studios',1,NULL),
(39,'Mojang Studios',1,NULL),
(40,'Team Dakota',0,'Estúdio da Microsoft criador de Project Spark, fechado em 2016.'),
(41,'TT Games',1,'Estúdio britânico dos jogos LEGO (Traveller\'s Tales).'),
(42,'Ubisoft Montpellier',1,NULL),
(43,'Ubisoft Montreal',1,'Maior estúdio da Ubisoft, de Assassin\'s Creed, Far Cry e Rainbow Six.'),
(44,'EA Vancouver',1,'Estúdio da Electronic Arts no Canadá (antes chamado EA Canada), responsável por FIFA e EA Sports UFC.'),
(49,'PES Productions',1,NULL),
(51,'Ubisoft Quebec',1,NULL),
(52,'Turtle Rock Studios',1,NULL),
(53,'The Coalition',1,NULL),
(54,'Ubisoft Toronto',1,NULL),
(55,'Polyphony Digital',1,'Estúdio da Sony criador de Gran Turismo.'),
(59,'Team Ninja',1,'Estúdio da Koei Tecmo de Ninja Gaiden e Dead or Alive.'),
(61,'Obsidian Entertainment',1,NULL),
(62,'Eidos-Montréal',1,NULL),
(63,'Treyarch',1,NULL),
(64,'Infinity Ward',1,'Estúdio que criou Call of Duty.'),
(65,'Zindagi Games',1,NULL),
(66,'Midway Games',0,'Criadora original de Mortal Kombat, faliu em 2009.'),
(70,'Kojima Productions',1,NULL),
(71,'Respawn Entertainment',1,NULL),
(72,'Bluepoint Games',1,NULL),
(73,'Criterion Games',1,NULL),
(74,'Rockstar North',1,NULL),
(75,'Capcom',1,NULL),
(77,'Gearbox Software',1,NULL),
(83,'FUN Labs',1,NULL),
(84,'Terminal Reality',0,'Estúdio americano de Kinect Star Wars, encerrado em 2013.'),
(85,'Sumo Digital',1,NULL),
(87,'Frontier Developments',1,NULL),
(88,'Harmonix',1,NULL),
(89,'Ubisoft Paris',1,NULL),
(91,'FarSight Studios',1,NULL),
(95,'Sledgehammer Games',1,NULL),
(98,'Toys for Bob',1,NULL);
/*!40000 ALTER TABLE `desenvolvedora` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_desenvolvedora_before_delete
BEFORE DELETE ON desenvolvedora
FOR EACH ROW
BEGIN
    IF EXISTS (SELECT 1 FROM jogo_desenvolvedora
               WHERE id_desenvolvedora = OLD.id_desenvolvedora) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Desenvolvedora possui jogos. Use sp_encerrar_desenvolvedora.';
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `jogo`
--

DROP TABLE IF EXISTS `jogo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `jogo` (
  `id_jogo` int(11) NOT NULL AUTO_INCREMENT,
  `nome` varchar(120) NOT NULL,
  `franquia` varchar(80) DEFAULT NULL,
  `ano` smallint(6) NOT NULL,
  `tipo_caixa` enum('Plástica','Papelão','Steelbook','Colecionador','Cartucho avulso') NOT NULL DEFAULT 'Plástica',
  `descricao` text DEFAULT NULL,
  `retrocompativel` tinyint(1) NOT NULL DEFAULT 0,
  `imagem_capa` varchar(255) DEFAULT NULL,
  `imagem_lombada` varchar(255) DEFAULT NULL,
  `id_console` int(11) NOT NULL,
  `imagem_contracapa` varchar(255) DEFAULT NULL,
  `altura_mm` decimal(5,1) DEFAULT NULL CHECK (`altura_mm` > 0),
  `espessura_mm` decimal(4,1) DEFAULT NULL CHECK (`espessura_mm` > 0),
  `prateleira` tinyint(4) DEFAULT NULL CHECK (`prateleira` between 0 and 20),
  `posicao` smallint(6) DEFAULT NULL CHECK (`posicao` > 0),
  PRIMARY KEY (`id_jogo`),
  UNIQUE KEY `uq_jogo_console` (`nome`,`id_console`),
  KEY `fk_jogo_console` (`id_console`),
  KEY `idx_jogo_franquia` (`franquia`),
  KEY `idx_jogo_ano` (`ano`),
  KEY `idx_jogo_lugar` (`prateleira`,`posicao`),
  CONSTRAINT `fk_jogo_console` FOREIGN KEY (`id_console`) REFERENCES `console` (`id_console`) ON UPDATE CASCADE,
  CONSTRAINT `ck_jogo_ano` CHECK (`ano` between 1970 and 2100)
) ENGINE=InnoDB AUTO_INCREMENT=112 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jogo`
--

LOCK TABLES `jogo` WRITE;
/*!40000 ALTER TABLE `jogo` DISABLE KEYS */;
INSERT INTO `jogo` VALUES
(19,'Halo 3','Halo',2007,'Plástica','Master Chief e o Arbiter encerram a guerra contra o Covenant e o Flood, fechando a trilogia original.',1,NULL,NULL,5,NULL,NULL,NULL,2,9),
(20,'Gears of War','Gears of War',2006,'Plástica','Marcus Fenix e o Esquadrão Delta lutam contra a Horda Locust no planeta Sera. Popularizou o tiro em terceira pessoa com cobertura.',1,NULL,NULL,5,NULL,NULL,NULL,2,30),
(22,'Uncharted 2: Among Thieves','Uncharted',2009,'Plástica','Nathan Drake segue o rastro da frota perdida de Marco Polo em busca da lendária Shambhala.',0,NULL,NULL,6,NULL,NULL,NULL,1,20),
(38,'Lego Piratas do caribe','Lego',2011,'Plástica',NULL,0,'imagens/capas/38-20261119190632-cbf6aa.jpg','imagens/lombadas/38-20261119190632-a03f02.jpg',5,'imagens/contracapas/38-20261119190632-74dad7.jpg',NULL,NULL,2,35),
(39,'Mario Kart 8 Deluxe','Mario Kart',2017,'Plástica',NULL,1,'imagens/capas/39-20261119191349-97e085.jpg','imagens/lombadas/39-20261119191349-9f925c.jpg',9,'imagens/contracapas/39-20261119191349-f15777.jpg',NULL,NULL,2,36),
(40,'NieR:Automata The End of YoRHa Edition','NieR',2022,'Plástica',NULL,1,NULL,NULL,9,NULL,NULL,NULL,2,37),
(43,'Battlefield 4','Battlefield',2013,'Plástica',NULL,0,NULL,NULL,5,NULL,NULL,NULL,2,5),
(44,'Bound by Flame',NULL,2014,'Plástica',NULL,0,NULL,NULL,5,NULL,NULL,NULL,2,7),
(46,'Batman: Arkham Knight','Batman: Arkham',2015,'Plástica',NULL,1,NULL,NULL,11,NULL,NULL,NULL,1,1),
(47,'Mortal Kombat XL','Mortal Kombat',2016,'Plástica',NULL,1,NULL,NULL,11,NULL,NULL,NULL,1,2),
(48,'Kinect Sports Rivals','Kinect Sports',2014,'Plástica','Precisa do Kinect.',0,NULL,NULL,11,NULL,NULL,NULL,1,3),
(49,'Minecraft: Xbox One Edition','Minecraft',2014,'Plástica',NULL,1,NULL,NULL,11,NULL,NULL,NULL,1,4),
(50,'Project Spark',NULL,2014,'Plástica',NULL,1,NULL,NULL,11,NULL,NULL,NULL,1,11),
(51,'LEGO Marvel Super Heroes','LEGO',2013,'Plástica',NULL,1,NULL,NULL,11,NULL,NULL,NULL,1,5),
(52,'Rayman Legends','Rayman',2014,'Plástica',NULL,1,NULL,NULL,11,NULL,NULL,NULL,1,6),
(53,'Tom Clancy\'s Rainbow Six Siege','Rainbow Six',2015,'Plástica',NULL,1,NULL,NULL,11,NULL,NULL,NULL,1,7),
(54,'EA Sports UFC','EA Sports UFC',2014,'Plástica',NULL,1,NULL,NULL,11,NULL,NULL,NULL,1,8),
(55,'FIFA 15','FIFA',2014,'Plástica',NULL,1,NULL,NULL,11,NULL,NULL,NULL,1,9),
(56,'LEGO Batman 3: Beyond Gotham','LEGO',2014,'Plástica',NULL,1,NULL,NULL,11,NULL,NULL,NULL,1,12),
(57,'Assassin\'s Creed Valhalla','Assassin\'s Creed',2020,'Plástica','Caixa Xbox One / Xbox Series X.',1,NULL,NULL,11,NULL,NULL,NULL,1,13),
(58,'Far Cry Primal','Far Cry',2016,'Plástica',NULL,1,NULL,NULL,11,NULL,NULL,NULL,1,10),
(59,'Pro Evolution Soccer 2016','Pro Evolution Soccer',2015,'Plástica',NULL,1,NULL,NULL,11,NULL,NULL,NULL,1,14),
(60,'Injustice 2','Injustice',2017,'Plástica',NULL,1,NULL,NULL,11,NULL,NULL,NULL,1,15),
(61,'Immortals Fenyx Rising',NULL,2020,'Plástica','Caixa Xbox One / Xbox Series X.',1,NULL,NULL,11,NULL,NULL,NULL,1,16),
(62,'Back 4 Blood',NULL,2021,'Plástica','Caixa Xbox One / Xbox Series X.',1,NULL,NULL,11,NULL,NULL,NULL,1,17),
(63,'Gears of War 4','Gears of War',2016,'Plástica',NULL,1,'imagens/capas/63-20261119190959-9dfa58.jpg','imagens/lombadas/63-20261119190959-8965d9.jpg',11,'imagens/contracapas/63-20261119190959-26a917.jpg',NULL,NULL,1,18),
(65,'Gran Turismo 5','Gran Turismo',2010,'Plástica','Edição Favoritos.',0,NULL,NULL,6,NULL,NULL,NULL,1,19),
(66,'Assassin\'s Creed II','Assassin\'s Creed',2009,'Plástica',NULL,0,NULL,NULL,6,NULL,NULL,NULL,1,21),
(67,'Batman: Arkham Asylum Game of the Year Edition','Batman: Arkham',2010,'Plástica',NULL,0,NULL,NULL,6,NULL,NULL,NULL,1,22),
(68,'Gran Turismo 5 Prologue','Gran Turismo',2007,'Plástica',NULL,0,NULL,NULL,6,NULL,NULL,NULL,1,23),
(69,'Ninja Gaiden Sigma 2','Ninja Gaiden',2009,'Plástica',NULL,0,NULL,NULL,6,NULL,NULL,NULL,1,24),
(70,'LEGO Batman 3: Beyond Gotham','LEGO',2014,'Plástica',NULL,0,NULL,NULL,6,NULL,NULL,NULL,1,25),
(71,'South Park: The Stick of Truth','South Park',2014,'Plástica',NULL,0,NULL,NULL,6,NULL,NULL,NULL,1,26),
(72,'Thief','Thief',2014,'Plástica',NULL,0,NULL,NULL,6,NULL,NULL,NULL,1,27),
(73,'Call of Duty: Black Ops','Call of Duty',2010,'Plástica',NULL,0,NULL,NULL,6,NULL,NULL,NULL,1,28),
(74,'Call of Duty: Modern Warfare 2','Call of Duty',2009,'Plástica',NULL,0,NULL,NULL,6,NULL,NULL,NULL,1,29),
(75,'Sports Champions 2','Sports Champions',2012,'Plástica','Precisa do PlayStation Move.',0,NULL,NULL,6,NULL,NULL,NULL,1,30),
(76,'Mortal Kombat vs. DC Universe','Mortal Kombat',2008,'Plástica',NULL,0,NULL,NULL,6,NULL,NULL,NULL,1,31),
(77,'FIFA 12','FIFA',2011,'Plástica',NULL,0,NULL,NULL,6,NULL,NULL,NULL,1,32),
(78,'FIFA 14','FIFA',2013,'Plástica',NULL,0,NULL,NULL,6,NULL,NULL,NULL,1,33),
(79,'FIFA 15','FIFA',2014,'Plástica',NULL,0,NULL,NULL,6,NULL,NULL,NULL,1,34),
(80,'Metal Gear Solid V: The Phantom Pain','Metal Gear',2015,'Plástica',NULL,0,NULL,NULL,5,NULL,NULL,NULL,2,1),
(81,'Titanfall','Titanfall',2014,'Plástica',NULL,0,NULL,NULL,5,NULL,NULL,NULL,2,2),
(82,'Need for Speed: Hot Pursuit','Need for Speed',2010,'Plástica',NULL,0,NULL,NULL,5,NULL,NULL,NULL,2,3),
(83,'Grand Theft Auto V','Grand Theft Auto',2013,'Plástica',NULL,0,NULL,NULL,5,NULL,NULL,NULL,2,4),
(84,'Resident Evil: Revelations','Resident Evil',2013,'Plástica',NULL,0,NULL,NULL,5,NULL,NULL,NULL,2,6),
(85,'The LEGO Movie Videogame','LEGO',2014,'Plástica',NULL,0,NULL,NULL,5,NULL,NULL,NULL,2,8),
(86,'Borderlands 2','Borderlands',2012,'Plástica',NULL,1,NULL,NULL,5,NULL,NULL,NULL,2,10),
(87,'Minecraft: Xbox 360 Edition','Minecraft',2012,'Plástica',NULL,0,NULL,NULL,5,NULL,NULL,NULL,2,11),
(88,'Resident Evil 5','Resident Evil',2009,'Plástica','Edição Platinum Hits.',1,NULL,NULL,5,NULL,NULL,NULL,2,12),
(90,'LEGO Marvel Super Heroes','LEGO',2013,'Plástica',NULL,0,NULL,NULL,5,NULL,NULL,NULL,2,13),
(91,'Rapala Pro Bass Fishing','Rapala',2010,'Plástica',NULL,0,NULL,NULL,5,NULL,NULL,NULL,2,15),
(92,'Kinect Star Wars','Star Wars',2012,'Plástica','Precisa do Kinect.',0,NULL,NULL,5,NULL,NULL,NULL,2,16),
(93,'Nike+ Kinect Training',NULL,2012,'Plástica','Precisa do Kinect.',0,NULL,NULL,5,NULL,NULL,NULL,2,17),
(94,'Your Shape: Fitness Evolved','Your Shape',2010,'Plástica','Precisa do Kinect.',0,NULL,NULL,5,NULL,NULL,NULL,2,22),
(95,'Kinect: Disneyland Adventures',NULL,2011,'Plástica','Precisa do Kinect.',0,NULL,NULL,5,NULL,NULL,NULL,2,18),
(96,'Dance Central 3','Dance Central',2012,'Plástica','Precisa do Kinect.',0,NULL,NULL,5,NULL,NULL,NULL,2,19),
(97,'Just Dance 2015','Just Dance',2014,'Plástica',NULL,0,NULL,NULL,5,NULL,NULL,NULL,2,20),
(98,'Just Dance 2017','Just Dance',2016,'Plástica',NULL,0,NULL,NULL,5,NULL,NULL,NULL,2,21),
(99,'Game Party: In Motion','Game Party',2010,'Plástica','Precisa do Kinect.',0,NULL,NULL,5,NULL,NULL,NULL,2,23),
(100,'Ninja Gaiden 3: Razor\'s Edge','Ninja Gaiden',2013,'Plástica',NULL,0,NULL,NULL,5,NULL,NULL,NULL,2,24),
(101,'Call of Duty: Ghosts','Call of Duty',2013,'Plástica',NULL,0,NULL,NULL,5,NULL,NULL,NULL,2,25),
(102,'Call of Duty: Modern Warfare 3','Call of Duty',2011,'Plástica',NULL,0,NULL,NULL,5,NULL,NULL,NULL,2,26),
(103,'Assassin\'s Creed IV: Black Flag','Assassin\'s Creed',2013,'Plástica',NULL,1,NULL,NULL,5,NULL,NULL,NULL,2,27),
(104,'Assassin\'s Creed III','Assassin\'s Creed',2012,'Plástica',NULL,0,NULL,NULL,5,NULL,NULL,NULL,2,28),
(105,'Skylanders: Spyro\'s Adventure','Skylanders',2011,'Plástica','Confirmar na caixa se é Spyro\'s Adventure ou Giants.',0,NULL,NULL,5,NULL,NULL,NULL,2,29),
(106,'Gears of War 2','Gears of War',2008,'Plástica',NULL,1,NULL,NULL,5,NULL,NULL,NULL,2,31),
(107,'FIFA 14','FIFA',2013,'Plástica',NULL,0,NULL,NULL,5,NULL,NULL,NULL,2,32),
(108,'FIFA 15','FIFA',2014,'Plástica',NULL,0,NULL,NULL,5,NULL,NULL,NULL,2,33),
(109,'Pro Evolution Soccer 2014','Pro Evolution Soccer',2013,'Plástica',NULL,0,NULL,NULL,5,NULL,NULL,NULL,2,14),
(110,'FIFA 17','FIFA',2016,'Plástica',NULL,0,NULL,NULL,5,NULL,NULL,NULL,2,34),
(111,'club penguin','club penguin',2009,'Plástica',NULL,1,'imagens/capas/111-20261119190809-89385e.jpg','imagens/lombadas/111-20261119190809-55aa6a.jpg',12,'imagens/contracapas/111-20261119190809-89c082.jpg',NULL,NULL,1,35);
/*!40000 ALTER TABLE `jogo` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_jogo_before_insert
BEFORE INSERT ON jogo
FOR EACH ROW
BEGIN
    DECLARE v_ano_console SMALLINT;

    SET NEW.nome = TRIM(NEW.nome);
    IF NEW.nome = '' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'O nome do jogo não pode ser vazio.';
    END IF;

    SELECT ano INTO v_ano_console FROM console WHERE id_console = NEW.id_console;

    IF v_ano_console IS NOT NULL AND NEW.ano < v_ano_console THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Ano do jogo é anterior ao lançamento do console.';
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_jogo_after_insert
AFTER INSERT ON jogo
FOR EACH ROW
BEGIN
    INSERT INTO log_alteracoes (tabela, acao, id_registro, detalhes, usuario)
    VALUES ('jogo', 'INSERT', NEW.id_jogo,
            CONCAT('Novo jogo: ', NEW.nome, ' (', NEW.ano, ')'),
            CURRENT_USER());
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_jogo_before_update
BEFORE UPDATE ON jogo
FOR EACH ROW
BEGIN
    DECLARE v_ano_console SMALLINT;

    SET NEW.nome = TRIM(NEW.nome);
    IF NEW.nome = '' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'O nome do jogo não pode ser vazio.';
    END IF;

    SELECT ano INTO v_ano_console FROM console WHERE id_console = NEW.id_console;

    IF v_ano_console IS NOT NULL AND NEW.ano < v_ano_console THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Ano do jogo é anterior ao lançamento do console.';
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_jogo_after_update
AFTER UPDATE ON jogo
FOR EACH ROW
BEGIN
    INSERT INTO log_alteracoes (tabela, acao, id_registro, detalhes, usuario)
    VALUES ('jogo', 'UPDATE', NEW.id_jogo,
            CONCAT('Antes: ', OLD.nome, ' / ', OLD.ano, ' / console ', OLD.id_console,
                   ' | Depois: ', NEW.nome, ' / ', NEW.ano, ' / console ', NEW.id_console),
            CURRENT_USER());
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_jogo_after_delete
AFTER DELETE ON jogo
FOR EACH ROW
BEGIN
    INSERT INTO log_alteracoes (tabela, acao, id_registro, detalhes, usuario)
    VALUES ('jogo', 'DELETE', OLD.id_jogo,
            CONCAT('Jogo removido: ', OLD.nome),
            CURRENT_USER());
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `jogo_desenvolvedora`
--

DROP TABLE IF EXISTS `jogo_desenvolvedora`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `jogo_desenvolvedora` (
  `id_jogo` int(11) NOT NULL,
  `id_desenvolvedora` int(11) NOT NULL,
  PRIMARY KEY (`id_jogo`,`id_desenvolvedora`),
  KEY `fk_jd_desenvolvedora` (`id_desenvolvedora`),
  CONSTRAINT `fk_jd_desenvolvedora` FOREIGN KEY (`id_desenvolvedora`) REFERENCES `desenvolvedora` (`id_desenvolvedora`) ON UPDATE CASCADE,
  CONSTRAINT `fk_jd_jogo` FOREIGN KEY (`id_jogo`) REFERENCES `jogo` (`id_jogo`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jogo_desenvolvedora`
--

LOCK TABLES `jogo_desenvolvedora` WRITE;
/*!40000 ALTER TABLE `jogo_desenvolvedora` DISABLE KEYS */;
INSERT INTO `jogo_desenvolvedora` VALUES
(19,21),
(20,22),
(22,16),
(39,27),
(40,28),
(40,29),
(43,32),
(44,33),
(46,35),
(47,36),
(48,37),
(49,38),
(49,39),
(50,40),
(51,41),
(52,42),
(53,43),
(54,44),
(55,44),
(56,41),
(57,43),
(58,43),
(59,49),
(60,36),
(61,51),
(62,52),
(63,53),
(65,55),
(66,43),
(67,35),
(68,55),
(69,59),
(70,41),
(71,61),
(72,62),
(73,63),
(74,64),
(75,65),
(76,66),
(77,44),
(78,44),
(79,44),
(80,70),
(81,71),
(81,72),
(82,73),
(83,74),
(84,75),
(85,41),
(86,77),
(87,38),
(87,39),
(88,75),
(90,41),
(91,83),
(92,84),
(93,85),
(94,43),
(95,87),
(96,88),
(97,89),
(98,89),
(99,91),
(100,59),
(101,64),
(102,64),
(102,95),
(103,43),
(104,43),
(105,98),
(106,22),
(107,44),
(108,44),
(109,49),
(110,44);
/*!40000 ALTER TABLE `jogo_desenvolvedora` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_jogo_dev_after_insert
AFTER INSERT ON jogo_desenvolvedora
FOR EACH ROW
BEGIN
    INSERT INTO log_alteracoes (tabela, acao, id_registro, detalhes, usuario)
    VALUES ('jogo_desenvolvedora', 'INSERT', NEW.id_jogo,
            CONCAT('Jogo ', NEW.id_jogo, ' vinculado à desenvolvedora ', NEW.id_desenvolvedora),
            CURRENT_USER());
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `jogo_extra`
--

DROP TABLE IF EXISTS `jogo_extra`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `jogo_extra` (
  `id_extra` int(11) NOT NULL AUTO_INCREMENT,
  `id_jogo` int(11) NOT NULL,
  `imagem` varchar(255) NOT NULL,
  `tipo` enum('Manual','Disco','Encarte','Mapa','Pôster','Caixa','Outro') NOT NULL DEFAULT 'Outro',
  `legenda` varchar(120) DEFAULT NULL,
  `ordem` int(11) NOT NULL DEFAULT 0,
  `criado_em` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id_extra`),
  KEY `fk_extra_jogo` (`id_jogo`),
  CONSTRAINT `fk_extra_jogo` FOREIGN KEY (`id_jogo`) REFERENCES `jogo` (`id_jogo`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jogo_extra`
--

LOCK TABLES `jogo_extra` WRITE;
/*!40000 ALTER TABLE `jogo_extra` DISABLE KEYS */;
/*!40000 ALTER TABLE `jogo_extra` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_extra_after_insert
AFTER INSERT ON jogo_extra
FOR EACH ROW
BEGIN
    INSERT INTO log_alteracoes (tabela, acao, id_registro, detalhes, usuario)
    VALUES ('jogo_extra', 'INSERT', NEW.id_jogo,
            CONCAT('Extra (', NEW.tipo, ') adicionado ao jogo ', NEW.id_jogo),
            CURRENT_USER());
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `log_alteracoes`
--

DROP TABLE IF EXISTS `log_alteracoes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `log_alteracoes` (
  `id_log` int(11) NOT NULL AUTO_INCREMENT,
  `tabela` varchar(40) NOT NULL,
  `acao` varchar(10) NOT NULL,
  `id_registro` int(11) DEFAULT NULL,
  `detalhes` varchar(500) DEFAULT NULL,
  `usuario` varchar(100) NOT NULL DEFAULT 'sistema',
  `data_hora` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id_log`)
) ENGINE=InnoDB AUTO_INCREMENT=1002 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `log_alteracoes`
--

LOCK TABLES `log_alteracoes` WRITE;
/*!40000 ALTER TABLE `log_alteracoes` DISABLE KEYS */;
INSERT INTO `log_alteracoes` VALUES
(1,'jogo','INSERT',1,'Novo jogo: Super Mario World (1990)','root@localhost','2026-11-19 13:57:32'),
(2,'jogo','INSERT',2,'Novo jogo: The Legend of Zelda: A Link to the Past (1991)','root@localhost','2026-11-19 13:57:32'),
(3,'jogo','INSERT',3,'Novo jogo: Super Metroid (1994)','root@localhost','2026-11-19 13:57:32'),
(4,'jogo','INSERT',4,'Novo jogo: Chrono Trigger (1995)','root@localhost','2026-11-19 13:57:32'),
(5,'jogo','INSERT',5,'Novo jogo: Sonic the Hedgehog (1991)','root@localhost','2026-11-19 13:57:32'),
(6,'jogo','INSERT',6,'Novo jogo: Sonic the Hedgehog 2 (1992)','root@localhost','2026-11-19 13:57:32'),
(7,'jogo','INSERT',7,'Novo jogo: God of War (2005)','root@localhost','2026-11-19 13:57:32'),
(8,'jogo','INSERT',8,'Novo jogo: Shadow of the Colossus (2005)','root@localhost','2026-11-19 13:57:32'),
(9,'jogo','INSERT',9,'Novo jogo: Okami (2006)','root@localhost','2026-11-19 13:57:32'),
(10,'jogo','INSERT',10,'Novo jogo: Final Fantasy X (2001)','root@localhost','2026-11-19 13:57:32'),
(11,'jogo','INSERT',11,'Novo jogo: Kingdom Hearts II (2005)','root@localhost','2026-11-19 13:57:32'),
(12,'jogo','INSERT',12,'Novo jogo: Metal Gear Solid 3: Snake Eater (2004)','root@localhost','2026-11-19 13:57:32'),
(13,'jogo','INSERT',13,'Novo jogo: Silent Hill 2 (2001)','root@localhost','2026-11-19 13:57:32'),
(14,'jogo','INSERT',14,'Novo jogo: Grand Theft Auto: San Andreas (2004)','root@localhost','2026-11-19 13:57:32'),
(15,'jogo','INSERT',15,'Novo jogo: Ratchet & Clank (2002)','root@localhost','2026-11-19 13:57:32'),
(16,'jogo','INSERT',16,'Novo jogo: Metroid Prime (2002)','root@localhost','2026-11-19 13:57:32'),
(17,'jogo','INSERT',17,'Novo jogo: The Legend of Zelda: The Wind Waker (2002)','root@localhost','2026-11-19 13:57:32'),
(18,'jogo','INSERT',18,'Novo jogo: Resident Evil 4 (2005)','root@localhost','2026-11-19 13:57:32'),
(19,'jogo','INSERT',19,'Novo jogo: Halo 3 (2007)','root@localhost','2026-11-19 13:57:32'),
(20,'jogo','INSERT',20,'Novo jogo: Gears of War (2006)','root@localhost','2026-11-19 13:57:32'),
(21,'jogo','INSERT',21,'Novo jogo: The Last of Us (2013)','root@localhost','2026-11-19 13:57:32'),
(22,'jogo','INSERT',22,'Novo jogo: Uncharted 2: Among Thieves (2009)','root@localhost','2026-11-19 13:57:32'),
(23,'jogo','INSERT',23,'Novo jogo: Dark Souls (2011)','root@localhost','2026-11-19 13:57:32'),
(24,'jogo','INSERT',24,'Novo jogo: Grand Theft Auto V (2013)','root@localhost','2026-11-19 13:57:32'),
(25,'jogo','INSERT',25,'Novo jogo: Super Mario Galaxy (2007)','root@localhost','2026-11-19 13:57:32'),
(26,'jogo','INSERT',26,'Novo jogo: Xenoblade Chronicles (2010)','root@localhost','2026-11-19 13:57:32'),
(27,'jogo','INSERT',27,'Novo jogo: Mario Kart Wii (2008)','root@localhost','2026-11-19 13:57:32'),
(28,'jogo','INSERT',28,'Novo jogo: God of War (2018)','root@localhost','2026-11-19 13:57:32'),
(29,'jogo','INSERT',29,'Novo jogo: Bloodborne (2015)','root@localhost','2026-11-19 13:57:32'),
(30,'jogo','INSERT',30,'Novo jogo: Horizon Zero Dawn (2017)','root@localhost','2026-11-19 13:57:32'),
(31,'jogo','INSERT',31,'Novo jogo: Shadow of the Colossus (2018)','root@localhost','2026-11-19 13:57:32'),
(32,'jogo','INSERT',32,'Novo jogo: The Legend of Zelda: Breath of the Wild (2017)','root@localhost','2026-11-19 13:57:32'),
(33,'jogo','INSERT',33,'Novo jogo: Super Mario Odyssey (2017)','root@localhost','2026-11-19 13:57:32'),
(34,'jogo','INSERT',34,'Novo jogo: Super Smash Bros. Ultimate (2018)','root@localhost','2026-11-19 13:57:32'),
(35,'jogo','INSERT',35,'Novo jogo: Xenoblade Chronicles 3 (2022)','root@localhost','2026-11-19 13:57:32'),
(36,'jogo_desenvolvedora','INSERT',1,'Jogo 1 vinculado à desenvolvedora 1','root@localhost','2026-11-19 13:57:32'),
(37,'jogo_desenvolvedora','INSERT',2,'Jogo 2 vinculado à desenvolvedora 1','root@localhost','2026-11-19 13:57:32'),
(38,'jogo_desenvolvedora','INSERT',3,'Jogo 3 vinculado à desenvolvedora 3','root@localhost','2026-11-19 13:57:32'),
(39,'jogo_desenvolvedora','INSERT',3,'Jogo 3 vinculado à desenvolvedora 4','root@localhost','2026-11-19 13:57:32'),
(40,'jogo_desenvolvedora','INSERT',4,'Jogo 4 vinculado à desenvolvedora 9','root@localhost','2026-11-19 13:57:32'),
(41,'jogo_desenvolvedora','INSERT',5,'Jogo 5 vinculado à desenvolvedora 7','root@localhost','2026-11-19 13:57:32'),
(42,'jogo_desenvolvedora','INSERT',6,'Jogo 6 vinculado à desenvolvedora 7','root@localhost','2026-11-19 13:57:32'),
(43,'jogo_desenvolvedora','INSERT',6,'Jogo 6 vinculado à desenvolvedora 8','root@localhost','2026-11-19 13:57:32'),
(44,'jogo_desenvolvedora','INSERT',7,'Jogo 7 vinculado à desenvolvedora 17','root@localhost','2026-11-19 13:57:32'),
(45,'jogo_desenvolvedora','INSERT',8,'Jogo 8 vinculado à desenvolvedora 18','root@localhost','2026-11-19 13:57:32'),
(46,'jogo_desenvolvedora','INSERT',9,'Jogo 9 vinculado à desenvolvedora 14','root@localhost','2026-11-19 13:57:32'),
(47,'jogo_desenvolvedora','INSERT',10,'Jogo 10 vinculado à desenvolvedora 9','root@localhost','2026-11-19 13:57:32'),
(48,'jogo_desenvolvedora','INSERT',11,'Jogo 11 vinculado à desenvolvedora 10','root@localhost','2026-11-19 13:57:32'),
(49,'jogo_desenvolvedora','INSERT',12,'Jogo 12 vinculado à desenvolvedora 11','root@localhost','2026-11-19 13:57:32'),
(50,'jogo_desenvolvedora','INSERT',13,'Jogo 13 vinculado à desenvolvedora 12','root@localhost','2026-11-19 13:57:32'),
(51,'jogo_desenvolvedora','INSERT',14,'Jogo 14 vinculado à desenvolvedora 15','root@localhost','2026-11-19 13:57:32'),
(52,'jogo_desenvolvedora','INSERT',15,'Jogo 15 vinculado à desenvolvedora 26','root@localhost','2026-11-19 13:57:32'),
(53,'jogo_desenvolvedora','INSERT',16,'Jogo 16 vinculado à desenvolvedora 5','root@localhost','2026-11-19 13:57:32'),
(54,'jogo_desenvolvedora','INSERT',17,'Jogo 17 vinculado à desenvolvedora 1','root@localhost','2026-11-19 13:57:32'),
(55,'jogo_desenvolvedora','INSERT',18,'Jogo 18 vinculado à desenvolvedora 13','root@localhost','2026-11-19 13:57:32'),
(56,'jogo_desenvolvedora','INSERT',19,'Jogo 19 vinculado à desenvolvedora 21','root@localhost','2026-11-19 13:57:32'),
(57,'jogo_desenvolvedora','INSERT',20,'Jogo 20 vinculado à desenvolvedora 22','root@localhost','2026-11-19 13:57:32'),
(58,'jogo_desenvolvedora','INSERT',21,'Jogo 21 vinculado à desenvolvedora 16','root@localhost','2026-11-19 13:57:32'),
(59,'jogo_desenvolvedora','INSERT',22,'Jogo 22 vinculado à desenvolvedora 16','root@localhost','2026-11-19 13:57:32'),
(60,'jogo_desenvolvedora','INSERT',23,'Jogo 23 vinculado à desenvolvedora 20','root@localhost','2026-11-19 13:57:32'),
(61,'jogo_desenvolvedora','INSERT',24,'Jogo 24 vinculado à desenvolvedora 15','root@localhost','2026-11-19 13:57:32'),
(62,'jogo_desenvolvedora','INSERT',25,'Jogo 25 vinculado à desenvolvedora 1','root@localhost','2026-11-19 13:57:32'),
(63,'jogo_desenvolvedora','INSERT',26,'Jogo 26 vinculado à desenvolvedora 6','root@localhost','2026-11-19 13:57:32'),
(64,'jogo_desenvolvedora','INSERT',27,'Jogo 27 vinculado à desenvolvedora 1','root@localhost','2026-11-19 13:57:32'),
(65,'jogo_desenvolvedora','INSERT',28,'Jogo 28 vinculado à desenvolvedora 17','root@localhost','2026-11-19 13:57:32'),
(66,'jogo_desenvolvedora','INSERT',29,'Jogo 29 vinculado à desenvolvedora 20','root@localhost','2026-11-19 13:57:32'),
(67,'jogo_desenvolvedora','INSERT',30,'Jogo 30 vinculado à desenvolvedora 23','root@localhost','2026-11-19 13:57:32'),
(68,'jogo_desenvolvedora','INSERT',31,'Jogo 31 vinculado à desenvolvedora 19','root@localhost','2026-11-19 13:57:32'),
(69,'jogo_desenvolvedora','INSERT',32,'Jogo 32 vinculado à desenvolvedora 2','root@localhost','2026-11-19 13:57:32'),
(70,'jogo_desenvolvedora','INSERT',32,'Jogo 32 vinculado à desenvolvedora 6','root@localhost','2026-11-19 13:57:32'),
(71,'jogo_desenvolvedora','INSERT',33,'Jogo 33 vinculado à desenvolvedora 2','root@localhost','2026-11-19 13:57:32'),
(72,'jogo_desenvolvedora','INSERT',34,'Jogo 34 vinculado à desenvolvedora 24','root@localhost','2026-11-19 13:57:32'),
(73,'jogo_desenvolvedora','INSERT',34,'Jogo 34 vinculado à desenvolvedora 25','root@localhost','2026-11-19 13:57:32'),
(74,'jogo_desenvolvedora','INSERT',35,'Jogo 35 vinculado à desenvolvedora 6','root@localhost','2026-11-19 13:57:32'),
(75,'jogo','UPDATE',4,'Antes: Chrono Trigger / 1995 / console 1 | Depois: Chrono Trigger / 1995 / console 1','root@localhost','2026-11-19 13:57:32'),
(76,'jogo','INSERT',36,'Novo jogo: Jogo Temporário (2020)','root@localhost','2026-11-19 13:57:32'),
(77,'jogo','DELETE',36,'Jogo removido: Jogo Temporário','root@localhost','2026-11-19 13:57:32'),
(78,'jogo','INSERT',37,'Novo jogo: Metroid Prime Remastered (2023)','root@localhost','2026-11-19 13:57:32'),
(79,'jogo_desenvolvedora','INSERT',37,'Jogo 37 vinculado à desenvolvedora 5','root@localhost','2026-11-19 13:57:32'),
(80,'jogo_desenvolvedora','INSERT',31,'Jogo 31 vinculado à desenvolvedora 18','root@localhost','2026-11-19 13:57:32'),
(81,'jogo','INSERT',38,'Novo jogo: Lego Piratas do caribe (2011)','root@localhost','2026-11-19 14:26:36'),
(82,'jogo','UPDATE',38,'Antes: Lego Piratas do caribe / 2011 / console 5 | Depois: Lego Piratas do caribe / 2011 / console 5','root@localhost','2026-11-19 14:26:36'),
(83,'jogo','DELETE',25,'Jogo removido: Super Mario Galaxy','root@localhost','2026-11-19 14:45:20'),
(84,'jogo','DELETE',7,'Jogo removido: God of War','root@localhost','2026-11-19 14:46:18'),
(85,'jogo','DELETE',12,'Jogo removido: Metal Gear Solid 3: Snake Eater','root@localhost','2026-11-19 14:46:26'),
(86,'jogo','DELETE',11,'Jogo removido: Kingdom Hearts II','root@localhost','2026-11-19 14:46:30'),
(87,'jogo','DELETE',3,'Jogo removido: Super Metroid','root@localhost','2026-11-19 14:46:38'),
(88,'jogo','DELETE',2,'Jogo removido: The Legend of Zelda: A Link to the Past','root@localhost','2026-11-19 14:46:45'),
(89,'jogo','DELETE',1,'Jogo removido: Super Mario World','root@localhost','2026-11-19 14:46:50'),
(90,'jogo','DELETE',4,'Jogo removido: Chrono Trigger','root@localhost','2026-11-19 15:03:30'),
(91,'jogo','DELETE',5,'Jogo removido: Sonic the Hedgehog','root@localhost','2026-11-19 15:03:30'),
(92,'jogo','DELETE',6,'Jogo removido: Sonic the Hedgehog 2','root@localhost','2026-11-19 15:03:30'),
(93,'jogo','DELETE',8,'Jogo removido: Shadow of the Colossus','root@localhost','2026-11-19 15:03:30'),
(94,'jogo','DELETE',9,'Jogo removido: Okami','root@localhost','2026-11-19 15:03:30'),
(95,'jogo','DELETE',10,'Jogo removido: Final Fantasy X','root@localhost','2026-11-19 15:03:30'),
(96,'jogo','DELETE',13,'Jogo removido: Silent Hill 2','root@localhost','2026-11-19 15:03:30'),
(97,'jogo','DELETE',14,'Jogo removido: Grand Theft Auto: San Andreas','root@localhost','2026-11-19 15:03:30'),
(98,'jogo','DELETE',15,'Jogo removido: Ratchet & Clank','root@localhost','2026-11-19 15:03:30'),
(99,'jogo','DELETE',16,'Jogo removido: Metroid Prime','root@localhost','2026-11-19 15:03:30'),
(100,'jogo','DELETE',17,'Jogo removido: The Legend of Zelda: The Wind Waker','root@localhost','2026-11-19 15:03:30'),
(101,'jogo','DELETE',18,'Jogo removido: Resident Evil 4','root@localhost','2026-11-19 15:03:30'),
(102,'jogo','DELETE',21,'Jogo removido: The Last of Us','root@localhost','2026-11-19 15:03:30'),
(103,'jogo','DELETE',23,'Jogo removido: Dark Souls','root@localhost','2026-11-19 15:03:30'),
(104,'jogo','DELETE',24,'Jogo removido: Grand Theft Auto V','root@localhost','2026-11-19 15:03:30'),
(105,'jogo','DELETE',26,'Jogo removido: Xenoblade Chronicles','root@localhost','2026-11-19 15:03:30'),
(106,'jogo','DELETE',27,'Jogo removido: Mario Kart Wii','root@localhost','2026-11-19 15:03:30'),
(107,'jogo','DELETE',28,'Jogo removido: God of War','root@localhost','2026-11-19 15:03:30'),
(108,'jogo','DELETE',29,'Jogo removido: Bloodborne','root@localhost','2026-11-19 15:03:30'),
(109,'jogo','DELETE',30,'Jogo removido: Horizon Zero Dawn','root@localhost','2026-11-19 15:03:30'),
(110,'jogo','DELETE',31,'Jogo removido: Shadow of the Colossus','root@localhost','2026-11-19 15:03:30'),
(111,'jogo','DELETE',32,'Jogo removido: The Legend of Zelda: Breath of the Wild','root@localhost','2026-11-19 15:03:30'),
(112,'jogo','DELETE',33,'Jogo removido: Super Mario Odyssey','root@localhost','2026-11-19 15:03:30'),
(113,'jogo','DELETE',34,'Jogo removido: Super Smash Bros. Ultimate','root@localhost','2026-11-19 15:03:30'),
(114,'jogo','DELETE',35,'Jogo removido: Xenoblade Chronicles 3','root@localhost','2026-11-19 15:03:30'),
(115,'jogo','DELETE',37,'Jogo removido: Metroid Prime Remastered','root@localhost','2026-11-19 15:03:30'),
(116,'jogo','INSERT',39,'Novo jogo: Mario Kart 8 Deluxe (2017)','root@localhost','2026-11-19 15:03:30'),
(117,'jogo_desenvolvedora','INSERT',39,'Jogo 39 vinculado à desenvolvedora 27','root@localhost','2026-11-19 15:03:30'),
(118,'jogo','UPDATE',39,'Antes: Mario Kart 8 Deluxe / 2017 / console 9 | Depois: Mario Kart 8 Deluxe / 2017 / console 9','root@localhost','2026-11-19 15:03:30'),
(119,'jogo','INSERT',40,'Novo jogo: NieR:Automata The End of YoRHa Edition (2022)','root@localhost','2026-11-19 15:03:30'),
(120,'jogo_desenvolvedora','INSERT',40,'Jogo 40 vinculado à desenvolvedora 28','root@localhost','2026-11-19 15:03:30'),
(121,'jogo_desenvolvedora','INSERT',40,'Jogo 40 vinculado à desenvolvedora 29','root@localhost','2026-11-19 15:03:30'),
(122,'jogo','UPDATE',40,'Antes: NieR:Automata The End of YoRHa Edition / 2022 / console 9 | Depois: NieR:Automata The End of YoRHa Edition / 2022 / console 9','root@localhost','2026-11-19 15:03:30'),
(123,'jogo','INSERT',41,'Novo jogo: The Amazing Spider-Man 2 (2014)','root@localhost','2026-11-19 15:03:30'),
(124,'jogo_desenvolvedora','INSERT',41,'Jogo 41 vinculado à desenvolvedora 30','root@localhost','2026-11-19 15:03:30'),
(125,'jogo','UPDATE',41,'Antes: The Amazing Spider-Man 2 / 2014 / console 11 | Depois: The Amazing Spider-Man 2 / 2014 / console 11','root@localhost','2026-11-19 15:03:30'),
(126,'jogo','INSERT',42,'Novo jogo: Teenage Mutant Ninja Turtles: Mutants in Manhattan (2016)','root@localhost','2026-11-19 15:03:30'),
(127,'jogo_desenvolvedora','INSERT',42,'Jogo 42 vinculado à desenvolvedora 28','root@localhost','2026-11-19 15:03:30'),
(128,'jogo','UPDATE',42,'Antes: Teenage Mutant Ninja Turtles: Mutants in Manhattan / 2016 / console 11 | Depois: Teenage Mutant Ninja Turtles: Mutants in Manhattan / 2016 / console 11','root@localhost','2026-11-19 15:03:30'),
(129,'jogo','INSERT',43,'Novo jogo: Battlefield 4 (2013)','root@localhost','2026-11-19 15:03:30'),
(130,'jogo_desenvolvedora','INSERT',43,'Jogo 43 vinculado à desenvolvedora 32','root@localhost','2026-11-19 15:03:30'),
(131,'jogo','UPDATE',43,'Antes: Battlefield 4 / 2013 / console 5 | Depois: Battlefield 4 / 2013 / console 5','root@localhost','2026-11-19 15:03:30'),
(132,'jogo','INSERT',44,'Novo jogo: Bound by Flame (2014)','root@localhost','2026-11-19 15:03:30'),
(133,'jogo_desenvolvedora','INSERT',44,'Jogo 44 vinculado à desenvolvedora 33','root@localhost','2026-11-19 15:03:30'),
(134,'jogo','UPDATE',44,'Antes: Bound by Flame / 2014 / console 5 | Depois: Bound by Flame / 2014 / console 5','root@localhost','2026-11-19 15:03:30'),
(135,'jogo','INSERT',45,'Novo jogo: Deadpool (2015)','root@localhost','2026-11-19 15:03:30'),
(136,'jogo_desenvolvedora','INSERT',45,'Jogo 45 vinculado à desenvolvedora 34','root@localhost','2026-11-19 15:03:30'),
(137,'jogo','UPDATE',45,'Antes: Deadpool / 2015 / console 11 | Depois: Deadpool / 2015 / console 11','root@localhost','2026-11-19 15:03:30'),
(138,'jogo','INSERT',46,'Novo jogo: Batman: Arkham Knight (2015)','root@localhost','2026-11-19 15:03:30'),
(139,'jogo_desenvolvedora','INSERT',46,'Jogo 46 vinculado à desenvolvedora 35','root@localhost','2026-11-19 15:03:30'),
(140,'jogo','UPDATE',46,'Antes: Batman: Arkham Knight / 2015 / console 11 | Depois: Batman: Arkham Knight / 2015 / console 11','root@localhost','2026-11-19 15:03:30'),
(141,'jogo','INSERT',47,'Novo jogo: Mortal Kombat XL (2016)','root@localhost','2026-11-19 15:03:30'),
(142,'jogo_desenvolvedora','INSERT',47,'Jogo 47 vinculado à desenvolvedora 36','root@localhost','2026-11-19 15:03:30'),
(143,'jogo','UPDATE',47,'Antes: Mortal Kombat XL / 2016 / console 11 | Depois: Mortal Kombat XL / 2016 / console 11','root@localhost','2026-11-19 15:03:30'),
(144,'jogo','INSERT',48,'Novo jogo: Kinect Sports Rivals (2014)','root@localhost','2026-11-19 15:03:30'),
(145,'jogo_desenvolvedora','INSERT',48,'Jogo 48 vinculado à desenvolvedora 37','root@localhost','2026-11-19 15:03:30'),
(146,'jogo','UPDATE',48,'Antes: Kinect Sports Rivals / 2014 / console 11 | Depois: Kinect Sports Rivals / 2014 / console 11','root@localhost','2026-11-19 15:03:30'),
(147,'jogo','INSERT',49,'Novo jogo: Minecraft: Xbox One Edition (2014)','root@localhost','2026-11-19 15:03:30'),
(148,'jogo_desenvolvedora','INSERT',49,'Jogo 49 vinculado à desenvolvedora 38','root@localhost','2026-11-19 15:03:30'),
(149,'jogo_desenvolvedora','INSERT',49,'Jogo 49 vinculado à desenvolvedora 39','root@localhost','2026-11-19 15:03:30'),
(150,'jogo','UPDATE',49,'Antes: Minecraft: Xbox One Edition / 2014 / console 11 | Depois: Minecraft: Xbox One Edition / 2014 / console 11','root@localhost','2026-11-19 15:03:30'),
(151,'jogo','INSERT',50,'Novo jogo: Project Spark (2014)','root@localhost','2026-11-19 15:03:30'),
(152,'jogo_desenvolvedora','INSERT',50,'Jogo 50 vinculado à desenvolvedora 40','root@localhost','2026-11-19 15:03:30'),
(153,'jogo','UPDATE',50,'Antes: Project Spark / 2014 / console 11 | Depois: Project Spark / 2014 / console 11','root@localhost','2026-11-19 15:03:30'),
(154,'jogo','INSERT',51,'Novo jogo: LEGO Marvel Super Heroes (2013)','root@localhost','2026-11-19 15:03:30'),
(155,'jogo_desenvolvedora','INSERT',51,'Jogo 51 vinculado à desenvolvedora 41','root@localhost','2026-11-19 15:03:30'),
(156,'jogo','UPDATE',51,'Antes: LEGO Marvel Super Heroes / 2013 / console 11 | Depois: LEGO Marvel Super Heroes / 2013 / console 11','root@localhost','2026-11-19 15:03:30'),
(157,'jogo','INSERT',52,'Novo jogo: Rayman Legends (2014)','root@localhost','2026-11-19 15:03:30'),
(158,'jogo_desenvolvedora','INSERT',52,'Jogo 52 vinculado à desenvolvedora 42','root@localhost','2026-11-19 15:03:30'),
(159,'jogo','UPDATE',52,'Antes: Rayman Legends / 2014 / console 11 | Depois: Rayman Legends / 2014 / console 11','root@localhost','2026-11-19 15:03:30'),
(160,'jogo','INSERT',53,'Novo jogo: Tom Clancy\'s Rainbow Six Siege (2015)','root@localhost','2026-11-19 15:03:30'),
(161,'jogo_desenvolvedora','INSERT',53,'Jogo 53 vinculado à desenvolvedora 43','root@localhost','2026-11-19 15:03:30'),
(162,'jogo','UPDATE',53,'Antes: Tom Clancy\'s Rainbow Six Siege / 2015 / console 11 | Depois: Tom Clancy\'s Rainbow Six Siege / 2015 / console 11','root@localhost','2026-11-19 15:03:30'),
(163,'jogo','INSERT',54,'Novo jogo: EA Sports UFC (2014)','root@localhost','2026-11-19 15:03:30'),
(164,'jogo_desenvolvedora','INSERT',54,'Jogo 54 vinculado à desenvolvedora 44','root@localhost','2026-11-19 15:03:30'),
(165,'jogo','UPDATE',54,'Antes: EA Sports UFC / 2014 / console 11 | Depois: EA Sports UFC / 2014 / console 11','root@localhost','2026-11-19 15:03:30'),
(166,'jogo','INSERT',55,'Novo jogo: FIFA 15 (2014)','root@localhost','2026-11-19 15:03:30'),
(167,'jogo_desenvolvedora','INSERT',55,'Jogo 55 vinculado à desenvolvedora 44','root@localhost','2026-11-19 15:03:30'),
(168,'jogo','UPDATE',55,'Antes: FIFA 15 / 2014 / console 11 | Depois: FIFA 15 / 2014 / console 11','root@localhost','2026-11-19 15:03:30'),
(169,'jogo','INSERT',56,'Novo jogo: LEGO Batman 3: Beyond Gotham (2014)','root@localhost','2026-11-19 15:03:30'),
(170,'jogo_desenvolvedora','INSERT',56,'Jogo 56 vinculado à desenvolvedora 41','root@localhost','2026-11-19 15:03:30'),
(171,'jogo','UPDATE',56,'Antes: LEGO Batman 3: Beyond Gotham / 2014 / console 11 | Depois: LEGO Batman 3: Beyond Gotham / 2014 / console 11','root@localhost','2026-11-19 15:03:30'),
(172,'jogo','INSERT',57,'Novo jogo: Assassin\'s Creed Valhalla (2020)','root@localhost','2026-11-19 15:03:30'),
(173,'jogo_desenvolvedora','INSERT',57,'Jogo 57 vinculado à desenvolvedora 43','root@localhost','2026-11-19 15:03:30'),
(174,'jogo','UPDATE',57,'Antes: Assassin\'s Creed Valhalla / 2020 / console 11 | Depois: Assassin\'s Creed Valhalla / 2020 / console 11','root@localhost','2026-11-19 15:03:30'),
(175,'jogo','INSERT',58,'Novo jogo: Far Cry Primal (2016)','root@localhost','2026-11-19 15:03:30'),
(176,'jogo_desenvolvedora','INSERT',58,'Jogo 58 vinculado à desenvolvedora 43','root@localhost','2026-11-19 15:03:30'),
(177,'jogo','UPDATE',58,'Antes: Far Cry Primal / 2016 / console 11 | Depois: Far Cry Primal / 2016 / console 11','root@localhost','2026-11-19 15:03:30'),
(178,'jogo','INSERT',59,'Novo jogo: Pro Evolution Soccer 2016 (2015)','root@localhost','2026-11-19 15:03:30'),
(179,'jogo_desenvolvedora','INSERT',59,'Jogo 59 vinculado à desenvolvedora 49','root@localhost','2026-11-19 15:03:30'),
(180,'jogo','UPDATE',59,'Antes: Pro Evolution Soccer 2016 / 2015 / console 11 | Depois: Pro Evolution Soccer 2016 / 2015 / console 11','root@localhost','2026-11-19 15:03:30'),
(181,'jogo','INSERT',60,'Novo jogo: Injustice 2 (2017)','root@localhost','2026-11-19 15:03:30'),
(182,'jogo_desenvolvedora','INSERT',60,'Jogo 60 vinculado à desenvolvedora 36','root@localhost','2026-11-19 15:03:30'),
(183,'jogo','UPDATE',60,'Antes: Injustice 2 / 2017 / console 11 | Depois: Injustice 2 / 2017 / console 11','root@localhost','2026-11-19 15:03:30'),
(184,'jogo','INSERT',61,'Novo jogo: Immortals Fenyx Rising (2020)','root@localhost','2026-11-19 15:03:30'),
(185,'jogo_desenvolvedora','INSERT',61,'Jogo 61 vinculado à desenvolvedora 51','root@localhost','2026-11-19 15:03:30'),
(186,'jogo','UPDATE',61,'Antes: Immortals Fenyx Rising / 2020 / console 11 | Depois: Immortals Fenyx Rising / 2020 / console 11','root@localhost','2026-11-19 15:03:30'),
(187,'jogo','INSERT',62,'Novo jogo: Back 4 Blood (2021)','root@localhost','2026-11-19 15:03:30'),
(188,'jogo_desenvolvedora','INSERT',62,'Jogo 62 vinculado à desenvolvedora 52','root@localhost','2026-11-19 15:03:30'),
(189,'jogo','UPDATE',62,'Antes: Back 4 Blood / 2021 / console 11 | Depois: Back 4 Blood / 2021 / console 11','root@localhost','2026-11-19 15:03:30'),
(190,'jogo','INSERT',63,'Novo jogo: Gears of War 4 (2016)','root@localhost','2026-11-19 15:03:30'),
(191,'jogo_desenvolvedora','INSERT',63,'Jogo 63 vinculado à desenvolvedora 53','root@localhost','2026-11-19 15:03:30'),
(192,'jogo','UPDATE',63,'Antes: Gears of War 4 / 2016 / console 11 | Depois: Gears of War 4 / 2016 / console 11','root@localhost','2026-11-19 15:03:30'),
(193,'jogo','INSERT',64,'Novo jogo: Far Cry 6 (2021)','root@localhost','2026-11-19 15:03:30'),
(194,'jogo_desenvolvedora','INSERT',64,'Jogo 64 vinculado à desenvolvedora 54','root@localhost','2026-11-19 15:03:30'),
(195,'jogo','UPDATE',64,'Antes: Far Cry 6 / 2021 / console 11 | Depois: Far Cry 6 / 2021 / console 11','root@localhost','2026-11-19 15:03:30'),
(196,'jogo','UPDATE',22,'Antes: Uncharted 2: Among Thieves / 2009 / console 6 | Depois: Uncharted 2: Among Thieves / 2009 / console 6','root@localhost','2026-11-19 15:03:30'),
(197,'jogo','INSERT',65,'Novo jogo: Gran Turismo 5 (2010)','root@localhost','2026-11-19 15:03:30'),
(198,'jogo_desenvolvedora','INSERT',65,'Jogo 65 vinculado à desenvolvedora 55','root@localhost','2026-11-19 15:03:30'),
(199,'jogo','UPDATE',65,'Antes: Gran Turismo 5 / 2010 / console 6 | Depois: Gran Turismo 5 / 2010 / console 6','root@localhost','2026-11-19 15:03:30'),
(200,'jogo','INSERT',66,'Novo jogo: Assassin\'s Creed II (2009)','root@localhost','2026-11-19 15:03:30'),
(201,'jogo_desenvolvedora','INSERT',66,'Jogo 66 vinculado à desenvolvedora 43','root@localhost','2026-11-19 15:03:30'),
(202,'jogo','UPDATE',66,'Antes: Assassin\'s Creed II / 2009 / console 6 | Depois: Assassin\'s Creed II / 2009 / console 6','root@localhost','2026-11-19 15:03:30'),
(203,'jogo','INSERT',67,'Novo jogo: Batman: Arkham Asylum Game of the Year Edition (2010)','root@localhost','2026-11-19 15:03:30'),
(204,'jogo_desenvolvedora','INSERT',67,'Jogo 67 vinculado à desenvolvedora 35','root@localhost','2026-11-19 15:03:30'),
(205,'jogo','UPDATE',67,'Antes: Batman: Arkham Asylum Game of the Year Edition / 2010 / console 6 | Depois: Batman: Arkham Asylum Game of the Year Edition / 2010 / console 6','root@localhost','2026-11-19 15:03:30'),
(206,'jogo','INSERT',68,'Novo jogo: Gran Turismo 5 Prologue (2007)','root@localhost','2026-11-19 15:03:30'),
(207,'jogo_desenvolvedora','INSERT',68,'Jogo 68 vinculado à desenvolvedora 55','root@localhost','2026-11-19 15:03:30'),
(208,'jogo','UPDATE',68,'Antes: Gran Turismo 5 Prologue / 2007 / console 6 | Depois: Gran Turismo 5 Prologue / 2007 / console 6','root@localhost','2026-11-19 15:03:30'),
(209,'jogo','INSERT',69,'Novo jogo: Ninja Gaiden Sigma 2 (2009)','root@localhost','2026-11-19 15:03:30'),
(210,'jogo_desenvolvedora','INSERT',69,'Jogo 69 vinculado à desenvolvedora 59','root@localhost','2026-11-19 15:03:30'),
(211,'jogo','UPDATE',69,'Antes: Ninja Gaiden Sigma 2 / 2009 / console 6 | Depois: Ninja Gaiden Sigma 2 / 2009 / console 6','root@localhost','2026-11-19 15:03:30'),
(212,'jogo','INSERT',70,'Novo jogo: LEGO Batman 3: Beyond Gotham (2014)','root@localhost','2026-11-19 15:03:30'),
(213,'jogo_desenvolvedora','INSERT',70,'Jogo 70 vinculado à desenvolvedora 41','root@localhost','2026-11-19 15:03:30'),
(214,'jogo','UPDATE',70,'Antes: LEGO Batman 3: Beyond Gotham / 2014 / console 6 | Depois: LEGO Batman 3: Beyond Gotham / 2014 / console 6','root@localhost','2026-11-19 15:03:30'),
(215,'jogo','INSERT',71,'Novo jogo: South Park: The Stick of Truth (2014)','root@localhost','2026-11-19 15:03:30'),
(216,'jogo_desenvolvedora','INSERT',71,'Jogo 71 vinculado à desenvolvedora 61','root@localhost','2026-11-19 15:03:30'),
(217,'jogo','UPDATE',71,'Antes: South Park: The Stick of Truth / 2014 / console 6 | Depois: South Park: The Stick of Truth / 2014 / console 6','root@localhost','2026-11-19 15:03:30'),
(218,'jogo','INSERT',72,'Novo jogo: Thief (2014)','root@localhost','2026-11-19 15:03:30'),
(219,'jogo_desenvolvedora','INSERT',72,'Jogo 72 vinculado à desenvolvedora 62','root@localhost','2026-11-19 15:03:30'),
(220,'jogo','UPDATE',72,'Antes: Thief / 2014 / console 6 | Depois: Thief / 2014 / console 6','root@localhost','2026-11-19 15:03:30'),
(221,'jogo','INSERT',73,'Novo jogo: Call of Duty: Black Ops (2010)','root@localhost','2026-11-19 15:03:30'),
(222,'jogo_desenvolvedora','INSERT',73,'Jogo 73 vinculado à desenvolvedora 63','root@localhost','2026-11-19 15:03:30'),
(223,'jogo','UPDATE',73,'Antes: Call of Duty: Black Ops / 2010 / console 6 | Depois: Call of Duty: Black Ops / 2010 / console 6','root@localhost','2026-11-19 15:03:30'),
(224,'jogo','INSERT',74,'Novo jogo: Call of Duty: Modern Warfare 2 (2009)','root@localhost','2026-11-19 15:03:30'),
(225,'jogo_desenvolvedora','INSERT',74,'Jogo 74 vinculado à desenvolvedora 64','root@localhost','2026-11-19 15:03:30'),
(226,'jogo','UPDATE',74,'Antes: Call of Duty: Modern Warfare 2 / 2009 / console 6 | Depois: Call of Duty: Modern Warfare 2 / 2009 / console 6','root@localhost','2026-11-19 15:03:30'),
(227,'jogo','INSERT',75,'Novo jogo: Sports Champions 2 (2012)','root@localhost','2026-11-19 15:03:30'),
(228,'jogo_desenvolvedora','INSERT',75,'Jogo 75 vinculado à desenvolvedora 65','root@localhost','2026-11-19 15:03:30'),
(229,'jogo','UPDATE',75,'Antes: Sports Champions 2 / 2012 / console 6 | Depois: Sports Champions 2 / 2012 / console 6','root@localhost','2026-11-19 15:03:30'),
(230,'jogo','INSERT',76,'Novo jogo: Mortal Kombat vs. DC Universe (2008)','root@localhost','2026-11-19 15:03:30'),
(231,'jogo_desenvolvedora','INSERT',76,'Jogo 76 vinculado à desenvolvedora 66','root@localhost','2026-11-19 15:03:30'),
(232,'jogo','UPDATE',76,'Antes: Mortal Kombat vs. DC Universe / 2008 / console 6 | Depois: Mortal Kombat vs. DC Universe / 2008 / console 6','root@localhost','2026-11-19 15:03:30'),
(233,'jogo','INSERT',77,'Novo jogo: FIFA 12 (2011)','root@localhost','2026-11-19 15:03:30'),
(234,'jogo_desenvolvedora','INSERT',77,'Jogo 77 vinculado à desenvolvedora 44','root@localhost','2026-11-19 15:03:30'),
(235,'jogo','UPDATE',77,'Antes: FIFA 12 / 2011 / console 6 | Depois: FIFA 12 / 2011 / console 6','root@localhost','2026-11-19 15:03:30'),
(236,'jogo','INSERT',78,'Novo jogo: FIFA 14 (2013)','root@localhost','2026-11-19 15:03:30'),
(237,'jogo_desenvolvedora','INSERT',78,'Jogo 78 vinculado à desenvolvedora 44','root@localhost','2026-11-19 15:03:30'),
(238,'jogo','UPDATE',78,'Antes: FIFA 14 / 2013 / console 6 | Depois: FIFA 14 / 2013 / console 6','root@localhost','2026-11-19 15:03:30'),
(239,'jogo','INSERT',79,'Novo jogo: FIFA 15 (2014)','root@localhost','2026-11-19 15:03:30'),
(240,'jogo_desenvolvedora','INSERT',79,'Jogo 79 vinculado à desenvolvedora 44','root@localhost','2026-11-19 15:03:30'),
(241,'jogo','UPDATE',79,'Antes: FIFA 15 / 2014 / console 6 | Depois: FIFA 15 / 2014 / console 6','root@localhost','2026-11-19 15:03:30'),
(242,'jogo','INSERT',80,'Novo jogo: Metal Gear Solid V: The Phantom Pain (2015)','root@localhost','2026-11-19 15:03:30'),
(243,'jogo_desenvolvedora','INSERT',80,'Jogo 80 vinculado à desenvolvedora 70','root@localhost','2026-11-19 15:03:30'),
(244,'jogo','UPDATE',80,'Antes: Metal Gear Solid V: The Phantom Pain / 2015 / console 5 | Depois: Metal Gear Solid V: The Phantom Pain / 2015 / console 5','root@localhost','2026-11-19 15:03:30'),
(245,'jogo','INSERT',81,'Novo jogo: Titanfall (2014)','root@localhost','2026-11-19 15:03:30'),
(246,'jogo_desenvolvedora','INSERT',81,'Jogo 81 vinculado à desenvolvedora 71','root@localhost','2026-11-19 15:03:30'),
(247,'jogo_desenvolvedora','INSERT',81,'Jogo 81 vinculado à desenvolvedora 72','root@localhost','2026-11-19 15:03:30'),
(248,'jogo','UPDATE',81,'Antes: Titanfall / 2014 / console 5 | Depois: Titanfall / 2014 / console 5','root@localhost','2026-11-19 15:03:30'),
(249,'jogo','INSERT',82,'Novo jogo: Need for Speed: Hot Pursuit (2010)','root@localhost','2026-11-19 15:03:30'),
(250,'jogo_desenvolvedora','INSERT',82,'Jogo 82 vinculado à desenvolvedora 73','root@localhost','2026-11-19 15:03:30'),
(251,'jogo','UPDATE',82,'Antes: Need for Speed: Hot Pursuit / 2010 / console 5 | Depois: Need for Speed: Hot Pursuit / 2010 / console 5','root@localhost','2026-11-19 15:03:30'),
(252,'jogo','INSERT',83,'Novo jogo: Grand Theft Auto V (2013)','root@localhost','2026-11-19 15:03:30'),
(253,'jogo_desenvolvedora','INSERT',83,'Jogo 83 vinculado à desenvolvedora 74','root@localhost','2026-11-19 15:03:30'),
(254,'jogo','UPDATE',83,'Antes: Grand Theft Auto V / 2013 / console 5 | Depois: Grand Theft Auto V / 2013 / console 5','root@localhost','2026-11-19 15:03:30'),
(255,'jogo','INSERT',84,'Novo jogo: Resident Evil: Revelations (2013)','root@localhost','2026-11-19 15:03:30'),
(256,'jogo_desenvolvedora','INSERT',84,'Jogo 84 vinculado à desenvolvedora 75','root@localhost','2026-11-19 15:03:30'),
(257,'jogo','UPDATE',84,'Antes: Resident Evil: Revelations / 2013 / console 5 | Depois: Resident Evil: Revelations / 2013 / console 5','root@localhost','2026-11-19 15:03:30'),
(258,'jogo','INSERT',85,'Novo jogo: The LEGO Movie Videogame (2014)','root@localhost','2026-11-19 15:03:30'),
(259,'jogo_desenvolvedora','INSERT',85,'Jogo 85 vinculado à desenvolvedora 41','root@localhost','2026-11-19 15:03:30'),
(260,'jogo','UPDATE',85,'Antes: The LEGO Movie Videogame / 2014 / console 5 | Depois: The LEGO Movie Videogame / 2014 / console 5','root@localhost','2026-11-19 15:03:30'),
(261,'jogo','UPDATE',19,'Antes: Halo 3 / 2007 / console 5 | Depois: Halo 3 / 2007 / console 5','root@localhost','2026-11-19 15:03:30'),
(262,'jogo','INSERT',86,'Novo jogo: Borderlands 2 (2012)','root@localhost','2026-11-19 15:03:30'),
(263,'jogo_desenvolvedora','INSERT',86,'Jogo 86 vinculado à desenvolvedora 77','root@localhost','2026-11-19 15:03:30'),
(264,'jogo','UPDATE',86,'Antes: Borderlands 2 / 2012 / console 5 | Depois: Borderlands 2 / 2012 / console 5','root@localhost','2026-11-19 15:03:30'),
(265,'jogo','INSERT',87,'Novo jogo: Minecraft: Xbox 360 Edition (2012)','root@localhost','2026-11-19 15:03:30'),
(266,'jogo_desenvolvedora','INSERT',87,'Jogo 87 vinculado à desenvolvedora 38','root@localhost','2026-11-19 15:03:30'),
(267,'jogo_desenvolvedora','INSERT',87,'Jogo 87 vinculado à desenvolvedora 39','root@localhost','2026-11-19 15:03:30'),
(268,'jogo','UPDATE',87,'Antes: Minecraft: Xbox 360 Edition / 2012 / console 5 | Depois: Minecraft: Xbox 360 Edition / 2012 / console 5','root@localhost','2026-11-19 15:03:30'),
(269,'jogo','INSERT',88,'Novo jogo: Resident Evil 5 (2009)','root@localhost','2026-11-19 15:03:30'),
(270,'jogo_desenvolvedora','INSERT',88,'Jogo 88 vinculado à desenvolvedora 75','root@localhost','2026-11-19 15:03:30'),
(271,'jogo','UPDATE',88,'Antes: Resident Evil 5 / 2009 / console 5 | Depois: Resident Evil 5 / 2009 / console 5','root@localhost','2026-11-19 15:03:30'),
(272,'jogo','INSERT',89,'Novo jogo: LEGO Pirates of the Caribbean: The Video Game (2011)','root@localhost','2026-11-19 15:03:30'),
(273,'jogo_desenvolvedora','INSERT',89,'Jogo 89 vinculado à desenvolvedora 41','root@localhost','2026-11-19 15:03:30'),
(274,'jogo','UPDATE',89,'Antes: LEGO Pirates of the Caribbean: The Video Game / 2011 / console 5 | Depois: LEGO Pirates of the Caribbean: The Video Game / 2011 / console 5','root@localhost','2026-11-19 15:03:30'),
(275,'jogo','INSERT',90,'Novo jogo: LEGO Marvel Super Heroes (2013)','root@localhost','2026-11-19 15:03:30'),
(276,'jogo_desenvolvedora','INSERT',90,'Jogo 90 vinculado à desenvolvedora 41','root@localhost','2026-11-19 15:03:30'),
(277,'jogo','UPDATE',90,'Antes: LEGO Marvel Super Heroes / 2013 / console 5 | Depois: LEGO Marvel Super Heroes / 2013 / console 5','root@localhost','2026-11-19 15:03:30'),
(278,'jogo','INSERT',91,'Novo jogo: Rapala Pro Bass Fishing (2010)','root@localhost','2026-11-19 15:03:30'),
(279,'jogo_desenvolvedora','INSERT',91,'Jogo 91 vinculado à desenvolvedora 83','root@localhost','2026-11-19 15:03:30'),
(280,'jogo','UPDATE',91,'Antes: Rapala Pro Bass Fishing / 2010 / console 5 | Depois: Rapala Pro Bass Fishing / 2010 / console 5','root@localhost','2026-11-19 15:03:30'),
(281,'jogo','INSERT',92,'Novo jogo: Kinect Star Wars (2012)','root@localhost','2026-11-19 15:03:30'),
(282,'jogo_desenvolvedora','INSERT',92,'Jogo 92 vinculado à desenvolvedora 84','root@localhost','2026-11-19 15:03:30'),
(283,'jogo','UPDATE',92,'Antes: Kinect Star Wars / 2012 / console 5 | Depois: Kinect Star Wars / 2012 / console 5','root@localhost','2026-11-19 15:03:30'),
(284,'jogo','INSERT',93,'Novo jogo: Nike+ Kinect Training (2012)','root@localhost','2026-11-19 15:03:30'),
(285,'jogo_desenvolvedora','INSERT',93,'Jogo 93 vinculado à desenvolvedora 85','root@localhost','2026-11-19 15:03:30'),
(286,'jogo','UPDATE',93,'Antes: Nike+ Kinect Training / 2012 / console 5 | Depois: Nike+ Kinect Training / 2012 / console 5','root@localhost','2026-11-19 15:03:30'),
(287,'jogo','INSERT',94,'Novo jogo: Your Shape: Fitness Evolved (2010)','root@localhost','2026-11-19 15:03:30'),
(288,'jogo_desenvolvedora','INSERT',94,'Jogo 94 vinculado à desenvolvedora 43','root@localhost','2026-11-19 15:03:30'),
(289,'jogo','UPDATE',94,'Antes: Your Shape: Fitness Evolved / 2010 / console 5 | Depois: Your Shape: Fitness Evolved / 2010 / console 5','root@localhost','2026-11-19 15:03:30'),
(290,'jogo','INSERT',95,'Novo jogo: Kinect: Disneyland Adventures (2011)','root@localhost','2026-11-19 15:03:30'),
(291,'jogo_desenvolvedora','INSERT',95,'Jogo 95 vinculado à desenvolvedora 87','root@localhost','2026-11-19 15:03:30'),
(292,'jogo','UPDATE',95,'Antes: Kinect: Disneyland Adventures / 2011 / console 5 | Depois: Kinect: Disneyland Adventures / 2011 / console 5','root@localhost','2026-11-19 15:03:30'),
(293,'jogo','INSERT',96,'Novo jogo: Dance Central 3 (2012)','root@localhost','2026-11-19 15:03:30'),
(294,'jogo_desenvolvedora','INSERT',96,'Jogo 96 vinculado à desenvolvedora 88','root@localhost','2026-11-19 15:03:30'),
(295,'jogo','UPDATE',96,'Antes: Dance Central 3 / 2012 / console 5 | Depois: Dance Central 3 / 2012 / console 5','root@localhost','2026-11-19 15:03:30'),
(296,'jogo','INSERT',97,'Novo jogo: Just Dance 2015 (2014)','root@localhost','2026-11-19 15:03:30'),
(297,'jogo_desenvolvedora','INSERT',97,'Jogo 97 vinculado à desenvolvedora 89','root@localhost','2026-11-19 15:03:30'),
(298,'jogo','UPDATE',97,'Antes: Just Dance 2015 / 2014 / console 5 | Depois: Just Dance 2015 / 2014 / console 5','root@localhost','2026-11-19 15:03:30'),
(299,'jogo','INSERT',98,'Novo jogo: Just Dance 2017 (2016)','root@localhost','2026-11-19 15:03:30'),
(300,'jogo_desenvolvedora','INSERT',98,'Jogo 98 vinculado à desenvolvedora 89','root@localhost','2026-11-19 15:03:30'),
(301,'jogo','UPDATE',98,'Antes: Just Dance 2017 / 2016 / console 5 | Depois: Just Dance 2017 / 2016 / console 5','root@localhost','2026-11-19 15:03:30'),
(302,'jogo','INSERT',99,'Novo jogo: Game Party: In Motion (2010)','root@localhost','2026-11-19 15:03:30'),
(303,'jogo_desenvolvedora','INSERT',99,'Jogo 99 vinculado à desenvolvedora 91','root@localhost','2026-11-19 15:03:30'),
(304,'jogo','UPDATE',99,'Antes: Game Party: In Motion / 2010 / console 5 | Depois: Game Party: In Motion / 2010 / console 5','root@localhost','2026-11-19 15:03:30'),
(305,'jogo','INSERT',100,'Novo jogo: Ninja Gaiden 3: Razor\'s Edge (2013)','root@localhost','2026-11-19 15:03:30'),
(306,'jogo_desenvolvedora','INSERT',100,'Jogo 100 vinculado à desenvolvedora 59','root@localhost','2026-11-19 15:03:30'),
(307,'jogo','UPDATE',100,'Antes: Ninja Gaiden 3: Razor\'s Edge / 2013 / console 5 | Depois: Ninja Gaiden 3: Razor\'s Edge / 2013 / console 5','root@localhost','2026-11-19 15:03:30'),
(308,'jogo','INSERT',101,'Novo jogo: Call of Duty: Ghosts (2013)','root@localhost','2026-11-19 15:03:30'),
(309,'jogo_desenvolvedora','INSERT',101,'Jogo 101 vinculado à desenvolvedora 64','root@localhost','2026-11-19 15:03:30'),
(310,'jogo','UPDATE',101,'Antes: Call of Duty: Ghosts / 2013 / console 5 | Depois: Call of Duty: Ghosts / 2013 / console 5','root@localhost','2026-11-19 15:03:30'),
(311,'jogo','INSERT',102,'Novo jogo: Call of Duty: Modern Warfare 3 (2011)','root@localhost','2026-11-19 15:03:30'),
(312,'jogo_desenvolvedora','INSERT',102,'Jogo 102 vinculado à desenvolvedora 64','root@localhost','2026-11-19 15:03:30'),
(313,'jogo_desenvolvedora','INSERT',102,'Jogo 102 vinculado à desenvolvedora 95','root@localhost','2026-11-19 15:03:30'),
(314,'jogo','UPDATE',102,'Antes: Call of Duty: Modern Warfare 3 / 2011 / console 5 | Depois: Call of Duty: Modern Warfare 3 / 2011 / console 5','root@localhost','2026-11-19 15:03:30'),
(315,'jogo','INSERT',103,'Novo jogo: Assassin\'s Creed IV: Black Flag (2013)','root@localhost','2026-11-19 15:03:30'),
(316,'jogo_desenvolvedora','INSERT',103,'Jogo 103 vinculado à desenvolvedora 43','root@localhost','2026-11-19 15:03:30'),
(317,'jogo','UPDATE',103,'Antes: Assassin\'s Creed IV: Black Flag / 2013 / console 5 | Depois: Assassin\'s Creed IV: Black Flag / 2013 / console 5','root@localhost','2026-11-19 15:03:30'),
(318,'jogo','INSERT',104,'Novo jogo: Assassin\'s Creed III (2012)','root@localhost','2026-11-19 15:03:30'),
(319,'jogo_desenvolvedora','INSERT',104,'Jogo 104 vinculado à desenvolvedora 43','root@localhost','2026-11-19 15:03:30'),
(320,'jogo','UPDATE',104,'Antes: Assassin\'s Creed III / 2012 / console 5 | Depois: Assassin\'s Creed III / 2012 / console 5','root@localhost','2026-11-19 15:03:30'),
(321,'jogo','INSERT',105,'Novo jogo: Skylanders: Spyro\'s Adventure (2011)','root@localhost','2026-11-19 15:03:30'),
(322,'jogo_desenvolvedora','INSERT',105,'Jogo 105 vinculado à desenvolvedora 98','root@localhost','2026-11-19 15:03:30'),
(323,'jogo','UPDATE',105,'Antes: Skylanders: Spyro\'s Adventure / 2011 / console 5 | Depois: Skylanders: Spyro\'s Adventure / 2011 / console 5','root@localhost','2026-11-19 15:03:30'),
(324,'jogo','UPDATE',20,'Antes: Gears of War / 2006 / console 5 | Depois: Gears of War / 2006 / console 5','root@localhost','2026-11-19 15:03:30'),
(325,'jogo','INSERT',106,'Novo jogo: Gears of War 2 (2008)','root@localhost','2026-11-19 15:03:30'),
(326,'jogo_desenvolvedora','INSERT',106,'Jogo 106 vinculado à desenvolvedora 22','root@localhost','2026-11-19 15:03:30'),
(327,'jogo','UPDATE',106,'Antes: Gears of War 2 / 2008 / console 5 | Depois: Gears of War 2 / 2008 / console 5','root@localhost','2026-11-19 15:03:30'),
(328,'jogo','INSERT',107,'Novo jogo: FIFA 14 (2013)','root@localhost','2026-11-19 15:03:30'),
(329,'jogo_desenvolvedora','INSERT',107,'Jogo 107 vinculado à desenvolvedora 44','root@localhost','2026-11-19 15:03:30'),
(330,'jogo','UPDATE',107,'Antes: FIFA 14 / 2013 / console 5 | Depois: FIFA 14 / 2013 / console 5','root@localhost','2026-11-19 15:03:30'),
(331,'jogo','INSERT',108,'Novo jogo: FIFA 15 (2014)','root@localhost','2026-11-19 15:03:30'),
(332,'jogo_desenvolvedora','INSERT',108,'Jogo 108 vinculado à desenvolvedora 44','root@localhost','2026-11-19 15:03:30'),
(333,'jogo','UPDATE',108,'Antes: FIFA 15 / 2014 / console 5 | Depois: FIFA 15 / 2014 / console 5','root@localhost','2026-11-19 15:03:30'),
(334,'jogo','INSERT',109,'Novo jogo: Pro Evolution Soccer 2014 (2013)','root@localhost','2026-11-19 15:03:30'),
(335,'jogo_desenvolvedora','INSERT',109,'Jogo 109 vinculado à desenvolvedora 49','root@localhost','2026-11-19 15:03:30'),
(336,'jogo','UPDATE',109,'Antes: Pro Evolution Soccer 2014 / 2013 / console 5 | Depois: Pro Evolution Soccer 2014 / 2013 / console 5','root@localhost','2026-11-19 15:03:30'),
(337,'jogo','INSERT',110,'Novo jogo: FIFA 17 (2016)','root@localhost','2026-11-19 15:03:30'),
(338,'jogo_desenvolvedora','INSERT',110,'Jogo 110 vinculado à desenvolvedora 44','root@localhost','2026-11-19 15:03:30'),
(339,'jogo','UPDATE',110,'Antes: FIFA 17 / 2016 / console 5 | Depois: FIFA 17 / 2016 / console 5','root@localhost','2026-11-19 15:03:30'),
(340,'jogo','UPDATE',44,'Antes: Bound by Flame / 2014 / console 5 | Depois: Bound by Flame / 2014 / console 5','root@localhost','2026-11-19 15:05:43'),
(341,'jogo_desenvolvedora','INSERT',44,'Jogo 44 vinculado à desenvolvedora 33','root@localhost','2026-11-19 15:05:43'),
(342,'jogo','UPDATE',44,'Antes: Bound by Flame / 2014 / console 5 | Depois: Bound by Flame / 2014 / console 5','root@localhost','2026-11-19 15:05:43'),
(343,'jogo','UPDATE',44,'Antes: Bound by Flame / 2014 / console 5 | Depois: Bound by Flame / 2014 / console 5','root@localhost','2026-11-19 15:05:43'),
(344,'jogo','UPDATE',110,'Antes: FIFA 17 / 2016 / console 5 | Depois: FIFA 17 / 2016 / console 5','root@localhost','2026-11-19 15:05:43'),
(345,'jogo','UPDATE',109,'Antes: Pro Evolution Soccer 2014 / 2013 / console 5 | Depois: Pro Evolution Soccer 2014 / 2013 / console 5','root@localhost','2026-11-19 15:05:43'),
(346,'jogo','UPDATE',108,'Antes: FIFA 15 / 2014 / console 5 | Depois: FIFA 15 / 2014 / console 5','root@localhost','2026-11-19 15:05:43'),
(347,'jogo','UPDATE',107,'Antes: FIFA 14 / 2013 / console 5 | Depois: FIFA 14 / 2013 / console 5','root@localhost','2026-11-19 15:05:43'),
(348,'jogo','UPDATE',106,'Antes: Gears of War 2 / 2008 / console 5 | Depois: Gears of War 2 / 2008 / console 5','root@localhost','2026-11-19 15:05:43'),
(349,'jogo','UPDATE',20,'Antes: Gears of War / 2006 / console 5 | Depois: Gears of War / 2006 / console 5','root@localhost','2026-11-19 15:05:43'),
(350,'jogo','UPDATE',105,'Antes: Skylanders: Spyro\'s Adventure / 2011 / console 5 | Depois: Skylanders: Spyro\'s Adventure / 2011 / console 5','root@localhost','2026-11-19 15:05:43'),
(351,'jogo','UPDATE',104,'Antes: Assassin\'s Creed III / 2012 / console 5 | Depois: Assassin\'s Creed III / 2012 / console 5','root@localhost','2026-11-19 15:05:43'),
(352,'jogo','UPDATE',103,'Antes: Assassin\'s Creed IV: Black Flag / 2013 / console 5 | Depois: Assassin\'s Creed IV: Black Flag / 2013 / console 5','root@localhost','2026-11-19 15:05:43'),
(353,'jogo','UPDATE',102,'Antes: Call of Duty: Modern Warfare 3 / 2011 / console 5 | Depois: Call of Duty: Modern Warfare 3 / 2011 / console 5','root@localhost','2026-11-19 15:05:43'),
(354,'jogo','UPDATE',101,'Antes: Call of Duty: Ghosts / 2013 / console 5 | Depois: Call of Duty: Ghosts / 2013 / console 5','root@localhost','2026-11-19 15:05:43'),
(355,'jogo','UPDATE',100,'Antes: Ninja Gaiden 3: Razor\'s Edge / 2013 / console 5 | Depois: Ninja Gaiden 3: Razor\'s Edge / 2013 / console 5','root@localhost','2026-11-19 15:05:43'),
(356,'jogo','UPDATE',99,'Antes: Game Party: In Motion / 2010 / console 5 | Depois: Game Party: In Motion / 2010 / console 5','root@localhost','2026-11-19 15:05:43'),
(357,'jogo','UPDATE',98,'Antes: Just Dance 2017 / 2016 / console 5 | Depois: Just Dance 2017 / 2016 / console 5','root@localhost','2026-11-19 15:05:43'),
(358,'jogo','UPDATE',97,'Antes: Just Dance 2015 / 2014 / console 5 | Depois: Just Dance 2015 / 2014 / console 5','root@localhost','2026-11-19 15:05:43'),
(359,'jogo','UPDATE',96,'Antes: Dance Central 3 / 2012 / console 5 | Depois: Dance Central 3 / 2012 / console 5','root@localhost','2026-11-19 15:05:43'),
(360,'jogo','UPDATE',95,'Antes: Kinect: Disneyland Adventures / 2011 / console 5 | Depois: Kinect: Disneyland Adventures / 2011 / console 5','root@localhost','2026-11-19 15:05:43'),
(361,'jogo','UPDATE',94,'Antes: Your Shape: Fitness Evolved / 2010 / console 5 | Depois: Your Shape: Fitness Evolved / 2010 / console 5','root@localhost','2026-11-19 15:05:43'),
(362,'jogo','UPDATE',93,'Antes: Nike+ Kinect Training / 2012 / console 5 | Depois: Nike+ Kinect Training / 2012 / console 5','root@localhost','2026-11-19 15:05:43'),
(363,'jogo','UPDATE',92,'Antes: Kinect Star Wars / 2012 / console 5 | Depois: Kinect Star Wars / 2012 / console 5','root@localhost','2026-11-19 15:05:43'),
(364,'jogo','UPDATE',91,'Antes: Rapala Pro Bass Fishing / 2010 / console 5 | Depois: Rapala Pro Bass Fishing / 2010 / console 5','root@localhost','2026-11-19 15:05:43'),
(365,'jogo','UPDATE',90,'Antes: LEGO Marvel Super Heroes / 2013 / console 5 | Depois: LEGO Marvel Super Heroes / 2013 / console 5','root@localhost','2026-11-19 15:05:43'),
(366,'jogo','UPDATE',89,'Antes: LEGO Pirates of the Caribbean: The Video Game / 2011 / console 5 | Depois: LEGO Pirates of the Caribbean: The Video Game / 2011 / console 5','root@localhost','2026-11-19 15:05:43'),
(367,'jogo','UPDATE',88,'Antes: Resident Evil 5 / 2009 / console 5 | Depois: Resident Evil 5 / 2009 / console 5','root@localhost','2026-11-19 15:05:43'),
(368,'jogo','UPDATE',87,'Antes: Minecraft: Xbox 360 Edition / 2012 / console 5 | Depois: Minecraft: Xbox 360 Edition / 2012 / console 5','root@localhost','2026-11-19 15:05:43'),
(369,'jogo','UPDATE',86,'Antes: Borderlands 2 / 2012 / console 5 | Depois: Borderlands 2 / 2012 / console 5','root@localhost','2026-11-19 15:05:43'),
(370,'jogo','UPDATE',19,'Antes: Halo 3 / 2007 / console 5 | Depois: Halo 3 / 2007 / console 5','root@localhost','2026-11-19 15:05:43'),
(371,'jogo','UPDATE',85,'Antes: The LEGO Movie Videogame / 2014 / console 5 | Depois: The LEGO Movie Videogame / 2014 / console 5','root@localhost','2026-11-19 15:05:43'),
(372,'jogo','UPDATE',44,'Antes: Bound by Flame / 2014 / console 5 | Depois: Bound by Flame / 2014 / console 5','root@localhost','2026-11-19 15:05:43'),
(373,'jogo','DELETE',89,'Jogo removido: LEGO Pirates of the Caribbean: The Video Game','root@localhost','2026-11-19 15:06:03'),
(374,'jogo','UPDATE',90,'Antes: LEGO Marvel Super Heroes / 2013 / console 5 | Depois: LEGO Marvel Super Heroes / 2013 / console 5','root@localhost','2026-11-19 15:06:03'),
(375,'jogo','UPDATE',91,'Antes: Rapala Pro Bass Fishing / 2010 / console 5 | Depois: Rapala Pro Bass Fishing / 2010 / console 5','root@localhost','2026-11-19 15:06:03'),
(376,'jogo','UPDATE',92,'Antes: Kinect Star Wars / 2012 / console 5 | Depois: Kinect Star Wars / 2012 / console 5','root@localhost','2026-11-19 15:06:03'),
(377,'jogo','UPDATE',93,'Antes: Nike+ Kinect Training / 2012 / console 5 | Depois: Nike+ Kinect Training / 2012 / console 5','root@localhost','2026-11-19 15:06:03'),
(378,'jogo','UPDATE',94,'Antes: Your Shape: Fitness Evolved / 2010 / console 5 | Depois: Your Shape: Fitness Evolved / 2010 / console 5','root@localhost','2026-11-19 15:06:03'),
(379,'jogo','UPDATE',95,'Antes: Kinect: Disneyland Adventures / 2011 / console 5 | Depois: Kinect: Disneyland Adventures / 2011 / console 5','root@localhost','2026-11-19 15:06:03'),
(380,'jogo','UPDATE',96,'Antes: Dance Central 3 / 2012 / console 5 | Depois: Dance Central 3 / 2012 / console 5','root@localhost','2026-11-19 15:06:03'),
(381,'jogo','UPDATE',97,'Antes: Just Dance 2015 / 2014 / console 5 | Depois: Just Dance 2015 / 2014 / console 5','root@localhost','2026-11-19 15:06:03'),
(382,'jogo','UPDATE',98,'Antes: Just Dance 2017 / 2016 / console 5 | Depois: Just Dance 2017 / 2016 / console 5','root@localhost','2026-11-19 15:06:03'),
(383,'jogo','UPDATE',99,'Antes: Game Party: In Motion / 2010 / console 5 | Depois: Game Party: In Motion / 2010 / console 5','root@localhost','2026-11-19 15:06:03'),
(384,'jogo','UPDATE',100,'Antes: Ninja Gaiden 3: Razor\'s Edge / 2013 / console 5 | Depois: Ninja Gaiden 3: Razor\'s Edge / 2013 / console 5','root@localhost','2026-11-19 15:06:03'),
(385,'jogo','UPDATE',101,'Antes: Call of Duty: Ghosts / 2013 / console 5 | Depois: Call of Duty: Ghosts / 2013 / console 5','root@localhost','2026-11-19 15:06:03'),
(386,'jogo','UPDATE',102,'Antes: Call of Duty: Modern Warfare 3 / 2011 / console 5 | Depois: Call of Duty: Modern Warfare 3 / 2011 / console 5','root@localhost','2026-11-19 15:06:03'),
(387,'jogo','UPDATE',103,'Antes: Assassin\'s Creed IV: Black Flag / 2013 / console 5 | Depois: Assassin\'s Creed IV: Black Flag / 2013 / console 5','root@localhost','2026-11-19 15:06:03'),
(388,'jogo','UPDATE',104,'Antes: Assassin\'s Creed III / 2012 / console 5 | Depois: Assassin\'s Creed III / 2012 / console 5','root@localhost','2026-11-19 15:06:03'),
(389,'jogo','UPDATE',105,'Antes: Skylanders: Spyro\'s Adventure / 2011 / console 5 | Depois: Skylanders: Spyro\'s Adventure / 2011 / console 5','root@localhost','2026-11-19 15:06:03'),
(390,'jogo','UPDATE',20,'Antes: Gears of War / 2006 / console 5 | Depois: Gears of War / 2006 / console 5','root@localhost','2026-11-19 15:06:03'),
(391,'jogo','UPDATE',106,'Antes: Gears of War 2 / 2008 / console 5 | Depois: Gears of War 2 / 2008 / console 5','root@localhost','2026-11-19 15:06:03'),
(392,'jogo','UPDATE',107,'Antes: FIFA 14 / 2013 / console 5 | Depois: FIFA 14 / 2013 / console 5','root@localhost','2026-11-19 15:06:03'),
(393,'jogo','UPDATE',108,'Antes: FIFA 15 / 2014 / console 5 | Depois: FIFA 15 / 2014 / console 5','root@localhost','2026-11-19 15:06:03'),
(394,'jogo','UPDATE',109,'Antes: Pro Evolution Soccer 2014 / 2013 / console 5 | Depois: Pro Evolution Soccer 2014 / 2013 / console 5','root@localhost','2026-11-19 15:06:03'),
(395,'jogo','UPDATE',110,'Antes: FIFA 17 / 2016 / console 5 | Depois: FIFA 17 / 2016 / console 5','root@localhost','2026-11-19 15:06:03'),
(396,'jogo','UPDATE',38,'Antes: Lego Piratas do caribe / 2011 / console 5 | Depois: Lego Piratas do caribe / 2011 / console 5','root@localhost','2026-11-19 15:06:32'),
(397,'jogo','UPDATE',38,'Antes: Lego Piratas do caribe / 2011 / console 5 | Depois: Lego Piratas do caribe / 2011 / console 5','root@localhost','2026-11-19 15:06:32'),
(398,'jogo','UPDATE',38,'Antes: Lego Piratas do caribe / 2011 / console 5 | Depois: Lego Piratas do caribe / 2011 / console 5','root@localhost','2026-11-19 15:06:32'),
(399,'jogo','UPDATE',38,'Antes: Lego Piratas do caribe / 2011 / console 5 | Depois: Lego Piratas do caribe / 2011 / console 5','root@localhost','2026-11-19 15:06:32'),
(400,'jogo','UPDATE',38,'Antes: Lego Piratas do caribe / 2011 / console 5 | Depois: Lego Piratas do caribe / 2011 / console 5','root@localhost','2026-11-19 15:06:49'),
(401,'jogo','UPDATE',38,'Antes: Lego Piratas do caribe / 2011 / console 5 | Depois: Lego Piratas do caribe / 2011 / console 5','root@localhost','2026-11-19 15:06:49'),
(402,'jogo','UPDATE',38,'Antes: Lego Piratas do caribe / 2011 / console 5 | Depois: Lego Piratas do caribe / 2011 / console 5','root@localhost','2026-11-19 15:06:49'),
(403,'jogo','INSERT',111,'Novo jogo: club penguin (2009)','root@localhost','2026-11-19 15:08:09'),
(404,'jogo','UPDATE',111,'Antes: club penguin / 2009 / console 12 | Depois: club penguin / 2009 / console 12','root@localhost','2026-11-19 15:08:09'),
(405,'jogo','UPDATE',111,'Antes: club penguin / 2009 / console 12 | Depois: club penguin / 2009 / console 12','root@localhost','2026-11-19 15:08:09'),
(406,'jogo','UPDATE',111,'Antes: club penguin / 2009 / console 12 | Depois: club penguin / 2009 / console 12','root@localhost','2026-11-19 15:08:09'),
(407,'jogo','UPDATE',63,'Antes: Gears of War 4 / 2016 / console 11 | Depois: Gears of War 4 / 2016 / console 11','root@localhost','2026-11-19 15:09:34'),
(408,'jogo_desenvolvedora','INSERT',63,'Jogo 63 vinculado à desenvolvedora 53','root@localhost','2026-11-19 15:09:34'),
(409,'jogo','UPDATE',63,'Antes: Gears of War 4 / 2016 / console 11 | Depois: Gears of War 4 / 2016 / console 11','root@localhost','2026-11-19 15:09:34'),
(410,'jogo','UPDATE',63,'Antes: Gears of War 4 / 2016 / console 11 | Depois: Gears of War 4 / 2016 / console 11','root@localhost','2026-11-19 15:09:34'),
(411,'jogo','UPDATE',64,'Antes: Far Cry 6 / 2021 / console 11 | Depois: Far Cry 6 / 2021 / console 11','root@localhost','2026-11-19 15:09:34'),
(412,'jogo','UPDATE',22,'Antes: Uncharted 2: Among Thieves / 2009 / console 6 | Depois: Uncharted 2: Among Thieves / 2009 / console 6','root@localhost','2026-11-19 15:09:34'),
(413,'jogo','UPDATE',65,'Antes: Gran Turismo 5 / 2010 / console 6 | Depois: Gran Turismo 5 / 2010 / console 6','root@localhost','2026-11-19 15:09:34'),
(414,'jogo','UPDATE',66,'Antes: Assassin\'s Creed II / 2009 / console 6 | Depois: Assassin\'s Creed II / 2009 / console 6','root@localhost','2026-11-19 15:09:34'),
(415,'jogo','UPDATE',67,'Antes: Batman: Arkham Asylum Game of the Year Edition / 2010 / console 6 | Depois: Batman: Arkham Asylum Game of the Year Edition / 2010 / console 6','root@localhost','2026-11-19 15:09:34'),
(416,'jogo','UPDATE',68,'Antes: Gran Turismo 5 Prologue / 2007 / console 6 | Depois: Gran Turismo 5 Prologue / 2007 / console 6','root@localhost','2026-11-19 15:09:34'),
(417,'jogo','UPDATE',69,'Antes: Ninja Gaiden Sigma 2 / 2009 / console 6 | Depois: Ninja Gaiden Sigma 2 / 2009 / console 6','root@localhost','2026-11-19 15:09:34'),
(418,'jogo','UPDATE',70,'Antes: LEGO Batman 3: Beyond Gotham / 2014 / console 6 | Depois: LEGO Batman 3: Beyond Gotham / 2014 / console 6','root@localhost','2026-11-19 15:09:34'),
(419,'jogo','UPDATE',71,'Antes: South Park: The Stick of Truth / 2014 / console 6 | Depois: South Park: The Stick of Truth / 2014 / console 6','root@localhost','2026-11-19 15:09:34'),
(420,'jogo','UPDATE',72,'Antes: Thief / 2014 / console 6 | Depois: Thief / 2014 / console 6','root@localhost','2026-11-19 15:09:34'),
(421,'jogo','UPDATE',73,'Antes: Call of Duty: Black Ops / 2010 / console 6 | Depois: Call of Duty: Black Ops / 2010 / console 6','root@localhost','2026-11-19 15:09:34'),
(422,'jogo','UPDATE',74,'Antes: Call of Duty: Modern Warfare 2 / 2009 / console 6 | Depois: Call of Duty: Modern Warfare 2 / 2009 / console 6','root@localhost','2026-11-19 15:09:34'),
(423,'jogo','UPDATE',75,'Antes: Sports Champions 2 / 2012 / console 6 | Depois: Sports Champions 2 / 2012 / console 6','root@localhost','2026-11-19 15:09:34'),
(424,'jogo','UPDATE',76,'Antes: Mortal Kombat vs. DC Universe / 2008 / console 6 | Depois: Mortal Kombat vs. DC Universe / 2008 / console 6','root@localhost','2026-11-19 15:09:34'),
(425,'jogo','UPDATE',77,'Antes: FIFA 12 / 2011 / console 6 | Depois: FIFA 12 / 2011 / console 6','root@localhost','2026-11-19 15:09:34'),
(426,'jogo','UPDATE',78,'Antes: FIFA 14 / 2013 / console 6 | Depois: FIFA 14 / 2013 / console 6','root@localhost','2026-11-19 15:09:34'),
(427,'jogo','UPDATE',79,'Antes: FIFA 15 / 2014 / console 6 | Depois: FIFA 15 / 2014 / console 6','root@localhost','2026-11-19 15:09:34'),
(428,'jogo','UPDATE',38,'Antes: Lego Piratas do caribe / 2011 / console 5 | Depois: Lego Piratas do caribe / 2011 / console 5','root@localhost','2026-11-19 15:09:34'),
(429,'jogo','UPDATE',111,'Antes: club penguin / 2009 / console 12 | Depois: club penguin / 2009 / console 12','root@localhost','2026-11-19 15:09:34'),
(430,'jogo','UPDATE',111,'Antes: club penguin / 2009 / console 12 | Depois: club penguin / 2009 / console 12','root@localhost','2026-11-19 15:09:34'),
(431,'jogo','UPDATE',38,'Antes: Lego Piratas do caribe / 2011 / console 5 | Depois: Lego Piratas do caribe / 2011 / console 5','root@localhost','2026-11-19 15:09:34'),
(432,'jogo','UPDATE',79,'Antes: FIFA 15 / 2014 / console 6 | Depois: FIFA 15 / 2014 / console 6','root@localhost','2026-11-19 15:09:34'),
(433,'jogo','UPDATE',78,'Antes: FIFA 14 / 2013 / console 6 | Depois: FIFA 14 / 2013 / console 6','root@localhost','2026-11-19 15:09:34'),
(434,'jogo','UPDATE',77,'Antes: FIFA 12 / 2011 / console 6 | Depois: FIFA 12 / 2011 / console 6','root@localhost','2026-11-19 15:09:34'),
(435,'jogo','UPDATE',76,'Antes: Mortal Kombat vs. DC Universe / 2008 / console 6 | Depois: Mortal Kombat vs. DC Universe / 2008 / console 6','root@localhost','2026-11-19 15:09:34'),
(436,'jogo','UPDATE',75,'Antes: Sports Champions 2 / 2012 / console 6 | Depois: Sports Champions 2 / 2012 / console 6','root@localhost','2026-11-19 15:09:34'),
(437,'jogo','UPDATE',74,'Antes: Call of Duty: Modern Warfare 2 / 2009 / console 6 | Depois: Call of Duty: Modern Warfare 2 / 2009 / console 6','root@localhost','2026-11-19 15:09:34'),
(438,'jogo','UPDATE',73,'Antes: Call of Duty: Black Ops / 2010 / console 6 | Depois: Call of Duty: Black Ops / 2010 / console 6','root@localhost','2026-11-19 15:09:34'),
(439,'jogo','UPDATE',72,'Antes: Thief / 2014 / console 6 | Depois: Thief / 2014 / console 6','root@localhost','2026-11-19 15:09:34'),
(440,'jogo','UPDATE',71,'Antes: South Park: The Stick of Truth / 2014 / console 6 | Depois: South Park: The Stick of Truth / 2014 / console 6','root@localhost','2026-11-19 15:09:34'),
(441,'jogo','UPDATE',70,'Antes: LEGO Batman 3: Beyond Gotham / 2014 / console 6 | Depois: LEGO Batman 3: Beyond Gotham / 2014 / console 6','root@localhost','2026-11-19 15:09:34'),
(442,'jogo','UPDATE',69,'Antes: Ninja Gaiden Sigma 2 / 2009 / console 6 | Depois: Ninja Gaiden Sigma 2 / 2009 / console 6','root@localhost','2026-11-19 15:09:34'),
(443,'jogo','UPDATE',68,'Antes: Gran Turismo 5 Prologue / 2007 / console 6 | Depois: Gran Turismo 5 Prologue / 2007 / console 6','root@localhost','2026-11-19 15:09:34'),
(444,'jogo','UPDATE',67,'Antes: Batman: Arkham Asylum Game of the Year Edition / 2010 / console 6 | Depois: Batman: Arkham Asylum Game of the Year Edition / 2010 / console 6','root@localhost','2026-11-19 15:09:34'),
(445,'jogo','UPDATE',66,'Antes: Assassin\'s Creed II / 2009 / console 6 | Depois: Assassin\'s Creed II / 2009 / console 6','root@localhost','2026-11-19 15:09:34'),
(446,'jogo','UPDATE',65,'Antes: Gran Turismo 5 / 2010 / console 6 | Depois: Gran Turismo 5 / 2010 / console 6','root@localhost','2026-11-19 15:09:34'),
(447,'jogo','UPDATE',22,'Antes: Uncharted 2: Among Thieves / 2009 / console 6 | Depois: Uncharted 2: Among Thieves / 2009 / console 6','root@localhost','2026-11-19 15:09:34'),
(448,'jogo','UPDATE',64,'Antes: Far Cry 6 / 2021 / console 11 | Depois: Far Cry 6 / 2021 / console 11','root@localhost','2026-11-19 15:09:34'),
(449,'jogo','UPDATE',63,'Antes: Gears of War 4 / 2016 / console 11 | Depois: Gears of War 4 / 2016 / console 11','root@localhost','2026-11-19 15:09:34'),
(450,'jogo','UPDATE',63,'Antes: Gears of War 4 / 2016 / console 11 | Depois: Gears of War 4 / 2016 / console 11','root@localhost','2026-11-19 15:09:34'),
(451,'jogo','UPDATE',63,'Antes: Gears of War 4 / 2016 / console 11 | Depois: Gears of War 4 / 2016 / console 11','root@localhost','2026-11-19 15:09:59'),
(452,'jogo_desenvolvedora','INSERT',63,'Jogo 63 vinculado à desenvolvedora 53','root@localhost','2026-11-19 15:09:59'),
(453,'jogo','UPDATE',63,'Antes: Gears of War 4 / 2016 / console 11 | Depois: Gears of War 4 / 2016 / console 11','root@localhost','2026-11-19 15:09:59'),
(454,'jogo','UPDATE',63,'Antes: Gears of War 4 / 2016 / console 11 | Depois: Gears of War 4 / 2016 / console 11','root@localhost','2026-11-19 15:09:59'),
(455,'jogo','UPDATE',64,'Antes: Far Cry 6 / 2021 / console 11 | Depois: Far Cry 6 / 2021 / console 11','root@localhost','2026-11-19 15:09:59'),
(456,'jogo','UPDATE',22,'Antes: Uncharted 2: Among Thieves / 2009 / console 6 | Depois: Uncharted 2: Among Thieves / 2009 / console 6','root@localhost','2026-11-19 15:09:59'),
(457,'jogo','UPDATE',65,'Antes: Gran Turismo 5 / 2010 / console 6 | Depois: Gran Turismo 5 / 2010 / console 6','root@localhost','2026-11-19 15:09:59'),
(458,'jogo','UPDATE',66,'Antes: Assassin\'s Creed II / 2009 / console 6 | Depois: Assassin\'s Creed II / 2009 / console 6','root@localhost','2026-11-19 15:09:59'),
(459,'jogo','UPDATE',67,'Antes: Batman: Arkham Asylum Game of the Year Edition / 2010 / console 6 | Depois: Batman: Arkham Asylum Game of the Year Edition / 2010 / console 6','root@localhost','2026-11-19 15:09:59'),
(460,'jogo','UPDATE',68,'Antes: Gran Turismo 5 Prologue / 2007 / console 6 | Depois: Gran Turismo 5 Prologue / 2007 / console 6','root@localhost','2026-11-19 15:09:59'),
(461,'jogo','UPDATE',69,'Antes: Ninja Gaiden Sigma 2 / 2009 / console 6 | Depois: Ninja Gaiden Sigma 2 / 2009 / console 6','root@localhost','2026-11-19 15:09:59'),
(462,'jogo','UPDATE',70,'Antes: LEGO Batman 3: Beyond Gotham / 2014 / console 6 | Depois: LEGO Batman 3: Beyond Gotham / 2014 / console 6','root@localhost','2026-11-19 15:09:59'),
(463,'jogo','UPDATE',71,'Antes: South Park: The Stick of Truth / 2014 / console 6 | Depois: South Park: The Stick of Truth / 2014 / console 6','root@localhost','2026-11-19 15:09:59'),
(464,'jogo','UPDATE',72,'Antes: Thief / 2014 / console 6 | Depois: Thief / 2014 / console 6','root@localhost','2026-11-19 15:09:59'),
(465,'jogo','UPDATE',73,'Antes: Call of Duty: Black Ops / 2010 / console 6 | Depois: Call of Duty: Black Ops / 2010 / console 6','root@localhost','2026-11-19 15:09:59'),
(466,'jogo','UPDATE',74,'Antes: Call of Duty: Modern Warfare 2 / 2009 / console 6 | Depois: Call of Duty: Modern Warfare 2 / 2009 / console 6','root@localhost','2026-11-19 15:09:59'),
(467,'jogo','UPDATE',75,'Antes: Sports Champions 2 / 2012 / console 6 | Depois: Sports Champions 2 / 2012 / console 6','root@localhost','2026-11-19 15:09:59'),
(468,'jogo','UPDATE',76,'Antes: Mortal Kombat vs. DC Universe / 2008 / console 6 | Depois: Mortal Kombat vs. DC Universe / 2008 / console 6','root@localhost','2026-11-19 15:09:59'),
(469,'jogo','UPDATE',77,'Antes: FIFA 12 / 2011 / console 6 | Depois: FIFA 12 / 2011 / console 6','root@localhost','2026-11-19 15:09:59'),
(470,'jogo','UPDATE',78,'Antes: FIFA 14 / 2013 / console 6 | Depois: FIFA 14 / 2013 / console 6','root@localhost','2026-11-19 15:09:59'),
(471,'jogo','UPDATE',79,'Antes: FIFA 15 / 2014 / console 6 | Depois: FIFA 15 / 2014 / console 6','root@localhost','2026-11-19 15:09:59'),
(472,'jogo','UPDATE',38,'Antes: Lego Piratas do caribe / 2011 / console 5 | Depois: Lego Piratas do caribe / 2011 / console 5','root@localhost','2026-11-19 15:09:59'),
(473,'jogo','UPDATE',111,'Antes: club penguin / 2009 / console 12 | Depois: club penguin / 2009 / console 12','root@localhost','2026-11-19 15:09:59'),
(474,'jogo','UPDATE',111,'Antes: club penguin / 2009 / console 12 | Depois: club penguin / 2009 / console 12','root@localhost','2026-11-19 15:09:59'),
(475,'jogo','UPDATE',38,'Antes: Lego Piratas do caribe / 2011 / console 5 | Depois: Lego Piratas do caribe / 2011 / console 5','root@localhost','2026-11-19 15:09:59'),
(476,'jogo','UPDATE',79,'Antes: FIFA 15 / 2014 / console 6 | Depois: FIFA 15 / 2014 / console 6','root@localhost','2026-11-19 15:09:59'),
(477,'jogo','UPDATE',78,'Antes: FIFA 14 / 2013 / console 6 | Depois: FIFA 14 / 2013 / console 6','root@localhost','2026-11-19 15:09:59'),
(478,'jogo','UPDATE',77,'Antes: FIFA 12 / 2011 / console 6 | Depois: FIFA 12 / 2011 / console 6','root@localhost','2026-11-19 15:09:59'),
(479,'jogo','UPDATE',76,'Antes: Mortal Kombat vs. DC Universe / 2008 / console 6 | Depois: Mortal Kombat vs. DC Universe / 2008 / console 6','root@localhost','2026-11-19 15:09:59'),
(480,'jogo','UPDATE',75,'Antes: Sports Champions 2 / 2012 / console 6 | Depois: Sports Champions 2 / 2012 / console 6','root@localhost','2026-11-19 15:09:59'),
(481,'jogo','UPDATE',74,'Antes: Call of Duty: Modern Warfare 2 / 2009 / console 6 | Depois: Call of Duty: Modern Warfare 2 / 2009 / console 6','root@localhost','2026-11-19 15:09:59'),
(482,'jogo','UPDATE',73,'Antes: Call of Duty: Black Ops / 2010 / console 6 | Depois: Call of Duty: Black Ops / 2010 / console 6','root@localhost','2026-11-19 15:09:59'),
(483,'jogo','UPDATE',72,'Antes: Thief / 2014 / console 6 | Depois: Thief / 2014 / console 6','root@localhost','2026-11-19 15:09:59'),
(484,'jogo','UPDATE',71,'Antes: South Park: The Stick of Truth / 2014 / console 6 | Depois: South Park: The Stick of Truth / 2014 / console 6','root@localhost','2026-11-19 15:09:59'),
(485,'jogo','UPDATE',70,'Antes: LEGO Batman 3: Beyond Gotham / 2014 / console 6 | Depois: LEGO Batman 3: Beyond Gotham / 2014 / console 6','root@localhost','2026-11-19 15:09:59'),
(486,'jogo','UPDATE',69,'Antes: Ninja Gaiden Sigma 2 / 2009 / console 6 | Depois: Ninja Gaiden Sigma 2 / 2009 / console 6','root@localhost','2026-11-19 15:09:59'),
(487,'jogo','UPDATE',68,'Antes: Gran Turismo 5 Prologue / 2007 / console 6 | Depois: Gran Turismo 5 Prologue / 2007 / console 6','root@localhost','2026-11-19 15:09:59'),
(488,'jogo','UPDATE',67,'Antes: Batman: Arkham Asylum Game of the Year Edition / 2010 / console 6 | Depois: Batman: Arkham Asylum Game of the Year Edition / 2010 / console 6','root@localhost','2026-11-19 15:09:59'),
(489,'jogo','UPDATE',66,'Antes: Assassin\'s Creed II / 2009 / console 6 | Depois: Assassin\'s Creed II / 2009 / console 6','root@localhost','2026-11-19 15:09:59'),
(490,'jogo','UPDATE',65,'Antes: Gran Turismo 5 / 2010 / console 6 | Depois: Gran Turismo 5 / 2010 / console 6','root@localhost','2026-11-19 15:09:59'),
(491,'jogo','UPDATE',22,'Antes: Uncharted 2: Among Thieves / 2009 / console 6 | Depois: Uncharted 2: Among Thieves / 2009 / console 6','root@localhost','2026-11-19 15:09:59'),
(492,'jogo','UPDATE',64,'Antes: Far Cry 6 / 2021 / console 11 | Depois: Far Cry 6 / 2021 / console 11','root@localhost','2026-11-19 15:09:59'),
(493,'jogo','UPDATE',63,'Antes: Gears of War 4 / 2016 / console 11 | Depois: Gears of War 4 / 2016 / console 11','root@localhost','2026-11-19 15:09:59'),
(494,'jogo','UPDATE',63,'Antes: Gears of War 4 / 2016 / console 11 | Depois: Gears of War 4 / 2016 / console 11','root@localhost','2026-11-19 15:09:59'),
(495,'jogo','DELETE',45,'Jogo removido: Deadpool','root@localhost','2026-11-19 15:12:11'),
(496,'jogo','UPDATE',46,'Antes: Batman: Arkham Knight / 2015 / console 11 | Depois: Batman: Arkham Knight / 2015 / console 11','root@localhost','2026-11-19 15:12:11'),
(497,'jogo','UPDATE',47,'Antes: Mortal Kombat XL / 2016 / console 11 | Depois: Mortal Kombat XL / 2016 / console 11','root@localhost','2026-11-19 15:12:11'),
(498,'jogo','UPDATE',48,'Antes: Kinect Sports Rivals / 2014 / console 11 | Depois: Kinect Sports Rivals / 2014 / console 11','root@localhost','2026-11-19 15:12:11'),
(499,'jogo','UPDATE',49,'Antes: Minecraft: Xbox One Edition / 2014 / console 11 | Depois: Minecraft: Xbox One Edition / 2014 / console 11','root@localhost','2026-11-19 15:12:11'),
(500,'jogo','UPDATE',50,'Antes: Project Spark / 2014 / console 11 | Depois: Project Spark / 2014 / console 11','root@localhost','2026-11-19 15:12:11'),
(501,'jogo','UPDATE',51,'Antes: LEGO Marvel Super Heroes / 2013 / console 11 | Depois: LEGO Marvel Super Heroes / 2013 / console 11','root@localhost','2026-11-19 15:12:11'),
(502,'jogo','UPDATE',52,'Antes: Rayman Legends / 2014 / console 11 | Depois: Rayman Legends / 2014 / console 11','root@localhost','2026-11-19 15:12:11'),
(503,'jogo','UPDATE',53,'Antes: Tom Clancy\'s Rainbow Six Siege / 2015 / console 11 | Depois: Tom Clancy\'s Rainbow Six Siege / 2015 / console 11','root@localhost','2026-11-19 15:12:11'),
(504,'jogo','UPDATE',54,'Antes: EA Sports UFC / 2014 / console 11 | Depois: EA Sports UFC / 2014 / console 11','root@localhost','2026-11-19 15:12:11'),
(505,'jogo','UPDATE',55,'Antes: FIFA 15 / 2014 / console 11 | Depois: FIFA 15 / 2014 / console 11','root@localhost','2026-11-19 15:12:11'),
(506,'jogo','UPDATE',56,'Antes: LEGO Batman 3: Beyond Gotham / 2014 / console 11 | Depois: LEGO Batman 3: Beyond Gotham / 2014 / console 11','root@localhost','2026-11-19 15:12:11'),
(507,'jogo','UPDATE',57,'Antes: Assassin\'s Creed Valhalla / 2020 / console 11 | Depois: Assassin\'s Creed Valhalla / 2020 / console 11','root@localhost','2026-11-19 15:12:11'),
(508,'jogo','UPDATE',58,'Antes: Far Cry Primal / 2016 / console 11 | Depois: Far Cry Primal / 2016 / console 11','root@localhost','2026-11-19 15:12:11'),
(509,'jogo','UPDATE',59,'Antes: Pro Evolution Soccer 2016 / 2015 / console 11 | Depois: Pro Evolution Soccer 2016 / 2015 / console 11','root@localhost','2026-11-19 15:12:11'),
(510,'jogo','UPDATE',60,'Antes: Injustice 2 / 2017 / console 11 | Depois: Injustice 2 / 2017 / console 11','root@localhost','2026-11-19 15:12:11'),
(511,'jogo','UPDATE',61,'Antes: Immortals Fenyx Rising / 2020 / console 11 | Depois: Immortals Fenyx Rising / 2020 / console 11','root@localhost','2026-11-19 15:12:11'),
(512,'jogo','UPDATE',62,'Antes: Back 4 Blood / 2021 / console 11 | Depois: Back 4 Blood / 2021 / console 11','root@localhost','2026-11-19 15:12:11'),
(513,'jogo','UPDATE',63,'Antes: Gears of War 4 / 2016 / console 11 | Depois: Gears of War 4 / 2016 / console 11','root@localhost','2026-11-19 15:12:11'),
(514,'jogo','UPDATE',64,'Antes: Far Cry 6 / 2021 / console 11 | Depois: Far Cry 6 / 2021 / console 11','root@localhost','2026-11-19 15:12:11'),
(515,'jogo','UPDATE',22,'Antes: Uncharted 2: Among Thieves / 2009 / console 6 | Depois: Uncharted 2: Among Thieves / 2009 / console 6','root@localhost','2026-11-19 15:12:11'),
(516,'jogo','UPDATE',65,'Antes: Gran Turismo 5 / 2010 / console 6 | Depois: Gran Turismo 5 / 2010 / console 6','root@localhost','2026-11-19 15:12:11'),
(517,'jogo','UPDATE',66,'Antes: Assassin\'s Creed II / 2009 / console 6 | Depois: Assassin\'s Creed II / 2009 / console 6','root@localhost','2026-11-19 15:12:11'),
(518,'jogo','UPDATE',67,'Antes: Batman: Arkham Asylum Game of the Year Edition / 2010 / console 6 | Depois: Batman: Arkham Asylum Game of the Year Edition / 2010 / console 6','root@localhost','2026-11-19 15:12:11'),
(519,'jogo','UPDATE',68,'Antes: Gran Turismo 5 Prologue / 2007 / console 6 | Depois: Gran Turismo 5 Prologue / 2007 / console 6','root@localhost','2026-11-19 15:12:11'),
(520,'jogo','UPDATE',69,'Antes: Ninja Gaiden Sigma 2 / 2009 / console 6 | Depois: Ninja Gaiden Sigma 2 / 2009 / console 6','root@localhost','2026-11-19 15:12:11'),
(521,'jogo','UPDATE',70,'Antes: LEGO Batman 3: Beyond Gotham / 2014 / console 6 | Depois: LEGO Batman 3: Beyond Gotham / 2014 / console 6','root@localhost','2026-11-19 15:12:11'),
(522,'jogo','UPDATE',71,'Antes: South Park: The Stick of Truth / 2014 / console 6 | Depois: South Park: The Stick of Truth / 2014 / console 6','root@localhost','2026-11-19 15:12:11'),
(523,'jogo','UPDATE',72,'Antes: Thief / 2014 / console 6 | Depois: Thief / 2014 / console 6','root@localhost','2026-11-19 15:12:11'),
(524,'jogo','UPDATE',73,'Antes: Call of Duty: Black Ops / 2010 / console 6 | Depois: Call of Duty: Black Ops / 2010 / console 6','root@localhost','2026-11-19 15:12:11'),
(525,'jogo','UPDATE',74,'Antes: Call of Duty: Modern Warfare 2 / 2009 / console 6 | Depois: Call of Duty: Modern Warfare 2 / 2009 / console 6','root@localhost','2026-11-19 15:12:11'),
(526,'jogo','UPDATE',75,'Antes: Sports Champions 2 / 2012 / console 6 | Depois: Sports Champions 2 / 2012 / console 6','root@localhost','2026-11-19 15:12:11'),
(527,'jogo','UPDATE',76,'Antes: Mortal Kombat vs. DC Universe / 2008 / console 6 | Depois: Mortal Kombat vs. DC Universe / 2008 / console 6','root@localhost','2026-11-19 15:12:11'),
(528,'jogo','UPDATE',77,'Antes: FIFA 12 / 2011 / console 6 | Depois: FIFA 12 / 2011 / console 6','root@localhost','2026-11-19 15:12:11'),
(529,'jogo','UPDATE',78,'Antes: FIFA 14 / 2013 / console 6 | Depois: FIFA 14 / 2013 / console 6','root@localhost','2026-11-19 15:12:11'),
(530,'jogo','UPDATE',79,'Antes: FIFA 15 / 2014 / console 6 | Depois: FIFA 15 / 2014 / console 6','root@localhost','2026-11-19 15:12:11'),
(531,'jogo','UPDATE',38,'Antes: Lego Piratas do caribe / 2011 / console 5 | Depois: Lego Piratas do caribe / 2011 / console 5','root@localhost','2026-11-19 15:12:11'),
(532,'jogo','UPDATE',111,'Antes: club penguin / 2009 / console 12 | Depois: club penguin / 2009 / console 12','root@localhost','2026-11-19 15:12:11'),
(533,'jogo','UPDATE',39,'Antes: Mario Kart 8 Deluxe / 2017 / console 9 | Depois: Mario Kart 8 Deluxe / 2017 / console 9','root@localhost','2026-11-19 15:13:49'),
(534,'jogo_desenvolvedora','INSERT',39,'Jogo 39 vinculado à desenvolvedora 27','root@localhost','2026-11-19 15:13:49'),
(535,'jogo','UPDATE',39,'Antes: Mario Kart 8 Deluxe / 2017 / console 9 | Depois: Mario Kart 8 Deluxe / 2017 / console 9','root@localhost','2026-11-19 15:13:49'),
(536,'jogo','UPDATE',39,'Antes: Mario Kart 8 Deluxe / 2017 / console 9 | Depois: Mario Kart 8 Deluxe / 2017 / console 9','root@localhost','2026-11-19 15:13:49'),
(537,'jogo','UPDATE',40,'Antes: NieR:Automata The End of YoRHa Edition / 2022 / console 9 | Depois: NieR:Automata The End of YoRHa Edition / 2022 / console 9','root@localhost','2026-11-19 15:13:49'),
(538,'jogo','UPDATE',41,'Antes: The Amazing Spider-Man 2 / 2014 / console 11 | Depois: The Amazing Spider-Man 2 / 2014 / console 11','root@localhost','2026-11-19 15:13:49'),
(539,'jogo','UPDATE',42,'Antes: Teenage Mutant Ninja Turtles: Mutants in Manhattan / 2016 / console 11 | Depois: Teenage Mutant Ninja Turtles: Mutants in Manhattan / 2016 / console 11','root@localhost','2026-11-19 15:13:49'),
(540,'jogo','UPDATE',43,'Antes: Battlefield 4 / 2013 / console 5 | Depois: Battlefield 4 / 2013 / console 5','root@localhost','2026-11-19 15:13:49'),
(541,'jogo','UPDATE',43,'Antes: Battlefield 4 / 2013 / console 5 | Depois: Battlefield 4 / 2013 / console 5','root@localhost','2026-11-19 15:13:49'),
(542,'jogo','UPDATE',42,'Antes: Teenage Mutant Ninja Turtles: Mutants in Manhattan / 2016 / console 11 | Depois: Teenage Mutant Ninja Turtles: Mutants in Manhattan / 2016 / console 11','root@localhost','2026-11-19 15:13:49'),
(543,'jogo','UPDATE',41,'Antes: The Amazing Spider-Man 2 / 2014 / console 11 | Depois: The Amazing Spider-Man 2 / 2014 / console 11','root@localhost','2026-11-19 15:13:49'),
(544,'jogo','UPDATE',40,'Antes: NieR:Automata The End of YoRHa Edition / 2022 / console 9 | Depois: NieR:Automata The End of YoRHa Edition / 2022 / console 9','root@localhost','2026-11-19 15:13:49'),
(545,'jogo','UPDATE',39,'Antes: Mario Kart 8 Deluxe / 2017 / console 9 | Depois: Mario Kart 8 Deluxe / 2017 / console 9','root@localhost','2026-11-19 15:13:49'),
(546,'jogo','UPDATE',39,'Antes: Mario Kart 8 Deluxe / 2017 / console 9 | Depois: Mario Kart 8 Deluxe / 2017 / console 9','root@localhost','2026-11-19 15:13:49'),
(547,'jogo','DELETE',64,'Jogo removido: Far Cry 6','root@localhost','2026-11-19 15:15:52'),
(548,'jogo','UPDATE',22,'Antes: Uncharted 2: Among Thieves / 2009 / console 6 | Depois: Uncharted 2: Among Thieves / 2009 / console 6','root@localhost','2026-11-19 15:15:52'),
(549,'jogo','UPDATE',65,'Antes: Gran Turismo 5 / 2010 / console 6 | Depois: Gran Turismo 5 / 2010 / console 6','root@localhost','2026-11-19 15:15:52'),
(550,'jogo','UPDATE',66,'Antes: Assassin\'s Creed II / 2009 / console 6 | Depois: Assassin\'s Creed II / 2009 / console 6','root@localhost','2026-11-19 15:15:52'),
(551,'jogo','UPDATE',67,'Antes: Batman: Arkham Asylum Game of the Year Edition / 2010 / console 6 | Depois: Batman: Arkham Asylum Game of the Year Edition / 2010 / console 6','root@localhost','2026-11-19 15:15:52'),
(552,'jogo','UPDATE',68,'Antes: Gran Turismo 5 Prologue / 2007 / console 6 | Depois: Gran Turismo 5 Prologue / 2007 / console 6','root@localhost','2026-11-19 15:15:52'),
(553,'jogo','UPDATE',69,'Antes: Ninja Gaiden Sigma 2 / 2009 / console 6 | Depois: Ninja Gaiden Sigma 2 / 2009 / console 6','root@localhost','2026-11-19 15:15:52'),
(554,'jogo','UPDATE',70,'Antes: LEGO Batman 3: Beyond Gotham / 2014 / console 6 | Depois: LEGO Batman 3: Beyond Gotham / 2014 / console 6','root@localhost','2026-11-19 15:15:52'),
(555,'jogo','UPDATE',71,'Antes: South Park: The Stick of Truth / 2014 / console 6 | Depois: South Park: The Stick of Truth / 2014 / console 6','root@localhost','2026-11-19 15:15:52'),
(556,'jogo','UPDATE',72,'Antes: Thief / 2014 / console 6 | Depois: Thief / 2014 / console 6','root@localhost','2026-11-19 15:15:52'),
(557,'jogo','UPDATE',73,'Antes: Call of Duty: Black Ops / 2010 / console 6 | Depois: Call of Duty: Black Ops / 2010 / console 6','root@localhost','2026-11-19 15:15:52'),
(558,'jogo','UPDATE',74,'Antes: Call of Duty: Modern Warfare 2 / 2009 / console 6 | Depois: Call of Duty: Modern Warfare 2 / 2009 / console 6','root@localhost','2026-11-19 15:15:52'),
(559,'jogo','UPDATE',75,'Antes: Sports Champions 2 / 2012 / console 6 | Depois: Sports Champions 2 / 2012 / console 6','root@localhost','2026-11-19 15:15:52'),
(560,'jogo','UPDATE',76,'Antes: Mortal Kombat vs. DC Universe / 2008 / console 6 | Depois: Mortal Kombat vs. DC Universe / 2008 / console 6','root@localhost','2026-11-19 15:15:52'),
(561,'jogo','UPDATE',77,'Antes: FIFA 12 / 2011 / console 6 | Depois: FIFA 12 / 2011 / console 6','root@localhost','2026-11-19 15:15:52'),
(562,'jogo','UPDATE',78,'Antes: FIFA 14 / 2013 / console 6 | Depois: FIFA 14 / 2013 / console 6','root@localhost','2026-11-19 15:15:52'),
(563,'jogo','UPDATE',79,'Antes: FIFA 15 / 2014 / console 6 | Depois: FIFA 15 / 2014 / console 6','root@localhost','2026-11-19 15:15:52'),
(564,'jogo','UPDATE',38,'Antes: Lego Piratas do caribe / 2011 / console 5 | Depois: Lego Piratas do caribe / 2011 / console 5','root@localhost','2026-11-19 15:15:52'),
(565,'jogo','UPDATE',111,'Antes: club penguin / 2009 / console 12 | Depois: club penguin / 2009 / console 12','root@localhost','2026-11-19 15:15:52'),
(566,'jogo','UPDATE',43,'Antes: Battlefield 4 / 2013 / console 5 | Depois: Battlefield 4 / 2013 / console 5','root@localhost','2026-11-19 15:34:00'),
(567,'jogo_desenvolvedora','INSERT',43,'Jogo 43 vinculado à desenvolvedora 32','root@localhost','2026-11-19 15:34:00'),
(568,'jogo','UPDATE',43,'Antes: Battlefield 4 / 2013 / console 5 | Depois: Battlefield 4 / 2013 / console 5','root@localhost','2026-11-19 15:34:00'),
(569,'jogo','UPDATE',43,'Antes: Battlefield 4 / 2013 / console 5 | Depois: Battlefield 4 / 2013 / console 5','root@localhost','2026-11-19 15:34:00'),
(570,'jogo','UPDATE',110,'Antes: FIFA 17 / 2016 / console 5 | Depois: FIFA 17 / 2016 / console 5','root@localhost','2026-11-19 15:34:00'),
(571,'jogo','UPDATE',109,'Antes: Pro Evolution Soccer 2014 / 2013 / console 5 | Depois: Pro Evolution Soccer 2014 / 2013 / console 5','root@localhost','2026-11-19 15:34:00'),
(572,'jogo','UPDATE',108,'Antes: FIFA 15 / 2014 / console 5 | Depois: FIFA 15 / 2014 / console 5','root@localhost','2026-11-19 15:34:00'),
(573,'jogo','UPDATE',107,'Antes: FIFA 14 / 2013 / console 5 | Depois: FIFA 14 / 2013 / console 5','root@localhost','2026-11-19 15:34:00'),
(574,'jogo','UPDATE',106,'Antes: Gears of War 2 / 2008 / console 5 | Depois: Gears of War 2 / 2008 / console 5','root@localhost','2026-11-19 15:34:00'),
(575,'jogo','UPDATE',20,'Antes: Gears of War / 2006 / console 5 | Depois: Gears of War / 2006 / console 5','root@localhost','2026-11-19 15:34:00'),
(576,'jogo','UPDATE',105,'Antes: Skylanders: Spyro\'s Adventure / 2011 / console 5 | Depois: Skylanders: Spyro\'s Adventure / 2011 / console 5','root@localhost','2026-11-19 15:34:00'),
(577,'jogo','UPDATE',104,'Antes: Assassin\'s Creed III / 2012 / console 5 | Depois: Assassin\'s Creed III / 2012 / console 5','root@localhost','2026-11-19 15:34:00'),
(578,'jogo','UPDATE',103,'Antes: Assassin\'s Creed IV: Black Flag / 2013 / console 5 | Depois: Assassin\'s Creed IV: Black Flag / 2013 / console 5','root@localhost','2026-11-19 15:34:00'),
(579,'jogo','UPDATE',102,'Antes: Call of Duty: Modern Warfare 3 / 2011 / console 5 | Depois: Call of Duty: Modern Warfare 3 / 2011 / console 5','root@localhost','2026-11-19 15:34:00'),
(580,'jogo','UPDATE',101,'Antes: Call of Duty: Ghosts / 2013 / console 5 | Depois: Call of Duty: Ghosts / 2013 / console 5','root@localhost','2026-11-19 15:34:00'),
(581,'jogo','UPDATE',100,'Antes: Ninja Gaiden 3: Razor\'s Edge / 2013 / console 5 | Depois: Ninja Gaiden 3: Razor\'s Edge / 2013 / console 5','root@localhost','2026-11-19 15:34:00'),
(582,'jogo','UPDATE',99,'Antes: Game Party: In Motion / 2010 / console 5 | Depois: Game Party: In Motion / 2010 / console 5','root@localhost','2026-11-19 15:34:00'),
(583,'jogo','UPDATE',98,'Antes: Just Dance 2017 / 2016 / console 5 | Depois: Just Dance 2017 / 2016 / console 5','root@localhost','2026-11-19 15:34:00'),
(584,'jogo','UPDATE',97,'Antes: Just Dance 2015 / 2014 / console 5 | Depois: Just Dance 2015 / 2014 / console 5','root@localhost','2026-11-19 15:34:00'),
(585,'jogo','UPDATE',96,'Antes: Dance Central 3 / 2012 / console 5 | Depois: Dance Central 3 / 2012 / console 5','root@localhost','2026-11-19 15:34:00'),
(586,'jogo','UPDATE',95,'Antes: Kinect: Disneyland Adventures / 2011 / console 5 | Depois: Kinect: Disneyland Adventures / 2011 / console 5','root@localhost','2026-11-19 15:34:00'),
(587,'jogo','UPDATE',94,'Antes: Your Shape: Fitness Evolved / 2010 / console 5 | Depois: Your Shape: Fitness Evolved / 2010 / console 5','root@localhost','2026-11-19 15:34:00'),
(588,'jogo','UPDATE',93,'Antes: Nike+ Kinect Training / 2012 / console 5 | Depois: Nike+ Kinect Training / 2012 / console 5','root@localhost','2026-11-19 15:34:00'),
(589,'jogo','UPDATE',92,'Antes: Kinect Star Wars / 2012 / console 5 | Depois: Kinect Star Wars / 2012 / console 5','root@localhost','2026-11-19 15:34:00'),
(590,'jogo','UPDATE',91,'Antes: Rapala Pro Bass Fishing / 2010 / console 5 | Depois: Rapala Pro Bass Fishing / 2010 / console 5','root@localhost','2026-11-19 15:34:00'),
(591,'jogo','UPDATE',90,'Antes: LEGO Marvel Super Heroes / 2013 / console 5 | Depois: LEGO Marvel Super Heroes / 2013 / console 5','root@localhost','2026-11-19 15:34:00'),
(592,'jogo','UPDATE',88,'Antes: Resident Evil 5 / 2009 / console 5 | Depois: Resident Evil 5 / 2009 / console 5','root@localhost','2026-11-19 15:34:00'),
(593,'jogo','UPDATE',87,'Antes: Minecraft: Xbox 360 Edition / 2012 / console 5 | Depois: Minecraft: Xbox 360 Edition / 2012 / console 5','root@localhost','2026-11-19 15:34:00'),
(594,'jogo','UPDATE',86,'Antes: Borderlands 2 / 2012 / console 5 | Depois: Borderlands 2 / 2012 / console 5','root@localhost','2026-11-19 15:34:00'),
(595,'jogo','UPDATE',19,'Antes: Halo 3 / 2007 / console 5 | Depois: Halo 3 / 2007 / console 5','root@localhost','2026-11-19 15:34:00'),
(596,'jogo','UPDATE',85,'Antes: The LEGO Movie Videogame / 2014 / console 5 | Depois: The LEGO Movie Videogame / 2014 / console 5','root@localhost','2026-11-19 15:34:00'),
(597,'jogo','UPDATE',44,'Antes: Bound by Flame / 2014 / console 5 | Depois: Bound by Flame / 2014 / console 5','root@localhost','2026-11-19 15:34:00'),
(598,'jogo','UPDATE',84,'Antes: Resident Evil: Revelations / 2013 / console 5 | Depois: Resident Evil: Revelations / 2013 / console 5','root@localhost','2026-11-19 15:34:00'),
(599,'jogo','UPDATE',43,'Antes: Battlefield 4 / 2013 / console 5 | Depois: Battlefield 4 / 2013 / console 5','root@localhost','2026-11-19 15:34:00'),
(600,'jogo','UPDATE',38,'Antes: Lego Piratas do caribe / 2011 / console 5 | Depois: Lego Piratas do caribe / 2011 / console 5','root@localhost','2026-11-19 15:34:17'),
(601,'jogo','UPDATE',38,'Antes: Lego Piratas do caribe / 2011 / console 5 | Depois: Lego Piratas do caribe / 2011 / console 5','root@localhost','2026-11-19 15:34:17'),
(602,'jogo','UPDATE',38,'Antes: Lego Piratas do caribe / 2011 / console 5 | Depois: Lego Piratas do caribe / 2011 / console 5','root@localhost','2026-11-19 15:34:17'),
(603,'jogo','UPDATE',111,'Antes: club penguin / 2009 / console 12 | Depois: club penguin / 2009 / console 12','root@localhost','2026-11-19 15:34:17'),
(604,'jogo','UPDATE',38,'Antes: Lego Piratas do caribe / 2011 / console 5 | Depois: Lego Piratas do caribe / 2011 / console 5','root@localhost','2026-11-19 15:34:17'),
(605,'jogo','UPDATE',39,'Antes: Mario Kart 8 Deluxe / 2017 / console 9 | Depois: Mario Kart 8 Deluxe / 2017 / console 9','root@localhost','2026-11-19 15:50:33'),
(606,'jogo','UPDATE',40,'Antes: NieR:Automata The End of YoRHa Edition / 2022 / console 9 | Depois: NieR:Automata The End of YoRHa Edition / 2022 / console 9','root@localhost','2026-11-19 15:50:33'),
(607,'jogo','UPDATE',41,'Antes: The Amazing Spider-Man 2 / 2014 / console 11 | Depois: The Amazing Spider-Man 2 / 2014 / console 11','root@localhost','2026-11-19 15:50:33'),
(608,'jogo','UPDATE',42,'Antes: Teenage Mutant Ninja Turtles: Mutants in Manhattan / 2016 / console 11 | Depois: Teenage Mutant Ninja Turtles: Mutants in Manhattan / 2016 / console 11','root@localhost','2026-11-19 15:50:33'),
(609,'jogo','UPDATE',111,'Antes: club penguin / 2009 / console 12 | Depois: club penguin / 2009 / console 12','root@localhost','2026-11-19 15:50:33'),
(610,'jogo','UPDATE',79,'Antes: FIFA 15 / 2014 / console 6 | Depois: FIFA 15 / 2014 / console 6','root@localhost','2026-11-19 15:50:33'),
(611,'jogo','UPDATE',78,'Antes: FIFA 14 / 2013 / console 6 | Depois: FIFA 14 / 2013 / console 6','root@localhost','2026-11-19 15:50:33'),
(612,'jogo','UPDATE',77,'Antes: FIFA 12 / 2011 / console 6 | Depois: FIFA 12 / 2011 / console 6','root@localhost','2026-11-19 15:50:33'),
(613,'jogo','UPDATE',76,'Antes: Mortal Kombat vs. DC Universe / 2008 / console 6 | Depois: Mortal Kombat vs. DC Universe / 2008 / console 6','root@localhost','2026-11-19 15:50:33'),
(614,'jogo','UPDATE',75,'Antes: Sports Champions 2 / 2012 / console 6 | Depois: Sports Champions 2 / 2012 / console 6','root@localhost','2026-11-19 15:50:33'),
(615,'jogo','UPDATE',74,'Antes: Call of Duty: Modern Warfare 2 / 2009 / console 6 | Depois: Call of Duty: Modern Warfare 2 / 2009 / console 6','root@localhost','2026-11-19 15:50:33'),
(616,'jogo','UPDATE',73,'Antes: Call of Duty: Black Ops / 2010 / console 6 | Depois: Call of Duty: Black Ops / 2010 / console 6','root@localhost','2026-11-19 15:50:33'),
(617,'jogo','UPDATE',72,'Antes: Thief / 2014 / console 6 | Depois: Thief / 2014 / console 6','root@localhost','2026-11-19 15:50:33'),
(618,'jogo','UPDATE',71,'Antes: South Park: The Stick of Truth / 2014 / console 6 | Depois: South Park: The Stick of Truth / 2014 / console 6','root@localhost','2026-11-19 15:50:33'),
(619,'jogo','UPDATE',70,'Antes: LEGO Batman 3: Beyond Gotham / 2014 / console 6 | Depois: LEGO Batman 3: Beyond Gotham / 2014 / console 6','root@localhost','2026-11-19 15:50:33'),
(620,'jogo','UPDATE',69,'Antes: Ninja Gaiden Sigma 2 / 2009 / console 6 | Depois: Ninja Gaiden Sigma 2 / 2009 / console 6','root@localhost','2026-11-19 15:50:33'),
(621,'jogo','UPDATE',68,'Antes: Gran Turismo 5 Prologue / 2007 / console 6 | Depois: Gran Turismo 5 Prologue / 2007 / console 6','root@localhost','2026-11-19 15:50:33'),
(622,'jogo','UPDATE',67,'Antes: Batman: Arkham Asylum Game of the Year Edition / 2010 / console 6 | Depois: Batman: Arkham Asylum Game of the Year Edition / 2010 / console 6','root@localhost','2026-11-19 15:50:33'),
(623,'jogo','UPDATE',66,'Antes: Assassin\'s Creed II / 2009 / console 6 | Depois: Assassin\'s Creed II / 2009 / console 6','root@localhost','2026-11-19 15:50:33'),
(624,'jogo','UPDATE',65,'Antes: Gran Turismo 5 / 2010 / console 6 | Depois: Gran Turismo 5 / 2010 / console 6','root@localhost','2026-11-19 15:50:33'),
(625,'jogo','UPDATE',22,'Antes: Uncharted 2: Among Thieves / 2009 / console 6 | Depois: Uncharted 2: Among Thieves / 2009 / console 6','root@localhost','2026-11-19 15:50:33'),
(626,'jogo','UPDATE',63,'Antes: Gears of War 4 / 2016 / console 11 | Depois: Gears of War 4 / 2016 / console 11','root@localhost','2026-11-19 15:50:33'),
(627,'jogo','UPDATE',62,'Antes: Back 4 Blood / 2021 / console 11 | Depois: Back 4 Blood / 2021 / console 11','root@localhost','2026-11-19 15:50:33'),
(628,'jogo','UPDATE',61,'Antes: Immortals Fenyx Rising / 2020 / console 11 | Depois: Immortals Fenyx Rising / 2020 / console 11','root@localhost','2026-11-19 15:50:33'),
(629,'jogo','UPDATE',60,'Antes: Injustice 2 / 2017 / console 11 | Depois: Injustice 2 / 2017 / console 11','root@localhost','2026-11-19 15:50:33'),
(630,'jogo','UPDATE',39,'Antes: Mario Kart 8 Deluxe / 2017 / console 9 | Depois: Mario Kart 8 Deluxe / 2017 / console 9','root@localhost','2026-11-19 15:50:33'),
(631,'jogo','UPDATE',39,'Antes: Mario Kart 8 Deluxe / 2017 / console 9 | Depois: Mario Kart 8 Deluxe / 2017 / console 9','root@localhost','2026-11-19 15:50:35'),
(632,'jogo','UPDATE',60,'Antes: Injustice 2 / 2017 / console 11 | Depois: Injustice 2 / 2017 / console 11','root@localhost','2026-11-19 15:50:35'),
(633,'jogo','UPDATE',61,'Antes: Immortals Fenyx Rising / 2020 / console 11 | Depois: Immortals Fenyx Rising / 2020 / console 11','root@localhost','2026-11-19 15:50:35'),
(634,'jogo','UPDATE',62,'Antes: Back 4 Blood / 2021 / console 11 | Depois: Back 4 Blood / 2021 / console 11','root@localhost','2026-11-19 15:50:35'),
(635,'jogo','UPDATE',63,'Antes: Gears of War 4 / 2016 / console 11 | Depois: Gears of War 4 / 2016 / console 11','root@localhost','2026-11-19 15:50:35'),
(636,'jogo','UPDATE',22,'Antes: Uncharted 2: Among Thieves / 2009 / console 6 | Depois: Uncharted 2: Among Thieves / 2009 / console 6','root@localhost','2026-11-19 15:50:35'),
(637,'jogo','UPDATE',65,'Antes: Gran Turismo 5 / 2010 / console 6 | Depois: Gran Turismo 5 / 2010 / console 6','root@localhost','2026-11-19 15:50:35'),
(638,'jogo','UPDATE',66,'Antes: Assassin\'s Creed II / 2009 / console 6 | Depois: Assassin\'s Creed II / 2009 / console 6','root@localhost','2026-11-19 15:50:35'),
(639,'jogo','UPDATE',67,'Antes: Batman: Arkham Asylum Game of the Year Edition / 2010 / console 6 | Depois: Batman: Arkham Asylum Game of the Year Edition / 2010 / console 6','root@localhost','2026-11-19 15:50:35'),
(640,'jogo','UPDATE',68,'Antes: Gran Turismo 5 Prologue / 2007 / console 6 | Depois: Gran Turismo 5 Prologue / 2007 / console 6','root@localhost','2026-11-19 15:50:35'),
(641,'jogo','UPDATE',69,'Antes: Ninja Gaiden Sigma 2 / 2009 / console 6 | Depois: Ninja Gaiden Sigma 2 / 2009 / console 6','root@localhost','2026-11-19 15:50:35'),
(642,'jogo','UPDATE',70,'Antes: LEGO Batman 3: Beyond Gotham / 2014 / console 6 | Depois: LEGO Batman 3: Beyond Gotham / 2014 / console 6','root@localhost','2026-11-19 15:50:35'),
(643,'jogo','UPDATE',71,'Antes: South Park: The Stick of Truth / 2014 / console 6 | Depois: South Park: The Stick of Truth / 2014 / console 6','root@localhost','2026-11-19 15:50:35'),
(644,'jogo','UPDATE',72,'Antes: Thief / 2014 / console 6 | Depois: Thief / 2014 / console 6','root@localhost','2026-11-19 15:50:35'),
(645,'jogo','UPDATE',73,'Antes: Call of Duty: Black Ops / 2010 / console 6 | Depois: Call of Duty: Black Ops / 2010 / console 6','root@localhost','2026-11-19 15:50:35'),
(646,'jogo','UPDATE',74,'Antes: Call of Duty: Modern Warfare 2 / 2009 / console 6 | Depois: Call of Duty: Modern Warfare 2 / 2009 / console 6','root@localhost','2026-11-19 15:50:35'),
(647,'jogo','UPDATE',75,'Antes: Sports Champions 2 / 2012 / console 6 | Depois: Sports Champions 2 / 2012 / console 6','root@localhost','2026-11-19 15:50:35'),
(648,'jogo','UPDATE',76,'Antes: Mortal Kombat vs. DC Universe / 2008 / console 6 | Depois: Mortal Kombat vs. DC Universe / 2008 / console 6','root@localhost','2026-11-19 15:50:35'),
(649,'jogo','UPDATE',77,'Antes: FIFA 12 / 2011 / console 6 | Depois: FIFA 12 / 2011 / console 6','root@localhost','2026-11-19 15:50:35'),
(650,'jogo','UPDATE',78,'Antes: FIFA 14 / 2013 / console 6 | Depois: FIFA 14 / 2013 / console 6','root@localhost','2026-11-19 15:50:35'),
(651,'jogo','UPDATE',79,'Antes: FIFA 15 / 2014 / console 6 | Depois: FIFA 15 / 2014 / console 6','root@localhost','2026-11-19 15:50:35'),
(652,'jogo','UPDATE',111,'Antes: club penguin / 2009 / console 12 | Depois: club penguin / 2009 / console 12','root@localhost','2026-11-19 15:50:35'),
(653,'jogo','UPDATE',39,'Antes: Mario Kart 8 Deluxe / 2017 / console 9 | Depois: Mario Kart 8 Deluxe / 2017 / console 9','root@localhost','2026-11-19 15:50:35'),
(654,'jogo','UPDATE',40,'Antes: NieR:Automata The End of YoRHa Edition / 2022 / console 9 | Depois: NieR:Automata The End of YoRHa Edition / 2022 / console 9','root@localhost','2026-11-19 15:50:37'),
(655,'jogo','UPDATE',41,'Antes: The Amazing Spider-Man 2 / 2014 / console 11 | Depois: The Amazing Spider-Man 2 / 2014 / console 11','root@localhost','2026-11-19 15:50:37'),
(656,'jogo','UPDATE',42,'Antes: Teenage Mutant Ninja Turtles: Mutants in Manhattan / 2016 / console 11 | Depois: Teenage Mutant Ninja Turtles: Mutants in Manhattan / 2016 / console 11','root@localhost','2026-11-19 15:50:37'),
(657,'jogo','UPDATE',40,'Antes: NieR:Automata The End of YoRHa Edition / 2022 / console 9 | Depois: NieR:Automata The End of YoRHa Edition / 2022 / console 9','root@localhost','2026-11-19 15:50:37'),
(658,'jogo','UPDATE',41,'Antes: The Amazing Spider-Man 2 / 2014 / console 11 | Depois: The Amazing Spider-Man 2 / 2014 / console 11','root@localhost','2026-11-19 15:50:43'),
(659,'jogo','UPDATE',42,'Antes: Teenage Mutant Ninja Turtles: Mutants in Manhattan / 2016 / console 11 | Depois: Teenage Mutant Ninja Turtles: Mutants in Manhattan / 2016 / console 11','root@localhost','2026-11-19 15:50:43'),
(660,'jogo','UPDATE',111,'Antes: club penguin / 2009 / console 12 | Depois: club penguin / 2009 / console 12','root@localhost','2026-11-19 15:50:43'),
(661,'jogo','UPDATE',79,'Antes: FIFA 15 / 2014 / console 6 | Depois: FIFA 15 / 2014 / console 6','root@localhost','2026-11-19 15:50:43'),
(662,'jogo','UPDATE',78,'Antes: FIFA 14 / 2013 / console 6 | Depois: FIFA 14 / 2013 / console 6','root@localhost','2026-11-19 15:50:43'),
(663,'jogo','UPDATE',77,'Antes: FIFA 12 / 2011 / console 6 | Depois: FIFA 12 / 2011 / console 6','root@localhost','2026-11-19 15:50:43'),
(664,'jogo','UPDATE',76,'Antes: Mortal Kombat vs. DC Universe / 2008 / console 6 | Depois: Mortal Kombat vs. DC Universe / 2008 / console 6','root@localhost','2026-11-19 15:50:43'),
(665,'jogo','UPDATE',75,'Antes: Sports Champions 2 / 2012 / console 6 | Depois: Sports Champions 2 / 2012 / console 6','root@localhost','2026-11-19 15:50:43'),
(666,'jogo','UPDATE',74,'Antes: Call of Duty: Modern Warfare 2 / 2009 / console 6 | Depois: Call of Duty: Modern Warfare 2 / 2009 / console 6','root@localhost','2026-11-19 15:50:43'),
(667,'jogo','UPDATE',73,'Antes: Call of Duty: Black Ops / 2010 / console 6 | Depois: Call of Duty: Black Ops / 2010 / console 6','root@localhost','2026-11-19 15:50:43'),
(668,'jogo','UPDATE',72,'Antes: Thief / 2014 / console 6 | Depois: Thief / 2014 / console 6','root@localhost','2026-11-19 15:50:43'),
(669,'jogo','UPDATE',71,'Antes: South Park: The Stick of Truth / 2014 / console 6 | Depois: South Park: The Stick of Truth / 2014 / console 6','root@localhost','2026-11-19 15:50:43'),
(670,'jogo','UPDATE',70,'Antes: LEGO Batman 3: Beyond Gotham / 2014 / console 6 | Depois: LEGO Batman 3: Beyond Gotham / 2014 / console 6','root@localhost','2026-11-19 15:50:43'),
(671,'jogo','UPDATE',69,'Antes: Ninja Gaiden Sigma 2 / 2009 / console 6 | Depois: Ninja Gaiden Sigma 2 / 2009 / console 6','root@localhost','2026-11-19 15:50:43'),
(672,'jogo','UPDATE',68,'Antes: Gran Turismo 5 Prologue / 2007 / console 6 | Depois: Gran Turismo 5 Prologue / 2007 / console 6','root@localhost','2026-11-19 15:50:43'),
(673,'jogo','UPDATE',67,'Antes: Batman: Arkham Asylum Game of the Year Edition / 2010 / console 6 | Depois: Batman: Arkham Asylum Game of the Year Edition / 2010 / console 6','root@localhost','2026-11-19 15:50:43'),
(674,'jogo','UPDATE',66,'Antes: Assassin\'s Creed II / 2009 / console 6 | Depois: Assassin\'s Creed II / 2009 / console 6','root@localhost','2026-11-19 15:50:43'),
(675,'jogo','UPDATE',65,'Antes: Gran Turismo 5 / 2010 / console 6 | Depois: Gran Turismo 5 / 2010 / console 6','root@localhost','2026-11-19 15:50:43'),
(676,'jogo','UPDATE',22,'Antes: Uncharted 2: Among Thieves / 2009 / console 6 | Depois: Uncharted 2: Among Thieves / 2009 / console 6','root@localhost','2026-11-19 15:50:43'),
(677,'jogo','UPDATE',63,'Antes: Gears of War 4 / 2016 / console 11 | Depois: Gears of War 4 / 2016 / console 11','root@localhost','2026-11-19 15:50:43'),
(678,'jogo','UPDATE',62,'Antes: Back 4 Blood / 2021 / console 11 | Depois: Back 4 Blood / 2021 / console 11','root@localhost','2026-11-19 15:50:43'),
(679,'jogo','UPDATE',61,'Antes: Immortals Fenyx Rising / 2020 / console 11 | Depois: Immortals Fenyx Rising / 2020 / console 11','root@localhost','2026-11-19 15:50:43'),
(680,'jogo','UPDATE',60,'Antes: Injustice 2 / 2017 / console 11 | Depois: Injustice 2 / 2017 / console 11','root@localhost','2026-11-19 15:50:43'),
(681,'jogo','UPDATE',59,'Antes: Pro Evolution Soccer 2016 / 2015 / console 11 | Depois: Pro Evolution Soccer 2016 / 2015 / console 11','root@localhost','2026-11-19 15:50:43'),
(682,'jogo','UPDATE',58,'Antes: Far Cry Primal / 2016 / console 11 | Depois: Far Cry Primal / 2016 / console 11','root@localhost','2026-11-19 15:50:43'),
(683,'jogo','UPDATE',41,'Antes: The Amazing Spider-Man 2 / 2014 / console 11 | Depois: The Amazing Spider-Man 2 / 2014 / console 11','root@localhost','2026-11-19 15:50:43'),
(684,'jogo','UPDATE',42,'Antes: Teenage Mutant Ninja Turtles: Mutants in Manhattan / 2016 / console 11 | Depois: Teenage Mutant Ninja Turtles: Mutants in Manhattan / 2016 / console 11','root@localhost','2026-11-19 15:50:45'),
(685,'jogo','UPDATE',111,'Antes: club penguin / 2009 / console 12 | Depois: club penguin / 2009 / console 12','root@localhost','2026-11-19 15:50:45'),
(686,'jogo','UPDATE',79,'Antes: FIFA 15 / 2014 / console 6 | Depois: FIFA 15 / 2014 / console 6','root@localhost','2026-11-19 15:50:45'),
(687,'jogo','UPDATE',78,'Antes: FIFA 14 / 2013 / console 6 | Depois: FIFA 14 / 2013 / console 6','root@localhost','2026-11-19 15:50:45'),
(688,'jogo','UPDATE',77,'Antes: FIFA 12 / 2011 / console 6 | Depois: FIFA 12 / 2011 / console 6','root@localhost','2026-11-19 15:50:45'),
(689,'jogo','UPDATE',76,'Antes: Mortal Kombat vs. DC Universe / 2008 / console 6 | Depois: Mortal Kombat vs. DC Universe / 2008 / console 6','root@localhost','2026-11-19 15:50:45'),
(690,'jogo','UPDATE',75,'Antes: Sports Champions 2 / 2012 / console 6 | Depois: Sports Champions 2 / 2012 / console 6','root@localhost','2026-11-19 15:50:45'),
(691,'jogo','UPDATE',74,'Antes: Call of Duty: Modern Warfare 2 / 2009 / console 6 | Depois: Call of Duty: Modern Warfare 2 / 2009 / console 6','root@localhost','2026-11-19 15:50:45'),
(692,'jogo','UPDATE',73,'Antes: Call of Duty: Black Ops / 2010 / console 6 | Depois: Call of Duty: Black Ops / 2010 / console 6','root@localhost','2026-11-19 15:50:45'),
(693,'jogo','UPDATE',72,'Antes: Thief / 2014 / console 6 | Depois: Thief / 2014 / console 6','root@localhost','2026-11-19 15:50:45'),
(694,'jogo','UPDATE',71,'Antes: South Park: The Stick of Truth / 2014 / console 6 | Depois: South Park: The Stick of Truth / 2014 / console 6','root@localhost','2026-11-19 15:50:45'),
(695,'jogo','UPDATE',70,'Antes: LEGO Batman 3: Beyond Gotham / 2014 / console 6 | Depois: LEGO Batman 3: Beyond Gotham / 2014 / console 6','root@localhost','2026-11-19 15:50:45'),
(696,'jogo','UPDATE',69,'Antes: Ninja Gaiden Sigma 2 / 2009 / console 6 | Depois: Ninja Gaiden Sigma 2 / 2009 / console 6','root@localhost','2026-11-19 15:50:45'),
(697,'jogo','UPDATE',68,'Antes: Gran Turismo 5 Prologue / 2007 / console 6 | Depois: Gran Turismo 5 Prologue / 2007 / console 6','root@localhost','2026-11-19 15:50:45'),
(698,'jogo','UPDATE',67,'Antes: Batman: Arkham Asylum Game of the Year Edition / 2010 / console 6 | Depois: Batman: Arkham Asylum Game of the Year Edition / 2010 / console 6','root@localhost','2026-11-19 15:50:45'),
(699,'jogo','UPDATE',66,'Antes: Assassin\'s Creed II / 2009 / console 6 | Depois: Assassin\'s Creed II / 2009 / console 6','root@localhost','2026-11-19 15:50:45'),
(700,'jogo','UPDATE',65,'Antes: Gran Turismo 5 / 2010 / console 6 | Depois: Gran Turismo 5 / 2010 / console 6','root@localhost','2026-11-19 15:50:45'),
(701,'jogo','UPDATE',22,'Antes: Uncharted 2: Among Thieves / 2009 / console 6 | Depois: Uncharted 2: Among Thieves / 2009 / console 6','root@localhost','2026-11-19 15:50:45'),
(702,'jogo','UPDATE',63,'Antes: Gears of War 4 / 2016 / console 11 | Depois: Gears of War 4 / 2016 / console 11','root@localhost','2026-11-19 15:50:45'),
(703,'jogo','UPDATE',62,'Antes: Back 4 Blood / 2021 / console 11 | Depois: Back 4 Blood / 2021 / console 11','root@localhost','2026-11-19 15:50:45'),
(704,'jogo','UPDATE',61,'Antes: Immortals Fenyx Rising / 2020 / console 11 | Depois: Immortals Fenyx Rising / 2020 / console 11','root@localhost','2026-11-19 15:50:45'),
(705,'jogo','UPDATE',60,'Antes: Injustice 2 / 2017 / console 11 | Depois: Injustice 2 / 2017 / console 11','root@localhost','2026-11-19 15:50:45'),
(706,'jogo','UPDATE',59,'Antes: Pro Evolution Soccer 2016 / 2015 / console 11 | Depois: Pro Evolution Soccer 2016 / 2015 / console 11','root@localhost','2026-11-19 15:50:45'),
(707,'jogo','UPDATE',58,'Antes: Far Cry Primal / 2016 / console 11 | Depois: Far Cry Primal / 2016 / console 11','root@localhost','2026-11-19 15:50:45'),
(708,'jogo','UPDATE',42,'Antes: Teenage Mutant Ninja Turtles: Mutants in Manhattan / 2016 / console 11 | Depois: Teenage Mutant Ninja Turtles: Mutants in Manhattan / 2016 / console 11','root@localhost','2026-11-19 15:50:45'),
(709,'jogo','DELETE',42,'Jogo removido: Teenage Mutant Ninja Turtles: Mutants in Manhattan','root@localhost','2026-11-19 15:50:50'),
(710,'jogo','UPDATE',58,'Antes: Far Cry Primal / 2016 / console 11 | Depois: Far Cry Primal / 2016 / console 11','root@localhost','2026-11-19 15:50:50'),
(711,'jogo','UPDATE',59,'Antes: Pro Evolution Soccer 2016 / 2015 / console 11 | Depois: Pro Evolution Soccer 2016 / 2015 / console 11','root@localhost','2026-11-19 15:50:50'),
(712,'jogo','UPDATE',60,'Antes: Injustice 2 / 2017 / console 11 | Depois: Injustice 2 / 2017 / console 11','root@localhost','2026-11-19 15:50:50'),
(713,'jogo','UPDATE',61,'Antes: Immortals Fenyx Rising / 2020 / console 11 | Depois: Immortals Fenyx Rising / 2020 / console 11','root@localhost','2026-11-19 15:50:50'),
(714,'jogo','UPDATE',62,'Antes: Back 4 Blood / 2021 / console 11 | Depois: Back 4 Blood / 2021 / console 11','root@localhost','2026-11-19 15:50:50'),
(715,'jogo','UPDATE',63,'Antes: Gears of War 4 / 2016 / console 11 | Depois: Gears of War 4 / 2016 / console 11','root@localhost','2026-11-19 15:50:50'),
(716,'jogo','UPDATE',22,'Antes: Uncharted 2: Among Thieves / 2009 / console 6 | Depois: Uncharted 2: Among Thieves / 2009 / console 6','root@localhost','2026-11-19 15:50:50'),
(717,'jogo','UPDATE',65,'Antes: Gran Turismo 5 / 2010 / console 6 | Depois: Gran Turismo 5 / 2010 / console 6','root@localhost','2026-11-19 15:50:50'),
(718,'jogo','UPDATE',66,'Antes: Assassin\'s Creed II / 2009 / console 6 | Depois: Assassin\'s Creed II / 2009 / console 6','root@localhost','2026-11-19 15:50:50'),
(719,'jogo','UPDATE',67,'Antes: Batman: Arkham Asylum Game of the Year Edition / 2010 / console 6 | Depois: Batman: Arkham Asylum Game of the Year Edition / 2010 / console 6','root@localhost','2026-11-19 15:50:50'),
(720,'jogo','UPDATE',68,'Antes: Gran Turismo 5 Prologue / 2007 / console 6 | Depois: Gran Turismo 5 Prologue / 2007 / console 6','root@localhost','2026-11-19 15:50:50'),
(721,'jogo','UPDATE',69,'Antes: Ninja Gaiden Sigma 2 / 2009 / console 6 | Depois: Ninja Gaiden Sigma 2 / 2009 / console 6','root@localhost','2026-11-19 15:50:50'),
(722,'jogo','UPDATE',70,'Antes: LEGO Batman 3: Beyond Gotham / 2014 / console 6 | Depois: LEGO Batman 3: Beyond Gotham / 2014 / console 6','root@localhost','2026-11-19 15:50:50'),
(723,'jogo','UPDATE',71,'Antes: South Park: The Stick of Truth / 2014 / console 6 | Depois: South Park: The Stick of Truth / 2014 / console 6','root@localhost','2026-11-19 15:50:50'),
(724,'jogo','UPDATE',72,'Antes: Thief / 2014 / console 6 | Depois: Thief / 2014 / console 6','root@localhost','2026-11-19 15:50:50'),
(725,'jogo','UPDATE',73,'Antes: Call of Duty: Black Ops / 2010 / console 6 | Depois: Call of Duty: Black Ops / 2010 / console 6','root@localhost','2026-11-19 15:50:50'),
(726,'jogo','UPDATE',74,'Antes: Call of Duty: Modern Warfare 2 / 2009 / console 6 | Depois: Call of Duty: Modern Warfare 2 / 2009 / console 6','root@localhost','2026-11-19 15:50:50'),
(727,'jogo','UPDATE',75,'Antes: Sports Champions 2 / 2012 / console 6 | Depois: Sports Champions 2 / 2012 / console 6','root@localhost','2026-11-19 15:50:50'),
(728,'jogo','UPDATE',76,'Antes: Mortal Kombat vs. DC Universe / 2008 / console 6 | Depois: Mortal Kombat vs. DC Universe / 2008 / console 6','root@localhost','2026-11-19 15:50:50'),
(729,'jogo','UPDATE',77,'Antes: FIFA 12 / 2011 / console 6 | Depois: FIFA 12 / 2011 / console 6','root@localhost','2026-11-19 15:50:50'),
(730,'jogo','UPDATE',78,'Antes: FIFA 14 / 2013 / console 6 | Depois: FIFA 14 / 2013 / console 6','root@localhost','2026-11-19 15:50:50'),
(731,'jogo','UPDATE',79,'Antes: FIFA 15 / 2014 / console 6 | Depois: FIFA 15 / 2014 / console 6','root@localhost','2026-11-19 15:50:50'),
(732,'jogo','UPDATE',111,'Antes: club penguin / 2009 / console 12 | Depois: club penguin / 2009 / console 12','root@localhost','2026-11-19 15:50:50'),
(733,'jogo','DELETE',41,'Jogo removido: The Amazing Spider-Man 2','root@localhost','2026-11-19 15:50:55'),
(734,'jogo','UPDATE',58,'Antes: Far Cry Primal / 2016 / console 11 | Depois: Far Cry Primal / 2016 / console 11','root@localhost','2026-11-19 15:50:55'),
(735,'jogo','UPDATE',59,'Antes: Pro Evolution Soccer 2016 / 2015 / console 11 | Depois: Pro Evolution Soccer 2016 / 2015 / console 11','root@localhost','2026-11-19 15:50:55'),
(736,'jogo','UPDATE',60,'Antes: Injustice 2 / 2017 / console 11 | Depois: Injustice 2 / 2017 / console 11','root@localhost','2026-11-19 15:50:55'),
(737,'jogo','UPDATE',61,'Antes: Immortals Fenyx Rising / 2020 / console 11 | Depois: Immortals Fenyx Rising / 2020 / console 11','root@localhost','2026-11-19 15:50:55'),
(738,'jogo','UPDATE',62,'Antes: Back 4 Blood / 2021 / console 11 | Depois: Back 4 Blood / 2021 / console 11','root@localhost','2026-11-19 15:50:55'),
(739,'jogo','UPDATE',63,'Antes: Gears of War 4 / 2016 / console 11 | Depois: Gears of War 4 / 2016 / console 11','root@localhost','2026-11-19 15:50:55'),
(740,'jogo','UPDATE',22,'Antes: Uncharted 2: Among Thieves / 2009 / console 6 | Depois: Uncharted 2: Among Thieves / 2009 / console 6','root@localhost','2026-11-19 15:50:55'),
(741,'jogo','UPDATE',65,'Antes: Gran Turismo 5 / 2010 / console 6 | Depois: Gran Turismo 5 / 2010 / console 6','root@localhost','2026-11-19 15:50:55'),
(742,'jogo','UPDATE',66,'Antes: Assassin\'s Creed II / 2009 / console 6 | Depois: Assassin\'s Creed II / 2009 / console 6','root@localhost','2026-11-19 15:50:55'),
(743,'jogo','UPDATE',67,'Antes: Batman: Arkham Asylum Game of the Year Edition / 2010 / console 6 | Depois: Batman: Arkham Asylum Game of the Year Edition / 2010 / console 6','root@localhost','2026-11-19 15:50:55'),
(744,'jogo','UPDATE',68,'Antes: Gran Turismo 5 Prologue / 2007 / console 6 | Depois: Gran Turismo 5 Prologue / 2007 / console 6','root@localhost','2026-11-19 15:50:55'),
(745,'jogo','UPDATE',69,'Antes: Ninja Gaiden Sigma 2 / 2009 / console 6 | Depois: Ninja Gaiden Sigma 2 / 2009 / console 6','root@localhost','2026-11-19 15:50:55'),
(746,'jogo','UPDATE',70,'Antes: LEGO Batman 3: Beyond Gotham / 2014 / console 6 | Depois: LEGO Batman 3: Beyond Gotham / 2014 / console 6','root@localhost','2026-11-19 15:50:55'),
(747,'jogo','UPDATE',71,'Antes: South Park: The Stick of Truth / 2014 / console 6 | Depois: South Park: The Stick of Truth / 2014 / console 6','root@localhost','2026-11-19 15:50:55'),
(748,'jogo','UPDATE',72,'Antes: Thief / 2014 / console 6 | Depois: Thief / 2014 / console 6','root@localhost','2026-11-19 15:50:55'),
(749,'jogo','UPDATE',73,'Antes: Call of Duty: Black Ops / 2010 / console 6 | Depois: Call of Duty: Black Ops / 2010 / console 6','root@localhost','2026-11-19 15:50:55'),
(750,'jogo','UPDATE',74,'Antes: Call of Duty: Modern Warfare 2 / 2009 / console 6 | Depois: Call of Duty: Modern Warfare 2 / 2009 / console 6','root@localhost','2026-11-19 15:50:55'),
(751,'jogo','UPDATE',75,'Antes: Sports Champions 2 / 2012 / console 6 | Depois: Sports Champions 2 / 2012 / console 6','root@localhost','2026-11-19 15:50:55'),
(752,'jogo','UPDATE',76,'Antes: Mortal Kombat vs. DC Universe / 2008 / console 6 | Depois: Mortal Kombat vs. DC Universe / 2008 / console 6','root@localhost','2026-11-19 15:50:55'),
(753,'jogo','UPDATE',77,'Antes: FIFA 12 / 2011 / console 6 | Depois: FIFA 12 / 2011 / console 6','root@localhost','2026-11-19 15:50:55'),
(754,'jogo','UPDATE',78,'Antes: FIFA 14 / 2013 / console 6 | Depois: FIFA 14 / 2013 / console 6','root@localhost','2026-11-19 15:50:55'),
(755,'jogo','UPDATE',79,'Antes: FIFA 15 / 2014 / console 6 | Depois: FIFA 15 / 2014 / console 6','root@localhost','2026-11-19 15:50:55'),
(756,'jogo','UPDATE',111,'Antes: club penguin / 2009 / console 12 | Depois: club penguin / 2009 / console 12','root@localhost','2026-11-19 15:50:55'),
(757,'jogo','UPDATE',22,'Antes: Uncharted 2: Among Thieves / 2009 / console 6 | Depois: Uncharted 2: Among Thieves / 2009 / console 6','root@localhost','2026-11-19 15:52:23'),
(758,'jogo','UPDATE',65,'Antes: Gran Turismo 5 / 2010 / console 6 | Depois: Gran Turismo 5 / 2010 / console 6','root@localhost','2026-11-19 15:52:23'),
(759,'jogo','UPDATE',66,'Antes: Assassin\'s Creed II / 2009 / console 6 | Depois: Assassin\'s Creed II / 2009 / console 6','root@localhost','2026-11-19 15:52:23'),
(760,'jogo','UPDATE',67,'Antes: Batman: Arkham Asylum Game of the Year Edition / 2010 / console 6 | Depois: Batman: Arkham Asylum Game of the Year Edition / 2010 / console 6','root@localhost','2026-11-19 15:52:23'),
(761,'jogo','UPDATE',68,'Antes: Gran Turismo 5 Prologue / 2007 / console 6 | Depois: Gran Turismo 5 Prologue / 2007 / console 6','root@localhost','2026-11-19 15:52:23'),
(762,'jogo','UPDATE',69,'Antes: Ninja Gaiden Sigma 2 / 2009 / console 6 | Depois: Ninja Gaiden Sigma 2 / 2009 / console 6','root@localhost','2026-11-19 15:52:23'),
(763,'jogo','UPDATE',70,'Antes: LEGO Batman 3: Beyond Gotham / 2014 / console 6 | Depois: LEGO Batman 3: Beyond Gotham / 2014 / console 6','root@localhost','2026-11-19 15:52:23'),
(764,'jogo','UPDATE',71,'Antes: South Park: The Stick of Truth / 2014 / console 6 | Depois: South Park: The Stick of Truth / 2014 / console 6','root@localhost','2026-11-19 15:52:23'),
(765,'jogo','UPDATE',72,'Antes: Thief / 2014 / console 6 | Depois: Thief / 2014 / console 6','root@localhost','2026-11-19 15:52:23'),
(766,'jogo','UPDATE',73,'Antes: Call of Duty: Black Ops / 2010 / console 6 | Depois: Call of Duty: Black Ops / 2010 / console 6','root@localhost','2026-11-19 15:52:23'),
(767,'jogo','UPDATE',74,'Antes: Call of Duty: Modern Warfare 2 / 2009 / console 6 | Depois: Call of Duty: Modern Warfare 2 / 2009 / console 6','root@localhost','2026-11-19 15:52:23'),
(768,'jogo','UPDATE',75,'Antes: Sports Champions 2 / 2012 / console 6 | Depois: Sports Champions 2 / 2012 / console 6','root@localhost','2026-11-19 15:52:23'),
(769,'jogo','UPDATE',76,'Antes: Mortal Kombat vs. DC Universe / 2008 / console 6 | Depois: Mortal Kombat vs. DC Universe / 2008 / console 6','root@localhost','2026-11-19 15:52:23'),
(770,'jogo','UPDATE',77,'Antes: FIFA 12 / 2011 / console 6 | Depois: FIFA 12 / 2011 / console 6','root@localhost','2026-11-19 15:52:23'),
(771,'jogo','UPDATE',78,'Antes: FIFA 14 / 2013 / console 6 | Depois: FIFA 14 / 2013 / console 6','root@localhost','2026-11-19 15:52:23'),
(772,'jogo','UPDATE',79,'Antes: FIFA 15 / 2014 / console 6 | Depois: FIFA 15 / 2014 / console 6','root@localhost','2026-11-19 15:52:23'),
(773,'jogo','UPDATE',111,'Antes: club penguin / 2009 / console 12 | Depois: club penguin / 2009 / console 12','root@localhost','2026-11-19 15:52:23'),
(774,'jogo','UPDATE',111,'Antes: club penguin / 2009 / console 12 | Depois: club penguin / 2009 / console 12','root@localhost','2026-11-19 15:52:23'),
(775,'jogo','UPDATE',79,'Antes: FIFA 15 / 2014 / console 6 | Depois: FIFA 15 / 2014 / console 6','root@localhost','2026-11-19 15:52:23'),
(776,'jogo','UPDATE',78,'Antes: FIFA 14 / 2013 / console 6 | Depois: FIFA 14 / 2013 / console 6','root@localhost','2026-11-19 15:52:23'),
(777,'jogo','UPDATE',77,'Antes: FIFA 12 / 2011 / console 6 | Depois: FIFA 12 / 2011 / console 6','root@localhost','2026-11-19 15:52:23'),
(778,'jogo','UPDATE',76,'Antes: Mortal Kombat vs. DC Universe / 2008 / console 6 | Depois: Mortal Kombat vs. DC Universe / 2008 / console 6','root@localhost','2026-11-19 15:52:23'),
(779,'jogo','UPDATE',75,'Antes: Sports Champions 2 / 2012 / console 6 | Depois: Sports Champions 2 / 2012 / console 6','root@localhost','2026-11-19 15:52:23'),
(780,'jogo','UPDATE',74,'Antes: Call of Duty: Modern Warfare 2 / 2009 / console 6 | Depois: Call of Duty: Modern Warfare 2 / 2009 / console 6','root@localhost','2026-11-19 15:52:23'),
(781,'jogo','UPDATE',73,'Antes: Call of Duty: Black Ops / 2010 / console 6 | Depois: Call of Duty: Black Ops / 2010 / console 6','root@localhost','2026-11-19 15:52:23'),
(782,'jogo','UPDATE',72,'Antes: Thief / 2014 / console 6 | Depois: Thief / 2014 / console 6','root@localhost','2026-11-19 15:52:23'),
(783,'jogo','UPDATE',71,'Antes: South Park: The Stick of Truth / 2014 / console 6 | Depois: South Park: The Stick of Truth / 2014 / console 6','root@localhost','2026-11-19 15:52:23'),
(784,'jogo','UPDATE',70,'Antes: LEGO Batman 3: Beyond Gotham / 2014 / console 6 | Depois: LEGO Batman 3: Beyond Gotham / 2014 / console 6','root@localhost','2026-11-19 15:52:23'),
(785,'jogo','UPDATE',69,'Antes: Ninja Gaiden Sigma 2 / 2009 / console 6 | Depois: Ninja Gaiden Sigma 2 / 2009 / console 6','root@localhost','2026-11-19 15:52:23'),
(786,'jogo','UPDATE',68,'Antes: Gran Turismo 5 Prologue / 2007 / console 6 | Depois: Gran Turismo 5 Prologue / 2007 / console 6','root@localhost','2026-11-19 15:52:23'),
(787,'jogo','UPDATE',67,'Antes: Batman: Arkham Asylum Game of the Year Edition / 2010 / console 6 | Depois: Batman: Arkham Asylum Game of the Year Edition / 2010 / console 6','root@localhost','2026-11-19 15:52:23'),
(788,'jogo','UPDATE',66,'Antes: Assassin\'s Creed II / 2009 / console 6 | Depois: Assassin\'s Creed II / 2009 / console 6','root@localhost','2026-11-19 15:52:23'),
(789,'jogo','UPDATE',22,'Antes: Uncharted 2: Among Thieves / 2009 / console 6 | Depois: Uncharted 2: Among Thieves / 2009 / console 6','root@localhost','2026-11-19 15:52:23'),
(790,'jogo','UPDATE',94,'Antes: Your Shape: Fitness Evolved / 2010 / console 5 | Depois: Your Shape: Fitness Evolved / 2010 / console 5','root@localhost','2026-11-19 16:03:32'),
(791,'jogo','UPDATE',95,'Antes: Kinect: Disneyland Adventures / 2011 / console 5 | Depois: Kinect: Disneyland Adventures / 2011 / console 5','root@localhost','2026-11-19 16:03:32'),
(792,'jogo','UPDATE',96,'Antes: Dance Central 3 / 2012 / console 5 | Depois: Dance Central 3 / 2012 / console 5','root@localhost','2026-11-19 16:03:32'),
(793,'jogo','UPDATE',97,'Antes: Just Dance 2015 / 2014 / console 5 | Depois: Just Dance 2015 / 2014 / console 5','root@localhost','2026-11-19 16:03:32'),
(794,'jogo','UPDATE',98,'Antes: Just Dance 2017 / 2016 / console 5 | Depois: Just Dance 2017 / 2016 / console 5','root@localhost','2026-11-19 16:03:32'),
(795,'jogo','UPDATE',99,'Antes: Game Party: In Motion / 2010 / console 5 | Depois: Game Party: In Motion / 2010 / console 5','root@localhost','2026-11-19 16:03:32'),
(796,'jogo','UPDATE',100,'Antes: Ninja Gaiden 3: Razor\'s Edge / 2013 / console 5 | Depois: Ninja Gaiden 3: Razor\'s Edge / 2013 / console 5','root@localhost','2026-11-19 16:03:32'),
(797,'jogo','UPDATE',101,'Antes: Call of Duty: Ghosts / 2013 / console 5 | Depois: Call of Duty: Ghosts / 2013 / console 5','root@localhost','2026-11-19 16:03:32'),
(798,'jogo','UPDATE',102,'Antes: Call of Duty: Modern Warfare 3 / 2011 / console 5 | Depois: Call of Duty: Modern Warfare 3 / 2011 / console 5','root@localhost','2026-11-19 16:03:32'),
(799,'jogo','UPDATE',103,'Antes: Assassin\'s Creed IV: Black Flag / 2013 / console 5 | Depois: Assassin\'s Creed IV: Black Flag / 2013 / console 5','root@localhost','2026-11-19 16:03:32'),
(800,'jogo','UPDATE',104,'Antes: Assassin\'s Creed III / 2012 / console 5 | Depois: Assassin\'s Creed III / 2012 / console 5','root@localhost','2026-11-19 16:03:32'),
(801,'jogo','UPDATE',105,'Antes: Skylanders: Spyro\'s Adventure / 2011 / console 5 | Depois: Skylanders: Spyro\'s Adventure / 2011 / console 5','root@localhost','2026-11-19 16:03:32'),
(802,'jogo','UPDATE',20,'Antes: Gears of War / 2006 / console 5 | Depois: Gears of War / 2006 / console 5','root@localhost','2026-11-19 16:03:32'),
(803,'jogo','UPDATE',106,'Antes: Gears of War 2 / 2008 / console 5 | Depois: Gears of War 2 / 2008 / console 5','root@localhost','2026-11-19 16:03:32'),
(804,'jogo','UPDATE',107,'Antes: FIFA 14 / 2013 / console 5 | Depois: FIFA 14 / 2013 / console 5','root@localhost','2026-11-19 16:03:32'),
(805,'jogo','UPDATE',108,'Antes: FIFA 15 / 2014 / console 5 | Depois: FIFA 15 / 2014 / console 5','root@localhost','2026-11-19 16:03:32'),
(806,'jogo','UPDATE',109,'Antes: Pro Evolution Soccer 2014 / 2013 / console 5 | Depois: Pro Evolution Soccer 2014 / 2013 / console 5','root@localhost','2026-11-19 16:03:32'),
(807,'jogo','UPDATE',110,'Antes: FIFA 17 / 2016 / console 5 | Depois: FIFA 17 / 2016 / console 5','root@localhost','2026-11-19 16:03:32'),
(808,'jogo','UPDATE',38,'Antes: Lego Piratas do caribe / 2011 / console 5 | Depois: Lego Piratas do caribe / 2011 / console 5','root@localhost','2026-11-19 16:03:32'),
(809,'jogo','UPDATE',39,'Antes: Mario Kart 8 Deluxe / 2017 / console 9 | Depois: Mario Kart 8 Deluxe / 2017 / console 9','root@localhost','2026-11-19 16:03:32'),
(810,'jogo','UPDATE',40,'Antes: NieR:Automata The End of YoRHa Edition / 2022 / console 9 | Depois: NieR:Automata The End of YoRHa Edition / 2022 / console 9','root@localhost','2026-11-19 16:03:32'),
(811,'jogo','UPDATE',40,'Antes: NieR:Automata The End of YoRHa Edition / 2022 / console 9 | Depois: NieR:Automata The End of YoRHa Edition / 2022 / console 9','root@localhost','2026-11-19 16:03:32'),
(812,'jogo','UPDATE',39,'Antes: Mario Kart 8 Deluxe / 2017 / console 9 | Depois: Mario Kart 8 Deluxe / 2017 / console 9','root@localhost','2026-11-19 16:03:32'),
(813,'jogo','UPDATE',38,'Antes: Lego Piratas do caribe / 2011 / console 5 | Depois: Lego Piratas do caribe / 2011 / console 5','root@localhost','2026-11-19 16:03:32'),
(814,'jogo','UPDATE',110,'Antes: FIFA 17 / 2016 / console 5 | Depois: FIFA 17 / 2016 / console 5','root@localhost','2026-11-19 16:03:32'),
(815,'jogo','UPDATE',109,'Antes: Pro Evolution Soccer 2014 / 2013 / console 5 | Depois: Pro Evolution Soccer 2014 / 2013 / console 5','root@localhost','2026-11-19 16:03:32'),
(816,'jogo','UPDATE',108,'Antes: FIFA 15 / 2014 / console 5 | Depois: FIFA 15 / 2014 / console 5','root@localhost','2026-11-19 16:03:32'),
(817,'jogo','UPDATE',107,'Antes: FIFA 14 / 2013 / console 5 | Depois: FIFA 14 / 2013 / console 5','root@localhost','2026-11-19 16:03:32'),
(818,'jogo','UPDATE',106,'Antes: Gears of War 2 / 2008 / console 5 | Depois: Gears of War 2 / 2008 / console 5','root@localhost','2026-11-19 16:03:32'),
(819,'jogo','UPDATE',20,'Antes: Gears of War / 2006 / console 5 | Depois: Gears of War / 2006 / console 5','root@localhost','2026-11-19 16:03:32'),
(820,'jogo','UPDATE',105,'Antes: Skylanders: Spyro\'s Adventure / 2011 / console 5 | Depois: Skylanders: Spyro\'s Adventure / 2011 / console 5','root@localhost','2026-11-19 16:03:32'),
(821,'jogo','UPDATE',104,'Antes: Assassin\'s Creed III / 2012 / console 5 | Depois: Assassin\'s Creed III / 2012 / console 5','root@localhost','2026-11-19 16:03:32'),
(822,'jogo','UPDATE',103,'Antes: Assassin\'s Creed IV: Black Flag / 2013 / console 5 | Depois: Assassin\'s Creed IV: Black Flag / 2013 / console 5','root@localhost','2026-11-19 16:03:32'),
(823,'jogo','UPDATE',102,'Antes: Call of Duty: Modern Warfare 3 / 2011 / console 5 | Depois: Call of Duty: Modern Warfare 3 / 2011 / console 5','root@localhost','2026-11-19 16:03:32'),
(824,'jogo','UPDATE',101,'Antes: Call of Duty: Ghosts / 2013 / console 5 | Depois: Call of Duty: Ghosts / 2013 / console 5','root@localhost','2026-11-19 16:03:32'),
(825,'jogo','UPDATE',100,'Antes: Ninja Gaiden 3: Razor\'s Edge / 2013 / console 5 | Depois: Ninja Gaiden 3: Razor\'s Edge / 2013 / console 5','root@localhost','2026-11-19 16:03:32'),
(826,'jogo','UPDATE',99,'Antes: Game Party: In Motion / 2010 / console 5 | Depois: Game Party: In Motion / 2010 / console 5','root@localhost','2026-11-19 16:03:32'),
(827,'jogo','UPDATE',94,'Antes: Your Shape: Fitness Evolved / 2010 / console 5 | Depois: Your Shape: Fitness Evolved / 2010 / console 5','root@localhost','2026-11-19 16:03:32'),
(828,'jogo','UPDATE',110,'Antes: FIFA 17 / 2016 / console 5 | Depois: FIFA 17 / 2016 / console 5','root@localhost','2026-11-19 21:16:13'),
(829,'jogo_desenvolvedora','INSERT',110,'Jogo 110 vinculado à desenvolvedora 44','root@localhost','2026-11-19 21:16:13'),
(830,'jogo','UPDATE',110,'Antes: FIFA 17 / 2016 / console 5 | Depois: FIFA 17 / 2016 / console 5','root@localhost','2026-11-19 21:16:13'),
(831,'jogo','UPDATE',110,'Antes: FIFA 17 / 2016 / console 5 | Depois: FIFA 17 / 2016 / console 5','root@localhost','2026-11-19 21:16:13'),
(832,'jogo','UPDATE',38,'Antes: Lego Piratas do caribe / 2011 / console 5 | Depois: Lego Piratas do caribe / 2011 / console 5','root@localhost','2026-11-19 21:16:13'),
(833,'jogo','UPDATE',39,'Antes: Mario Kart 8 Deluxe / 2017 / console 9 | Depois: Mario Kart 8 Deluxe / 2017 / console 9','root@localhost','2026-11-19 21:16:13'),
(834,'jogo','UPDATE',40,'Antes: NieR:Automata The End of YoRHa Edition / 2022 / console 9 | Depois: NieR:Automata The End of YoRHa Edition / 2022 / console 9','root@localhost','2026-11-19 21:16:13'),
(835,'jogo','UPDATE',40,'Antes: NieR:Automata The End of YoRHa Edition / 2022 / console 9 | Depois: NieR:Automata The End of YoRHa Edition / 2022 / console 9','root@localhost','2026-11-19 21:16:13'),
(836,'jogo','UPDATE',39,'Antes: Mario Kart 8 Deluxe / 2017 / console 9 | Depois: Mario Kart 8 Deluxe / 2017 / console 9','root@localhost','2026-11-19 21:16:13'),
(837,'jogo','UPDATE',38,'Antes: Lego Piratas do caribe / 2011 / console 5 | Depois: Lego Piratas do caribe / 2011 / console 5','root@localhost','2026-11-19 21:16:13'),
(838,'jogo','UPDATE',109,'Antes: Pro Evolution Soccer 2014 / 2013 / console 5 | Depois: Pro Evolution Soccer 2014 / 2013 / console 5','root@localhost','2026-11-19 21:16:13'),
(839,'jogo','UPDATE',108,'Antes: FIFA 15 / 2014 / console 5 | Depois: FIFA 15 / 2014 / console 5','root@localhost','2026-11-19 21:16:13'),
(840,'jogo','UPDATE',107,'Antes: FIFA 14 / 2013 / console 5 | Depois: FIFA 14 / 2013 / console 5','root@localhost','2026-11-19 21:16:13'),
(841,'jogo','UPDATE',106,'Antes: Gears of War 2 / 2008 / console 5 | Depois: Gears of War 2 / 2008 / console 5','root@localhost','2026-11-19 21:16:13'),
(842,'jogo','UPDATE',20,'Antes: Gears of War / 2006 / console 5 | Depois: Gears of War / 2006 / console 5','root@localhost','2026-11-19 21:16:13'),
(843,'jogo','UPDATE',110,'Antes: FIFA 17 / 2016 / console 5 | Depois: FIFA 17 / 2016 / console 5','root@localhost','2026-11-19 21:16:13'),
(844,'jogo','UPDATE',109,'Antes: Pro Evolution Soccer 2014 / 2013 / console 5 | Depois: Pro Evolution Soccer 2014 / 2013 / console 5','root@localhost','2026-11-19 21:16:21'),
(845,'jogo','UPDATE',38,'Antes: Lego Piratas do caribe / 2011 / console 5 | Depois: Lego Piratas do caribe / 2011 / console 5','root@localhost','2026-11-19 21:16:21'),
(846,'jogo','UPDATE',39,'Antes: Mario Kart 8 Deluxe / 2017 / console 9 | Depois: Mario Kart 8 Deluxe / 2017 / console 9','root@localhost','2026-11-19 21:16:21'),
(847,'jogo','UPDATE',40,'Antes: NieR:Automata The End of YoRHa Edition / 2022 / console 9 | Depois: NieR:Automata The End of YoRHa Edition / 2022 / console 9','root@localhost','2026-11-19 21:16:21'),
(848,'jogo','UPDATE',40,'Antes: NieR:Automata The End of YoRHa Edition / 2022 / console 9 | Depois: NieR:Automata The End of YoRHa Edition / 2022 / console 9','root@localhost','2026-11-19 21:16:21'),
(849,'jogo','UPDATE',39,'Antes: Mario Kart 8 Deluxe / 2017 / console 9 | Depois: Mario Kart 8 Deluxe / 2017 / console 9','root@localhost','2026-11-19 21:16:21'),
(850,'jogo','UPDATE',38,'Antes: Lego Piratas do caribe / 2011 / console 5 | Depois: Lego Piratas do caribe / 2011 / console 5','root@localhost','2026-11-19 21:16:21'),
(851,'jogo','UPDATE',108,'Antes: FIFA 15 / 2014 / console 5 | Depois: FIFA 15 / 2014 / console 5','root@localhost','2026-11-19 21:16:21'),
(852,'jogo','UPDATE',107,'Antes: FIFA 14 / 2013 / console 5 | Depois: FIFA 14 / 2013 / console 5','root@localhost','2026-11-19 21:16:21'),
(853,'jogo','UPDATE',106,'Antes: Gears of War 2 / 2008 / console 5 | Depois: Gears of War 2 / 2008 / console 5','root@localhost','2026-11-19 21:16:21'),
(854,'jogo','UPDATE',20,'Antes: Gears of War / 2006 / console 5 | Depois: Gears of War / 2006 / console 5','root@localhost','2026-11-19 21:16:21'),
(855,'jogo','UPDATE',110,'Antes: FIFA 17 / 2016 / console 5 | Depois: FIFA 17 / 2016 / console 5','root@localhost','2026-11-19 21:16:21'),
(856,'jogo','UPDATE',105,'Antes: Skylanders: Spyro\'s Adventure / 2011 / console 5 | Depois: Skylanders: Spyro\'s Adventure / 2011 / console 5','root@localhost','2026-11-19 21:16:21'),
(857,'jogo','UPDATE',104,'Antes: Assassin\'s Creed III / 2012 / console 5 | Depois: Assassin\'s Creed III / 2012 / console 5','root@localhost','2026-11-19 21:16:21'),
(858,'jogo','UPDATE',103,'Antes: Assassin\'s Creed IV: Black Flag / 2013 / console 5 | Depois: Assassin\'s Creed IV: Black Flag / 2013 / console 5','root@localhost','2026-11-19 21:16:21'),
(859,'jogo','UPDATE',102,'Antes: Call of Duty: Modern Warfare 3 / 2011 / console 5 | Depois: Call of Duty: Modern Warfare 3 / 2011 / console 5','root@localhost','2026-11-19 21:16:21'),
(860,'jogo','UPDATE',101,'Antes: Call of Duty: Ghosts / 2013 / console 5 | Depois: Call of Duty: Ghosts / 2013 / console 5','root@localhost','2026-11-19 21:16:21'),
(861,'jogo','UPDATE',100,'Antes: Ninja Gaiden 3: Razor\'s Edge / 2013 / console 5 | Depois: Ninja Gaiden 3: Razor\'s Edge / 2013 / console 5','root@localhost','2026-11-19 21:16:21'),
(862,'jogo','UPDATE',99,'Antes: Game Party: In Motion / 2010 / console 5 | Depois: Game Party: In Motion / 2010 / console 5','root@localhost','2026-11-19 21:16:21'),
(863,'jogo','UPDATE',94,'Antes: Your Shape: Fitness Evolved / 2010 / console 5 | Depois: Your Shape: Fitness Evolved / 2010 / console 5','root@localhost','2026-11-19 21:16:21'),
(864,'jogo','UPDATE',98,'Antes: Just Dance 2017 / 2016 / console 5 | Depois: Just Dance 2017 / 2016 / console 5','root@localhost','2026-11-19 21:16:21'),
(865,'jogo','UPDATE',97,'Antes: Just Dance 2015 / 2014 / console 5 | Depois: Just Dance 2015 / 2014 / console 5','root@localhost','2026-11-19 21:16:21'),
(866,'jogo','UPDATE',96,'Antes: Dance Central 3 / 2012 / console 5 | Depois: Dance Central 3 / 2012 / console 5','root@localhost','2026-11-19 21:16:21'),
(867,'jogo','UPDATE',95,'Antes: Kinect: Disneyland Adventures / 2011 / console 5 | Depois: Kinect: Disneyland Adventures / 2011 / console 5','root@localhost','2026-11-19 21:16:21'),
(868,'jogo','UPDATE',93,'Antes: Nike+ Kinect Training / 2012 / console 5 | Depois: Nike+ Kinect Training / 2012 / console 5','root@localhost','2026-11-19 21:16:21'),
(869,'jogo','UPDATE',92,'Antes: Kinect Star Wars / 2012 / console 5 | Depois: Kinect Star Wars / 2012 / console 5','root@localhost','2026-11-19 21:16:21'),
(870,'jogo','UPDATE',91,'Antes: Rapala Pro Bass Fishing / 2010 / console 5 | Depois: Rapala Pro Bass Fishing / 2010 / console 5','root@localhost','2026-11-19 21:16:21'),
(871,'jogo','UPDATE',109,'Antes: Pro Evolution Soccer 2014 / 2013 / console 5 | Depois: Pro Evolution Soccer 2014 / 2013 / console 5','root@localhost','2026-11-19 21:16:21'),
(872,'jogo','UPDATE',110,'Antes: FIFA 17 / 2016 / console 5 | Depois: FIFA 17 / 2016 / console 5','root@localhost','2026-12-02 21:17:27'),
(873,'jogo','UPDATE',20,'Antes: Gears of War / 2006 / console 5 | Depois: Gears of War / 2006 / console 5','root@localhost','2026-12-02 21:17:27'),
(874,'jogo','UPDATE',106,'Antes: Gears of War 2 / 2008 / console 5 | Depois: Gears of War 2 / 2008 / console 5','root@localhost','2026-12-02 21:17:27'),
(875,'jogo','UPDATE',107,'Antes: FIFA 14 / 2013 / console 5 | Depois: FIFA 14 / 2013 / console 5','root@localhost','2026-12-02 21:17:27'),
(876,'jogo','UPDATE',108,'Antes: FIFA 15 / 2014 / console 5 | Depois: FIFA 15 / 2014 / console 5','root@localhost','2026-12-02 21:17:27'),
(877,'jogo','UPDATE',38,'Antes: Lego Piratas do caribe / 2011 / console 5 | Depois: Lego Piratas do caribe / 2011 / console 5','root@localhost','2026-12-02 21:17:27'),
(878,'jogo','UPDATE',39,'Antes: Mario Kart 8 Deluxe / 2017 / console 9 | Depois: Mario Kart 8 Deluxe / 2017 / console 9','root@localhost','2026-12-02 21:17:27'),
(879,'jogo','UPDATE',40,'Antes: NieR:Automata The End of YoRHa Edition / 2022 / console 9 | Depois: NieR:Automata The End of YoRHa Edition / 2022 / console 9','root@localhost','2026-12-02 21:17:27'),
(880,'jogo','UPDATE',40,'Antes: NieR:Automata The End of YoRHa Edition / 2022 / console 9 | Depois: NieR:Automata The End of YoRHa Edition / 2022 / console 9','root@localhost','2026-12-02 21:17:27'),
(881,'jogo','UPDATE',39,'Antes: Mario Kart 8 Deluxe / 2017 / console 9 | Depois: Mario Kart 8 Deluxe / 2017 / console 9','root@localhost','2026-12-02 21:17:27'),
(882,'jogo','UPDATE',38,'Antes: Lego Piratas do caribe / 2011 / console 5 | Depois: Lego Piratas do caribe / 2011 / console 5','root@localhost','2026-12-02 21:17:27'),
(883,'jogo','UPDATE',110,'Antes: FIFA 17 / 2016 / console 5 | Depois: FIFA 17 / 2016 / console 5','root@localhost','2026-12-02 21:17:27'),
(884,'jogo','UPDATE',58,'Antes: Far Cry Primal / 2016 / console 11 | Depois: Far Cry Primal / 2016 / console 11','root@localhost','2026-12-03 19:46:38'),
(885,'jogo','UPDATE',59,'Antes: Pro Evolution Soccer 2016 / 2015 / console 11 | Depois: Pro Evolution Soccer 2016 / 2015 / console 11','root@localhost','2026-12-03 19:46:38'),
(886,'jogo','UPDATE',60,'Antes: Injustice 2 / 2017 / console 11 | Depois: Injustice 2 / 2017 / console 11','root@localhost','2026-12-03 19:46:38'),
(887,'jogo','UPDATE',61,'Antes: Immortals Fenyx Rising / 2020 / console 11 | Depois: Immortals Fenyx Rising / 2020 / console 11','root@localhost','2026-12-03 19:46:38'),
(888,'jogo','UPDATE',62,'Antes: Back 4 Blood / 2021 / console 11 | Depois: Back 4 Blood / 2021 / console 11','root@localhost','2026-12-03 19:46:38'),
(889,'jogo','UPDATE',63,'Antes: Gears of War 4 / 2016 / console 11 | Depois: Gears of War 4 / 2016 / console 11','root@localhost','2026-12-03 19:46:38'),
(890,'jogo','UPDATE',65,'Antes: Gran Turismo 5 / 2010 / console 6 | Depois: Gran Turismo 5 / 2010 / console 6','root@localhost','2026-12-03 19:46:38'),
(891,'jogo','UPDATE',22,'Antes: Uncharted 2: Among Thieves / 2009 / console 6 | Depois: Uncharted 2: Among Thieves / 2009 / console 6','root@localhost','2026-12-03 19:46:38'),
(892,'jogo','UPDATE',66,'Antes: Assassin\'s Creed II / 2009 / console 6 | Depois: Assassin\'s Creed II / 2009 / console 6','root@localhost','2026-12-03 19:46:38'),
(893,'jogo','UPDATE',67,'Antes: Batman: Arkham Asylum Game of the Year Edition / 2010 / console 6 | Depois: Batman: Arkham Asylum Game of the Year Edition / 2010 / console 6','root@localhost','2026-12-03 19:46:38'),
(894,'jogo','UPDATE',68,'Antes: Gran Turismo 5 Prologue / 2007 / console 6 | Depois: Gran Turismo 5 Prologue / 2007 / console 6','root@localhost','2026-12-03 19:46:38'),
(895,'jogo','UPDATE',69,'Antes: Ninja Gaiden Sigma 2 / 2009 / console 6 | Depois: Ninja Gaiden Sigma 2 / 2009 / console 6','root@localhost','2026-12-03 19:46:38'),
(896,'jogo','UPDATE',70,'Antes: LEGO Batman 3: Beyond Gotham / 2014 / console 6 | Depois: LEGO Batman 3: Beyond Gotham / 2014 / console 6','root@localhost','2026-12-03 19:46:38'),
(897,'jogo','UPDATE',71,'Antes: South Park: The Stick of Truth / 2014 / console 6 | Depois: South Park: The Stick of Truth / 2014 / console 6','root@localhost','2026-12-03 19:46:38'),
(898,'jogo','UPDATE',72,'Antes: Thief / 2014 / console 6 | Depois: Thief / 2014 / console 6','root@localhost','2026-12-03 19:46:38'),
(899,'jogo','UPDATE',73,'Antes: Call of Duty: Black Ops / 2010 / console 6 | Depois: Call of Duty: Black Ops / 2010 / console 6','root@localhost','2026-12-03 19:46:38'),
(900,'jogo','UPDATE',74,'Antes: Call of Duty: Modern Warfare 2 / 2009 / console 6 | Depois: Call of Duty: Modern Warfare 2 / 2009 / console 6','root@localhost','2026-12-03 19:46:38'),
(901,'jogo','UPDATE',75,'Antes: Sports Champions 2 / 2012 / console 6 | Depois: Sports Champions 2 / 2012 / console 6','root@localhost','2026-12-03 19:46:38'),
(902,'jogo','UPDATE',76,'Antes: Mortal Kombat vs. DC Universe / 2008 / console 6 | Depois: Mortal Kombat vs. DC Universe / 2008 / console 6','root@localhost','2026-12-03 19:46:38'),
(903,'jogo','UPDATE',77,'Antes: FIFA 12 / 2011 / console 6 | Depois: FIFA 12 / 2011 / console 6','root@localhost','2026-12-03 19:46:38'),
(904,'jogo','UPDATE',78,'Antes: FIFA 14 / 2013 / console 6 | Depois: FIFA 14 / 2013 / console 6','root@localhost','2026-12-03 19:46:38'),
(905,'jogo','UPDATE',79,'Antes: FIFA 15 / 2014 / console 6 | Depois: FIFA 15 / 2014 / console 6','root@localhost','2026-12-03 19:46:38'),
(906,'jogo','UPDATE',111,'Antes: club penguin / 2009 / console 12 | Depois: club penguin / 2009 / console 12','root@localhost','2026-12-03 19:46:38'),
(907,'jogo','UPDATE',111,'Antes: club penguin / 2009 / console 12 | Depois: club penguin / 2009 / console 12','root@localhost','2026-12-03 19:46:38'),
(908,'jogo','UPDATE',79,'Antes: FIFA 15 / 2014 / console 6 | Depois: FIFA 15 / 2014 / console 6','root@localhost','2026-12-03 19:46:38'),
(909,'jogo','UPDATE',78,'Antes: FIFA 14 / 2013 / console 6 | Depois: FIFA 14 / 2013 / console 6','root@localhost','2026-12-03 19:46:38'),
(910,'jogo','UPDATE',77,'Antes: FIFA 12 / 2011 / console 6 | Depois: FIFA 12 / 2011 / console 6','root@localhost','2026-12-03 19:46:38'),
(911,'jogo','UPDATE',76,'Antes: Mortal Kombat vs. DC Universe / 2008 / console 6 | Depois: Mortal Kombat vs. DC Universe / 2008 / console 6','root@localhost','2026-12-03 19:46:38'),
(912,'jogo','UPDATE',75,'Antes: Sports Champions 2 / 2012 / console 6 | Depois: Sports Champions 2 / 2012 / console 6','root@localhost','2026-12-03 19:46:38'),
(913,'jogo','UPDATE',74,'Antes: Call of Duty: Modern Warfare 2 / 2009 / console 6 | Depois: Call of Duty: Modern Warfare 2 / 2009 / console 6','root@localhost','2026-12-03 19:46:38'),
(914,'jogo','UPDATE',73,'Antes: Call of Duty: Black Ops / 2010 / console 6 | Depois: Call of Duty: Black Ops / 2010 / console 6','root@localhost','2026-12-03 19:46:38'),
(915,'jogo','UPDATE',72,'Antes: Thief / 2014 / console 6 | Depois: Thief / 2014 / console 6','root@localhost','2026-12-03 19:46:38'),
(916,'jogo','UPDATE',71,'Antes: South Park: The Stick of Truth / 2014 / console 6 | Depois: South Park: The Stick of Truth / 2014 / console 6','root@localhost','2026-12-03 19:46:38'),
(917,'jogo','UPDATE',70,'Antes: LEGO Batman 3: Beyond Gotham / 2014 / console 6 | Depois: LEGO Batman 3: Beyond Gotham / 2014 / console 6','root@localhost','2026-12-03 19:46:38'),
(918,'jogo','UPDATE',69,'Antes: Ninja Gaiden Sigma 2 / 2009 / console 6 | Depois: Ninja Gaiden Sigma 2 / 2009 / console 6','root@localhost','2026-12-03 19:46:38'),
(919,'jogo','UPDATE',68,'Antes: Gran Turismo 5 Prologue / 2007 / console 6 | Depois: Gran Turismo 5 Prologue / 2007 / console 6','root@localhost','2026-12-03 19:46:38'),
(920,'jogo','UPDATE',67,'Antes: Batman: Arkham Asylum Game of the Year Edition / 2010 / console 6 | Depois: Batman: Arkham Asylum Game of the Year Edition / 2010 / console 6','root@localhost','2026-12-03 19:46:38'),
(921,'jogo','UPDATE',66,'Antes: Assassin\'s Creed II / 2009 / console 6 | Depois: Assassin\'s Creed II / 2009 / console 6','root@localhost','2026-12-03 19:46:38'),
(922,'jogo','UPDATE',22,'Antes: Uncharted 2: Among Thieves / 2009 / console 6 | Depois: Uncharted 2: Among Thieves / 2009 / console 6','root@localhost','2026-12-03 19:46:38'),
(923,'jogo','UPDATE',65,'Antes: Gran Turismo 5 / 2010 / console 6 | Depois: Gran Turismo 5 / 2010 / console 6','root@localhost','2026-12-03 19:46:38'),
(924,'jogo','UPDATE',63,'Antes: Gears of War 4 / 2016 / console 11 | Depois: Gears of War 4 / 2016 / console 11','root@localhost','2026-12-03 19:46:38'),
(925,'jogo','UPDATE',62,'Antes: Back 4 Blood / 2021 / console 11 | Depois: Back 4 Blood / 2021 / console 11','root@localhost','2026-12-03 19:46:38'),
(926,'jogo','UPDATE',61,'Antes: Immortals Fenyx Rising / 2020 / console 11 | Depois: Immortals Fenyx Rising / 2020 / console 11','root@localhost','2026-12-03 19:46:38'),
(927,'jogo','UPDATE',60,'Antes: Injustice 2 / 2017 / console 11 | Depois: Injustice 2 / 2017 / console 11','root@localhost','2026-12-03 19:46:38'),
(928,'jogo','UPDATE',59,'Antes: Pro Evolution Soccer 2016 / 2015 / console 11 | Depois: Pro Evolution Soccer 2016 / 2015 / console 11','root@localhost','2026-12-03 19:46:38'),
(929,'jogo','UPDATE',57,'Antes: Assassin\'s Creed Valhalla / 2020 / console 11 | Depois: Assassin\'s Creed Valhalla / 2020 / console 11','root@localhost','2026-12-03 19:46:38'),
(930,'jogo','UPDATE',56,'Antes: LEGO Batman 3: Beyond Gotham / 2014 / console 11 | Depois: LEGO Batman 3: Beyond Gotham / 2014 / console 11','root@localhost','2026-12-03 19:46:38'),
(931,'jogo','UPDATE',58,'Antes: Far Cry Primal / 2016 / console 11 | Depois: Far Cry Primal / 2016 / console 11','root@localhost','2026-12-03 19:46:38'),
(932,'jogo','UPDATE',50,'Antes: Project Spark / 2014 / console 11 | Depois: Project Spark / 2014 / console 11','root@localhost','2026-12-03 19:46:39'),
(933,'jogo','UPDATE',51,'Antes: LEGO Marvel Super Heroes / 2013 / console 11 | Depois: LEGO Marvel Super Heroes / 2013 / console 11','root@localhost','2026-12-03 19:46:39'),
(934,'jogo','UPDATE',52,'Antes: Rayman Legends / 2014 / console 11 | Depois: Rayman Legends / 2014 / console 11','root@localhost','2026-12-03 19:46:39'),
(935,'jogo','UPDATE',53,'Antes: Tom Clancy\'s Rainbow Six Siege / 2015 / console 11 | Depois: Tom Clancy\'s Rainbow Six Siege / 2015 / console 11','root@localhost','2026-12-03 19:46:39'),
(936,'jogo','UPDATE',54,'Antes: EA Sports UFC / 2014 / console 11 | Depois: EA Sports UFC / 2014 / console 11','root@localhost','2026-12-03 19:46:39'),
(937,'jogo','UPDATE',55,'Antes: FIFA 15 / 2014 / console 11 | Depois: FIFA 15 / 2014 / console 11','root@localhost','2026-12-03 19:46:39'),
(938,'jogo','UPDATE',58,'Antes: Far Cry Primal / 2016 / console 11 | Depois: Far Cry Primal / 2016 / console 11','root@localhost','2026-12-03 19:46:39'),
(939,'jogo','UPDATE',56,'Antes: LEGO Batman 3: Beyond Gotham / 2014 / console 11 | Depois: LEGO Batman 3: Beyond Gotham / 2014 / console 11','root@localhost','2026-12-03 19:46:39'),
(940,'jogo','UPDATE',57,'Antes: Assassin\'s Creed Valhalla / 2020 / console 11 | Depois: Assassin\'s Creed Valhalla / 2020 / console 11','root@localhost','2026-12-03 19:46:39'),
(941,'jogo','UPDATE',59,'Antes: Pro Evolution Soccer 2016 / 2015 / console 11 | Depois: Pro Evolution Soccer 2016 / 2015 / console 11','root@localhost','2026-12-03 19:46:39'),
(942,'jogo','UPDATE',60,'Antes: Injustice 2 / 2017 / console 11 | Depois: Injustice 2 / 2017 / console 11','root@localhost','2026-12-03 19:46:39'),
(943,'jogo','UPDATE',61,'Antes: Immortals Fenyx Rising / 2020 / console 11 | Depois: Immortals Fenyx Rising / 2020 / console 11','root@localhost','2026-12-03 19:46:39'),
(944,'jogo','UPDATE',62,'Antes: Back 4 Blood / 2021 / console 11 | Depois: Back 4 Blood / 2021 / console 11','root@localhost','2026-12-03 19:46:39'),
(945,'jogo','UPDATE',63,'Antes: Gears of War 4 / 2016 / console 11 | Depois: Gears of War 4 / 2016 / console 11','root@localhost','2026-12-03 19:46:39'),
(946,'jogo','UPDATE',65,'Antes: Gran Turismo 5 / 2010 / console 6 | Depois: Gran Turismo 5 / 2010 / console 6','root@localhost','2026-12-03 19:46:39'),
(947,'jogo','UPDATE',22,'Antes: Uncharted 2: Among Thieves / 2009 / console 6 | Depois: Uncharted 2: Among Thieves / 2009 / console 6','root@localhost','2026-12-03 19:46:39'),
(948,'jogo','UPDATE',66,'Antes: Assassin\'s Creed II / 2009 / console 6 | Depois: Assassin\'s Creed II / 2009 / console 6','root@localhost','2026-12-03 19:46:39'),
(949,'jogo','UPDATE',67,'Antes: Batman: Arkham Asylum Game of the Year Edition / 2010 / console 6 | Depois: Batman: Arkham Asylum Game of the Year Edition / 2010 / console 6','root@localhost','2026-12-03 19:46:39'),
(950,'jogo','UPDATE',68,'Antes: Gran Turismo 5 Prologue / 2007 / console 6 | Depois: Gran Turismo 5 Prologue / 2007 / console 6','root@localhost','2026-12-03 19:46:39'),
(951,'jogo','UPDATE',69,'Antes: Ninja Gaiden Sigma 2 / 2009 / console 6 | Depois: Ninja Gaiden Sigma 2 / 2009 / console 6','root@localhost','2026-12-03 19:46:39'),
(952,'jogo','UPDATE',70,'Antes: LEGO Batman 3: Beyond Gotham / 2014 / console 6 | Depois: LEGO Batman 3: Beyond Gotham / 2014 / console 6','root@localhost','2026-12-03 19:46:39'),
(953,'jogo','UPDATE',71,'Antes: South Park: The Stick of Truth / 2014 / console 6 | Depois: South Park: The Stick of Truth / 2014 / console 6','root@localhost','2026-12-03 19:46:39'),
(954,'jogo','UPDATE',72,'Antes: Thief / 2014 / console 6 | Depois: Thief / 2014 / console 6','root@localhost','2026-12-03 19:46:39'),
(955,'jogo','UPDATE',73,'Antes: Call of Duty: Black Ops / 2010 / console 6 | Depois: Call of Duty: Black Ops / 2010 / console 6','root@localhost','2026-12-03 19:46:39'),
(956,'jogo','UPDATE',74,'Antes: Call of Duty: Modern Warfare 2 / 2009 / console 6 | Depois: Call of Duty: Modern Warfare 2 / 2009 / console 6','root@localhost','2026-12-03 19:46:39'),
(957,'jogo','UPDATE',75,'Antes: Sports Champions 2 / 2012 / console 6 | Depois: Sports Champions 2 / 2012 / console 6','root@localhost','2026-12-03 19:46:39'),
(958,'jogo','UPDATE',76,'Antes: Mortal Kombat vs. DC Universe / 2008 / console 6 | Depois: Mortal Kombat vs. DC Universe / 2008 / console 6','root@localhost','2026-12-03 19:46:39'),
(959,'jogo','UPDATE',77,'Antes: FIFA 12 / 2011 / console 6 | Depois: FIFA 12 / 2011 / console 6','root@localhost','2026-12-03 19:46:39'),
(960,'jogo','UPDATE',78,'Antes: FIFA 14 / 2013 / console 6 | Depois: FIFA 14 / 2013 / console 6','root@localhost','2026-12-03 19:46:39'),
(961,'jogo','UPDATE',79,'Antes: FIFA 15 / 2014 / console 6 | Depois: FIFA 15 / 2014 / console 6','root@localhost','2026-12-03 19:46:39'),
(962,'jogo','UPDATE',111,'Antes: club penguin / 2009 / console 12 | Depois: club penguin / 2009 / console 12','root@localhost','2026-12-03 19:46:39'),
(963,'jogo','UPDATE',111,'Antes: club penguin / 2009 / console 12 | Depois: club penguin / 2009 / console 12','root@localhost','2026-12-03 19:46:39'),
(964,'jogo','UPDATE',79,'Antes: FIFA 15 / 2014 / console 6 | Depois: FIFA 15 / 2014 / console 6','root@localhost','2026-12-03 19:46:39'),
(965,'jogo','UPDATE',78,'Antes: FIFA 14 / 2013 / console 6 | Depois: FIFA 14 / 2013 / console 6','root@localhost','2026-12-03 19:46:39'),
(966,'jogo','UPDATE',77,'Antes: FIFA 12 / 2011 / console 6 | Depois: FIFA 12 / 2011 / console 6','root@localhost','2026-12-03 19:46:39'),
(967,'jogo','UPDATE',76,'Antes: Mortal Kombat vs. DC Universe / 2008 / console 6 | Depois: Mortal Kombat vs. DC Universe / 2008 / console 6','root@localhost','2026-12-03 19:46:39'),
(968,'jogo','UPDATE',75,'Antes: Sports Champions 2 / 2012 / console 6 | Depois: Sports Champions 2 / 2012 / console 6','root@localhost','2026-12-03 19:46:39'),
(969,'jogo','UPDATE',74,'Antes: Call of Duty: Modern Warfare 2 / 2009 / console 6 | Depois: Call of Duty: Modern Warfare 2 / 2009 / console 6','root@localhost','2026-12-03 19:46:39'),
(970,'jogo','UPDATE',73,'Antes: Call of Duty: Black Ops / 2010 / console 6 | Depois: Call of Duty: Black Ops / 2010 / console 6','root@localhost','2026-12-03 19:46:39'),
(971,'jogo','UPDATE',72,'Antes: Thief / 2014 / console 6 | Depois: Thief / 2014 / console 6','root@localhost','2026-12-03 19:46:39'),
(972,'jogo','UPDATE',71,'Antes: South Park: The Stick of Truth / 2014 / console 6 | Depois: South Park: The Stick of Truth / 2014 / console 6','root@localhost','2026-12-03 19:46:39'),
(973,'jogo','UPDATE',70,'Antes: LEGO Batman 3: Beyond Gotham / 2014 / console 6 | Depois: LEGO Batman 3: Beyond Gotham / 2014 / console 6','root@localhost','2026-12-03 19:46:39'),
(974,'jogo','UPDATE',69,'Antes: Ninja Gaiden Sigma 2 / 2009 / console 6 | Depois: Ninja Gaiden Sigma 2 / 2009 / console 6','root@localhost','2026-12-03 19:46:39'),
(975,'jogo','UPDATE',68,'Antes: Gran Turismo 5 Prologue / 2007 / console 6 | Depois: Gran Turismo 5 Prologue / 2007 / console 6','root@localhost','2026-12-03 19:46:39'),
(976,'jogo','UPDATE',67,'Antes: Batman: Arkham Asylum Game of the Year Edition / 2010 / console 6 | Depois: Batman: Arkham Asylum Game of the Year Edition / 2010 / console 6','root@localhost','2026-12-03 19:46:39'),
(977,'jogo','UPDATE',66,'Antes: Assassin\'s Creed II / 2009 / console 6 | Depois: Assassin\'s Creed II / 2009 / console 6','root@localhost','2026-12-03 19:46:39'),
(978,'jogo','UPDATE',22,'Antes: Uncharted 2: Among Thieves / 2009 / console 6 | Depois: Uncharted 2: Among Thieves / 2009 / console 6','root@localhost','2026-12-03 19:46:39'),
(979,'jogo','UPDATE',65,'Antes: Gran Turismo 5 / 2010 / console 6 | Depois: Gran Turismo 5 / 2010 / console 6','root@localhost','2026-12-03 19:46:39'),
(980,'jogo','UPDATE',63,'Antes: Gears of War 4 / 2016 / console 11 | Depois: Gears of War 4 / 2016 / console 11','root@localhost','2026-12-03 19:46:39'),
(981,'jogo','UPDATE',62,'Antes: Back 4 Blood / 2021 / console 11 | Depois: Back 4 Blood / 2021 / console 11','root@localhost','2026-12-03 19:46:39'),
(982,'jogo','UPDATE',61,'Antes: Immortals Fenyx Rising / 2020 / console 11 | Depois: Immortals Fenyx Rising / 2020 / console 11','root@localhost','2026-12-03 19:46:39'),
(983,'jogo','UPDATE',60,'Antes: Injustice 2 / 2017 / console 11 | Depois: Injustice 2 / 2017 / console 11','root@localhost','2026-12-03 19:46:39'),
(984,'jogo','UPDATE',59,'Antes: Pro Evolution Soccer 2016 / 2015 / console 11 | Depois: Pro Evolution Soccer 2016 / 2015 / console 11','root@localhost','2026-12-03 19:46:39'),
(985,'jogo','UPDATE',57,'Antes: Assassin\'s Creed Valhalla / 2020 / console 11 | Depois: Assassin\'s Creed Valhalla / 2020 / console 11','root@localhost','2026-12-03 19:46:39'),
(986,'jogo','UPDATE',56,'Antes: LEGO Batman 3: Beyond Gotham / 2014 / console 11 | Depois: LEGO Batman 3: Beyond Gotham / 2014 / console 11','root@localhost','2026-12-03 19:46:39'),
(987,'jogo','UPDATE',50,'Antes: Project Spark / 2014 / console 11 | Depois: Project Spark / 2014 / console 11','root@localhost','2026-12-03 19:46:39');
/*!40000 ALTER TABLE `log_alteracoes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary table structure for view `vw_biblioteca`
--

DROP TABLE IF EXISTS `vw_biblioteca`;
/*!50001 DROP VIEW IF EXISTS `vw_biblioteca`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8mb4;
/*!50001 CREATE VIEW `vw_biblioteca` AS SELECT
 1 AS `id_jogo`,
  1 AS `jogo`,
  1 AS `franquia`,
  1 AS `ano_jogo`,
  1 AS `tipo_caixa`,
  1 AS `descricao`,
  1 AS `retrocompativel`,
  1 AS `imagem_capa`,
  1 AS `imagem_lombada`,
  1 AS `imagem_contracapa`,
  1 AS `altura_jogo_mm`,
  1 AS `espessura_jogo_mm`,
  1 AS `prateleira`,
  1 AS `posicao`,
  1 AS `id_console`,
  1 AS `console`,
  1 AS `ano_console`,
  1 AS `fabricante`,
  1 AS `altura_console_mm`,
  1 AS `largura_console_mm`,
  1 AS `espessura_console_mm`,
  1 AS `qtd_extras`,
  1 AS `desenvolvedoras`,
  1 AS `ids_desenvolvedoras` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `vw_franquias`
--

DROP TABLE IF EXISTS `vw_franquias`;
/*!50001 DROP VIEW IF EXISTS `vw_franquias`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8mb4;
/*!50001 CREATE VIEW `vw_franquias` AS SELECT
 1 AS `franquia`,
  1 AS `qtd_jogos`,
  1 AS `qtd_consoles`,
  1 AS `consoles` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `vw_jogos_estudios_extintos`
--

DROP TABLE IF EXISTS `vw_jogos_estudios_extintos`;
/*!50001 DROP VIEW IF EXISTS `vw_jogos_estudios_extintos`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8mb4;
/*!50001 CREATE VIEW `vw_jogos_estudios_extintos` AS SELECT
 1 AS `jogo`,
  1 AS `console`,
  1 AS `desenvolvedora`,
  1 AS `ano` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `vw_jogos_por_console`
--

DROP TABLE IF EXISTS `vw_jogos_por_console`;
/*!50001 DROP VIEW IF EXISTS `vw_jogos_por_console`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8mb4;
/*!50001 CREATE VIEW `vw_jogos_por_console` AS SELECT
 1 AS `id_console`,
  1 AS `console`,
  1 AS `fabricante`,
  1 AS `qtd_jogos`,
  1 AS `jogo_mais_antigo`,
  1 AS `jogo_mais_novo` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `vw_ranking_desenvolvedoras`
--

DROP TABLE IF EXISTS `vw_ranking_desenvolvedoras`;
/*!50001 DROP VIEW IF EXISTS `vw_ranking_desenvolvedoras`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8mb4;
/*!50001 CREATE VIEW `vw_ranking_desenvolvedoras` AS SELECT
 1 AS `id_desenvolvedora`,
  1 AS `nome`,
  1 AS `ainda_existe`,
  1 AS `qtd_jogos` */;
SET character_set_client = @saved_cs_client;

--
-- Dumping events for database 'banco_jogos'
--

--
-- Dumping routines for database 'banco_jogos'
--
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP FUNCTION IF EXISTS `fn_total_jogos_desenvolvedora` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `fn_total_jogos_desenvolvedora`(p_id_desenvolvedora INT) RETURNS int(11)
    READS SQL DATA
BEGIN
    DECLARE v_total INT;
    SELECT COUNT(*) INTO v_total
      FROM jogo_desenvolvedora
     WHERE id_desenvolvedora = p_id_desenvolvedora;
    RETURN v_total;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_adicionar_extra` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_adicionar_extra`(
    IN  p_id_jogo  INT,
    IN  p_imagem   VARCHAR(255),
    IN  p_tipo     VARCHAR(20),
    IN  p_legenda  VARCHAR(120),
    OUT p_id_extra INT
)
BEGIN
    IF NOT EXISTS (SELECT 1 FROM jogo WHERE id_jogo = p_id_jogo) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Jogo não encontrado.';
    END IF;
    INSERT INTO jogo_extra (id_jogo, imagem, tipo, legenda, ordem)
    VALUES (p_id_jogo, p_imagem, IFNULL(p_tipo, 'Outro'), NULLIF(TRIM(p_legenda), ''),
            (SELECT IFNULL(MAX(e.ordem), 0) + 1 FROM jogo_extra e WHERE e.id_jogo = p_id_jogo));
    SET p_id_extra = LAST_INSERT_ID();
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_atualizar_jogo` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_atualizar_jogo`(
    IN p_id_jogo         INT,
    IN p_nome            VARCHAR(120),
    IN p_franquia        VARCHAR(80),
    IN p_ano             SMALLINT,
    IN p_tipo_caixa      VARCHAR(20),
    IN p_descricao       TEXT,
    IN p_retrocompativel BOOLEAN,
    IN p_id_console      INT,
    IN p_desenvolvedoras VARCHAR(255)
)
BEGIN
    DECLARE v_lista VARCHAR(255);
    DECLARE v_id    VARCHAR(10);

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    IF NOT EXISTS (SELECT 1 FROM jogo WHERE id_jogo = p_id_jogo) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Jogo não encontrado.';
    END IF;

    START TRANSACTION;

    -- os triggers de UPDATE validam o ano e gravam o log
    UPDATE jogo
       SET nome = p_nome, franquia = p_franquia, ano = p_ano, tipo_caixa = p_tipo_caixa,
           descricao = p_descricao, retrocompativel = p_retrocompativel, id_console = p_id_console
     WHERE id_jogo = p_id_jogo;

    DELETE FROM jogo_desenvolvedora WHERE id_jogo = p_id_jogo;

    SET v_lista = REPLACE(IFNULL(p_desenvolvedoras, ''), ' ', '');
    WHILE v_lista <> '' DO
        SET v_id    = SUBSTRING_INDEX(v_lista, ',', 1);
        SET v_lista = IF(LOCATE(',', v_lista) > 0,
                         SUBSTRING(v_lista, LOCATE(',', v_lista) + 1), '');
        IF v_id <> '' THEN
            INSERT INTO jogo_desenvolvedora (id_jogo, id_desenvolvedora)
            VALUES (p_id_jogo, CAST(v_id AS UNSIGNED));
        END IF;
    END WHILE;

    COMMIT;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_buscar_jogos` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_buscar_jogos`(IN p_termo VARCHAR(80))
BEGIN
    SELECT id_jogo, jogo, console, ano_jogo, franquia, desenvolvedoras
      FROM vw_biblioteca
     WHERE jogo            LIKE CONCAT('%', p_termo, '%')
        OR franquia        LIKE CONCAT('%', p_termo, '%')
        OR desenvolvedoras LIKE CONCAT('%', p_termo, '%')
     ORDER BY jogo;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_cadastrar_jogo` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_cadastrar_jogo`(
    IN  p_nome            VARCHAR(120),
    IN  p_franquia        VARCHAR(80),
    IN  p_ano             SMALLINT,
    IN  p_tipo_caixa      VARCHAR(20),
    IN  p_descricao       TEXT,
    IN  p_retrocompativel BOOLEAN,
    IN  p_id_console      INT,
    IN  p_desenvolvedoras VARCHAR(255),
    OUT p_id_jogo         INT
)
BEGIN
    DECLARE v_lista VARCHAR(255);
    DECLARE v_id    VARCHAR(10);

    -- Se qualquer coisa der erro (inclusive SIGNAL dos triggers), desfaz tudo
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    IF NOT EXISTS (SELECT 1 FROM console WHERE id_console = p_id_console) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Console informado não existe.';
    END IF;

    START TRANSACTION;

    INSERT INTO jogo (nome, franquia, ano, tipo_caixa, descricao, retrocompativel, id_console)
    VALUES (p_nome, p_franquia, p_ano, p_tipo_caixa, p_descricao, p_retrocompativel, p_id_console);

    SET p_id_jogo = LAST_INSERT_ID();

    -- Percorre a lista "2,6,10" e cria um vínculo para cada ID
    SET v_lista = REPLACE(IFNULL(p_desenvolvedoras, ''), ' ', '');
    WHILE v_lista <> '' DO
        SET v_id    = SUBSTRING_INDEX(v_lista, ',', 1);
        SET v_lista = IF(LOCATE(',', v_lista) > 0,
                         SUBSTRING(v_lista, LOCATE(',', v_lista) + 1), '');
        IF v_id <> '' THEN
            INSERT INTO jogo_desenvolvedora (id_jogo, id_desenvolvedora)
            VALUES (p_id_jogo, CAST(v_id AS UNSIGNED));
        END IF;
    END WHILE;

    COMMIT;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_definir_imagens` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_definir_imagens`(
    IN p_id_jogo           INT,
    IN p_imagem_capa       VARCHAR(255),
    IN p_imagem_lombada    VARCHAR(255),
    IN p_imagem_contracapa VARCHAR(255)
)
BEGIN
    IF NOT EXISTS (SELECT 1 FROM jogo WHERE id_jogo = p_id_jogo) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Jogo não encontrado.';
    END IF;

    UPDATE jogo
       SET imagem_capa       = IF(p_imagem_capa       IS NULL, imagem_capa,       NULLIF(TRIM(p_imagem_capa), '')),
           imagem_lombada    = IF(p_imagem_lombada    IS NULL, imagem_lombada,    NULLIF(TRIM(p_imagem_lombada), '')),
           imagem_contracapa = IF(p_imagem_contracapa IS NULL, imagem_contracapa, NULLIF(TRIM(p_imagem_contracapa), ''))
     WHERE id_jogo = p_id_jogo;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_definir_medidas` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_definir_medidas`(
    IN p_id_jogo      INT,
    IN p_altura_mm    DECIMAL(5,1),
    IN p_espessura_mm DECIMAL(4,1)
)
BEGIN
    IF NOT EXISTS (SELECT 1 FROM jogo WHERE id_jogo = p_id_jogo) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Jogo não encontrado.';
    END IF;
    UPDATE jogo SET altura_mm = p_altura_mm, espessura_mm = p_espessura_mm
     WHERE id_jogo = p_id_jogo;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_definir_medidas_console` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_definir_medidas_console`(
    IN p_id_console   INT,
    IN p_altura_mm    DECIMAL(5,1),
    IN p_largura_mm   DECIMAL(5,1),
    IN p_espessura_mm DECIMAL(4,1)
)
BEGIN
    IF NOT EXISTS (SELECT 1 FROM console WHERE id_console = p_id_console) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Console não encontrado.';
    END IF;
    UPDATE console
       SET altura_mm = p_altura_mm, largura_mm = p_largura_mm, espessura_mm = p_espessura_mm
     WHERE id_console = p_id_console;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_definir_posicao` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_definir_posicao`(
    IN p_id_jogo    INT,
    IN p_prateleira TINYINT,
    IN p_posicao    SMALLINT
)
BEGIN
    DECLARE v_prat_antiga TINYINT;
    DECLARE v_pos_antiga  SMALLINT;
    DECLARE v_pos         SMALLINT;

    IF NOT EXISTS (SELECT 1 FROM jogo WHERE id_jogo = p_id_jogo) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Jogo não encontrado.';
    END IF;

    SELECT prateleira, posicao INTO v_prat_antiga, v_pos_antiga FROM jogo WHERE id_jogo = p_id_jogo;

    -- fecha o espaço onde ele estava
    IF v_prat_antiga IS NOT NULL AND v_pos_antiga IS NOT NULL THEN
        UPDATE jogo SET posicao = NULL WHERE id_jogo = p_id_jogo;
        UPDATE jogo SET posicao = posicao - 1
         WHERE prateleira = v_prat_antiga AND posicao > v_pos_antiga
         ORDER BY posicao;
    END IF;

    IF p_prateleira IS NULL THEN
        UPDATE jogo SET prateleira = NULL, posicao = NULL WHERE id_jogo = p_id_jogo;
    ELSE
        SELECT IFNULL(MAX(posicao), 0) + 1 INTO v_pos FROM jogo
         WHERE prateleira = p_prateleira AND id_jogo <> p_id_jogo;
        IF p_posicao IS NOT NULL AND p_posicao < v_pos THEN
            SET v_pos = GREATEST(p_posicao, 1);
            -- abre espaço: do lugar escolhido em diante, todos andam uma casa
            UPDATE jogo SET posicao = posicao + 1
             WHERE prateleira = p_prateleira AND posicao >= v_pos AND id_jogo <> p_id_jogo
             ORDER BY posicao DESC;
        END IF;
        UPDATE jogo SET prateleira = p_prateleira, posicao = v_pos WHERE id_jogo = p_id_jogo;
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_encerrar_desenvolvedora` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_encerrar_desenvolvedora`(IN p_id_desenvolvedora INT)
BEGIN
    UPDATE desenvolvedora
       SET ainda_existe = FALSE
     WHERE id_desenvolvedora = p_id_desenvolvedora;

    IF ROW_COUNT() = 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Desenvolvedora não encontrada.';
    END IF;

    INSERT INTO log_alteracoes (tabela, acao, id_registro, detalhes, usuario)
    VALUES ('desenvolvedora', 'UPDATE', p_id_desenvolvedora,
            'Marcada como encerrada (ainda_existe = FALSE)', CURRENT_USER());
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_jogos_por_console` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_jogos_por_console`(IN p_console VARCHAR(60))
BEGIN
    SELECT jogo, franquia, ano_jogo, tipo_caixa, desenvolvedoras
      FROM vw_biblioteca
     WHERE console LIKE CONCAT('%', p_console, '%')
     ORDER BY ano_jogo, jogo;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_remover_extra` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_remover_extra`(IN p_id_extra INT)
BEGIN
    DELETE FROM jogo_extra WHERE id_extra = p_id_extra;
    IF ROW_COUNT() = 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Imagem extra não encontrada.';
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_remover_jogo` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_remover_jogo`(IN p_id_jogo INT)
BEGIN
    DECLARE v_prat TINYINT;
    DECLARE v_pos  SMALLINT;
    IF NOT EXISTS (SELECT 1 FROM jogo WHERE id_jogo = p_id_jogo) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Jogo não encontrado.';
    END IF;
    SELECT prateleira, posicao INTO v_prat, v_pos FROM jogo WHERE id_jogo = p_id_jogo;
    DELETE FROM jogo WHERE id_jogo = p_id_jogo;     -- trg_jogo_after_delete grava o log
    -- fecha o espaço que ele deixou na estante
    IF v_prat IS NOT NULL AND v_pos IS NOT NULL THEN
        UPDATE jogo SET posicao = posicao - 1
         WHERE prateleira = v_prat AND posicao > v_pos
         ORDER BY posicao;
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_resumo_colecao` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_resumo_colecao`()
BEGIN
    SELECT
        (SELECT COUNT(*) FROM jogo)                                 AS total_jogos,
        (SELECT COUNT(DISTINCT id_console) FROM jogo)               AS consoles_com_jogos,
        (SELECT COUNT(*) FROM desenvolvedora)                       AS total_desenvolvedoras,
        (SELECT COUNT(DISTINCT franquia) FROM jogo)                 AS total_franquias,
        (SELECT COUNT(*) FROM jogo WHERE retrocompativel = TRUE)    AS jogos_retrocompativeis,
        (SELECT COUNT(*) FROM jogo WHERE imagem_capa IS NULL)       AS jogos_sem_foto_capa,
        (SELECT MIN(ano) FROM jogo)                                 AS jogo_mais_antigo,
        (SELECT MAX(ano) FROM jogo)                                 AS jogo_mais_novo;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_vincular_desenvolvedora` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_vincular_desenvolvedora`(
    IN p_id_jogo           INT,
    IN p_id_desenvolvedora INT
)
BEGIN
    IF NOT EXISTS (SELECT 1 FROM jogo WHERE id_jogo = p_id_jogo) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Jogo não encontrado.';
    END IF;
    IF NOT EXISTS (SELECT 1 FROM desenvolvedora WHERE id_desenvolvedora = p_id_desenvolvedora) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Desenvolvedora não encontrada.';
    END IF;
    IF EXISTS (SELECT 1 FROM jogo_desenvolvedora
               WHERE id_jogo = p_id_jogo AND id_desenvolvedora = p_id_desenvolvedora) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Esse vínculo já existe.';
    END IF;

    INSERT INTO jogo_desenvolvedora (id_jogo, id_desenvolvedora)
    VALUES (p_id_jogo, p_id_desenvolvedora);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Current Database: `banco_jogos`
--

USE `banco_jogos`;

--
-- Final view structure for view `vw_biblioteca`
--

/*!50001 DROP VIEW IF EXISTS `vw_biblioteca`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_unicode_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_biblioteca` AS select `j`.`id_jogo` AS `id_jogo`,`j`.`nome` AS `jogo`,`j`.`franquia` AS `franquia`,`j`.`ano` AS `ano_jogo`,`j`.`tipo_caixa` AS `tipo_caixa`,`j`.`descricao` AS `descricao`,`j`.`retrocompativel` AS `retrocompativel`,`j`.`imagem_capa` AS `imagem_capa`,`j`.`imagem_lombada` AS `imagem_lombada`,`j`.`imagem_contracapa` AS `imagem_contracapa`,`j`.`altura_mm` AS `altura_jogo_mm`,`j`.`espessura_mm` AS `espessura_jogo_mm`,`j`.`prateleira` AS `prateleira`,`j`.`posicao` AS `posicao`,`c`.`id_console` AS `id_console`,`c`.`nome` AS `console`,`c`.`ano` AS `ano_console`,`c`.`fabricante` AS `fabricante`,`c`.`altura_mm` AS `altura_console_mm`,`c`.`largura_mm` AS `largura_console_mm`,`c`.`espessura_mm` AS `espessura_console_mm`,(select count(0) from `jogo_extra` `e` where `e`.`id_jogo` = `j`.`id_jogo`) AS `qtd_extras`,group_concat(`d`.`nome` order by `d`.`nome` ASC separator ' / ') AS `desenvolvedoras`,group_concat(`d`.`id_desenvolvedora` order by `d`.`nome` ASC separator ',') AS `ids_desenvolvedoras` from (((`jogo` `j` join `console` `c` on(`c`.`id_console` = `j`.`id_console`)) left join `jogo_desenvolvedora` `jd` on(`jd`.`id_jogo` = `j`.`id_jogo`)) left join `desenvolvedora` `d` on(`d`.`id_desenvolvedora` = `jd`.`id_desenvolvedora`)) group by `j`.`id_jogo`,`j`.`nome`,`j`.`franquia`,`j`.`ano`,`j`.`tipo_caixa`,`j`.`descricao`,`j`.`retrocompativel`,`j`.`imagem_capa`,`j`.`imagem_lombada`,`j`.`imagem_contracapa`,`j`.`altura_mm`,`j`.`espessura_mm`,`j`.`prateleira`,`j`.`posicao`,`c`.`id_console`,`c`.`nome`,`c`.`ano`,`c`.`fabricante`,`c`.`altura_mm`,`c`.`largura_mm`,`c`.`espessura_mm` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_franquias`
--

/*!50001 DROP VIEW IF EXISTS `vw_franquias`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_unicode_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_franquias` AS select `j`.`franquia` AS `franquia`,count(0) AS `qtd_jogos`,count(distinct `j`.`id_console`) AS `qtd_consoles`,group_concat(distinct `c`.`nome` order by `c`.`ano` ASC separator ', ') AS `consoles` from (`jogo` `j` join `console` `c` on(`c`.`id_console` = `j`.`id_console`)) where `j`.`franquia` is not null group by `j`.`franquia` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_jogos_estudios_extintos`
--

/*!50001 DROP VIEW IF EXISTS `vw_jogos_estudios_extintos`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_unicode_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_jogos_estudios_extintos` AS select `j`.`nome` AS `jogo`,`c`.`nome` AS `console`,`d`.`nome` AS `desenvolvedora`,`j`.`ano` AS `ano` from (((`jogo` `j` join `console` `c` on(`c`.`id_console` = `j`.`id_console`)) join `jogo_desenvolvedora` `jd` on(`jd`.`id_jogo` = `j`.`id_jogo`)) join `desenvolvedora` `d` on(`d`.`id_desenvolvedora` = `jd`.`id_desenvolvedora`)) where `d`.`ainda_existe` = 0 */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_jogos_por_console`
--

/*!50001 DROP VIEW IF EXISTS `vw_jogos_por_console`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_unicode_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_jogos_por_console` AS select `c`.`id_console` AS `id_console`,`c`.`nome` AS `console`,`c`.`fabricante` AS `fabricante`,count(`j`.`id_jogo`) AS `qtd_jogos`,min(`j`.`ano`) AS `jogo_mais_antigo`,max(`j`.`ano`) AS `jogo_mais_novo` from (`console` `c` left join `jogo` `j` on(`j`.`id_console` = `c`.`id_console`)) group by `c`.`id_console`,`c`.`nome`,`c`.`fabricante` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_ranking_desenvolvedoras`
--

/*!50001 DROP VIEW IF EXISTS `vw_ranking_desenvolvedoras`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_unicode_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_ranking_desenvolvedoras` AS select `d`.`id_desenvolvedora` AS `id_desenvolvedora`,`d`.`nome` AS `nome`,`d`.`ainda_existe` AS `ainda_existe`,count(`jd`.`id_jogo`) AS `qtd_jogos` from (`desenvolvedora` `d` left join `jogo_desenvolvedora` `jd` on(`jd`.`id_desenvolvedora` = `d`.`id_desenvolvedora`)) group by `d`.`id_desenvolvedora`,`d`.`nome`,`d`.`ainda_existe` */;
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

-- Dump completed
