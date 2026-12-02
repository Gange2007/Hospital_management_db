-- ============================================================================
-- HOSPITAL MANAGEMENT SYSTEM - DATABASE CREATION SCRIPT
-- DBMS Mini Project - 5th Semester B.Tech Computer Science
-- Database: MySQL 8.0
-- ============================================================================

-- Drop database if exists (for clean installation)
DROP DATABASE IF EXISTS hospital_management_db;

-- Create database
CREATE DATABASE hospital_management_db;

-- Use the database
USE hospital_management_db;

-- ============================================================================
-- TABLE 1: DEPARTMENT
-- Description: Medical departments in the hospital
-- ============================================================================

CREATE TABLE DEPARTMENT (
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    location VARCHAR(100),
    contact_number VARCHAR(15),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- ============================================================================
-- TABLE 2: DOCTOR
-- Description: Doctors working in the hospital
-- ============================================================================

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

-- ============================================================================
-- TABLE 3: PATIENT
-- Description: Patients registered in the hospital
-- ============================================================================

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

-- ============================================================================
-- TABLE 4: ROOM
-- Description: Hospital rooms for patient admission
-- ============================================================================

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

-- ============================================================================
-- TABLE 5: APPOINTMENT
-- Description: Patient appointments with doctors
-- ============================================================================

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

-- ============================================================================
-- TABLE 6: ADMISSION
-- Description: Patient admissions to hospital rooms
-- ============================================================================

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

-- ============================================================================
-- TABLE 7: BILL
-- Description: Billing information for patients
-- ============================================================================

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
-- INDEXES FOR PERFORMANCE OPTIMIZATION
-- ============================================================================

-- Index on DOCTOR table
CREATE INDEX idx_doctor_department ON DOCTOR(department_id);
CREATE INDEX idx_doctor_specialization ON DOCTOR(specialization);

-- Index on PATIENT table
CREATE INDEX idx_patient_phone ON PATIENT(phone);
CREATE INDEX idx_patient_blood_group ON PATIENT(blood_group);

-- Index on APPOINTMENT table
CREATE INDEX idx_appointment_patient ON APPOINTMENT(patient_id);
CREATE INDEX idx_appointment_doctor ON APPOINTMENT(doctor_id);
CREATE INDEX idx_appointment_date ON APPOINTMENT(appointment_date);
CREATE INDEX idx_appointment_status ON APPOINTMENT(status);

-- Index on ADMISSION table
CREATE INDEX idx_admission_patient ON ADMISSION(patient_id);
CREATE INDEX idx_admission_room ON ADMISSION(room_id);
CREATE INDEX idx_admission_doctor ON ADMISSION(doctor_id);
CREATE INDEX idx_admission_status ON ADMISSION(status);

-- Index on BILL table
CREATE INDEX idx_bill_patient ON BILL(patient_id);
CREATE INDEX idx_bill_payment_status ON BILL(payment_status);

-- Index on ROOM table
CREATE INDEX idx_room_status ON ROOM(status);
CREATE INDEX idx_room_type ON ROOM(room_type);

-- ============================================================================
-- DISPLAY TABLE STRUCTURES
-- ============================================================================

SHOW TABLES;

-- ============================================================================
-- DATABASE CREATION COMPLETED SUCCESSFULLY
-- ============================================================================

SELECT 'Database hospital_management_db created successfully!' AS Status;
SELECT 'All 7 tables created with constraints and indexes!' AS Status;
SELECT 'Ready for sample data insertion!' AS Status;
