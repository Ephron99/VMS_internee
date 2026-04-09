-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 09, 2026 at 01:16 PM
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
-- Database: `visitor_management`
--

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `name` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `name`) VALUES
(1, 'KAMI', '$2y$10$tQ9IN48S4bI3j2oeco7vTe7/97ePwJ4DOXCMaCKi3L7PxHGXlIkOe', 'kami');

-- --------------------------------------------------------

--
-- Table structure for table `visitors`
--

CREATE TABLE `visitors` (
  `id` int(11) NOT NULL,
  `rfid` varchar(50) NOT NULL,
  `name` varchar(100) NOT NULL,
  `company` varchar(100) DEFAULT NULL,
  `purpose` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `visitors`
--

INSERT INTO `visitors` (`id`, `rfid`, `name`, `company`, `purpose`) VALUES
(1, 'ABC123', 'John Doe', 'XYZ Corp', 'Meeting'),
(2, 'DEF456', 'Jane Smith', 'ABC Ltd', 'Delivery'),
(3, 'GHI789', 'Michael Brown', 'LMN Inc', 'Interview'),
(4, 'JKL012', 'Alice Johnson', 'OPQ Co', 'Tour'),
(5, 'ABC123', 'John Doe', 'XYZ Corp', 'Meeting'),
(6, 'DEF456', 'Jane Smith', 'ABC Ltd', 'Delivery'),
(7, 'GHI789', 'Michael Johnson', 'Tech Solutions', 'Interview'),
(8, 'JKL012', 'Emily Davis', 'Global Inc', 'Consultation'),
(9, 'MNO345', 'David Brown', 'Innovatech', 'Maintenance'),
(10, 'PQR678', 'Sophia Wilson', 'Alpha Ltd', 'Training'),
(11, 'STU901', 'Daniel Lee', 'Beta Corp', 'Inspection'),
(12, 'VWX234', 'Olivia Martinez', 'Omega Inc', 'Meeting'),
(13, 'YZA567', 'James Anderson', 'Delta Ltd', 'Delivery'),
(14, 'BCD890', 'Emma Thompson', 'Gamma Co', 'Workshop'),
(15, '55556sdhha', 'KAMI Pierre', 'santech', 'staff'),
(16, '12345D', 'kami', 'IOS', 'INTERVIEW'),
(17, '6767767', 'YVES', 'SANTECH', 'TRAINING'),
(18, '112aab', 'Alphonse Mababa', 'SAN TECH', 'STAFF'),
(19, 'DSAHVJDHJ', 'PETER', 'SANTECH', 'TRAINING'),
(20, 'ootty', 'kamip', 'IOS', 'INTERVIEW'),
(21, 'aootty', 'eric', 'SAN TECH', 'aootty');

-- --------------------------------------------------------

--
-- Table structure for table `visits`
--

CREATE TABLE `visits` (
  `id` int(11) NOT NULL,
  `visitor_id` int(11) NOT NULL,
  `checkin` datetime NOT NULL,
  `checkout` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `visits`
--

INSERT INTO `visits` (`id`, `visitor_id`, `checkin`, `checkout`) VALUES
(1, 1, '2026-04-06 08:00:00', '2026-04-06 10:00:00'),
(2, 2, '2026-04-06 08:15:00', '2026-04-06 09:30:00'),
(3, 3, '2026-04-06 09:00:00', '2026-04-06 11:00:00'),
(4, 4, '2026-04-06 09:30:00', NULL),
(5, 5, '2026-04-06 10:00:00', '2026-04-06 11:30:00'),
(6, 6, '2026-04-06 10:15:00', NULL),
(7, 7, '2026-04-06 10:30:00', '2026-04-06 12:00:00'),
(8, 8, '2026-04-06 11:00:00', NULL),
(9, 9, '2026-04-06 11:15:00', '2026-04-06 12:30:00'),
(10, 10, '2026-04-06 11:45:00', NULL),
(11, 16, '2026-04-09 12:02:21', '2026-04-09 12:02:24'),
(12, 16, '2026-04-09 12:02:26', NULL),
(13, 19, '2026-04-09 12:19:07', NULL),
(14, 20, '2026-04-09 12:19:41', '2026-04-09 12:19:57'),
(15, 20, '2026-04-09 12:40:47', '2026-04-09 12:41:21'),
(16, 20, '2026-04-09 12:41:23', NULL),
(17, 21, '2026-04-09 12:42:04', '2026-04-09 12:42:13');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `visitors`
--
ALTER TABLE `visitors`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `visits`
--
ALTER TABLE `visits`
  ADD PRIMARY KEY (`id`),
  ADD KEY `visitor_id` (`visitor_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `visitors`
--
ALTER TABLE `visitors`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `visits`
--
ALTER TABLE `visits`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `visits`
--
ALTER TABLE `visits`
  ADD CONSTRAINT `visits_ibfk_1` FOREIGN KEY (`visitor_id`) REFERENCES `visitors` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
