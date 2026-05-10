
/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
SET @MYSQLDUMP_TEMP_LOG_BIN = @@SESSION.SQL_LOG_BIN;
SET @@SESSION.SQL_LOG_BIN= 0;
SET @@GLOBAL.GTID_PURGED=/*!80000 '+'*/ '797df16e-a2b9-11f0-8569-0b3d119de294:1-463976';
DROP TABLE IF EXISTS `adresni_mista`;
/*!50001 DROP VIEW IF EXISTS `adresni_mista`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `adresni_mista` AS SELECT 
 1 AS `adresni_misto`,
 1 AS `x`,
 1 AS `y`,
 1 AS `kod_obce`,
 1 AS `kod_casti`,
 1 AS `kod_ulice`*/;
SET character_set_client = @saved_cs_client;
DROP TABLE IF EXISTS `ar_internal_metadata`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ar_internal_metadata` (
  `key` varchar(255) NOT NULL,
  `value` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `data_barlogy`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `data_barlogy` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `tabulka` varchar(30) DEFAULT NULL,
  `jmeno` varchar(120) DEFAULT NULL,
  `rc` varchar(20) DEFAULT NULL,
  `adresa` varchar(200) DEFAULT NULL,
  `smlouva` varchar(20) DEFAULT NULL,
  `agenda` varchar(50) DEFAULT NULL,
  `stav_nakup` decimal(10,2) NOT NULL DEFAULT '0.00',
  `stav` decimal(10,2) NOT NULL DEFAULT '0.00',
  `penale` decimal(10,2) NOT NULL DEFAULT '0.00',
  `dosplatnosti` decimal(10,2) NOT NULL DEFAULT '0.00',
  `posplatnosti30` decimal(10,2) NOT NULL DEFAULT '0.00',
  `datum` date DEFAULT NULL,
  `rok` int NOT NULL DEFAULT '0',
  `splatnost` date DEFAULT NULL,
  `cexe` decimal(10,2) NOT NULL DEFAULT '0.00',
  `cins` decimal(10,2) NOT NULL DEFAULT '0.00',
  `vymozeno` decimal(10,2) NOT NULL DEFAULT '0.00',
  `zustatek` decimal(10,2) NOT NULL DEFAULT '0.00',
  `jistina` decimal(10,2) NOT NULL DEFAULT '0.00',
  `juu` decimal(10,2) NOT NULL DEFAULT '0.00',
  `juup` decimal(10,2) NOT NULL DEFAULT '0.00',
  `uhrazeno` decimal(10,2) NOT NULL DEFAULT '0.00',
  `spis_znacka` varchar(40) DEFAULT NULL,
  `datum_zahajeni_exe` date DEFAULT NULL,
  `datum_zahajeni_ins` date DEFAULT NULL,
  `datum_ukonceni_exe` date DEFAULT NULL,
  `datum_ukonceni_ins` date DEFAULT NULL,
  `datum_ins_navrh` date DEFAULT NULL,
  `datum_ins_upadek` date DEFAULT NULL,
  `datum_ins_oddluzeni` date DEFAULT NULL,
  `ins_zustatek_oddluz` decimal(10,2) NOT NULL DEFAULT '0.00',
  `ins_prihlaseno` decimal(10,2) NOT NULL DEFAULT '0.00',
  `ins_exe_popreno` decimal(10,2) NOT NULL DEFAULT '0.00',
  `ins_exe_uznano` decimal(10,2) NOT NULL DEFAULT '0.00',
  `ins_exe_uhrady_odpovoleni` decimal(10,2) NOT NULL DEFAULT '0.00',
  `datum_posl_uhr` date DEFAULT NULL,
  `dnu_pospl` int NOT NULL DEFAULT '0',
  `isir_loaded` tinyint(1) NOT NULL DEFAULT '0',
  `castka_posl_uhr` decimal(10,2) NOT NULL DEFAULT '0.00',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=61437 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `data_barlogy_03`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `data_barlogy_03` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `tabulka` varchar(30) DEFAULT NULL,
  `jmeno` varchar(120) DEFAULT NULL,
  `rc` varchar(20) DEFAULT NULL,
  `adresa` varchar(200) DEFAULT NULL,
  `smlouva` varchar(20) DEFAULT NULL,
  `agenda` varchar(50) DEFAULT NULL,
  `stav_nakup` decimal(10,2) NOT NULL DEFAULT '0.00',
  `stav` decimal(10,2) NOT NULL DEFAULT '0.00',
  `penale` decimal(10,2) NOT NULL DEFAULT '0.00',
  `dosplatnosti` decimal(10,2) NOT NULL DEFAULT '0.00',
  `posplatnosti30` decimal(10,2) NOT NULL DEFAULT '0.00',
  `datum` date DEFAULT NULL,
  `rok` int NOT NULL DEFAULT '0',
  `splatnost` date DEFAULT NULL,
  `cexe` decimal(10,2) NOT NULL DEFAULT '0.00',
  `cins` decimal(10,2) NOT NULL DEFAULT '0.00',
  `vymozeno` decimal(10,2) NOT NULL DEFAULT '0.00',
  `zustatek` decimal(10,2) NOT NULL DEFAULT '0.00',
  `jistina` decimal(10,2) NOT NULL DEFAULT '0.00',
  `juu` decimal(10,2) NOT NULL DEFAULT '0.00',
  `juup` decimal(10,2) NOT NULL DEFAULT '0.00',
  `uhrazeno` decimal(10,2) NOT NULL DEFAULT '0.00',
  `spis_znacka` varchar(40) DEFAULT NULL,
  `datum_zahajeni_exe` date DEFAULT NULL,
  `datum_zahajeni_ins` date DEFAULT NULL,
  `datum_ukonceni_exe` date DEFAULT NULL,
  `datum_ukonceni_ins` date DEFAULT NULL,
  `datum_ins_navrh` date DEFAULT NULL,
  `datum_ins_upadek` date DEFAULT NULL,
  `datum_ins_oddluzeni` date DEFAULT NULL,
  `ins_zustatek_oddluz` decimal(10,2) NOT NULL DEFAULT '0.00',
  `ins_prihlaseno` decimal(10,2) NOT NULL DEFAULT '0.00',
  `ins_exe_popreno` decimal(10,2) NOT NULL DEFAULT '0.00',
  `ins_exe_uznano` decimal(10,2) NOT NULL DEFAULT '0.00',
  `ins_exe_uhrady_odpovoleni` decimal(10,2) NOT NULL DEFAULT '0.00',
  `datum_posl_uhr` date DEFAULT NULL,
  `dnu_pospl` int NOT NULL DEFAULT '0',
  `isir_loaded` tinyint(1) NOT NULL DEFAULT '0',
  `castka_posl_uhr` decimal(10,2) NOT NULL DEFAULT '0.00',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=58283 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `data_exe2`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `data_exe2` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `cislo_smlouvy` varchar(16) DEFAULT NULL,
  `prijmeni` varchar(60) DEFAULT NULL,
  `jmeno` varchar(60) DEFAULT NULL,
  `rc` varchar(20) DEFAULT NULL,
  `prijmeni2` varchar(60) DEFAULT NULL,
  `jmeno2` varchar(60) DEFAULT NULL,
  `rc2` varchar(20) DEFAULT NULL,
  `datum` date DEFAULT NULL,
  `zustatek` decimal(10,2) DEFAULT NULL,
  `firma` varchar(30) DEFAULT NULL,
  `agenda` varchar(60) DEFAULT NULL,
  `spis_rn` varchar(15) DEFAULT NULL,
  `spis_exe` varchar(15) DEFAULT NULL,
  `posl_uhr` date DEFAULT NULL,
  `dnu_posl_uhr` int DEFAULT NULL,
  `uhrady_2018_01` decimal(10,2) DEFAULT NULL,
  `uhrady_2018_02` decimal(10,2) DEFAULT NULL,
  `uhrady_2018_03` decimal(10,2) DEFAULT NULL,
  `uhrady_2018_04` decimal(10,2) DEFAULT NULL,
  `uhrady_2018_05` decimal(10,2) DEFAULT NULL,
  `uhrady_2018_06` decimal(10,2) DEFAULT NULL,
  `uhrady_2018_07` decimal(10,2) DEFAULT NULL,
  `uhrady_2018_08` decimal(10,2) DEFAULT NULL,
  `uhrady_2018_09` decimal(10,2) DEFAULT NULL,
  `uhrady_2018_10` decimal(10,2) DEFAULT NULL,
  `uhrady_2018_11` decimal(10,2) DEFAULT NULL,
  `uhrady_2018_12` decimal(10,2) DEFAULT NULL,
  `uhrady_2019_01` decimal(10,2) DEFAULT NULL,
  `uhrady_2019_02` decimal(10,2) DEFAULT NULL,
  `uhrady_2019_03` decimal(10,2) DEFAULT NULL,
  `uhrady_2019_04` decimal(10,2) DEFAULT NULL,
  `uhrady_2019_05` decimal(10,2) DEFAULT NULL,
  `uhrady_2018_01_npz` decimal(10,2) DEFAULT NULL,
  `uhrady_2018_02_npz` decimal(10,2) DEFAULT NULL,
  `uhrady_2018_03_npz` decimal(10,2) DEFAULT NULL,
  `uhrady_2018_04_npz` decimal(10,2) DEFAULT NULL,
  `uhrady_2018_05_npz` decimal(10,2) DEFAULT NULL,
  `uhrady_2018_06_npz` decimal(10,2) DEFAULT NULL,
  `uhrady_2018_07_npz` decimal(10,2) DEFAULT NULL,
  `uhrady_2018_08_npz` decimal(10,2) DEFAULT NULL,
  `uhrady_2018_09_npz` decimal(10,2) DEFAULT NULL,
  `uhrady_2018_10_npz` decimal(10,2) DEFAULT NULL,
  `uhrady_2018_11_npz` decimal(10,2) DEFAULT NULL,
  `uhrady_2018_12_npz` decimal(10,2) DEFAULT NULL,
  `uhrady_2019_01_npz` decimal(10,2) DEFAULT NULL,
  `uhrady_2019_02_npz` decimal(10,2) DEFAULT NULL,
  `uhrady_2019_03_npz` decimal(10,2) DEFAULT NULL,
  `uhrady_2019_04_npz` decimal(10,2) DEFAULT NULL,
  `uhrady_2019_05_npz` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=32768 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `data_exe_jet`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `data_exe_jet` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `rc` varchar(16) DEFAULT NULL,
  `smlouva` varchar(16) DEFAULT NULL,
  `prijmeni` varchar(60) DEFAULT NULL,
  `jmeno` varchar(60) DEFAULT NULL,
  `ulice` varchar(60) DEFAULT NULL,
  `cislo` varchar(10) DEFAULT NULL,
  `psc` varchar(10) DEFAULT NULL,
  `mesto` varchar(60) DEFAULT NULL,
  `kulice` varchar(60) DEFAULT NULL,
  `kcislo` varchar(10) DEFAULT NULL,
  `kpsc` varchar(10) DEFAULT NULL,
  `kmesto` varchar(60) DEFAULT NULL,
  `tel` varchar(30) DEFAULT NULL,
  `email` varchar(60) DEFAULT NULL,
  `datum` date DEFAULT NULL,
  `datumsplatnosti` date DEFAULT NULL,
  `jistina` decimal(10,2) NOT NULL DEFAULT '0.00',
  `prislusenstvi` decimal(10,2) NOT NULL DEFAULT '0.00',
  `typrozhodnuti` varchar(30) DEFAULT NULL,
  `datumpravnimoci` date DEFAULT NULL,
  `zustatek_pravnimoc` decimal(10,2) NOT NULL DEFAULT '0.00',
  `datumexe` date DEFAULT NULL,
  `exeznacka` varchar(16) DEFAULT NULL,
  `agenda` varchar(40) DEFAULT NULL,
  `veritel` varchar(30) DEFAULT NULL,
  `spis_rn` varchar(16) DEFAULT NULL,
  `spis_exe` varchar(16) DEFAULT NULL,
  `zustatek_celkem` decimal(10,2) NOT NULL DEFAULT '0.00',
  `zustatek_jicin` decimal(10,2) NOT NULL DEFAULT '0.00',
  `zustatek_praha` decimal(10,2) NOT NULL DEFAULT '0.00',
  `zustatek_klatovy` decimal(10,2) NOT NULL DEFAULT '0.00',
  `zustatek_prerov` decimal(10,2) NOT NULL DEFAULT '0.00',
  `zustatek_sumperk` decimal(10,2) NOT NULL DEFAULT '0.00',
  `duplikace` tinyint(1) DEFAULT NULL,
  `uhrady_2019_05` decimal(10,2) NOT NULL DEFAULT '0.00',
  `uhrady_2019_04` decimal(10,2) NOT NULL DEFAULT '0.00',
  `uhrady_2019_03` decimal(10,2) NOT NULL DEFAULT '0.00',
  `uhrady_2019_02` decimal(10,2) NOT NULL DEFAULT '0.00',
  `uhrady_2019_01` decimal(10,2) NOT NULL DEFAULT '0.00',
  `uhrady_2018_12` decimal(10,2) NOT NULL DEFAULT '0.00',
  `uhrady_2018_11` decimal(10,2) NOT NULL DEFAULT '0.00',
  `uhrady_2018_10` decimal(10,2) NOT NULL DEFAULT '0.00',
  `uhrady_2018_09` decimal(10,2) NOT NULL DEFAULT '0.00',
  `uhrady_2018_08` decimal(10,2) NOT NULL DEFAULT '0.00',
  `uhrady_2018_07` decimal(10,2) NOT NULL DEFAULT '0.00',
  `uhrady_2018_06` decimal(10,2) NOT NULL DEFAULT '0.00',
  `uhrady_2018_05` decimal(10,2) NOT NULL DEFAULT '0.00',
  `uhrady_2018_04` decimal(10,2) NOT NULL DEFAULT '0.00',
  `uhrady_2018_03` decimal(10,2) NOT NULL DEFAULT '0.00',
  `uhrady_2018_02` decimal(10,2) NOT NULL DEFAULT '0.00',
  `uhrady_2018_01` decimal(10,2) NOT NULL DEFAULT '0.00',
  `uhrady_2017_12` decimal(10,2) NOT NULL DEFAULT '0.00',
  `uhrady_2017_11` decimal(10,2) NOT NULL DEFAULT '0.00',
  `uhrady_2017_10` decimal(10,2) NOT NULL DEFAULT '0.00',
  `uhrady_2017_09` decimal(10,2) NOT NULL DEFAULT '0.00',
  PRIMARY KEY (`id`),
  KEY `rc` (`rc`),
  KEY `smlouva` (`smlouva`)
) ENGINE=InnoDB AUTO_INCREMENT=16384 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `data_exekuce`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `data_exekuce` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `ex` varchar(20) DEFAULT NULL,
  `spis` varchar(40) DEFAULT NULL,
  `nase_cislo` varchar(40) DEFAULT NULL,
  `opravneny` varchar(250) DEFAULT NULL,
  `povinny` varchar(250) DEFAULT NULL,
  `exe` varchar(80) DEFAULT NULL,
  `rc` varchar(40) DEFAULT NULL,
  `rc2` varchar(40) DEFAULT NULL,
  `rc3` varchar(40) DEFAULT NULL,
  `nas_opravneny` varchar(40) DEFAULT NULL,
  `nase_exe` tinyint(1) NOT NULL DEFAULT '1',
  `nase_rc` varchar(40) DEFAULT NULL,
  `nase_smlouva` varchar(80) DEFAULT NULL,
  `nase_datum_smlouvy` date DEFAULT NULL,
  `povinny_jmeno` varchar(150) DEFAULT NULL,
  `povinny_prijmeni` varchar(150) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `ex` (`ex`),
  KEY `rc` (`rc`),
  KEY `nas_opravneny` (`nas_opravneny`),
  KEY `povinny_jmeno` (`povinny_jmeno`),
  KEY `povinny_prijmeni` (`povinny_prijmeni`)
) ENGINE=InnoDB AUTO_INCREMENT=82429 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `insolvence`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `insolvence` (
  `id` int NOT NULL AUTO_INCREMENT,
  `spisova_znacka` varchar(50) NOT NULL,
  `rodne_cislo` varchar(10) DEFAULT NULL,
  `datum_narozeni` date DEFAULT NULL,
  `jmeno` varchar(40) DEFAULT NULL,
  `prijmeni` varchar(255) DEFAULT NULL,
  `obec` varchar(255) DEFAULT NULL,
  `ulice` varchar(255) DEFAULT NULL,
  `cislo` varchar(10) DEFAULT NULL,
  `psc` int DEFAULT NULL,
  `cas_zapisu` datetime DEFAULT NULL,
  `nas_klient` int NOT NULL DEFAULT '0',
  `cas_prvni_detekce` datetime NOT NULL,
  `cas_posledni_detekce` datetime DEFAULT NULL,
  `ico` int(8) unsigned zerofill NOT NULL DEFAULT '00000000',
  `id_osoby` varchar(255) DEFAULT NULL,
  `test_nas_klient` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `rodne_cislo` (`rodne_cislo`),
  KEY `nas_klient` (`nas_klient`),
  KEY `ico` (`ico`),
  KEY `prijmeni` (`prijmeni`),
  KEY `jmeno` (`jmeno`),
  KEY `index_overovani.insolvence_on_spisova_znacka` (`spisova_znacka`),
  KEY `index_overovani.insolvence_on_id_osoby` (`id_osoby`)
) ENGINE=InnoDB AUTO_INCREMENT=345454 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `nastaveni`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `nastaveni` (
  `id` int NOT NULL AUTO_INCREMENT,
  `key` varchar(255) NOT NULL,
  `value` text NOT NULL,
  `active` tinyint(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`id`),
  KEY `index_nastaveni_on_key` (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `rn_adresni_misto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rn_adresni_misto` (
  `kod` int NOT NULL DEFAULT '0',
  `nespravny` tinyint(1) DEFAULT NULL,
  `adrp_psc` int DEFAULT NULL,
  `ulice_kod` int DEFAULT NULL,
  `stavobj_kod` int DEFAULT NULL,
  `cislo_domovni` int DEFAULT NULL,
  `cislo_orientacni_hodnota` int DEFAULT NULL,
  `cislo_orientacni_pismeno` varchar(1) DEFAULT NULL,
  `id_trans_ruian` bigint DEFAULT NULL,
  `plati_od` date DEFAULT NULL,
  `zmena_grafiky` tinyint(1) DEFAULT NULL,
  `nz_id_globalni` bigint DEFAULT NULL,
  `definicni_bod_x` int DEFAULT NULL,
  `definicni_bod_y` int DEFAULT NULL,
  `vo_kod` int DEFAULT NULL,
  PRIMARY KEY (`kod`),
  KEY `adrp_psc` (`adrp_psc`),
  KEY `stavobj_kod` (`stavobj_kod`),
  KEY `ulice_kod` (`ulice_kod`),
  KEY `nz_id_globalni` (`nz_id_globalni`),
  KEY `id_trans_ruian` (`id_trans_ruian`),
  KEY `cislo_domovni` (`cislo_domovni`),
  KEY `cislo_orientacni_hodnota` (`cislo_orientacni_hodnota`),
  KEY `cislo_orientacni_pismeno` (`cislo_orientacni_pismeno`),
  KEY `plati_od` (`plati_od`),
  KEY `vo_kod` (`vo_kod`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `rn_bonit_dily_parcel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rn_bonit_dily_parcel` (
  `parcela_id` bigint NOT NULL DEFAULT '0',
  `bpej_kod` int NOT NULL DEFAULT '0',
  `vymera` int DEFAULT NULL,
  `id_trans_ruian` bigint DEFAULT NULL,
  `rizeni_id` bigint DEFAULT NULL,
  PRIMARY KEY (`parcela_id`,`bpej_kod`),
  KEY `id_trans_ruian` (`id_trans_ruian`),
  KEY `bpej_kod` (`bpej_kod`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `rn_cast_obce`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rn_cast_obce` (
  `kod` int NOT NULL DEFAULT '0',
  `nazev` varchar(48) DEFAULT NULL,
  `nespravny` tinyint(1) DEFAULT NULL,
  `obec_kod` int DEFAULT NULL,
  `mluv_char_pad_2` varchar(48) DEFAULT NULL,
  `mluv_char_pad_3` varchar(48) DEFAULT NULL,
  `mluv_char_pad_4` varchar(48) DEFAULT NULL,
  `mluv_char_pad_5` varchar(48) DEFAULT NULL,
  `mluv_char_pad_6` varchar(48) DEFAULT NULL,
  `mluv_char_pad_7` varchar(48) DEFAULT NULL,
  `id_trans_ruian` bigint DEFAULT NULL,
  `zmena_grafiky` tinyint(1) DEFAULT NULL,
  `plati_od` date DEFAULT NULL,
  `nz_id_globalni` bigint DEFAULT NULL,
  `definicni_bod_x` int DEFAULT NULL,
  `definicni_bod_y` int DEFAULT NULL,
  `datum_vzniku` date DEFAULT NULL,
  PRIMARY KEY (`kod`),
  KEY `obec_kod` (`obec_kod`),
  KEY `nz_id_globalni` (`nz_id_globalni`),
  KEY `id_trans_ruian` (`id_trans_ruian`),
  KEY `nazev` (`nazev`),
  KEY `plati_od` (`plati_od`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `rn_detailni_tea`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rn_detailni_tea` (
  `kod` int NOT NULL DEFAULT '0',
  `stavobj_kod` int DEFAULT NULL,
  `nespravny` tinyint(1) DEFAULT NULL,
  `pocet_bytu` int DEFAULT NULL,
  `pocet_podlazi` int DEFAULT NULL,
  `druh_konstrukce_kod` int DEFAULT NULL,
  `pripoj_kanal_sit_kod` int DEFAULT NULL,
  `pripoj_plyn_kod` int DEFAULT NULL,
  `pripoj_vodovod_kod` int DEFAULT NULL,
  `pripoj_el_energie` tinyint(1) DEFAULT NULL,
  `zpusob_vytapeni_kod` int DEFAULT NULL,
  `id_trans_ruian` bigint DEFAULT NULL,
  `plati_od` date DEFAULT NULL,
  `nz_id_globalni` bigint DEFAULT NULL,
  PRIMARY KEY (`kod`),
  KEY `druh_konstrukce_kod` (`druh_konstrukce_kod`),
  KEY `pripoj_kanal_sit_kod` (`pripoj_kanal_sit_kod`),
  KEY `pripoj_plyn_kod` (`pripoj_plyn_kod`),
  KEY `pripoj_vodovod_kod` (`pripoj_vodovod_kod`),
  KEY `stavobj_kod` (`stavobj_kod`),
  KEY `zpusob_vytapeni_kod` (`zpusob_vytapeni_kod`),
  KEY `nz_id_globalni` (`nz_id_globalni`),
  KEY `id_trans_ruian` (`id_trans_ruian`),
  KEY `plati_od` (`plati_od`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `rn_detailni_tea_ad`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rn_detailni_tea_ad` (
  `dettean_kod` int NOT NULL DEFAULT '0',
  `adr_misto_kod` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`dettean_kod`,`adr_misto_kod`),
  KEY `dettean_kod` (`dettean_kod`),
  KEY `adr_misto_kod` (`adr_misto_kod`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `rn_hlavicka`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rn_hlavicka` (
  `id` int NOT NULL AUTO_INCREMENT,
  `typ_zaznamu` varchar(20) NOT NULL,
  `typ_davky` varchar(20) NOT NULL,
  `typ_souboru` varchar(7) NOT NULL,
  `datum` datetime NOT NULL,
  `transakce_od` int DEFAULT NULL,
  `transakce_do` int DEFAULT NULL,
  `predchozi_soubor` varchar(50) DEFAULT NULL,
  `nynejsi_soubor` varchar(50) DEFAULT NULL,
  `plny_soubor` varchar(50) DEFAULT NULL,
  `verze_vfr` decimal(17,2) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `typ_souboru` (`typ_souboru`),
  KEY `predchozi_soubor` (`predchozi_soubor`),
  KEY `nynejsi_soubor` (`nynejsi_soubor`),
  KEY `datum` (`datum`)
) ENGINE=InnoDB AUTO_INCREMENT=492 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `rn_index_momc_casti_obce`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rn_index_momc_casti_obce` (
  `momc_kod` int NOT NULL DEFAULT '0',
  `cobce_kod` int NOT NULL DEFAULT '0',
  KEY `momc_kod` (`momc_kod`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `rn_katastralni_uzemi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rn_katastralni_uzemi` (
  `kod` int NOT NULL DEFAULT '0',
  `nazev` varchar(48) DEFAULT NULL,
  `nespravny` tinyint(1) DEFAULT NULL,
  `obec_kod` int DEFAULT NULL,
  `ma_dkm` tinyint(1) DEFAULT NULL,
  `mluv_char_pad_2` varchar(48) DEFAULT NULL,
  `mluv_char_pad_3` varchar(48) DEFAULT NULL,
  `mluv_char_pad_4` varchar(48) DEFAULT NULL,
  `mluv_char_pad_5` varchar(48) DEFAULT NULL,
  `mluv_char_pad_6` varchar(48) DEFAULT NULL,
  `mluv_char_pad_7` varchar(48) DEFAULT NULL,
  `rizeni_id` bigint DEFAULT NULL,
  `plati_od` date DEFAULT NULL,
  `nz_id_globalni` bigint DEFAULT NULL,
  `id_trans_ruian` bigint DEFAULT NULL,
  `definicni_bod_x` int DEFAULT NULL,
  `definicni_bod_y` int DEFAULT NULL,
  `datum_vzniku` date DEFAULT NULL,
  PRIMARY KEY (`kod`),
  KEY `obec_kod` (`obec_kod`),
  KEY `nz_id_globalni` (`nz_id_globalni`),
  KEY `id_trans_ruian` (`id_trans_ruian`),
  KEY `plati_od` (`plati_od`),
  KEY `nazev` (`nazev`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `rn_kraj`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rn_kraj` (
  `kod` int NOT NULL DEFAULT '0',
  `nazev` varchar(32) DEFAULT NULL,
  `nespravny` tinyint(1) DEFAULT NULL,
  `stat_kod` int DEFAULT NULL,
  `id_trans_ruian` bigint DEFAULT NULL,
  `plati_od` date DEFAULT NULL,
  `nz_id_globalni` bigint DEFAULT NULL,
  `zmena_grafiky` tinyint(1) DEFAULT NULL,
  `definicni_bod_x` int DEFAULT NULL,
  `definicni_bod_y` int DEFAULT NULL,
  `datum_vzniku` date DEFAULT NULL,
  PRIMARY KEY (`kod`),
  KEY `stat_kod` (`stat_kod`),
  KEY `nz_id_globalni` (`nz_id_globalni`),
  KEY `id_trans_ruian` (`id_trans_ruian`),
  KEY `nazev` (`nazev`),
  KEY `plati_od` (`plati_od`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `rn_momc`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rn_momc` (
  `kod` int NOT NULL DEFAULT '0',
  `nazev` varchar(48) DEFAULT NULL,
  `nespravny` tinyint(1) DEFAULT NULL,
  `obec_kod` int DEFAULT NULL,
  `mop_kod` int DEFAULT NULL,
  `spravobv_kod` int DEFAULT NULL,
  `mluv_char_pad_2` varchar(48) DEFAULT NULL,
  `mluv_char_pad_3` varchar(48) DEFAULT NULL,
  `mluv_char_pad_4` varchar(48) DEFAULT NULL,
  `mluv_char_pad_5` varchar(48) DEFAULT NULL,
  `mluv_char_pad_6` varchar(48) DEFAULT NULL,
  `mluv_char_pad_7` varchar(48) DEFAULT NULL,
  `zmena_grafiky` tinyint(1) DEFAULT NULL,
  `vlajka_text` varchar(4000) DEFAULT NULL,
  `vlajka_obrazek` blob,
  `znak_text` varchar(4000) DEFAULT NULL,
  `znak_obrazek` blob,
  `id_trans_ruian` bigint DEFAULT NULL,
  `plati_od` date DEFAULT NULL,
  `nz_id_globalni` bigint DEFAULT NULL,
  `definicni_bod_x` int DEFAULT NULL,
  `definicni_bod_y` int DEFAULT NULL,
  `datum_vzniku` date DEFAULT NULL,
  PRIMARY KEY (`kod`),
  KEY `mop_kod` (`mop_kod`),
  KEY `obec_kod` (`obec_kod`),
  KEY `spravobv_kod` (`spravobv_kod`),
  KEY `nz_id_globalni` (`nz_id_globalni`),
  KEY `id_trans_ruian` (`id_trans_ruian`),
  KEY `nazev` (`nazev`),
  KEY `plati_od` (`plati_od`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `rn_mop`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rn_mop` (
  `kod` int NOT NULL DEFAULT '0',
  `nazev` varchar(32) DEFAULT NULL,
  `nespravny` tinyint(1) DEFAULT NULL,
  `obec_kod` int DEFAULT NULL,
  `id_trans_ruian` bigint DEFAULT NULL,
  `plati_od` date DEFAULT NULL,
  `nz_id_globalni` bigint DEFAULT NULL,
  `zmena_grafiky` tinyint(1) DEFAULT NULL,
  `definicni_bod_x` int DEFAULT NULL,
  `definicni_bod_y` int DEFAULT NULL,
  `datum_vzniku` date DEFAULT NULL,
  PRIMARY KEY (`kod`),
  KEY `obec_kod` (`obec_kod`),
  KEY `nz_id_globalni` (`nz_id_globalni`),
  KEY `id_trans_ruian` (`id_trans_ruian`),
  KEY `plati_od` (`plati_od`),
  KEY `nazev` (`nazev`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `rn_obec`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rn_obec` (
  `kod` int NOT NULL DEFAULT '0',
  `nazev` varchar(48) DEFAULT NULL,
  `nespravny` tinyint(1) DEFAULT NULL,
  `okres_kod` int DEFAULT NULL,
  `pou_kod` int DEFAULT NULL,
  `mluv_char_pad_2` varchar(48) DEFAULT NULL,
  `mluv_char_pad_3` varchar(48) DEFAULT NULL,
  `mluv_char_pad_4` varchar(48) DEFAULT NULL,
  `mluv_char_pad_5` varchar(48) DEFAULT NULL,
  `mluv_char_pad_6` varchar(48) DEFAULT NULL,
  `mluv_char_pad_7` varchar(48) DEFAULT NULL,
  `zmena_grafiky` tinyint(1) DEFAULT NULL,
  `cleneni_sm_rozsah_kod` int DEFAULT NULL,
  `cleneni_sm_typ_kod` int DEFAULT NULL,
  `status_kod` int DEFAULT NULL,
  `vlajka_text` varchar(4000) DEFAULT NULL,
  `vlajka_obrazek` blob,
  `znak_text` varchar(4000) DEFAULT NULL,
  `znak_obrazek` blob,
  `id_trans_ruian` bigint DEFAULT NULL,
  `plati_od` date DEFAULT NULL,
  `nz_id_globalni` bigint DEFAULT NULL,
  `definicni_bod_x` int DEFAULT NULL,
  `definicni_bod_y` int DEFAULT NULL,
  `datum_vzniku` date DEFAULT NULL,
  PRIMARY KEY (`kod`),
  KEY `cleneni_sm_rozsah_kod` (`cleneni_sm_rozsah_kod`),
  KEY `cleneni_sm_typ_kod` (`cleneni_sm_typ_kod`),
  KEY `okres_kod` (`okres_kod`),
  KEY `pou_kod` (`pou_kod`),
  KEY `status_kod` (`status_kod`),
  KEY `nz_id_globalni` (`nz_id_globalni`),
  KEY `id_trans_ruian` (`id_trans_ruian`),
  KEY `plati_od` (`plati_od`),
  KEY `nazev` (`nazev`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `rn_okres`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rn_okres` (
  `kod` int NOT NULL DEFAULT '0',
  `nazev` varchar(32) DEFAULT NULL,
  `nespravny` tinyint(1) DEFAULT NULL,
  `vusc_kod` int DEFAULT NULL,
  `kraj_kod` int DEFAULT NULL,
  `id_trans_ruian` bigint DEFAULT NULL,
  `nuts_lau` varchar(6) DEFAULT NULL,
  `plati_od` date DEFAULT NULL,
  `nz_id_globalni` bigint DEFAULT NULL,
  `zmena_grafiky` tinyint(1) DEFAULT NULL,
  `definicni_bod_x` int DEFAULT NULL,
  `definicni_bod_y` int DEFAULT NULL,
  `datum_vzniku` date DEFAULT NULL,
  PRIMARY KEY (`kod`),
  KEY `kraj_kod` (`kraj_kod`),
  KEY `vusc_kod` (`vusc_kod`),
  KEY `nz_id_globalni` (`nz_id_globalni`),
  KEY `id_trans_ruian` (`id_trans_ruian`),
  KEY `plati_od` (`plati_od`),
  KEY `nazev` (`nazev`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `rn_orp`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rn_orp` (
  `kod` int NOT NULL DEFAULT '0',
  `nazev` varchar(48) DEFAULT NULL,
  `nespravny` tinyint(1) DEFAULT NULL,
  `vusc_kod` int DEFAULT NULL,
  `spravni_obec_kod` int DEFAULT NULL,
  `id_trans_ruian` bigint DEFAULT NULL,
  `plati_od` date DEFAULT NULL,
  `nz_id_globalni` bigint DEFAULT NULL,
  `zmena_grafiky` tinyint(1) DEFAULT NULL,
  `definicni_bod_x` int DEFAULT NULL,
  `definicni_bod_y` int DEFAULT NULL,
  `datum_vzniku` date DEFAULT NULL,
  PRIMARY KEY (`kod`),
  KEY `spravni_obec_kod` (`spravni_obec_kod`),
  KEY `vusc_kod` (`vusc_kod`),
  KEY `nz_id_globalni` (`nz_id_globalni`),
  KEY `id_trans_ruian` (`id_trans_ruian`),
  KEY `plati_od` (`plati_od`),
  KEY `nazev` (`nazev`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `rn_parcela`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rn_parcela` (
  `id` bigint NOT NULL DEFAULT '0',
  `nespravny` tinyint(1) DEFAULT NULL,
  `katuz_kod` int DEFAULT NULL,
  `druh_pozemku_kod` int DEFAULT NULL,
  `druh_cislovani_kod` int DEFAULT NULL,
  `kmenove_cislo` int DEFAULT NULL,
  `poddeleni_cisla` int DEFAULT NULL,
  `vymera_parcely` bigint DEFAULT NULL,
  `id_trans_ruian` bigint DEFAULT NULL,
  `zpusob_vyu_poz_kod` int DEFAULT NULL,
  `rizeni_id` bigint DEFAULT NULL,
  `plati_od` date DEFAULT NULL,
  `definicni_bod_x` int DEFAULT NULL,
  `definicni_bod_y` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `druh_cislovani_kod` (`druh_cislovani_kod`),
  KEY `druh_pozemku_kod` (`druh_pozemku_kod`),
  KEY `katuz_kod` (`katuz_kod`),
  KEY `zpusob_vyu_poz_kod` (`zpusob_vyu_poz_kod`),
  KEY `id_trans_ruian` (`id_trans_ruian`),
  KEY `plati_od` (`plati_od`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `rn_pocet_obyvatel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rn_pocet_obyvatel` (
  `kod` int NOT NULL,
  `uzemni_celek` varchar(20) NOT NULL,
  `pocet` int NOT NULL,
  PRIMARY KEY (`kod`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `rn_pou`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rn_pou` (
  `kod` int NOT NULL DEFAULT '0',
  `nazev` varchar(48) DEFAULT NULL,
  `nespravny` tinyint(1) DEFAULT NULL,
  `orp_kod` int DEFAULT NULL,
  `spravni_obec_kod` int DEFAULT NULL,
  `id_trans_ruian` bigint DEFAULT NULL,
  `plati_od` date DEFAULT NULL,
  `nz_id_globalni` bigint DEFAULT NULL,
  `zmena_grafiky` tinyint(1) DEFAULT NULL,
  `definicni_bod_x` int DEFAULT NULL,
  `definicni_bod_y` int DEFAULT NULL,
  `datum_vzniku` date DEFAULT NULL,
  PRIMARY KEY (`kod`),
  KEY `orp_kod` (`orp_kod`),
  KEY `spravni_obec_kod` (`spravni_obec_kod`),
  KEY `nz_id_globalni` (`nz_id_globalni`),
  KEY `id_trans_ruian` (`id_trans_ruian`),
  KEY `plati_od` (`plati_od`),
  KEY `nazev` (`nazev`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `rn_region_soudrznosti`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rn_region_soudrznosti` (
  `kod` int NOT NULL DEFAULT '0',
  `nazev` varchar(32) DEFAULT NULL,
  `nespravny` tinyint(1) DEFAULT NULL,
  `stat_kod` int DEFAULT NULL,
  `id_trans_ruian` bigint DEFAULT NULL,
  `nuts_lau` varchar(6) DEFAULT NULL,
  `plati_od` date DEFAULT NULL,
  `nz_id_globalni` bigint DEFAULT NULL,
  `zmena_grafiky` tinyint(1) DEFAULT NULL,
  `definicni_bod_x` int DEFAULT NULL,
  `definicni_bod_y` int DEFAULT NULL,
  `datum_vzniku` date DEFAULT NULL,
  PRIMARY KEY (`kod`),
  KEY `stat_kod` (`stat_kod`),
  KEY `nz_id_globalni` (`nz_id_globalni`),
  KEY `id_trans_ruian` (`id_trans_ruian`),
  KEY `nuts_lau` (`nuts_lau`),
  KEY `plati_od` (`plati_od`),
  KEY `nazev` (`nazev`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `rn_spravni_obvod`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rn_spravni_obvod` (
  `kod` int NOT NULL DEFAULT '0',
  `nazev` varchar(32) DEFAULT NULL,
  `nespravny` tinyint(1) DEFAULT NULL,
  `obec_kod` int DEFAULT NULL,
  `spravni_momc_kod` int DEFAULT NULL,
  `id_trans_ruian` bigint DEFAULT NULL,
  `plati_od` date DEFAULT NULL,
  `nz_id_globalni` bigint DEFAULT NULL,
  `zmena_grafiky` tinyint(1) DEFAULT NULL,
  `definicni_bod_x` int DEFAULT NULL,
  `definicni_bod_y` int DEFAULT NULL,
  `datum_vzniku` date DEFAULT NULL,
  PRIMARY KEY (`kod`),
  KEY `obec_kod` (`obec_kod`),
  KEY `spravni_momc_kod` (`spravni_momc_kod`),
  KEY `nz_id_globalni` (`nz_id_globalni`),
  KEY `id_trans_ruian` (`id_trans_ruian`),
  KEY `plati_od` (`plati_od`),
  KEY `nazev` (`nazev`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `rn_stat`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rn_stat` (
  `kod` int NOT NULL DEFAULT '0',
  `nazev` varchar(32) DEFAULT NULL,
  `nespravny` tinyint(1) DEFAULT NULL,
  `id_trans_ruian` bigint DEFAULT NULL,
  `nuts_lau` varchar(6) DEFAULT NULL,
  `plati_od` date DEFAULT NULL,
  `nz_id_globalni` bigint DEFAULT NULL,
  `zmena_grafiky` tinyint(1) DEFAULT NULL,
  `definicni_bod_x` int DEFAULT NULL,
  `definicni_bod_y` int DEFAULT NULL,
  `datum_vzniku` date DEFAULT NULL,
  PRIMARY KEY (`kod`),
  KEY `nz_id_globalni` (`nz_id_globalni`),
  KEY `id_trans_ruian` (`id_trans_ruian`),
  KEY `nuts_lau` (`nuts_lau`),
  KEY `plati_od` (`plati_od`),
  KEY `nazev` (`nazev`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `rn_stavebni_objekt`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rn_stavebni_objekt` (
  `kod` int NOT NULL DEFAULT '0',
  `nespravny` tinyint(1) DEFAULT NULL,
  `identifikacni_parcela_id` bigint DEFAULT NULL,
  `momc_kod` int DEFAULT NULL,
  `cobce_kod` int DEFAULT NULL,
  `budova_id` bigint DEFAULT NULL,
  `dokonceni` date DEFAULT NULL,
  `je_vytah_kod` int DEFAULT NULL,
  `zmena_grafiky` tinyint(1) DEFAULT NULL,
  `druh_konstrukce_kod` int DEFAULT NULL,
  `zmena_detailu` tinyint(1) DEFAULT NULL,
  `obestaveny_prostor` int DEFAULT NULL,
  `pocet_bytu` int DEFAULT NULL,
  `pocet_podlazi` int DEFAULT NULL,
  `podlahova_plocha` int DEFAULT NULL,
  `pripoj_el_energie` tinyint(1) DEFAULT NULL,
  `pripoj_kanal_sit_kod` int DEFAULT NULL,
  `pripoj_plyn_kod` int DEFAULT NULL,
  `pripoj_vodovod_kod` int DEFAULT NULL,
  `typ_kod` int DEFAULT NULL,
  `zastavena_plocha` int DEFAULT NULL,
  `zpusob_vytapeni_kod` int DEFAULT NULL,
  `zpusob_vyuziti_kod` int DEFAULT NULL,
  `id_trans_ruian` bigint DEFAULT NULL,
  `plati_od` date DEFAULT NULL,
  `nz_id_globalni` bigint DEFAULT NULL,
  `definicni_bod_x` int DEFAULT NULL,
  `definicni_bod_y` int DEFAULT NULL,
  PRIMARY KEY (`kod`),
  KEY `cobce_kod` (`cobce_kod`),
  KEY `druh_konstrukce_kod` (`druh_konstrukce_kod`),
  KEY `je_vytah_kod` (`je_vytah_kod`),
  KEY `momc_kod` (`momc_kod`),
  KEY `pripoj_kanal_sit_kod` (`pripoj_kanal_sit_kod`),
  KEY `pripoj_plyn_kod` (`pripoj_plyn_kod`),
  KEY `pripoj_vodovod_kod` (`pripoj_vodovod_kod`),
  KEY `typ_kod` (`typ_kod`),
  KEY `zpusob_vytapeni_kod` (`zpusob_vytapeni_kod`),
  KEY `zpusob_vyuziti_kod` (`zpusob_vyuziti_kod`),
  KEY `nz_id_globalni` (`nz_id_globalni`),
  KEY `id_trans_ruian` (`id_trans_ruian`),
  KEY `plati_od` (`plati_od`),
  KEY `identifikacni_parcela_id` (`identifikacni_parcela_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `rn_stavebni_objekt_cd`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rn_stavebni_objekt_cd` (
  `kod` int NOT NULL DEFAULT '0',
  `cislo_domovni` int NOT NULL DEFAULT '0',
  `cobce_kod` int DEFAULT NULL,
  PRIMARY KEY (`kod`,`cislo_domovni`),
  KEY `cobce_kod` (`cobce_kod`),
  KEY `kod` (`kod`),
  KEY `cislo_domovni` (`cislo_domovni`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `rn_transakce`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rn_transakce` (
  `id` int NOT NULL AUTO_INCREMENT,
  `zapsano` datetime NOT NULL,
  PRIMARY KEY (`id`),
  KEY `zapsano` (`zapsano`)
) ENGINE=InnoDB AUTO_INCREMENT=3723292 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `rn_ulice`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rn_ulice` (
  `kod` int NOT NULL DEFAULT '0',
  `nazev` varchar(48) DEFAULT NULL,
  `nespravny` tinyint(1) DEFAULT NULL,
  `obec_kod` int DEFAULT NULL,
  `id_trans_ruian` bigint DEFAULT NULL,
  `plati_od` date DEFAULT NULL,
  `nz_id_globalni` bigint DEFAULT NULL,
  `zmena_grafiky` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`kod`),
  KEY `obec_kod` (`obec_kod`),
  KEY `nz_id_globalni` (`nz_id_globalni`),
  KEY `id_trans_ruian` (`id_trans_ruian`),
  KEY `plati_od` (`plati_od`),
  KEY `nazev` (`nazev`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `rn_vusc`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rn_vusc` (
  `kod` int NOT NULL DEFAULT '0',
  `nazev` varchar(32) DEFAULT NULL,
  `nespravny` tinyint(1) DEFAULT NULL,
  `regsoudr_kod` int DEFAULT NULL,
  `id_trans_ruian` bigint DEFAULT NULL,
  `nuts_lau` varchar(6) DEFAULT NULL,
  `plati_od` date DEFAULT NULL,
  `nz_id_globalni` bigint DEFAULT NULL,
  `zmena_grafiky` tinyint(1) DEFAULT NULL,
  `definicni_bod_x` int DEFAULT NULL,
  `definicni_bod_y` int DEFAULT NULL,
  `datum_vzniku` date DEFAULT NULL,
  PRIMARY KEY (`kod`),
  KEY `regsoudr_kod` (`regsoudr_kod`),
  KEY `nz_id_globalni` (`nz_id_globalni`),
  KEY `id_trans_ruian` (`id_trans_ruian`),
  KEY `nazev` (`nazev`),
  KEY `plati_od` (`plati_od`),
  KEY `nuts_lau` (`nuts_lau`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `rn_zpusob_ochrany_objektu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rn_zpusob_ochrany_objektu` (
  `stavobj_kod` int NOT NULL DEFAULT '0',
  `zpusob_ochrany_kod` int NOT NULL DEFAULT '0',
  `id_trans_ruian` bigint DEFAULT NULL,
  `rizeni_id` bigint DEFAULT NULL,
  PRIMARY KEY (`stavobj_kod`,`zpusob_ochrany_kod`),
  KEY `id_trans_ruian` (`id_trans_ruian`),
  KEY `stavobj_kod` (`stavobj_kod`),
  KEY `zpusob_ochrany_kod` (`zpusob_ochrany_kod`),
  KEY `rizeni_id` (`rizeni_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `rn_zpusob_ochrany_pozemku`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rn_zpusob_ochrany_pozemku` (
  `zpusob_ochrany_kod` int NOT NULL DEFAULT '0',
  `parcela_id` bigint NOT NULL DEFAULT '0',
  `id_trans_ruian` bigint DEFAULT NULL,
  `rizeni_id` bigint DEFAULT NULL,
  PRIMARY KEY (`parcela_id`,`zpusob_ochrany_kod`),
  KEY `parcela_id` (`parcela_id`),
  KEY `id_trans_ruian` (`id_trans_ruian`),
  KEY `rizeni_id` (`rizeni_id`),
  KEY `zpusob_ochrany_kod` (`zpusob_ochrany_kod`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `rn_zsj`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rn_zsj` (
  `kod` int NOT NULL DEFAULT '0',
  `nazev` varchar(48) DEFAULT NULL,
  `nespravny` tinyint(1) DEFAULT NULL,
  `katuz_kod` int DEFAULT NULL,
  `charakter_zsj_kod` int DEFAULT NULL,
  `mluv_char_pad_2` varchar(48) DEFAULT NULL,
  `mluv_char_pad_3` varchar(48) DEFAULT NULL,
  `mluv_char_pad_4` varchar(48) DEFAULT NULL,
  `mluv_char_pad_5` varchar(48) DEFAULT NULL,
  `mluv_char_pad_6` varchar(48) DEFAULT NULL,
  `mluv_char_pad_7` varchar(48) DEFAULT NULL,
  `vymera` bigint DEFAULT NULL,
  `plati_od` date DEFAULT NULL,
  `zmena_grafiky` tinyint(1) DEFAULT NULL,
  `nz_id_globalni` bigint DEFAULT NULL,
  `id_trans_ruian` bigint DEFAULT NULL,
  `definicni_bod_x` int DEFAULT NULL,
  `definicni_bod_y` int DEFAULT NULL,
  `datum_vzniku` date DEFAULT NULL,
  PRIMARY KEY (`kod`),
  KEY `charakter_zsj_kod` (`charakter_zsj_kod`),
  KEY `katuz_kod` (`katuz_kod`),
  KEY `nz_id_globalni` (`nz_id_globalni`),
  KEY `id_trans_ruian` (`id_trans_ruian`),
  KEY `plati_od` (`plati_od`),
  KEY `nazev` (`nazev`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `schema_migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `schema_migrations` (
  `version` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  UNIQUE KEY `unique_schema_migrations` (`version`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sessions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `session_id` varchar(255) NOT NULL,
  `data` text,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  KEY `index_sessions_on_session_id` (`session_id`),
  KEY `index_sessions_on_updated_at` (`updated_at`),
  KEY `index_sessions_on_created_at` (`created_at`)
) ENGINE=InnoDB AUTO_INCREMENT=765 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `zrusene_prvky`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `zrusene_prvky` (
  `id` int NOT NULL AUTO_INCREMENT,
  `typ_prvku` varchar(255) DEFAULT NULL,
  `id_prvku` bigint DEFAULT NULL,
  `datum_zruseni` date DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `id_prvku` (`id_prvku`),
  KEY `typ_prvku` (`typ_prvku`)
) ENGINE=InnoDB AUTO_INCREMENT=530190 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `zrusene_prvky_old`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `zrusene_prvky_old` (
  `id` int NOT NULL AUTO_INCREMENT,
  `typ_prvku` varchar(255) DEFAULT NULL,
  `id_prvku` bigint DEFAULT NULL,
  `datum_zruseni` date DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `id_prvku` (`id_prvku`),
  KEY `typ_prvku` (`typ_prvku`)
) ENGINE=InnoDB AUTO_INCREMENT=684808 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50001 DROP VIEW IF EXISTS `adresni_mista`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb3 */;
/*!50001 SET character_set_results     = utf8mb3 */;
/*!50001 SET collation_connection      = utf8mb3_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`lanik`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `adresni_mista` AS select `am`.`kod` AS `adresni_misto`,`am`.`definicni_bod_x` AS `x`,`am`.`definicni_bod_y` AS `y`,`ob`.`kod` AS `kod_obce`,`co`.`kod` AS `kod_casti`,`ul`.`kod` AS `kod_ulice` from ((((`rn_adresni_misto` `am` join `rn_stavebni_objekt` `so` on((`so`.`kod` = `am`.`stavobj_kod`))) join `rn_cast_obce` `co` on((`co`.`kod` = `so`.`cobce_kod`))) join `rn_obec` `ob` on((`ob`.`kod` = `co`.`obec_kod`))) left join `rn_ulice` `ul` on((`ul`.`kod` = `am`.`ulice_kod`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
SET @@SESSION.SQL_LOG_BIN = @MYSQLDUMP_TEMP_LOG_BIN;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

INSERT INTO `schema_migrations` (version) VALUES
('20161014054858'),
('20160927142107'),
('20150608153000'),
('20131205131035'),
('20121024150652');

