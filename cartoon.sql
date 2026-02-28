-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Dec 13, 2025 at 10:31 AM
-- Server version: 9.1.0
-- PHP Version: 8.3.14

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `cartoon`
--

-- --------------------------------------------------------

--
-- Table structure for table `images`
--

DROP TABLE IF EXISTS `images`;
CREATE TABLE IF NOT EXISTS `images` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `original` varchar(300) DEFAULT NULL,
  `cartoon` varchar(300) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`)
) ENGINE=MyISAM AUTO_INCREMENT=101 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `images`
--

INSERT INTO `images` (`id`, `user_id`, `original`, `cartoon`) VALUES
(19, 1, '8c3bba72d1fd4a80adefcdb0dc9d82d5_arnold.jpg', 'cartoon_8c3bba72d1fd4a80adefcdb0dc9d82d5_arnold.jpg'),
(18, 1, 'df8e4c0b58964230a645966e67461b57_ironman.jpg', 'cartoon_df8e4c0b58964230a645966e67461b57_ironman.jpg'),
(15, 1, 'ece3649724ef4bd9bae1ef994c34bac2_john cena.jpg', 'cartoon_ece3649724ef4bd9bae1ef994c34bac2_john cena.jpg'),
(16, 1, '5f774acdb0ec40b7b3065491c4cc93a4_johncena.jpg', 'cartoon_5f774acdb0ec40b7b3065491c4cc93a4_johncena.jpg'),
(17, 1, 'b80c8acad1ab4c55bf0e839b40c351d3_ironman.jpg', 'cartoon_b80c8acad1ab4c55bf0e839b40c351d3_ironman.jpg'),
(11, 1, 'da2862fdc211406fa0cbb09859726482_ironman.jpg', 'cartoon_da2862fdc211406fa0cbb09859726482_ironman.jpg'),
(12, 1, '97289c1849b44a1faad441f33d1b1a20_ironman.jpg', 'cartoon_97289c1849b44a1faad441f33d1b1a20_ironman.jpg'),
(13, 1, 'f5fae76aa1654649a8b1b59126fe7a96_12651293-f55f-4161-acc0-d6b34030e5d7-1745246144697-compressed.png', 'cartoon_f5fae76aa1654649a8b1b59126fe7a96_12651293-f55f-4161-acc0-d6b34030e5d7-1745246144697-compressed.png'),
(14, 1, '5476b3ab32fc449c905ac9c5592bf6b7_briyani.jpeg', 'cartoon_5476b3ab32fc449c905ac9c5592bf6b7_briyani.jpeg'),
(9, 1, 'f10fbdcc400046858bb60d3b3acf794d_Gemini_Generated_Image_75sldb75sldb75sl.png', 'cartoon_f10fbdcc400046858bb60d3b3acf794d_Gemini_Generated_Image_75sldb75sldb75sl.png'),
(10, 1, '5c2709c3ecb24f27b729a91423f74381_Gemini_Generated_Image_75sldb75sldb75sl.png', 'cartoon_5c2709c3ecb24f27b729a91423f74381_Gemini_Generated_Image_75sldb75sldb75sl.png'),
(20, 1, '6225e2d613ce4f00b3d5eb361bf40a13_arnold.jpg', 'cartoon_6225e2d613ce4f00b3d5eb361bf40a13_arnold.jpg'),
(21, 1, 'ea450c89310e4f7b91d2132bec98dec1_rolls royce.jpg', 'cartoon_ea450c89310e4f7b91d2132bec98dec1_rolls royce.jpg'),
(22, 1, '6ce7eeefe64940cfa713993d90dafbc0_bmw car.jpg', 'cartoon_6ce7eeefe64940cfa713993d90dafbc0_bmw car.jpg'),
(23, 1, '8315f51d4bf84ad59caf00fd39adf7f9_ajithkumar.jpg', 'cartoon_8315f51d4bf84ad59caf00fd39adf7f9_ajithkumar.jpg'),
(24, 1, '61c548afcd554017a5427492ffd380da_ducati.jpg', 'cartoon_61c548afcd554017a5427492ffd380da_ducati.jpg'),
(25, 1, '8b04fec9e0bc4b3e8c39f9212367f0c0_ram.jpg', 'cartoon_8b04fec9e0bc4b3e8c39f9212367f0c0_ram.jpg'),
(26, 1, '5e2f7d994c0f4ba2add75eb6594f1ca3_ram god.jpg', 'cartoon_5e2f7d994c0f4ba2add75eb6594f1ca3_ram god.jpg'),
(27, 1, 'cf906ce865e94199875228ae623b4dcb_ramar.jpg', 'cartoon_cf906ce865e94199875228ae623b4dcb_ramar.jpg'),
(28, 1, 'e4fb4dea38514bd2be9dc4fd5ecdb8e0_raman.jpg', 'cartoon_e4fb4dea38514bd2be9dc4fd5ecdb8e0_raman.jpg'),
(29, 1, '708bca7edcea44b99cfed066fa9dc3f2_sivan and parvathy.jpg', 'cartoon_708bca7edcea44b99cfed066fa9dc3f2_sivan and parvathy.jpg'),
(30, 1, '97e7b7dd8f5c4a75aa7096512353fe96_tvs.jpg', 'cartoon_97e7b7dd8f5c4a75aa7096512353fe96_tvs.jpg'),
(31, 1, '1d127654568542c984f873fa4b018a56_vikram.jpg', 'cartoon_1d127654568542c984f873fa4b018a56_vikram.jpg'),
(32, 2, '1e4b2bdc46d9467d8e711eb6a129d444_vikram.jpg', 'cartoon_1e4b2bdc46d9467d8e711eb6a129d444_vikram.jpg'),
(33, 2, '7d09b1779f6d46aead1bc7d1fd93c3f3_ironman.jpg', 'cartoon_7d09b1779f6d46aead1bc7d1fd93c3f3_ironman.jpg'),
(34, 2, 'b71fba454c834c549f97142add0ddccd_apple.jpeg', 'cartoon_b71fba454c834c549f97142add0ddccd_apple.jpeg'),
(35, 2, 'b40b704dc9dc4820874ddf8dc0e71d68_Tom Cruise.jpg', 'cartoon_b40b704dc9dc4820874ddf8dc0e71d68_Tom Cruise.jpg'),
(36, 2, '4cf7f074a6d74ba882f1f85c28a6c654_Tom Cruise.jpg', 'cartoon_4cf7f074a6d74ba882f1f85c28a6c654_Tom Cruise.jpg'),
(37, 2, 'b1ba7db05d44470da8eeb459e65cff50_tom.jpg', 'cartoon_b1ba7db05d44470da8eeb459e65cff50_tom.jpg'),
(38, 2, '17049360ae514ff68fc5231911e47e5e_tom.jpg', 'cartoon_17049360ae514ff68fc5231911e47e5e_tom.jpg'),
(39, 2, 'd5dbaab59ecf42fdaf1639e302e532bd_tom.jpg', 'cartoon_d5dbaab59ecf42fdaf1639e302e532bd_tom.jpg'),
(40, 2, 'e42703302f264e0488ecac44275241b0_tom.jpg', 'cartoon_e42703302f264e0488ecac44275241b0_tom.jpg'),
(41, 2, '3ac3fed356334938beff449a0407e580_vikram.jpg', 'cartoon_3ac3fed356334938beff449a0407e580_vikram.jpg'),
(42, 2, '43bc71fdb69d49b99212e3a5cb8ef477_vikram.jpg', 'cartoon_43bc71fdb69d49b99212e3a5cb8ef477_vikram.jpg'),
(43, 2, '4fe693a739a34ae8bb9eecaa0005acab_vikram.jpg', 'cartoon_4fe693a739a34ae8bb9eecaa0005acab_vikram.jpg'),
(44, 2, '691dd2d0af904c8da63a50cb1eec377d_rollsroyce.jpg', 'cartoon_691dd2d0af904c8da63a50cb1eec377d_rollsroyce.jpg'),
(45, 5, 'e7647deb311d4101877b9bea93e11249_vikram.jpg', 'cartoon_e7647deb311d4101877b9bea93e11249_vikram.jpg'),
(46, 5, '6e763061b097428694f3d2541a72ea3e_1.jpeg', 'cartoon_6e763061b097428694f3d2541a72ea3e_1.jpeg'),
(47, 2, '8b6d6d4f740e467ca00bc58b8512ca5d_vikram.jpg', 'cartoon_8b6d6d4f740e467ca00bc58b8512ca5d_vikram.jpg'),
(48, 5, '9a24a768c34b47719fabfbef9f5f8e39_WhatsApp_Image_2025-11-01_at_17.58.33.jpeg', 'cartoon_9a24a768c34b47719fabfbef9f5f8e39_WhatsApp_Image_2025-11-01_at_17.58.33.jpeg'),
(54, 8, 'ef63c9c5fa4e4aa096ac80d8f0c50503_ajithkumar.jpg', 'cartoon_ef63c9c5fa4e4aa096ac80d8f0c50503_ajithkumar.jpg'),
(53, 8, '03c44235a3c3422f8e53d39c0d51a0ec_vijay.jpg', 'cartoon_03c44235a3c3422f8e53d39c0d51a0ec_vijay.jpg'),
(62, 7, 'f3f4dc3605f447acac9a4a2b2f8e1389_Taylor Swift.jpg', 'cartoon_f3f4dc3605f447acac9a4a2b2f8e1389_Taylor Swift.jpg'),
(57, 8, '8934d25729ee4b939e49ef1e0b0ea2dc_vikram.jpg', 'cartoon_8934d25729ee4b939e49ef1e0b0ea2dc_vikram.jpg'),
(61, 7, '78f998d2110f4315a0b08b7d5906d1a9_seeds.jpg', 'cartoon_78f998d2110f4315a0b08b7d5906d1a9_seeds.jpg'),
(60, 8, '5d4852fa1e884e2b9185d6ec40789458_johncena.jpg', 'cartoon_5d4852fa1e884e2b9185d6ec40789458_johncena.jpg'),
(69, 7, '30b979dfabb44a7dae2927920e320443_ironman.jpg', 'cartoon_30b979dfabb44a7dae2927920e320443_ironman.jpg'),
(72, 7, 'ab1b665aadef4906afc64a4ca4fea49a_vijay.jpg', 'cartoon_ab1b665aadef4906afc64a4ca4fea49a_vijay.jpg'),
(67, 7, 'e44cbe72af2843359f9a8183a288c847_loki.jpg', 'cartoon_e44cbe72af2843359f9a8183a288c847_loki.jpg'),
(68, 7, '157e9c73e5ea467ca9cf2ca015fa8690_naruto.jpg', 'cartoon_157e9c73e5ea467ca9cf2ca015fa8690_naruto.jpg'),
(74, 7, '94fdd816a6044312b427a6a93ef67e90_ilayathalapathy vijay.jpg', 'cartoon_94fdd816a6044312b427a6a93ef67e90_ilayathalapathy vijay.jpg'),
(75, 7, 'd7a64523abf14df48c39da9fc7c358a7_ajithkumar.jpg', 'cartoon_d7a64523abf14df48c39da9fc7c358a7_ajithkumar.jpg'),
(76, 7, 'cac68010aa424dfbaf7249626bbe4585_rollsroyce.jpg', 'cartoon_cac68010aa424dfbaf7249626bbe4585_rollsroyce.jpg'),
(77, 7, '0ca50ab7e3ef4c37bc0ddbccdc6699f5_Tom Cruise.jpg', 'cartoon_0ca50ab7e3ef4c37bc0ddbccdc6699f5_Tom Cruise.jpg'),
(78, 7, 'd35ba6053c0e461db6275273a61c8db4_arnold.jpg', 'cartoon_d35ba6053c0e461db6275273a61c8db4_arnold.jpg'),
(79, 7, '24ee79f99a9240ed94378c42e56acfdd_sideimage.png', 'cartoon_24ee79f99a9240ed94378c42e56acfdd_sideimage.png'),
(80, 7, '2123f239ae7143dbac8ca8c92e3563c2_sideimage1-removebg-preview.png', 'cartoon_2123f239ae7143dbac8ca8c92e3563c2_sideimage1-removebg-preview.png'),
(91, 9, '5c50f06c209e46f090b1f7cd032bc9fa_bmw.jpg', 'cartoon_5c50f06c209e46f090b1f7cd032bc9fa_bmw.jpg'),
(82, 9, '50fbc2c7908245979d0f951ff72a6f5e_hulk.jpg', 'cartoon_50fbc2c7908245979d0f951ff72a6f5e_hulk.jpg'),
(83, 9, '6e66b7b5c50b41cfadd5f97fa5db0aeb_vijay.jpg', 'cartoon_6e66b7b5c50b41cfadd5f97fa5db0aeb_vijay.jpg'),
(84, 9, 'dada041a7fdc4626857200e889a2ded8_ajith.jpg', 'cartoon_dada041a7fdc4626857200e889a2ded8_ajith.jpg'),
(92, 9, 'bb0f5a85031c4e89a8e4f7ca714b1477_nature.jpg', 'cartoon_bb0f5a85031c4e89a8e4f7ca714b1477_nature.jpg'),
(86, 9, '362117030af24709b26df1a09905e5bc_vikram actor.jpg', 'cartoon_362117030af24709b26df1a09905e5bc_vikram actor.jpg'),
(87, 9, '73e6e1d4cd184d7bbb8c2e2ed795b297_ironman.jpg', 'cartoon_73e6e1d4cd184d7bbb8c2e2ed795b297_ironman.jpg'),
(96, 9, '45e56e05bf8e4e16a1f947db31b02b70_superstar rajinikanth.jpg', 'cartoon_45e56e05bf8e4e16a1f947db31b02b70_superstar rajinikanth.jpg'),
(94, 9, 'c05487be302a4ef99e27b7d3025a7c3b_chiyan vikram.jpg', 'cartoon_c05487be302a4ef99e27b7d3025a7c3b_chiyan vikram.jpg'),
(97, 9, 'a8101dd1f0a94ebeb51145f30b420715_rajinikanth.jpg', 'cartoon_a8101dd1f0a94ebeb51145f30b420715_rajinikanth.jpg'),
(100, 9, 'ffe19df0782e41d6a25a59019375e7ef_nature.jpg', 'cartoon_ffe19df0782e41d6a25a59019375e7ef_nature.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
CREATE TABLE IF NOT EXISTS `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(150) NOT NULL,
  `password` varchar(150) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=MyISAM AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `password`) VALUES
(8, 'vikram', '456123'),
(9, 'ironman', '456123'),
(6, 'admin', '456123'),
(7, 'rams', '456123');
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
