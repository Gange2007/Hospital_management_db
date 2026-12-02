-- ============================================================================
-- DATABASE VERIFICATION SCRIPT
-- Description: Verifies database creation and displays table information
-- ============================================================================

USE student_management_db;

-- ============================================================================
-- 1. VERIFY ALL TABLES EXIST
-- ============================================================================

SELECT 'Verifying Tables...' AS Status;
SHOW TABLES;

-- ============================================================================
-- 2. CHECK TABLE STRUCTURES
-- ============================================================================

SELECT '
========================================
TABLE: DEPARTMENT
========================================' AS '';
DESCRIBE DEPARTMENT;

SELECT '
========================================
TABLE: STUDENT
========================================' AS '';
DESCRIBE STUDENT;

SELECT '
========================================
TABLE: FACULTY
========================================' AS '';
DESCRIBE FACULTY;

SELECT '
========================================
TABLE: COURSE
========================================' AS '';
DESCRIBE COURSE;

SELECT '
========================================
TABLE: ENROLLMENT
========================================' AS '';
DESCRIBE ENROLLMENT;

SELECT '
========================================
TABLE: ATTENDANCE
========================================' AS '';
DESCRIBE ATTENDANCE;

-- ============================================================================
-- 3. VERIFY FOREIGN KEY CONSTRAINTS
-- ============================================================================

SELECT '
========================================
FOREIGN KEY CONSTRAINTS
========================================' AS '';

SELECT 
    TABLE_NAME,
    COLUMN_NAME,
    CONSTRAINT_NAME,
    REFERENCED_TABLE_NAME,
    REFERENCED_COLUMN_NAME
FROM 
    INFORMATION_SCHEMA.KEY_COLUMN_USAGE
WHERE 
    TABLE_SCHEMA = 'student_management_db'
    AND REFERENCED_TABLE_NAME IS NOT NULL
ORDER BY 
    TABLE_NAME;

-- ============================================================================
-- 4. VERIFY UNIQUE CONSTRAINTS
-- ============================================================================

SELECT '
========================================
UNIQUE CONSTRAINTS
========================================' AS '';

SELECT 
    TABLE_NAME,
    CONSTRAINT_NAME,
    CONSTRAINT_TYPE
FROM 
    INFORMATION_SCHEMA.TABLE_CONSTRAINTS
WHERE 
    TABLE_SCHEMA = 'student_management_db'
    AND CONSTRAINT_TYPE = 'UNIQUE'
ORDER BY 
    TABLE_NAME;

-- ============================================================================
-- 5. VERIFY CHECK CONSTRAINTS
-- ============================================================================

SELECT '
========================================
CHECK CONSTRAINTS
========================================' AS '';

SELECT 
    TABLE_NAME,
    CONSTRAINT_NAME,
    CHECK_CLAUSE
FROM 
    INFORMATION_SCHEMA.CHECK_CONSTRAINTS
WHERE 
    CONSTRAINT_SCHEMA = 'student_management_db'
ORDER BY 
    TABLE_NAME;

-- ============================================================================
-- 6. VERIFY INDEXES
-- ============================================================================

SELECT '
========================================
INDEXES
========================================' AS '';

SELECT 
    TABLE_NAME,
    INDEX_NAME,
    COLUMN_NAME,
    NON_UNIQUE
FROM 
    INFORMATION_SCHEMA.STATISTICS
WHERE 
    TABLE_SCHEMA = 'student_management_db'
ORDER BY 
    TABLE_NAME, INDEX_NAME;

-- ============================================================================
-- 7. CHECK ROW COUNTS (should be 0 initially)
-- ============================================================================

SELECT '
========================================
ROW COUNTS
========================================' AS '';

SELECT 'DEPARTMENT' AS Table_Name, COUNT(*) AS Row_Count FROM DEPARTMENT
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

-- ============================================================================
-- VERIFICATION COMPLETE
-- ============================================================================

SELECT '
========================================
VERIFICATION COMPLETE!
Database is ready for data insertion.
========================================' AS '';
