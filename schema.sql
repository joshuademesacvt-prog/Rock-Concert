-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 06, 2026 at 03:54 PM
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
-- Database: `rockconcertdb`
--

-- --------------------------------------------------------

--
-- Table structure for table `rock_concerts`
--

CREATE TABLE `rock_concerts` (
  `concert_id` int(11) NOT NULL,
  `band_name` varchar(100) NOT NULL,
  `venue` varchar(100) NOT NULL,
  `concert_date` date NOT NULL,
  `tickets_sold` int(11) NOT NULL,
  `ticket_price` decimal(10,2) NOT NULL,
  `total_revenue` decimal(15,2) GENERATED ALWAYS AS (`tickets_sold` * `ticket_price`) STORED
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `rock_concerts`
--

INSERT INTO `rock_concerts` (`concert_id`, `band_name`, `venue`, `concert_date`, `tickets_sold`, `ticket_price`) VALUES
(1, 'Metallica', 'Madison Square Garden', '2025-07-15', 18000, 120.00),
(2, 'Foo Fighters', 'Wembley Stadium', '2025-08-20', 90000, 85.00),
(3, 'AC/DC', 'Sydney Opera House', '2025-09-10', 5000, 150.00),
(4, 'Guns N Roses', 'Tokyo Dome', '2025-10-05', 55000, 95.00);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `rock_concerts`
--
ALTER TABLE `rock_concerts`
  ADD PRIMARY KEY (`concert_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `rock_concerts`
--
ALTER TABLE `rock_concerts`
  MODIFY `concert_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
