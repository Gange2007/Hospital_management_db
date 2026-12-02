# Database Setup Instructions

## Overview
This folder contains SQL scripts for creating and managing the Student Management System database.

## Files in this Folder

1. **student_management.sql** - Main database creation script (Stage 2)
2. **verify_database.sql** - Verification script to check database structure (Stage 2)
3. **sample_data.sql** - Sample data insertion with 200+ records (Stage 3)
4. **sql_queries.sql** - Comprehensive SQL queries demonstration (Stage 3)
5. **run_all_scripts.sql** - Master script to run all files in sequence (Stage 3)

---

## Method 1: Using MySQL Command Line

### Step 1: Open MySQL Command Line
```bash
mysql -u root -p
```
Enter your MySQL password when prompted.

### Step 2: Run the Database Creation Script
```sql
source C:/Users/manje/Downloads/Student Management System/database/student_management.sql
```

**OR** if you're already in the database folder:
```sql
source student_management.sql
```

### Step 3: Verify Database Creation
```sql
source verify_database.sql
```

### Expected Output:
- Database created successfully
- 6 tables created (DEPARTMENT, STUDENT, FACULTY, COURSE, ENROLLMENT, ATTENDANCE)
- All constraints and indexes created
- Row counts should be 0 (empty tables)

---

## Method 2: Using MySQL Workbench (Recommended for Beginners)

### Step 1: Open MySQL Workbench
1. Launch MySQL Workbench
2. Click on your local MySQL connection
3. Enter your password

### Step 2: Open the SQL Script
1. Click **File** → **Open SQL Script**
2. Navigate to: `C:\Users\manje\Downloads\Student Management System\database\`
3. Select **student_management.sql**

### Step 3: Execute the Script
1. Click the **lightning bolt** icon (Execute) or press **Ctrl+Shift+Enter**
2. Wait for execution to complete
3. Check the **Output** panel for success messages

### Step 4: Verify Database
1. In the left sidebar, right-click on **Schemas**
2. Click **Refresh All**
3. You should see **student_management_db** in the list
4. Expand it to see all 6 tables

### Step 5: Run Verification Script (Optional)
1. Open **verify_database.sql** using the same method
2. Execute it
3. Review the output to confirm all constraints and indexes

---

## Method 3: Using PowerShell/Command Prompt

### From your project directory:
```powershell
# Navigate to database folder
cd "C:\Users\manje\Downloads\Student Management System\database"

# Run the SQL script
mysql -u root -p < student_management.sql

# Verify the database
mysql -u root -p < verify_database.sql
```

---

## Verification Checklist

After running the scripts, verify the following:

### ✓ Database Created
```sql
SHOW DATABASES LIKE 'student_management_db';
```

### ✓ All Tables Created
```sql
USE student_management_db;
SHOW TABLES;
```
Expected output: 6 tables
- attendance
- course
- department
- enrollment
- faculty
- student

### ✓ Table Structures
```sql
DESCRIBE STUDENT;
```
Should show all columns with correct data types and constraints.

### ✓ Foreign Keys
```sql
SELECT 
    TABLE_NAME,
    CONSTRAINT_NAME,
    REFERENCED_TABLE_NAME
FROM 
    INFORMATION_SCHEMA.KEY_COLUMN_USAGE
WHERE 
    TABLE_SCHEMA = 'student_management_db'
    AND REFERENCED_TABLE_NAME IS NOT NULL;
```
Should show 6 foreign key relationships.

### ✓ Indexes
```sql
SHOW INDEX FROM STUDENT;
```
Should show primary key and additional indexes.

---

## Table Summary

### 1. DEPARTMENT
- **Primary Key:** department_id (AUTO_INCREMENT)
- **Unique:** department_name
- **Purpose:** Master table for departments

### 2. STUDENT
- **Primary Key:** student_id (AUTO_INCREMENT)
- **Foreign Key:** department_id → DEPARTMENT
- **Unique:** email, phone
- **Check:** gender IN ('Male', 'Female', 'Other')

### 3. FACULTY
- **Primary Key:** faculty_id (AUTO_INCREMENT)
- **Foreign Key:** department_id → DEPARTMENT
- **Unique:** email, phone

### 4. COURSE
- **Primary Key:** course_id (AUTO_INCREMENT)
- **Foreign Key:** faculty_id → FACULTY
- **Unique:** course_code
- **Check:** credits BETWEEN 1 AND 6

### 5. ENROLLMENT
- **Primary Key:** enrollment_id (AUTO_INCREMENT)
- **Foreign Keys:** 
  - student_id → STUDENT
  - course_id → COURSE
- **Unique:** (student_id, course_id) composite

### 6. ATTENDANCE
- **Primary Key:** attendance_id (AUTO_INCREMENT)
- **Foreign Key:** enrollment_id → ENROLLMENT
- **Unique:** (enrollment_id, attendance_date) composite
- **Check:** status IN ('Present', 'Absent')

---

## Referential Integrity Actions

### ON DELETE Behaviors:
1. **RESTRICT** - Used for DEPARTMENT
   - Cannot delete department with students or faculty
   - Protects data integrity

2. **CASCADE** - Used for ENROLLMENT and ATTENDANCE
   - Deleting student removes their enrollments
   - Deleting enrollment removes attendance records
   - Maintains data consistency

3. **SET NULL** - Used for COURSE-FACULTY
   - Course remains if faculty is deleted
   - Allows faculty changes without losing courses

### ON UPDATE Behaviors:
- **CASCADE** - Used for all foreign keys
- Primary key changes propagate automatically
- Maintains referential integrity

---

## Common Issues and Solutions

### Issue 1: "Access denied for user"
**Solution:** Make sure you're using the correct MySQL username and password.

### Issue 2: "Database exists"
**Solution:** The script drops the existing database. If you want to keep old data, comment out the DROP DATABASE line.

### Issue 3: "Cannot find file"
**Solution:** Use absolute paths or navigate to the database folder first.

### Issue 4: "Foreign key constraint fails"
**Solution:** This shouldn't happen with fresh installation. If it does, drop the database and recreate.

### Issue 5: "Table already exists"
**Solution:** The script drops the database first, so this shouldn't happen. If it does, manually drop tables in reverse order:
```sql
DROP TABLE IF EXISTS ATTENDANCE;
DROP TABLE IF EXISTS ENROLLMENT;
DROP TABLE IF EXISTS COURSE;
DROP TABLE IF EXISTS FACULTY;
DROP TABLE IF EXISTS STUDENT;
DROP TABLE IF EXISTS DEPARTMENT;
```

---

## Next Steps

After successfully creating the database:

1. **Stage 3:** Run sample data insertion scripts
2. **Stage 4:** Connect Flask application to this database
3. **Stage 5:** Test CRUD operations through the web interface

---

## Important Notes

1. **Backup:** Since this is a development project, you can always recreate the database by running the script again.

2. **Security:** Never commit your actual database password. Use the `.env` file (not `.env.example`) for credentials.

3. **Testing:** You can test SQL queries directly in MySQL Workbench before implementing them in Flask.

4. **Documentation:** Keep this database design for your project report and viva preparation.

---

## For Your Project Report

Include these in your documentation:
- ✓ Table structures (DESCRIBE output)
- ✓ ER Diagram (available in documentation/database_design.md)
- ✓ Constraint explanations
- ✓ Referential integrity actions
- ✓ Normalization proof (available in documentation/normalization_explanation.md)

---

## Questions?

If you encounter any issues:
1. Check MySQL service is running
2. Verify your credentials
3. Check MySQL error logs
4. Try running scripts one section at a time

**Ready for Stage 3?** We'll add sample data next!


---

## Stage 3: Sample Data and SQL Queries

### Quick Start - Run All Scripts at Once

The easiest way to set up everything:

#### Using MySQL Command Line:
```bash
mysql -u root -p
source C:/Users/manje/Downloads/Student Management System/database/run_all_scripts.sql
```

This will automatically:
1. Create the database and tables
2. Insert all sample data
3. Run query demonstrations
4. Verify everything

**OR** run scripts individually:

```bash
mysql -u root -p
source student_management.sql
source sample_data.sql
source sql_queries.sql
```

---

### Sample Data Summary

After running `sample_data.sql`, your database will contain:

| Table | Records | Description |
|-------|---------|-------------|
| DEPARTMENT | 10 | Academic departments |
| STUDENT | 25 | Students across all departments |
| FACULTY | 20 | Faculty members |
| COURSE | 30 | Courses taught by faculty |
| ENROLLMENT | 60 | Student-course enrollments |
| ATTENDANCE | 120 | Daily attendance records |

**Total Records: 265+**

---

### SQL Queries Demonstrated (sql_queries.sql)

The `sql_queries.sql` file demonstrates all DBMS requirements:

#### 1. CRUD Operations
- ✅ **CREATE (INSERT)**: Add new students, faculty, courses
- ✅ **READ (SELECT)**: Query with filters and conditions
- ✅ **UPDATE**: Modify existing records
- ✅ **DELETE**: Remove records with referential integrity

#### 2. JOIN Queries (5+ types)
- ✅ **INNER JOIN**: Students with department names
- ✅ **INNER JOIN**: Courses with faculty names
- ✅ **MULTIPLE JOINS**: Complete enrollment details
- ✅ **COMPLEX JOIN**: Attendance with full details
- ✅ **LEFT JOIN**: Faculty with course count (includes null)

#### 3. Aggregate Functions
- ✅ **COUNT()**: Total students, faculty, courses
- ✅ **SUM()**: Total credits offered
- ✅ **AVG()**: Average credits per course
- ✅ **MIN()**: Minimum credits, youngest student
- ✅ **MAX()**: Maximum credits, oldest student

#### 4. Nested Queries (5+ examples)
- ✅ Students with above-average enrollments
- ✅ Popular courses (above-average enrollments)
- ✅ Departments with more than 3 students
- ✅ Faculty teaching most courses
- ✅ Students with perfect attendance

#### 5. SQL Views (3 views)
- ✅ **student_details_view**: Complete student information
- ✅ **course_enrollment_view**: Course popularity stats
- ✅ **attendance_summary_view**: Attendance percentages

#### 6. Reports (6 meaningful reports)
- ✅ Department-wise student distribution
- ✅ Course popularity by enrollment
- ✅ Student attendance percentages
- ✅ Faculty workload analysis
- ✅ Monthly attendance trends
- ✅ Low attendance alert (<75%)

---

### How to Test Individual Queries

You can test any query from `sql_queries.sql`:

1. Open MySQL Workbench or Command Line
2. Use the database:
   ```sql
   USE student_management_db;
   ```
3. Copy and paste any query from `sql_queries.sql`
4. Execute and view results

---

### Sample Query Examples

#### Example 1: View All Students with Departments
```sql
SELECT 
    s.student_name,
    s.email,
    d.department_name
FROM 
    STUDENT s
INNER JOIN 
    DEPARTMENT d ON s.department_id = d.department_id;
```

#### Example 2: Course Enrollment Count
```sql
SELECT 
    c.course_name,
    COUNT(e.enrollment_id) AS total_students
FROM 
    COURSE c
LEFT JOIN 
    ENROLLMENT e ON c.course_id = e.course_id
GROUP BY 
    c.course_id, c.course_name
ORDER BY 
    total_students DESC;
```

#### Example 3: Students with Low Attendance
```sql
SELECT * FROM attendance_summary_view
WHERE attendance_percentage < 75
ORDER BY attendance_percentage ASC;
```

---

### Views Created

After running the queries, you'll have 3 views:

#### 1. student_details_view
Complete student information with department names and calculated age.

```sql
SELECT * FROM student_details_view LIMIT 10;
```

#### 2. course_enrollment_view
Course information with faculty, enrollment counts, and student lists.

```sql
SELECT * FROM course_enrollment_view 
ORDER BY total_enrollments DESC;
```

#### 3. attendance_summary_view
Student attendance statistics by course.

```sql
SELECT * FROM attendance_summary_view 
WHERE attendance_percentage > 90;
```

---

### For Your Project Report

Include these sections in your documentation:

#### 1. Sample Data Screenshots
- Take screenshots of table data after insertion
- Show at least 5-10 records from each table

#### 2. CRUD Operations
- Screenshot of INSERT statements
- Screenshot of SELECT query results
- Screenshot of UPDATE operation
- Screenshot of DELETE operation

#### 3. JOIN Queries
- Show at least 3 different JOIN query results
- Explain the relationships

#### 4. Aggregate Functions
- Show COUNT, SUM, AVG, MIN, MAX examples
- Include output screenshots

#### 5. Nested Queries
- Show at least 2 subquery examples
- Explain what each query does

#### 6. Views
- Show CREATE VIEW statements
- Query each view and show results

#### 7. Reports
- Generate at least 3 reports
- Include charts/graphs if possible

---

### Viva Preparation - SQL Queries

**Q: What types of JOIN did you use?**
A: I used INNER JOIN to fetch matching records from related tables, and LEFT JOIN to include all records from the left table even if no match exists in the right table.

**Q: Explain one of your nested queries.**
A: One nested query finds students enrolled in more courses than average. The inner query calculates the average enrollment count, and the outer query filters students exceeding that average.

**Q: What are SQL Views and why did you create them?**
A: Views are virtual tables based on SELECT queries. I created student_details_view to simplify accessing student information with department names, avoiding repetitive JOIN queries.

**Q: Explain the aggregate functions you used.**
A: I used COUNT() to count records, SUM() for total credits, AVG() for average values, MIN() for minimum credits, and MAX() for maximum credits.

**Q: What is GROUP BY and when did you use it?**
A: GROUP BY groups rows with the same values. I used it to count enrollments per course, students per department, and calculate attendance percentages per student.

**Q: What is the difference between WHERE and HAVING?**
A: WHERE filters rows before grouping, while HAVING filters groups after aggregation. Example: I used HAVING to find students with attendance percentage < 75% after calculating the percentage with GROUP BY.

---

### Troubleshooting

#### Issue: "Unknown database"
**Solution:** Make sure you ran `student_management.sql` first to create the database.

#### Issue: "Table doesn't exist"
**Solution:** Run the scripts in order: student_management.sql → sample_data.sql → sql_queries.sql

#### Issue: "Duplicate entry"
**Solution:** This happens if you run sample_data.sql twice. Drop the database and start over:
```sql
DROP DATABASE student_management_db;
SOURCE student_management.sql;
SOURCE sample_data.sql;
```

#### Issue: "Foreign key constraint fails"
**Solution:** This shouldn't happen with the provided scripts. Make sure you're running the complete scripts, not partial queries.

---

### Next Steps

After completing Stage 3:

✅ Database structure created
✅ Sample data inserted
✅ All SQL operations demonstrated
✅ Ready for Flask integration

**Stage 4 Preview:** We'll create the Flask backend to connect this database to a web interface.

---

### Quick Reference Commands

```sql
-- Use the database
USE student_management_db;

-- Show all tables
SHOW TABLES;

-- View table structure
DESCRIBE STUDENT;

-- View all views
SHOW FULL TABLES WHERE TABLE_TYPE = 'VIEW';

-- Count records in all tables
SELECT 'DEPARTMENT' AS Table_Name, COUNT(*) AS Records FROM DEPARTMENT
UNION ALL SELECT 'STUDENT', COUNT(*) FROM STUDENT
UNION ALL SELECT 'FACULTY', COUNT(*) FROM FACULTY
UNION ALL SELECT 'COURSE', COUNT(*) FROM COURSE
UNION ALL SELECT 'ENROLLMENT', COUNT(*) FROM ENROLLMENT
UNION ALL SELECT 'ATTENDANCE', COUNT(*) FROM ATTENDANCE;

-- Drop all views (if needed)
DROP VIEW IF EXISTS student_details_view;
DROP VIEW IF EXISTS course_enrollment_view;
DROP VIEW IF EXISTS attendance_summary_view;

-- Drop database (complete reset)
DROP DATABASE IF EXISTS student_management_db;
```

---

**Ready for Stage 4?** Your database is fully set up and tested! 🎉
