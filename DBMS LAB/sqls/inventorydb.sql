-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 08, 2026 at 02:15 AM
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
-- Database: `inventorydb`
--

-- --------------------------------------------------------

--
-- Table structure for table `inventory`
--

CREATE TABLE `inventory` (
  `Product_ID` int(11) NOT NULL,
  `Product_name` varchar(100) NOT NULL,
  `category` varchar(100) NOT NULL,
  `stock_quantity` int(10) UNSIGNED DEFAULT NULL,
  `unit_price` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `inventory`
--

INSERT INTO `inventory` (`Product_ID`, `Product_name`, `category`, `stock_quantity`, `unit_price`) VALUES
(101, 'Pencil', 'stationary', 46, 10.00),
(102, 'Highlighter Pen', 'stationary', 30, 30.00),
(103, 'Clear Bag', 'stationary', 50, 20.00),
(104, 'Note Book', 'stationary', 67, 50.00),
(107, 'Printer', 'office accessories', 5, 25500.00),
(109, 'Keyboard', 'pc accessories', 27, 1000.00),
(110, 'Mouse', 'pc accessories', 20, 600.00),
(112, 'Noodles', 'food', 40, 90.00),
(113, 'Chips', 'food', 65, 10.00),
(114, 'Pen', 'stationary', 56, 10.00),
(117, 'Monitor', 'pc accessories', 10, 15000.00),
(118, 'Table', 'furniture', 6, 1600.00),
(119, 'Chair', 'furniture', 7, 700.00),
(120, 'Siam', 'slave', 1, 10.00);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `inventory`
--
ALTER TABLE `inventory`
  ADD PRIMARY KEY (`Product_ID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
