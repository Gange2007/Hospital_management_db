-- ============================================================================
-- SQL QUERIES DEMONSTRATION
-- Student Management System - DBMS Mini Project
-- Demonstrates: CRUD, JOINs, Aggregates, Subqueries, Views, Reports
-- ============================================================================

USE student_management_db;

-- ============================================================================
-- SECTION 1: CRUD OPERATIONS (CREATE, READ, UPDATE, DELETE)
-- ============================================================================

-- ===== CREATE (INSERT) OPERATIONS =====

SELECT '
========================================
1. CREATE (INSERT) OPERATIONS
========================================' AS '';

-- Insert a new department
INSERT INTO DEPARTMENT (department_name) 
VALUES ('Artificial Intelligence and Data Science');

-- Insert a new student
INSERT INTO STUDENT (student_name, email, phone, gender, date_of_birth, department_id)
VALUES ('Ravi Shankar', 'ravi.shankar@student.edu', '9876543235', 'Male', '2004-05-10', 1);

-- Insert a new faculty
INSERT INTO FACULTY (faculty_name, email, phone, department_id)
VALUES ('Dr. Seema Rani', 'seema.rani@faculty.edu', '9988776675', 1);

-- Insert a new course
INSERT INTO COURSE (course_name, course_code, credits, faculty_id)
VALUES ('Deep Learning', 'CS109', 4, 1);

SELECT 'Sample INSERT operations completed!' AS Status;

-- ===== READ (SELECT) OPERATIONS =====

SELECT '
========================================
2. READ (SELECT) OPERATIONS
========================================' AS '';

-- Select all students
SELECT 'All Students:' AS Query;
SELECT * FROM STUDENT LIMIT 5;

-- Select students from specific department
SELECT 'Students from Computer Science:' AS Query;
SELECT student_name, email, phone 
FROM STUDENT 
WHERE department_id = 1;

-- Select courses with more than 3 credits
SELECT 'Courses with more than 3 credits:' AS Query;
SELECT course_name, course_code, credits 
FROM COURSE 
WHERE credits > 3
LIMIT 10;

-- ===== UPDATE OPERATIONS =====

SELECT '
========================================
3. UPDATE OPERATIONS
========================================' AS '';

-- Update student phone number
UPDATE STUDENT 
SET phone = '9876543299' 
WHERE student_id = 1;

-- Update course credits
UPDATE COURSE 
SET credits = 3 
WHERE course_id = 5;

-- Update faculty department
UPDATE FACULTY 
SET department_id = 2 
WHERE faculty_id = 10;

SELECT 'Sample UPDATE operations completed!' AS Status;

-- Verify updates
SELECT 'Updated Student Record:' AS Query;
SELECT student_id, student_name, phone FROM STUDENT WHERE student_id = 1;

-- ===== DELETE OPERATIONS =====

SELECT '
========================================
4. DELETE OPERATIONS
========================================' AS '';

-- Delete a specific attendance record (safe - no cascade effect)
DELETE FROM ATTENDANCE 
WHERE attendance_id = 120;

-- Delete an enrollment (will cascade to attendance)
-- DELETE FROM ENROLLMENT WHERE enrollment_id = 60;

SELECT 'Sample DELETE operation completed!' AS Status;

-- ============================================================================
-- SECTION 2: JOIN QUERIES (INNER JOIN, LEFT JOIN, MULTIPLE JOINS)
-- ============================================================================

SELECT '
========================================
5. JOIN QUERIES
========================================' AS '';

-- ===== JOIN 1: Student details with Department names (INNER JOIN) =====
SELECT 'JOIN Query 1: Students with Department Names' AS Query;
SELECT 
    s.student_id,
    s.student_name,
    s.email,
    d.department_name,
    s.created_at
FROM 
    STUDENT s
INNER JOIN 
    DEPARTMENT d ON s.department_id = d.department_id
ORDER BY 
    s.student_name
LIMIT 10;

-- ===== JOIN 2: Course details with Faculty names (INNER JOIN) =====
SELECT 'JOIN Query 2: Courses with Faculty Names' AS Query;
SELECT 
    c.course_id,
    c.course_name,
    c.course_code,
    c.credits,
    f.faculty_name,
    d.department_name
FROM 
    COURSE c
INNER JOIN 
    FACULTY f ON c.faculty_id = f.faculty_id
INNER JOIN 
    DEPARTMENT d ON f.department_id = d.department_id
ORDER BY 
    d.department_name, c.course_name
LIMIT 10;

-- ===== JOIN 3: Student Enrollment Details (MULTIPLE JOINS) =====
SELECT 'JOIN Query 3: Complete Enrollment Details' AS Query;
SELECT 
    s.student_name,
    s.email,
    d.department_name,
    c.course_name,
    c.course_code,
    e.enrollment_date,
    e.semester
FROM 
    ENROLLMENT e
INNER JOIN 
    STUDENT s ON e.student_id = s.student_id
INNER JOIN 
    COURSE c ON e.course_id = c.course_id
INNER JOIN 
    DEPARTMENT d ON s.department_id = d.department_id
ORDER BY 
    s.student_name, c.course_name
LIMIT 15;

-- ===== JOIN 4: Attendance Report with All Details (COMPLEX JOIN) =====
SELECT 'JOIN Query 4: Attendance Report with Full Details' AS Query;
SELECT 
    s.student_name,
    c.course_name,
    a.attendance_date,
    a.status,
    a.remarks,
    d.department_name
FROM 
    ATTENDANCE a
INNER JOIN 
    ENROLLMENT e ON a.enrollment_id = e.enrollment_id
INNER JOIN 
    STUDENT s ON e.student_id = s.student_id
INNER JOIN 
    COURSE c ON e.course_id = c.course_id
INNER JOIN 
    DEPARTMENT d ON s.department_id = d.department_id
WHERE 
    a.status = 'Present'
ORDER BY 
    a.attendance_date DESC
LIMIT 20;

-- ===== JOIN 5: Faculty Teaching Load (LEFT JOIN) =====
SELECT 'JOIN Query 5: Faculty with Course Count (includes faculty with no courses)' AS Query;
SELECT 
    f.faculty_name,
    f.email,
    d.department_name,
    COUNT(c.course_id) AS total_courses
FROM 
    FACULTY f
LEFT JOIN 
    COURSE c ON f.faculty_id = c.faculty_id
INNER JOIN 
    DEPARTMENT d ON f.department_id = d.department_id
GROUP BY 
    f.faculty_id, f.faculty_name, f.email, d.department_name
ORDER BY 
    total_courses DESC, f.faculty_name;

-- ============================================================================
-- SECTION 3: AGGREGATE FUNCTIONS (COUNT, SUM, AVG, MIN, MAX)
-- ============================================================================

SELECT '
========================================
6. AGGREGATE FUNCTIONS
========================================' AS '';

-- ===== COUNT Function =====
SELECT 'COUNT Function Examples:' AS Query;

-- Total students
SELECT 'Total Students' AS Metric, COUNT(*) AS Value FROM STUDENT
UNION ALL
SELECT 'Total Faculty', COUNT(*) FROM FACULTY
UNION ALL
SELECT 'Total Courses', COUNT(*) FROM COURSE
UNION ALL
SELECT 'Total Enrollments', COUNT(*) FROM ENROLLMENT
UNION ALL
SELECT 'Total Attendance Records', COUNT(*) FROM ATTENDANCE;

-- ===== SUM Function =====
SELECT 'SUM Function Example:' AS Query;
SELECT 
    'Total Credits Offered' AS Metric,
    SUM(credits) AS Total_Credits
FROM 
    COURSE;

-- ===== AVG Function =====
SELECT 'AVG Function Examples:' AS Query;
SELECT 
    'Average Credits per Course' AS Metric,
    ROUND(AVG(credits), 2) AS Average_Value
FROM 
    COURSE;

-- Average enrollments per student
SELECT 
    'Average Courses per Student' AS Metric,
    ROUND(AVG(course_count), 2) AS Average_Value
FROM (
    SELECT student_id, COUNT(*) AS course_count
    FROM ENROLLMENT
    GROUP BY student_id
) AS student_courses;

-- ===== MIN and MAX Functions =====
SELECT 'MIN and MAX Function Examples:' AS Query;

SELECT 
    'Minimum Credits' AS Metric,
    MIN(credits) AS Value
FROM COURSE
UNION ALL
SELECT 
    'Maximum Credits',
    MAX(credits)
FROM COURSE;

-- Youngest and Oldest students
SELECT 'Age Statistics:' AS Query;
SELECT 
    'Youngest Student Birth Year' AS Metric,
    YEAR(MAX(date_of_birth)) AS Value
FROM STUDENT
UNION ALL
SELECT 
    'Oldest Student Birth Year',
    YEAR(MIN(date_of_birth))
FROM STUDENT;

-- ===== Combined Aggregate Query =====
SELECT 'Course Statistics Summary:' AS Query;
SELECT 
    COUNT(*) AS total_courses,
    SUM(credits) AS total_credits,
    AVG(credits) AS avg_credits,
    MIN(credits) AS min_credits,
    MAX(credits) AS max_credits
FROM 
    COURSE;

-- ============================================================================
-- SECTION 4: NESTED QUERIES (SUBQUERIES)
-- ============================================================================

SELECT '
========================================
7. NESTED QUERIES (SUBQUERIES)
========================================' AS '';

-- ===== Subquery 1: Students enrolled in more courses than average =====
SELECT 'Subquery 1: Students with Above-Average Enrollments' AS Query;
SELECT 
    s.student_name,
    s.email,
    COUNT(e.enrollment_id) AS total_enrollments
FROM 
    STUDENT s
INNER JOIN 
    ENROLLMENT e ON s.student_id = e.student_id
GROUP BY 
    s.student_id, s.student_name, s.email
HAVING 
    COUNT(e.enrollment_id) > (
        SELECT AVG(enrollment_count)
        FROM (
            SELECT COUNT(*) AS enrollment_count
            FROM ENROLLMENT
            GROUP BY student_id
        ) AS avg_enrollments
    )
ORDER BY 
    total_enrollments DESC;

-- ===== Subquery 2: Courses with more enrollments than average =====
SELECT 'Subquery 2: Popular Courses (Above-Average Enrollments)' AS Query;
SELECT 
    c.course_name,
    c.course_code,
    COUNT(e.enrollment_id) AS total_enrollments
FROM 
    COURSE c
INNER JOIN 
    ENROLLMENT e ON c.course_id = e.course_id
GROUP BY 
    c.course_id, c.course_name, c.course_code
HAVING 
    COUNT(e.enrollment_id) > (
        SELECT AVG(enrollment_count)
        FROM (
            SELECT COUNT(*) AS enrollment_count
            FROM ENROLLMENT
            GROUP BY course_id
        ) AS avg_enrollments
    )
ORDER BY 
    total_enrollments DESC;

-- ===== Subquery 3: Departments with more than 3 students =====
SELECT 'Subquery 3: Departments with More Than 3 Students' AS Query;
SELECT 
    department_name,
    (SELECT COUNT(*) 
     FROM STUDENT 
     WHERE department_id = d.department_id) AS student_count
FROM 
    DEPARTMENT d
WHERE 
    (SELECT COUNT(*) 
     FROM STUDENT 
     WHERE department_id = d.department_id) > 3
ORDER BY 
    student_count DESC;

-- ===== Subquery 4: Faculty teaching maximum number of courses =====
SELECT 'Subquery 4: Faculty Teaching Most Courses' AS Query;
SELECT 
    f.faculty_name,
    f.email,
    d.department_name,
    (SELECT COUNT(*) 
     FROM COURSE 
     WHERE faculty_id = f.faculty_id) AS course_count
FROM 
    FACULTY f
INNER JOIN 
    DEPARTMENT d ON f.department_id = d.department_id
WHERE 
    (SELECT COUNT(*) 
     FROM COURSE 
     WHERE faculty_id = f.faculty_id) = (
        SELECT MAX(course_count)
        FROM (
            SELECT COUNT(*) AS course_count
            FROM COURSE
            GROUP BY faculty_id
        ) AS faculty_courses
    );

-- ===== Subquery 5: Students with perfect attendance in any course =====
SELECT 'Subquery 5: Students with Perfect Attendance (in at least one course)' AS Query;
SELECT DISTINCT
    s.student_name,
    s.email,
    c.course_name
FROM 
    STUDENT s
INNER JOIN 
    ENROLLMENT e ON s.student_id = e.student_id
INNER JOIN 
    COURSE c ON e.course_id = c.course_id
WHERE 
    e.enrollment_id IN (
        SELECT enrollment_id
        FROM ATTENDANCE
        GROUP BY enrollment_id
        HAVING SUM(CASE WHEN status = 'Absent' THEN 1 ELSE 0 END) = 0
        AND COUNT(*) > 5
    )
ORDER BY 
    s.student_name;

-- ============================================================================
-- SECTION 5: SQL VIEWS
-- ============================================================================

SELECT '
========================================
8. SQL VIEWS
========================================' AS '';

-- ===== View 1: Student Details View =====
CREATE OR REPLACE VIEW student_details_view AS
SELECT 
    s.student_id,
    s.student_name,
    s.email,
    s.phone,
    s.gender,
    s.date_of_birth,
    TIMESTAMPDIFF(YEAR, s.date_of_birth, CURDATE()) AS age,
    d.department_name,
    d.department_id,
    s.created_at
FROM 
    STUDENT s
INNER JOIN 
    DEPARTMENT d ON s.department_id = d.department_id;

SELECT 'View 1 Created: student_details_view' AS Status;

-- Query the view
SELECT 'Sample data from student_details_view:' AS Query;
SELECT * FROM student_details_view LIMIT 10;

-- ===== View 2: Course Enrollment View =====
CREATE OR REPLACE VIEW course_enrollment_view AS
SELECT 
    c.course_id,
    c.course_name,
    c.course_code,
    c.credits,
    f.faculty_name,
    d.department_name,
    COUNT(e.enrollment_id) AS total_enrollments,
    GROUP_CONCAT(s.student_name ORDER BY s.student_name SEPARATOR ', ') AS enrolled_students
FROM 
    COURSE c
LEFT JOIN 
    ENROLLMENT e ON c.course_id = e.course_id
LEFT JOIN 
    STUDENT s ON e.student_id = s.student_id
INNER JOIN 
    FACULTY f ON c.faculty_id = f.faculty_id
INNER JOIN 
    DEPARTMENT d ON f.department_id = d.department_id
GROUP BY 
    c.course_id, c.course_name, c.course_code, c.credits, 
    f.faculty_name, d.department_name;

SELECT 'View 2 Created: course_enrollment_view' AS Status;

-- Query the view
SELECT 'Sample data from course_enrollment_view:' AS Query;
SELECT course_name, course_code, faculty_name, total_enrollments 
FROM course_enrollment_view 
ORDER BY total_enrollments DESC
LIMIT 10;

-- ===== View 3: Attendance Summary View =====
CREATE OR REPLACE VIEW attendance_summary_view AS
SELECT 
    s.student_id,
    s.student_name,
    c.course_name,
    COUNT(a.attendance_id) AS total_classes,
    SUM(CASE WHEN a.status = 'Present' THEN 1 ELSE 0 END) AS classes_attended,
    SUM(CASE WHEN a.status = 'Absent' THEN 1 ELSE 0 END) AS classes_missed,
    ROUND(
        (SUM(CASE WHEN a.status = 'Present' THEN 1 ELSE 0 END) * 100.0) / 
        COUNT(a.attendance_id), 
        2
    ) AS attendance_percentage
FROM 
    STUDENT s
INNER JOIN 
    ENROLLMENT e ON s.student_id = e.student_id
INNER JOIN 
    COURSE c ON e.course_id = c.course_id
LEFT JOIN 
    ATTENDANCE a ON e.enrollment_id = a.enrollment_id
GROUP BY 
    s.student_id, s.student_name, c.course_name;

SELECT 'View 3 Created: attendance_summary_view' AS Status;

-- Query the view
SELECT 'Sample data from attendance_summary_view:' AS Query;
SELECT * FROM attendance_summary_view 
ORDER BY attendance_percentage DESC
LIMIT 10;

-- ============================================================================
-- SECTION 6: REPORTS AND ANALYTICS
-- ============================================================================

SELECT '
========================================
9. REPORTS AND ANALYTICS
========================================' AS '';

-- ===== Report 1: Department-wise Student Count =====
SELECT 'Report 1: Department-wise Student Distribution' AS Report;
SELECT 
    d.department_name,
    COUNT(s.student_id) AS total_students,
    ROUND((COUNT(s.student_id) * 100.0) / (SELECT COUNT(*) FROM STUDENT), 2) AS percentage
FROM 
    DEPARTMENT d
LEFT JOIN 
    STUDENT s ON d.department_id = s.department_id
GROUP BY 
    d.department_id, d.department_name
ORDER BY 
    total_students DESC;

-- ===== Report 2: Course-wise Enrollment Count =====
SELECT 'Report 2: Course Popularity (Enrollment Count)' AS Report;
SELECT 
    c.course_name,
    c.course_code,
    c.credits,
    f.faculty_name,
    COUNT(e.enrollment_id) AS total_enrollments
FROM 
    COURSE c
LEFT JOIN 
    ENROLLMENT e ON c.course_id = e.course_id
INNER JOIN 
    FACULTY f ON c.faculty_id = f.faculty_id
GROUP BY 
    c.course_id, c.course_name, c.course_code, c.credits, f.faculty_name
ORDER BY 
    total_enrollments DESC, c.course_name;

-- ===== Report 3: Student Attendance Percentage =====
SELECT 'Report 3: Student-wise Attendance Percentage' AS Report;
SELECT 
    s.student_name,
    d.department_name,
    COUNT(DISTINCT e.course_id) AS courses_enrolled,
    COUNT(a.attendance_id) AS total_classes,
    SUM(CASE WHEN a.status = 'Present' THEN 1 ELSE 0 END) AS classes_attended,
    ROUND(
        (SUM(CASE WHEN a.status = 'Present' THEN 1 ELSE 0 END) * 100.0) / 
        NULLIF(COUNT(a.attendance_id), 0),
        2
    ) AS overall_attendance_percentage
FROM 
    STUDENT s
INNER JOIN 
    DEPARTMENT d ON s.department_id = d.department_id
LEFT JOIN 
    ENROLLMENT e ON s.student_id = e.student_id
LEFT JOIN 
    ATTENDANCE a ON e.enrollment_id = a.enrollment_id
GROUP BY 
    s.student_id, s.student_name, d.department_name
HAVING 
    COUNT(a.attendance_id) > 0
ORDER BY 
    overall_attendance_percentage DESC;

-- ===== Report 4: Faculty Workload Analysis =====
SELECT 'Report 4: Faculty Workload and Student Reach' AS Report;
SELECT 
    f.faculty_name,
    d.department_name,
    COUNT(DISTINCT c.course_id) AS courses_taught,
    SUM(c.credits) AS total_credits,
    COUNT(DISTINCT e.student_id) AS students_reached
FROM 
    FACULTY f
INNER JOIN 
    DEPARTMENT d ON f.department_id = d.department_id
LEFT JOIN 
    COURSE c ON f.faculty_id = c.faculty_id
LEFT JOIN 
    ENROLLMENT e ON c.course_id = e.course_id
GROUP BY 
    f.faculty_id, f.faculty_name, d.department_name
ORDER BY 
    courses_taught DESC, students_reached DESC;

-- ===== Report 5: Monthly Attendance Trends =====
SELECT 'Report 5: Monthly Attendance Trends' AS Report;
SELECT 
    DATE_FORMAT(attendance_date, '%Y-%m') AS month,
    COUNT(*) AS total_records,
    SUM(CASE WHEN status = 'Present' THEN 1 ELSE 0 END) AS present_count,
    SUM(CASE WHEN status = 'Absent' THEN 1 ELSE 0 END) AS absent_count,
    ROUND(
        (SUM(CASE WHEN status = 'Present' THEN 1 ELSE 0 END) * 100.0) / 
        COUNT(*),
        2
    ) AS attendance_percentage
FROM 
    ATTENDANCE
GROUP BY 
    DATE_FORMAT(attendance_date, '%Y-%m')
ORDER BY 
    month;

-- ===== Report 6: Low Attendance Alert =====
SELECT 'Report 6: Students with Low Attendance (<75%)' AS Report;
SELECT 
    s.student_name,
    s.email,
    d.department_name,
    c.course_name,
    COUNT(a.attendance_id) AS total_classes,
    SUM(CASE WHEN a.status = 'Present' THEN 1 ELSE 0 END) AS attended,
    ROUND(
        (SUM(CASE WHEN a.status = 'Present' THEN 1 ELSE 0 END) * 100.0) / 
        COUNT(a.attendance_id),
        2
    ) AS attendance_percentage
FROM 
    STUDENT s
INNER JOIN 
    DEPARTMENT d ON s.department_id = d.department_id
INNER JOIN 
    ENROLLMENT e ON s.student_id = e.student_id
INNER JOIN 
    COURSE c ON e.course_id = c.course_id
INNER JOIN 
    ATTENDANCE a ON e.enrollment_id = a.enrollment_id
GROUP BY 
    s.student_id, s.student_name, s.email, d.department_name, c.course_name
HAVING 
    attendance_percentage < 75
ORDER BY 
    attendance_percentage ASC;

-- ============================================================================
-- SUMMARY OF SQL FEATURES DEMONSTRATED
-- ============================================================================

SELECT '
========================================
SQL FEATURES DEMONSTRATED - SUMMARY
========================================' AS '';

SELECT 'Feature' AS Feature, 'Status' AS Status
UNION ALL SELECT '✓ INSERT Operations', 'Completed'
UNION ALL SELECT '✓ SELECT Operations', 'Completed'
UNION ALL SELECT '✓ UPDATE Operations', 'Completed'
UNION ALL SELECT '✓ DELETE Operations', 'Completed'
UNION ALL SELECT '✓ INNER JOIN', 'Completed'
UNION ALL SELECT '✓ LEFT JOIN', 'Completed'
UNION ALL SELECT '✓ Multiple JOINs', 'Completed'
UNION ALL SELECT '✓ COUNT()', 'Completed'
UNION ALL SELECT '✓ SUM()', 'Completed'
UNION ALL SELECT '✓ AVG()', 'Completed'
UNION ALL SELECT '✓ MIN()', 'Completed'
UNION ALL SELECT '✓ MAX()', 'Completed'
UNION ALL SELECT '✓ Nested Queries (5+)', 'Completed'
UNION ALL SELECT '✓ SQL Views (3)', 'Completed'
UNION ALL SELECT '✓ Reports (6)', 'Completed'
UNION ALL SELECT '✓ GROUP BY', 'Completed'
UNION ALL SELECT '✓ HAVING Clause', 'Completed'
UNION ALL SELECT '✓ ORDER BY', 'Completed'
UNION ALL SELECT '✓ Aggregate with Subqueries', 'Completed';

SELECT 'All SQL query requirements demonstrated successfully!' AS Status;
