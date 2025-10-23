-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Oct 21, 2025 at 05:39 PM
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
-- Database: `maldito_inventory_system`
--

-- --------------------------------------------------------

--
-- Table structure for table `tbl_archiveusers`
--

CREATE TABLE `tbl_archiveusers` (
  `user_id` int(50) NOT NULL,
  `user_Fname` varchar(50) DEFAULT NULL,
  `user_Lname` varchar(50) NOT NULL,
  `user_contact` int(50) NOT NULL,
  `user_email` varchar(50) NOT NULL,
  `user_pass` varchar(50) NOT NULL,
  `user_status` varchar(50) NOT NULL,
  `user_role` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_archive_prod`
--

CREATE TABLE `tbl_archive_prod` (
  `product_id` int(50) NOT NULL,
  `product_category` varchar(50) NOT NULL,
  `product_price` int(50) NOT NULL,
  `product_stock` int(50) NOT NULL,
  `product_size` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_archive_prod`
--

INSERT INTO `tbl_archive_prod` (`product_id`, `product_category`, `product_price`, `product_stock`, `product_size`) VALUES
(1, 'T-shirts', 250, 2, 'S');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_categories`
--

CREATE TABLE `tbl_categories` (
  `category_id` int(11) NOT NULL,
  `category_name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_categories`
--

INSERT INTO `tbl_categories` (`category_id`, `category_name`) VALUES
(1, 'T-shirts'),
(2, 'Shoes'),
(3, 'Shorts'),
(4, 'hoodie'),
(5, 'hoodie'),
(6, 'Pajama'),
(7, 'Shoes');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_products`
--

CREATE TABLE `tbl_products` (
  `product_id` int(11) NOT NULL,
  `product_category` varchar(50) NOT NULL,
  `product_price` decimal(10,2) NOT NULL,
  `product_stock` int(11) NOT NULL,
  `size` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_products`
--

INSERT INTO `tbl_products` (`product_id`, `product_category`, `product_price`, `product_stock`, `size`) VALUES
(2, 'Shoes', 250.00, 50, NULL),
(3, 'T-shirts', 200.00, 50, 'M'),
(4, 'Pajama', 100.00, 20, 'Large'),
(5, 'hoodie', 500.00, 20, NULL),
(6, 'hoodie', 200.00, 20, 'Large'),
(7, 'Shoes', 280.00, 10, '-');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_transactions`
--

CREATE TABLE `tbl_transactions` (
  `TransactionID` int(11) NOT NULL,
  `Category` varchar(50) NOT NULL,
  `Size` varchar(10) DEFAULT NULL,
  `Quantity` int(11) NOT NULL,
  `Price` decimal(10,2) NOT NULL,
  `TotalPrice` decimal(10,2) GENERATED ALWAYS AS (`Quantity` * `Price`) STORED,
  `Type` varchar(20) NOT NULL,
  `UserID` int(11) NOT NULL,
  `Date` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_transactions`
--

INSERT INTO `tbl_transactions` (`TransactionID`, `Category`, `Size`, `Quantity`, `Price`, `Type`, `UserID`, `Date`) VALUES
(1, 'T-shirts', 'S', 20, 0.00, 'Stock in', 1, '2025-10-21 15:55:58'),
(2, 'T-shirts', 'S', 50, 0.00, 'Stock in', 2, '2025-10-21 15:58:24'),
(3, 'T-shirts', NULL, 85, 200.00, 'Stock out', 2, '2025-10-21 15:59:10'),
(4, 'T-shirts', 'S', 3, 200.00, 'Stock out', 1, '2025-10-21 17:50:06'),
(5, 'Shoes', NULL, 30, 0.00, 'Stock in', 1, '2025-10-21 17:55:58'),
(6, 'T-shirts', 'M', 2, 0.00, 'Stock in', 1, '2025-10-21 18:16:40');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_users`
--

CREATE TABLE `tbl_users` (
  `user_id` int(11) NOT NULL,
  `user_Fname` varchar(50) NOT NULL,
  `user_Lname` varchar(50) NOT NULL,
  `user_contact` varchar(20) DEFAULT NULL,
  `user_email` varchar(100) NOT NULL,
  `user_pass` varchar(100) NOT NULL,
  `user_status` varchar(20) NOT NULL,
  `user_role` varchar(50) NOT NULL CHECK (`user_role` in ('admin','staff'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_users`
--

INSERT INTO `tbl_users` (`user_id`, `user_Fname`, `user_Lname`, `user_contact`, `user_email`, `user_pass`, `user_status`, `user_role`) VALUES
(1, 'Admin', 'System', '09352848011', 'admin1', 'admin123', 'Active', 'Admin'),
(2, 'Kris', 'Wabe', '09124758654', 'user1', 'user123', 'Active', 'Staff'),
(3, 'Christian', 'Tunday', '09355878177', 'user2', 'user2', 'Inactive', 'Staff'),
(4, 'sasheen', 'wabe', '09853566245', 'user3', 'user3', 'Active', 'Staff');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `tbl_categories`
--
ALTER TABLE `tbl_categories`
  ADD PRIMARY KEY (`category_id`);

--
-- Indexes for table `tbl_products`
--
ALTER TABLE `tbl_products`
  ADD PRIMARY KEY (`product_id`);

--
-- Indexes for table `tbl_transactions`
--
ALTER TABLE `tbl_transactions`
  ADD PRIMARY KEY (`TransactionID`);

--
-- Indexes for table `tbl_users`
--
ALTER TABLE `tbl_users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `user_email` (`user_email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `tbl_categories`
--
ALTER TABLE `tbl_categories`
  MODIFY `category_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `tbl_products`
--
ALTER TABLE `tbl_products`
  MODIFY `product_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `tbl_transactions`
--
ALTER TABLE `tbl_transactions`
  MODIFY `TransactionID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `tbl_users`
--
ALTER TABLE `tbl_users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
