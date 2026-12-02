# Database Design Documentation

## Database Name: student_management_db

## Entity-Relationship (ER) Diagram

```mermaid
erDiagram
    DEPARTMENT ||--o{ STUDENT : has
    DEPARTMENT ||--o{ FACULTY : employs
    FACULTY ||--o{ COURSE : teaches
    STUDENT ||--o{ ENROLLMENT : enrolls_in
    COURSE ||--o{ ENROLLMENT : has
    ENROLLMENT ||--o{ ATTENDANCE : tracks

    DEPARTMENT {
        int department_id PK
        varchar department_name UK
    }

    STUDENT {
        int student_id PK
        varchar student_name
        varchar email UK
        varchar phone UK
        varchar gender
        date date_of_birth
        int department_id FK
        timestamp created_at
    }

    FACULTY {
        int faculty_id PK
        varchar faculty_name
        varchar email UK
        int department_id FK
    }

    COURSE {
        int course_id PK
        varchar course_name
        int credits
        int faculty_id FK
    }

    ENROLLMENT {
        int enrollment_id PK
        int student_id FK
        int course_id FK
        date enrollment_date
    }

    ATTENDANCE {
        int attendance_id PK
        int enrollment_id FK
        date attendance_date
        varchar status
    }
```

## Table Descriptions

### 1. DEPARTMENT Table
Stores information about different academic departments in the institution.

**Columns:**
- `department_id` (INT, PRIMARY KEY, AUTO_INCREMENT): Unique identifier for each department
- `department_name` (VARCHAR(100), NOT NULL, UNIQUE): Name of the department

**Constraints:**
- Primary Key: department_id
- Unique: department_name (prevents duplicate department names)
- Not Null: department_name

**Purpose:** Master table for all departments. Referenced by STUDENT and FACULTY tables.

---

### 2. STUDENT Table
Stores comprehensive information about students enrolled in the institution.

**Columns:**
- `student_id` (INT, PRIMARY KEY, AUTO_INCREMENT): Unique identifier for each student
- `student_name` (VARCHAR(100), NOT NULL): Full name of the student
- `email` (VARCHAR(100), UNIQUE, NOT NULL): Email address for communication
- `phone` (VARCHAR(15), UNIQUE): Contact number
- `gender` (VARCHAR(10)): Gender of the student
- `date_of_birth` (DATE): Date of birth
- `department_id` (INT, FOREIGN KEY): References DEPARTMENT table
- `created_at` (TIMESTAMP, DEFAULT CURRENT_TIMESTAMP): Record creation timestamp

**Constraints:**
- Primary Key: student_id
- Foreign Key: department_id REFERENCES DEPARTMENT(department_id)
- Unique: email, phone
- Not Null: student_name, email

**Referential Integrity:**
- ON DELETE RESTRICT: Cannot delete a department that has students
- ON UPDATE CASCADE: If department_id changes, update automatically

---

### 3. FACULTY Table
Stores information about faculty members teaching in the institution.

**Columns:**
- `faculty_id` (INT, PRIMARY KEY, AUTO_INCREMENT): Unique identifier for each faculty member
- `faculty_name` (VARCHAR(100), NOT NULL): Full name of the faculty
- `email` (VARCHAR(100), UNIQUE, NOT NULL): Email address
- `department_id` (INT, FOREIGN KEY): References DEPARTMENT table

**Constraints:**
- Primary Key: faculty_id
- Foreign Key: department_id REFERENCES DEPARTMENT(department_id)
- Unique: email
- Not Null: faculty_name, email

**Referential Integrity:**
- ON DELETE RESTRICT: Cannot delete a department that has faculty members
- ON UPDATE CASCADE: Department updates propagate automatically

---

### 4. COURSE Table
Stores information about courses offered by the institution.

**Columns:**
- `course_id` (INT, PRIMARY KEY, AUTO_INCREMENT): Unique identifier for each course
- `course_name` (VARCHAR(100), NOT NULL): Name of the course
- `credits` (INT, CHECK): Credit hours for the course (1-6)
- `faculty_id` (INT, FOREIGN KEY): References FACULTY table

**Constraints:**
- Primary Key: course_id
- Foreign Key: faculty_id REFERENCES FACULTY(faculty_id)
- Check: credits BETWEEN 1 AND 6
- Not Null: course_name

**Referential Integrity:**
- ON DELETE SET NULL: If faculty is deleted, course remains but faculty_id becomes NULL
- ON UPDATE CASCADE: Faculty updates propagate automatically

---

### 5. ENROLLMENT Table
Junction table managing many-to-many relationship between STUDENT and COURSE.

**Columns:**
- `enrollment_id` (INT, PRIMARY KEY, AUTO_INCREMENT): Unique identifier for each enrollment
- `student_id` (INT, FOREIGN KEY): References STUDENT table
- `course_id` (INT, FOREIGN KEY): References COURSE table
- `enrollment_date` (DATE, NOT NULL): Date when student enrolled in the course

**Constraints:**
- Primary Key: enrollment_id
- Foreign Key: student_id REFERENCES STUDENT(student_id)
- Foreign Key: course_id REFERENCES COURSE(course_id)
- Unique: (student_id, course_id) - Prevents duplicate enrollments
- Not Null: enrollment_date

**Referential Integrity:**
- ON DELETE CASCADE: If student or course is deleted, enrollment records are removed
- ON UPDATE CASCADE: Updates propagate automatically

---

### 6. ATTENDANCE Table
Stores daily attendance records for enrolled students.

**Columns:**
- `attendance_id` (INT, PRIMARY KEY, AUTO_INCREMENT): Unique identifier for each attendance record
- `enrollment_id` (INT, FOREIGN KEY): References ENROLLMENT table
- `attendance_date` (DATE, NOT NULL): Date of attendance
- `status` (VARCHAR(10), NOT NULL, CHECK): Present or Absent

**Constraints:**
- Primary Key: attendance_id
- Foreign Key: enrollment_id REFERENCES ENROLLMENT(enrollment_id)
- Unique: (enrollment_id, attendance_date) - One attendance record per student per course per day
- Check: status IN ('Present', 'Absent')
- Not Null: attendance_date, status

**Referential Integrity:**
- ON DELETE CASCADE: If enrollment is deleted, attendance records are removed
- ON UPDATE CASCADE: Updates propagate automatically

---

## Relationships Explanation

### 1. DEPARTMENT → STUDENT (One-to-Many)
- **Cardinality:** 1:N
- **Description:** One department can have many students, but each student belongs to only one department
- **Foreign Key:** student.department_id references department.department_id

### 2. DEPARTMENT → FACULTY (One-to-Many)
- **Cardinality:** 1:N
- **Description:** One department can have many faculty members, but each faculty member belongs to only one department
- **Foreign Key:** faculty.department_id references department.department_id

### 3. FACULTY → COURSE (One-to-Many)
- **Cardinality:** 1:N
- **Description:** One faculty member can teach many courses, but each course is taught by only one faculty member
- **Foreign Key:** course.faculty_id references faculty.faculty_id

### 4. STUDENT ↔ COURSE (Many-to-Many through ENROLLMENT)
- **Cardinality:** M:N
- **Description:** One student can enroll in many courses, and one course can have many students
- **Junction Table:** ENROLLMENT
- **Foreign Keys:** 
  - enrollment.student_id references student.student_id
  - enrollment.course_id references course.course_id

### 5. ENROLLMENT → ATTENDANCE (One-to-Many)
- **Cardinality:** 1:N
- **Description:** One enrollment can have many attendance records (one per day), but each attendance record belongs to one enrollment
- **Foreign Key:** attendance.enrollment_id references enrollment.enrollment_id

---

## Referential Integrity Actions

### ON DELETE Actions:
1. **RESTRICT**: Used for DEPARTMENT references
   - Prevents deletion of departments that have students or faculty
   - Ensures data consistency

2. **CASCADE**: Used for ENROLLMENT and ATTENDANCE
   - If a student is deleted, their enrollments are automatically deleted
   - If an enrollment is deleted, attendance records are automatically deleted
   - Maintains referential integrity

3. **SET NULL**: Used for COURSE-FACULTY relationship
   - If faculty is deleted, courses remain but faculty_id becomes NULL
   - Courses are not lost when faculty leaves

### ON UPDATE Actions:
- **CASCADE**: Used for all foreign keys
- Automatically updates child records when parent keys change
- Maintains consistency across related tables

---

## Normalization Analysis

### First Normal Form (1NF)
✓ **Achieved:** All tables have atomic values
- No repeating groups or arrays
- Each cell contains single value
- Each record is unique (Primary Key exists)

**Example:**
```
❌ Not in 1NF:
student_id | student_name | courses
1          | John Doe     | Math, Physics, Chemistry

✓ In 1NF:
student_id | student_name | course_id
1          | John Doe     | 101
1          | John Doe     | 102
1          | John Doe     | 103
```

### Second Normal Form (2NF)
✓ **Achieved:** No partial dependencies
- All tables in 1NF
- All non-key attributes fully depend on the entire primary key
- Applies to composite keys

**Example:**
```
❌ Not in 2NF (Partial Dependency):
enrollment_id | student_id | course_id | student_name | course_name
(student_name depends only on student_id, not full key)

✓ In 2NF:
STUDENT: student_id | student_name
COURSE: course_id | course_name
ENROLLMENT: enrollment_id | student_id | course_id
```

### Third Normal Form (3NF)
✓ **Achieved:** No transitive dependencies
- All tables in 2NF
- No non-key attribute depends on another non-key attribute

**Example:**
```
❌ Not in 3NF (Transitive Dependency):
student_id | student_name | department_id | department_name
(department_name depends on department_id, not student_id)

✓ In 3NF:
STUDENT: student_id | student_name | department_id
DEPARTMENT: department_id | department_name
```

---

## Database Integrity Features

### 1. Entity Integrity
- Every table has a Primary Key
- Primary Keys are NOT NULL and UNIQUE
- Auto-increment ensures uniqueness

### 2. Referential Integrity
- Foreign Keys maintain relationships
- ON DELETE and ON UPDATE actions prevent orphaned records
- Cascading deletes maintain consistency

### 3. Domain Integrity
- CHECK constraints validate data ranges (credits 1-6, status 'Present'/'Absent')
- Data types enforce valid formats
- NOT NULL constraints ensure required data

### 4. User-Defined Integrity
- UNIQUE constraints prevent duplicates (email, phone)
- Composite UNIQUE constraints prevent duplicate enrollments
- Business rules enforced at database level

---

## Index Recommendations (For Performance)

### Primary Keys (Automatic Indexes):
- department_id, student_id, faculty_id, course_id, enrollment_id, attendance_id

### Foreign Keys (Recommended Indexes):
```sql
CREATE INDEX idx_student_department ON STUDENT(department_id);
CREATE INDEX idx_faculty_department ON FACULTY(department_id);
CREATE INDEX idx_course_faculty ON COURSE(faculty_id);
CREATE INDEX idx_enrollment_student ON ENROLLMENT(student_id);
CREATE INDEX idx_enrollment_course ON ENROLLMENT(course_id);
CREATE INDEX idx_attendance_enrollment ON ATTENDANCE(enrollment_id);
```

### Frequently Queried Columns:
```sql
CREATE INDEX idx_student_email ON STUDENT(email);
CREATE INDEX idx_faculty_email ON FACULTY(email);
CREATE INDEX idx_attendance_date ON ATTENDANCE(attendance_date);
```

---

## Summary

This database design demonstrates:
- ✓ 6 entities with proper relationships
- ✓ All constraint types (PK, FK, UNIQUE, NOT NULL, CHECK, DEFAULT)
- ✓ Normalization up to 3NF
- ✓ Referential integrity with appropriate cascading actions
- ✓ Scalable design suitable for educational institutions
- ✓ Academic DBMS project requirements compliance
