-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Sep 11, 2025 at 09:18 AM
-- Server version: 10.4.28-MariaDB
-- PHP Version: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `skillbridge`
--

-- --------------------------------------------------------

--
-- Table structure for table `employers`
--

CREATE TABLE `employers` (
  `id` int(11) NOT NULL,
  `company_name` varchar(255) DEFAULT NULL,
  `company_logo` varchar(255) DEFAULT NULL,
  `industry` varchar(100) DEFAULT NULL,
  `location` varchar(255) DEFAULT NULL,
  `contact_person` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `employersreg`
--

CREATE TABLE `employersreg` (
  `id` int(11) NOT NULL,
  `business_name` varchar(255) DEFAULT NULL,
  `contact_person` varchar(255) DEFAULT NULL,
  `industry` varchar(255) DEFAULT NULL,
  `location` varchar(255) DEFAULT NULL,
  `mobile_number` bigint(20) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `hiring_timeline` varchar(255) DEFAULT NULL,
  `preferred_language` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `employersreg`
--

INSERT INTO `employersreg` (`id`, `business_name`, `contact_person`, `industry`, `location`, `mobile_number`, `email`, `password`, `hiring_timeline`, `preferred_language`, `created_at`) VALUES
(1, 'SkillBridge Pvt Ltd', 'Dhayalan', 'Construction', 'Puducherry', 9876543210, 'dhayalan@skillbridge.com', '$2y$10$oj.4H/GexFA9TWxq8ms0k.jnoGo9WNE7AUtVI/1SkJAdtoYZ5G1Oe', 'Immediately', 'Tamil', '2025-08-08 10:16:13'),
(4, 'SkillBridge Pvt Ltd', 'Dhayalan', 'Construction', 'Puducherry', 9876543212, 'sangee@skillbridge.com', 'Dha@1234', 'Immediately', 'Tamil', '2025-08-08 10:23:51'),
(5, 'SkillBridge Pvt Ltd', 'Dhayalan', 'Construction', 'Puducherry', 9876543219, 'Dharshu@skillbridge.com', '$2y$10$oyuC7MU1fW/oafOp4F0SZu83eFiKBB/RP9W2QhiShBIxXwPpo1LLu', 'Immeditely', 'Tamil', '2025-08-08 10:34:53'),
(6, 'SkillBridge Pvt Ltd', 'Dhayalan', 'Construction', 'Puducherry', 9876543217, 'sangee@gmail.com', '1234567', 'Immediately', 'Tamil', '2025-08-21 03:25:17'),
(7, 'Peace', 'Dhadakan', 'Trust', 'Tindivanam', 9952148617, 'Dhayalan@gmail.com', '$2y$10$SXq5LyO8NwRT6SSbju2/pOLge1BugFKNOy6H4GkPXHrIdeIwn3ZrS', '7 days', 'Tamil', '2025-08-25 07:50:59'),
(8, 'RRR', 'Dhayalan', 'food', 'Puducherry', 8015610562, 'Dhayalan@gmail.cm', '$2y$10$1tmfI/BPHV4dWDMPFaRkGekTCaPqal7GRsoZjF2MUrA4nD2UgNlFS', 'Immediately', 'Tamil', '2025-08-25 07:56:47'),
(9, 'Cuz', 'Dhaaa', ' World', 'Puducherry', 963852741, 'Dhaya@gmail.com', '$2y$10$VKhJn06HIZMngb5.K4MkPe1OFy17dFUdPdJashaWWfYsqvVa8sct.', '5 days', 'Tamil', '2025-08-30 08:54:58');

-- --------------------------------------------------------

--
-- Table structure for table `employer_notifications`
--

CREATE TABLE `employer_notifications` (
  `id` int(11) NOT NULL,
  `employer_id` int(11) NOT NULL,
  `worker_id` int(11) DEFAULT NULL,
  `title` varchar(255) NOT NULL,
  `message` text NOT NULL,
  `type` varchar(50) NOT NULL,
  `time_sent` datetime DEFAULT current_timestamp(),
  `status` enum('unread','read') DEFAULT 'unread'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_apply`
--

CREATE TABLE `job_apply` (
  `id` int(11) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone_number` varchar(20) NOT NULL,
  `experience_level` varchar(50) DEFAULT NULL,
  `resume_file_path` varchar(255) DEFAULT NULL,
  `message_to_employer` text DEFAULT NULL,
  `is_confirmed` tinyint(1) DEFAULT 0,
  `applied_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `job_apply`
--

INSERT INTO `job_apply` (`id`, `full_name`, `email`, `phone_number`, `experience_level`, `resume_file_path`, `message_to_employer`, `is_confirmed`, `applied_at`) VALUES
(1, 'John Doe', 'john@example.com', '9876543210', '', 'uploads/1753171759_sample_resume.pdf', 'Excited to apply!	', 2, '2025-07-22 08:09:19'),
(2, 'John Doe', 'john@example.com', '9876543210', '', 'uploads/1753697174_sample_resume.pdf', 'Excited to apply!	', 1, '2025-07-28 10:06:14'),
(3, 'John Doe', 'john@example.com', '9876543210', '', 'uploads/1753869305_sample_resume.pdf', 'Excited to apply!	', 1, '2025-07-30 09:55:05'),
(4, 'John Doe', 'john@example.com', '9876543210', '', 'uploads/1755495847_sample_resume.pdf', 'Excited to apply!	', 1, '2025-08-18 05:44:07'),
(5, 'John Doe', 'john@example.com', '78979456543', '', 'uploads/1755746089_sample_resume.pdf', 'Excited to apply!	', 1, '2025-08-21 03:14:49'),
(6, 'John Doe', 'john@example.com', '9876543210', '', 'uploads/1755750678_sample_resume.pdf', 'Excited to apply!	', 1, '2025-08-21 04:31:18'),
(7, 'John Doe', 'john@example.com', '9876543210', '', 'uploads/1755765613_sample_resume.pdf', 'Excited to apply!	', 1, '2025-08-21 08:40:13'),
(8, 'John Doe', 'john@example.com', '9876543210', '', 'uploads/1756439326_sample_resume.pdf', 'Excited to apply!	', 1, '2025-08-29 03:48:46'),
(9, 'Hello', 'Hellow@gmail.com', '9638527410', 'Mid-Level', '', '', 1, '2025-08-29 05:54:41'),
(10, '', '', '', '', '', '', 1, '2025-08-30 04:03:44'),
(11, 'Dhayalan', 'Test@gmail.com', '987456321', 'Entry Level', '', '', 1, '2025-09-02 08:02:12'),
(12, 'Dhaya', 'Test@gmail.com', '963258741', 'Mid-Level', '', '', 1, '2025-09-02 08:03:30'),
(13, 'Ryomen Sukuna', 'Sukuna@gmail.com', '963852741', 'Expert', '', '', 1, '2025-09-04 03:46:38'),
(14, 'John Doe', 'john@example.com', '9876543210', '', 'uploads/1756964525_sample_resume.pdf', 'Excited to apply!	', 2, '2025-09-04 05:42:05');

-- --------------------------------------------------------

--
-- Table structure for table `job_postings`
--

CREATE TABLE `job_postings` (
  `id` int(11) NOT NULL,
  `job_description` text NOT NULL,
  `number_of_workers` int(11) NOT NULL,
  `pay_rate` decimal(10,2) NOT NULL,
  `job_type` enum('Daily','Full-time','Part-time') NOT NULL,
  `start_date` date NOT NULL,
  `start_time` time NOT NULL,
  `location` varchar(255) NOT NULL,
  `additional_notes` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `user_id` int(11) DEFAULT NULL,
  `job_title` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `job_postings`
--

INSERT INTO `job_postings` (`id`, `job_description`, `number_of_workers`, `pay_rate`, `job_type`, `start_date`, `start_time`, `location`, `additional_notes`, `created_at`, `user_id`, `job_title`) VALUES
(1, 'Need 2 laborers for tiling	', 2, 350.00, 'Daily', '2025-07-25', '09:00:00', 'Puducherry, Tamil Nadu', 'Bring tools if available', '2025-07-22 08:28:05', NULL, NULL),
(2, 'Need 2 laborers for tiling	', 2, 350.00, 'Daily', '2025-07-25', '09:00:00', 'Puducherry, Tamil Nadu', 'Bring tools if available', '2025-07-28 10:06:18', NULL, NULL),
(3, 'Need 2 laborers for tiling	', 2, 350.00, 'Daily', '2025-07-25', '09:00:00', 'Puducherry, Tamil Nadu', 'Bring tools if available', '2025-07-30 09:54:53', NULL, NULL),
(4, 'Need 2 laborers for tiling	', 2, 350.00, 'Daily', '2025-07-25', '09:00:00', 'Puducherry, Tamil Nadu', 'Bring tools if available', '2025-08-12 04:39:28', NULL, NULL),
(5, 'Need 2 laborers for tiling	', 2, 350.00, 'Daily', '2025-07-25', '09:00:00', 'Puducherry, Tamil Nadu', 'Bring tools if available', '2025-08-20 02:51:51', NULL, NULL),
(6, 'Need 2 laborers for tiling	', 2, 350.00, 'Daily', '2025-07-25', '09:00:00', 'Puducherry, Tamil Nadu', 'Bring tools if available', '2025-08-20 02:56:57', NULL, NULL),
(12, 'Need 2 laborers for tiling	', 2, 350.00, 'Daily', '2025-07-25', '09:00:00', 'Puducherry, Tamil Nadu', 'Bring tools if available', '2025-08-21 03:14:41', 1, NULL),
(15, 'Need 2 laborers for tiling	', 2, 350.00, 'Daily', '2025-07-25', '09:00:00', 'Puducherry, Tamil Nadu', 'Bring tools if available', '2025-08-22 04:33:57', 1, NULL),
(16, 'Need 2 laborers for tiling	', 2, 350.00, 'Daily', '2025-07-25', '09:00:00', 'Puducherry, Tamil Nadu', 'Bring tools if available', '2025-08-22 07:57:14', 1, NULL),
(17, 'Cjhgfsuhf', 3, 200.00, 'Full-time', '2025-08-22', '13:35:39', 'Tindivan', '', '2025-08-22 08:06:31', 1, NULL),
(18, 'Need 2 laborers for tiling	', 2, 350.00, 'Daily', '2025-07-25', '09:00:00', 'Puducherry, Tamil Nadu', 'Bring tools if available', '2025-09-02 02:52:24', 1, NULL),
(19, 'Need 2 laborers for tiling	', 2, 350.00, 'Daily', '2025-07-25', '09:00:00', 'Puducherry, Tamil Nadu', 'Bring tools if available', '2025-09-02 03:14:14', 1, NULL),
(20, 'test	', 7, 350.00, 'Daily', '2025-07-25', '09:00:00', 'Puducherry, Tamil Nadu', 'Bring tools if available', '2025-09-02 03:15:06', 1, NULL),
(21, 'test	', 7, 350.00, 'Daily', '2025-07-25', '09:00:00', 'Puducherry, Tamil Nadu', 'Bring tools if available', '2025-09-02 03:15:08', 1, NULL),
(22, 'resters ', 2, 100.00, 'Daily', '2025-09-12', '00:00:12', 'chennai', 'skilled only', '2025-09-02 03:57:19', 1, 'tester'),
(23, 'resters ', 2, 100.00, 'Daily', '2025-09-12', '00:00:12', 'chennai', 'skilled only', '2025-09-02 04:04:02', 1, 'tester'),
(24, 'resters ', 2, 100.00, 'Daily', '2025-09-12', '00:00:12', 'chennai', 'skilled only', '2025-09-02 04:18:38', 1, 'tester'),
(25, 'resters ', 2, 100.00, 'Daily', '2025-09-12', '00:00:12', 'chennai', 'skilled only', '2025-09-02 04:18:43', 1, 'tester'),
(26, 'Ggggggggg', 12, 1000.00, 'Daily', '2025-09-02', '09:57:00', 'Chennai', 'Dhhhhh', '2025-09-02 04:28:08', 1, 'Tttttttt'),
(27, 'resters ', 2, 100.00, 'Daily', '2025-09-12', '00:00:12', 'chennai', 'skilled only', '2025-09-02 04:29:27', 1, 'tester'),
(28, 'resters ', 2, 100.00, 'Daily', '2025-09-12', '00:00:12', 'chennai', 'skilled only', '2025-09-02 05:04:49', 1, 'tester'),
(29, 'Lllllllllllllllll', 1, 1000.00, 'Daily', '2025-09-02', '12:37:00', 'Chennai', 'Lkljj', '2025-09-02 07:08:52', 1, 'Yyyyyyyyyy');

-- --------------------------------------------------------

--
-- Table structure for table `saved_jobs`
--

CREATE TABLE `saved_jobs` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `job_id` int(11) NOT NULL,
  `saved_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `job_description` text DEFAULT NULL,
  `number_of_workers` int(11) DEFAULT NULL,
  `pay_rate` decimal(10,2) DEFAULT NULL,
  `job_type` varchar(50) DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `start_time` time DEFAULT NULL,
  `location` varchar(255) DEFAULT NULL,
  `additional_notes` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT '0000-00-00 00:00:00'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `saved_jobs`
--

INSERT INTO `saved_jobs` (`id`, `user_id`, `job_id`, `saved_at`, `job_description`, `number_of_workers`, `pay_rate`, `job_type`, `start_date`, `start_time`, `location`, `additional_notes`, `created_at`) VALUES
(3, 4, 13, '2025-08-30 08:35:42', 'Need 2 laborers for tiling	', 2, 0.00, 'Daily', '2025-07-25', '09:00:00', 'Puducherry, Tamil Nadu', 'Bring tools', '2025-08-30 05:05:42'),
(4, 4, 4, '2025-08-30 08:51:34', 'Need 2 laborers for tiling	', 2, 0.00, 'Daily', '2025-07-25', '09:00:00', 'Puducherry, Tamil Nadu', 'Bring tools', '2025-08-30 05:21:34'),
(5, 4, 1, '2025-09-02 08:02:20', 'Need 2 laborers for tiling	', 2, 0.00, 'Daily', '2025-07-25', '09:00:00', 'Puducherry, Tamil Nadu', 'Bring tools', '2025-09-02 04:32:20'),
(6, 4, 1, '2025-09-02 08:02:21', 'Need 2 laborers for tiling	', 2, 0.00, 'Daily', '2025-07-25', '09:00:00', 'Puducherry, Tamil Nadu', 'Bring tools', '2025-09-02 04:32:21'),
(7, 4, 1, '2025-09-02 08:02:21', 'Need 2 laborers for tiling	', 2, 0.00, 'Daily', '2025-07-25', '09:00:00', 'Puducherry, Tamil Nadu', 'Bring tools', '2025-09-02 04:32:21'),
(8, 4, 1, '2025-09-02 08:02:22', 'Need 2 laborers for tiling	', 2, 0.00, 'Daily', '2025-07-25', '09:00:00', 'Puducherry, Tamil Nadu', 'Bring tools', '2025-09-02 04:32:22'),
(9, 4, 1, '2025-09-02 08:02:22', 'Need 2 laborers for tiling	', 2, 0.00, 'Daily', '2025-07-25', '09:00:00', 'Puducherry, Tamil Nadu', 'Bring tools', '2025-09-02 04:32:22'),
(10, 4, 1, '2025-09-02 08:02:22', 'Need 2 laborers for tiling	', 2, 0.00, 'Daily', '2025-07-25', '09:00:00', 'Puducherry, Tamil Nadu', 'Bring tools', '2025-09-02 04:32:22'),
(11, 4, 1, '2025-09-02 08:03:33', 'Need 2 laborers for tiling	', 2, 0.00, 'Daily', '2025-07-25', '09:00:00', 'Puducherry, Tamil Nadu', 'Bring tools', '2025-09-02 04:33:33'),
(12, 4, 1, '2025-09-02 08:03:34', 'Need 2 laborers for tiling	', 2, 0.00, 'Daily', '2025-07-25', '09:00:00', 'Puducherry, Tamil Nadu', 'Bring tools', '2025-09-02 04:33:34'),
(13, 4, 2, '2025-09-10 03:13:56', 'Need 2 laborers for tiling	', 2, 0.00, 'Daily', '2025-07-25', '09:00:00', 'Puducherry, Tamil Nadu', 'Bring tools', '2025-09-09 23:43:56'),
(14, 1, 101, '2025-09-10 03:29:04', 'Need 2 laborers for tiling', 2, 350.00, 'Daily', '2025-09-02', '09:00:00', 'Puducherry', 'Bring tools', '2025-09-09 23:59:04');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `mobile` varchar(15) NOT NULL,
  `password` varchar(255) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `mobile`, `password`, `email`, `created_at`) VALUES
(1, 'iruba', '7895461230', '123', 'a@a.c', '2025-07-22 03:31:36');

-- --------------------------------------------------------

--
-- Table structure for table `videodetails`
--

CREATE TABLE `videodetails` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `url` varchar(255) NOT NULL,
  `thumbnail` varchar(255) DEFAULT NULL,
  `uploaded_by` varchar(100) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `videos`
--

CREATE TABLE `videos` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `url` varchar(255) NOT NULL,
  `thumbnail` varchar(255) DEFAULT NULL,
  `uploaded_by` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `videos`
--

INSERT INTO `videos` (`id`, `title`, `description`, `url`, `thumbnail`, `uploaded_by`, `created_at`) VALUES
(1, ' Sample Training Video', 'This video explains basic exercises', 'https://example.com/videos/training1.mp4', 'https://example.com/thumbnails/training1.jpg', '101', '2025-08-21 04:26:42'),
(2, ' Sample Training Video', 'This video explains basic exercises', 'https://example.com/videos/training1.mp4', 'https://example.com/thumbnails/training1.jpg', '101', '2025-08-21 04:31:29');

-- --------------------------------------------------------

--
-- Table structure for table `workernotifications`
--

CREATE TABLE `workernotifications` (
  `id` int(11) NOT NULL,
  `worker_id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `message` text NOT NULL,
  `time_sent` datetime DEFAULT current_timestamp(),
  `status` enum('unread','read') DEFAULT 'unread'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `workers`
--

CREATE TABLE `workers` (
  `id` int(11) NOT NULL,
  `full_name` varchar(255) DEFAULT NULL,
  `age` int(11) DEFAULT NULL,
  `location` varchar(255) DEFAULT NULL,
  `skills` text DEFAULT NULL,
  `availability` varchar(100) DEFAULT NULL,
  `preferred_language` varchar(100) DEFAULT NULL,
  `mobile_number` varchar(20) NOT NULL,
  `mail_id` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `id_proof_file` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `workers`
--

INSERT INTO `workers` (`id`, `full_name`, `age`, `location`, `skills`, `availability`, `preferred_language`, `mobile_number`, `mail_id`, `password`, `id_proof_file`) VALUES
(2, 'dhaya', 1, 'chennai', 'React,JavaScript,UI/UX', 'Full-time', 'tamil,english', '9876543213', '', '', 'uploads/9876543213.pdf'),
(3, 'dhaya', 1, 'chennai', 'React,JavaScript,UI/UX', 'Full-time', 'tamil,english', '9876543213', '', '', 'uploads/9876543213.pdf'),
(4, 'dhaya', 1, 'chennai', 'React,JavaScript,UI/UX', 'Full-time', 'tamil,english', '9876543213', 'dhayalan@gmail.com', '$2y$10$P38EOrWG0hAjbzRpkbt0GONd1LvAJtVqWRkz9mFFuU5bK7MDu1O/G', 'uploads/sample_resume.pdf'),
(5, 'dhaya', 1, 'chennai', 'React,JavaScript,UI/UX', 'Full-time', 'tamil,english', '9876543213', 'dhayalan@gmail.com', '$2y$10$hTXLQnsbwPjC5tG9SQpA6eGSX6Pi0gRshooo72Xk3Yu4Ra3hahlx2', 'uploads/sample_resume.pdf'),
(6, 'dhaya', 1, 'chennai', 'React,JavaScript,UI/UX', 'Full-time', 'tamil,english', '9876543213', 'dhayalan@gmail.com', '$2y$10$O51ZjjTF9bYbH8hRTevbc.CkksBN0mIqnQmtwmlGyLpV4lIlTYnyu', 'uploads/sample_resume.pdf'),
(7, 'dhaya', 1, 'chennai', 'React,JavaScript,UI/UX', 'Full-time', 'tamil,english', '9876543213', 'dhayalan@gmail.com', '$2y$10$lyox8e/LbhCpVOi1/qlRz.1nnZsbW94ItiaYHs3V19vSODqAwemKm', 'uploads/sample_resume.pdf'),
(8, 'dhaya', 1, 'chennai', 'React,JavaScript,UI/UX', 'Full-time', 'tamil,english', '9876543213', 'dhayalan@gmail.com', '$2y$10$k3FoW8H2IlTmzrsuWmvy3OusB2P3QvFjfKDEPQNYs0kYeXRVOZH1e', 'uploads/sample_resume.pdf'),
(9, 'dhaya', 1, 'chennai', 'React,JavaScript,UI/UX', 'Full-time', 'tamil,english', '9876543213', 'dhayalan@gmail.com', '$2y$10$HQhdZeRYA/SVASi1Jtj8uOj.nCOjyRqE7h9/gXuDyG219z/Z1Fo9C', 'uploads/sample_resume.pdf'),
(10, 'dhaya', 1, 'chennai', 'React,JavaScript,UI/UX', 'Full-time', 'tamil,english', '9876543213', 'dhayalan@gmail.com', '$2y$10$LYo/.XXv11OySFVXeh8Y..vdkgZVx5EKVXTpZnmnOjdxfAlbxMiE2', 'uploads/sample_resume.pdf'),
(11, 'Dhayalan', 123, 'Tindivan', 'React', 'Within a month', 'Tamil', '123466544', 'Dhayalan@gmail.com', '$2y$10$MpHTwWS0ie8E4U1cxsgZl.CihEojurbnDFR5jRCm01/AT8DrCuV3K', 'uploads/file-example_PDF_500_kB.pdf'),
(12, 'Dhayalan', 20, 'Chennai', 'React', 'Immediately', 'Tamil', '956487123', 'Dhayalan@gmail.cm', '$2y$10$GqPV0C2CBdRpaYrm7sf.r.tBcNk9ErEb.9WmqphHzpxXHWkyM0zNS', 'uploads/file-example_PDF_500_kB.pdf');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `employers`
--
ALTER TABLE `employers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `employersreg`
--
ALTER TABLE `employersreg`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `employer_notifications`
--
ALTER TABLE `employer_notifications`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `job_apply`
--
ALTER TABLE `job_apply`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `job_postings`
--
ALTER TABLE `job_postings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_user` (`user_id`);

--
-- Indexes for table `saved_jobs`
--
ALTER TABLE `saved_jobs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `mobile` (`mobile`);

--
-- Indexes for table `videodetails`
--
ALTER TABLE `videodetails`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `videos`
--
ALTER TABLE `videos`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `workernotifications`
--
ALTER TABLE `workernotifications`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `workers`
--
ALTER TABLE `workers`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `employers`
--
ALTER TABLE `employers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `employersreg`
--
ALTER TABLE `employersreg`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `employer_notifications`
--
ALTER TABLE `employer_notifications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `job_apply`
--
ALTER TABLE `job_apply`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `job_postings`
--
ALTER TABLE `job_postings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- AUTO_INCREMENT for table `saved_jobs`
--
ALTER TABLE `saved_jobs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `videodetails`
--
ALTER TABLE `videodetails`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `videos`
--
ALTER TABLE `videos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `workernotifications`
--
ALTER TABLE `workernotifications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `workers`
--
ALTER TABLE `workers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `job_postings`
--
ALTER TABLE `job_postings`
  ADD CONSTRAINT `fk_user` FOREIGN KEY (`user_id`) REFERENCES `employersreg` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
