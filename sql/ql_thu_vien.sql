-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jan 15, 2026 at 08:08 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.1.25

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `ql_thu_vien`
--

-- --------------------------------------------------------

--
-- Table structure for table `books`
--

CREATE TABLE `books` (
  `book_id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `category_id` int(11) DEFAULT NULL,
  `publisher_id` int(11) DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `published_year` int(11) DEFAULT NULL,
  `stock` int(11) NOT NULL
) ;

--
-- Dumping data for table `books`
--

INSERT INTO `books` (`book_id`, `title`, `category_id`, `publisher_id`, `price`, `published_year`, `stock`) VALUES
(1, 'Lập trình C', 1, 1, 85000.00, 2020, 10),
(2, 'Lập trình Java', 1, 1, 120000.00, 2021, 8),
(3, 'SQL Cơ Bản', 1, 2, 95000.00, 2019, 6),
(4, 'Kinh tế vi mô', 2, 1, 110000.00, 2018, 5),
(5, 'Marketing căn bản', 2, 3, 130000.00, 2022, 7),
(6, 'Dế Mèn Phiêu Lưu Ký', 3, 2, 50000.00, 2015, 12),
(7, 'Truyện Kiều', 3, 1, 75000.00, 2016, 9),
(8, 'Vật lý đại cương', 4, 1, 140000.00, 2020, 4),
(9, 'Hóa học vui', 4, 2, 60000.00, 2017, 6),
(10, 'Khám phá vũ trụ', 4, 3, 150000.00, 2021, 3),
(11, 'Cổ tích Việt Nam', 5, 2, 45000.00, 2014, 15),
(12, 'Toán thiếu nhi', 5, 1, 55000.00, 2019, 11),
(13, 'Python nâng cao', 1, 3, 160000.00, 2022, 5),
(14, 'Phân tích dữ liệu', 1, 3, 170000.00, 2023, 4),
(15, 'Kỹ năng sống', 5, 2, 65000.00, 2020, 8);

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `category_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`category_id`, `name`) VALUES
(1, 'Công nghệ thông tin'),
(4, 'Khoa học'),
(2, 'Kinh tế'),
(5, 'Thiếu nhi'),
(3, 'Văn học');

-- --------------------------------------------------------

--
-- Table structure for table `loans`
--

CREATE TABLE `loans` (
  `loan_id` int(11) NOT NULL,
  `member_id` int(11) NOT NULL,
  `loan_date` date NOT NULL,
  `due_date` date NOT NULL,
  `status` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `loans`
--

INSERT INTO `loans` (`loan_id`, `member_id`, `loan_date`, `due_date`, `status`) VALUES
(1, 1, '0000-00-00', '0000-00-00', 'RETURNED'),
(2, 1, '0000-00-00', '2026-01-05', 'RETURNED'),
(3, 2, '0000-00-00', '2026-01-10', 'BORROWED'),
(4, 2, '2026-01-05', '2026-01-13', 'BORROWED'),
(5, 3, '0000-00-00', '0000-00-00', 'RETURNED'),
(6, 3, '2026-01-10', '2026-01-20', 'BORROWED'),
(7, 4, '0000-00-00', '0000-00-00', 'RETURNED'),
(8, 5, '2026-01-07', '2026-01-17', 'BORROWED'),
(9, 6, '2026-01-03', '2026-01-14', 'BORROWED'),
(10, 7, '0000-00-00', '2026-01-07', 'RETURNED'),
(11, 8, '2026-01-09', '2026-01-19', 'BORROWED'),
(12, 1, '2026-01-12', '2026-01-22', 'BORROWED');

-- --------------------------------------------------------

--
-- Table structure for table `loan_items`
--

CREATE TABLE `loan_items` (
  `loan_id` int(11) NOT NULL,
  `book_id` int(11) NOT NULL,
  `qty` int(11) NOT NULL
) ;

--
-- Dumping data for table `loan_items`
--

INSERT INTO `loan_items` (`loan_id`, `book_id`, `qty`) VALUES
(1, 1, 1),
(1, 2, 1),
(2, 3, 2),
(3, 4, 1),
(3, 5, 1),
(3, 6, 1),
(4, 6, 2),
(4, 7, 1),
(5, 7, 1),
(5, 8, 1),
(6, 8, 1),
(6, 9, 1),
(6, 10, 1),
(7, 11, 2),
(8, 9, 1),
(8, 12, 1),
(8, 13, 1),
(9, 10, 1),
(9, 14, 2),
(10, 15, 1),
(11, 1, 1),
(11, 3, 1),
(12, 2, 1),
(12, 4, 1),
(12, 5, 1);

-- --------------------------------------------------------

--
-- Table structure for table `members`
--

CREATE TABLE `members` (
  `member_id` int(11) NOT NULL,
  `full_name` varchar(150) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `created_at` date DEFAULT curdate()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `members`
--

INSERT INTO `members` (`member_id`, `full_name`, `phone`, `created_at`) VALUES
(1, 'Nguyễn Văn A', '090000001', '2026-01-15'),
(2, 'Trần Thị B', '090000002', '2026-01-15'),
(3, 'Lê Văn C', '090000003', '2026-01-15'),
(4, 'Phạm Thị D', '090000004', '2026-01-15'),
(5, 'Hoàng Văn E', '090000005', '2026-01-15'),
(6, 'Đỗ Thị F', '090000006', '2026-01-15'),
(7, 'Bùi Văn G', '090000007', '2026-01-15'),
(8, 'Vũ Thị H', '090000008', '2026-01-15');

-- --------------------------------------------------------

--
-- Table structure for table `publishers`
--

CREATE TABLE `publishers` (
  `publisher_id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `publishers`
--

INSERT INTO `publishers` (`publisher_id`, `name`) VALUES
(1, 'NXB Giáo Dục'),
(3, 'NXB Lao Động'),
(2, 'NXB Trẻ');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `books`
--
ALTER TABLE `books`
  ADD PRIMARY KEY (`book_id`),
  ADD KEY `fk_books_publisher` (`publisher_id`),
  ADD KEY `idx_books_category` (`category_id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`category_id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `loans`
--
ALTER TABLE `loans`
  ADD PRIMARY KEY (`loan_id`),
  ADD KEY `idx_loans_status_due` (`status`,`due_date`),
  ADD KEY `idx_loans_member_date` (`member_id`,`loan_date`);

--
-- Indexes for table `loan_items`
--
ALTER TABLE `loan_items`
  ADD PRIMARY KEY (`loan_id`,`book_id`),
  ADD KEY `idx_loan_items_book` (`book_id`);

--
-- Indexes for table `members`
--
ALTER TABLE `members`
  ADD PRIMARY KEY (`member_id`),
  ADD UNIQUE KEY `phone` (`phone`);

--
-- Indexes for table `publishers`
--
ALTER TABLE `publishers`
  ADD PRIMARY KEY (`publisher_id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `books`
--
ALTER TABLE `books`
  MODIFY `book_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `category_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `loans`
--
ALTER TABLE `loans`
  MODIFY `loan_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `members`
--
ALTER TABLE `members`
  MODIFY `member_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `publishers`
--
ALTER TABLE `publishers`
  MODIFY `publisher_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `books`
--
ALTER TABLE `books`
  ADD CONSTRAINT `fk_books_category` FOREIGN KEY (`category_id`) REFERENCES `categories` (`category_id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_books_publisher` FOREIGN KEY (`publisher_id`) REFERENCES `publishers` (`publisher_id`) ON DELETE SET NULL;

--
-- Constraints for table `loans`
--
ALTER TABLE `loans`
  ADD CONSTRAINT `fk_loans_member` FOREIGN KEY (`member_id`) REFERENCES `members` (`member_id`);

--
-- Constraints for table `loan_items`
--
ALTER TABLE `loan_items`
  ADD CONSTRAINT `fk_li_book` FOREIGN KEY (`book_id`) REFERENCES `books` (`book_id`),
  ADD CONSTRAINT `fk_li_loan` FOREIGN KEY (`loan_id`) REFERENCES `loans` (`loan_id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
