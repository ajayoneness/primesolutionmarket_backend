-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 30, 2023 at 07:33 AM
-- Server version: 10.4.27-MariaDB
-- PHP Version: 7.4.33

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `primesolutionmarket`
--

-- --------------------------------------------------------

--
-- Table structure for table `about_us`
--

CREATE TABLE `about_us` (
  `id` int(11) NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `sub_heading` text DEFAULT NULL,
  `description` text DEFAULT NULL,
  `image` text DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `about_us`
--

INSERT INTO `about_us` (`id`, `title`, `sub_heading`, `description`, `image`, `status`, `createdAt`, `updatedAt`) VALUES
(1, 'updated about us', 'updatded sub', 'updatde description', 'lenovo 8.jpg', 1, '2023-01-16 09:07:23', '2023-01-16 09:14:19');

-- --------------------------------------------------------

--
-- Table structure for table `contact_us`
--

CREATE TABLE `contact_us` (
  `id` int(11) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `city` varchar(255) DEFAULT NULL,
  `country` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `subject` varchar(255) DEFAULT NULL,
  `message` text DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `contact_us`
--

INSERT INTO `contact_us` (`id`, `name`, `city`, `country`, `email`, `subject`, `message`, `status`, `createdAt`, `updatedAt`) VALUES
(1, 'Geeta', NULL, 'Bhopal', 'geeta.kori@gmail.com', 'registration', 'I want to add my company', 1, '2022-12-09 13:20:09', '2022-12-09 13:20:09'),
(3, 'Geeta', 'bhopal', 'india', 'geeta@gmail.com', 'registration', 'I want to add my company', 0, '2022-12-09 13:21:21', '2022-12-09 13:23:37');

-- --------------------------------------------------------

--
-- Table structure for table `shops`
--

CREATE TABLE `shops` (
  `id` int(11) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `businessName` varchar(255) DEFAULT NULL,
  `area` varchar(255) DEFAULT NULL,
  `since` datetime(6) DEFAULT NULL,
  `number` int(11) DEFAULT NULL,
  `city` varchar(255) DEFAULT NULL,
  `pincode` int(11) DEFAULT NULL,
  `categoryId` int(11) DEFAULT NULL,
  `userId` int(11) DEFAULT NULL,
  `img` text DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `shop_categories`
--

CREATE TABLE `shop_categories` (
  `id` int(11) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `userId` int(11) DEFAULT NULL,
  `img` text DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `shop_categories`
--

INSERT INTO `shop_categories` (`id`, `name`, `userId`, `img`, `status`, `createdAt`, `updatedAt`) VALUES
(1, 'updated category', 2, 'lenovo 6.jpg', 1, '2022-12-09 13:31:55', '2022-12-09 13:34:39');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `role` int(11) DEFAULT 2,
  `phone` bigint(11) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `profile_img` varchar(255) DEFAULT NULL,
  `email_otp` varchar(255) DEFAULT NULL,
  `resetPasswordExpires` varchar(255) DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `password`, `role`, `phone`, `email`, `profile_img`, `email_otp`, `resetPasswordExpires`, `status`, `createdAt`, `updatedAt`) VALUES
(1, 'geetakorik', '$2a$10$UgOosO/H4sAu3AOlxwUQgurcVgOO8jy2RNGLX1nczsZ0k..wTYuAy', 2, 1234569874, 'programmingbit63@gmail.com', 'lenovo 6.jpg', '6814', '1670952928468', 1, '2022-12-02 09:34:33', '2022-12-13 16:35:28'),
(2, 'geetaS', '$2a$10$QO/ejOpWKqVCJTPdEZPdk.Ez1vQ8pGkKh3ljxt6kGj8Z/tixgkNCW', 2, NULL, 'g@gmail.com', NULL, NULL, NULL, 1, '2022-12-02 09:44:42', '2022-12-02 09:44:42'),
(3, 'geetaS', '$2a$10$OtDyX3gVMNZ6xMDPg5npZeYGM8cwZxGNzvNhTZhBqLbLmw3FLdDqu', 2, NULL, 'gk@gmail.com', NULL, NULL, NULL, 1, '2022-12-02 09:47:09', '2022-12-02 09:47:09'),
(4, 'geetaS', '$2a$10$ATZRC13xS/qoVYCS1Nq9quuVaE0lJZtIBzlsbHGoFmHGy7lh5cNVe', 2, NULL, 'gkk@gmail.com', NULL, NULL, NULL, 1, '2022-12-02 09:48:55', '2022-12-02 09:48:55'),
(5, 'geetaS', '$2a$10$n3dwBjHDy/sTdQdwjDFW8uwEcKfFmCEeje9em9I6imdZJ9oLLvD02', 2, NULL, 'gkok@gmail.com', 'Lenovo 1.jpg', NULL, NULL, 1, '2022-12-02 09:50:08', '2022-12-02 09:50:08'),
(6, 'geetaS', '$2a$10$LLLn/SKFGgUWB924C1gejeT8A.TRZyCCMxT6anbhI6u/g49JrIUEy', 2, NULL, 'gkook@gmail.com', 'Lenovo 1.jpg', NULL, NULL, 1, '2022-12-02 09:50:56', '2022-12-02 09:50:57'),
(7, 'geeta', '$2a$10$Ln8qVlkNU50AUuGfBMLL3evFfPWAm6othfviwl.UFFv3l3biso/i.', 2, NULL, 'geeta@gmail.com', NULL, NULL, NULL, 1, '2022-12-10 17:06:34', '2022-12-10 17:06:34'),
(8, 'geeta', '$2a$10$fPdSxP620IRya.GBMlyFqO/2y9ZGVwJFWzbtqBsUAzPS4tTGT5As2', 2, NULL, 'geetakori@gmail.com', NULL, NULL, NULL, 1, '2023-01-04 15:12:00', '2023-01-04 15:12:00'),
(9, 'geeta', '$2a$10$wdfrt5v.bAFXssty7yMpP.IlWnh3a1aWneFKjmMjZQnmr2Tgm1pye', 2, NULL, 'geetakori123@gmail.com', NULL, NULL, NULL, 1, '2023-01-04 15:13:25', '2023-01-04 15:13:25'),
(10, 'geeta', '$2a$10$wdfrt5v.bAFXssty7yMpP.IlWnh3a1aWneFKjmMjZQnmr2Tgm1pye', 2, NULL, 'geetakori12@mail.com', NULL, NULL, NULL, 1, '2023-01-04 15:13:52', '2023-01-04 15:13:52'),
(11, 'geeta', '$2a$10$wdfrt5v.bAFXssty7yMpP.IlWnh3a1aWneFKjmMjZQnmr2Tgm1pye', 2, NULL, 'geetakori12@yahoo.co.in', NULL, NULL, NULL, 1, '2023-01-04 15:14:49', '2023-01-04 15:14:49'),
(12, 'geeta', '$2a$10$wdfrt5v.bAFXssty7yMpP.IlWnh3a1aWneFKjmMjZQnmr2Tgm1pye', 2, NULL, 'geetakori2@mail.com', NULL, NULL, NULL, 1, '2023-01-04 15:15:53', '2023-01-04 15:15:53'),
(13, 'geeta', '$2a$10$vPJJHafx8oKECFSJq4JKue91htyHsv2Kwj9.c9pKtMN2Bv.XAGDw6', 2, NULL, 'geetakoi2@mail.com', NULL, NULL, NULL, 1, '2023-01-04 15:17:38', '2023-01-04 15:17:38'),
(14, 'geeta', '$2a$10$V.JShQthtblOKP1ifMXk6eZ2msPfVOUL2EwlXyJkuR93NGNOnNSoS', 2, NULL, 'geetaki2@mail.com', NULL, NULL, NULL, 1, '2023-01-04 15:18:31', '2023-01-04 15:18:31'),
(15, 'geeta', '$2a$10$tSH2IcRu2B0gG/B6Lu2i.eNzj8Jtmr2yxgcBB6yyVanqWgft4ORlC', 2, NULL, 'getaki2@mail.com', NULL, NULL, NULL, 1, '2023-01-04 15:18:54', '2023-01-04 15:18:54'),
(16, 'geeta', '$2a$10$tSH2IcRu2B0gG/B6Lu2i.eNzj8Jtmr2yxgcBB6yyVanqWgft4ORlC', 2, NULL, 'getaki2w@org.com', NULL, NULL, NULL, 1, '2023-01-04 15:19:23', '2023-01-04 15:19:23'),
(17, 'geeta', '$2a$10$/1FN9LbP0YZd8nQdmpg4.Ogu/qMcMNFmKxM8twYBg7Q/BPHYi2cHu', 2, NULL, 'getakddi2w@yahoo.com', NULL, NULL, NULL, 1, '2023-01-04 15:21:16', '2023-01-04 15:21:16'),
(18, 'geeta', '$2a$10$/1FN9LbP0YZd8nQdmpg4.Ogu/qMcMNFmKxM8twYBg7Q/BPHYi2cHu', 2, NULL, 'getakdwdi2w@yahoo0.com', NULL, NULL, NULL, 1, '2023-01-04 15:21:33', '2023-01-04 15:21:33'),
(19, 'geeta', '$2a$10$/1FN9LbP0YZd8nQdmpg4.Ogu/qMcMNFmKxM8twYBg7Q/BPHYi2cHu', 2, NULL, 'geetakori@ipangram.com', NULL, NULL, NULL, 1, '2023-01-04 15:22:48', '2023-01-04 15:22:48'),
(20, 'geeta', '$2a$10$/1FN9LbP0YZd8nQdmpg4.Ogu/qMcMNFmKxM8twYBg7Q/BPHYi2cHu', 2, NULL, 'geetakori@ram.com', NULL, NULL, NULL, 1, '2023-01-04 15:25:52', '2023-01-04 15:25:52'),
(21, 'geeta', '$2a$10$/1FN9LbP0YZd8nQdmpg4.Ogu/qMcMNFmKxM8twYBg7Q/BPHYi2cHu', 2, NULL, 'geeta.kori@nectarinfotel.com', NULL, NULL, NULL, 1, '2023-01-04 15:26:18', '2023-01-04 15:26:18'),
(22, 'geeta', '$2a$10$/1FN9LbP0YZd8nQdmpg4.Ogu/qMcMNFmKxM8twYBg7Q/BPHYi2cHu', 2, NULL, 'gkori1996@gmail.com', NULL, NULL, NULL, 1, '2023-01-04 15:27:18', '2023-01-04 15:27:18'),
(23, 'geeta', '$2a$10$/1FN9LbP0YZd8nQdmpg4.Ogu/qMcMNFmKxM8twYBg7Q/BPHYi2cHu', 2, NULL, 'gttt@aapoon.com', NULL, NULL, NULL, 1, '2023-01-04 15:49:08', '2023-01-04 15:49:08'),
(24, 'geeta', '$2a$10$/1FN9LbP0YZd8nQdmpg4.Ogu/qMcMNFmKxM8twYBg7Q/BPHYi2cHu', 2, NULL, 'nagasaikarri@aapoon.net', NULL, NULL, NULL, 1, '2023-01-04 15:49:57', '2023-01-04 15:49:57'),
(25, 'geeta', '$2a$10$/1FN9LbP0YZd8nQdmpg4.Ogu/qMcMNFmKxM8twYBg7Q/BPHYi2cHu', 2, NULL, 'nagasaikarri@aapoon.com', NULL, NULL, NULL, 1, '2023-01-04 15:51:40', '2023-01-04 15:51:40'),
(26, 'geeta', '$2a$10$/1FN9LbP0YZd8nQdmpg4.Ogu/qMcMNFmKxM8twYBg7Q/BPHYi2cHu', 2, NULL, 'nagasai@aapoon.net', NULL, NULL, NULL, 1, '2023-01-04 15:52:42', '2023-01-04 15:52:42'),
(27, 'geeta', '$2a$10$/1FN9LbP0YZd8nQdmpg4.Ogu/qMcMNFmKxM8twYBg7Q/BPHYi2cHu', 2, NULL, 'nagasai.karri@nectarinfotel.com', NULL, NULL, NULL, 1, '2023-01-04 15:59:26', '2023-01-04 15:59:26'),
(28, 'geeta', '$2a$10$/1FN9LbP0YZd8nQdmpg4.Ogu/qMcMNFmKxM8twYBg7Q/BPHYi2cHu', 2, NULL, 'neha.jha@nectarinfotel.com', NULL, NULL, NULL, 1, '2023-01-04 16:00:10', '2023-01-04 16:00:10'),
(29, 'geeta', '$2a$10$gkMa3f7CJCa0KcTcjwwwT.ThwRBz/072fRsv4U.oyx/B8vQIM.5hi', 2, NULL, 'bharkhasharma@nectarinfotel.com', NULL, NULL, NULL, 1, '2023-01-04 17:31:11', '2023-01-04 17:31:11'),
(30, 'geeta', '$2a$10$e679wGwVEkaBnvzCO30nluXVkITNVfVBiIUXJwdjZFcCVKJ2XlE3y', 2, NULL, 'bharkhsharma@nectarinfotel.com', NULL, NULL, NULL, 1, '2023-01-04 17:31:49', '2023-01-04 17:31:49'),
(32, 'geeta', '$2a$10$EVUxMLttszgzF8KRXYTobOo9CL/jwiaGx2XwobPFnFm2BaDM5XohK', 2, NULL, 'nagasaikarriaapoon@gmail.com', NULL, NULL, NULL, 1, '2023-01-05 05:34:07', '2023-01-05 05:34:07');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `about_us`
--
ALTER TABLE `about_us`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `contact_us`
--
ALTER TABLE `contact_us`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `shops`
--
ALTER TABLE `shops`
  ADD PRIMARY KEY (`id`),
  ADD KEY `categoryId` (`categoryId`),
  ADD KEY `userId` (`userId`);

--
-- Indexes for table `shop_categories`
--
ALTER TABLE `shop_categories`
  ADD PRIMARY KEY (`id`),
  ADD KEY `userId` (`userId`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `about_us`
--
ALTER TABLE `about_us`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `contact_us`
--
ALTER TABLE `contact_us`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `shops`
--
ALTER TABLE `shops`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `shop_categories`
--
ALTER TABLE `shop_categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `shops`
--
ALTER TABLE `shops`
  ADD CONSTRAINT `shops_ibfk_1` FOREIGN KEY (`categoryId`) REFERENCES `shop_categories` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `shops_ibfk_2` FOREIGN KEY (`userId`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `shop_categories`
--
ALTER TABLE `shop_categories`
  ADD CONSTRAINT `shop_categories_ibfk_1` FOREIGN KEY (`userId`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
