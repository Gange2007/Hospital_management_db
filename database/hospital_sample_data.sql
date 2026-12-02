-- ============================================================================
-- HOSPITAL MANAGEMENT SYSTEM - SAMPLE DATA
-- ============================================================================

USE hospital_management_db;

-- ============================================================================
-- 1. INSERT DEPARTMENTS
-- ============================================================================

INSERT INTO DEPARTMENT (department_name, location, contact_number) VALUES
('Cardiology', 'Building A, Floor 3', '9876543210'),
('Neurology', 'Building A, Floor 4', '9876543211'),
('Orthopedics', 'Building B, Floor 2', '9876543212'),
('Pediatrics', 'Building C, Floor 1', '9876543213'),
('Emergency Medicine', 'Building A, Floor 1', '9876543214'),
('General Surgery', 'Building B, Floor 3', '9876543215'),
('Internal Medicine', 'Building A, Floor 2', '9876543216'),
('Radiology', 'Building C, Floor 2', '9876543217');

SELECT 'Departments inserted successfully!' AS Status;

-- ============================================================================
-- 2. INSERT DOCTORS
-- ============================================================================

INSERT INTO DOCTOR (doctor_name, email, phone, specialization, qualification, department_id, consultation_fee) VALUES
-- Cardiology Doctors
('Dr. Rajesh Kumar', 'rajesh.kumar@hospital.com', '9988776655', 'Cardiologist', 'MD, DM Cardiology', 1, 1000.00),
('Dr. Priya Sharma', 'priya.sharma@hospital.com', '9988776656', 'Cardiologist', 'MD, DM Cardiology', 1, 1200.00),

-- Neurology Doctors
('Dr. Amit Patel', 'amit.patel@hospital.com', '9988776657', 'Neurologist', 'MD, DM Neurology', 2, 1500.00),
('Dr. Sunita Reddy', 'sunita.reddy@hospital.com', '9988776658', 'Neurologist', 'MD, DM Neurology', 2, 1300.00),

-- Orthopedics Doctors
('Dr. Vikram Singh', 'vikram.singh@hospital.com', '9988776659', 'Orthopedic Surgeon', 'MS Orthopedics', 3, 800.00),
('Dr. Anjali Verma', 'anjali.verma@hospital.com', '9988776660', 'Orthopedic Surgeon', 'MS Orthopedics', 3, 900.00),

-- Pediatrics Doctors
('Dr. Rohan Gupta', 'rohan.gupta@hospital.com', '9988776661', 'Pediatrician', 'MD Pediatrics', 4, 600.00),
('Dr. Kavya Nair', 'kavya.nair@hospital.com', '9988776662', 'Pediatrician', 'MD Pediatrics', 4, 650.00),

-- Emergency Medicine
('Dr. Arjun Mehta', 'arjun.mehta@hospital.com', '9988776663', 'Emergency Physician', 'MD Emergency Medicine', 5, 500.00),
('Dr. Pooja Joshi', 'pooja.joshi@hospital.com', '9988776664', 'Emergency Physician', 'MD Emergency Medicine', 5, 500.00),

-- General Surgery
('Dr. Karan Desai', 'karan.desai@hospital.com', '9988776665', 'General Surgeon', 'MS General Surgery', 6, 1100.00),
('Dr. Riya Shah', 'riya.shah@hospital.com', '9988776666', 'General Surgeon', 'MS General Surgery', 6, 1000.00),

-- Internal Medicine
('Dr. Aditya Kapoor', 'aditya.kapoor@hospital.com', '9988776667', 'Internal Medicine', 'MD Medicine', 7, 700.00),
('Dr. Divya Iyer', 'divya.iyer@hospital.com', '9988776668', 'Internal Medicine', 'MD Medicine', 7, 750.00),

-- Radiology
('Dr. Nikhil Rao', 'nikhil.rao@hospital.com', '9988776669', 'Radiologist', 'MD Radiology', 8, 800.00);

SELECT 'Doctors inserted successfully!' AS Status;

-- ============================================================================
-- 3. INSERT PATIENTS
-- ============================================================================

INSERT INTO PATIENT (patient_name, email, phone, gender, date_of_birth, blood_group, address, emergency_contact) VALUES
('Rahul Kumar', 'rahul.kumar@email.com', '9876501001', 'Male', '1990-05-15', 'O+', '123 MG Road, Delhi', '9876501002'),
('Sneha Patel', 'sneha.patel@email.com', '9876501003', 'Female', '1985-08-22', 'A+', '456 Park Street, Mumbai', '9876501004'),
('Vikas Sharma', 'vikas.sharma@email.com', '9876501005', 'Male', '1978-12-10', 'B+', '789 Lake View, Bangalore', '9876501006'),
('Anita Reddy', 'anita.reddy@email.com', '9876501007', 'Female', '1995-03-18', 'AB+', '321 Hill Road, Hyderabad', '9876501008'),
('Manoj Singh', 'manoj.singh@email.com', '9876501009', 'Male', '1988-07-25', 'O-', '654 Garden Street, Chennai', '9876501010'),
('Priya Verma', 'priya.verma@email.com', '9876501011', 'Female', '1992-11-30', 'A-', '987 Beach Road, Goa', '9876501012'),
('Amit Gupta', 'amit.gupta@email.com', '9876501013', 'Male', '1980-04-05', 'B-', '147 Market Street, Pune', '9876501014'),
('Kavita Nair', 'kavita.nair@email.com', '9876501015', 'Female', '1987-09-12', 'AB-', '258 Temple Road, Kolkata', '9876501016'),
('Ravi Mehta', 'ravi.mehta@email.com', '9876501017', 'Male', '1993-01-20', 'O+', '369 Station Road, Jaipur', '9876501018'),
('Deepa Joshi', 'deepa.joshi@email.com', '9876501019', 'Female', '1991-06-08', 'A+', '741 College Road, Ahmedabad', '9876501020'),
('Suresh Desai', 'suresh.desai@email.com', '9876501021', 'Male', '1975-10-15', 'B+', '852 Main Street, Lucknow', '9876501022'),
('Meera Shah', 'meera.shah@email.com', '9876501023', 'Female', '1989-02-28', 'O-', '963 Park Lane, Chandigarh', '9876501024'),
('Arun Kapoor', 'arun.kapoor@email.com', '9876501025', 'Male', '1996-12-03', 'AB+', '159 River View, Indore', '9876501026'),
('Sita Iyer', 'sita.iyer@email.com', '9876501027', 'Female', '1984-08-17', 'A-', '357 Sea View, Kochi', '9876501028'),
('Raj Rao', 'raj.rao@email.com', '9876501029', 'Male', '1982-05-22', 'B-', '486 Hill View, Mysore', '9876501030');

SELECT 'Patients inserted successfully!' AS Status;

-- ============================================================================
-- 4. INSERT ROOMS
-- ============================================================================

INSERT INTO ROOM (room_number, room_type, floor_number, capacity, charges_per_day, status) VALUES
-- General Ward
('G101', 'General', 1, 4, 500.00, 'Available'),
('G102', 'General', 1, 4, 500.00, 'Occupied'),
('G103', 'General', 1, 4, 500.00, 'Available'),
('G104', 'General', 1, 4, 500.00, 'Available'),

-- Semi-Private Rooms
('SP201', 'Semi-Private', 2, 2, 1000.00, 'Available'),
('SP202', 'Semi-Private', 2, 2, 1000.00, 'Occupied'),
('SP203', 'Semi-Private', 2, 2, 1000.00, 'Available'),

-- Private Rooms
('P301', 'Private', 3, 1, 2000.00, 'Available'),
('P302', 'Private', 3, 1, 2000.00, 'Occupied'),
('P303', 'Private', 3, 1, 2000.00, 'Available'),
('P304', 'Private', 3, 1, 2000.00, 'Available'),

-- ICU
('ICU401', 'ICU', 4, 1, 5000.00, 'Occupied'),
('ICU402', 'ICU', 4, 1, 5000.00, 'Available'),
('ICU403', 'ICU', 4, 1, 5000.00, 'Available'),

-- Emergency
('ER101', 'Emergency', 1, 1, 3000.00, 'Available'),
('ER102', 'Emergency', 1, 1, 3000.00, 'Available');

SELECT 'Rooms inserted successfully!' AS Status;

-- ============================================================================
-- 5. INSERT APPOINTMENTS
-- ============================================================================

INSERT INTO APPOINTMENT (patient_id, doctor_id, appointment_date, appointment_time, status, reason, diagnosis, prescription) VALUES
-- Recent appointments
(1, 1, '2024-12-01', '10:00:00', 'Completed', 'Chest pain', 'Angina detected', 'Aspirin 75mg, Rest advised'),
(2, 3, '2024-12-01', '11:00:00', 'Completed', 'Severe headache', 'Migraine', 'Sumatriptan 50mg'),
(3, 5, '2024-12-01', '14:00:00', 'Completed', 'Knee pain', 'Osteoarthritis', 'Physiotherapy recommended'),
(4, 7, '2024-12-01', '15:00:00', 'Completed', 'Child fever', 'Viral infection', 'Paracetamol syrup'),
(5, 9, '2024-12-01', '16:00:00', 'Completed', 'Accident injury', 'Minor fracture', 'Cast applied'),

-- Today's appointments
(6, 2, CURDATE(), '09:00:00', 'Scheduled', 'Follow-up checkup', NULL, NULL),
(7, 4, CURDATE(), '10:00:00', 'Scheduled', 'Numbness in hands', NULL, NULL),
(8, 6, CURDATE(), '11:00:00', 'Scheduled', 'Back pain', NULL, NULL),
(9, 8, CURDATE(), '14:00:00', 'Scheduled', 'Child vaccination', NULL, NULL),
(10, 10, CURDATE(), '15:00:00', 'Scheduled', 'Stomach pain', NULL, NULL),

-- Future appointments
(11, 1, DATE_ADD(CURDATE(), INTERVAL 1 DAY), '10:00:00', 'Scheduled', 'Heart checkup', NULL, NULL),
(12, 3, DATE_ADD(CURDATE(), INTERVAL 1 DAY), '11:00:00', 'Scheduled', 'Headache consultation', NULL, NULL),
(13, 11, DATE_ADD(CURDATE(), INTERVAL 2 DAY), '09:00:00', 'Scheduled', 'Surgery consultation', NULL, NULL),
(14, 13, DATE_ADD(CURDATE(), INTERVAL 2 DAY), '10:00:00', 'Scheduled', 'General checkup', NULL, NULL),
(15, 15, DATE_ADD(CURDATE(), INTERVAL 3 DAY), '14:00:00', 'Scheduled', 'X-ray review', NULL, NULL);

SELECT 'Appointments inserted successfully!' AS Status;

-- ============================================================================
-- 6. INSERT ADMISSIONS
-- ============================================================================

INSERT INTO ADMISSION (patient_id, room_id, doctor_id, admission_date, discharge_date, admission_reason, treatment_summary, status) VALUES
-- Active admissions
(1, 2, 1, '2024-11-28', NULL, 'Heart surgery required', 'Post-operative care ongoing', 'Active'),
(3, 6, 5, '2024-11-29', NULL, 'Hip replacement surgery', 'Recovery in progress', 'Active'),
(5, 9, 11, '2024-11-30', NULL, 'Appendicitis surgery', 'Post-operative monitoring', 'Active'),
(8, 12, 3, '2024-11-27', NULL, 'Brain scan and observation', 'Under observation', 'Active'),

-- Discharged admissions
(2, 2, 3, '2024-11-20', '2024-11-25', 'Severe migraine treatment', 'Recovered fully, medication prescribed', 'Discharged'),
(4, 6, 7, '2024-11-15', '2024-11-18', 'Child pneumonia treatment', 'Recovered, follow-up advised', 'Discharged'),
(6, 9, 2, '2024-11-10', '2024-11-15', 'Cardiac observation', 'Stable condition, medication adjusted', 'Discharged'),
(7, 2, 5, '2024-11-05', '2024-11-12', 'Fracture treatment', 'Healed well, physiotherapy recommended', 'Discharged');

SELECT 'Admissions inserted successfully!' AS Status;

-- ============================================================================
-- 7. INSERT BILLS
-- ============================================================================

INSERT INTO BILL (patient_id, admission_id, bill_date, consultation_charges, room_charges, medicine_charges, lab_charges, other_charges, payment_status, payment_date) VALUES
-- Paid bills
(2, 5, '2024-11-25', 1500.00, 5000.00, 2000.00, 1500.00, 500.00, 'Paid', '2024-11-25'),
(4, 6, '2024-11-18', 600.00, 2000.00, 1000.00, 800.00, 200.00, 'Paid', '2024-11-18'),
(6, 7, '2024-11-15', 1200.00, 10000.00, 3000.00, 2000.00, 1000.00, 'Paid', '2024-11-16'),
(7, 8, '2024-11-12', 800.00, 3500.00, 1500.00, 1000.00, 500.00, 'Paid', '2024-11-13'),

-- Pending bills
(1, 1, '2024-11-28', 1000.00, 2000.00, 1500.00, 1000.00, 500.00, 'Pending', NULL),
(3, 2, '2024-11-29', 800.00, 2000.00, 1200.00, 800.00, 400.00, 'Pending', NULL),
(5, 3, '2024-11-30', 1100.00, 2000.00, 1800.00, 1200.00, 600.00, 'Pending', NULL),
(8, 4, '2024-11-27', 1500.00, 25000.00, 5000.00, 3000.00, 2000.00, 'Partial', '2024-11-29');

SELECT 'Bills inserted successfully!' AS Status;

-- ============================================================================
-- DATA INSERTION SUMMARY
-- ============================================================================

SELECT '
========================================
DATA INSERTION COMPLETE!
========================================' AS '';

SELECT 'DEPARTMENT' AS Table_Name, COUNT(*) AS Records_Inserted FROM DEPARTMENT
UNION ALL SELECT 'DOCTOR', COUNT(*) FROM DOCTOR
UNION ALL SELECT 'PATIENT', COUNT(*) FROM PATIENT
UNION ALL SELECT 'ROOM', COUNT(*) FROM ROOM
UNION ALL SELECT 'APPOINTMENT', COUNT(*) FROM APPOINTMENT
UNION ALL SELECT 'ADMISSION', COUNT(*) FROM ADMISSION
UNION ALL SELECT 'BILL', COUNT(*) FROM BILL;

SELECT 'Hospital database is now populated with sample data!' AS Status;
