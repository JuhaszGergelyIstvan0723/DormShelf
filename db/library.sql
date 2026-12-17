-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Gép: 127.0.0.1
-- Létrehozás ideje: 2026. Dec 09. 08:39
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
-- Adatbázis: `library`
--

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `books`
--

CREATE TABLE `books` (
  `id` int(11) NOT NULL,
  `title` varchar(200) NOT NULL,
  `genre_id` int(11) NOT NULL,
  `barcode` varchar(50) NOT NULL,
  `quantity` int(11) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- A tábla adatainak kiíratása `books`
--

INSERT INTO `books` (`id`, `title`, `genre_id`, `barcode`, `quantity`, `created_at`, `updated_at`) VALUES
(1, 'Salinger J.D. - Zabhegyező', 1, '9789630100434', 3, '2026-12-09 08:40:53', NULL),
(2, 'Swift - Gulliver Utazásai', 1, '9789630100441', 19, '2026-12-09 08:40:53', NULL),
(3, 'Szigligeti Ede - A magyar dráma gyöngyszemei', 4, '9789630100458', 2, '2026-12-09 08:40:53', NULL),
(4, 'Sinka István - A magyar költészet kincsestára', 21, '9789630100465', 2, '2026-12-09 08:40:53', NULL),
(5, 'Stendhal - A pármai kolostor', 1, '9789630100472', 3, '2026-12-09 08:40:53', NULL),
(6, 'Stendhal - Vörös és fekete', 1, '9789630100489', 6, '2026-12-09 08:40:53', NULL),
(7, 'Stendhal - Vanina Vanini', 1, '9789630100496', 1, '2026-12-09 08:40:53', NULL),
(8, 'Shakespeare - Szentivánéji álom', 4, '9789630100502', 12, '2026-12-09 08:40:53', NULL),
(9, 'Vas István - Shakespeare mesék', 8, '9789630100519', 2, '2026-12-09 08:40:53', NULL),
(10, 'Szabó Magda - Abigél', 9, '9789630100526', 8, '2026-12-09 08:40:53', NULL),
(11, 'Szabó Magda - Születésnap', 1, '9789630100533', 2, '2026-12-09 08:40:53', NULL),
(12, 'Szabó Magda - Régimódi történet', 1, '9789630100540', 2, '2026-12-09 08:40:53', NULL),
(13, 'Szabó Magda - Az ajtó', 1, '9789630100557', 7, '2026-12-09 08:40:53', NULL),
(14, 'Szabó Magda - Für Elise', 1, '9789630100564', 2, '2026-12-09 08:40:53', NULL),
(15, 'Szabó Lőrincz válogatott versei', 21, '9789630100571', 2, '2026-12-09 08:40:53', NULL),
(16, 'Thackeray W.M. - Hiúság vására I.', 1, '9789630100588', 5, '2026-12-09 08:40:53', NULL),
(17, 'Thackeray W.M. - Hiúság vására II.', 1, '9789630100595', 5, '2026-12-09 08:40:53', NULL),
(18, 'Tolsztoj - Ivan Iljics halála', 1, '9789630100601', 3, '2026-12-09 08:40:53', NULL),
(19, 'Tolsztoj - Anna Karenina I.', 1, '9789630100618', 11, '2026-12-09 08:40:53', NULL),
(20, 'Tolsztoj - Anna Karenina II.', 1, '9789630100625', 11, '2026-12-09 08:40:53', NULL),
(21, 'Tóth Árpád válogatott versei', 21, '9789630100632', 2, '2026-12-09 08:40:53', NULL),
(22, 'Pilinkszky János összes versei', 21, '9789630100649', 2, '2026-12-09 08:40:53', NULL),
(23, 'Versek ünnepe', 21, '9789630100656', 1, '2026-12-09 08:40:53', NULL),
(24, 'Tompa Mihály - Népregék, világregék', 21, '9789630100663', 2, '2026-12-09 08:40:53', NULL),
(25, 'Turgenyev - Apák és fiúk', 1, '9789630100670', 3, '2026-12-09 08:40:53', NULL),
(26, 'Yehoshua - Apáról fiúra', 1, '9789630100687', 2, '2026-12-09 08:40:53', NULL),
(27, 'Vámos Miklós - Zenga zének', 1, '9789630100694', 2, '2026-12-09 08:40:53', NULL),
(28, 'Vajda János összes költeményei', 21, '9789630100700', 2, '2026-12-09 08:40:53', NULL),
(29, 'Vajda János összes művei', 21, '9789630100717', 2, '2026-12-09 08:40:53', NULL),
(30, 'Kosztolányi Dezső - Néró, a véres költő, Aranysárkány', 1, '9789630100724', 2, '2026-12-09 08:40:53', NULL),
(31, 'Szophoklész - Oidipusz király, Oidipusz Kolónoszban', 4, '9789630100731', 8, '2026-12-09 08:40:53', NULL),
(32, 'Voltaire - Candide', 1, '9789630100748', 6, '2026-12-09 08:40:53', NULL),
(33, 'Villon összes versei', 21, '9789630100755', 1, '2026-12-09 08:40:53', NULL),
(34, 'Wass Albert - Kard és kasza I.', 1, '9789630100762', 1, '2026-12-09 08:40:53', NULL),
(35, 'Wass Albert - Kard és kasza II.', 1, '9789630100779', 1, '2026-12-09 08:40:53', NULL),
(36, 'Wass Albert - Válogatott magyar mondák és mesék', 8, '9789630100786', 1, '2026-12-09 08:40:53', NULL),
(37, 'Wass Albert - A funtneli boszorkány', 1, '9789630100793', 6, '2026-12-09 08:40:53', NULL),
(38, 'Wass Albert - Valaki tévedett', 1, '9789630100809', 1, '2026-12-09 08:40:53', NULL),
(39, 'A fizikusok - Öt modern dráma', 4, '9789630100816', 20, '2026-12-09 08:40:53', NULL),
(40, 'A néma levente - Öt magyar dráma', 4, '9789630100823', 3, '2026-12-09 08:40:53', NULL),
(41, 'Bronté - Üvöltő szelek', 1, '9789630100830', 2, '2026-12-09 08:40:53', NULL),
(42, 'Bercht B - Kurázsi mama', 4, '9789630100847', 15, '2026-12-09 08:40:53', NULL),
(43, 'Brecht - Három színmű', 4, '9789630100854', 1, '2026-12-09 08:40:53', NULL),
(44, 'Odüsszeia (képes)', 8, '9789630100861', 20, '2026-12-09 08:40:53', NULL),
(45, 'Iliász (képes)', 8, '9789630100878', 2, '2026-12-09 08:40:53', NULL),
(46, 'Márai Sándor - Bölcsességek januártól decemberig', 1, '9789630100885', 1, '2026-12-09 08:40:53', NULL),
(47, 'Skót legendák és mesék', 8, '9789630100892', 1, '2026-12-09 08:40:53', NULL),
(48, 'Zola - Nana', 1, '9789630100908', 1, '2026-12-09 08:40:53', NULL),
(49, 'Kaffka Margit - Hangyaboly', 1, '9789630100915', 3, '2026-12-09 08:40:53', NULL),
(50, 'Kaffka Margit - Színek és évek', 1, '9789630100922', 1, '2026-12-09 08:40:53', NULL),
(51, 'Jókai Mór - Az arany ember', 1, '9789630100939', 4, '2026-12-09 08:40:53', NULL),
(52, 'Franz Kafka - A per', 1, '9789630100946', 10, '2026-12-09 08:40:53', NULL),
(53, 'Zrínyi Miklós - Szigeti veszedelem', 21, '9789630100953', 3, '2026-12-09 08:40:53', NULL),
(54, 'Zola - Tisztes úriház', 1, '9789630100960', 2, '2026-12-09 08:40:53', NULL),
(55, 'Zola - Hölgyek öröme', 1, '9789630100977', 2, '2026-12-09 08:40:53', NULL),
(56, 'Virginia Woolf - Orlando', 1, '9789630100984', 2, '2026-12-09 08:40:53', NULL),
(57, 'Germanus Gyula - Allah Akhbar', 19, '9789630100991', 1, '2026-12-09 08:40:53', NULL),
(58, 'Corneille és Racine - Drámák', 4, '9789630101004', 10, '2026-12-09 08:40:53', NULL),
(59, 'Csehov - Három nővér', 4, '9789630101011', 2, '2026-12-09 08:40:53', NULL),
(60, 'Csehov - Drámák és elbeszélések', 4, '9789630101028', 20, '2026-12-09 08:40:53', NULL),
(61, 'Csokonai Vitéz Mihály - A méla tempefői - versek', 21, '9789630101035', 10, '2026-12-09 08:40:53', NULL),
(62, 'Boris Vian - Köpök a sírotokra', 1, '9789630101042', 1, '2026-12-09 08:40:53', NULL),
(63, 'Goethe - Faust', 4, '9789630101059', 10, '2026-12-09 08:40:53', NULL),
(64, 'Goethe - Az ifjú Werther szenvedései', 1, '9789630101066', 4, '2026-12-09 08:40:53', NULL),
(65, 'Goldoni - Három komédia', 4, '9789630101073', 2, '2026-12-09 08:40:53', NULL),
(66, 'Görög drámák', 4, '9789630101080', 1, '2026-12-09 08:40:53', NULL),
(67, 'Gyurkovics Tibor - Színművek I.-II.', 4, '9789630101097', 2, '2026-12-09 08:40:53', NULL),
(68, 'Ibsen - Három dráma', 4, '9789630101110', 6, '2026-12-09 08:40:53', NULL),
(69, 'Sütő András - Három dráma', 4, '9789630101127', 1, '2026-12-09 08:40:53', NULL),
(70, 'Shakespeare - Vízkereszt, vagy amit akartok', 4, '9789630101134', 11, '2026-12-09 08:40:53', NULL),
(71, 'Szophoklész - Antigoné, Oidipusz király', 4, '9789630101141', 1, '2026-12-09 08:40:53', NULL),
(72, 'Vörösmarthy Mihály - Csongor és Tünde', 4, '9789630101158', 9, '2026-12-09 08:40:53', NULL),
(73, 'Örkény István - Macskajáték', 4, '9789630101165', 1, '2026-12-09 08:40:53', NULL),
(74, 'Örkény István - Egyperces novellák', 1, '9789630101172', 10, '2026-12-09 08:40:53', NULL),
(75, 'Örkény István - Tóték, Macskajáték', 4, '9789630101189', 14, '2026-12-09 08:40:53', NULL),
(76, 'Moliere - Hat színmű', 4, '9789630101196', 5, '2026-12-09 08:40:53', NULL),
(77, 'Németh László - Galilei, II. József', 4, '9789630101202', 1, '2026-12-09 08:40:53', NULL),
(78, 'Német drámák', 4, '9789630101219', 4, '2026-12-09 08:40:53', NULL),
(79, 'Vörösmarthy Mihály összes költeményei', 21, '9789630101226', 1, '2026-12-09 08:40:53', NULL),
(80, 'Madách Imre - Az ember tragédiája', 4, '9789630101233', 4, '2026-12-09 08:40:53', NULL),
(81, 'Liliomfi - Három XIX. Századi magyar dráma', 4, '9789630101240', 12, '2026-12-09 08:40:53', NULL),
(82, 'Kisfaludy Károly - A kérők, Szigligeti Ede - Liliomfi', 4, '9789630101257', 2, '2026-12-09 08:40:53', NULL),
(83, 'Kemény Zsigmond - Özvegy és leánya', 1, '9789630101264', 1, '2026-12-09 08:40:53', NULL),
(84, 'Karithy Frigyes - Komédiák I.', 4, '9789630101271', 2, '2026-12-09 08:40:53', NULL),
(85, 'Karithy Frigyes - Komédiák II.', 4, '9789630101288', 1, '2026-12-09 08:40:53', NULL),
(86, 'Katona József - Bánk bán', 4, '9789630101295', 3, '2026-12-09 08:40:53', NULL),
(87, 'Edmond Rostand - Cyrano de Bergerac', 4, '9789630101301', 3, '2026-12-09 08:40:53', NULL),
(88, 'Schiller - Három dráma', 4, '9789630101318', 4, '2026-12-09 08:40:53', NULL),
(89, 'Shakespeare - Hamlet', 4, '9789630101325', 10, '2026-12-09 08:40:53', NULL),
(90, 'Shakespeare - Macbeth, Velencei kalmár', 4, '9789630101332', 2, '2026-12-09 08:40:53', NULL),
(91, 'Shakespeare - Öt dráma', 4, '9789630101349', 3, '2026-12-09 08:40:53', NULL),
(92, 'Shakespeare - Öt dráma 2.', 4, '9789630101356', 10, '2026-12-09 08:40:53', NULL),
(93, 'Shakespeare - Rómeó és Júlia', 4, '9789630101363', 3, '2026-12-09 08:40:53', NULL),
(94, 'Shakespeare - Macbeth', 4, '9789630101370', 1, '2026-12-09 08:40:53', NULL),
(95, 'Shakespeare - II. Richárd', 4, '9789630101387', 1, '2026-12-09 08:40:53', NULL),
(96, 'Shakespeare - Ahogy tetszik', 4, '9789630101394', 1, '2026-12-09 08:40:53', NULL),
(97, 'Shakespeare - VIII. Henrik', 4, '9789630101400', 1, '2026-12-09 08:40:53', NULL),
(98, 'Shakespeare - Szeget szeggel', 4, '9789630101417', 1, '2026-12-09 08:40:53', NULL),
(99, 'John Mortimer - Willl Shakespeare', 4, '9789630101424', 1, '2026-12-09 08:40:53', NULL),
(100, 'Lev Tolsztoj - Háború és béke I.', 1, '9789630101431', 5, '2026-12-09 08:40:53', NULL),
(101, 'Lev Tolsztoj - Háború és béke II.', 1, '9789630101448', 5, '2026-12-09 08:40:53', NULL),
(102, 'Thomas Mann - A varázshegy I.', 1, '9789630101455', 10, '2026-12-09 08:40:53', NULL),
(103, 'Thomas Mann - A varázshegy II.', 1, '9789630101462', 10, '2026-12-09 08:40:53', NULL),
(104, 'Proust - A fogoly lány', 1, '9789630101479', 2, '2026-12-09 08:40:53', NULL),
(105, 'Poe - A holló', 21, '9789630101486', 15, '2026-12-09 08:40:53', NULL),
(106, 'Passuth László - Bíborban született', 1, '9789630101493', 2, '2026-12-09 08:40:53', NULL),
(107, 'Passuth László - Esőisten siratja Mexikót', 1, '9789630101509', 2, '2026-12-09 08:40:53', NULL),
(108, 'Orwell - 1984', 2, '9789630101516', 19, '2026-12-09 08:40:53', NULL),
(109, 'Willem Jan Otten - Semmi bajunk', 1, '9789630101523', 2, '2026-12-09 08:40:53', NULL),
(110, 'Németh László - Gyász', 1, '9789630101530', 10, '2026-12-09 08:40:53', NULL),
(111, 'Móricz Zsigmond - Válogatott elbeszélések', 1, '9789630101547', 10, '2026-12-09 08:40:53', NULL),
(112, 'Dante - Isteni színjáték', 21, '9789630101554', 21, '2026-12-09 08:40:53', NULL),
(113, 'Montgomery - Váratlan utazás', 1, '9789630101561', 1, '2026-12-09 08:40:53', NULL),
(114, 'Móra Ferenc - A rab ember fiai', 9, '9789630101578', 2, '2026-12-09 08:40:53', NULL),
(115, 'Molnár Ferenc - A Pál utcai fiúk', 9, '9789630101585', 9, '2026-12-09 08:40:53', NULL),
(116, 'Mikszáth Kálmán - Tót atyafiak, A jó palócok', 1, '9789630101592', 12, '2026-12-09 08:40:53', NULL),
(117, 'Mikszáth Kálmán - Szent Péter esernyője', 1, '9789630101608', 4, '2026-12-09 08:40:53', NULL),
(118, 'Mikszáth Kálmán - Két választás Magyarországon', 1, '9789630101615', 3, '2026-12-09 08:40:53', NULL),
(119, 'Krúdy Gyula - Szindbád és társai', 1, '9789630101622', 12, '2026-12-09 08:40:53', NULL),
(120, 'Déry Tibor - Két asszony, Szerelem, Niki', 1, '9789630101639', 2, '2026-12-09 08:40:53', NULL),
(121, 'Déry Tibor - Képzelt riport egy amerikai popfesztiválról', 1, '9789630101646', 1, '2026-12-09 08:40:53', NULL),
(122, 'Déry Tibor - Niki', 1, '9789630101653', 3, '2026-12-09 08:40:53', NULL),
(123, 'Dumas - A kaméliás hölgy', 1, '9789630101660', 1, '2026-12-09 08:40:53', NULL),
(124, 'Kosztolányi Dezső - Édes Anna', 1, '9789630101677', 7, '2026-12-09 08:40:53', NULL),
(125, 'Robert Merle - Védett férfiak', 1, '9789630101684', 1, '2026-12-09 08:40:53', NULL),
(126, 'Robert Merle - Állati elmék', 1, '9789630101691', 1, '2026-12-09 08:40:53', NULL),
(127, 'Robert Merle - A bálvány', 1, '9789630101707', 1, '2026-12-09 08:40:53', NULL),
(128, 'Móra Ferenc -Kincskereső kisködmön', 9, '9789630101714', 1, '2026-12-09 08:40:53', NULL),
(129, 'Krúdy Gyula - Rezeda Kázmér szép élete', 1, '9789630101721', 1, '2026-12-09 08:40:53', NULL),
(130, 'Maupassant - A szépfiú', 1, '9789630101738', 2, '2026-12-09 08:40:53', NULL),
(131, 'Maupassant - Szerelem kolera idején', 1, '9789630101745', 2, '2026-12-09 08:40:53', NULL),
(132, 'Garcia Marquez - Száz év magány', 1, '9789630101752', 10, '2026-12-09 08:40:53', NULL),
(133, 'Alessandro Manzoni - A jegyesek', 1, '9789630101769', 2, '2026-12-09 08:40:53', NULL),
(134, 'Tolkien - A gyűrűk ura I.', 2, '9789630101776', 5, '2026-12-09 08:40:53', NULL),
(135, 'Tolkien - A gyűrűk ura II.', 2, '9789630101783', 5, '2026-12-09 08:40:53', NULL),
(136, 'Tolkien - A gyűrűk ura III.', 2, '9789630101790', 5, '2026-12-09 08:40:53', NULL),
(137, 'Rowling - Harry Potter, a Bölcsek köve', 9, '9789630101806', 2, '2026-12-09 08:40:53', NULL),
(138, 'Rowling - Harry Potter, a Titkok kamrája', 9, '9789630101813', 1, '2026-12-09 08:40:53', NULL),
(139, 'Rowling - A tűz serlege', 9, '9789630101820', 1, '2026-12-09 08:40:53', NULL),
(140, 'Rowling - A Főnix rendje', 9, '9789630101837', 2, '2026-12-09 08:40:53', NULL),
(141, 'Rowling - A félvér herceg', 9, '9789630101844', 2, '2026-12-09 08:40:53', NULL),
(142, 'Rowling - A halál ereklyéi', 9, '9789630101851', 1, '2026-12-09 08:40:53', NULL),
(143, 'Román József - Eposzok könyve', 21, '9789630101868', 2, '2026-12-09 08:40:53', NULL),
(144, 'Puskin - Anyegin', 1, '9789630101875', 12, '2026-12-09 08:40:53', NULL),
(145, 'Puskin - Jevgenyij Anyegin, drámák', 1, '9789630101882', 1, '2026-12-09 08:40:53', NULL),
(146, 'Ottlik Géza - Iskola a határon', 1, '9789630101899', 10, '2026-12-09 08:40:53', NULL),
(147, 'Orwell - Állatfarm', 2, '9789630101905', 12, '2026-12-09 08:40:53', NULL),
(148, 'Móricz Zsigmond - Rózsa Sándor', 1, '9789630101912', 2, '2026-12-09 08:40:53', NULL),
(149, 'Móricz Zsigmond - Betyár', 1, '9789630101929', 1, '2026-12-09 08:40:53', NULL),
(150, 'Móricz Zsigmond - Rokonok', 1, '9789630101936', 11, '2026-12-09 08:40:53', NULL),
(151, 'Móricz Zsigmond - Úri muri', 1, '9789630101943', 6, '2026-12-09 08:40:53', NULL),
(152, 'Móricz Zsigmond - Légy jó mindhalálig', 9, '9789630101950', 10, '2026-12-09 08:40:53', NULL),
(153, 'Mikszáth Kálmán - Tavaszi rügyek', 1, '9789630101967', 1, '2026-12-09 08:40:53', NULL),
(154, 'Mikszáth Kálmán - Noszty fiú esete Tóth Marival', 1, '9789630101974', 21, '2026-12-09 08:40:53', NULL),
(155, 'Mikszáth Kálmán - Beszterce ostroma', 1, '9789630101981', 15, '2026-12-09 08:40:53', NULL),
(156, 'Mikszáth Kálmán - Beszélő köntös', 1, '9789630101998', 3, '2026-12-09 08:40:53', NULL),
(157, 'Mikszáth Kálmán - A fekete város', 1, '9789630102001', 1, '2026-12-09 08:40:53', NULL),
(158, 'Kosztolányi Dezső - Kulcs', 1, '9789630102018', 1, '2026-12-09 08:40:53', NULL),
(159, 'Lengyel Dénes - Régi magyar mondák', 8, '9789630102025', 1, '2026-12-09 08:40:53', NULL),
(160, 'Láng György - A Tamás templom karnagya', 1, '9789630102032', 1, '2026-12-09 08:40:53', NULL),
(161, 'Juhász Gyula összes költeményei', 21, '9789630102049', 2, '2026-12-09 08:40:53', NULL),
(162, 'Berzsenyi Dániel művei', 21, '9789630102056', 2, '2026-12-09 08:40:53', NULL),
(163, '22 híres beszéd', 1, '9789630102063', 3, '2026-12-09 08:40:53', NULL),
(164, '44 híres eposz', 21, '9789630102070', 2, '2026-12-09 08:40:53', NULL),
(165, '55 híres opera', 11, '9789630102087', 4, '2026-12-09 08:40:53', NULL),
(166, '88 híres vers a világirodalomból', 21, '9789630102094', 3, '2026-12-09 08:40:53', NULL),
(167, '99 híres magyar vers', 21, '9789630102100', 3, '2026-12-09 08:40:53', NULL),
(168, '66 híres magyar regény', 1, '9789630102117', 1, '2026-12-09 08:40:53', NULL),
(169, '111 híres külföldi regény I.', 1, '9789630102124', 4, '2026-12-09 08:40:53', NULL),
(170, '111 híres külföldi regény II.', 1, '9789630102131', 4, '2026-12-09 08:40:53', NULL),
(171, 'Balassi Bálint összes művei', 21, '9789630102148', 1, '2026-12-09 08:40:53', NULL),
(172, 'Babits Mihály összegyűjtött versei', 21, '9789630102155', 2, '2026-12-09 08:40:53', NULL),
(173, 'Csokonai Vitéz Mihály összes művei I.', 21, '9789630102162', 2, '2026-12-09 08:40:53', NULL),
(174, 'Csokonai Vitéz Mihály összes művei II.', 21, '9789630102179', 2, '2026-12-09 08:40:53', NULL),
(175, 'Ady Endre összes verse', 21, '9789630102186', 2, '2026-12-09 08:40:53', NULL),
(176, 'Arany János összes költeményei I.', 21, '9789630102193', 2, '2026-12-09 08:40:53', NULL),
(177, 'Arany János összes költeményei II.', 21, '9789630102209', 2, '2026-12-09 08:40:53', NULL),
(178, 'Dsida Jenő versei', 21, '9789630102216', 1, '2026-12-09 08:40:53', NULL),
(179, 'Janáky Marianna - Egységesülés', 1, '9789630102223', 1, '2026-12-09 08:40:53', NULL),
(180, 'Federico García Lorca versei', 21, '9789630102230', 1, '2026-12-09 08:40:53', NULL),
(181, 'Kányádi Sándor válogatott versei', 21, '9789630102247', 1, '2026-12-09 08:40:53', NULL),
(182, 'Goethe - Faust, válogatott versek', 21, '9789630102254', 2, '2026-12-09 08:40:53', NULL),
(183, 'Illyés Gyula - Szemelt szőlő', 21, '9789630102261', 1, '2026-12-09 08:40:53', NULL),
(184, 'Thomas Mann - Doktor Faustus', 1, '9789630102278', 2, '2026-12-09 08:40:53', NULL),
(185, 'Knight - Légy hű magadhoz', 7, '9789630102285', 2, '2026-12-09 08:40:53', NULL),
(186, 'Heinrich von Kleist - Elbeszélések', 1, '9789630102292', 2, '2026-12-09 08:40:53', NULL),
(187, 'Jozef Lada - Svejk, a derék katona kalandjai képekben', 1, '9789630102308', 2, '2026-12-09 08:40:53', NULL),
(188, 'Magyar vitézek, Ércvitéz', 21, '9789630102315', 2, '2026-12-09 08:40:53', NULL),
(189, 'Kosztolányi Dezső összes versei', 21, '9789630102322', 2, '2026-12-09 08:40:53', NULL),
(190, 'József Attila összes versei', 21, '9789630102339', 1, '2026-12-09 08:40:53', NULL),
(191, 'Fekete István - Téli berek', 9, '9789630102346', 1, '2026-12-09 08:40:53', NULL),
(192, 'Reneszánsz költészet', 21, '9789630102353', 2, '2026-12-09 08:40:53', NULL),
(193, 'Arany János Válogatott kisebb költemények', 21, '9789630102360', 2, '2026-12-09 08:40:53', NULL),
(194, 'Baudelaire, Verlaine és Rimbaud versek', 21, '9789630102377', 2, '2026-12-09 08:40:53', NULL),
(195, 'Berzsenyi Dániel és Kölcsey Ferenc válogatott művei', 21, '9789630102384', 4, '2026-12-09 08:40:53', NULL),
(196, 'Berzsenyi válogatott költemények', 21, '9789630102391', 2, '2026-12-09 08:40:53', NULL),
(197, 'Kertész Imre - Sorstalanság', 1, '9789630102407', 6, '2026-12-09 08:40:53', NULL),
(198, 'Sue Townsend - A 13 és 3/4 éves Adrian Mole titkos naplója', 9, '9789630102414', 1, '2026-12-09 08:40:53', NULL),
(199, 'Kilenc kéve hány kalangya - Andekdoták a székelyekről', 1, '9789630102421', 1, '2026-12-09 08:40:53', NULL),
(200, 'Victor Hugo - A párizsi Notre Dame', 1, '9789630102438', 10, '2026-12-09 08:40:53', NULL),
(201, 'Illyés Gyula - A puszták népe', 1, '9789630102445', 3, '2026-12-09 08:40:53', NULL),
(202, 'Jókai Mór - Egy magyar nábob I.', 1, '9789630102452', 1, '2026-12-09 08:40:53', NULL),
(203, 'Jókai Mór - Egy magyar nábob II.', 1, '9789630102469', 2, '2026-12-09 08:40:53', NULL),
(204, 'Jókai Mór - A kőszívű ember fiai', 1, '9789630102476', 9, '2026-12-09 08:40:53', NULL),
(205, 'Jókai Mór - A szerelem bolondjai', 1, '9789630102483', 1, '2026-12-09 08:40:53', NULL),
(206, 'Gárdonyi Géza - Isten rabjai', 1, '9789630102490', 3, '2026-12-09 08:40:53', NULL),
(207, 'Gogol - A köpönyeg, Az orr, A revizor', 1, '9789630102506', 14, '2026-12-09 08:40:53', NULL),
(208, 'Golding - Kígyónyelv', 1, '9789630102513', 1, '2026-12-09 08:40:53', NULL),
(209, 'Dan Brown - Digitális erőd', 3, '9789630102520', 2, '2026-12-09 08:40:53', NULL),
(210, 'Burnett - A titkos kert', 9, '9789630102537', 2, '2026-12-09 08:40:53', NULL),
(211, 'Dosztojevszkij - A Karamazov testvérek I.', 1, '9789630102544', 7, '2026-12-09 08:40:53', NULL),
(212, 'Dosztojevszkij - A Karamazov testvérek II.', 1, '9789630102551', 7, '2026-12-09 08:40:53', NULL),
(213, 'Umberto Eco - A rózsa neve', 3, '9789630102568', 9, '2026-12-09 08:40:53', NULL),
(214, 'Balzac - Goriot apó', 1, '9789630102575', 16, '2026-12-09 08:40:53', NULL),
(215, 'Camus - Közöny, A bukás', 1, '9789630102582', 13, '2026-12-09 08:40:53', NULL),
(216, 'Camus - Pestis', 1, '9789630102599', 2, '2026-12-09 08:40:53', NULL),
(217, 'Jane Austen - Büszekség és balítélet', 1, '9789630102605', 1, '2026-12-09 08:40:53', NULL),
(218, 'Jane Austen - A mansfield kastély', 1, '9789630102612', 2, '2026-12-09 08:40:53', NULL),
(219, 'Charlotte Bronte - Jane Eyre', 1, '9789630102629', 2, '2026-12-09 08:40:53', NULL),
(220, 'Emily Bronte - Üvöltő szelek', 1, '9789630102636', 5, '2026-12-09 08:40:53', NULL),
(221, 'Apuleius - Az aranyszamár', 1, '9789630102643', 3, '2026-12-09 08:40:53', NULL),
(222, 'Arany János - Toldi estélje', 21, '9789630102650', 1, '2026-12-09 08:40:53', NULL),
(223, 'Ivo Andric - Magyar Musztafa', 1, '9789630102667', 2, '2026-12-09 08:40:53', NULL),
(224, 'Cervantes - Don Quijote', 1, '9789630102674', 10, '2026-12-09 08:40:53', NULL),
(225, 'Defoe - Robinson Crusoe', 1, '9789630102681', 8, '2026-12-09 08:40:53', NULL),
(226, 'Dosztojevszkij - Bűn és bűnhődés', 1, '9789630102698', 20, '2026-12-09 08:40:53', NULL),
(227, 'Coelho - A fény harcosának kézikönyve', 7, '9789630102704', 1, '2026-12-09 08:40:53', NULL),
(228, 'Coelho - A Zahir', 1, '9789630102711', 1, '2026-12-09 08:40:53', NULL),
(229, 'Coelho - A portobellói boszorkány', 1, '9789630102728', 2, '2026-12-09 08:40:53', NULL),
(230, 'Coelho - Az alkimista', 1, '9789630102735', 2, '2026-12-09 08:40:53', NULL),
(231, 'Csehov - Szakadékban', 1, '9789630102742', 1, '2026-12-09 08:40:53', NULL),
(232, 'Dallos Sándor - Aranyecset', 1, '9789630102759', 2, '2026-12-09 08:40:53', NULL),
(233, 'Dallos Sándor - A nap szerelmese', 1, '9789630102766', 2, '2026-12-09 08:40:53', NULL),
(234, 'Dickens - Dombey és fia I.', 1, '9789630102773', 1, '2026-12-09 08:40:53', NULL),
(235, 'Dickens - Dombey és fia II.', 1, '9789630102780', 1, '2026-12-09 08:40:53', NULL),
(236, 'Dickens - Copperfield Dávid', 1, '9789630102797', 4, '2026-12-09 08:40:53', NULL),
(237, 'Gárdonyi Géza - Egri csillagok', 1, '9789630102803', 19, '2026-12-09 08:40:53', NULL),
(238, 'Gárdonyi Géza - Láthatatlan ember', 1, '9789630102810', 5, '2026-12-09 08:40:53', NULL),
(239, 'Schein Gábor Weöres Sándor', 5, '9789630102827', 2, '2026-12-09 08:40:53', NULL),
(240, 'Szerb Antal emlékezete', 5, '9789630102834', 2, '2026-12-09 08:40:53', NULL),
(241, 'Gárdonyi Géza - Ida regénye', 1, '9789630102841', 1, '2026-12-09 08:40:53', NULL),
(242, 'Flaubert - Bovaryné', 1, '9789630102858', 3, '2026-12-09 08:40:53', NULL),
(243, 'Szerb Antal - Magyar irodalomtörténet', 5, '9789630102865', 4, '2026-12-09 08:40:53', NULL),
(244, 'Szerb Antal - A világirodalom története', 5, '9789630102872', 4, '2026-12-09 08:40:53', NULL),
(245, 'Gál György Sándor - Liszt Ferenc', 5, '9789630102889', 1, '2026-12-09 08:40:53', NULL),
(246, 'Flaubert - Érzelmek iskolája', 1, '9789630102896', 1, '2026-12-09 08:40:53', NULL),
(247, 'Flaubert - Szalambó, elbeszélések', 1, '9789630102902', 1, '2026-12-09 08:40:53', NULL),
(248, 'Fekete István - Tüskevár', 9, '9789630102919', 3, '2026-12-09 08:40:53', NULL),
(249, 'Bölcs mondások könyve', 1, '9789630102926', 1, '2026-12-09 08:40:53', NULL),
(250, 'Elbeszélők a két világháború között I.', 1, '9789630102933', 2, '2026-12-09 08:40:53', NULL),
(251, 'Unger Eco - Szélkiáltó', 1, '9789630102940', 2, '2026-12-09 08:40:53', NULL),
(252, 'Hasek - Svejk I.', 1, '9789630102957', 5, '2026-12-09 08:40:53', NULL),
(253, 'Hasek - Svejk II.', 1, '9789630102964', 5, '2026-12-09 08:40:53', NULL),
(254, 'Gyulai Pál - Egy régi udvarház utolsó gazdája', 1, '9789630102971', 3, '2026-12-09 08:40:53', NULL),
(255, 'Hemingway - Az öreg halász és a tenger', 1, '9789630102988', 1, '2026-12-09 08:40:53', NULL),
(256, 'Hemingway - Búcsú a fegyverektől', 1, '9789630102995', 1, '2026-12-09 08:40:53', NULL),
(257, 'Hawthorne - A skarlát betű', 1, '9789630103008', 3, '2026-12-09 08:40:53', NULL),
(258, 'Hoffman - Az arany virágcserép', 1, '9789630103015', 5, '2026-12-09 08:40:53', NULL),
(259, 'Homérosz - Iliász', 21, '9789630103022', 2, '2026-12-09 08:40:53', NULL),
(260, 'Homérosz - Odüsszeia', 21, '9789630103039', 2, '2026-12-09 08:40:53', NULL),
(261, 'Homéroszi háború', 1, '9789630103046', 1, '2026-12-09 08:40:53', NULL),
(262, 'Honingman - Zohara utazása', 1, '9789630103053', 2, '2026-12-09 08:40:53', NULL),
(263, 'Bohumil Hrabal - Sörgyári capricco', 1, '9789630103060', 3, '2026-12-09 08:40:53', NULL),
(264, 'Kafka - A kastély', 1, '9789630103077', 10, '2026-12-09 08:40:53', NULL),
(265, 'Kalevala', 21, '9789630103084', 2, '2026-12-09 08:40:53', NULL),
(266, 'Karinthy - Így írtok ti', 1, '9789630103091', 3, '2026-12-09 08:40:53', NULL),
(267, 'Karinthy - Az emberke tragédiája', 4, '9789630103107', 2, '2026-12-09 08:40:53', NULL),
(268, 'Karinthy Frigyes - Elbeszélések II.', 1, '9789630103114', 1, '2026-12-09 08:40:53', NULL),
(269, 'Kármán József - Fanni hagyományai', 1, '9789630103121', 10, '2026-12-09 08:40:53', NULL),
(270, 'Országh-Magay-Futász-Kövecses - Angol-magyar', 22, '9789630103138', 10, '2026-12-09 08:40:53', NULL),
(271, 'Magay-Országh - Magyar-angol', 22, '9789630103145', 10, '2026-12-09 08:40:53', NULL),
(272, 'Hamblock-Wessels-Futász - Magyar-angol üzleti nagyszótár', 22, '9789630103152', 2, '2026-12-09 08:40:53', NULL),
(273, 'Szinnyei József - Magyar tájszótár', 22, '9789630103169', 2, '2026-12-09 08:40:53', NULL),
(274, 'Kövecses Zoltán - Magyar-angol kifejezéstár', 22, '9789630103176', 1, '2026-12-09 08:40:53', NULL),
(275, 'Angol-magyar képes szótár', 22, '9789630103183', 1, '2026-12-09 08:40:53', NULL),
(276, 'Magyar értelmező kéziszótár', 22, '9789630103190', 1, '2026-12-09 08:40:53', NULL),
(277, 'Eckhardt-Oláh - Francia-magyar nagyszótár', 22, '9789630103206', 1, '2026-12-09 08:40:53', NULL),
(278, 'Eckhardt-Konrád - Magyar-francia nagyszótár', 22, '9789630103213', 1, '2026-12-09 08:40:53', NULL),
(279, 'Magyar helyesírási szótár', 22, '9789630103220', 37, '2026-12-09 08:40:53', NULL),
(280, 'Idegen szavak és kifejezések szótára', 22, '9789630103237', 3, '2026-12-09 08:40:53', NULL),
(281, 'Magyar szinoníma szótár', 22, '9789630103244', 2, '2026-12-09 08:40:53', NULL),
(282, 'Bárdosi-Szabó: Francia-magyar kéziszótár', 22, '9789630103251', 5, '2026-12-09 08:40:53', NULL),
(283, 'Grimm - Magyar-francia kéziszótár', 22, '9789630103268', 1, '2026-12-09 08:40:53', NULL),
(284, 'Grimm - Francia-magyar kéziszótár', 22, '9789630103275', 1, '2026-12-09 08:40:53', NULL),
(285, 'Eckhardt: Francia-magyar kéziszótár', 22, '9789630103282', 1, '2026-12-09 08:40:53', NULL),
(286, 'Eckhardt: Magyar-francia kéziszótár', 22, '9789630103299', 6, '2026-12-09 08:40:53', NULL),
(287, 'Györkösy: Magyar-latin kéziszótár', 22, '9789630103305', 2, '2026-12-09 08:40:53', NULL),
(288, 'Új magyar lexikon I.', 23, '9789630103312', 2, '2026-12-09 08:40:53', NULL),
(289, 'Új magyar lexikon II.', 23, '9789630103329', 2, '2026-12-09 08:40:53', NULL),
(290, 'Új magyar lexikon III.', 23, '9789630103336', 2, '2026-12-09 08:40:53', NULL),
(291, 'Új magyar lexikon IV.', 23, '9789630103343', 2, '2026-12-09 08:40:53', NULL),
(292, 'Új magyar lexikon V.', 23, '9789630103350', 2, '2026-12-09 08:40:53', NULL),
(293, 'Új magyar lexikon VI.', 23, '9789630103367', 2, '2026-12-09 08:40:53', NULL),
(294, 'Új magyar lexikon VII.', 23, '9789630103374', 2, '2026-12-09 08:40:53', NULL),
(295, 'Új magyar életrajzi lexikon I.', 23, '9789630103381', 1, '2026-12-09 08:40:53', NULL),
(296, 'Új magyar életrajzi lexikon II.', 23, '9789630103398', 1, '2026-12-09 08:40:53', NULL),
(297, 'Új magyar életrajzi lexikon III.', 23, '9789630103404', 1, '2026-12-09 08:40:53', NULL),
(298, 'Új magyar életrajzi lexikon IV.', 23, '9789630103411', 1, '2026-12-09 08:40:53', NULL),
(299, 'Új magyar életrajzi lexikon V.', 23, '9789630103428', 1, '2026-12-09 08:40:53', NULL),
(300, 'Magyar tudós lexikon', 23, '9789630103435', 1, '2026-12-09 08:40:53', NULL),
(301, 'Környezet és természtevédelmi lexikon I.', 23, '9789630103442', 1, '2026-12-09 08:40:53', NULL),
(302, 'Környezet és természtevédelmi lexikon II.', 23, '9789630103459', 1, '2026-12-09 08:40:53', NULL),
(303, 'Larousse enciklopédia I.', 23, '9789630103466', 1, '2026-12-09 08:40:53', NULL),
(304, 'Larousse enciklopédia II.', 23, '9789630103473', 1, '2026-12-09 08:40:53', NULL),
(305, 'Larousse enciklopédia III.', 23, '9789630103480', 1, '2026-12-09 08:40:53', NULL),
(306, 'Akadémiai kislexikon I.', 23, '9789630103497', 1, '2026-12-09 08:40:53', NULL),
(307, 'Akadémiai kislexikon II.', 23, '9789630103503', 1, '2026-12-09 08:40:53', NULL),
(308, 'Magyar nagy lexikon I.', 23, '9789630103510', 1, '2026-12-09 08:40:53', NULL),
(309, 'Magyar nagy lexikon II.', 23, '9789630103527', 1, '2026-12-09 08:40:53', NULL),
(310, 'Magyar nagy lexikon III.', 23, '9789630103534', 1, '2026-12-09 08:40:53', NULL),
(311, 'Magyar nagy lexikon IV.', 23, '9789630103541', 1, '2026-12-09 08:40:53', NULL),
(312, 'Magyar nagy lexikon V.', 23, '9789630103558', 1, '2026-12-09 08:40:53', NULL),
(313, 'Magyar nagy lexikon VI.', 23, '9789630103565', 1, '2026-12-09 08:40:53', NULL),
(314, 'Magyar nagy lexikon VII.', 23, '9789630103572', 1, '2026-12-09 08:40:53', NULL),
(315, 'Magyar nagy lexikon VIII.', 23, '9789630103589', 1, '2026-12-09 08:40:53', NULL),
(316, 'Magyar nagy lexikon IX.', 23, '9789630103596', 1, '2026-12-09 08:40:53', NULL),
(317, 'Magyar nagy lexikon X.', 23, '9789630103602', 1, '2026-12-09 08:40:53', NULL),
(318, 'Magyar nagy lexikon XI.', 23, '9789630103619', 1, '2026-12-09 08:40:53', NULL),
(319, 'Magyar nagy lexikon XII.', 23, '9789630103626', 1, '2026-12-09 08:40:53', NULL),
(320, 'Magyar nagy lexikon XIII.', 23, '9789630103633', 1, '2026-12-09 08:40:53', NULL),
(321, 'Magyar nagy lexikon XIV.', 23, '9789630103640', 1, '2026-12-09 08:40:53', NULL),
(322, 'Magyar nagy lexikon XV.', 23, '9789630103657', 1, '2026-12-09 08:40:53', NULL),
(323, 'Magyar nagy lexikon XVI.', 23, '9789630103664', 1, '2026-12-09 08:40:53', NULL),
(324, 'Magyar nagy lexikon XVII.', 23, '9789630103671', 1, '2026-12-09 08:40:53', NULL),
(325, 'Magyar nagy lexikon XVIII.', 23, '9789630103688', 1, '2026-12-09 08:40:53', NULL),
(326, 'Magyar nagy lexikon XIX.', 23, '9789630103695', 1, '2026-12-09 08:40:53', NULL),
(327, 'Mindentudás egyetem I.', 23, '9789630103701', 1, '2026-12-09 08:40:53', NULL),
(328, 'Mindentudás egyetem II.', 23, '9789630103718', 1, '2026-12-09 08:40:53', NULL),
(329, 'Mindentudás egyetem III.', 23, '9789630103725', 1, '2026-12-09 08:40:53', NULL),
(330, 'Mindentudás egyetem IV.', 23, '9789630103732', 1, '2026-12-09 08:40:53', NULL),
(331, 'Mindentudás egyetem VI.', 23, '9789630103749', 1, '2026-12-09 08:40:53', NULL),
(332, 'Magyar tudománytár I.', 23, '9789630103756', 1, '2026-12-09 08:40:53', NULL),
(333, 'Magyar tudománytár II.', 23, '9789630103763', 1, '2026-12-09 08:40:53', NULL),
(334, 'Magyar tudománytár III.', 23, '9789630103770', 1, '2026-12-09 08:40:53', NULL),
(335, 'Magyar tudománytár IV.', 23, '9789630103787', 1, '2026-12-09 08:40:53', NULL),
(336, 'Magyar tudománytár V.', 23, '9789630103794', 1, '2026-12-09 08:40:53', NULL),
(337, 'Képes világatlasz - Readers\' Digest', 23, '9789630103800', 1, '2026-12-09 08:40:53', NULL),
(338, 'Nyelvek világatlasza', 23, '9789630103817', 1, '2026-12-09 08:40:53', NULL),
(339, '1000 jelkép a művészetek és a mitológia világából', 23, '9789630103824', 1, '2026-12-09 08:40:53', NULL),
(340, '1000 markológép és más építőgépek', 23, '9789630103831', 1, '2026-12-09 08:40:53', NULL),
(341, 'Történelmi kronológia általános és középiskolások számára', 5, '9789630103848', 1, '2026-12-09 08:40:53', NULL),
(342, 'Teherautók enciklopédiája', 23, '9789630103855', 1, '2026-12-09 08:40:53', NULL),
(343, 'Magyar dialektológia - szerkesztette Kiss Jenő', 23, '9789630103862', 2, '2026-12-09 08:40:53', NULL),
(344, 'Aforizmák aranykönyve I. - Kurcz György', 23, '9789630103879', 1, '2026-12-09 08:40:53', NULL),
(345, 'Aforizmák aranykönyve II. - Kurcz György', 23, '9789630103886', 2, '2026-12-09 08:40:53', NULL),
(346, 'Dunaújváros története', 5, '9789630103893', 1, '2026-12-09 08:40:53', NULL),
(347, 'Képes Biblia gyermekeknek', 19, '9789630103909', 2, '2026-12-09 08:40:53', NULL),
(348, 'Képes világtörténelem', 5, '9789630103916', 1, '2026-12-09 08:40:53', NULL),
(349, 'A világ története', 5, '9789630103923', 1, '2026-12-09 08:40:53', NULL),
(350, 'Történelmi emlékhelyek A-Z-ig', 5, '9789630103930', 1, '2026-12-09 08:40:53', NULL),
(351, 'Magyarország építészetének története', 5, '9789630103947', 2, '2026-12-09 08:40:53', NULL),
(352, 'Történelmi arcképek', 5, '9789630103954', 1, '2026-12-09 08:40:53', NULL),
(353, 'Hawking - A világegyetem dióhéjban', 5, '9789630103961', 1, '2026-12-09 08:40:53', NULL),
(354, 'Történelmi világatlasz', 5, '9789630103978', 2, '2026-12-09 08:40:53', NULL),
(355, 'Képes világatlasz gyermekeknek', 23, '9789630103985', 2, '2026-12-09 08:40:53', NULL),
(356, 'Földrajzi világatlasz (új kiadás - Cartographia)', 23, '9789630103992', 1, '2026-12-09 08:40:53', NULL),
(357, 'Nagy képes földrajzi világatlasz', 23, '9789630104005', 2, '2026-12-09 08:40:53', NULL),
(358, 'A természet enciklopédiája (Novum)', 23, '9789630104012', 2, '2026-12-09 08:40:53', NULL),
(359, 'Az emberi test atlasza', 23, '9789630104029', 1, '2026-12-09 08:40:53', NULL),
(360, 'Bankkártya enciklopédia a kezdetektől napjainkig', 23, '9789630104036', 1, '2026-12-09 08:40:53', NULL),
(361, 'Értékőrző Magyarország (Nemzeti parkok, Világörökség)', 23, '9789630104043', 2, '2026-12-09 08:40:53', NULL),
(362, 'Titkok és rejtélyek', 23, '9789630104050', 2, '2026-12-09 08:40:53', NULL);

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `borrowings`
--

CREATE TABLE `borrowings` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `book_id` int(11) NOT NULL,
  `borrow_date` datetime NOT NULL DEFAULT current_timestamp(),
  `return_date` datetime DEFAULT NULL,
  `book_condition` enum('good','damaged','incomplete','lost') DEFAULT NULL,
  `borrow_status` tinyint(1) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `genres`
--

CREATE TABLE `genres` (
  `id` int(11) NOT NULL,
  `name` varchar(200) NOT NULL,
  `type_id` int(11) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- A tábla adatainak kiíratása `genres`
--

INSERT INTO `genres` (`id`, `name`, `type_id`, `created_at`, `updated_at`) VALUES
(1, 'Költészet', 1, '2026-12-09 08:40:52', '2026-12-09 08:41:58'),
(2, 'Szótár', 6, '2026-12-09 08:40:52', '2026-12-09 08:41:58'),
(3, 'Lexikon és atlasz', 2, '2026-12-09 08:40:52', '2026-12-09 08:41:58');

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `types`
--

CREATE TABLE `types` (
  `id` int(11) NOT NULL,
  `name` varchar(200) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- A tábla adatainak kiíratása `types`
--

INSERT INTO `types` (`id`, `name`, `created_at`, `updated_at`) VALUES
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
-- Tábla szerkezet ehhez a táblához `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `email` varchar(254) NOT NULL,
  `password` varchar(255) NOT NULL,
  `type` varchar(20) NOT NULL,
  `membership` tinyint(1) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- A tábla adatainak kiíratása `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`, `type`, `membership`, `created_at`, `updated_at`) VALUES
(1, 'Juhász Gergely', 'gergelyjuhasz46@gmail.com', '$2a$12$UvexogQK/uqNszXRK7ftgONY.rWGnISLxZGvPNnnueiAypjUA6ZGK', 'A', 0, '2026-11-09 12:09:57', '2026-12-08 11:20:55');

--
-- Indexek a kiírt táblákhoz
--

--
-- A tábla indexei `books`
--
ALTER TABLE `books`
  ADD PRIMARY KEY (`id`);

--
-- A tábla indexei `borrowings`
--
ALTER TABLE `borrowings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `book_id` (`book_id`);

--
-- A tábla indexei `genres`
--
ALTER TABLE `genres`
  ADD PRIMARY KEY (`id`);

--
-- A tábla indexei `types`
--
ALTER TABLE `types`
  ADD PRIMARY KEY (`id`);

--
-- A tábla indexei `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- A kiírt táblák AUTO_INCREMENT értéke
--

--
-- AUTO_INCREMENT a táblához `books`
--
ALTER TABLE `books`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=363;

--
-- AUTO_INCREMENT a táblához `borrowings`
--
ALTER TABLE `borrowings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT a táblához `genres`
--
ALTER TABLE `genres`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT a táblához `types`
--
ALTER TABLE `types`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT a táblához `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Megkötések a kiírt táblákhoz
--

--
-- Megkötések a táblához `borrowings`
--
ALTER TABLE `borrowings`
  ADD CONSTRAINT `fk_borrowings_books` FOREIGN KEY (`book_id`) REFERENCES `books` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_borrowings_users` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
