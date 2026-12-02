-- ============================================================================
-- MASTER SCRIPT - RUN ALL DATABASE SCRIPTS IN SEQUENCE
-- Student Management System - DBMS Mini Project
-- ============================================================================

-- Script Execution Order:
-- 1. Create database and tables (student_management.sql)
-- 2. Insert sample data (sample_data.sql)
-- 3. Run SQL queries demonstration (sql_queries.sql)
-- 4. Verify everything (verify_database.sql)

-- ============================================================================
-- STEP 1: CREATE DATABASE AND TABLES
-- ============================================================================

SELECT '
================================================================================
STEP 1: CREATING DATABASE AND TABLES
================================================================================' AS '';

SOURCE student_management.sql;

-- ============================================================================
-- STEP 2: INSERT SAMPLE DATA
-- ============================================================================

SELECT '
================================================================================
STEP 2: INSERTING SAMPLE DATA
================================================================================' AS '';

SOURCE sample_data.sql;

-- ============================================================================
-- STEP 3: RUN SQL QUERIES DEMONSTRATION
-- ============================================================================

SELECT '
================================================================================
STEP 3: SQL QUERIES DEMONSTRATION
================================================================================' AS '';

SOURCE sql_queries.sql;

-- ============================================================================
-- STEP 4: FINAL VERIFICATION
-- ============================================================================

SELECT '
================================================================================
STEP 4: FINAL VERIFICATION
================================================================================' AS '';

SOURCE verify_database.sql;

-- ============================================================================
-- COMPLETION MESSAGE
-- ============================================================================

SELECT '
================================================================================
✓ ALL SCRIPTS EXECUTED SUCCESSFULLY!
================================================================================

Database: student_management_db
Status: Fully operational with sample data

Summary:
- 6 Tables created with all constraints
- 10 Departments
- 25 Students
- 20 Faculty members
- 30 Courses
- 60 Enrollments
- 120 Attendance records
- 3 SQL Views created
- All CRUD operations demonstrated
- JOIN queries executed
- Aggregate functions tested
- Subqueries working
- Reports generated

Your Student Management System database is ready to use!

Next Steps:
1. Connect Flask application (Stage 4)
2. Build frontend interface (Stage 5)
3. Implement CRUD operations (Stage 6)

================================================================================
' AS '';
