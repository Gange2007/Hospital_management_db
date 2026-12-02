-- ============================================================================
-- HOSPITAL MANAGEMENT SYSTEM - COMPLETE DATABASE SCRIPT
-- DBMS Mini Project
-- Database: MySQL 8.0
-- 
-- This file contains:
-- 1. All 7 tables with constraints
-- 2. Sample data (minimum 5 records per table)
-- 3. 2 Views
-- 4. 3 JOIN queries
-- 5. 2 Nested queries
-- 6. Report queries
-- ============================================================================

-- Drop and create database
DROP DATABASE IF EXISTS hospital_management_db;
CREATE DATABASE hospital_management_db;
USE hospital_management_db;

-- ============================================================================
-- SECTION 1: TABLE CREATION WITH CONSTRAINTS
-- ============================================================================

-- TABLE 1: DEPARTMENT
CREATE TABLE DEPARTMENT (
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    location VARCHAR(100),
    contact_number VARCHAR(15),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- TABLE 2: DOCTOR
CREATE TABLE DOCTOR (
    doctor_id INT PRIMARY KEY AUTO_INCREMENT,
    doctor_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(15) UNIQUE,
    specialization VARCHAR(100) NOT NULL,
    qualification VARCHAR(100),
    department_id INT,
    consultation_fee DECIMAL(10, 2) DEFAULT 500.00,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    -- Foreign Key Constraint
    CONSTRAINT fk_doctor_department 
        FOREIGN KEY (department_id) 
        REFERENCES DEPARTMENT(department_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    
    -- Check Constraint for consultation fee
    CONSTRAINT chk_consultation_fee 
        CHECK (consultation_fee >= 0)
) ENGINE=InnoDB;

-- TABLE 3: PATIENT
CREATE TABLE PATIENT (
    patient_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15) NOT NULL,
    gender VARCHAR(10) NOT NULL,
    date_of_birth DATE NOT NULL,
    blood_group VARCHAR(5),
    address TEXT,
    emergency_contact VARCHAR(15),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    -- Check Constraint for gender
    CONSTRAINT chk_patient_gender 
        CHECK (gender IN ('Male', 'Female', 'Other'))
) ENGINE=InnoDB;

-- TABLE 4: ROOM
CREATE TABLE ROOM (
    room_id INT PRIMARY KEY AUTO_INCREMENT,
    room_number VARCHAR(10) NOT NULL UNIQUE,
    room_type VARCHAR(50) NOT NULL,
    floor_number INT NOT NULL,
    capacity INT DEFAULT 1,
    charges_per_day DECIMAL(10, 2) NOT NULL,
    status VARCHAR(20) DEFAULT 'Available',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    -- Check Constraints
    CONSTRAINT chk_room_type 
        CHECK (room_type IN ('General', 'Semi-Private', 'Private', 'ICU', 'Emergency')),
    
    CONSTRAINT chk_room_status 
        CHECK (status IN ('Available', 'Occupied', 'Under Maintenance')),
    
    CONSTRAINT chk_capacity 
        CHECK (capacity >= 1 AND capacity <= 4),
    
    CONSTRAINT chk_charges 
        CHECK (charges_per_day >= 0)
) ENGINE=InnoDB;

-- TABLE 5: APPOINTMENT
CREATE TABLE APPOINTMENT (
    appointment_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    appointment_date DATE NOT NULL,
    appointment_time TIME NOT NULL,
    status VARCHAR(20) DEFAULT 'Scheduled',
    reason TEXT,
    diagnosis TEXT,
    prescription TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    -- Foreign Key Constraints
    CONSTRAINT fk_appointment_patient 
        FOREIGN KEY (patient_id) 
        REFERENCES PATIENT(patient_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    
    CONSTRAINT fk_appointment_doctor 
        FOREIGN KEY (doctor_id) 
        REFERENCES DOCTOR(doctor_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    
    -- Check Constraint for status
    CONSTRAINT chk_appointment_status 
        CHECK (status IN ('Scheduled', 'Completed', 'Cancelled', 'No-Show')),
    
    -- Unique Constraint: One appointment per doctor per time slot
    CONSTRAINT uk_doctor_time 
        UNIQUE (doctor_id, appointment_date, appointment_time)
) ENGINE=InnoDB;

-- TABLE 6: ADMISSION
CREATE TABLE ADMISSION (
    admission_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT NOT NULL,
    room_id INT NOT NULL,
    doctor_id INT NOT NULL,
    admission_date DATE NOT NULL,
    discharge_date DATE,
    admission_reason TEXT NOT NULL,
    treatment_summary TEXT,
    status VARCHAR(20) DEFAULT 'Active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    -- Foreign Key Constraints
    CONSTRAINT fk_admission_patient 
        FOREIGN KEY (patient_id) 
        REFERENCES PATIENT(patient_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    
    CONSTRAINT fk_admission_room 
        FOREIGN KEY (room_id) 
        REFERENCES ROOM(room_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    
    CONSTRAINT fk_admission_doctor 
        FOREIGN KEY (doctor_id) 
        REFERENCES DOCTOR(doctor_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    
    -- Check Constraint for status
    CONSTRAINT chk_admission_status 
        CHECK (status IN ('Active', 'Discharged')),
    
    -- Check Constraint: discharge date after admission date
    CONSTRAINT chk_dates 
        CHECK (discharge_date IS NULL OR discharge_date >= admission_date)
) ENGINE=InnoDB;

-- TABLE 7: BILL
CREATE TABLE BILL (
    bill_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT NOT NULL,
    admission_id INT,
    bill_date DATE NOT NULL,
    consultation_charges DECIMAL(10, 2) DEFAULT 0,
    room_charges DECIMAL(10, 2) DEFAULT 0,
    medicine_charges DECIMAL(10, 2) DEFAULT 0,
    lab_charges DECIMAL(10, 2) DEFAULT 0,
    other_charges DECIMAL(10, 2) DEFAULT 0,
    total_amount DECIMAL(10, 2) GENERATED ALWAYS AS 
        (consultation_charges + room_charges + medicine_charges + lab_charges + other_charges) STORED,
    payment_status VARCHAR(20) DEFAULT 'Pending',
    payment_date DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    -- Foreign Key Constraints
    CONSTRAINT fk_bill_patient 
        FOREIGN KEY (patient_id) 
        REFERENCES PATIENT(patient_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    
    CONSTRAINT fk_bill_admission 
        FOREIGN KEY (admission_id) 
        REFERENCES ADMISSION(admission_id)
        ON DELETE SET NULL
        ON UPDATE CASCADE,
    
    -- Check Constraint for payment status
    CONSTRAINT chk_payment_status 
        CHECK (payment_status IN ('Pending', 'Partial', 'Paid', 'Cancelled')),
    
    -- Check Constraints for charges
    CONSTRAINT chk_consultation_charges CHECK (consultation_charges >= 0),
    CONSTRAINT chk_room_charges CHECK (room_charges >= 0),
    CONSTRAINT chk_medicine_charges CHECK (medicine_charges >= 0),
    CONSTRAINT chk_lab_charges CHECK (lab_charges >= 0),
    CONSTRAINT chk_other_charges CHECK (other_charges >= 0)
) ENGINE=InnoDB;

-- ============================================================================
-- INDEXES FOR PERFORMANCE
-- ============================================================================

CREATE INDEX idx_doctor_department ON DOCTOR(department_id);
CREATE INDEX idx_doctor_specialization ON DOCTOR(specialization);
CREATE INDEX idx_patient_phone ON PATIENT(phone);
CREATE INDEX idx_appointment_patient ON APPOINTMENT(patient_id);
CREATE INDEX idx_appointment_doctor ON APPOINTMENT(doctor_id);
CREATE INDEX idx_appointment_date ON APPOINTMENT(appointment_date);
CREATE INDEX idx_admission_patient ON ADMISSION(patient_id);
CREATE INDEX idx_admission_room ON ADMISSION(room_id);
CREATE INDEX idx_bill_patient ON BILL(patient_id);
CREATE INDEX idx_room_status ON ROOM(status);

-- ============================================================================
-- SECTION 2: SAMPLE DATA INSERTION
-- ============================================================================

-- Insert Departments (minimum 5)
INSERT INTO DEPARTMENT (department_name, location, contact_number) VALUES
('Cardiology', 'Building A - 3rd Floor', '555-1001'),
('Neurology', 'Building B - 2nd Floor', '555-1002'),
('Orthopedics', 'Building A - 1st Floor', '555-1003'),
('Pediatrics', 'Building C - 2nd Floor', '555-1004'),
('Emergency Medicine', 'Building A - Ground Floor', '555-1005'),
('General Surgery', 'Building B - 4th Floor', '555-1006'),
('Radiology', 'Building C - Basement', '555-1007');

-- Insert Doctors (minimum 5)
INSERT INTO DOCTOR (doctor_name, email, phone, specialization, qualification, department_id, consultation_fee) VALUES
('Dr. Sarah Johnson', 'sarah.johnson@hospital.com', '555-2001', 'Cardiology', 'MD, FACC', 1, 1500.00),
('Dr. Michael Chen', 'michael.chen@hospital.com', '555-2002', 'Neurology', 'MD, PhD', 2, 1800.00),
('Dr. Emily Rodriguez', 'emily.rodriguez@hospital.com', '555-2003', 'Orthopedics', 'MD, FAAOS', 3, 1200.00),
('Dr. David Williams', 'david.williams@hospital.com', '555-2004', 'Pediatrics', 'MD, FAAP', 4, 1000.00),
('Dr. Jennifer Lee', 'jennifer.lee@hospital.com', '555-2005', 'Emergency Medicine', 'MD, FACEP', 5, 2000.00),
('Dr. Robert Taylor', 'robert.taylor@hospital.com', '555-2006', 'General Surgery', 'MD, FACS', 6, 1600.00),
('Dr. Lisa Anderson', 'lisa.anderson@hospital.com', '555-2007', 'Radiology', 'MD, FACR', 7, 900.00);

-- Insert Patients (minimum 5)
INSERT INTO PATIENT (patient_name, email, phone, gender, date_of_birth, blood_group, address, emergency_contact) VALUES
('John Smith', 'john.smith@email.com', '555-3001', 'Male', '1985-06-15', 'A+', '123 Main St, City, State 12345', '555-9001'),
('Maria Garcia', 'maria.garcia@email.com', '555-3002', 'Female', '1990-03-22', 'B+', '456 Oak Ave, City, State 12346', '555-9002'),
('James Wilson', 'james.wilson@email.com', '555-3003', 'Male', '1978-11-08', 'O+', '789 Pine Rd, City, State 12347', '555-9003'),
('Lisa Brown', 'lisa.brown@email.com', '555-3004', 'Female', '1995-09-30', 'AB+', '321 Elm St, City, State 12348', '555-9004'),
('Robert Davis', 'robert.davis@email.com', '555-3005', 'Male', '1982-01-17', 'O-', '654 Maple Dr, City, State 12349', '555-9005'),
('Emma Martinez', 'emma.martinez@email.com', '555-3006', 'Female', '2000-07-25', 'A-', '987 Cedar Ln, City, State 12350', '555-9006'),
('William Taylor', 'william.taylor@email.com', '555-3007', 'Male', '1988-04-12', 'B-', '147 Birch Ct, City, State 12351', '555-9007');

-- Insert Rooms (minimum 5)
INSERT INTO ROOM (room_number, room_type, floor_number, capacity, charges_per_day, status) VALUES
('101', 'General', 1, 4, 500.00, 'Available'),
('102', 'General', 1, 4, 500.00, 'Available'),
('201', 'Semi-Private', 2, 2, 800.00, 'Available'),
('202', 'Semi-Private', 2, 2, 800.00, 'Available'),
('301', 'Private', 3, 1, 1200.00, 'Available'),
('302', 'Private', 3, 1, 1200.00, 'Available'),
('401', 'ICU', 4, 1, 2500.00, 'Available'),
('402', 'ICU', 4, 1, 2500.00, 'Available'),
('E01', 'Emergency', 1, 1, 1500.00, 'Available'),
('E02', 'Emergency', 1, 1, 1500.00, 'Available');

-- Insert Appointments (minimum 5)
INSERT INTO APPOINTMENT (patient_id, doctor_id, appointment_date, appointment_time, status, reason, diagnosis, prescription) VALUES
(1, 1, '2026-12-01', '09:00:00', 'Completed', 'Chest pain', 'Angina pectoris', 'Nitroglycerin 0.4mg PRN'),
(2, 4, '2026-12-01', '10:00:00', 'Completed', 'Child vaccination', 'Routine immunization', 'MMR vaccine administered'),
(3, 3, '2026-12-02', '11:00:00', 'Scheduled', 'Knee pain', NULL, NULL),
(4, 2, '2026-12-02', '14:00:00', 'Scheduled', 'Headache', NULL, NULL),
(5, 1, '2026-12-03', '09:30:00', 'Scheduled', 'Follow-up checkup', NULL, NULL),
(6, 5, '2026-12-01', '15:00:00', 'Completed', 'Accident injury', 'Minor laceration', 'Wound care instructions'),
(7, 6, '2026-12-04', '10:00:00', 'Scheduled', 'Surgical consultation', NULL, NULL);

-- Insert Admissions (minimum 5)
INSERT INTO ADMISSION (patient_id, room_id, doctor_id, admission_date, discharge_date, admission_reason, treatment_summary, status) VALUES
(1, 7, 1, '2026-11-25', '2026-11-28', 'Acute myocardial infarction', 'Angioplasty performed. Patient stable and recovering.', 'Discharged'),
(2, 4, 4, '2026-11-27', '2026-11-29', 'Severe dehydration', 'IV fluids administered. Patient recovered.', 'Discharged'),
(3, 8, 3, '2026-11-28', NULL, 'Hip fracture surgery', 'Post-operative care ongoing.', 'Active'),
(5, 5, 6, '2026-11-29', NULL, 'Appendectomy', 'Surgery successful. Monitoring recovery.', 'Active'),
(6, 1, 5, '2026-11-30', '2026-12-01', 'Observation after accident', 'No serious injuries found. Discharged.', 'Discharged'),
(7, 6, 2, '2026-11-29', NULL, 'Seizure disorder monitoring', 'Under observation and medication adjustment.', 'Active');

-- Insert Bills (minimum 5)
INSERT INTO BILL (patient_id, admission_id, bill_date, consultation_charges, room_charges, medicine_charges, lab_charges, other_charges, payment_status, payment_date) VALUES
(1, 1, '2026-11-28', 1500.00, 7500.00, 2000.00, 3000.00, 1500.00, 'Paid', '2026-11-28'),
(2, 2, '2026-11-29', 1000.00, 1600.00, 500.00, 800.00, 300.00, 'Paid', '2026-11-29'),
(3, 3, '2026-11-30', 1200.00, 2500.00, 1500.00, 2000.00, 5000.00, 'Pending', NULL),
(5, 4, '2026-11-30', 1600.00, 1200.00, 800.00, 1500.00, 3500.00, 'Partial', NULL),
(6, 5, '2026-12-01', 2000.00, 500.00, 300.00, 400.00, 200.00, 'Paid', '2026-12-01'),
(7, 6, '2026-12-01', 1800.00, 1200.00, 1000.00, 1200.00, 500.00, 'Pending', NULL),
(4, NULL, '2026-12-01', 1800.00, 0.00, 500.00, 1000.00, 0.00, 'Paid', '2026-12-01');

-- ============================================================================
-- SECTION 3: VIEWS (2 Views Required)
-- ============================================================================

-- VIEW 1: Patient Summary View
-- Shows comprehensive patient information with their appointment and billing summary
CREATE OR REPLACE VIEW vw_patient_summary AS
SELECT 
    p.patient_id,
    p.patient_name,
    p.gender,
    YEAR(CURDATE()) - YEAR(p.date_of_birth) AS age,
    p.phone,
    p.email,
    p.blood_group,
    COUNT(DISTINCT a.appointment_id) AS total_appointments,
    COUNT(DISTINCT adm.admission_id) AS total_admissions,
    COALESCE(SUM(b.total_amount), 0) AS total_billed,
    COALESCE(SUM(CASE WHEN b.payment_status = 'Paid' THEN b.total_amount ELSE 0 END), 0) AS total_paid
FROM PATIENT p
LEFT JOIN APPOINTMENT a ON p.patient_id = a.patient_id
LEFT JOIN ADMISSION adm ON p.patient_id = adm.patient_id
LEFT JOIN BILL b ON p.patient_id = b.patient_id
GROUP BY p.patient_id, p.patient_name, p.gender, p.date_of_birth, p.phone, p.email, p.blood_group;

-- VIEW 2: Doctor Performance View
-- Shows doctor statistics including appointments and estimated revenue
CREATE OR REPLACE VIEW vw_doctor_performance AS
SELECT 
    d.doctor_id,
    d.doctor_name,
    d.specialization,
    dept.department_name,
    d.consultation_fee,
    COUNT(DISTINCT a.appointment_id) AS total_appointments,
    COUNT(DISTINCT CASE WHEN a.status = 'Completed' THEN a.appointment_id END) AS completed_appointments,
    COUNT(DISTINCT CASE WHEN a.status = 'Cancelled' THEN a.appointment_id END) AS cancelled_appointments,
    COUNT(DISTINCT adm.admission_id) AS total_admissions,
    d.consultation_fee * COUNT(DISTINCT CASE WHEN a.status = 'Completed' THEN a.appointment_id END) AS estimated_revenue
FROM DOCTOR d
INNER JOIN DEPARTMENT dept ON d.department_id = dept.department_id
LEFT JOIN APPOINTMENT a ON d.doctor_id = a.doctor_id
LEFT JOIN ADMISSION adm ON d.doctor_id = adm.doctor_id
GROUP BY d.doctor_id, d.doctor_name, d.specialization, dept.department_name, d.consultation_fee;

-- ============================================================================
-- SECTION 4: JOIN QUERIES (3 JOIN Queries Required)
-- ============================================================================

-- JOIN QUERY 1: Patient Appointments with Doctor and Department Details
-- Shows complete appointment information with patient, doctor, and department
SELECT 
    a.appointment_id,
    a.appointment_date,
    a.appointment_time,
    a.status,
    p.patient_name,
    p.phone AS patient_phone,
    d.doctor_name,
    d.specialization,
    dept.department_name,
    a.reason,
    a.diagnosis
FROM APPOINTMENT a
INNER JOIN PATIENT p ON a.patient_id = p.patient_id
INNER JOIN DOCTOR d ON a.doctor_id = d.doctor_id
INNER JOIN DEPARTMENT dept ON d.department_id = dept.department_id
ORDER BY a.appointment_date DESC, a.appointment_time DESC;

-- JOIN QUERY 2: Patient Admissions with Room and Doctor Details
-- Shows admission information with patient, room, and doctor details
SELECT 
    adm.admission_id,
    p.patient_name,
    p.phone AS patient_phone,
    p.blood_group,
    d.doctor_name,
    d.specialization,
    r.room_number,
    r.room_type,
    r.charges_per_day,
    adm.admission_date,
    adm.discharge_date,
    DATEDIFF(COALESCE(adm.discharge_date, CURDATE()), adm.admission_date) AS days_admitted,
    adm.admission_reason,
    adm.status
FROM ADMISSION adm
INNER JOIN PATIENT p ON adm.patient_id = p.patient_id
INNER JOIN DOCTOR d ON adm.doctor_id = d.doctor_id
INNER JOIN ROOM r ON adm.room_id = r.room_id
ORDER BY adm.admission_date DESC;

-- JOIN QUERY 3: Complete Billing Information with Patient and Admission Details
-- Shows bill details with patient information and related admission
SELECT 
    b.bill_id,
    b.bill_date,
    p.patient_name,
    p.phone AS patient_phone,
    p.email AS patient_email,
    adm.admission_reason,
    r.room_number,
    r.room_type,
    b.consultation_charges,
    b.room_charges,
    b.medicine_charges,
    b.lab_charges,
    b.other_charges,
    b.total_amount,
    b.payment_status,
    b.payment_date
FROM BILL b
INNER JOIN PATIENT p ON b.patient_id = p.patient_id
LEFT JOIN ADMISSION adm ON b.admission_id = adm.admission_id
LEFT JOIN ROOM r ON adm.room_id = r.room_id
ORDER BY b.bill_date DESC;

-- ============================================================================
-- SECTION 5: NESTED QUERIES (2 Nested Queries Required)
-- ============================================================================

-- NESTED QUERY 1: Patients with Bills Above Average
-- Find patients whose total billing is higher than the average bill amount
SELECT 
    p.patient_id,
    p.patient_name,
    p.phone,
    p.email,
    b.bill_id,
    b.total_amount,
    (SELECT AVG(total_amount) FROM BILL) AS average_bill_amount
FROM PATIENT p
INNER JOIN BILL b ON p.patient_id = b.patient_id
WHERE b.total_amount > (SELECT AVG(total_amount) FROM BILL)
ORDER BY b.total_amount DESC;

-- NESTED QUERY 2: Doctors with More Appointments Than Average
-- Find doctors who have more appointments than the average number of appointments per doctor
SELECT 
    d.doctor_id,
    d.doctor_name,
    d.specialization,
    dept.department_name,
    COUNT(a.appointment_id) AS appointment_count,
    (SELECT AVG(appt_count) 
     FROM (SELECT COUNT(*) AS appt_count 
           FROM APPOINTMENT 
           GROUP BY doctor_id) AS avg_appointments) AS average_appointments
FROM DOCTOR d
INNER JOIN DEPARTMENT dept ON d.department_id = dept.department_id
LEFT JOIN APPOINTMENT a ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_id, d.doctor_name, d.specialization, dept.department_name
HAVING COUNT(a.appointment_id) > (
    SELECT AVG(appt_count) 
    FROM (SELECT COUNT(*) AS appt_count 
          FROM APPOINTMENT 
          GROUP BY doctor_id) AS avg_appointments
)
ORDER BY appointment_count DESC;

-- ============================================================================
-- SECTION 6: REPORT QUERIES
-- ============================================================================

-- REPORT 1: Department-wise Patient and Revenue Statistics
SELECT 
    dept.department_name,
    dept.location,
    COUNT(DISTINCT d.doctor_id) AS total_doctors,
    COUNT(DISTINCT a.appointment_id) AS total_appointments,
    COUNT(DISTINCT CASE WHEN a.status = 'Completed' THEN a.appointment_id END) AS completed_appointments,
    COUNT(DISTINCT adm.admission_id) AS total_admissions,
    COUNT(DISTINCT p.patient_id) AS unique_patients,
    COALESCE(SUM(b.total_amount), 0) AS total_revenue,
    COALESCE(SUM(CASE WHEN b.payment_status = 'Paid' THEN b.total_amount ELSE 0 END), 0) AS collected_revenue,
    COALESCE(SUM(CASE WHEN b.payment_status = 'Pending' THEN b.total_amount ELSE 0 END), 0) AS pending_revenue
FROM DEPARTMENT dept
LEFT JOIN DOCTOR d ON dept.department_id = d.department_id
LEFT JOIN APPOINTMENT a ON d.doctor_id = a.doctor_id
LEFT JOIN ADMISSION adm ON d.doctor_id = adm.doctor_id
LEFT JOIN PATIENT p ON (a.patient_id = p.patient_id OR adm.patient_id = p.patient_id)
LEFT JOIN BILL b ON adm.admission_id = b.admission_id
GROUP BY dept.department_id, dept.department_name, dept.location
ORDER BY total_revenue DESC;

-- REPORT 2: Room Utilization and Revenue Report
SELECT 
    r.room_number,
    r.room_type,
    r.floor_number,
    r.status,
    r.charges_per_day,
    COUNT(adm.admission_id) AS times_used,
    COALESCE(SUM(DATEDIFF(COALESCE(adm.discharge_date, CURDATE()), adm.admission_date)), 0) AS total_days_occupied,
    COALESCE(SUM(DATEDIFF(COALESCE(adm.discharge_date, CURDATE()), adm.admission_date)) * r.charges_per_day, 0) AS total_revenue_generated
FROM ROOM r
LEFT JOIN ADMISSION adm ON r.room_id = adm.room_id
GROUP BY r.room_id, r.room_number, r.room_type, r.floor_number, r.status, r.charges_per_day
ORDER BY total_revenue_generated DESC;

-- REPORT 3: Doctor Workload and Performance Report
SELECT 
    d.doctor_id,
    d.doctor_name,
    d.specialization,
    dept.department_name,
    d.consultation_fee,
    COUNT(DISTINCT a.appointment_id) AS total_appointments,
    COUNT(DISTINCT CASE WHEN a.status = 'Completed' THEN a.appointment_id END) AS completed_appointments,
    COUNT(DISTINCT CASE WHEN a.status = 'Cancelled' THEN a.appointment_id END) AS cancelled_appointments,
    ROUND(COUNT(DISTINCT CASE WHEN a.status = 'Cancelled' THEN a.appointment_id END) * 100.0 / 
          NULLIF(COUNT(DISTINCT a.appointment_id), 0), 2) AS cancellation_rate_percentage,
    COUNT(DISTINCT adm.admission_id) AS total_admissions,
    COALESCE(SUM(CASE WHEN a.status = 'Completed' THEN d.consultation_fee ELSE 0 END), 0) AS consultation_revenue,
    COUNT(DISTINCT p.patient_id) AS unique_patients_treated
FROM DOCTOR d
INNER JOIN DEPARTMENT dept ON d.department_id = dept.department_id
LEFT JOIN APPOINTMENT a ON d.doctor_id = a.doctor_id
LEFT JOIN ADMISSION adm ON d.doctor_id = adm.doctor_id
LEFT JOIN PATIENT p ON (a.patient_id = p.patient_id OR adm.patient_id = p.patient_id)
GROUP BY d.doctor_id, d.doctor_name, d.specialization, dept.department_name, d.consultation_fee
ORDER BY consultation_revenue DESC;

-- REPORT 4: Patient Financial Summary
SELECT 
    p.patient_id,
    p.patient_name,
    p.phone,
    p.email,
    COUNT(DISTINCT b.bill_id) AS total_bills,
    COALESCE(SUM(b.total_amount), 0) AS total_billed,
    COALESCE(SUM(CASE WHEN b.payment_status = 'Paid' THEN b.total_amount ELSE 0 END), 0) AS total_paid,
    COALESCE(SUM(CASE WHEN b.payment_status = 'Pending' THEN b.total_amount ELSE 0 END), 0) AS total_pending,
    COALESCE(SUM(CASE WHEN b.payment_status = 'Partial' THEN b.total_amount ELSE 0 END), 0) AS total_partial
FROM PATIENT p
LEFT JOIN BILL b ON p.patient_id = b.patient_id
GROUP BY p.patient_id, p.patient_name, p.phone, p.email
HAVING COUNT(DISTINCT b.bill_id) > 0
ORDER BY total_billed DESC;

-- REPORT 5: Monthly Appointment Statistics
SELECT 
    DATE_FORMAT(appointment_date, '%Y-%m') AS month,
    COUNT(*) AS total_appointments,
    COUNT(CASE WHEN status = 'Scheduled' THEN 1 END) AS scheduled,
    COUNT(CASE WHEN status = 'Completed' THEN 1 END) AS completed,
    COUNT(CASE WHEN status = 'Cancelled' THEN 1 END) AS cancelled,
    COUNT(CASE WHEN status = 'No-Show' THEN 1 END) AS no_shows,
    COUNT(DISTINCT patient_id) AS unique_patients,
    COUNT(DISTINCT doctor_id) AS unique_doctors
FROM APPOINTMENT
GROUP BY DATE_FORMAT(appointment_date, '%Y-%m')
ORDER BY month DESC;

-- ============================================================================
-- SECTION 7: DISPLAY RESULTS
-- ============================================================================

-- Show all tables
SHOW TABLES;

-- Show table counts
SELECT 'DEPARTMENT' AS table_name, COUNT(*) AS record_count FROM DEPARTMENT
UNION ALL
SELECT 'DOCTOR', COUNT(*) FROM DOCTOR
UNION ALL
SELECT 'PATIENT', COUNT(*) FROM PATIENT
UNION ALL
SELECT 'ROOM', COUNT(*) FROM ROOM
UNION ALL
SELECT 'APPOINTMENT', COUNT(*) FROM APPOINTMENT
UNION ALL
SELECT 'ADMISSION', COUNT(*) FROM ADMISSION
UNION ALL
SELECT 'BILL', COUNT(*) FROM BILL;

-- Show views created
SELECT 'Patient Summary View' AS view_name, COUNT(*) AS record_count FROM vw_patient_summary
UNION ALL
SELECT 'Doctor Performance View', COUNT(*) FROM vw_doctor_performance;

-- ============================================================================
-- SUCCESS MESSAGE
-- ============================================================================

SELECT '========================================' AS Message
UNION ALL
SELECT 'DATABASE CREATION COMPLETED SUCCESSFULLY!'
UNION ALL
SELECT '========================================'
UNION ALL
SELECT 'Database: hospital_management_db'
UNION ALL
SELECT 'Tables Created: 7'
UNION ALL
SELECT 'Sample Records: 5+ per table'
UNION ALL
SELECT 'Views Created: 2'
UNION ALL
SELECT 'JOIN Queries: 3'
UNION ALL
SELECT 'Nested Queries: 2'
UNION ALL
SELECT 'Report Queries: 5'
UNION ALL
SELECT '========================================'
UNION ALL
SELECT 'Ready to use with Flask application!';

