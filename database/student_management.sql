-- ============================================================================
-- STUDENT MANAGEMENT SYSTEM - DATABASE CREATION SCRIPT
-- DBMS Mini Project - 5th Semester B.Tech Computer Science
-- Database: MySQL 8.0
-- ============================================================================

-- Drop database if exists (for clean installation)
DROP DATABASE IF EXISTS student_management_db;

-- Create database
CREATE DATABASE student_management_db;

-- Use the database
USE student_management_db;

-- ============================================================================
-- TABLE 1: DEPARTMENT
-- Description: Stores information about academic departments
-- ============================================================================

CREATE TABLE DEPARTMENT (
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- ============================================================================
-- TABLE 2: STUDENT
-- Description: Stores comprehensive student information
-- ============================================================================

CREATE TABLE STUDENT (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    student_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(15) UNIQUE,
    gender VARCHAR(10),
    date_of_birth DATE,
    department_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    -- Foreign Key Constraint
    CONSTRAINT fk_student_department 
        FOREIGN KEY (department_id) 
        REFERENCES DEPARTMENT(department_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    
    -- Check Constraint for gender
    CONSTRAINT chk_student_gender 
        CHECK (gender IN ('Male', 'Female', 'Other'))
) ENGINE=InnoDB;

-- ============================================================================
-- TABLE 3: FACULTY
-- Description: Stores faculty member information
-- ============================================================================

CREATE TABLE FACULTY (
    faculty_id INT PRIMARY KEY AUTO_INCREMENT,
    faculty_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(15) UNIQUE,
    department_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    -- Foreign Key Constraint
    CONSTRAINT fk_faculty_department 
        FOREIGN KEY (department_id) 
        REFERENCES DEPARTMENT(department_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
) ENGINE=InnoDB;

-- ============================================================================
-- TABLE 4: COURSE
-- Description: Stores course information taught by faculty
-- ============================================================================

CREATE TABLE COURSE (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL,
    course_code VARCHAR(20) NOT NULL UNIQUE,
    credits INT NOT NULL,
    faculty_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    -- Foreign Key Constraint
    CONSTRAINT fk_course_faculty 
        FOREIGN KEY (faculty_id) 
        REFERENCES FACULTY(faculty_id)
        ON DELETE SET NULL
        ON UPDATE CASCADE,
    
    -- Check Constraint for credits (1-6 credits)
    CONSTRAINT chk_course_credits 
        CHECK (credits BETWEEN 1 AND 6)
) ENGINE=InnoDB;

-- ============================================================================
-- TABLE 5: ENROLLMENT
-- Description: Junction table for student-course many-to-many relationship
-- ============================================================================

CREATE TABLE ENROLLMENT (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enrollment_date DATE NOT NULL,
    semester VARCHAR(20),
    academic_year VARCHAR(10),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    -- Foreign Key Constraints
    CONSTRAINT fk_enrollment_student 
        FOREIGN KEY (student_id) 
        REFERENCES STUDENT(student_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    
    CONSTRAINT fk_enrollment_course 
        FOREIGN KEY (course_id) 
        REFERENCES COURSE(course_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    
    -- Unique Constraint: One student cannot enroll in same course twice
    CONSTRAINT uk_student_course 
        UNIQUE (student_id, course_id)
) ENGINE=InnoDB;

-- ============================================================================
-- TABLE 6: ATTENDANCE
-- Description: Stores daily attendance records for enrolled students
-- ============================================================================

CREATE TABLE ATTENDANCE (
    attendance_id INT PRIMARY KEY AUTO_INCREMENT,
    enrollment_id INT NOT NULL,
    attendance_date DATE NOT NULL,
    status VARCHAR(10) NOT NULL,
    remarks VARCHAR(200),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    -- Foreign Key Constraint
    CONSTRAINT fk_attendance_enrollment 
        FOREIGN KEY (enrollment_id) 
        REFERENCES ENROLLMENT(enrollment_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    
    -- Check Constraint for attendance status
    CONSTRAINT chk_attendance_status 
        CHECK (status IN ('Present', 'Absent')),
    
    -- Unique Constraint: One attendance record per enrollment per date
    CONSTRAINT uk_enrollment_date 
        UNIQUE (enrollment_id, attendance_date)
) ENGINE=InnoDB;

-- ============================================================================
-- INDEXES FOR PERFORMANCE OPTIMIZATION
-- Description: Indexes on frequently queried foreign key columns
-- ============================================================================

-- Index on STUDENT table
CREATE INDEX idx_student_department ON STUDENT(department_id);
CREATE INDEX idx_student_email ON STUDENT(email);

-- Index on FACULTY table
CREATE INDEX idx_faculty_department ON FACULTY(department_id);
CREATE INDEX idx_faculty_email ON FACULTY(email);

-- Index on COURSE table
CREATE INDEX idx_course_faculty ON COURSE(faculty_id);
CREATE INDEX idx_course_code ON COURSE(course_code);

-- Index on ENROLLMENT table
CREATE INDEX idx_enrollment_student ON ENROLLMENT(student_id);
CREATE INDEX idx_enrollment_course ON ENROLLMENT(course_id);
CREATE INDEX idx_enrollment_date ON ENROLLMENT(enrollment_date);

-- Index on ATTENDANCE table
CREATE INDEX idx_attendance_enrollment ON ATTENDANCE(enrollment_id);
CREATE INDEX idx_attendance_date ON ATTENDANCE(attendance_date);
CREATE INDEX idx_attendance_status ON ATTENDANCE(status);

-- ============================================================================
-- DISPLAY TABLE STRUCTURES
-- Description: Show created tables and their structures
-- ============================================================================

SHOW TABLES;

-- Display structure of each table
DESCRIBE DEPARTMENT;
DESCRIBE STUDENT;
DESCRIBE FACULTY;
DESCRIBE COURSE;
DESCRIBE ENROLLMENT;
DESCRIBE ATTENDANCE;

-- ============================================================================
-- REFERENTIAL INTEGRITY EXPLANATION
-- ============================================================================

/*
FOREIGN KEY CONSTRAINTS EXPLANATION:

1. STUDENT.department_id → DEPARTMENT.department_id
   - ON DELETE RESTRICT: Cannot delete department with students
   - ON UPDATE CASCADE: Department ID changes propagate to students

2. FACULTY.department_id → DEPARTMENT.department_id
   - ON DELETE RESTRICT: Cannot delete department with faculty
   - ON UPDATE CASCADE: Department ID changes propagate to faculty

3. COURSE.faculty_id → FACULTY.faculty_id
   - ON DELETE SET NULL: Course remains if faculty deleted, faculty_id becomes NULL
   - ON UPDATE CASCADE: Faculty ID changes propagate to courses

4. ENROLLMENT.student_id → STUDENT.student_id
   - ON DELETE CASCADE: Enrollments deleted if student deleted
   - ON UPDATE CASCADE: Student ID changes propagate to enrollments

5. ENROLLMENT.course_id → COURSE.course_id
   - ON DELETE CASCADE: Enrollments deleted if course deleted
   - ON UPDATE CASCADE: Course ID changes propagate to enrollments

6. ATTENDANCE.enrollment_id → ENROLLMENT.enrollment_id
   - ON DELETE CASCADE: Attendance records deleted if enrollment deleted
   - ON UPDATE CASCADE: Enrollment ID changes propagate to attendance

CONSTRAINT TYPES DEMONSTRATED:
✓ PRIMARY KEY - All tables
✓ FOREIGN KEY - All relationships
✓ UNIQUE - email, phone, department_name, course_code, (student_id, course_id), (enrollment_id, attendance_date)
✓ NOT NULL - Required fields
✓ CHECK - credits (1-6), status (Present/Absent), gender (Male/Female/Other)
✓ DEFAULT - CURRENT_TIMESTAMP for created_at columns

NORMALIZATION:
✓ 1NF: All columns contain atomic values
✓ 2NF: No partial dependencies
✓ 3NF: No transitive dependencies
*/

-- ============================================================================
-- DATABASE CREATION COMPLETED SUCCESSFULLY
-- ============================================================================

SELECT 'Database student_management_db created successfully!' AS Status;
SELECT 'All 6 tables created with constraints and indexes!' AS Status;
SELECT 'Ready for sample data insertion!' AS Status;
