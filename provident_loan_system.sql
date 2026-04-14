-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 14, 2026 at 08:12 AM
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
-- Database: `provident_loan_system`
--

-- --------------------------------------------------------

--
-- Table structure for table `audit_logs`
--

CREATE TABLE `audit_logs` (
  `id` int(11) NOT NULL,
  `actor_id` int(11) DEFAULT NULL,
  `actor_name` varchar(150) NOT NULL,
  `user_role` varchar(50) NOT NULL,
  `action_type` varchar(20) NOT NULL,
  `target` varchar(255) DEFAULT NULL,
  `page_name` varchar(120) NOT NULL,
  `description` text NOT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `audit_logs`
--

INSERT INTO `audit_logs` (`id`, `actor_id`, `actor_name`, `user_role`, `action_type`, `target`, `page_name`, `description`, `ip_address`, `user_agent`, `created_at`) VALUES
(1, NULL, 'marjoohn', 'guest', 'LOGIN', NULL, 'Login', 'Failed login attempt for marjoohn.', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-11 14:46:56'),
(2, 1, 'SDO Cabuyao', 'admin', 'LOGIN', NULL, 'Login', 'User logged in successfully.', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-11 14:47:03'),
(3, 2, 'Mar John Santiago Refrea', 'borrower', 'CREATE', 'User #2 - Mar John Santiago Refrea', 'Register', 'New borrower account registered for Mar John Santiago Refrea.', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-11 15:21:20'),
(4, 2, 'Mar John Santiago Refrea', 'borrower', 'LOGIN', NULL, 'Login', 'User logged in successfully.', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-11 15:21:39'),
(5, 2, 'Mar John Santiago Refrea', 'borrower', 'UPDATE', 'User #2', 'Profile Update', 'Updated profile details.', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-11 15:22:48'),
(6, 1, 'SDO Cabuyao', 'admin', 'CREATE', 'User #3 - Kian Andrei Miranda', 'Manage Users', 'Created accountant account for Kian Andrei Miranda.', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-11 16:03:24'),
(7, 1, 'SDO Cabuyao', 'admin', 'LOGIN', NULL, 'Login', 'User logged in successfully.', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-13 06:08:54'),
(8, 2, 'Mar John Santiago Refrea', 'borrower', 'LOGIN', NULL, 'Login', 'User logged in successfully.', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-13 06:09:03'),
(9, 3, 'Kian Andrei Miranda', 'accountant', 'LOGIN', NULL, 'Login', 'User logged in successfully.', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-13 06:10:23'),
(10, 1, 'SDO Cabuyao', 'admin', 'PASSWORD_RESET', 'User #3', 'Manage Users', 'Admin reset password for user #3 (Kian Andrei Miranda).', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-13 08:23:27'),
(11, 3, 'Kian Andrei Miranda', 'accountant', 'LOGOUT', NULL, 'Logout', 'User logged out.', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-13 08:23:37'),
(12, NULL, 'marjohnrefrea123456@gmail.com', 'guest', 'LOGIN', NULL, 'Login', 'Failed login attempt for marjohnrefrea123456@gmail.com.', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-13 08:23:46'),
(13, 3, 'Kian Andrei Miranda', 'accountant', 'LOGIN', NULL, 'Login', 'User logged in successfully.', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-13 08:23:55'),
(14, 2, 'Mar John Santiago Refrea', 'borrower', 'SUBMIT', 'Loan Application #1', 'Apply Loan', 'Submitted a loan application for ₱100,000.00.', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-13 08:30:51'),
(15, 3, 'Kian Andrei Miranda', 'accountant', 'REJECT', 'Loan Application - Mar John Santiago Refrea', 'Loan Applications', 'Rejected Loan Application - Mar John Santiago Refrea for ₱100,000.00. Comment: aray mo pakak', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-13 08:36:06'),
(16, 2, 'Mar John Santiago Refrea', 'borrower', 'SUBMIT', 'Loan Application #2', 'Apply Loan', 'Submitted a loan application for ₱100,000.00.', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-13 08:38:46'),
(17, 3, 'Kian Andrei Miranda', 'accountant', 'APPROVE', 'Loan Application - Mar John Santiago Refrea', 'Loan Applications', 'Approved Loan Application - Mar John Santiago Refrea for ₱100,000.00.', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-13 08:40:07'),
(18, 3, 'Kian Andrei Miranda', 'accountant', 'RELEASE', 'Loan #2', 'Loan Applications', 'Loan #2 marked as released (released_at set).', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-13 08:44:56'),
(19, 3, 'Kian Andrei Miranda', 'accountant', 'CREATE', 'Loan #2', 'All Loans', 'Recorded payment of ₱8,479.78 for Loan #2 (Date: 2026-04-15)', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-13 08:46:34'),
(20, 3, 'Kian Andrei Miranda', 'accountant', 'CREATE', 'Loan #2', 'All Loans', 'Recorded payment of ₱8,479.77 for Loan #2 (Date: 2026-04-30)', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-13 08:46:40'),
(21, 3, 'Kian Andrei Miranda', 'accountant', 'CREATE', 'Loan #2', 'All Loans', 'Recorded payment of ₱16,959.55 for Loan #2 (Date: 2026-05-30)', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-13 08:46:45'),
(22, 3, 'Kian Andrei Miranda', 'accountant', 'CREATE', 'Loan #2', 'All Loans', 'Recorded payment of ₱16,959.55 for Loan #2 (Date: 2026-06-30)', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-13 08:46:50'),
(23, 2, 'Mar John Santiago Refrea', 'borrower', 'SUBMIT', 'Loan Application #3', 'Apply Loan', 'Submitted a loan application for ₱100,000.00.', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-13 08:52:50'),
(24, 1, 'SDO Cabuyao', 'admin', 'CREATE', 'Loan #2', 'Loan Applications', 'Offset applied: ₱50,878.62 from new Loan #3 to previous Loan #2 (previous loan marked completed).', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-13 08:54:12'),
(25, 1, 'SDO Cabuyao', 'admin', 'APPROVE', 'Loan Application - Mar John Santiago Refrea', 'Loan Applications', 'Approved Loan Application - Mar John Santiago Refrea for ₱100,000.00.', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-13 08:54:22'),
(26, 1, 'SDO Cabuyao', 'admin', 'RELEASE', 'Loan #3', 'Loan Applications', 'Loan #3 marked as released (released_at set).', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-13 08:55:02'),
(27, 3, 'Kian Andrei Miranda', 'accountant', 'CREATE', 'Loan #3', 'All Loans', 'Recorded payment of ₱5,823.17 for Loan #3 (Date: 2026-04-30)', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-13 09:05:12'),
(28, 3, 'Kian Andrei Miranda', 'accountant', 'CREATE', 'Loan #3', 'All Loans', 'Recorded payment of ₱5,823.17 for Loan #3 (Date: 2026-05-30)', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-13 09:05:20'),
(29, 3, 'Kian Andrei Miranda', 'accountant', 'CREATE', 'Loan #3', 'All Loans', 'Recorded payment of ₱5,823.17 for Loan #3 (Date: 2026-06-30)', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-13 09:05:29'),
(30, 3, 'Kian Andrei Miranda', 'accountant', 'CREATE', 'Loan #3', 'All Loans', 'Recorded payment of ₱5,823.17 for Loan #3 (Date: 2026-08-30)', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-13 09:05:39'),
(31, 3, 'Kian Andrei Miranda', 'accountant', 'CREATE', 'Loan #3', 'All Loans', 'Recorded payment of ₱5,823.17 for Loan #3 (Date: 2026-09-30)', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-13 09:06:38'),
(32, 3, 'Kian Andrei Miranda', 'accountant', 'CREATE', 'Loan #3', 'All Loans', 'Recorded payment of ₱5,823.17 for Loan #3 (Date: 2027-02-28)', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-13 09:06:45'),
(33, 2, 'Mar John Santiago Refrea', 'borrower', 'SUBMIT', 'Loan Application #4', 'Apply Loan', 'Submitted a loan application for ₱100,000.00.', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-13 09:10:32'),
(34, 3, 'Kian Andrei Miranda', 'accountant', 'CREATE', 'Loan #3', 'All Loans', 'Recorded payment of ₱2,911.59 for Loan #3 (Date: 2026-07-15)', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-13 09:21:10'),
(35, 3, 'Kian Andrei Miranda', 'accountant', 'LOGIN', NULL, 'Login', 'User logged in successfully.', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-13 13:00:01'),
(36, 1, 'SDO Cabuyao', 'admin', 'LOGIN', NULL, 'Login', 'User logged in successfully.', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-13 13:00:20'),
(37, 1, 'SDO Cabuyao', 'admin', 'UPDATE', 'User #1', 'Profile Update', 'Updated profile details.', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-13 13:03:12'),
(38, 1, 'SDO Cabuyao', 'admin', 'LOGIN', NULL, 'Login', 'User logged in successfully.', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-14 00:12:41'),
(39, NULL, 'marjohnrefrea123456@gmail.com', 'guest', 'LOGIN', NULL, 'Login', 'Failed login attempt for marjohnrefrea123456@gmail.com.', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-14 00:13:01'),
(40, 3, 'Kian Andrei Miranda', 'accountant', 'LOGIN', NULL, 'Login', 'User logged in successfully.', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-14 00:13:15'),
(41, 1, 'SDO Cabuyao', 'admin', 'CREATE', 'User #4', 'Existing loans', 'Created borrower account marjohnrefrea1215 for existing loan entry.', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-14 00:21:31'),
(42, 1, 'SDO Cabuyao', 'admin', 'INSERT', 'Loan #5', 'Existing loans', 'Added existing/on-file loan #5 for borrower user #4.', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-14 00:21:31'),
(43, 5, 'Dino Patiga Larino', 'borrower', 'CREATE', 'User #5 - Dino Patiga Larino', 'Register', 'New borrower account registered for Dino Patiga Larino.', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-14 02:37:30'),
(44, 5, 'Dino Patiga Larino', 'borrower', 'LOGIN', NULL, 'Login', 'User logged in successfully.', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-14 02:37:47'),
(45, 5, 'Dino Patiga Larino', 'borrower', 'SUBMIT', 'Loan Application #6', 'Apply Loan', 'Submitted a loan application for ₱100,000.00.', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-14 02:41:43'),
(46, 1, 'SDO Cabuyao', 'admin', 'REJECT', 'Loan Application - Dino Patiga Larino', 'Loan Applications', 'Rejected Loan Application - Dino Patiga Larino for ₱100,000.00. Comment: walang napong pera', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-14 02:45:23'),
(47, 5, 'Dino Patiga Larino', 'borrower', 'SUBMIT', 'Loan Application #7', 'Apply Loan', 'Submitted a loan application for ₱100,000.00.', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-14 02:46:16'),
(48, 1, 'SDO Cabuyao', 'admin', 'APPROVE', 'Loan Application - Dino Patiga Larino', 'Loan Applications', 'Approved Loan Application - Dino Patiga Larino for ₱100,000.00. Comment: libre mo ko ha', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-14 02:47:20'),
(49, 5, 'Dino Patiga Larino', 'borrower', 'LOGOUT', NULL, 'Logout', 'User logged out.', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-14 02:48:38'),
(50, 5, 'Dino Patiga Larino', 'borrower', 'LOGIN', NULL, 'Login', 'User logged in successfully.', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-14 02:50:10'),
(51, 3, 'Kian Andrei Miranda', 'accountant', 'RELEASE', 'Loan #7', 'Loan Applications', 'Loan #7 marked as released (released_at set).', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-14 02:54:38'),
(52, 1, 'SDO Cabuyao', 'admin', 'CREATE', 'Loan #7', 'All Loans', 'Recorded payment of ₱4,432.06 for Loan #7 (Date: 2026-04-30)', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-14 02:58:42'),
(53, 3, 'Kian Andrei Miranda', 'accountant', 'UPDATE', 'User #3', 'Profile Update', 'Updated profile details.', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-14 02:59:59'),
(54, 1, 'SDO Cabuyao', 'admin', 'LOGOUT', NULL, 'Logout', 'User logged out.', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-14 03:07:03'),
(55, 3, 'Kian Andrei Miranda', 'accountant', 'CREATE', 'User #6', 'Existing loans', 'Created borrower account bagomhonjhusrell for existing loan entry.', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-14 03:12:33'),
(56, 3, 'Kian Andrei Miranda', 'accountant', 'INSERT', 'Loan #8', 'Existing loans', 'Added existing/on-file loan #8 for borrower user #6.', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-14 03:12:33'),
(57, 5, 'Dino Patiga Larino', 'borrower', 'LOGIN', NULL, 'Login', 'User logged in successfully.', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-14 03:12:58'),
(58, 3, 'Kian Andrei Miranda', 'accountant', 'CREATE', 'Loan #7', 'All Loans', 'Recorded payment of ₱4,432.06 for Loan #7 (Date: 2026-05-30)', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-14 03:13:15'),
(59, 3, 'Kian Andrei Miranda', 'accountant', 'CREATE', 'Loan #7', 'All Loans', 'Recorded payment of ₱4,432.06 for Loan #7 (Date: 2026-06-30)', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-14 03:13:18'),
(60, 3, 'Kian Andrei Miranda', 'accountant', 'CREATE', 'Loan #7', 'All Loans', 'Recorded payment of ₱4,432.06 for Loan #7 (Date: 2026-07-30)', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-14 03:13:22'),
(61, 3, 'Kian Andrei Miranda', 'accountant', 'CREATE', 'Loan #7', 'All Loans', 'Recorded payment of ₱4,432.06 for Loan #7 (Date: 2026-08-30)', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-14 03:13:32'),
(62, 3, 'Kian Andrei Miranda', 'accountant', 'CREATE', 'Loan #7', 'All Loans', 'Recorded payment of ₱4,432.06 for Loan #7 (Date: 2026-09-30)', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-14 03:13:38'),
(63, 3, 'Kian Andrei Miranda', 'accountant', 'CREATE', 'Loan #7', 'All Loans', 'Recorded payment of ₱4,432.06 for Loan #7 (Date: 2026-10-30)', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-14 03:13:43'),
(64, 3, 'Kian Andrei Miranda', 'accountant', 'CREATE', 'Loan #7', 'All Loans', 'Recorded payment of ₱4,432.06 for Loan #7 (Date: 2026-11-30)', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-14 03:13:54'),
(65, 3, 'Kian Andrei Miranda', 'accountant', 'CREATE', 'Loan #7', 'All Loans', 'Recorded payment of ₱4,432.06 for Loan #7 (Date: 2026-12-30)', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-14 03:13:59'),
(66, 3, 'Kian Andrei Miranda', 'accountant', 'CREATE', 'Loan #7', 'All Loans', 'Recorded payment of ₱4,432.06 for Loan #7 (Date: 2027-01-30)', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-14 03:14:05'),
(67, 3, 'Kian Andrei Miranda', 'accountant', 'CREATE', 'Loan #7', 'All Loans', 'Recorded payment of ₱4,432.06 for Loan #7 (Date: 2027-02-28)', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-14 03:14:09'),
(68, 3, 'Kian Andrei Miranda', 'accountant', 'CREATE', 'User #7', 'Existing loans', 'Created borrower account bagomhonjhusre5902 for existing loan entry.', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-14 03:17:23'),
(69, 3, 'Kian Andrei Miranda', 'accountant', 'INSERT', 'Loan #9', 'Existing loans', 'Added existing/on-file loan #9 for borrower user #7.', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-14 03:17:23'),
(70, 3, 'Kian Andrei Miranda', 'accountant', 'LOGOUT', NULL, 'Logout', 'User logged out.', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-14 03:17:57'),
(71, 7, 'Bago, Mhon Sir', 'borrower', 'LOGIN', NULL, 'Login', 'User logged in successfully.', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-14 03:20:59'),
(72, 5, 'Dino Patiga Larino', 'borrower', 'SUBMIT', 'Loan Application #10', 'Apply Loan', 'Submitted a loan application for ₱100,000.00.', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-14 03:24:53'),
(73, 5, 'Dino Patiga Larino', 'borrower', 'LOGOUT', NULL, 'Logout', 'User logged out.', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-14 03:25:23'),
(74, 1, 'SDO Cabuyao', 'admin', 'LOGIN', NULL, 'Login', 'User logged in successfully.', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-14 03:25:32'),
(75, 2, 'Mar John Santiago Refrea', 'borrower', 'LOGIN', NULL, 'Login', 'User logged in successfully.', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-14 03:52:54'),
(76, 2, 'Mar John Santiago Refrea', 'borrower', 'LOGOUT', NULL, 'Logout', 'User logged out.', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-14 03:55:48'),
(77, 1, 'SDO Cabuyao', 'admin', 'LOGIN', NULL, 'Login', 'User logged in successfully.', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-14 03:55:54'),
(78, 1, 'SDO Cabuyao', 'admin', 'CREATE', 'Loan #7', 'Loan Applications', 'Offset applied: ₱57,616.80 from new Loan #10 to previous Loan #7 (previous loan marked completed).', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-14 05:08:20'),
(79, 1, 'SDO Cabuyao', 'admin', 'APPROVE', 'Loan Application - Dino Patiga Larino', 'Loan Applications', 'Approved Loan Application - Dino Patiga Larino for ₱100,000.00.', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-14 05:08:37'),
(80, 1, 'SDO Cabuyao', 'admin', 'CREATE', 'Loan #3', 'Loan Applications', 'Offset applied: ₱69,878.09 from new Loan #4 to previous Loan #3 (previous loan marked completed).', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-14 05:08:42'),
(81, 1, 'SDO Cabuyao', 'admin', 'APPROVE', 'Loan Application - Mar John Santiago Refrea', 'Loan Applications', 'Approved Loan Application - Mar John Santiago Refrea for ₱100,000.00.', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-14 05:08:55'),
(82, 1, 'SDO Cabuyao', 'admin', 'LOGOUT', NULL, 'Logout', 'User logged out.', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-14 05:10:09'),
(83, 1, 'SDO Cabuyao', 'admin', 'LOGIN', NULL, 'Login', 'User logged in successfully.', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-14 05:10:15'),
(84, 1, 'SDO Cabuyao', 'admin', 'LOGOUT', NULL, 'Logout', 'User logged out.', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-14 05:10:30'),
(85, 2, 'Mar John Santiago Refrea', 'borrower', 'LOGIN', NULL, 'Login', 'User logged in successfully.', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-14 05:10:37'),
(86, 2, 'Mar John Santiago Refrea', 'borrower', 'LOGOUT', NULL, 'Logout', 'User logged out.', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-14 05:17:00'),
(87, 1, 'SDO Cabuyao', 'admin', 'LOGIN', NULL, 'Login', 'User logged in successfully.', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-14 05:17:07'),
(88, 1, 'SDO Cabuyao', 'admin', 'LOGOUT', NULL, 'Logout', 'User logged out.', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-14 05:27:44'),
(89, 1, 'SDO Cabuyao', 'admin', 'LOGIN', NULL, 'Login', 'User logged in successfully.', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-14 05:31:52'),
(90, 2, 'Mar John Santiago Refrea', 'borrower', 'LOGIN', NULL, 'Login', 'User logged in successfully.', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-14 06:08:52');

-- --------------------------------------------------------

--
-- Table structure for table `deductions`
--

CREATE TABLE `deductions` (
  `id` int(11) NOT NULL,
  `loan_id` int(11) NOT NULL,
  `borrower_id` int(11) NOT NULL,
  `deduction_date` date NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `posted_by` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `receipt_filename` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `deductions`
--

INSERT INTO `deductions` (`id`, `loan_id`, `borrower_id`, `deduction_date`, `amount`, `posted_by`, `created_at`, `receipt_filename`) VALUES
(1, 2, 2, '2026-04-15', 8479.78, 3, '2026-04-13 08:46:34', NULL),
(2, 2, 2, '2026-04-30', 8479.77, 3, '2026-04-13 08:46:40', NULL),
(3, 2, 2, '2026-05-30', 16959.55, 3, '2026-04-13 08:46:44', NULL),
(4, 2, 2, '2026-06-30', 16959.55, 3, '2026-04-13 08:46:50', NULL),
(5, 2, 2, '2026-04-13', 50878.62, 1, '2026-04-13 08:54:12', NULL),
(6, 3, 2, '2026-04-30', 5823.17, 3, '2026-04-13 09:05:12', NULL),
(7, 3, 2, '2026-05-30', 5823.17, 3, '2026-04-13 09:05:20', NULL),
(8, 3, 2, '2026-06-30', 5823.17, 3, '2026-04-13 09:05:29', NULL),
(9, 3, 2, '2026-08-30', 5823.17, 3, '2026-04-13 09:05:39', NULL),
(10, 3, 2, '2026-09-30', 5823.17, 3, '2026-04-13 09:06:38', NULL),
(11, 3, 2, '2027-02-28', 5823.17, 3, '2026-04-13 09:06:45', NULL),
(12, 3, 2, '2026-07-15', 2911.59, 3, '2026-04-13 09:21:10', 'loan_3_20260715_1776072070.pdf'),
(13, 5, 4, '2026-04-14', 20000.00, 1, '2026-04-14 00:21:31', NULL),
(14, 7, 5, '2026-04-30', 4432.06, 1, '2026-04-14 02:58:42', 'loan_7_20260430_1776135522.png'),
(15, 8, 6, '2026-04-07', 30000.00, 3, '2026-04-14 03:12:33', NULL),
(16, 7, 5, '2026-05-30', 4432.06, 3, '2026-04-14 03:13:15', NULL),
(17, 7, 5, '2026-06-30', 4432.06, 3, '2026-04-14 03:13:18', NULL),
(18, 7, 5, '2026-07-30', 4432.06, 3, '2026-04-14 03:13:22', NULL),
(19, 7, 5, '2026-08-30', 4432.06, 3, '2026-04-14 03:13:32', NULL),
(20, 7, 5, '2026-09-30', 4432.06, 3, '2026-04-14 03:13:38', NULL),
(21, 7, 5, '2026-10-30', 4432.06, 3, '2026-04-14 03:13:43', NULL),
(22, 7, 5, '2026-11-30', 4432.06, 3, '2026-04-14 03:13:54', NULL),
(23, 7, 5, '2026-12-30', 4432.06, 3, '2026-04-14 03:13:59', NULL),
(24, 7, 5, '2027-01-30', 4432.06, 3, '2026-04-14 03:14:05', NULL),
(25, 7, 5, '2027-02-28', 4432.06, 3, '2026-04-14 03:14:09', NULL),
(26, 9, 7, '2026-04-14', 40000.00, 3, '2026-04-14 03:17:23', NULL),
(27, 7, 5, '2026-04-14', 57616.80, 1, '2026-04-14 05:08:20', NULL),
(28, 3, 2, '2026-04-14', 69878.09, 1, '2026-04-14 05:08:42', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `fund_ledger`
--

CREATE TABLE `fund_ledger` (
  `id` int(11) NOT NULL,
  `entry_date` date NOT NULL,
  `entry_type` enum('collection','release','adjustment') NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `reference_type` varchar(50) DEFAULT NULL,
  `reference_id` int(11) DEFAULT NULL,
  `notes` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `loans`
--

CREATE TABLE `loans` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `loan_amount` decimal(10,2) NOT NULL,
  `loan_purpose` text NOT NULL,
  `loan_term` int(11) NOT NULL,
  `net_pay` decimal(10,2) NOT NULL,
  `school_assignment` varchar(255) NOT NULL,
  `position` varchar(255) NOT NULL,
  `salary_grade` varchar(10) NOT NULL,
  `employment_status` varchar(50) NOT NULL,
  `co_maker_full_name` varchar(150) NOT NULL,
  `co_maker_position` varchar(150) NOT NULL,
  `co_maker_school_assignment` varchar(255) NOT NULL,
  `co_maker_net_pay` decimal(10,2) NOT NULL,
  `co_maker_employment_status` varchar(50) NOT NULL,
  `payslip_filename` varchar(255) NOT NULL,
  `co_maker_payslip_filename` varchar(255) NOT NULL,
  `status` enum('pending','approved','rejected','completed') DEFAULT 'pending',
  `reviewed_by_id` int(11) DEFAULT NULL,
  `reviewed_by_role` varchar(50) DEFAULT NULL,
  `reviewed_by_name` varchar(150) DEFAULT NULL,
  `reviewed_at` timestamp NULL DEFAULT NULL,
  `monthly_payment` decimal(10,2) DEFAULT NULL,
  `total_amount` decimal(10,2) DEFAULT NULL,
  `total_interest` decimal(10,2) DEFAULT NULL,
  `released_at` timestamp NULL DEFAULT NULL,
  `application_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `admin_comment` text DEFAULT NULL,
  `co_maker_email` varchar(150) NOT NULL DEFAULT '',
  `previous_loan_id` int(11) DEFAULT NULL,
  `offset_amount` decimal(10,2) DEFAULT NULL,
  `borrower_date_of_birth` date DEFAULT NULL,
  `borrower_years_of_service` int(11) DEFAULT NULL,
  `borrower_id_front_filename` varchar(255) NOT NULL DEFAULT '',
  `borrower_id_back_filename` varchar(255) NOT NULL DEFAULT '',
  `co_maker_date_of_birth` date DEFAULT NULL,
  `co_maker_years_of_service` int(11) DEFAULT NULL,
  `co_maker_id_front_filename` varchar(255) NOT NULL DEFAULT '',
  `co_maker_id_back_filename` varchar(255) NOT NULL DEFAULT '',
  `is_existing_loan` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `loans`
--

INSERT INTO `loans` (`id`, `user_id`, `loan_amount`, `loan_purpose`, `loan_term`, `net_pay`, `school_assignment`, `position`, `salary_grade`, `employment_status`, `co_maker_full_name`, `co_maker_position`, `co_maker_school_assignment`, `co_maker_net_pay`, `co_maker_employment_status`, `payslip_filename`, `co_maker_payslip_filename`, `status`, `reviewed_by_id`, `reviewed_by_role`, `reviewed_by_name`, `reviewed_at`, `monthly_payment`, `total_amount`, `total_interest`, `released_at`, `application_date`, `admin_comment`, `co_maker_email`, `previous_loan_id`, `offset_amount`, `borrower_date_of_birth`, `borrower_years_of_service`, `borrower_id_front_filename`, `borrower_id_back_filename`, `co_maker_date_of_birth`, `co_maker_years_of_service`, `co_maker_id_front_filename`, `co_maker_id_back_filename`, `is_existing_loan`) VALUES
(1, 2, 100000.00, 'pang starbucks lang po', 6, 30000.00, 'PITTLAND ELEMENTARY SCHOOL', 'Special Education Teacher III', '18', 'Permanent', 'Richards, Alden Pogi', 'Special Education Teacher III', 'SOUTHVILLE I ELEMENTARY SCHOOL', 30000.00, 'Substitute', 'borrower_payslip_2_76337caffea7d1a2.jpg', 'co_maker_payslip_2_fec25f3b3421f08d.png', 'rejected', 3, 'accountant', 'Kian Andrei Miranda', '2026-04-13 08:35:55', 16959.55, 101757.27, 1757.27, NULL, '2026-04-12 16:00:00', 'aray mo pakak', 'marjohnrefrea1215@gmail.com', NULL, NULL, '2026-04-13', 20, 'borrower_id_front_2_e284b3d9a1348c4c.png', 'borrower_id_back_2_c57dc7b860c2eda9.jpg', '2026-04-13', 20, 'co_maker_id_front_2_d1608d75e0887432.jpg', 'co_maker_id_back_2_d2c4618c1fb58fb0.pdf', 0),
(2, 2, 100000.00, 'pang starbucks lang po', 6, 30000.00, 'PITTLAND ELEMENTARY SCHOOL', 'Special Education Teacher III', '18', 'Permanent', 'Richards, Alden Pogi', 'Special Education Teacher III', 'SOUTHVILLE I ELEMENTARY SCHOOL', 30000.00, 'Substitute', 'borrower_payslip_2_76337caffea7d1a2.jpg', 'co_maker_payslip_2_fec25f3b3421f08d.png', 'completed', 3, 'accountant', 'Kian Andrei Miranda', '2026-04-13 08:39:52', 16959.55, 101757.27, 1757.27, '2026-04-13 08:44:56', '2026-04-12 16:00:00', '', 'marjohnrefrea1215@gmail.com', NULL, NULL, '2026-04-13', 20, 'borrower_id_front_2_e284b3d9a1348c4c.png', 'borrower_id_back_2_c57dc7b860c2eda9.jpg', '2026-04-13', 20, 'co_maker_id_front_2_d1608d75e0887432.jpg', 'co_maker_id_back_2_d2c4618c1fb58fb0.pdf', 0),
(3, 2, 100000.00, 'dawdmkawd klawlknsdkf nsadkfn sdklfns dklfn skldfn ksdanf ksdnf klsda', 18, 20000.00, 'SOUTHVILLE I ELEMENTARY SCHOOL', 'Special Education Teacher II', '20', 'Permanent', 'dawdaw, dwadaw wdawdad', 'Special Education Teacher II', 'SOUTHVILLE I ELEMENTARY SCHOOL', 20000.00, 'Permanent', 'borrower_payslip_2_b03131e0c0cdd403.png', 'co_maker_payslip_2_ced79cba9543f0af.png', 'completed', 1, 'admin', 'SDO Cabuyao', '2026-04-13 08:54:12', 5823.17, 104817.11, 4817.11, '2026-04-13 08:54:56', '2026-04-12 16:00:00', '', 'marjohnrefrea1215@gmail.com', 2, 50878.62, '2010-12-15', 20, 'borrower_id_front_2_cebc79963e73cf02.png', 'borrower_id_back_2_d98e668aa934d623.jpg', '2026-05-01', 20, 'co_maker_id_front_2_c1390fbd7426f166.pdf', 'co_maker_id_back_2_a40aed7d7d87dc75.png', 0),
(4, 2, 100000.00, 'dawdmkawd klawlknsdkf nsadkfn sdklfns dklfn skldfn ksdanf ksdnf klsda', 18, 20000.00, 'SOUTHVILLE I ELEMENTARY SCHOOL', 'Special Education Teacher II', '20', 'Permanent', 'dawdaw, dwadaw wdawdad', 'Special Education Teacher II', 'SOUTHVILLE I ELEMENTARY SCHOOL', 20000.00, 'Permanent', 'borrower_payslip_2_cbe485b80dd17ae2.png', 'co_maker_payslip_2_c254fbeed2989ae3.png', 'approved', 1, 'admin', 'SDO Cabuyao', '2026-04-14 05:08:42', 5823.17, 104817.11, 4817.11, NULL, '2026-04-12 16:00:00', '', 'marjohnrefrea1215@gmail.com', 3, 69878.09, '2010-12-15', 20, 'borrower_id_front_2_b03bc1078c42796c.jpg', 'borrower_id_back_2_1febcf6a31767ec8.pdf', '2026-05-01', 20, 'co_maker_id_front_2_331dc19a154e7f75.png', 'co_maker_id_back_2_b20bf2fdfce74fc0.jpg', 0),
(5, 4, 100000.00, 'dawdawdawdawd awd aw dawd wa', 12, 20000.00, 'SOUTHVILLE I ELEMENTARY SCHOOL', 'Special Education Teacher III', '20', 'Provisional', 'dawd, da dawad', 'Instructor II', 'SALA ELEMENTARY SCHOOL', 20000.00, 'Contractual', '', '', 'completed', 1, 'admin', 'SDO Cabuyao', '2026-04-14 00:21:31', 8606.64, 103279.72, 3279.72, '2026-04-14 00:20:00', '2026-04-13 16:00:00', NULL, 'mirandakianandrei25@gmail.com', NULL, NULL, '2026-04-20', 20, '', '', '2026-04-16', 20, '', '', 1),
(6, 5, 100000.00, 'pang starbucks lang po', 24, 20000.00, 'SALA ELEMENTARY SCHOOL', 'Instructor III', '18', 'Permanent', 'Miranda, Kian Andrei', 'Teacher VII', 'BIGAA ELEMENTARY SCHOOL', 20000.00, 'Permanent', 'borrower_payslip_5_0afccc1a15f72bbc.pdf', 'co_maker_payslip_5_d253f83c92d14fcc.pdf', 'rejected', 1, 'admin', 'SDO Cabuyao', '2026-04-14 02:44:59', 4432.06, 106369.46, 6369.46, NULL, '2026-04-13 16:00:00', 'walang napong pera', 'mirandakianandrei25@gmail.com', NULL, NULL, '2007-12-19', 16, 'borrower_id_front_5_ce23800dd96fc819.jpg', 'borrower_id_back_5_403a4c54301058c6.jpg', '2026-04-16', 20, 'co_maker_id_front_5_2cfd3660e688ba5e.pdf', 'co_maker_id_back_5_40a7d0452dca7bad.png', 0),
(7, 5, 100000.00, 'pang starbucks lang po', 24, 20000.00, 'SALA ELEMENTARY SCHOOL', 'Instructor III', '18', 'Permanent', 'Miranda, Kian Andrei', 'Teacher VII', 'BIGAA ELEMENTARY SCHOOL', 20000.00, 'Permanent', 'borrower_payslip_5_0afccc1a15f72bbc.pdf', 'co_maker_payslip_5_d253f83c92d14fcc.pdf', 'completed', 1, 'admin', 'SDO Cabuyao', '2026-04-14 02:47:07', 4432.06, 106369.46, 6369.46, '2026-04-14 02:54:31', '2026-04-13 16:00:00', 'libre mo ko ha', 'mirandakianandrei25@gmail.com', NULL, NULL, '2007-12-19', 16, 'borrower_id_front_5_ce23800dd96fc819.jpg', 'borrower_id_back_5_403a4c54301058c6.jpg', '2026-04-16', 20, 'co_maker_id_front_5_2cfd3660e688ba5e.pdf', 'co_maker_id_back_5_40a7d0452dca7bad.png', 0),
(8, 6, 100000.00, 'pang star ucks', 36, 20000.00, 'SOUTHVILLE I ELEMENTARY SCHOOL', 'Special Education Teacher III', '20', 'Permanent', 'Refrea, Mar John Santiago', 'Special Education Teacher II', 'SAN ISIDRO ELEMENTARY SCHOOL', 20000.00, 'Permanent', '', '', 'approved', 3, 'accountant', 'Kian Andrei Miranda', '2026-04-14 03:12:33', 3042.19, 109518.97, 9518.97, '2026-04-14 03:10:00', '2026-04-06 16:00:00', NULL, 'refreamarjohn91@gmail.com', NULL, NULL, '2023-12-15', 20, '', '', '2026-04-22', 20, '', '', 1),
(9, 7, 100000.00, 'pang starbuck ko lang po', 12, 20000.00, 'BACLARAN ELEMENTARY SCHOOL', 'Teacher III', '2', 'Permanent', 'Refrea, Mar John SAntiago', 'Special Education Teacher I', 'SOUTHVILLE I ELEMENTARY SCHOOL', 20000.00, 'Permanent', '', '', 'approved', 3, 'accountant', 'Kian Andrei Miranda', '2026-04-14 03:17:23', 8606.64, 103279.72, 3279.72, '2026-04-18 03:16:00', '2026-04-13 16:00:00', NULL, 'refreamarjohn91@gmail.com', NULL, NULL, '2026-04-23', 19, '', '', '2026-04-14', 20, '', '', 1),
(10, 5, 100000.00, 'dawdawdawdaw', 18, 20000.00, 'SOUTHVILLE I ELEMENTARY SCHOOL', 'Special Education Teacher II', '19', 'Contractual', 'Refrea, Mar John S.', 'Special Education Teacher III', 'SOUTHVILLE I ELEMENTARY SCHOOL', 20000.00, 'Permanent', 'borrower_payslip_5_e71ce13d92979a77.png', 'co_maker_payslip_5_31a8c8394259e3ef.pdf', 'approved', 1, 'admin', 'SDO Cabuyao', '2026-04-14 05:08:20', 5823.17, 104817.11, 4817.11, NULL, '2026-04-13 16:00:00', '', 'refreamarjohn91@gmail.com', 7, 57616.80, '2026-04-23', 20000, 'borrower_id_front_5_0b7eeb23ef5fdde1.pdf', 'borrower_id_back_5_61d507a3aa76b417.pdf', '2026-04-16', 20, 'co_maker_id_front_5_afd9c98d4d957c00.pdf', 'co_maker_id_back_5_430fb2ca63632bd1.png', 0);

-- --------------------------------------------------------

--
-- Table structure for table `loan_skip_months`
--

CREATE TABLE `loan_skip_months` (
  `id` int(11) NOT NULL,
  `loan_id` int(11) NOT NULL,
  `skip_ym` char(7) NOT NULL COMMENT 'Year-month YYYY-MM',
  `notes` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `created_by` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `title` varchar(150) NOT NULL,
  `message` text NOT NULL,
  `type` varchar(30) DEFAULT 'info',
  `is_read` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`id`, `user_id`, `title`, `message`, `type`, `is_read`, `created_at`) VALUES
(1, 2, 'Loan Rejected', 'Rejected Loan Application - Mar John Santiago Refrea for ₱100,000.00. Comment: aray mo pakak', 'danger', 0, '2026-04-13 08:35:55'),
(2, 2, 'Loan Approved', 'Approved Loan Application - Mar John Santiago Refrea for ₱100,000.00.', 'success', 0, '2026-04-13 08:39:52'),
(3, 2, 'Loan Approved', 'Approved Loan Application - Mar John Santiago Refrea for ₱100,000.00.', 'success', 0, '2026-04-13 08:54:12'),
(4, 2, 'Loan Released', 'Your loan application #3 has been released. Amount: ₱100,000.00.', 'success', 1, '2026-04-13 08:54:56'),
(5, 5, 'Loan Rejected', 'Rejected Loan Application - Dino Patiga Larino for ₱100,000.00. Comment: walang napong pera', 'danger', 0, '2026-04-14 02:44:59'),
(6, 5, 'Loan Approved', 'Approved Loan Application - Dino Patiga Larino for ₱100,000.00. Comment: libre mo ko ha', 'success', 0, '2026-04-14 02:47:07'),
(7, 5, 'Loan Released', 'Your loan application has been released. Amount: ₱100,000.00.', 'success', 0, '2026-04-14 02:54:31'),
(8, 2, 'Co-Maker Used on Loan Application', 'Dino Patiga Larino listed you as co-maker.\nLoan Purpose: dawdawdawdaw\nLoan Amount: ₱100,000.00.', 'info', 0, '2026-04-14 03:25:01'),
(9, 5, 'Loan Approved', 'Approved Loan Application - Dino Patiga Larino for ₱100,000.00.', 'success', 0, '2026-04-14 05:08:20'),
(10, 2, 'Loan Approved (Co-Maker)', 'Approved Loan Application - Dino Patiga Larino for ₱100,000.00. Loan Purpose: dawdawdawdaw.', 'success', 0, '2026-04-14 05:08:20'),
(11, 2, 'Loan Approved', 'Approved Loan Application - Mar John Santiago Refrea for ₱100,000.00.', 'success', 0, '2026-04-14 05:08:42'),
(12, 4, 'Loan Approved (Co-Maker)', 'Approved Loan Application - Mar John Santiago Refrea for ₱100,000.00. Loan Purpose: dawdmkawd klawlknsdkf nsadkfn sdklfns dklfn skldfn ksdanf ksdnf klsda.', 'success', 0, '2026-04-14 05:08:42');

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_pending`
--

CREATE TABLE `password_reset_pending` (
  `id` int(11) NOT NULL,
  `email` varchar(100) NOT NULL,
  `otp_hash` varchar(255) NOT NULL,
  `expires_at` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `password_reset_pending`
--

INSERT INTO `password_reset_pending` (`id`, `email`, `otp_hash`, `expires_at`, `created_at`) VALUES
(2, 'sdoofcabuyao@gmail.com', '$2y$10$jtCyMDgbeeMCvqBJH0IMM.S9XkNRMaKlpECCw958uEXBLZ6azdXW2', 1775920527, '2026-04-11 15:05:27');

-- --------------------------------------------------------

--
-- Table structure for table `registration_pending`
--

CREATE TABLE `registration_pending` (
  `id` int(11) NOT NULL,
  `email` varchar(100) NOT NULL,
  `otp_hash` varchar(255) NOT NULL,
  `expires_at` int(11) NOT NULL,
  `reg_data` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `role` enum('admin','borrower','accountant') DEFAULT 'borrower',
  `profile_photo` varchar(255) DEFAULT NULL,
  `deped_id` varchar(50) DEFAULT NULL,
  `contact_number` varchar(20) DEFAULT NULL,
  `birth_date` date DEFAULT NULL,
  `gender` varchar(10) DEFAULT NULL,
  `civil_status` varchar(20) DEFAULT NULL,
  `home_address` text DEFAULT NULL,
  `first_name` varchar(50) DEFAULT NULL,
  `middle_name` varchar(50) DEFAULT NULL,
  `surname` varchar(50) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `user_status` varchar(20) NOT NULL DEFAULT 'active',
  `last_login_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `email`, `password`, `full_name`, `role`, `profile_photo`, `deped_id`, `contact_number`, `birth_date`, `gender`, `civil_status`, `home_address`, `first_name`, `middle_name`, `surname`, `created_at`, `user_status`, `last_login_at`) VALUES
(1, 'sdoofcabuyao', 'sdoofcabuyao@gmail.com', '$2y$10$UddLxDfVwxHcsjVV3HmbBO01FxySkn9h.bmi7sO00sgvdDJ6gbeMO', 'SDO Cabuyao', 'admin', 'uploads/profile_pictures/user_13_1771897015.jpg', '2222223', '09999999999', NULL, NULL, NULL, 'dawdawdaw', NULL, NULL, NULL, '2026-02-24 00:33:42', 'active', '2026-04-14 05:31:52'),
(2, 'Marjoohn', 'refreamarjohn91@gmail.com', '$2y$10$b6eN3aE0WSeJwI5/V3lsA.aM0PTKfzl98e.q.OlX05lTaZTSh/tuC', 'Mar John Santiago Refrea', 'borrower', 'uploads/profile_pictures/user_2_1775920968.jpg', '1234567', '09999999999', '2026-04-11', 'Male', 'Single', '0175 Purok 1, Brgy. Butong, Cabuyao, Laguna 4025', 'Mar John', 'Santiago', 'Refrea', '2026-04-11 15:21:20', 'active', '2026-04-14 06:08:52'),
(3, 'kiannnnn', 'marjohnrefrea123456@gmail.com', '$2y$10$NptuntKdnCH0ugEVe6NhqewZF90IGv8LoyAGY1.NYKklTrecYRay6', 'Kian Andrei Miranda', 'accountant', 'uploads/profile_pictures/user_3_1776135599.jpg', '', '09999999999', NULL, NULL, NULL, 'dawdawda vdawd aw', NULL, NULL, NULL, '2026-04-11 16:03:24', 'active', '2026-04-14 00:13:15'),
(4, 'marjohnrefrea1215', 'marjohnrefrea1215@gmail.com', '$2y$10$iBI09FRuCZPITHo7ylwRNe3MbvXPWkf4NTviA96NXNNuUANjoIHau', 'Refrea, Macky Santiago', 'borrower', NULL, '1234567', '09999999998', '2026-04-14', NULL, NULL, NULL, 'Macky', 'Santiago', 'Refrea', '2026-04-14 00:21:25', 'active', NULL),
(5, 'DPLarino', 'dino.larino@deped.gov.ph', '$2y$10$ssa2aplME2./7Mj5bwdH2uMKvnHaeivcC/eE1a5Zi/lsfQtQWeB52', 'Dino Patiga Larino', 'borrower', NULL, '6472099', '09353574126', '1999-11-04', 'Male', 'Single', 'Sitio Watawat L.A Compound, Lecheria, Cabuyao, Laguna 4025', 'Dino', 'Patiga', 'Larino', '2026-04-14 02:37:29', 'active', '2026-04-14 03:12:58'),
(6, 'bagomhonjhusrell', 'bagomhonjhusrell@gamail.com', '$2y$10$ORT1IuN.d1gjHyInansucOMMPgvVjTQSRYo6GDXHRN.NpuqsdEgO.', 'Bago, Mhon Sir', 'borrower', NULL, '1231233', '09999999999', '2026-04-02', NULL, NULL, NULL, 'Mhon', 'Sir', 'Bago', '2026-04-14 03:12:26', 'active', NULL),
(7, 'bagomhonjhusre5902', 'bagomhonjhusrell@gmail.com', '$2y$10$d3Tu8drQVoboYMMCSy4QDuU.GRFj3OUlvTiZeBRY1zPMwS4V17Br6', 'Bago, Mhon Sir', 'borrower', NULL, '1231233', '09999999922', '2026-04-24', NULL, NULL, NULL, 'Mhon', 'Sir', 'Bago', '2026-04-14 03:17:16', 'active', '2026-04-14 03:20:59');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `audit_logs`
--
ALTER TABLE `audit_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_created_at` (`created_at`),
  ADD KEY `idx_actor_id` (`actor_id`),
  ADD KEY `idx_action_type` (`action_type`),
  ADD KEY `idx_user_role` (`user_role`),
  ADD KEY `idx_page_name` (`page_name`);

--
-- Indexes for table `deductions`
--
ALTER TABLE `deductions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `loan_id` (`loan_id`),
  ADD KEY `borrower_id` (`borrower_id`),
  ADD KEY `posted_by` (`posted_by`);

--
-- Indexes for table `fund_ledger`
--
ALTER TABLE `fund_ledger`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `loans`
--
ALTER TABLE `loans`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `loan_skip_months`
--
ALTER TABLE `loan_skip_months`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uk_loan_skip` (`loan_id`,`skip_ym`),
  ADD KEY `created_by` (`created_by`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_user_id` (`user_id`),
  ADD KEY `idx_is_read` (`is_read`),
  ADD KEY `idx_created_at` (`created_at`);

--
-- Indexes for table `password_reset_pending`
--
ALTER TABLE `password_reset_pending`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_email` (`email`),
  ADD KEY `idx_expires` (`expires_at`);

--
-- Indexes for table `registration_pending`
--
ALTER TABLE `registration_pending`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_email` (`email`),
  ADD KEY `idx_expires` (`expires_at`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `audit_logs`
--
ALTER TABLE `audit_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=91;

--
-- AUTO_INCREMENT for table `deductions`
--
ALTER TABLE `deductions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `fund_ledger`
--
ALTER TABLE `fund_ledger`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `loans`
--
ALTER TABLE `loans`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `loan_skip_months`
--
ALTER TABLE `loan_skip_months`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `password_reset_pending`
--
ALTER TABLE `password_reset_pending`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `registration_pending`
--
ALTER TABLE `registration_pending`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `deductions`
--
ALTER TABLE `deductions`
  ADD CONSTRAINT `deductions_ibfk_1` FOREIGN KEY (`loan_id`) REFERENCES `loans` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `deductions_ibfk_2` FOREIGN KEY (`borrower_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `deductions_ibfk_3` FOREIGN KEY (`posted_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `loans`
--
ALTER TABLE `loans`
  ADD CONSTRAINT `loans_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `loan_skip_months`
--
ALTER TABLE `loan_skip_months`
  ADD CONSTRAINT `loan_skip_months_ibfk_1` FOREIGN KEY (`loan_id`) REFERENCES `loans` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `loan_skip_months_ibfk_2` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `notifications_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
