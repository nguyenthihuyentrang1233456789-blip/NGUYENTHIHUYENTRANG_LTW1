-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 09, 2026 at 08:27 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `nguyenthihuyentrang_mydb1`
--

-- --------------------------------------------------------

--
-- Table structure for table `courses`
--

CREATE TABLE `courses` (
  `id` int(11) NOT NULL,
  `course_code` varchar(20) NOT NULL,
  `course_name` varchar(100) NOT NULL,
  `credits` int(11) NOT NULL,
  `tuition_fee` decimal(10,0) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `courses`
--

INSERT INTO `courses` (`id`, `course_code`, `course_name`, `credits`, `tuition_fee`, `created_at`) VALUES
(1, 'PHP101', 'PHP MySQL', 3, 2700000, '2026-12-09 06:59:48'),
(3, 'DB301', 'Cơ sở dữ liệu', 3, 2200000, '2026-12-09 06:59:48'),
(4, 'JAVA101', 'Lập trình Java', 4, 3000000, '2026-12-09 06:59:48'),
(5, 'NET201', '.NET C#', 3, 2800000, '2026-12-09 06:59:48');

-- --------------------------------------------------------

--
-- Table structure for table `studens`
--

CREATE TABLE `studens` (
  `id` int(11) NOT NULL,
  `studentcode` varchar(20) NOT NULL,
  `fullname` varchar(100) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `gender` varchar(10) NOT NULL,
  `crateed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `studens`
--

INSERT INTO `studens` (`id`, `studentcode`, `fullname`, `phone`, `gender`, `crateed_at`) VALUES
(1, 'SV001', 'TRẦN VĂN A', '0999999999', 'NAM', '2026-12-09 06:40:39'),
(3, 'SV003', 'Nguyễn Thị Huyền Trang', '0123456789', 'Nữ', '2026-12-09 06:44:44'),
(4, 'SV004', 'Trịnh Quốc Vương', '0901234432', 'NAM', '2026-12-09 06:44:44'),
(5, 'SV005', 'Nguyễn Thị Tố Uyên', '0987654322', 'Nữ', '2026-12-09 06:45:36');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `courses`
--
ALTER TABLE `courses`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `studens`
--
ALTER TABLE `studens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `id` (`id`,`studentcode`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `courses`
--
ALTER TABLE `courses`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `studens`
--
ALTER TABLE `studens`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
