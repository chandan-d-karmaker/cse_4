-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 08, 2026 at 02:16 AM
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
-- Database: `bankingdb`
--

-- --------------------------------------------------------

--
-- Table structure for table `accounts`
--

CREATE TABLE `accounts` (
  `account_id` int(11) NOT NULL,
  `account_number` varchar(20) NOT NULL,
  `account_holder` varchar(100) NOT NULL,
  `nid_number` varchar(17) NOT NULL,
  `account_type` varchar(20) DEFAULT 'Savings',
  `balance` decimal(12,2) DEFAULT 500.00 CHECK (`balance` >= 500.00),
  `status` varchar(10) DEFAULT 'Active' CHECK (`status` in ('Active','Inactive','Frozen')),
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `accounts`
--

INSERT INTO `accounts` (`account_id`, `account_number`, `account_holder`, `nid_number`, `account_type`, `balance`, `status`, `created_at`) VALUES
(1, 'ACC-1001', 'Anisur Rah\r\nman', '19951234567890123', 'Current', 15000.00, 'Active', '2026-10-12 03:13:47'),
(2, 'ACC-1002', 'Sharmin Akter', '1998987654321098\r', 'Savings', 500.00, 'Active', '2026-10-12 03:13:47');

-- --------------------------------------------------------

--
-- Table structure for table `accountss`
--

CREATE TABLE `accountss` (
  `account_id` int(11) NOT NULL,
  `account_number` varchar(50) NOT NULL,
  `account_holder` varchar(100) NOT NULL,
  `nid_number` varchar(50) NOT NULL,
  `account_type` varchar(50) DEFAULT 'Savings',
  `balance` decimal(12,2) DEFAULT 500.00,
  `status` varchar(50) DEFAULT 'Active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `accountss`
--

INSERT INTO `accountss` (`account_id`, `account_number`, `account_holder`, `nid_number`, `account_type`, `balance`, `status`, `created_at`) VALUES
(1, 'ACC-1001', 'Anisur Rahman', '19951234567890123', 'Current', 15000.00, 'Active', '2026-10-12 04:29:34'),
(3, 'ACC-1002', 'Sharmin Akter', '19989876543210987', 'Savings', 500.00, 'Active', '2026-10-12 04:32:25'),
(5, 'ACC-1004', 'TARIKUL', '20035544332211009', 'Savings', 200.00, 'Active', '2026-10-12 04:37:43'),
(8, 'ACC-1005', 'TARIKUIL', '20045544332211009', 'Savings', 700.00, 'Active', '2026-10-12 04:38:56'),
(9, 'ACC-1006', 'TARIKUI', '200115544332211009', 'Savings', 10.00, 'Active', '2026-10-12 04:40:45');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `accounts`
--
ALTER TABLE `accounts`
  ADD PRIMARY KEY (`account_id`),
  ADD UNIQUE KEY `account_number` (`account_number`),
  ADD UNIQUE KEY `nid_number` (`nid_number`);

--
-- Indexes for table `accountss`
--
ALTER TABLE `accountss`
  ADD PRIMARY KEY (`account_id`),
  ADD UNIQUE KEY `account_number` (`account_number`),
  ADD UNIQUE KEY `nid_number` (`nid_number`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `accounts`
--
ALTER TABLE `accounts`
  MODIFY `account_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `accountss`
--
ALTER TABLE `accountss`
  MODIFY `account_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
