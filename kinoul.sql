-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Loomise aeg: Dets 01, 2026 kell 09:00 EL
-- Serveri versioon: 10.4.32-MariaDB
-- PHP versioon: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Andmebaas: `kinoul`
--

DELIMITER $$
--
-- Toimingud
--
CREATE DEFINER=`root`@`localhost` PROCEDURE `spPilet` (IN `arv` INT)   BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        GET DIAGNOSTICS CONDITION 1 @viga = MESSAGE_TEXT;
        ROLLBACK;
        SELECT @viga;
    END;

    START TRANSACTION;

    UPDATE Kohad SET Kogus = Kogus - arv
    WHERE KohtId = 1;

    UPDATE Piletid SET Kogus = Kogus + arv
    WHERE PiletId = 1;

    COMMIT;
END$$

DELIMITER ;

-- --------------------------------------------------------

--
-- Tabeli struktuur tabelile `kohad`
--

CREATE TABLE `kohad` (
  `KohtId` int(11) NOT NULL,
  `Film` varchar(30) DEFAULT NULL,
  `Saal` int(11) DEFAULT NULL,
  `Kogus` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Andmete tõmmistamine tabelile `kohad`
--

INSERT INTO `kohad` (`KohtId`, `Film`, `Saal`, `Kogus`) VALUES
(1, 'Avatar', 1, 30),
(2, 'Titanic', 2, 30),
(3, 'Cars', 3, 20);

-- --------------------------------------------------------

--
-- Tabeli struktuur tabelile `piletid`
--

CREATE TABLE `piletid` (
  `PiletId` int(11) NOT NULL,
  `Film` varchar(30) DEFAULT NULL,
  `Hind` int(11) DEFAULT NULL,
  `Kogus` int(11) DEFAULT NULL CHECK (`Kogus` <= 50)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Andmete tõmmistamine tabelile `piletid`
--

INSERT INTO `piletid` (`PiletId`, `Film`, `Hind`, `Kogus`) VALUES
(1, 'Avatar', 10, 20),
(2, 'Titanic', 8, 20),
(3, 'Cars', 7, 30);

--
-- Indeksid tõmmistatud tabelitele
--

--
-- Indeksid tabelile `kohad`
--
ALTER TABLE `kohad`
  ADD PRIMARY KEY (`KohtId`);

--
-- Indeksid tabelile `piletid`
--
ALTER TABLE `piletid`
  ADD PRIMARY KEY (`PiletId`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
