# Hospital Management System - SQL Query Examples

This document contains practical SQL query examples for the Hospital Management System. These queries demonstrate JOINs, aggregates, subqueries, and various database operations.

## Table of Contents
1. [Basic Queries](#basic-queries)
2. [JOIN Operations](#join-operations)
3. [Aggregate Functions](#aggregate-functions)
4. [Subqueries & Nested Queries](#subqueries--nested-queries)
5. [Views](#views)
6. [Complex Reports](#complex-reports)
7. [Data Analysis](#data-analysis)
8. [Performance Queries](#performance-queries)
9. [Administrative Queries](#administrative-queries)

---

## Basic Queries

### 1. View All Patients
```sql
SELECT * FROM PATIENT
ORDER BY patient_id DESC;
```

### 2. Find Patient by Name
```sql
SELECT * FROM PATIENT
WHERE first_name LIKE '%John%' OR last_name LIKE '%Smith%';
```

### 3. Get All Doctors in a Specific Department
```sql
SELECT * FROM DOCTOR
WHERE department_id = 1
ORDER BY last_name;
```

### 4. Find Available Rooms by Type
```sql
SELECT * FROM ROOM
WHERE room_status = 'Available' AND room_type = 'ICU'
ORDER BY room_number;
```

### 5. View Today's Appointments
```sql
SELECT * FROM APPOINTMENT
WHERE appointment_date = CURDATE()
ORDER BY appointment_time;
```

### 6. Get All Unpaid Bills
```sql
SELECT * FROM BILL
WHERE payment_status IN ('Pending', 'Partial')
ORDER BY bill_date DESC;
```

### 7. Find Patients Admitted in Current Month
```sql
SELECT * FROM ADMISSION
WHERE YEAR(admission_date) = YEAR(CURDATE())
  AND MONTH(admission_date) = MONTH(CURDATE());
```

---

## JOIN Operations

### 1. Patient Appointments with Doctor Details (INNER JOIN)
```sql
SELECT 
    a.appointment_id,
    CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
    CONCAT(d.first_name, ' ', d.last_name) AS doctor_name,
    d.specialization,
    a.appointment_date,
    a.appointment_time,
    a.status
FROM APPOINTMENT a
INNER JOIN PATIENT p ON a.patient_id = p.patient_id
INNER JOIN DOCTOR d ON a.doctor_id = d.doctor_id
ORDER BY a.appointment_date DESC, a.appointment_time DESC;
```

### 2. Admissions with Patient, Doctor, and Room (Multiple JOINS)
```sql
SELECT 
    adm.admission_id,
    CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
    p.phone AS patient_phone,
    CONCAT(d.first_name, ' ', d.last_name) AS doctor_name,
    r.room_number,
    r.room_type,
    adm.admission_date,
    adm.discharge_date,
    adm.diagnosis,
    DATEDIFF(COALESCE(adm.discharge_date, CURDATE()), adm.admission_date) AS days_admitted
FROM ADMISSION adm
INNER JOIN PATIENT p ON adm.patient_id = p.patient_id
INNER JOIN DOCTOR d ON adm.doctor_id = d.doctor_id
INNER JOIN ROOM r ON adm.room_id = r.room_id
ORDER BY adm.admission_date DESC;
```

### 3. Bills with Patient and Admission Details (LEFT JOIN)
```sql
SELECT 
    b.bill_id,
    CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
    p.email,
    b.bill_date,
    b.total_amount,
    b.payment_status,
    adm.diagnosis,
    r.room_number
FROM BILL b
INNER JOIN PATIENT p ON b.patient_id = p.patient_id
LEFT JOIN ADMISSION adm ON b.admission_id = adm.admission_id
LEFT JOIN ROOM r ON adm.room_id = r.room_id
ORDER BY b.bill_date DESC;
```

### 4. Doctors with Department Information
```sql
SELECT 
    d.doctor_id,
    CONCAT(d.first_name, ' ', d.last_name) AS doctor_name,
    d.specialization,
    dept.department_name,
    dept.location,
    d.consultation_fee,
    d.phone,
    d.email
FROM DOCTOR d
INNER JOIN DEPARTMENT dept ON d.department_id = dept.department_id
ORDER BY dept.department_name, d.last_name;
```

### 5. Patients with No Appointments (LEFT JOIN with NULL check)
```sql
SELECT 
    p.patient_id,
    CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
    p.phone,
    p.email
FROM PATIENT p
LEFT JOIN APPOINTMENT a ON p.patient_id = a.patient_id
WHERE a.appointment_id IS NULL;
```

### 6. Rooms That Have Never Been Used (LEFT JOIN with NULL)
```sql
SELECT 
    r.room_id,
    r.room_number,
    r.room_type,
    r.floor,
    r.room_charges
FROM ROOM r
LEFT JOIN ADMISSION adm ON r.room_id = adm.room_id
WHERE adm.admission_id IS NULL;
```

---

## Aggregate Functions

### 1. Count Patients by Gender
```sql
SELECT 
    gender,
    COUNT(*) AS patient_count
FROM PATIENT
GROUP BY gender;
```

### 2. Total Revenue by Payment Status
```sql
SELECT 
    payment_status,
    COUNT(*) AS bill_count,
    SUM(total_amount) AS total_revenue,
    AVG(total_amount) AS average_bill
FROM BILL
GROUP BY payment_status;
```

### 3. Appointments per Doctor
```sql
SELECT 
    d.doctor_id,
    CONCAT(d.first_name, ' ', d.last_name) AS doctor_name,
    d.specialization,
    COUNT(a.appointment_id) AS total_appointments,
    COUNT(CASE WHEN a.status = 'Completed' THEN 1 END) AS completed,
    COUNT(CASE WHEN a.status = 'Scheduled' THEN 1 END) AS scheduled,
    COUNT(CASE WHEN a.status = 'Cancelled' THEN 1 END) AS cancelled
FROM DOCTOR d
LEFT JOIN APPOINTMENT a ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_id, d.first_name, d.last_name, d.specialization
ORDER BY total_appointments DESC;
```

### 4. Average Room Charges by Type
```sql
SELECT 
    room_type,
    COUNT(*) AS room_count,
    AVG(room_charges) AS average_charges,
    MIN(room_charges) AS min_charges,
    MAX(room_charges) AS max_charges
FROM ROOM
GROUP BY room_type
ORDER BY average_charges DESC;
```

### 5. Patients by Age Group
```sql
SELECT 
    CASE 
        WHEN YEAR(CURDATE()) - YEAR(date_of_birth) < 18 THEN 'Under 18'
        WHEN YEAR(CURDATE()) - YEAR(date_of_birth) BETWEEN 18 AND 35 THEN '18-35'
        WHEN YEAR(CURDATE()) - YEAR(date_of_birth) BETWEEN 36 AND 60 THEN '36-60'
        ELSE 'Over 60'
    END AS age_group,
    COUNT(*) AS patient_count
FROM PATIENT
GROUP BY age_group
ORDER BY 
    CASE age_group
        WHEN 'Under 18' THEN 1
        WHEN '18-35' THEN 2
        WHEN '36-60' THEN 3
        ELSE 4
    END;
```

### 6. Monthly Appointment Trends
```sql
SELECT 
    YEAR(appointment_date) AS year,
    MONTH(appointment_date) AS month,
    MONTHNAME(appointment_date) AS month_name,
    COUNT(*) AS appointment_count,
    COUNT(DISTINCT patient_id) AS unique_patients,
    COUNT(DISTINCT doctor_id) AS doctors_consulted
FROM APPOINTMENT
GROUP BY YEAR(appointment_date), MONTH(appointment_date), MONTHNAME(appointment_date)
ORDER BY year DESC, month DESC;
```

### 7. Department Revenue Summary
```sql
SELECT 
    dept.department_name,
    COUNT(DISTINCT d.doctor_id) AS doctor_count,
    COUNT(a.appointment_id) AS appointment_count,
    SUM(d.consultation_fee) AS potential_revenue
FROM DEPARTMENT dept
LEFT JOIN DOCTOR d ON dept.department_id = d.department_id
LEFT JOIN APPOINTMENT a ON d.doctor_id = a.doctor_id AND a.status = 'Completed'
GROUP BY dept.department_id, dept.department_name
ORDER BY potential_revenue DESC;
```

---

## Subqueries & Nested Queries

### 1. Patients with Above-Average Bills
```sql
SELECT 
    p.patient_id,
    CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
    b.bill_id,
    b.total_amount
FROM PATIENT p
INNER JOIN BILL b ON p.patient_id = b.patient_id
WHERE b.total_amount > (SELECT AVG(total_amount) FROM BILL)
ORDER BY b.total_amount DESC;
```

### 2. Doctors with Most Appointments (Subquery in FROM)
```sql
SELECT 
    doctor_name,
    specialization,
    appointment_count
FROM (
    SELECT 
        d.doctor_id,
        CONCAT(d.first_name, ' ', d.last_name) AS doctor_name,
        d.specialization,
        COUNT(a.appointment_id) AS appointment_count
    FROM DOCTOR d
    LEFT JOIN APPOINTMENT a ON d.doctor_id = a.doctor_id
    GROUP BY d.doctor_id, d.first_name, d.last_name, d.specialization
) AS doctor_stats
WHERE appointment_count > 0
ORDER BY appointment_count DESC
LIMIT 10;
```

### 3. Patients Never Admitted (NOT IN subquery)
```sql
SELECT 
    patient_id,
    CONCAT(first_name, ' ', last_name) AS patient_name,
    phone,
    email
FROM PATIENT
WHERE patient_id NOT IN (
    SELECT DISTINCT patient_id FROM ADMISSION
)
ORDER BY patient_id;
```

### 4. Rooms More Expensive Than Average
```sql
SELECT 
    room_number,
    room_type,
    room_charges,
    (SELECT AVG(room_charges) FROM ROOM) AS avg_charges,
    room_charges - (SELECT AVG(room_charges) FROM ROOM) AS difference
FROM ROOM
WHERE room_charges > (SELECT AVG(room_charges) FROM ROOM)
ORDER BY room_charges DESC;
```

### 5. Patients with Multiple Admissions (HAVING clause)
```sql
SELECT 
    p.patient_id,
    CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
    COUNT(adm.admission_id) AS admission_count,
    MIN(adm.admission_date) AS first_admission,
    MAX(adm.admission_date) AS last_admission
FROM PATIENT p
INNER JOIN ADMISSION adm ON p.patient_id = adm.patient_id
GROUP BY p.patient_id, p.first_name, p.last_name
HAVING COUNT(adm.admission_id) > 1
ORDER BY admission_count DESC;
```

### 6. Doctors in Departments with High Patient Load
```sql
SELECT 
    d.doctor_id,
    CONCAT(d.first_name, ' ', d.last_name) AS doctor_name,
    d.specialization,
    dept.department_name
FROM DOCTOR d
INNER JOIN DEPARTMENT dept ON d.department_id = dept.department_id
WHERE dept.department_id IN (
    SELECT d2.department_id
    FROM DOCTOR d2
    INNER JOIN APPOINTMENT a ON d2.doctor_id = a.doctor_id
    GROUP BY d2.department_id
    HAVING COUNT(a.appointment_id) > 10
)
ORDER BY dept.department_name, d.last_name;
```

### 7. Find Second Most Expensive Room Type
```sql
SELECT room_type, AVG(room_charges) AS avg_charges
FROM ROOM
GROUP BY room_type
HAVING AVG(room_charges) = (
    SELECT DISTINCT avg_charges
    FROM (
        SELECT AVG(room_charges) AS avg_charges
        FROM ROOM
        GROUP BY room_type
        ORDER BY avg_charges DESC
        LIMIT 1, 1
    ) AS second_highest
);
```

### 8. Patients with Bills Higher Than Their Doctor's Average
```sql
SELECT 
    p.patient_id,
    CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
    b.bill_id,
    b.total_amount,
    d.doctor_id,
    CONCAT(d.first_name, ' ', d.last_name) AS doctor_name
FROM PATIENT p
INNER JOIN BILL b ON p.patient_id = b.patient_id
INNER JOIN ADMISSION adm ON b.admission_id = adm.admission_id
INNER JOIN DOCTOR d ON adm.doctor_id = d.doctor_id
WHERE b.total_amount > (
    SELECT AVG(b2.total_amount)
    FROM BILL b2
    INNER JOIN ADMISSION adm2 ON b2.admission_id = adm2.admission_id
    WHERE adm2.doctor_id = d.doctor_id
)
ORDER BY b.total_amount DESC;
```

---

## Views

### 1. Patient Summary View
```sql
CREATE OR REPLACE VIEW patient_summary AS
SELECT 
    p.patient_id,
    CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
    p.gender,
    YEAR(CURDATE()) - YEAR(p.date_of_birth) AS age,
    p.phone,
    p.email,
    p.blood_group,
    COUNT(DISTINCT a.appointment_id) AS total_appointments,
    COUNT(DISTINCT adm.admission_id) AS total_admissions,
    COALESCE(SUM(b.total_amount), 0) AS total_billed
FROM PATIENT p
LEFT JOIN APPOINTMENT a ON p.patient_id = a.patient_id
LEFT JOIN ADMISSION adm ON p.patient_id = adm.patient_id
LEFT JOIN BILL b ON p.patient_id = b.patient_id
GROUP BY p.patient_id, p.first_name, p.last_name, p.gender, p.date_of_birth, 
         p.phone, p.email, p.blood_group;

-- Use the view
SELECT * FROM patient_summary
WHERE total_admissions > 0
ORDER BY total_billed DESC;
```

### 2. Doctor Performance View
```sql
CREATE OR REPLACE VIEW doctor_performance AS
SELECT 
    d.doctor_id,
    CONCAT(d.first_name, ' ', d.last_name) AS doctor_name,
    d.specialization,
    dept.department_name,
    COUNT(DISTINCT a.appointment_id) AS total_appointments,
    COUNT(DISTINCT CASE WHEN a.status = 'Completed' THEN a.appointment_id END) AS completed_appointments,
    COUNT(DISTINCT CASE WHEN a.status = 'Cancelled' THEN a.appointment_id END) AS cancelled_appointments,
    COUNT(DISTINCT adm.admission_id) AS total_admissions,
    d.consultation_fee * COUNT(DISTINCT CASE WHEN a.status = 'Completed' THEN a.appointment_id END) AS estimated_revenue
FROM DOCTOR d
INNER JOIN DEPARTMENT dept ON d.department_id = dept.department_id
LEFT JOIN APPOINTMENT a ON d.doctor_id = a.doctor_id
LEFT JOIN ADMISSION adm ON d.doctor_id = adm.doctor_id
GROUP BY d.doctor_id, d.first_name, d.last_name, d.specialization, 
         dept.department_name, d.consultation_fee;

-- Use the view
SELECT * FROM doctor_performance
ORDER BY estimated_revenue DESC;
```

### 3. Active Admissions View
```sql
CREATE OR REPLACE VIEW active_admissions AS
SELECT 
    adm.admission_id,
    CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
    p.phone AS patient_phone,
    CONCAT(d.first_name, ' ', d.last_name) AS doctor_name,
    r.room_number,
    r.room_type,
    adm.admission_date,
    DATEDIFF(CURDATE(), adm.admission_date) AS days_admitted,
    adm.diagnosis
FROM ADMISSION adm
INNER JOIN PATIENT p ON adm.patient_id = p.patient_id
INNER JOIN DOCTOR d ON adm.doctor_id = d.doctor_id
INNER JOIN ROOM r ON adm.room_id = r.room_id
WHERE adm.discharge_date IS NULL;

-- Use the view
SELECT * FROM active_admissions
ORDER BY days_admitted DESC;
```

### 4. Financial Summary View
```sql
CREATE OR REPLACE VIEW financial_summary AS
SELECT 
    DATE_FORMAT(b.bill_date, '%Y-%m') AS billing_month,
    COUNT(*) AS bill_count,
    SUM(b.total_amount) AS total_revenue,
    SUM(CASE WHEN b.payment_status = 'Paid' THEN b.total_amount ELSE 0 END) AS paid_amount,
    SUM(CASE WHEN b.payment_status = 'Pending' THEN b.total_amount ELSE 0 END) AS pending_amount,
    SUM(CASE WHEN b.payment_status = 'Partial' THEN b.total_amount ELSE 0 END) AS partial_amount,
    SUM(b.consultation_charges) AS total_consultation,
    SUM(b.room_charges) AS total_room,
    SUM(b.medication_charges) AS total_medication,
    SUM(b.procedure_charges) AS total_procedures
FROM BILL b
GROUP BY DATE_FORMAT(b.bill_date, '%Y-%m')
ORDER BY billing_month DESC;

-- Use the view
SELECT * FROM financial_summary
WHERE billing_month >= DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 6 MONTH), '%Y-%m');
```

---

## Complex Reports

### 1. Comprehensive Department Analysis
```sql
SELECT 
    dept.department_name,
    COUNT(DISTINCT d.doctor_id) AS doctor_count,
    COUNT(DISTINCT a.appointment_id) AS appointment_count,
    COUNT(DISTINCT CASE WHEN a.status = 'Completed' THEN a.appointment_id END) AS completed_appointments,
    COUNT(DISTINCT adm.admission_id) AS admission_count,
    COUNT(DISTINCT p.patient_id) AS unique_patients,
    COALESCE(SUM(b.total_amount), 0) AS total_revenue,
    COALESCE(AVG(b.total_amount), 0) AS avg_bill_amount,
    COALESCE(SUM(CASE WHEN b.payment_status = 'Paid' THEN b.total_amount ELSE 0 END), 0) AS collected_revenue,
    COALESCE(SUM(CASE WHEN b.payment_status = 'Pending' THEN b.total_amount ELSE 0 END), 0) AS outstanding_revenue
FROM DEPARTMENT dept
LEFT JOIN DOCTOR d ON dept.department_id = d.department_id
LEFT JOIN APPOINTMENT a ON d.doctor_id = a.doctor_id
LEFT JOIN ADMISSION adm ON d.doctor_id = adm.doctor_id
LEFT JOIN PATIENT p ON (a.patient_id = p.patient_id OR adm.patient_id = p.patient_id)
LEFT JOIN BILL b ON adm.admission_id = b.admission_id
GROUP BY dept.department_id, dept.department_name
ORDER BY total_revenue DESC;
```

### 2. Patient Journey Report
```sql
SELECT 
    p.patient_id,
    CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
    p.phone,
    p.email,
    MIN(a.appointment_date) AS first_visit,
    MAX(a.appointment_date) AS last_visit,
    COUNT(DISTINCT a.appointment_id) AS appointment_count,
    COUNT(DISTINCT adm.admission_id) AS admission_count,
    COUNT(DISTINCT b.bill_id) AS bill_count,
    COALESCE(SUM(b.total_amount), 0) AS lifetime_billing,
    COALESCE(SUM(CASE WHEN b.payment_status = 'Paid' THEN b.total_amount ELSE 0 END), 0) AS lifetime_payments,
    GROUP_CONCAT(DISTINCT dept.department_name ORDER BY dept.department_name SEPARATOR ', ') AS departments_visited
FROM PATIENT p
LEFT JOIN APPOINTMENT a ON p.patient_id = a.patient_id
LEFT JOIN ADMISSION adm ON p.patient_id = adm.patient_id
LEFT JOIN BILL b ON p.patient_id = b.patient_id
LEFT JOIN DOCTOR d ON (a.doctor_id = d.doctor_id OR adm.doctor_id = d.doctor_id)
LEFT JOIN DEPARTMENT dept ON d.department_id = dept.department_id
GROUP BY p.patient_id, p.first_name, p.last_name, p.phone, p.email
HAVING appointment_count > 0 OR admission_count > 0
ORDER BY lifetime_billing DESC;
```

### 3. Room Utilization Report
```sql
SELECT 
    r.room_number,
    r.room_type,
    r.floor,
    r.room_status,
    r.room_charges,
    COUNT(adm.admission_id) AS times_used,
    COALESCE(SUM(DATEDIFF(COALESCE(adm.discharge_date, CURDATE()), adm.admission_date)), 0) AS total_days_occupied,
    COALESCE(MIN(adm.admission_date), 'Never') AS first_used,
    COALESCE(MAX(adm.admission_date), 'Never') AS last_used,
    COALESCE(SUM(DATEDIFF(COALESCE(adm.discharge_date, CURDATE()), adm.admission_date)) * r.room_charges, 0) AS total_revenue
FROM ROOM r
LEFT JOIN ADMISSION adm ON r.room_id = adm.room_id
GROUP BY r.room_id, r.room_number, r.room_type, r.floor, r.room_status, r.room_charges
ORDER BY total_revenue DESC;
```

### 4. Doctor Workload and Revenue Report
```sql
SELECT 
    d.doctor_id,
    CONCAT(d.first_name, ' ', d.last_name) AS doctor_name,
    d.specialization,
    dept.department_name,
    d.consultation_fee,
    COUNT(DISTINCT a.appointment_id) AS total_appointments,
    COUNT(DISTINCT CASE WHEN a.status = 'Completed' THEN a.appointment_id END) AS completed,
    COUNT(DISTINCT CASE WHEN a.status = 'Cancelled' THEN a.appointment_id END) AS cancelled,
    ROUND(COUNT(DISTINCT CASE WHEN a.status = 'Cancelled' THEN a.appointment_id END) * 100.0 / 
          NULLIF(COUNT(DISTINCT a.appointment_id), 0), 2) AS cancellation_rate,
    COUNT(DISTINCT adm.admission_id) AS admissions,
    COALESCE(SUM(CASE WHEN a.status = 'Completed' THEN d.consultation_fee ELSE 0 END), 0) AS consultation_revenue,
    COALESCE(SUM(b.total_amount), 0) AS total_patient_billing,
    COUNT(DISTINCT p.patient_id) AS unique_patients_treated
FROM DOCTOR d
INNER JOIN DEPARTMENT dept ON d.department_id = dept.department_id
LEFT JOIN APPOINTMENT a ON d.doctor_id = a.doctor_id
LEFT JOIN ADMISSION adm ON d.doctor_id = adm.doctor_id
LEFT JOIN BILL b ON adm.admission_id = b.admission_id
LEFT JOIN PATIENT p ON (a.patient_id = p.patient_id OR adm.patient_id = p.patient_id)
GROUP BY d.doctor_id, d.first_name, d.last_name, d.specialization, 
         dept.department_name, d.consultation_fee
ORDER BY total_patient_billing DESC;
```

---

## Data Analysis

### 1. Peak Appointment Hours
```sql
SELECT 
    HOUR(appointment_time) AS hour,
    COUNT(*) AS appointment_count,
    COUNT(CASE WHEN status = 'Completed' THEN 1 END) AS completed,
    COUNT(CASE WHEN status = 'Cancelled' THEN 1 END) AS cancelled
FROM APPOINTMENT
GROUP BY HOUR(appointment_time)
ORDER BY hour;
```

### 2. Appointment Patterns by Day of Week
```sql
SELECT 
    DAYNAME(appointment_date) AS day_of_week,
    DAYOFWEEK(appointment_date) AS day_num,
    COUNT(*) AS appointment_count,
    AVG(CASE WHEN status = 'Completed' THEN 1 ELSE 0 END) * 100 AS completion_rate
FROM APPOINTMENT
GROUP BY DAYNAME(appointment_date), DAYOFWEEK(appointment_date)
ORDER BY day_num;
```

### 3. Average Length of Stay by Room Type
```sql
SELECT 
    r.room_type,
    COUNT(adm.admission_id) AS admission_count,
    AVG(DATEDIFF(COALESCE(adm.discharge_date, CURDATE()), adm.admission_date)) AS avg_days,
    MIN(DATEDIFF(COALESCE(adm.discharge_date, CURDATE()), adm.admission_date)) AS min_days,
    MAX(DATEDIFF(COALESCE(adm.discharge_date, CURDATE()), adm.admission_date)) AS max_days
FROM ROOM r
INNER JOIN ADMISSION adm ON r.room_id = adm.room_id
GROUP BY r.room_type
ORDER BY avg_days DESC;
```

### 4. Bill Amount Distribution
```sql
SELECT 
    CASE 
        WHEN total_amount < 1000 THEN 'Under $1000'
        WHEN total_amount BETWEEN 1000 AND 2999 THEN '$1000-$2999'
        WHEN total_amount BETWEEN 3000 AND 4999 THEN '$3000-$4999'
        WHEN total_amount BETWEEN 5000 AND 9999 THEN '$5000-$9999'
        ELSE '$10000+'
    END AS amount_range,
    COUNT(*) AS bill_count,
    SUM(total_amount) AS total_in_range,
    AVG(total_amount) AS avg_in_range
FROM BILL
GROUP BY amount_range
ORDER BY MIN(total_amount);
```

### 5. Patient Retention Analysis
```sql
SELECT 
    patient_id,
    patient_name,
    first_visit,
    last_visit,
    visit_count,
    DATEDIFF(last_visit, first_visit) AS days_as_patient,
    CASE 
        WHEN DATEDIFF(CURDATE(), last_visit) > 365 THEN 'Inactive'
        WHEN DATEDIFF(CURDATE(), last_visit) > 180 THEN 'At Risk'
        WHEN visit_count > 5 THEN 'Frequent'
        ELSE 'Active'
    END AS patient_status
FROM (
    SELECT 
        p.patient_id,
        CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
        MIN(a.appointment_date) AS first_visit,
        MAX(a.appointment_date) AS last_visit,
        COUNT(a.appointment_id) AS visit_count
    FROM PATIENT p
    INNER JOIN APPOINTMENT a ON p.patient_id = a.patient_id
    GROUP BY p.patient_id, p.first_name, p.last_name
) AS patient_visits
ORDER BY last_visit DESC;
```

---

## Performance Queries

### 1. Top 10 Revenue Generating Patients
```sql
SELECT 
    p.patient_id,
    CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
    COUNT(b.bill_id) AS bill_count,
    SUM(b.total_amount) AS total_revenue,
    AVG(b.total_amount) AS avg_bill
FROM PATIENT p
INNER JOIN BILL b ON p.patient_id = b.patient_id
GROUP BY p.patient_id, p.first_name, p.last_name
ORDER BY total_revenue DESC
LIMIT 10;
```

### 2. Most Booked Doctors
```sql
SELECT 
    d.doctor_id,
    CONCAT(d.first_name, ' ', d.last_name) AS doctor_name,
    d.specialization,
    COUNT(a.appointment_id) AS booking_count,
    COUNT(CASE WHEN a.status = 'Completed' THEN 1 END) AS completed_count
FROM DOCTOR d
INNER JOIN APPOINTMENT a ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_id, d.first_name, d.last_name, d.specialization
ORDER BY booking_count DESC
LIMIT 10;
```

### 3. Busiest Departments by Patient Volume
```sql
SELECT 
    dept.department_name,
    COUNT(DISTINCT p.patient_id) AS unique_patients,
    COUNT(a.appointment_id) AS total_appointments
FROM DEPARTMENT dept
INNER JOIN DOCTOR d ON dept.department_id = d.department_id
INNER JOIN APPOINTMENT a ON d.doctor_id = a.doctor_id
INNER JOIN PATIENT p ON a.patient_id = p.patient_id
GROUP BY dept.department_id, dept.department_name
ORDER BY unique_patients DESC;
```

---

## Administrative Queries

### 1. Database Statistics
```sql
SELECT 
    'Patients' AS entity,
    COUNT(*) AS total_count
FROM PATIENT
UNION ALL
SELECT 'Doctors', COUNT(*) FROM DOCTOR
UNION ALL
SELECT 'Departments', COUNT(*) FROM DEPARTMENT
UNION ALL
SELECT 'Appointments', COUNT(*) FROM APPOINTMENT
UNION ALL
SELECT 'Rooms', COUNT(*) FROM ROOM
UNION ALL
SELECT 'Admissions', COUNT(*) FROM ADMISSION
UNION ALL
SELECT 'Bills', COUNT(*) FROM BILL;
```

### 2. Data Integrity Check - Orphaned Records
```sql
-- Check for appointments without valid patient
SELECT 'Appointments with invalid patient' AS issue, COUNT(*) AS count
FROM APPOINTMENT a
LEFT JOIN PATIENT p ON a.patient_id = p.patient_id
WHERE p.patient_id IS NULL

UNION ALL

-- Check for appointments without valid doctor
SELECT 'Appointments with invalid doctor', COUNT(*)
FROM APPOINTMENT a
LEFT JOIN DOCTOR d ON a.doctor_id = d.doctor_id
WHERE d.doctor_id IS NULL

UNION ALL

-- Check for admissions without valid room
SELECT 'Admissions with invalid room', COUNT(*)
FROM ADMISSION adm
LEFT JOIN ROOM r ON adm.room_id = r.room_id
WHERE r.room_id IS NULL;
```

### 3. Recent Activity Log
```sql
SELECT 'Appointment' AS activity_type, 
       appointment_id AS record_id,
       appointment_date AS activity_date,
       status
FROM APPOINTMENT
WHERE appointment_date >= DATE_SUB(CURDATE(), INTERVAL 7 DAY)

UNION ALL

SELECT 'Admission',
       admission_id,
       admission_date,
       'Admitted'
FROM ADMISSION
WHERE admission_date >= DATE_SUB(CURDATE(), INTERVAL 7 DAY)

UNION ALL

SELECT 'Bill',
       bill_id,
       bill_date,
       payment_status
FROM BILL
WHERE bill_date >= DATE_SUB(CURDATE(), INTERVAL 7 DAY)

ORDER BY activity_date DESC;
```

### 4. Find Duplicate Patient Records (Potential)
```sql
SELECT 
    first_name,
    last_name,
    date_of_birth,
    COUNT(*) AS duplicate_count,
    GROUP_CONCAT(patient_id) AS patient_ids
FROM PATIENT
GROUP BY first_name, last_name, date_of_birth
HAVING COUNT(*) > 1;
```

---

## Maintenance Queries

### 1. Archive Old Records (Example - Don't run without backup!)
```sql
-- Create archive table first
CREATE TABLE IF NOT EXISTS APPOINTMENT_ARCHIVE LIKE APPOINTMENT;

-- Archive cancelled appointments older than 1 year
INSERT INTO APPOINTMENT_ARCHIVE
SELECT * FROM APPOINTMENT
WHERE status = 'Cancelled' 
  AND appointment_date < DATE_SUB(CURDATE(), INTERVAL 1 YEAR);

-- Then delete from main table (BE CAREFUL!)
-- DELETE FROM APPOINTMENT
-- WHERE status = 'Cancelled' 
--   AND appointment_date < DATE_SUB(CURDATE(), INTERVAL 1 YEAR);
```

### 2. Update Room Status Based on Admissions
```sql
-- Mark rooms as Occupied if they have active admissions
UPDATE ROOM r
SET r.room_status = 'Occupied'
WHERE r.room_id IN (
    SELECT DISTINCT room_id 
    FROM ADMISSION 
    WHERE discharge_date IS NULL
);

-- Mark rooms as Available if they have no active admissions
UPDATE ROOM r
SET r.room_status = 'Available'
WHERE r.room_id NOT IN (
    SELECT DISTINCT room_id 
    FROM ADMISSION 
    WHERE discharge_date IS NULL
);
```

### 3. Calculate and Display Statistics
```sql
SELECT 
    (SELECT COUNT(*) FROM PATIENT) AS total_patients,
    (SELECT COUNT(*) FROM DOCTOR) AS total_doctors,
    (SELECT COUNT(*) FROM APPOINTMENT WHERE status = 'Scheduled') AS upcoming_appointments,
    (SELECT COUNT(*) FROM ADMISSION WHERE discharge_date IS NULL) AS active_admissions,
    (SELECT COUNT(*) FROM ROOM WHERE room_status = 'Available') AS available_rooms,
    (SELECT SUM(total_amount) FROM BILL WHERE payment_status = 'Pending') AS pending_payments;
```

---

## Bonus: Transaction Example

### Complete Patient Admission Transaction
```sql
START TRANSACTION;

-- 1. Add a new patient
INSERT INTO PATIENT (first_name, last_name, date_of_birth, gender, phone, email, address, blood_group)
VALUES ('Alice', 'Johnson', '1990-05-15', 'Female', '5551112222', 'alice@email.com', '456 Oak St', 'B+');

SET @new_patient_id = LAST_INSERT_ID();

-- 2. Create admission
INSERT INTO ADMISSION (patient_id, doctor_id, room_id, admission_date, diagnosis)
VALUES (@new_patient_id, 1, 1, CURDATE(), 'Routine observation');

SET @new_admission_id = LAST_INSERT_ID();

-- 3. Update room status
UPDATE ROOM SET room_status = 'Occupied' WHERE room_id = 1;

-- 4. Generate initial bill
INSERT INTO BILL (patient_id, admission_id, bill_date, consultation_charges, room_charges, 
                  medication_charges, procedure_charges, payment_status)
VALUES (@new_patient_id, @new_admission_id, CURDATE(), 150, 0, 0, 0, 'Pending');

COMMIT;
```

---

**Version:** 1.0  
**Database:** hospital_management_db  
**Last Updated:** December 2026

**Note:** Always test queries on a development database before running on production!
