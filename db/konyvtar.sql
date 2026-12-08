-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Gép: 127.0.0.1
-- Létrehozás ideje: 2026. Dec 08. 07:18
-- Kiszolgáló verziója: 10.4.32-MariaDB
-- PHP verzió: 8.3.31

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Adatbázis: `konyvtar`
--

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `felhasznalok`
--

CREATE TABLE `felhasznalok` (
  `id` int(11) NOT NULL,
  `nev` varchar(50) NOT NULL,
  `email` varchar(254) NOT NULL,
  `jelszo` varchar(255) NOT NULL,
  `tipus` varchar(20) NOT NULL,
  `kolcsonozhet` tinyint(1) NOT NULL,
  `letrehozva` datetime NOT NULL DEFAULT current_timestamp(),
  `modositva` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- A tábla adatainak kiíratása `felhasznalok`
--

INSERT INTO `felhasznalok` (`id`, `nev`, `email`, `jelszo`, `tipus`, `kolcsonozhet`, `letrehozva`, `modositva`) VALUES
(1, 'Juhász Gergely', 'gergelyjuhasz46@gmail.com', '$2y$10$knc/GDBnOj205cL9g9Ltm.vox4aSR7xhBfiHT3/fPk6nSu0laQh6S', 'A', 0, '2026-11-09 12:09:57', '2026-11-30 12:27:38');

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `kolcsonzesek`
--

CREATE TABLE `kolcsonzesek` (
  `id` int(11) NOT NULL,
  `felhasznalo_id` int(11) NOT NULL,
  `könyv_id` int(11) NOT NULL,
  `kölcsönzes_datum` datetime NOT NULL DEFAULT current_timestamp(),
  `visszahozatal_datum` datetime DEFAULT NULL,
  `konyv_allapot` enum('ep','serult','hianyos','elveszett') DEFAULT NULL,
  `kolcsonzes_allapot` tinyint(1) NOT NULL,
  `letrehozva` datetime NOT NULL DEFAULT current_timestamp(),
  `modositva` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `konyvek`
--

CREATE TABLE `konyvek` (
  `id` int(11) NOT NULL,
  `cim` varchar(200) NOT NULL,
  `mufaj_id` int(11) NOT NULL,
  `vonalkod` varchar(50) NOT NULL,
  `db` int(11) NOT NULL,
  `letrehozva` datetime NOT NULL DEFAULT current_timestamp(),
  `modositva` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- A tábla adatainak kiíratása `konyvek`
--

INSERT INTO `konyvek` (`id`, `cim`, `mufaj_id`, `vonalkod`, `db`, `letrehozva`, `modositva`) VALUES
(-2, 'Egri csillagok', 1, '9789630100097', -3, '2026-10-05 16:17:36', '2026-11-26 12:50:40'),
(1, 'Egri csillagok', 1, '9789630100011', 5, '2026-10-05 16:17:36', NULL),
(3, 'Egri csillagok', 1, '9789630100202', -2, '2026-10-05 16:17:36', '2026-11-26 12:50:50'),
(4, 'A Pál utcai fiúk', 9, '9789630100028', 8, '2026-10-05 16:17:36', NULL),
(5, 'A Pál utcai fiúk', 9, '9789630100219', 4, '2026-10-05 16:17:36', NULL),
(6, 'Abigél', 9, '9789630100226', 6, '2026-10-05 16:17:36', NULL),
(7, 'Bánk bán', 4, '9789630100080', 4, '2026-10-05 16:17:36', NULL),
(8, 'Tragédia emberéletben', 4, '9789630100233', 5, '2026-10-05 16:17:36', NULL),
(9, 'Dűne', 2, '9789630100035', 3, '2026-10-05 16:17:36', NULL),
(10, 'Dűne', 2, '9789630100103', 2, '2026-10-05 16:17:36', NULL),
(11, 'Alapítvány', 2, '9789630100042', 4, '2026-10-05 16:17:36', NULL),
(12, 'Neurománcer', 2, '9789630100240', 3, '2026-10-05 16:17:36', NULL),
(13, 'Tíz kicsi néger', 3, '9789630100257', 7, '2026-10-05 16:17:36', NULL),
(14, 'Gyilkosság az Orient expresszen', 3, '9789630100264', 5, '2026-10-05 16:17:36', NULL),
(15, 'Magyarország története', 5, '9789630100059', 2, '2026-10-05 16:17:36', NULL),
(16, 'Sapiens - Az emberiség rövid története', 5, '9789630100271', 6, '2026-10-05 16:17:36', NULL),
(17, 'Sapiens - Az emberiség rövid története', 5, '9789630100288', 3, '2026-10-05 16:17:36', NULL),
(18, 'Adatbázisok alapjai', 6, '9789630100066', 6, '2026-10-05 16:17:36', NULL),
(19, 'Gondolkodás, gyors és lassú', 7, '9789630100295', 4, '2026-10-05 16:17:36', NULL),
(20, 'A kis herceg', 8, '9789630100073', 10, '2026-10-05 16:17:36', NULL),
(21, 'A kis herceg', 15, '9789630100301', 5, '2026-10-05 16:17:36', NULL),
(22, 'Magyar népmesék', 8, '9789630100318', 12, '2026-10-05 16:17:36', NULL),
(23, 'Színháztörténet és Dráma', 10, '9789630100110', 2, '2026-10-05 16:17:36', NULL),
(24, 'A modern színház története', 11, '9789630100325', 3, '2026-10-05 16:17:36', NULL),
(25, 'Történelem 8. osztály', 12, '9789630100127', 15, '2026-10-05 16:17:36', NULL),
(26, 'Történelem 8. osztály', 12, '9789630100332', 20, '2026-10-05 16:17:36', NULL),
(27, 'Történelem érettségi felkészítő', 12, '9789630100349', 8, '2026-10-05 16:17:36', NULL),
(28, 'Haladó SQL programozás', 13, '9789630100356', 5, '2026-10-05 16:17:36', NULL),
(29, 'Klinikai Pszichológia Kézikönyv', 14, '9789630100363', 3, '2026-10-05 16:17:36', NULL),
(30, 'Olasz konyha mesterfokon', 16, '9789630100370', 4, '2026-10-05 16:17:36', NULL),
(31, 'Egészséges táplálkozás', 17, '9789630100387', 6, '2026-10-05 16:17:36', NULL),
(32, 'Állami - Platón', 18, '9789630100394', 3, '2026-10-05 16:17:36', NULL),
(33, 'Állami - Platón', 18, '9789630100400', 2, '2026-10-05 16:17:36', NULL),
(34, 'A világ vallásai', 19, '9789630100417', 4, '2026-10-05 16:17:36', NULL),
(35, 'Modern etikai dilemmák', 20, '9789630100424', 3, '2026-10-05 16:17:36', NULL);

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `mufajok`
--

CREATE TABLE `mufajok` (
  `id` int(11) NOT NULL,
  `nev` varchar(200) NOT NULL,
  `tipus_id` int(11) NOT NULL,
  `letrehozva` datetime NOT NULL DEFAULT current_timestamp(),
  `modositva` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- A tábla adatainak kiíratása `mufajok`
--

INSERT INTO `mufajok` (`id`, `nev`, `tipus_id`, `letrehozva`, `modositva`) VALUES
(1, 'Regény', 1, '2026-10-05 16:17:36', NULL),
(2, 'Sci-Fi', 1, '2026-10-05 16:17:36', NULL),
(3, 'Krimi', 1, '2026-10-05 16:17:36', NULL),
(4, 'Dráma', 1, '2026-10-05 16:17:36', NULL),
(5, 'Történelem', 2, '2026-10-05 16:17:36', NULL),
(6, 'Informatika', 2, '2026-10-05 16:17:36', NULL),
(7, 'Pszichológia', 2, '2026-10-05 16:17:36', NULL),
(8, 'Mese', 3, '2026-10-05 16:17:36', NULL),
(9, 'Ifjúsági regény', 3, '2026-10-05 16:17:36', NULL),
(10, 'Dráma', 4, '2026-10-05 16:17:36', NULL),
(11, 'Film- és Színházművészet', 4, '2026-10-05 16:17:36', NULL),
(12, 'Történelem', 5, '2026-10-05 16:17:36', NULL),
(13, 'Informatika', 5, '2026-10-05 16:17:36', NULL),
(14, 'Pszichológia', 5, '2026-10-05 16:17:36', NULL),
(15, 'Mese', 6, '2026-10-05 16:17:36', NULL),
(16, 'Szakácskönyv', 7, '2026-10-05 16:17:36', NULL),
(17, 'Egészség', 7, '2026-10-05 16:17:36', NULL),
(18, 'Filozófia', 8, '2026-10-05 16:17:36', NULL),
(19, 'Vallástörténet', 8, '2026-10-05 16:17:36', NULL),
(20, 'Etika', 8, '2026-10-05 16:17:36', NULL);

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `tipusok`
--

CREATE TABLE `tipusok` (
  `id` int(11) NOT NULL,
  `nev` varchar(200) NOT NULL,
  `letrehozva` datetime NOT NULL DEFAULT current_timestamp(),
  `modositva` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- A tábla adatainak kiíratása `tipusok`
--

INSERT INTO `tipusok` (`id`, `nev`, `letrehozva`, `modositva`) VALUES
(1, 'Szépirodalom', '2026-10-05 16:17:36', NULL),
(2, 'Ismeretterjesztő', '2026-10-05 16:17:36', NULL),
(3, 'Gyermek- és ifjúsági', '2026-10-05 16:17:36', NULL),
(4, 'Művészet és Kultúra', '2026-10-05 16:17:36', NULL),
(5, 'Tankönyv és Szakkönyv', '2026-10-05 16:17:36', NULL),
(6, 'Nyelvészet és Szótárak', '2026-10-05 16:17:36', NULL),
(7, 'Életmód és Szabadidő', '2026-10-05 16:17:36', NULL),
(8, 'Vallás és Filozófia', '2026-10-05 16:17:36', NULL);

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `user`
--

CREATE TABLE `user` (
  `id` int(11) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password` varchar(150) NOT NULL,
  `name` varchar(150) NOT NULL,
  `mem` tinyint(1) NOT NULL DEFAULT 1,
  `type` char(1) NOT NULL DEFAULT 'U'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- A tábla adatainak kiíratása `user`
--

INSERT INTO `user` (`id`, `email`, `password`, `name`, `mem`, `type`) VALUES
(1, 'gergogarai007@gmail.com', '$2y$10$tDzuse/ftCCGqexXAnZb9OUp4gfIkc4tzfnXGaD.Fp7FDbPryOPni', 'Garai Gergő', 1, 'U'),
(2, 'juhasz.gergely-2022@keri.mako.hu', '$2a$12$UvexogQK/uqNszXRK7ftgONY.rWGnISLxZGvPNnnueiAypjUA6ZGK', 'Juhasz Gergely', 1, 'A'),
(4, 'gera.mark-2022@keri.mako.hu', '$2y$10$wggvFVP4J.kkuP4lZ4vTP.Pj6qLkbzyEHYhKl6So381JzGxXIyFQW', 'Gera Mark', 1, 'U'),
(5, 'geri@geri2.com', '$2y$10$.3LM/D2fdqq0VrLXwpjEeedKcoCVUL8z1ME7qFMMzGVhNWNdTOkRC', 'Gergely', 1, 'U');

--
-- Indexek a kiírt táblákhoz
--

--
-- A tábla indexei `felhasznalok`
--
ALTER TABLE `felhasznalok`
  ADD PRIMARY KEY (`id`);

--
-- A tábla indexei `kolcsonzesek`
--
ALTER TABLE `kolcsonzesek`
  ADD PRIMARY KEY (`id`),
  ADD KEY `felhasznalo_id` (`felhasznalo_id`),
  ADD KEY `könyv_id` (`könyv_id`);

--
-- A tábla indexei `konyvek`
--
ALTER TABLE `konyvek`
  ADD PRIMARY KEY (`id`),
  ADD KEY `mufaj_id` (`mufaj_id`);

--
-- A tábla indexei `mufajok`
--
ALTER TABLE `mufajok`
  ADD PRIMARY KEY (`id`),
  ADD KEY `tipus_id` (`tipus_id`);

--
-- A tábla indexei `tipusok`
--
ALTER TABLE `tipusok`
  ADD PRIMARY KEY (`id`);

--
-- A tábla indexei `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- A kiírt táblák AUTO_INCREMENT értéke
--

--
-- AUTO_INCREMENT a táblához `felhasznalok`
--
ALTER TABLE `felhasznalok`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT a táblához `kolcsonzesek`
--
ALTER TABLE `kolcsonzesek`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT a táblához `konyvek`
--
ALTER TABLE `konyvek`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- AUTO_INCREMENT a táblához `mufajok`
--
ALTER TABLE `mufajok`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT a táblához `tipusok`
--
ALTER TABLE `tipusok`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT a táblához `user`
--
ALTER TABLE `user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- Megkötések a kiírt táblákhoz
--

--
-- Megkötések a táblához `kolcsonzesek`
--
ALTER TABLE `kolcsonzesek`
  ADD CONSTRAINT `fk_kolcsonzesek-konyvek` FOREIGN KEY (`könyv_id`) REFERENCES `konyvek` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_kolcsonzesek_felhasznalok` FOREIGN KEY (`felhasznalo_id`) REFERENCES `felhasznalok` (`id`) ON UPDATE CASCADE;

--
-- Megkötések a táblához `konyvek`
--
ALTER TABLE `konyvek`
  ADD CONSTRAINT `fk_konyvek_mufajok` FOREIGN KEY (`mufaj_id`) REFERENCES `mufajok` (`id`) ON UPDATE CASCADE;

--
-- Megkötések a táblához `mufajok`
--
ALTER TABLE `mufajok`
  ADD CONSTRAINT `fk_mufajok_tipusok` FOREIGN KEY (`tipus_id`) REFERENCES `tipusok` (`id`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
