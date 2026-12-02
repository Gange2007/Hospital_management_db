-- ============================================================================
-- SAMPLE DATA INSERTION SCRIPT
-- Student Management System - DBMS Mini Project
-- ============================================================================

USE student_management_db;

-- ============================================================================
-- 1. INSERT DEPARTMENTS (10 Departments)
-- ============================================================================

INSERT INTO DEPARTMENT (department_name) VALUES
('Computer Science and Engineering'),
('Electronics and Communication Engineering'),
('Mechanical Engineering'),
('Civil Engineering'),
('Electrical Engineering'),
('Information Technology'),
('Chemical Engineering'),
('Biotechnology'),
('Aerospace Engineering'),
('Industrial Engineering');

-- Verify insertion
SELECT 'Departments inserted successfully!' AS Status;
SELECT * FROM DEPARTMENT;

-- ============================================================================
-- 2. INSERT STUDENTS (25 Students)
-- ============================================================================

INSERT INTO STUDENT (student_name, email, phone, gender, date_of_birth, department_id) VALUES
-- Computer Science Students
('Rahul Kumar', 'rahul.kumar@student.edu', '9876543210', 'Male', '2004-03-15', 1),
('Priya Sharma', 'priya.sharma@student.edu', '9876543211', 'Female', '2004-07-22', 1),
('Amit Patel', 'amit.patel@student.edu', '9876543212', 'Male', '2003-11-08', 1),
('Sneha Reddy', 'sneha.reddy@student.edu', '9876543213', 'Female', '2004-01-30', 1),
('Vikram Singh', 'vikram.singh@student.edu', '9876543214', 'Male', '2003-09-12', 1),

-- Electronics Students
('Anjali Verma', 'anjali.verma@student.edu', '9876543215', 'Female', '2004-05-18', 2),
('Rohan Gupta', 'rohan.gupta@student.edu', '9876543216', 'Male', '2003-12-25', 2),
('Kavya Nair', 'kavya.nair@student.edu', '9876543217', 'Female', '2004-02-14', 2),
('Arjun Mehta', 'arjun.mehta@student.edu', '9876543218', 'Male', '2003-08-07', 2),

-- Mechanical Students
('Pooja Joshi', 'pooja.joshi@student.edu', '9876543219', 'Female', '2004-04-20', 3),
('Karan Desai', 'karan.desai@student.edu', '9876543220', 'Male', '2003-10-15', 3),
('Riya Shah', 'riya.shah@student.edu', '9876543221', 'Female', '2004-06-11', 3),

-- Civil Students
('Aditya Kapoor', 'aditya.kapoor@student.edu', '9876543222', 'Male', '2003-07-28', 4),
('Divya Iyer', 'divya.iyer@student.edu', '9876543223', 'Female', '2004-09-05', 4),
('Nikhil Rao', 'nikhil.rao@student.edu', '9876543224', 'Male', '2003-11-19', 4),

-- Electrical Students
('Swati Pillai', 'swati.pillai@student.edu', '9876543225', 'Female', '2004-03-03', 5),
('Harsh Malhotra', 'harsh.malhotra@student.edu', '9876543226', 'Male', '2003-12-12', 5),

-- IT Students
('Meera Bhatt', 'meera.bhatt@student.edu', '9876543227', 'Female', '2004-08-16', 6),
('Siddharth Jain', 'siddharth.jain@student.edu', '9876543228', 'Male', '2003-05-24', 6),
('Tanvi Kulkarni', 'tanvi.kulkarni@student.edu', '9876543229', 'Female', '2004-01-09', 6),

-- Chemical Students
('Varun Saxena', 'varun.saxena@student.edu', '9876543230', 'Male', '2003-06-30', 7),
('Ishita Agarwal', 'ishita.agarwal@student.edu', '9876543231', 'Female', '2004-10-21', 7),

-- Biotechnology Students
('Akash Pandey', 'akash.pandey@student.edu', '9876543232', 'Male', '2003-04-17', 8),
('Naina Sinha', 'naina.sinha@student.edu', '9876543233', 'Female', '2004-11-28', 8),

-- Aerospace Student
('Yash Chopra', 'yash.chopra@student.edu', '9876543234', 'Male', '2003-02-14', 9);

-- Verify insertion
SELECT 'Students inserted successfully!' AS Status;
SELECT COUNT(*) AS Total_Students FROM STUDENT;

-- ============================================================================
-- 3. INSERT FACULTY (20 Faculty Members)
-- ============================================================================

INSERT INTO FACULTY (faculty_name, email, phone, department_id) VALUES
-- Computer Science Faculty
('Dr. Rajesh Kumar', 'rajesh.kumar@faculty.edu', '9988776655', 1),
('Dr. Sunita Sharma', 'sunita.sharma@faculty.edu', '9988776656', 1),
('Prof. Vijay Khanna', 'vijay.khanna@faculty.edu', '9988776657', 1),
('Dr. Anita Deshmukh', 'anita.deshmukh@faculty.edu', '9988776658', 1),

-- Electronics Faculty
('Dr. Suresh Reddy', 'suresh.reddy@faculty.edu', '9988776659', 2),
('Prof. Lakshmi Nair', 'lakshmi.nair@faculty.edu', '9988776660', 2),
('Dr. Ramesh Gupta', 'ramesh.gupta@faculty.edu', '9988776661', 2),

-- Mechanical Faculty
('Dr. Prakash Verma', 'prakash.verma@faculty.edu', '9988776662', 3),
('Prof. Deepak Singh', 'deepak.singh@faculty.edu', '9988776663', 3),

-- Civil Faculty
('Dr. Ashok Patel', 'ashok.patel@faculty.edu', '9988776664', 4),
('Prof. Meena Kapoor', 'meena.kapoor@faculty.edu', '9988776665', 4),

-- Electrical Faculty
('Dr. Ravi Malhotra', 'ravi.malhotra@faculty.edu', '9988776666', 5),
('Dr. Kavita Joshi', 'kavita.joshi@faculty.edu', '9988776667', 5),

-- IT Faculty
('Prof. Sanjay Bhatt', 'sanjay.bhatt@faculty.edu', '9988776668', 6),
('Dr. Priyanka Mehta', 'priyanka.mehta@faculty.edu', '9988776669', 6),

-- Chemical Faculty
('Dr. Arvind Saxena', 'arvind.saxena@faculty.edu', '9988776670', 7),

-- Biotechnology Faculty
('Dr. Neha Pandey', 'neha.pandey@faculty.edu', '9988776671', 8),

-- Aerospace Faculty
('Prof. Anil Chopra', 'anil.chopra@faculty.edu', '9988776672', 9),

-- Industrial Faculty
('Dr. Mohit Agarwal', 'mohit.agarwal@faculty.edu', '9988776673', 10),
('Prof. Rina Sinha', 'rina.sinha@faculty.edu', '9988776674', 10);

-- Verify insertion
SELECT 'Faculty inserted successfully!' AS Status;
SELECT COUNT(*) AS Total_Faculty FROM FACULTY;

-- ============================================================================
-- 4. INSERT COURSES (30 Courses)
-- ============================================================================

INSERT INTO COURSE (course_name, course_code, credits, faculty_id) VALUES
-- Computer Science Courses
('Data Structures and Algorithms', 'CS101', 4, 1),
('Database Management Systems', 'CS102', 4, 1),
('Operating Systems', 'CS103', 4, 2),
('Computer Networks', 'CS104', 4, 2),
('Software Engineering', 'CS105', 3, 3),
('Artificial Intelligence', 'CS106', 4, 3),
('Machine Learning', 'CS107', 4, 4),
('Web Technologies', 'CS108', 3, 4),

-- Electronics Courses
('Digital Electronics', 'EC101', 4, 5),
('Microprocessors', 'EC102', 4, 5),
('Communication Systems', 'EC103', 4, 6),
('VLSI Design', 'EC104', 3, 6),
('Embedded Systems', 'EC105', 4, 7),

-- Mechanical Courses
('Thermodynamics', 'ME101', 4, 8),
('Fluid Mechanics', 'ME102', 4, 8),
('Manufacturing Processes', 'ME103', 3, 9),
('Machine Design', 'ME104', 4, 9),

-- Civil Courses
('Structural Analysis', 'CE101', 4, 10),
('Surveying', 'CE102', 3, 10),
('Environmental Engineering', 'CE103', 4, 11),
('Transportation Engineering', 'CE104', 3, 11),

-- Electrical Courses
('Power Systems', 'EE101', 4, 12),
('Control Systems', 'EE102', 4, 12),
('Electrical Machines', 'EE103', 4, 13),

-- IT Courses
('Python Programming', 'IT101', 3, 14),
('Cloud Computing', 'IT102', 4, 14),
('Cyber Security', 'IT103', 4, 15),

-- Chemical Course
('Chemical Process Engineering', 'CH101', 4, 16),

-- Biotechnology Course
('Genetic Engineering', 'BT101', 4, 17),

-- Aerospace Course
('Aerodynamics', 'AE101', 4, 18);

-- Verify insertion
SELECT 'Courses inserted successfully!' AS Status;
SELECT COUNT(*) AS Total_Courses FROM COURSE;

-- ============================================================================
-- 5. INSERT ENROLLMENTS (60 Enrollments)
-- ============================================================================

INSERT INTO ENROLLMENT (student_id, course_id, enrollment_date, semester, academic_year) VALUES
-- Student 1 (Rahul) - CS Student
(1, 1, '2024-01-15', 'Semester 5', '2024-25'),
(1, 2, '2024-01-15', 'Semester 5', '2024-25'),
(1, 3, '2024-01-15', 'Semester 5', '2024-25'),
(1, 4, '2024-01-15', 'Semester 5', '2024-25'),

-- Student 2 (Priya) - CS Student
(2, 1, '2024-01-15', 'Semester 5', '2024-25'),
(2, 2, '2024-01-15', 'Semester 5', '2024-25'),
(2, 5, '2024-01-15', 'Semester 5', '2024-25'),
(2, 6, '2024-01-15', 'Semester 5', '2024-25'),

-- Student 3 (Amit) - CS Student
(3, 2, '2024-01-15', 'Semester 5', '2024-25'),
(3, 3, '2024-01-15', 'Semester 5', '2024-25'),
(3, 7, '2024-01-15', 'Semester 5', '2024-25'),
(3, 8, '2024-01-15', 'Semester 5', '2024-25'),

-- Student 4 (Sneha) - CS Student
(4, 1, '2024-01-15', 'Semester 5', '2024-25'),
(4, 2, '2024-01-15', 'Semester 5', '2024-25'),
(4, 4, '2024-01-15', 'Semester 5', '2024-25'),

-- Student 5 (Vikram) - CS Student
(5, 1, '2024-01-15', 'Semester 5', '2024-25'),
(5, 3, '2024-01-15', 'Semester 5', '2024-25'),
(5, 6, '2024-01-15', 'Semester 5', '2024-25'),

-- Student 6 (Anjali) - EC Student
(6, 9, '2024-01-15', 'Semester 5', '2024-25'),
(6, 10, '2024-01-15', 'Semester 5', '2024-25'),
(6, 11, '2024-01-15', 'Semester 5', '2024-25'),

-- Student 7 (Rohan) - EC Student
(7, 9, '2024-01-15', 'Semester 5', '2024-25'),
(7, 12, '2024-01-15', 'Semester 5', '2024-25'),
(7, 13, '2024-01-15', 'Semester 5', '2024-25'),

-- Student 8 (Kavya) - EC Student
(8, 10, '2024-01-15', 'Semester 5', '2024-25'),
(8, 11, '2024-01-15', 'Semester 5', '2024-25'),
(8, 13, '2024-01-15', 'Semester 5', '2024-25'),

-- Student 9 (Arjun) - EC Student
(9, 9, '2024-01-15', 'Semester 5', '2024-25'),
(9, 10, '2024-01-15', 'Semester 5', '2024-25'),

-- Student 10 (Pooja) - ME Student
(10, 14, '2024-01-15', 'Semester 5', '2024-25'),
(10, 15, '2024-01-15', 'Semester 5', '2024-25'),
(10, 16, '2024-01-15', 'Semester 5', '2024-25'),

-- Student 11 (Karan) - ME Student
(11, 14, '2024-01-15', 'Semester 5', '2024-25'),
(11, 17, '2024-01-15', 'Semester 5', '2024-25'),

-- Student 12 (Riya) - ME Student
(12, 15, '2024-01-15', 'Semester 5', '2024-25'),
(12, 16, '2024-01-15', 'Semester 5', '2024-25'),

-- Student 13 (Aditya) - CE Student
(13, 18, '2024-01-15', 'Semester 5', '2024-25'),
(13, 19, '2024-01-15', 'Semester 5', '2024-25'),
(13, 20, '2024-01-15', 'Semester 5', '2024-25'),

-- Student 14 (Divya) - CE Student
(14, 18, '2024-01-15', 'Semester 5', '2024-25'),
(14, 21, '2024-01-15', 'Semester 5', '2024-25'),

-- Student 15 (Nikhil) - CE Student
(15, 19, '2024-01-15', 'Semester 5', '2024-25'),
(15, 20, '2024-01-15', 'Semester 5', '2024-25'),

-- Student 16 (Swati) - EE Student
(16, 22, '2024-01-15', 'Semester 5', '2024-25'),
(16, 23, '2024-01-15', 'Semester 5', '2024-25'),
(16, 24, '2024-01-15', 'Semester 5', '2024-25'),

-- Student 17 (Harsh) - EE Student
(17, 22, '2024-01-15', 'Semester 5', '2024-25'),
(17, 24, '2024-01-15', 'Semester 5', '2024-25'),

-- Student 18 (Meera) - IT Student
(18, 25, '2024-01-15', 'Semester 5', '2024-25'),
(18, 26, '2024-01-15', 'Semester 5', '2024-25'),
(18, 27, '2024-01-15', 'Semester 5', '2024-25'),

-- Student 19 (Siddharth) - IT Student
(19, 25, '2024-01-15', 'Semester 5', '2024-25'),
(19, 26, '2024-01-15', 'Semester 5', '2024-25'),

-- Student 20 (Tanvi) - IT Student
(20, 25, '2024-01-15', 'Semester 5', '2024-25'),
(20, 27, '2024-01-15', 'Semester 5', '2024-25'),

-- Student 21 (Varun) - CH Student
(21, 28, '2024-01-15', 'Semester 5', '2024-25'),

-- Student 22 (Ishita) - CH Student
(22, 28, '2024-01-15', 'Semester 5', '2024-25'),

-- Student 23 (Akash) - BT Student
(23, 29, '2024-01-15', 'Semester 5', '2024-25'),

-- Student 24 (Naina) - BT Student
(24, 29, '2024-01-15', 'Semester 5', '2024-25'),

-- Student 25 (Yash) - AE Student
(25, 30, '2024-01-15', 'Semester 5', '2024-25');

-- Verify insertion
SELECT 'Enrollments inserted successfully!' AS Status;
SELECT COUNT(*) AS Total_Enrollments FROM ENROLLMENT;

-- ============================================================================
-- 6. INSERT ATTENDANCE RECORDS (120 Records)
-- ============================================================================

-- Attendance for first 10 enrollments over 12 days (10 x 12 = 120 records)
INSERT INTO ATTENDANCE (enrollment_id, attendance_date, status, remarks) VALUES
-- Enrollment 1 (Student 1, Course 1) - 12 days
(1, '2024-02-01', 'Present', 'On time'),
(1, '2024-02-02', 'Present', 'On time'),
(1, '2024-02-05', 'Present', 'On time'),
(1, '2024-02-06', 'Absent', 'Medical leave'),
(1, '2024-02-07', 'Present', 'On time'),
(1, '2024-02-08', 'Present', 'On time'),
(1, '2024-02-09', 'Present', 'On time'),
(1, '2024-02-12', 'Present', 'On time'),
(1, '2024-02-13', 'Present', 'On time'),
(1, '2024-02-14', 'Present', 'On time'),
(1, '2024-02-15', 'Present', 'On time'),
(1, '2024-02-16', 'Present', 'On time'),

-- Enrollment 2 (Student 1, Course 2) - 12 days
(2, '2024-02-01', 'Present', 'On time'),
(2, '2024-02-02', 'Present', 'On time'),
(2, '2024-02-05', 'Present', 'On time'),
(2, '2024-02-06', 'Absent', 'Medical leave'),
(2, '2024-02-07', 'Present', 'On time'),
(2, '2024-02-08', 'Present', 'On time'),
(2, '2024-02-09', 'Present', 'On time'),
(2, '2024-02-12', 'Present', 'On time'),
(2, '2024-02-13', 'Present', 'On time'),
(2, '2024-02-14', 'Present', 'On time'),
(2, '2024-02-15', 'Present', 'On time'),
(2, '2024-02-16', 'Present', 'On time'),

-- Enrollment 3 (Student 1, Course 3) - 12 days
(3, '2024-02-01', 'Present', 'On time'),
(3, '2024-02-02', 'Present', 'On time'),
(3, '2024-02-05', 'Present', 'On time'),
(3, '2024-02-06', 'Absent', 'Medical leave'),
(3, '2024-02-07', 'Present', 'On time'),
(3, '2024-02-08', 'Absent', 'Family function'),
(3, '2024-02-09', 'Present', 'On time'),
(3, '2024-02-12', 'Present', 'On time'),
(3, '2024-02-13', 'Present', 'On time'),
(3, '2024-02-14', 'Present', 'On time'),
(3, '2024-02-15', 'Present', 'On time'),
(3, '2024-02-16', 'Present', 'On time'),

-- Enrollment 4 (Student 1, Course 4) - 12 days
(4, '2024-02-01', 'Present', 'On time'),
(4, '2024-02-02', 'Present', 'On time'),
(4, '2024-02-05', 'Present', 'On time'),
(4, '2024-02-06', 'Absent', 'Medical leave'),
(4, '2024-02-07', 'Present', 'On time'),
(4, '2024-02-08', 'Present', 'On time'),
(4, '2024-02-09', 'Present', 'On time'),
(4, '2024-02-12', 'Present', 'On time'),
(4, '2024-02-13', 'Present', 'On time'),
(4, '2024-02-14', 'Present', 'On time'),
(4, '2024-02-15', 'Present', 'On time'),
(4, '2024-02-16', 'Present', 'On time'),

-- Enrollment 5 (Student 2, Course 1) - 12 days
(5, '2024-02-01', 'Present', 'On time'),
(5, '2024-02-02', 'Present', 'On time'),
(5, '2024-02-05', 'Present', 'On time'),
(5, '2024-02-06', 'Present', 'On time'),
(5, '2024-02-07', 'Present', 'On time'),
(5, '2024-02-08', 'Present', 'On time'),
(5, '2024-02-09', 'Absent', 'Personal work'),
(5, '2024-02-12', 'Present', 'On time'),
(5, '2024-02-13', 'Present', 'On time'),
(5, '2024-02-14', 'Present', 'On time'),
(5, '2024-02-15', 'Present', 'On time'),
(5, '2024-02-16', 'Present', 'On time'),

-- Enrollment 6 (Student 2, Course 2) - 12 days
(6, '2024-02-01', 'Present', 'On time'),
(6, '2024-02-02', 'Present', 'On time'),
(6, '2024-02-05', 'Present', 'On time'),
(6, '2024-02-06', 'Present', 'On time'),
(6, '2024-02-07', 'Present', 'On time'),
(6, '2024-02-08', 'Present', 'On time'),
(6, '2024-02-09', 'Absent', 'Personal work'),
(6, '2024-02-12', 'Present', 'On time'),
(6, '2024-02-13', 'Present', 'On time'),
(6, '2024-02-14', 'Present', 'On time'),
(6, '2024-02-15', 'Present', 'On time'),
(6, '2024-02-16', 'Present', 'On time'),

-- Enrollment 7 (Student 2, Course 5) - 12 days
(7, '2024-02-01', 'Present', 'On time'),
(7, '2024-02-02', 'Present', 'On time'),
(7, '2024-02-05', 'Absent', 'Medical emergency'),
(7, '2024-02-06', 'Present', 'On time'),
(7, '2024-02-07', 'Present', 'On time'),
(7, '2024-02-08', 'Present', 'On time'),
(7, '2024-02-09', 'Absent', 'Personal work'),
(7, '2024-02-12', 'Present', 'On time'),
(7, '2024-02-13', 'Present', 'On time'),
(7, '2024-02-14', 'Present', 'On time'),
(7, '2024-02-15', 'Present', 'On time'),
(7, '2024-02-16', 'Present', 'On time'),

-- Enrollment 8 (Student 2, Course 6) - 12 days
(8, '2024-02-01', 'Present', 'On time'),
(8, '2024-02-02', 'Present', 'On time'),
(8, '2024-02-05', 'Present', 'On time'),
(8, '2024-02-06', 'Present', 'On time'),
(8, '2024-02-07', 'Present', 'On time'),
(8, '2024-02-08', 'Present', 'On time'),
(8, '2024-02-09', 'Absent', 'Personal work'),
(8, '2024-02-12', 'Present', 'On time'),
(8, '2024-02-13', 'Present', 'On time'),
(8, '2024-02-14', 'Present', 'On time'),
(8, '2024-02-15', 'Absent', 'College event'),
(8, '2024-02-16', 'Present', 'On time'),

-- Enrollment 9 (Student 3, Course 2) - 12 days
(9, '2024-02-01', 'Present', 'On time'),
(9, '2024-02-02', 'Present', 'On time'),
(9, '2024-02-05', 'Present', 'On time'),
(9, '2024-02-06', 'Present', 'On time'),
(9, '2024-02-07', 'Present', 'On time'),
(9, '2024-02-08', 'Present', 'On time'),
(9, '2024-02-09', 'Present', 'On time'),
(9, '2024-02-12', 'Present', 'On time'),
(9, '2024-02-13', 'Absent', 'Sports activity'),
(9, '2024-02-14', 'Present', 'On time'),
(9, '2024-02-15', 'Present', 'On time'),
(9, '2024-02-16', 'Present', 'On time'),

-- Enrollment 10 (Student 3, Course 3) - 12 days
(10, '2024-02-01', 'Present', 'On time'),
(10, '2024-02-02', 'Present', 'On time'),
(10, '2024-02-05', 'Present', 'On time'),
(10, '2024-02-06', 'Present', 'On time'),
(10, '2024-02-07', 'Absent', 'Technical event'),
(10, '2024-02-08', 'Present', 'On time'),
(10, '2024-02-09', 'Present', 'On time'),
(10, '2024-02-12', 'Present', 'On time'),
(10, '2024-02-13', 'Absent', 'Sports activity'),
(10, '2024-02-14', 'Present', 'On time'),
(10, '2024-02-15', 'Present', 'On time'),
(10, '2024-02-16', 'Present', 'On time');

-- Verify insertion
SELECT 'Attendance records inserted successfully!' AS Status;
SELECT COUNT(*) AS Total_Attendance_Records FROM ATTENDANCE;

-- ============================================================================
-- DATA INSERTION SUMMARY
-- ============================================================================

SELECT '
========================================
DATA INSERTION COMPLETE!
========================================' AS '';

SELECT 'DEPARTMENT' AS Table_Name, COUNT(*) AS Records_Inserted FROM DEPARTMENT
UNION ALL
SELECT 'STUDENT', COUNT(*) FROM STUDENT
UNION ALL
SELECT 'FACULTY', COUNT(*) FROM FACULTY
UNION ALL
SELECT 'COURSE', COUNT(*) FROM COURSE
UNION ALL
SELECT 'ENROLLMENT', COUNT(*) FROM ENROLLMENT
UNION ALL
SELECT 'ATTENDANCE', COUNT(*) FROM ATTENDANCE;

SELECT '
Database is now populated with sample data!
Ready for queries and operations.
' AS Status;
