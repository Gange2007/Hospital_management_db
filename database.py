"""
Database Connection and Query Functions
Hospital Management System - DBMS Mini Project
"""

import mysql.connector
from mysql.connector import Error, pooling
from config import Config
from datetime import datetime, date

# Create connection pool for better performance
connection_pool = None

def initialize_pool():
    """Initialize database connection pool"""
    global connection_pool
    try:
        # Test connection first with simple connection (not pool)
        test_config = Config.DB_CONFIG.copy()
        test_conn = mysql.connector.connect(**test_config)
        test_conn.close()
        
        # If test successful, create pool
        connection_pool = pooling.MySQLConnectionPool(
            pool_name="hospital_management_pool",
            pool_size=5,
            pool_reset_session=True,
            **Config.DB_CONFIG
        )
        print("=" * 60)
        print("✓ Database connection pool created successfully!")
        print(f"✓ Connected to: {Config.DB_CONFIG['database']} on {Config.DB_CONFIG['host']}")
        print("=" * 60)
        return True
    except Error as e:
        print("=" * 60)
        print("✗ DATABASE CONNECTION FAILED!")
        print("=" * 60)
        print(f"Error: {e}")
        print()
        print("Common issues:")
        print("1. MySQL service is not running")
        print("2. Wrong password in .env file")
        print("3. Database 'hospital_management_db' doesn't exist")
        print("4. MySQL user 'root' doesn't have access")
        print()
        print("Current configuration:")
        print(f"  Host: {Config.DB_CONFIG['host']}")
        print(f"  User: {Config.DB_CONFIG['user']}")
        print(f"  Database: {Config.DB_CONFIG['database']}")
        print(f"  Port: {Config.DB_CONFIG['port']}")
        print(f"  Password: {'*' * len(Config.DB_CONFIG.get('password', '')) if Config.DB_CONFIG.get('password') else '(empty)'}")
        print()
        print("Fix the issue and restart the application.")
        print("=" * 60)
        return False

def get_connection():
    """Get a connection from the pool"""
    try:
        if connection_pool is None:
            print("⚠ Connection pool not initialized. Attempting to initialize...")
            if not initialize_pool():
                print("✗ Failed to initialize connection pool")
                return None
        return connection_pool.get_connection()
    except Error as e:
        print(f"✗ Error getting connection from pool: {e}")
        return None

def execute_query(query, params=None, fetch=False, fetch_one=False):
    """Execute a database query with optional parameters"""
    connection = None
    cursor = None
    try:
        connection = get_connection()
        if connection is None:
            return None if fetch else False
            
        cursor = connection.cursor(dictionary=True)
        cursor.execute(query, params or ())
        
        if fetch:
            result = cursor.fetchone() if fetch_one else cursor.fetchall()
            return result
        else:
            connection.commit()
            return True
            
    except Error as e:
        print(f"Database error: {e}")
        if connection:
            connection.rollback()
        return None if fetch else False
        
    finally:
        if cursor:
            cursor.close()
        if connection:
            connection.close()

# ============================================================================
# DASHBOARD QUERIES
# ============================================================================

def get_dashboard_stats():
    """Get statistics for dashboard"""
    stats = {
        'total_patients': 0,
        'total_doctors': 0,
        'total_departments': 0,
        'total_appointments': 0,
        'active_admissions': 0,
        'available_rooms': 0,
        'total_revenue': 0
    }
    
    try:
        # Get counts
        queries = {
            'total_patients': "SELECT COUNT(*) as count FROM PATIENT",
            'total_doctors': "SELECT COUNT(*) as count FROM DOCTOR",
            'total_departments': "SELECT COUNT(*) as count FROM DEPARTMENT",
            'total_appointments': "SELECT COUNT(*) as count FROM APPOINTMENT WHERE status = 'Scheduled'",
            'active_admissions': "SELECT COUNT(*) as count FROM ADMISSION WHERE status = 'Active'",
            'available_rooms': "SELECT COUNT(*) as count FROM ROOM WHERE status = 'Available'"
        }
        
        for key, query in queries.items():
            result = execute_query(query, fetch=True, fetch_one=True)
            if result and 'count' in result:
                stats[key] = result['count']
        
        # Get total revenue
        revenue_query = "SELECT SUM(total_amount) as revenue FROM BILL WHERE payment_status = 'Paid'"
        result = execute_query(revenue_query, fetch=True, fetch_one=True)
        if result and result.get('revenue'):
            stats['total_revenue'] = float(result['revenue'])
    except Exception as e:
        print(f"Error getting dashboard stats: {e}")
    
    return stats

# ============================================================================
# DEPARTMENT QUERIES
# ============================================================================

def get_all_departments():
    """Get all departments"""
    query = "SELECT * FROM DEPARTMENT ORDER BY department_name"
    return execute_query(query, fetch=True) or []

def get_department_by_id(department_id):
    """Get department by ID"""
    query = "SELECT * FROM DEPARTMENT WHERE department_id = %s"
    return execute_query(query, (department_id,), fetch=True, fetch_one=True)

def add_department(department_name, location, contact_number):
    """Add a new department"""
    query = "INSERT INTO DEPARTMENT (department_name, location, contact_number) VALUES (%s, %s, %s)"
    return execute_query(query, (department_name, location, contact_number))

def update_department(department_id, department_name, location, contact_number):
    """Update department"""
    query = "UPDATE DEPARTMENT SET department_name = %s, location = %s, contact_number = %s WHERE department_id = %s"
    return execute_query(query, (department_name, location, contact_number, department_id))

def delete_department(department_id):
    """Delete department"""
    query = "DELETE FROM DEPARTMENT WHERE department_id = %s"
    return execute_query(query, (department_id,))

# ============================================================================
# DOCTOR QUERIES
# ============================================================================

def get_all_doctors():
    """Get all doctors with department names"""
    query = """
        SELECT 
            d.*,
            dept.department_name
        FROM DOCTOR d
        LEFT JOIN DEPARTMENT dept ON d.department_id = dept.department_id
        ORDER BY d.doctor_name
    """
    return execute_query(query, fetch=True) or []

def get_doctor_by_id(doctor_id):
    """Get doctor by ID"""
    query = """
        SELECT 
            d.*,
            dept.department_name
        FROM DOCTOR d
        LEFT JOIN DEPARTMENT dept ON d.department_id = dept.department_id
        WHERE d.doctor_id = %s
    """
    return execute_query(query, (doctor_id,), fetch=True, fetch_one=True)

def add_doctor(doctor_name, email, phone, specialization, qualification, department_id, consultation_fee):
    """Add a new doctor"""
    query = """
        INSERT INTO DOCTOR 
        (doctor_name, email, phone, specialization, qualification, department_id, consultation_fee)
        VALUES (%s, %s, %s, %s, %s, %s, %s)
    """
    params = (doctor_name, email, phone, specialization, qualification, department_id, consultation_fee)
    return execute_query(query, params)

def update_doctor(doctor_id, doctor_name, email, phone, specialization, qualification, department_id, consultation_fee):
    """Update doctor information"""
    query = """
        UPDATE DOCTOR 
        SET doctor_name = %s, email = %s, phone = %s, specialization = %s,
            qualification = %s, department_id = %s, consultation_fee = %s
        WHERE doctor_id = %s
    """
    params = (doctor_name, email, phone, specialization, qualification, department_id, consultation_fee, doctor_id)
    return execute_query(query, params)

def delete_doctor(doctor_id):
    """Delete doctor"""
    query = "DELETE FROM DOCTOR WHERE doctor_id = %s"
    return execute_query(query, (doctor_id,))

def search_doctors(search_term):
    """Search doctors by name or specialization"""
    query = """
        SELECT 
            d.*,
            dept.department_name
        FROM DOCTOR d
        LEFT JOIN DEPARTMENT dept ON d.department_id = dept.department_id
        WHERE d.doctor_name LIKE %s OR d.specialization LIKE %s
        ORDER BY d.doctor_name
    """
    search_pattern = f"%{search_term}%"
    return execute_query(query, (search_pattern, search_pattern), fetch=True) or []

# ============================================================================
# PATIENT QUERIES
# ============================================================================

def get_all_patients():
    """Get all patients"""
    query = "SELECT * FROM PATIENT ORDER BY patient_name"
    return execute_query(query, fetch=True) or []

def get_patient_by_id(patient_id):
    """Get patient by ID"""
    query = "SELECT * FROM PATIENT WHERE patient_id = %s"
    return execute_query(query, (patient_id,), fetch=True, fetch_one=True)

def add_patient(patient_name, email, phone, gender, date_of_birth, blood_group, address, emergency_contact):
    """Add a new patient"""
    query = """
        INSERT INTO PATIENT 
        (patient_name, email, phone, gender, date_of_birth, blood_group, address, emergency_contact)
        VALUES (%s, %s, %s, %s, %s, %s, %s, %s)
    """
    params = (patient_name, email, phone, gender, date_of_birth, blood_group, address, emergency_contact)
    return execute_query(query, params)

def update_patient(patient_id, patient_name, email, phone, gender, date_of_birth, blood_group, address, emergency_contact):
    """Update patient information"""
    query = """
        UPDATE PATIENT 
        SET patient_name = %s, email = %s, phone = %s, gender = %s,
            date_of_birth = %s, blood_group = %s, address = %s, emergency_contact = %s
        WHERE patient_id = %s
    """
    params = (patient_name, email, phone, gender, date_of_birth, blood_group, address, emergency_contact, patient_id)
    return execute_query(query, params)

def delete_patient(patient_id):
    """Delete patient"""
    query = "DELETE FROM PATIENT WHERE patient_id = %s"
    return execute_query(query, (patient_id,))

def search_patients(search_term):
    """Search patients by name or phone"""
    query = """
        SELECT * FROM PATIENT 
        WHERE patient_name LIKE %s OR phone LIKE %s
        ORDER BY patient_name
    """
    search_pattern = f"%{search_term}%"
    return execute_query(query, (search_pattern, search_pattern), fetch=True) or []

# ============================================================================
# ROOM QUERIES
# ============================================================================

def get_all_rooms():
    """Get all rooms"""
    query = "SELECT * FROM ROOM ORDER BY room_number"
    return execute_query(query, fetch=True) or []

def get_room_by_id(room_id):
    """Get room by ID"""
    query = "SELECT * FROM ROOM WHERE room_id = %s"
    return execute_query(query, (room_id,), fetch=True, fetch_one=True)

def get_available_rooms():
    """Get available rooms"""
    query = "SELECT * FROM ROOM WHERE status = 'Available' ORDER BY room_number"
    return execute_query(query, fetch=True) or []

def add_room(room_number, room_type, floor_number, capacity, charges_per_day, status):
    """Add a new room"""
    query = """
        INSERT INTO ROOM 
        (room_number, room_type, floor_number, capacity, charges_per_day, status)
        VALUES (%s, %s, %s, %s, %s, %s)
    """
    params = (room_number, room_type, floor_number, capacity, charges_per_day, status)
    return execute_query(query, params)

def update_room(room_id, room_number, room_type, floor_number, capacity, charges_per_day, status):
    """Update room information"""
    query = """
        UPDATE ROOM 
        SET room_number = %s, room_type = %s, floor_number = %s, 
            capacity = %s, charges_per_day = %s, status = %s
        WHERE room_id = %s
    """
    params = (room_number, room_type, floor_number, capacity, charges_per_day, status, room_id)
    return execute_query(query, params)

def delete_room(room_id):
    """Delete room"""
    query = "DELETE FROM ROOM WHERE room_id = %s"
    return execute_query(query, (room_id,))

# ============================================================================
# APPOINTMENT QUERIES
# ============================================================================

def get_all_appointments():
    """Get all appointments with patient and doctor details"""
    query = """
        SELECT 
            a.*,
            p.patient_name,
            p.phone as patient_phone,
            d.doctor_name,
            d.specialization,
            dept.department_name
        FROM APPOINTMENT a
        INNER JOIN PATIENT p ON a.patient_id = p.patient_id
        INNER JOIN DOCTOR d ON a.doctor_id = d.doctor_id
        LEFT JOIN DEPARTMENT dept ON d.department_id = dept.department_id
        ORDER BY a.appointment_date DESC, a.appointment_time DESC
        LIMIT 100
    """
    return execute_query(query, fetch=True) or []

def get_appointment_by_id(appointment_id):
    """Get appointment by ID"""
    query = """
        SELECT 
            a.*,
            p.patient_name,
            d.doctor_name
        FROM APPOINTMENT a
        INNER JOIN PATIENT p ON a.patient_id = p.patient_id
        INNER JOIN DOCTOR d ON a.doctor_id = d.doctor_id
        WHERE a.appointment_id = %s
    """
    return execute_query(query, (appointment_id,), fetch=True, fetch_one=True)

def add_appointment(patient_id, doctor_id, appointment_date, appointment_time, reason):
    """Add a new appointment"""
    query = """
        INSERT INTO APPOINTMENT 
        (patient_id, doctor_id, appointment_date, appointment_time, reason, status)
        VALUES (%s, %s, %s, %s, %s, 'Scheduled')
    """
    params = (patient_id, doctor_id, appointment_date, appointment_time, reason)
    return execute_query(query, params)

def update_appointment(appointment_id, status, diagnosis, prescription):
    """Update appointment"""
    query = """
        UPDATE APPOINTMENT 
        SET status = %s, diagnosis = %s, prescription = %s
        WHERE appointment_id = %s
    """
    params = (status, diagnosis, prescription, appointment_id)
    return execute_query(query, params)

def delete_appointment(appointment_id):
    """Delete appointment"""
    query = "DELETE FROM APPOINTMENT WHERE appointment_id = %s"
    return execute_query(query, (appointment_id,))

# ============================================================================
# ADMISSION QUERIES
# ============================================================================

def get_all_admissions():
    """Get all admissions with patient, room and doctor details"""
    query = """
        SELECT 
            a.*,
            p.patient_name,
            p.phone as patient_phone,
            r.room_number,
            r.room_type,
            d.doctor_name
        FROM ADMISSION a
        INNER JOIN PATIENT p ON a.patient_id = p.patient_id
        INNER JOIN ROOM r ON a.room_id = r.room_id
        INNER JOIN DOCTOR d ON a.doctor_id = d.doctor_id
        ORDER BY a.admission_date DESC
    """
    return execute_query(query, fetch=True) or []

def get_admission_by_id(admission_id):
    """Get admission by ID"""
    query = """
        SELECT 
            a.*,
            p.patient_name,
            r.room_number,
            d.doctor_name
        FROM ADMISSION a
        INNER JOIN PATIENT p ON a.patient_id = p.patient_id
        INNER JOIN ROOM r ON a.room_id = r.room_id
        INNER JOIN DOCTOR d ON a.doctor_id = d.doctor_id
        WHERE a.admission_id = %s
    """
    return execute_query(query, (admission_id,), fetch=True, fetch_one=True)

def add_admission(patient_id, room_id, doctor_id, admission_date, admission_reason):
    """Add a new admission"""
    # First, update room status to Occupied
    update_room_query = "UPDATE ROOM SET status = 'Occupied' WHERE room_id = %s"
    execute_query(update_room_query, (room_id,))
    
    query = """
        INSERT INTO ADMISSION 
        (patient_id, room_id, doctor_id, admission_date, admission_reason, status)
        VALUES (%s, %s, %s, %s, %s, 'Active')
    """
    params = (patient_id, room_id, doctor_id, admission_date, admission_reason)
    return execute_query(query, params)

def discharge_patient(admission_id, discharge_date, treatment_summary):
    """Discharge a patient"""
    # Get room_id first
    get_room_query = "SELECT room_id FROM ADMISSION WHERE admission_id = %s"
    result = execute_query(get_room_query, (admission_id,), fetch=True, fetch_one=True)
    
    if result:
        # Update admission
        update_admission_query = """
            UPDATE ADMISSION 
            SET discharge_date = %s, treatment_summary = %s, status = 'Discharged'
            WHERE admission_id = %s
        """
        execute_query(update_admission_query, (discharge_date, treatment_summary, admission_id))
        
        # Update room status to Available
        update_room_query = "UPDATE ROOM SET status = 'Available' WHERE room_id = %s"
        execute_query(update_room_query, (result['room_id'],))
        
        return True
    return False

def delete_admission(admission_id):
    """Delete admission"""
    query = "DELETE FROM ADMISSION WHERE admission_id = %s"
    return execute_query(query, (admission_id,))

# ============================================================================
# BILL QUERIES
# ============================================================================

def get_all_bills():
    """Get all bills with patient details"""
    query = """
        SELECT 
            b.*,
            p.patient_name,
            p.phone as patient_phone
        FROM BILL b
        INNER JOIN PATIENT p ON b.patient_id = p.patient_id
        ORDER BY b.bill_date DESC
    """
    return execute_query(query, fetch=True) or []

def get_bill_by_id(bill_id):
    """Get bill by ID"""
    query = """
        SELECT 
            b.*,
            p.patient_name,
            p.phone as patient_phone
        FROM BILL b
        INNER JOIN PATIENT p ON b.patient_id = p.patient_id
        WHERE b.bill_id = %s
    """
    return execute_query(query, (bill_id,), fetch=True, fetch_one=True)

def add_bill(patient_id, admission_id, bill_date, consultation_charges, room_charges, medicine_charges, lab_charges, other_charges):
    """Add a new bill"""
    query = """
        INSERT INTO BILL 
        (patient_id, admission_id, bill_date, consultation_charges, room_charges, 
         medicine_charges, lab_charges, other_charges, payment_status)
        VALUES (%s, %s, %s, %s, %s, %s, %s, %s, 'Pending')
    """
    params = (patient_id, admission_id, bill_date, consultation_charges, room_charges, 
              medicine_charges, lab_charges, other_charges)
    return execute_query(query, params)

def update_bill_payment(bill_id, payment_status, payment_date):
    """Update bill payment status"""
    query = """
        UPDATE BILL 
        SET payment_status = %s, payment_date = %s
        WHERE bill_id = %s
    """
    params = (payment_status, payment_date, bill_id)
    return execute_query(query, params)

def delete_bill(bill_id):
    """Delete bill"""
    query = "DELETE FROM BILL WHERE bill_id = %s"
    return execute_query(query, (bill_id,))

# ============================================================================
# REPORT QUERIES
# ============================================================================

def get_department_wise_doctors():
    """Get doctor count by department"""
    query = """
        SELECT 
            dept.department_name,
            COUNT(d.doctor_id) AS total_doctors,
            ROUND(AVG(d.consultation_fee), 2) AS avg_consultation_fee
        FROM DEPARTMENT dept
        LEFT JOIN DOCTOR d ON dept.department_id = d.department_id
        GROUP BY dept.department_id, dept.department_name
        ORDER BY total_doctors DESC
    """
    return execute_query(query, fetch=True) or []

def get_appointment_statistics():
    """Get appointment statistics by status"""
    query = """
        SELECT 
            status,
            COUNT(*) AS total_appointments,
            DATE(appointment_date) AS appointment_date
        FROM APPOINTMENT
        GROUP BY status, DATE(appointment_date)
        ORDER BY appointment_date DESC
        LIMIT 50
    """
    return execute_query(query, fetch=True) or []

def get_room_occupancy_report():
    """Get room occupancy report"""
    query = """
        SELECT 
            room_type,
            COUNT(*) AS total_rooms,
            SUM(CASE WHEN status = 'Available' THEN 1 ELSE 0 END) AS available,
            SUM(CASE WHEN status = 'Occupied' THEN 1 ELSE 0 END) AS occupied,
            SUM(CASE WHEN status = 'Under Maintenance' THEN 1 ELSE 0 END) AS maintenance,
            ROUND((SUM(CASE WHEN status = 'Occupied' THEN 1 ELSE 0 END) * 100.0) / COUNT(*), 2) AS occupancy_rate
        FROM ROOM
        GROUP BY room_type
        ORDER BY total_rooms DESC
    """
    return execute_query(query, fetch=True) or []

def get_revenue_report():
    """Get revenue report by payment status"""
    query = """
        SELECT 
            payment_status,
            COUNT(*) AS total_bills,
            SUM(total_amount) AS total_revenue,
            ROUND(AVG(total_amount), 2) AS avg_bill_amount
        FROM BILL
        GROUP BY payment_status
        ORDER BY total_revenue DESC
    """
    return execute_query(query, fetch=True) or []

def get_patient_visit_history(patient_id):
    """Get patient's complete visit history"""
    query = """
        SELECT 
            a.appointment_date,
            a.appointment_time,
            d.doctor_name,
            d.specialization,
            a.reason,
            a.diagnosis,
            a.status
        FROM APPOINTMENT a
        INNER JOIN DOCTOR d ON a.doctor_id = d.doctor_id
        WHERE a.patient_id = %s
        ORDER BY a.appointment_date DESC, a.appointment_time DESC
    """
    return execute_query(query, (patient_id,), fetch=True) or []

def get_doctor_schedule(doctor_id, date):
    """Get doctor's schedule for a specific date"""
    query = """
        SELECT 
            a.*,
            p.patient_name,
            p.phone as patient_phone
        FROM APPOINTMENT a
        INNER JOIN PATIENT p ON a.patient_id = p.patient_id
        WHERE a.doctor_id = %s AND a.appointment_date = %s
        ORDER BY a.appointment_time
    """
    return execute_query(query, (doctor_id, date), fetch=True) or []

def get_pending_bills_report():
    """Get report of pending bills"""
    query = """
        SELECT 
            b.bill_id,
            p.patient_name,
            p.phone as patient_phone,
            b.bill_date,
            b.total_amount,
            b.payment_status,
            DATEDIFF(CURDATE(), b.bill_date) AS days_pending
        FROM BILL b
        INNER JOIN PATIENT p ON b.patient_id = p.patient_id
        WHERE b.payment_status IN ('Pending', 'Partial')
        ORDER BY b.bill_date
    """
    return execute_query(query, fetch=True) or []
