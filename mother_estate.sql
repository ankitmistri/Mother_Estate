-- phpMyAdmin SQL Dump
-- version 5.0.4
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3308
-- Generation Time: Oct 02, 2023 at 02:34 PM
-- Server version: 10.4.17-MariaDB
-- PHP Version: 8.0.2

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `mother_estate`
--

-- --------------------------------------------------------

--
-- Table structure for table `appointment_table`
--

CREATE TABLE `appointment_table` (
  `APPOINTMENT_ID` int(11) NOT NULL,
  `LOGIN_ID` int(11) NOT NULL,
  `PROPERTY_ID` int(11) NOT NULL,
  `NAME` varchar(50) NOT NULL,
  `EMAIL_ID` varchar(50) NOT NULL,
  `TIME_SLOT` varchar(50) NOT NULL,
  `PLATFORM` varchar(20) NOT NULL,
  `TIMESTAMP` varchar(25) NOT NULL,
  `STATUS` int(2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `contactus_table`
--

CREATE TABLE `contactus_table` (
  `CONTACT_ID` int(11) NOT NULL,
  `NAME` varchar(100) NOT NULL,
  `EMAIL_ID` varchar(50) NOT NULL,
  `PHONE_NO` int(10) NOT NULL,
  `SUBJECT` varchar(150) NOT NULL,
  `YOUR_QUERY` varchar(100) NOT NULL,
  `STATUS` int(10) NOT NULL,
  `DATE/TIME` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `faq_table`
--

CREATE TABLE `faq_table` (
  `faq_id` int(11) NOT NULL,
  `question` varchar(200) NOT NULL,
  `answer` varchar(200) NOT NULL,
  `TIMESTAMP` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `feedback_table`
--

CREATE TABLE `feedback_table` (
  `FEEDBACK_ID` int(11) NOT NULL,
  `LOGIN_ID` int(11) NOT NULL,
  `RATING` varchar(10) NOT NULL,
  `COMMENT` varchar(100) NOT NULL,
  `STATUS` int(5) NOT NULL,
  `TIMESTAMP` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `image_table`
--

CREATE TABLE `image_table` (
  `IMAGE_ID` int(50) NOT NULL,
  `PROPERTY_ID` int(50) NOT NULL,
  `IMAGE_NAME` varchar(50) NOT NULL,
  `TIMESTAMP` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `image_table`
--

INSERT INTO `image_table` (`IMAGE_ID`, `PROPERTY_ID`, `IMAGE_NAME`, `TIMESTAMP`) VALUES
(1, 1, '20220314110000ab1.jpg', '2022-03-14 11:00:00'),
(2, 1, 'ab2-1647235800.jpg', '2022-03-14 11:00:00'),
(3, 1, '20220314110000ab3.jpg', '2022-03-14 11:00:00'),
(4, 1, 'ab4-1647235800.jpg', '2022-03-14 11:00:00');

-- --------------------------------------------------------

--
-- Table structure for table `login_table`
--

CREATE TABLE `login_table` (
  `LOGIN_ID` int(11) NOT NULL,
  `NAME` varchar(50) NOT NULL,
  `EMAIL` varchar(30) NOT NULL,
  `PASSWORD` varchar(100) NOT NULL,
  `ROLE` int(10) NOT NULL,
  `DATE/TIME` varchar(20) NOT NULL,
  `STATUS` int(10) NOT NULL,
  `ONLINE` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `login_table`
--

INSERT INTO `login_table` (`LOGIN_ID`, `NAME`, `EMAIL`, `PASSWORD`, `ROLE`, `DATE/TIME`, `STATUS`, `ONLINE`) VALUES
(1, 'Admin', 'admin@gmail.com', 'Admin@123', 0, '', 1, 1);

-- --------------------------------------------------------

--
-- Table structure for table `profileimage_table`
--

CREATE TABLE `profileimage_table` (
  `PROFILEIMAGE_ID` int(11) NOT NULL,
  `LOGIN_ID` int(11) NOT NULL,
  `IMAGE_NAME` varchar(20) NOT NULL,
  `STATUS` int(2) NOT NULL,
  `TIMESTAMP` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `property_category_table`
--

CREATE TABLE `property_category_table` (
  `PROPERTY_CAT_ID` int(50) NOT NULL,
  `PROPERTY_CAT_NAME` varchar(100) NOT NULL,
  `STATUS` int(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `property_category_table`
--

INSERT INTO `property_category_table` (`PROPERTY_CAT_ID`, `PROPERTY_CAT_NAME`, `STATUS`) VALUES
(1, 'SALE', 1),
(2, 'RENT', 1);

-- --------------------------------------------------------

--
-- Table structure for table `property_table`
--

CREATE TABLE `property_table` (
  `PROPERTY_ID` int(50) NOT NULL,
  `PROPERTY_CAT_ID` int(50) NOT NULL,
  `PROPERTY_TYPE_ID` int(11) NOT NULL,
  `LOGIN_ID` int(50) NOT NULL,
  `ADDRESS` varchar(100) NOT NULL,
  `DESCRIPTION` varchar(100) NOT NULL,
  `HALL` int(11) NOT NULL,
  `KITCHEN` int(11) NOT NULL,
  `BEDROOM` int(11) NOT NULL,
  `BUILTYEAR` varchar(10) NOT NULL,
  `PRICE` int(50) NOT NULL,
  `STATUS` int(2) NOT NULL,
  `TIMESTAMP` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `property_table`
--

INSERT INTO `property_table` (`PROPERTY_ID`, `PROPERTY_CAT_ID`, `PROPERTY_TYPE_ID`, `LOGIN_ID`, `ADDRESS`, `DESCRIPTION`, `HALL`, `KITCHEN`, `BEDROOM`, `BUILTYEAR`, `PRICE`, `STATUS`, `TIMESTAMP`) VALUES
(1, 1, 1, 1, '8 AMARJYOT PARK OPP/- COSMOS VILLA NR. MAHADEV NAGAR TEKRA VASTRAL ROAD', 'An Apartment is on sale which is situted in very peace full area and this property is well maitained', 1, 1, 2, '1980', 5223912, 1, '2022-03-14 11:00:00');

-- --------------------------------------------------------

--
-- Table structure for table `property_type`
--

CREATE TABLE `property_type` (
  `PROPERTY_TYPE_ID` int(11) NOT NULL,
  `PROERTY_TYPE_NAME` varchar(25) NOT NULL,
  `PROPERTY_STATUS` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `property_type`
--

INSERT INTO `property_type` (`PROPERTY_TYPE_ID`, `PROERTY_TYPE_NAME`, `PROPERTY_STATUS`) VALUES
(1, 'APARTMENT', 1),
(2, 'VILLA', 1),
(3, 'HOUSE', 1),
(4, 'OFFICE', 1),
(5, 'INDUSTRIAL', 1),
(6, 'PROPERTY LAND', 0),
(7, 'FLAT', 1);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `appointment_table`
--
ALTER TABLE `appointment_table`
  ADD PRIMARY KEY (`APPOINTMENT_ID`),
  ADD KEY `LOGIN_ID` (`LOGIN_ID`),
  ADD KEY `PROPERTY_ID` (`PROPERTY_ID`);

--
-- Indexes for table `contactus_table`
--
ALTER TABLE `contactus_table`
  ADD PRIMARY KEY (`CONTACT_ID`);

--
-- Indexes for table `faq_table`
--
ALTER TABLE `faq_table`
  ADD PRIMARY KEY (`faq_id`);

--
-- Indexes for table `feedback_table`
--
ALTER TABLE `feedback_table`
  ADD PRIMARY KEY (`FEEDBACK_ID`),
  ADD KEY `LOGIN_ID` (`LOGIN_ID`);

--
-- Indexes for table `image_table`
--
ALTER TABLE `image_table`
  ADD PRIMARY KEY (`IMAGE_ID`),
  ADD KEY `PROPERTY_ID` (`PROPERTY_ID`);

--
-- Indexes for table `login_table`
--
ALTER TABLE `login_table`
  ADD PRIMARY KEY (`LOGIN_ID`);

--
-- Indexes for table `profileimage_table`
--
ALTER TABLE `profileimage_table`
  ADD PRIMARY KEY (`PROFILEIMAGE_ID`),
  ADD KEY `LOGIN_ID` (`LOGIN_ID`);

--
-- Indexes for table `property_category_table`
--
ALTER TABLE `property_category_table`
  ADD PRIMARY KEY (`PROPERTY_CAT_ID`);

--
-- Indexes for table `property_table`
--
ALTER TABLE `property_table`
  ADD PRIMARY KEY (`PROPERTY_ID`),
  ADD KEY `PROPERTY_CAT_ID` (`PROPERTY_CAT_ID`),
  ADD KEY `LOGIN_ID` (`LOGIN_ID`),
  ADD KEY `PROPERTY_TYPE_ID` (`PROPERTY_TYPE_ID`);

--
-- Indexes for table `property_type`
--
ALTER TABLE `property_type`
  ADD PRIMARY KEY (`PROPERTY_TYPE_ID`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `appointment_table`
--
ALTER TABLE `appointment_table`
  MODIFY `APPOINTMENT_ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `contactus_table`
--
ALTER TABLE `contactus_table`
  MODIFY `CONTACT_ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `faq_table`
--
ALTER TABLE `faq_table`
  MODIFY `faq_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `feedback_table`
--
ALTER TABLE `feedback_table`
  MODIFY `FEEDBACK_ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `image_table`
--
ALTER TABLE `image_table`
  MODIFY `IMAGE_ID` int(50) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `login_table`
--
ALTER TABLE `login_table`
  MODIFY `LOGIN_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `profileimage_table`
--
ALTER TABLE `profileimage_table`
  MODIFY `PROFILEIMAGE_ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `property_category_table`
--
ALTER TABLE `property_category_table`
  MODIFY `PROPERTY_CAT_ID` int(50) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `property_table`
--
ALTER TABLE `property_table`
  MODIFY `PROPERTY_ID` int(50) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `property_type`
--
ALTER TABLE `property_type`
  MODIFY `PROPERTY_TYPE_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `appointment_table`
--
ALTER TABLE `appointment_table`
  ADD CONSTRAINT `appointment_table_ibfk_1` FOREIGN KEY (`LOGIN_ID`) REFERENCES `appointment_table` (`APPOINTMENT_ID`),
  ADD CONSTRAINT `appointment_table_ibfk_2` FOREIGN KEY (`PROPERTY_ID`) REFERENCES `property_table` (`PROPERTY_ID`);

--
-- Constraints for table `feedback_table`
--
ALTER TABLE `feedback_table`
  ADD CONSTRAINT `feedback_table_ibfk_1` FOREIGN KEY (`LOGIN_ID`) REFERENCES `feedback_table` (`FEEDBACK_ID`);

--
-- Constraints for table `image_table`
--
ALTER TABLE `image_table`
  ADD CONSTRAINT `image_table_ibfk_1` FOREIGN KEY (`PROPERTY_ID`) REFERENCES `property_table` (`PROPERTY_ID`);

--
-- Constraints for table `profileimage_table`
--
ALTER TABLE `profileimage_table`
  ADD CONSTRAINT `profileimage_table_ibfk_1` FOREIGN KEY (`LOGIN_ID`) REFERENCES `login_table` (`LOGIN_ID`);

--
-- Constraints for table `property_table`
--
ALTER TABLE `property_table`
  ADD CONSTRAINT `property_table_ibfk_1` FOREIGN KEY (`PROPERTY_CAT_ID`) REFERENCES `property_category_table` (`PROPERTY_CAT_ID`),
  ADD CONSTRAINT `property_table_ibfk_2` FOREIGN KEY (`LOGIN_ID`) REFERENCES `login_table` (`LOGIN_ID`),
  ADD CONSTRAINT `property_table_ibfk_3` FOREIGN KEY (`PROPERTY_TYPE_ID`) REFERENCES `property_type` (`PROPERTY_TYPE_ID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
