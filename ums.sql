-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3307
-- Generation Time: May 11, 2026 at 06:06 PM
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
-- Database: `ums`
--

-- --------------------------------------------------------

--
-- Table structure for table `emp_tbl`
--

CREATE TABLE `emp_tbl` (
  `emp_id` int(11) NOT NULL,
  `emp_name` varchar(200) NOT NULL,
  `emp_email` varchar(100) NOT NULL,
  `emp_nic` varchar(12) NOT NULL,
  `emp_tel` int(10) NOT NULL,
  `emp_dob` varchar(15) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `emp_tbl`
--

INSERT INTO `emp_tbl` (`emp_id`, `emp_name`, `emp_email`, `emp_nic`, `emp_tel`, `emp_dob`) VALUES
(4, 'Chanuka viduranga', 'chanuv4@gmail.com', '200109002903', 702635978, '2001-03-30'),
(8, 'kasun', 'kasun4@gmail.com', '200048849494', 702635978, '2024-07-11'),
(17, 'Anupama', 'chanuv4@gmail.com', '20012223478', 702635978, '2024-07-19'),
(18, '', '', '', 0, ''),
(19, 'kasun', 'kasun4@gmail.com', '20012223478', 1234567891, '2024-07-26'),
(20, '', '', '', 0, ''),
(21, '', '', '', 0, ''),
(22, '', '', '', 0, ''),
(23, '', '', '', 0, ''),
(24, 'Chanuka viduranga', 'chanuv4@gmail.com', '20012223478', 702635978, '2024-07-26'),
(25, 'Chanuka', 'chanuv4@gmail.com', '123456789101', 702635978, '2024-07-26');

-- --------------------------------------------------------

--
-- Table structure for table `login_tbl`
--

CREATE TABLE `login_tbl` (
  `id` int(11) NOT NULL,
  `login_email` varchar(100) NOT NULL,
  `login_pwd` varchar(60) NOT NULL,
  `login_role` varchar(10) NOT NULL,
  `login_status` int(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `login_tbl`
--

INSERT INTO `login_tbl` (`id`, `login_email`, `login_pwd`, `login_role`, `login_status`) VALUES
(7, 'chanuv4@gmail.com', '25d55ad283aa400af464c76d713c07ad', 'user', 1),
(8, '', '25d55ad283aa400af464c76d713c07ad', 'user', 1),
(9, 'chanuv4@gmail.com', '4428c6c474502e61151877825bb41961', 'user', 1),
(10, 'chanuv4@gmail.com', '57388a91156a6187b33c52781327c123', 'user', 1),
(11, 'chanuv4@gmail.com', '25d55ad283aa400af464c76d713c07ad', 'user', 1),
(12, 'chanuv4@gmail.com', 'e82c4b19b8151ddc25d4d93baf7b908f', 'user', 1),
(20, 'admin@gmail.com', 'c3ca490ac7dd3b3916f0e756156f13cb', 'admin', 1),
(21, '', '25d55ad283aa400af464c76d713c07ad', 'user', 1),
(22, 'chanuv4@gmail.com', '25d55ad283aa400af464c76d713c07ad', 'user', 1);

-- --------------------------------------------------------

--
-- Table structure for table `user_tbl`
--

CREATE TABLE `user_tbl` (
  `id` int(11) NOT NULL,
  `user_name` varchar(100) NOT NULL,
  `user_email` varchar(100) NOT NULL,
  `user_phone` int(10) NOT NULL,
  `user_nic` varchar(12) NOT NULL,
  `user_status` int(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_tbl`
--

INSERT INTO `user_tbl` (`id`, `user_name`, `user_email`, `user_phone`, `user_nic`, `user_status`) VALUES
(12, 'Chanuka', 'chanuv4@gmail.com', 702635978, '200109002903', 1),
(13, 'Chanuka', '', 0, '', 1),
(14, 'viduranga', 'chanuv4@gmail.com', 702635978, '200109002903', 1),
(15, 'chanu', 'chanuv4@gmail.com', 702635978, '200109002903', 1),
(16, 'chanu', 'chanuv4@gmail.com', 702635978, '200109002903', 1),
(17, 'admin', 'chanuv4@gmail.com', 702635978, '200109002903', 1),
(18, 'admin', 'admin@gmail.com', 702635978, '200109002903', 1),
(19, 'admin', 'admin@gmail.com', 702635978, '200109002903', 1),
(20, 'admin', 'admin@gmail.com', 702635978, '200109002903', 1),
(21, 'admin', 'admin@gmail.com', 702635978, '200109002903', 1),
(22, 'admin', 'admin@gmail.com', 702635978, '200109002903', 1),
(23, 'admin', 'admin@gmail.com', 702635978, '200109002903', 1),
(24, 'admin', 'admin@gmail.com', 702635978, '200109002903', 1),
(25, 'admin', 'admin@gmail.com', 702635978, '200109002903', 1),
(26, 'Chanuka', '', 0, '', 1),
(27, 'Chanuka', 'chanuv4@gmail.com', 702635978, '', 1);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `emp_tbl`
--
ALTER TABLE `emp_tbl`
  ADD PRIMARY KEY (`emp_id`);

--
-- Indexes for table `login_tbl`
--
ALTER TABLE `login_tbl`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `user_tbl`
--
ALTER TABLE `user_tbl`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `emp_tbl`
--
ALTER TABLE `emp_tbl`
  MODIFY `emp_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `login_tbl`
--
ALTER TABLE `login_tbl`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `user_tbl`
--
ALTER TABLE `user_tbl`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
