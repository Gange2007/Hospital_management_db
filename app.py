"""
Main Flask Application
Hospital Management System - DBMS Mini Project
"""

from flask import Flask, render_template, request, redirect, url_for, flash
from config import Config
import database as db
from datetime import datetime, date

# Initialize Flask app
app = Flask(__name__)
app.config.from_object(Config)

# Initialize database connection pool on startup
print("Initializing database connection pool...")
if db.initialize_pool():
    print("✓ Database connection pool initialized successfully")
else:
    print("✗ Warning: Failed to initialize database connection pool")

# ============================================================================
# HOME AND DASHBOARD ROUTES
# ============================================================================

@app.route('/')
def index():
    """Dashboard homepage"""
    try:
        stats = db.get_dashboard_stats()
        if stats is None:
            flash('Database connection error. Please check your MySQL connection.', 'danger')
            stats = {
                'total_patients': 0,
                'total_doctors': 0,
                'total_departments': 0,
                'total_appointments': 0,
                'active_admissions': 0,
                'available_rooms': 0,
                'total_revenue': 0
            }
        return render_template('index.html', stats=stats)
    except Exception as e:
        flash(f'Error loading dashboard: {str(e)}', 'danger')
        return render_template('index.html', stats={
            'total_patients': 0,
            'total_doctors': 0,
            'total_departments': 0,
            'total_appointments': 0,
            'active_admissions': 0,
            'available_rooms': 0,
            'total_revenue': 0
        })

# ============================================================================
# DEPARTMENT ROUTES
# ============================================================================

@app.route('/departments')
def departments():
    """View all departments"""
    departments_list = db.get_all_departments()
    return render_template('departments.html', departments=departments_list)

@app.route('/departments/add', methods=['POST'])
def add_department():
    """Add a new department"""
    department_name = request.form.get('department_name')
    location = request.form.get('location')
    contact_number = request.form.get('contact_number')
    
    if not department_name:
        flash('Department name is required!', 'danger')
        return redirect(url_for('departments'))
    
    if db.add_department(department_name, location, contact_number):
        flash(f'Department "{department_name}" added successfully!', 'success')
    else:
        flash('Error adding department. It may already exist.', 'danger')
    
    return redirect(url_for('departments'))

@app.route('/departments/delete/<int:department_id>')
def delete_department(department_id):
    """Delete a department"""
    if db.delete_department(department_id):
        flash('Department deleted successfully!', 'success')
    else:
        flash('Error deleting department. It may have doctors assigned.', 'danger')
    
    return redirect(url_for('departments'))

# ============================================================================
# DOCTOR ROUTES
# ============================================================================

@app.route('/doctors')
def doctors():
    """View all doctors"""
    search_term = request.args.get('search', '')
    
    if search_term:
        doctors_list = db.search_doctors(search_term)
    else:
        doctors_list = db.get_all_doctors()
    
    departments_list = db.get_all_departments()
    return render_template('doctors.html', doctors=doctors_list, 
                         departments=departments_list, search_term=search_term)

@app.route('/doctors/add', methods=['POST'])
def add_doctor():
    """Add a new doctor"""
    doctor_name = request.form.get('doctor_name')
    email = request.form.get('email')
    phone = request.form.get('phone')
    specialization = request.form.get('specialization')
    qualification = request.form.get('qualification')
    department_id = request.form.get('department_id')
    consultation_fee = request.form.get('consultation_fee')
    
    if not all([doctor_name, email, specialization, department_id, consultation_fee]):
        flash('All required fields must be filled!', 'danger')
        return redirect(url_for('doctors'))
    
    if db.add_doctor(doctor_name, email, phone, specialization, qualification, department_id, consultation_fee):
        flash(f'Doctor "{doctor_name}" added successfully!', 'success')
    else:
        flash('Error adding doctor. Email or phone may already exist.', 'danger')
    
    return redirect(url_for('doctors'))

@app.route('/doctors/delete/<int:doctor_id>')
def delete_doctor(doctor_id):
    """Delete a doctor"""
    if db.delete_doctor(doctor_id):
        flash('Doctor deleted successfully!', 'success')
    else:
        flash('Error deleting doctor.', 'danger')
    
    return redirect(url_for('doctors'))

# ============================================================================
# PATIENT ROUTES
# ============================================================================

@app.route('/patients')
def patients():
    """View all patients"""
    search_term = request.args.get('search', '')
    
    if search_term:
        patients_list = db.search_patients(search_term)
    else:
        patients_list = db.get_all_patients()
    
    return render_template('patients.html', patients=patients_list, search_term=search_term)

@app.route('/patients/add', methods=['POST'])
def add_patient():
    """Add a new patient"""
    patient_name = request.form.get('patient_name')
    email = request.form.get('email')
    phone = request.form.get('phone')
    gender = request.form.get('gender')
    date_of_birth = request.form.get('date_of_birth')
    blood_group = request.form.get('blood_group')
    address = request.form.get('address')
    emergency_contact = request.form.get('emergency_contact')
    
    if not all([patient_name, phone, gender, date_of_birth]):
        flash('All required fields must be filled!', 'danger')
        return redirect(url_for('patients'))
    
    if db.add_patient(patient_name, email, phone, gender, date_of_birth, blood_group, address, emergency_contact):
        flash(f'Patient "{patient_name}" registered successfully!', 'success')
    else:
        flash('Error registering patient. Phone or email may already exist.', 'danger')
    
    return redirect(url_for('patients'))

@app.route('/patients/delete/<int:patient_id>')
def delete_patient(patient_id):
    """Delete a patient"""
    if db.delete_patient(patient_id):
        flash('Patient deleted successfully!', 'success')
    else:
        flash('Error deleting patient.', 'danger')
    
    return redirect(url_for('patients'))

@app.route('/patients/view/<int:patient_id>')
def view_patient(patient_id):
    """View detailed patient information"""
    patient = db.get_patient_by_id(patient_id)
    visit_history = db.get_patient_visit_history(patient_id)
    return render_template('view_patient.html', patient=patient, visits=visit_history)

# ============================================================================
# ROOM ROUTES
# ============================================================================

@app.route('/rooms')
def rooms():
    """View all rooms"""
    rooms_list = db.get_all_rooms()
    return render_template('rooms.html', rooms=rooms_list)

@app.route('/rooms/add', methods=['POST'])
def add_room():
    """Add a new room"""
    room_number = request.form.get('room_number')
    room_type = request.form.get('room_type')
    floor_number = request.form.get('floor_number')
    capacity = request.form.get('capacity')
    charges_per_day = request.form.get('charges_per_day')
    status = request.form.get('status', 'Available')
    
    if not all([room_number, room_type, floor_number, capacity, charges_per_day]):
        flash('All fields are required!', 'danger')
        return redirect(url_for('rooms'))
    
    if db.add_room(room_number, room_type, floor_number, capacity, charges_per_day, status):
        flash(f'Room "{room_number}" added successfully!', 'success')
    else:
        flash('Error adding room. Room number may already exist.', 'danger')
    
    return redirect(url_for('rooms'))

@app.route('/rooms/delete/<int:room_id>')
def delete_room(room_id):
    """Delete a room"""
    if db.delete_room(room_id):
        flash('Room deleted successfully!', 'success')
    else:
        flash('Error deleting room.', 'danger')
    
    return redirect(url_for('rooms'))

# ============================================================================
# APPOINTMENT ROUTES
# ============================================================================

@app.route('/appointments')
def appointments():
    """View all appointments"""
    appointments_list = db.get_all_appointments()
    patients_list = db.get_all_patients()
    doctors_list = db.get_all_doctors()
    return render_template('appointments.html', appointments=appointments_list,
                         patients=patients_list, doctors=doctors_list)

@app.route('/appointments/add', methods=['POST'])
def add_appointment():
    """Add a new appointment"""
    patient_id = request.form.get('patient_id')
    doctor_id = request.form.get('doctor_id')
    appointment_date = request.form.get('appointment_date')
    appointment_time = request.form.get('appointment_time')
    reason = request.form.get('reason')
    
    if not all([patient_id, doctor_id, appointment_date, appointment_time]):
        flash('Patient, Doctor, Date and Time are required!', 'danger')
        return redirect(url_for('appointments'))
    
    if db.add_appointment(patient_id, doctor_id, appointment_date, appointment_time, reason):
        flash('Appointment booked successfully!', 'success')
    else:
        flash('Error booking appointment. Time slot may be already taken.', 'danger')
    
    return redirect(url_for('appointments'))

@app.route('/appointments/delete/<int:appointment_id>')
def delete_appointment(appointment_id):
    """Delete an appointment"""
    if db.delete_appointment(appointment_id):
        flash('Appointment cancelled successfully!', 'success')
    else:
        flash('Error cancelling appointment.', 'danger')
    
    return redirect(url_for('appointments'))

# ============================================================================
# ADMISSION ROUTES
# ============================================================================

@app.route('/admissions')
def admissions():
    """View all admissions"""
    admissions_list = db.get_all_admissions()
    patients_list = db.get_all_patients()
    doctors_list = db.get_all_doctors()
    rooms_list = db.get_available_rooms()
    return render_template('admissions.html', admissions=admissions_list,
                         patients=patients_list, doctors=doctors_list, rooms=rooms_list)

@app.route('/admissions/add', methods=['POST'])
def add_admission():
    """Add a new admission"""
    patient_id = request.form.get('patient_id')
    room_id = request.form.get('room_id')
    doctor_id = request.form.get('doctor_id')
    admission_date = request.form.get('admission_date')
    admission_reason = request.form.get('admission_reason')
    
    if not all([patient_id, room_id, doctor_id, admission_date, admission_reason]):
        flash('All fields are required!', 'danger')
        return redirect(url_for('admissions'))
    
    if db.add_admission(patient_id, room_id, doctor_id, admission_date, admission_reason):
        flash('Patient admitted successfully!', 'success')
    else:
        flash('Error admitting patient.', 'danger')
    
    return redirect(url_for('admissions'))

@app.route('/admissions/discharge/<int:admission_id>', methods=['POST'])
def discharge_admission(admission_id):
    """Discharge a patient"""
    discharge_date = request.form.get('discharge_date')
    treatment_summary = request.form.get('treatment_summary')
    
    if not discharge_date:
        flash('Discharge date is required!', 'danger')
        return redirect(url_for('admissions'))
    
    if db.discharge_patient(admission_id, discharge_date, treatment_summary):
        flash('Patient discharged successfully!', 'success')
    else:
        flash('Error discharging patient.', 'danger')
    
    return redirect(url_for('admissions'))

@app.route('/admissions/delete/<int:admission_id>')
def delete_admission(admission_id):
    """Delete an admission"""
    if db.delete_admission(admission_id):
        flash('Admission record deleted successfully!', 'success')
    else:
        flash('Error deleting admission record.', 'danger')
    
    return redirect(url_for('admissions'))

# ============================================================================
# BILLING ROUTES
# ============================================================================

@app.route('/bills')
def bills():
    """View all bills"""
    bills_list = db.get_all_bills()
    patients_list = db.get_all_patients()
    return render_template('bills.html', bills=bills_list, patients=patients_list)

@app.route('/bills/add', methods=['POST'])
def add_bill():
    """Add a new bill"""
    patient_id = request.form.get('patient_id')
    admission_id = request.form.get('admission_id') or None
    bill_date = request.form.get('bill_date')
    consultation_charges = request.form.get('consultation_charges', 0)
    room_charges = request.form.get('room_charges', 0)
    medicine_charges = request.form.get('medicine_charges', 0)
    lab_charges = request.form.get('lab_charges', 0)
    other_charges = request.form.get('other_charges', 0)
    
    if not all([patient_id, bill_date]):
        flash('Patient and Bill Date are required!', 'danger')
        return redirect(url_for('bills'))
    
    if db.add_bill(patient_id, admission_id, bill_date, consultation_charges, room_charges, 
                   medicine_charges, lab_charges, other_charges):
        flash('Bill generated successfully!', 'success')
    else:
        flash('Error generating bill.', 'danger')
    
    return redirect(url_for('bills'))

@app.route('/bills/payment/<int:bill_id>', methods=['POST'])
def update_bill_payment(bill_id):
    """Update bill payment status"""
    payment_status = request.form.get('payment_status')
    payment_date = request.form.get('payment_date')
    
    if not payment_status:
        flash('Payment status is required!', 'danger')
        return redirect(url_for('bills'))
    
    if db.update_bill_payment(bill_id, payment_status, payment_date):
        flash('Payment status updated successfully!', 'success')
    else:
        flash('Error updating payment status.', 'danger')
    
    return redirect(url_for('bills'))

@app.route('/bills/delete/<int:bill_id>')
def delete_bill(bill_id):
    """Delete a bill"""
    if db.delete_bill(bill_id):
        flash('Bill deleted successfully!', 'success')
    else:
        flash('Error deleting bill.', 'danger')
    
    return redirect(url_for('bills'))

# ============================================================================
# REPORTS ROUTES
# ============================================================================

@app.route('/reports')
def reports():
    """View all reports"""
    return render_template('reports.html')

@app.route('/reports/department-doctors')
def report_department_doctors():
    """Department-wise doctor report"""
    report_data = db.get_department_wise_doctors()
    return render_template('report_department_doctors.html', data=report_data)

@app.route('/reports/room-occupancy')
def report_room_occupancy():
    """Room occupancy report"""
    report_data = db.get_room_occupancy_report()
    return render_template('report_room_occupancy.html', data=report_data)

@app.route('/reports/revenue')
def report_revenue():
    """Revenue report"""
    report_data = db.get_revenue_report()
    return render_template('report_revenue.html', data=report_data)

@app.route('/reports/pending-bills')
def report_pending_bills():
    """Pending bills report"""
    report_data = db.get_pending_bills_report()
    return render_template('report_pending_bills.html', data=report_data)

# ============================================================================
# ERROR HANDLERS
# ============================================================================

@app.errorhandler(404)
def not_found(error):
    """Handle 404 errors"""
    return render_template('404.html'), 404

@app.errorhandler(500)
def internal_error(error):
    """Handle 500 errors"""
    return render_template('500.html'), 500

# ============================================================================
# TEMPLATE FILTERS
# ============================================================================

@app.template_filter('datetime')
def format_datetime(value, format='%Y-%m-%d'):
    """Format datetime for display"""
    if value is None:
        return ""
    if isinstance(value, str):
        return value
    return value.strftime(format)

# ============================================================================
# RUN APPLICATION
# ============================================================================

if __name__ == '__main__':
    print("=" * 60)
    print("Hospital Management System - DBMS Mini Project")
    print("=" * 60)
    print("\n✓ Starting Flask application...")
    print("✓ Server will run at: http://localhost:5000")
    print("✓ Press CTRL+C to stop the server\n")
    print("=" * 60)
    
    app.run(debug=True, host='0.0.0.0', port=5000)
