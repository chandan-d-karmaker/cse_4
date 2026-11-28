-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Nov 24, 2026 at 03:17 PM
-- Server version: 10.11.19-MariaDB
-- PHP Version: 8.3.37

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `university_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `Course`
--

CREATE TABLE `Course` (
  `course_id` int(11) NOT NULL,
  `course_code` varchar(15) NOT NULL,
  `course_title` varchar(120) NOT NULL,
  `credits` decimal(3,1) NOT NULL CHECK (`credits` > 0),
  `dept_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Course`
--

INSERT INTO `Course` (`course_id`, `course_code`, `course_title`, `credits`, `dept_id`) VALUES
(1, 'CSE-201', 'Database Management Systems', 3.0, 1),
(2, 'CSE-202', 'Data Structures and Algorithms', 3.0, 1),
(3, 'CSE-305', 'Operating Systems', 3.0, 1),
(4, 'EEE-101', 'Electrical Circuits I', 3.0, 2),
(5, 'BBA-105', 'Principles of Management', 3.0, 3);

-- --------------------------------------------------------

--
-- Table structure for table `Course_Section`
--

CREATE TABLE `Course_Section` (
  `section_id` int(11) NOT NULL,
  `course_id` int(11) NOT NULL,
  `semester_id` int(11) NOT NULL,
  `instructor_id` int(11) NOT NULL,
  `section_name` varchar(10) NOT NULL,
  `max_capacity` int(11) NOT NULL CHECK (`max_capacity` > 0),
  `room_no` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Course_Section`
--

INSERT INTO `Course_Section` (`section_id`, `course_id`, `semester_id`, `instructor_id`, `section_name`, `max_capacity`, `room_no`) VALUES
(1, 1, 1, 1, 'A', 40, 'Room-301'),
(2, 2, 1, 2, 'A', 40, 'Room-302'),
(3, 4, 1, 3, 'A', 35, 'Room-205'),
(4, 1, 2, 1, 'A', 40, 'Room-301'),
(5, 3, 2, 2, 'A', 35, 'Room-304'),
(6, 5, 2, 4, 'A', 45, 'Room-108');

-- --------------------------------------------------------

--
-- Table structure for table `Department`
--

CREATE TABLE `Department` (
  `dept_id` int(11) NOT NULL,
  `dept_code` varchar(10) NOT NULL,
  `dept_name` varchar(100) NOT NULL,
  `building` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Department`
--

INSERT INTO `Department` (`dept_id`, `dept_code`, `dept_name`, `building`) VALUES
(1, 'CSE', 'Computer Science and Engineering', 'Academic Building 1'),
(2, 'EEE', 'Electrical and Electronic Engineering', 'Academic Building 2'),
(3, 'BBA', 'Business Administration', 'Academic Building 3');

-- --------------------------------------------------------

--
-- Table structure for table `Enrollment`
--

CREATE TABLE `Enrollment` (
  `enrollment_id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `section_id` int(11) NOT NULL,
  `enroll_date` date NOT NULL,
  `status` enum('Enrolled','Completed','Dropped') DEFAULT 'Enrolled'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Enrollment`
--

INSERT INTO `Enrollment` (`enrollment_id`, `student_id`, `section_id`, `enroll_date`, `status`) VALUES
(1, 1, 1, '2026-01-10', 'Completed'),
(2, 1, 2, '2026-01-10', 'Completed'),
(3, 2, 1, '2026-01-11', 'Completed'),
(4, 2, 2, '2026-01-11', 'Completed'),
(5, 3, 3, '2026-01-12', 'Completed'),
(6, 1, 5, '2026-08-25', 'Enrolled'),
(7, 4, 4, '2026-08-26', 'Enrolled'),
(8, 5, 6, '2026-08-27', 'Enrolled');

-- --------------------------------------------------------

--
-- Table structure for table `Instructor`
--

CREATE TABLE `Instructor` (
  `instructor_id` int(11) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `designation` varchar(50) NOT NULL,
  `salary` decimal(10,2) NOT NULL CHECK (`salary` > 0),
  `dept_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Instructor`
--

INSERT INTO `Instructor` (`instructor_id`, `full_name`, `email`, `designation`, `salary`, `dept_id`) VALUES
(1, 'Dr. Kamrul Hasan', 'kamrul@uni.edu', 'Professor', 95000.00, 1),
(2, 'Ms. Sabina Yasmin', 'sabina@uni.edu', 'Associate Professor', 75000.00, 1),
(3, 'Dr. Tariqul Alam', 'tariqul@uni.edu', 'Associate Professor', 82000.00, 2),
(4, 'Mr. Ashraful Haque', 'ashraful@uni.edu', 'Lecturer', 50000.00, 3);

-- --------------------------------------------------------

--
-- Table structure for table `Program`
--

CREATE TABLE `Program` (
  `program_id` int(11) NOT NULL,
  `program_name` varchar(100) NOT NULL,
  `degree_level` enum('Undergraduate','Graduate') NOT NULL,
  `total_credits` int(11) NOT NULL CHECK (`total_credits` > 0),
  `dept_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Program`
--

INSERT INTO `Program` (`program_id`, `program_name`, `degree_level`, `total_credits`, `dept_id`) VALUES
(1, 'B.Sc. in CSE', 'Undergraduate', 144, 1),
(2, 'M.Sc. in CSE', 'Graduate', 36, 1),
(3, 'B.Sc. in EEE', 'Undergraduate', 148, 2),
(4, 'BBA', 'Undergraduate', 130, 3);

-- --------------------------------------------------------

--
-- Table structure for table `Result`
--

CREATE TABLE `Result` (
  `result_id` int(11) NOT NULL,
  `enrollment_id` int(11) NOT NULL,
  `marks` decimal(5,2) NOT NULL CHECK (`marks` >= 0 and `marks` <= 100),
  `letter_grade` varchar(2) NOT NULL,
  `grade_point` decimal(3,2) NOT NULL CHECK (`grade_point` >= 0.00 and `grade_point` <= 4.00)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Result`
--

INSERT INTO `Result` (`result_id`, `enrollment_id`, `marks`, `letter_grade`, `grade_point`) VALUES
(1, 1, 88.50, 'A+', 4.00),
(2, 2, 80.00, 'A+', 4.00),
(3, 3, 91.00, 'A+', 4.00),
(4, 4, 82.00, 'A+', 4.00),
(5, 5, 68.50, 'B+', 3.25);

-- --------------------------------------------------------

--
-- Table structure for table `Semester`
--

CREATE TABLE `Semester` (
  `semester_id` int(11) NOT NULL,
  `term` enum('Spring','Summer','Fall') NOT NULL,
  `year` int(11) NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Semester`
--

INSERT INTO `Semester` (`semester_id`, `term`, `year`, `start_date`, `end_date`) VALUES
(1, 'Spring', 2026, '2026-01-15', '2026-05-15'),
(2, 'Fall', 2026, '2026-09-01', '2026-12-20');

-- --------------------------------------------------------

--
-- Table structure for table `Student`
--

CREATE TABLE `Student` (
  `student_id` int(11) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `admission_year` int(11) NOT NULL,
  `program_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Student`
--

INSERT INTO `Student` (`student_id`, `full_name`, `email`, `phone`, `admission_year`, `program_id`) VALUES
(1, 'Tahmid Hasan', 'tahmid@uni.edu', '01711000001', 2024, 1),
(2, 'Nusrat Jahan', 'nusrat@uni.edu', '01711000002', 2024, 1),
(3, 'Rafiul Islam', 'rafiul@uni.edu', '01711000003', 2023, 3),
(4, 'Sadia Afrin', 'sadia@uni.edu', '01711000004', 2025, 1),
(5, 'Mahmudul Karim', 'mahmud@uni.edu', '01711000005', 2024, 4),
(6, 'Farzana Yeasmin', 'farzana@uni.edu', '01711000006', 2025, 2);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `Course`
--
ALTER TABLE `Course`
  ADD PRIMARY KEY (`course_id`),
  ADD UNIQUE KEY `course_code` (`course_code`),
  ADD KEY `dept_id` (`dept_id`);

--
-- Indexes for table `Course_Section`
--
ALTER TABLE `Course_Section`
  ADD PRIMARY KEY (`section_id`),
  ADD UNIQUE KEY `course_id` (`course_id`,`semester_id`,`section_name`),
  ADD KEY `semester_id` (`semester_id`),
  ADD KEY `instructor_id` (`instructor_id`);

--
-- Indexes for table `Department`
--
ALTER TABLE `Department`
  ADD PRIMARY KEY (`dept_id`),
  ADD UNIQUE KEY `dept_code` (`dept_code`),
  ADD UNIQUE KEY `dept_name` (`dept_name`);

--
-- Indexes for table `Enrollment`
--
ALTER TABLE `Enrollment`
  ADD PRIMARY KEY (`enrollment_id`),
  ADD UNIQUE KEY `student_id` (`student_id`,`section_id`),
  ADD KEY `section_id` (`section_id`);

--
-- Indexes for table `Instructor`
--
ALTER TABLE `Instructor`
  ADD PRIMARY KEY (`instructor_id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `dept_id` (`dept_id`);

--
-- Indexes for table `Program`
--
ALTER TABLE `Program`
  ADD PRIMARY KEY (`program_id`),
  ADD UNIQUE KEY `program_name` (`program_name`),
  ADD KEY `dept_id` (`dept_id`);

--
-- Indexes for table `Result`
--
ALTER TABLE `Result`
  ADD PRIMARY KEY (`result_id`),
  ADD UNIQUE KEY `enrollment_id` (`enrollment_id`);

--
-- Indexes for table `Semester`
--
ALTER TABLE `Semester`
  ADD PRIMARY KEY (`semester_id`),
  ADD UNIQUE KEY `term` (`term`,`year`);

--
-- Indexes for table `Student`
--
ALTER TABLE `Student`
  ADD PRIMARY KEY (`student_id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `phone` (`phone`),
  ADD KEY `program_id` (`program_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `Course`
--
ALTER TABLE `Course`
  MODIFY `course_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `Course_Section`
--
ALTER TABLE `Course_Section`
  MODIFY `section_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `Department`
--
ALTER TABLE `Department`
  MODIFY `dept_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `Enrollment`
--
ALTER TABLE `Enrollment`
  MODIFY `enrollment_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `Instructor`
--
ALTER TABLE `Instructor`
  MODIFY `instructor_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `Program`
--
ALTER TABLE `Program`
  MODIFY `program_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `Result`
--
ALTER TABLE `Result`
  MODIFY `result_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `Semester`
--
ALTER TABLE `Semester`
  MODIFY `semester_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `Student`
--
ALTER TABLE `Student`
  MODIFY `student_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `Course`
--
ALTER TABLE `Course`
  ADD CONSTRAINT `Course_ibfk_1` FOREIGN KEY (`dept_id`) REFERENCES `Department` (`dept_id`) ON UPDATE CASCADE;

--
-- Constraints for table `Course_Section`
--
ALTER TABLE `Course_Section`
  ADD CONSTRAINT `Course_Section_ibfk_1` FOREIGN KEY (`course_id`) REFERENCES `Course` (`course_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `Course_Section_ibfk_2` FOREIGN KEY (`semester_id`) REFERENCES `Semester` (`semester_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `Course_Section_ibfk_3` FOREIGN KEY (`instructor_id`) REFERENCES `Instructor` (`instructor_id`) ON UPDATE CASCADE;

--
-- Constraints for table `Enrollment`
--
ALTER TABLE `Enrollment`
  ADD CONSTRAINT `Enrollment_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `Student` (`student_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `Enrollment_ibfk_2` FOREIGN KEY (`section_id`) REFERENCES `Course_Section` (`section_id`) ON UPDATE CASCADE;

--
-- Constraints for table `Instructor`
--
ALTER TABLE `Instructor`
  ADD CONSTRAINT `Instructor_ibfk_1` FOREIGN KEY (`dept_id`) REFERENCES `Department` (`dept_id`) ON UPDATE CASCADE;

--
-- Constraints for table `Program`
--
ALTER TABLE `Program`
  ADD CONSTRAINT `Program_ibfk_1` FOREIGN KEY (`dept_id`) REFERENCES `Department` (`dept_id`) ON UPDATE CASCADE;

--
-- Constraints for table `Result`
--
ALTER TABLE `Result`
  ADD CONSTRAINT `Result_ibfk_1` FOREIGN KEY (`enrollment_id`) REFERENCES `Enrollment` (`enrollment_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `Student`
--
ALTER TABLE `Student`
  ADD CONSTRAINT `Student_ibfk_1` FOREIGN KEY (`program_id`) REFERENCES `Program` (`program_id`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
