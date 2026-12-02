# 🏥 Hospital Management System

A comprehensive web-based Hospital Management System built with Flask, MySQL, HTML, CSS, and JavaScript. This system manages patients, doctors, appointments, admissions, rooms, bills, and departments with a complete database backend.

## 🌐 Live Demo

**Public URL**: [Your Deployed URL Here]

> **Note**: First load may take 30-60 seconds (free tier hosting). Subsequent loads are instant.

## Features

### Core Functionality
- **Patient Management**: Register, view, update, and manage patient records
- **Doctor Management**: Manage doctor profiles, specializations, and schedules
- **Department Management**: Organize hospital departments and assign doctors
- **Appointment System**: Schedule and track patient appointments with doctors
- **Room Management**: Monitor room availability and types (General, Private, ICU, Emergency)
- **Admission Management**: Handle patient admissions with room assignments
- **Billing System**: Generate and manage bills with automatic calculations

### Advanced Features
- **Comprehensive Reports**: 
  - Department-wise patient statistics
  - Doctor performance analytics
  - Revenue analysis
  - Appointment trends
- **Search & Filter**: Quick search across all modules
- **Real-time Status**: Track appointment status, room availability, payment status
- **Data Validation**: Form validation and error handling
- **Responsive Design**: Clean, modern UI that works on all devices

## Database Schema

### 7 Main Entities

1. **PATIENT**: Patient demographic and contact information
2. **DOCTOR**: Doctor profiles with specialization and department
3. **DEPARTMENT**: Hospital departments with locations
4. **APPOINTMENT**: Patient-doctor appointments with scheduling
5. **ROOM**: Hospital rooms with types and availability
6. **ADMISSION**: Patient admissions with room assignments
7. **BILL**: Billing records with itemized charges

### Key Constraints
- Primary keys with AUTO_INCREMENT on all tables
- Foreign key relationships with CASCADE/RESTRICT/SET NULL policies
- CHECK constraints for data integrity (gender, status fields, charges)
- UNIQUE constraints on emails, phones, room numbers
- Composite unique constraint on (doctor_id, appointment_date, appointment_time)
- Generated column for automatic total amount calculation in bills

### Normalization
All tables are in Third Normal Form (3NF):
- No partial dependencies
- No transitive dependencies
- Proper decomposition with foreign key relationships

## Technology Stack

**Backend:**
- Python 3.x
- Flask (Web Framework)
- MySQL Connector Python
- Python-dotenv (Environment variables)

**Frontend:**
- HTML5
- CSS3
- JavaScript (Vanilla)

**Database:**
- MySQL 8.0+

## Installation & Setup

### Prerequisites
1. Python 3.7 or higher
2. MySQL 8.0 or higher
3. pip (Python package manager)

### Step 1: Configure Database Connection

Edit the `.env` file in the project root:

```env
DB_HOST=localhost
DB_USER=root
DB_PASSWORD=your_mysql_password_here
DB_NAME=hospital_management_db
```

**Important:** Replace `your_mysql_password_here` with your actual MySQL root password.

### Step 2: Create Database and Tables

Open PowerShell/Command Prompt in the project directory and run:

```powershell
mysql -u root -p < database\hospital_management.sql
```

Enter your MySQL password when prompted. This creates:
- The `hospital_management_db` database
- All 7 tables with constraints and indexes
- Database views for reporting

### Step 3: Load Sample Data (Optional)

To populate the database with sample data:

```powershell
mysql -u root -p < database\hospital_sample_data.sql
```

This adds:
- 15 patients
- 15 doctors across 8 departments
- 8 departments
- 16 rooms (various types)
- 15 appointments
- 8 admissions
- 8 bills

### Step 4: Install Python Dependencies

```powershell
pip install Flask mysql-connector-python python-dotenv
```

### Step 5: Run the Application

```powershell
python app.py
```

You should see:
```
 * Running on http://127.0.0.1:5000
 * Press CTRL+C to quit
```

### Step 6: Access the System

Open your web browser and navigate to:
```
http://localhost:5000
```

## Usage Guide

### Dashboard
The main dashboard provides:
- Quick statistics (total patients, doctors, appointments, admissions)
- Recent appointments list
- Quick action buttons
- Navigation to all modules

### Patient Management
- **Add Patient**: Click "Patients" → "Add New Patient"
- **View All**: Browse patient list with search
- **View Details**: Click on any patient to see full profile
- **Edit**: Use edit button on patient detail page
- **Delete**: Remove patient records (cascades to appointments)

### Doctor Management
- **Add Doctor**: Navigate to "Doctors" → "Add New Doctor"
- **Assign Department**: Select department during creation
- **View Schedule**: See doctor's appointments and availability
- **Update Info**: Edit contact, specialization, or consultation fees

### Appointment Booking
- **Schedule**: Select patient, doctor, date, and time
- **Status Tracking**: Monitor Scheduled/Completed/Cancelled status
- **Conflicts**: System prevents double-booking (unique constraint)
- **Search**: Filter by patient name or doctor name

### Room Management
- **Room Types**: General Ward, Private Room, ICU, Emergency
- **Status**: Available/Occupied tracking
- **Capacity**: Monitor room occupancy
- **Assignment**: Link rooms to admissions

### Admission Process
- **Admit Patient**: Select patient, assign doctor and room
- **Track Duration**: Admission and discharge dates
- **Room Status**: Auto-updates room availability
- **Diagnosis**: Record medical diagnosis

### Billing System
- **Auto-calculation**: Total amount computed from all charges
- **Itemized Charges**: Consultation, room, medication, procedure fees
- **Payment Status**: Paid/Pending/Partial tracking
- **Link to Admission**: Bills reference admission records

### Reports
Access comprehensive analytics:
- **Department Report**: Patient count by department
- **Doctor Report**: Appointment statistics per doctor
- **Revenue Report**: Financial summary by department
- **Appointment Trends**: Time-based appointment analysis

## Project Structure

```
Student Management System/
├── app.py                          # Main Flask application
├── database.py                     # Database operations & queries
├── config.py                       # Configuration settings
├── .env                            # Environment variables (passwords)
├── README.md                       # This file
│
├── database/
│   ├── hospital_management.sql     # Database schema
│   └── hospital_sample_data.sql    # Sample data
│
├── templates/
│   ├── base.html                   # Base template with navigation
│   ├── index.html                  # Dashboard
│   ├── patients.html               # Patient list & management
│   ├── view_patient.html           # Patient detail view
│   ├── doctors.html                # Doctor management
│   ├── departments.html            # Department management
│   ├── appointments.html           # Appointment scheduling
│   ├── rooms.html                  # Room management
│   ├── admissions.html             # Admission management
│   ├── bills.html                  # Billing management
│   ├── reports.html                # Reports dashboard
│   ├── report_department.html      # Department analytics
│   ├── report_doctor.html          # Doctor analytics
│   ├── report_revenue.html         # Revenue analytics
│   └── report_appointments.html    # Appointment analytics
│
└── static/
    ├── css/
    │   └── style.css               # Stylesheet
    └── js/
        └── script.js               # JavaScript functions
```

## Database Features

### Complex Queries Implemented
- **JOINs**: Multi-table joins in all report queries
- **Aggregates**: COUNT, SUM, AVG for analytics
- **Nested Queries**: Subqueries for advanced filtering
- **Views**: Pre-defined views for common reports
- **Stored Procedures**: Complex operations encapsulated

### Sample Queries

**Find all appointments for a specific doctor:**
```sql
SELECT a.*, p.first_name, p.last_name, p.phone
FROM APPOINTMENT a
JOIN PATIENT p ON a.patient_id = p.patient_id
WHERE a.doctor_id = 1
ORDER BY a.appointment_date, a.appointment_time;
```

**Calculate total revenue by department:**
```sql
SELECT dept.department_name, SUM(b.total_amount) as total_revenue
FROM BILL b
JOIN ADMISSION adm ON b.admission_id = adm.admission_id
JOIN DOCTOR d ON adm.doctor_id = d.doctor_id
JOIN DEPARTMENT dept ON d.department_id = dept.department_id
WHERE b.payment_status = 'Paid'
GROUP BY dept.department_id, dept.department_name
ORDER BY total_revenue DESC;
```

**Find available rooms by type:**
```sql
SELECT * FROM ROOM
WHERE room_status = 'Available' AND room_type = 'ICU'
ORDER BY room_number;
```

## API Endpoints

### Patient Routes
- `GET /patients` - List all patients
- `POST /patients/add` - Create new patient
- `GET /patients/<id>` - View patient details
- `POST /patients/update/<id>` - Update patient
- `POST /patients/delete/<id>` - Delete patient

### Doctor Routes
- `GET /doctors` - List all doctors
- `POST /doctors/add` - Create new doctor
- `POST /doctors/update/<id>` - Update doctor
- `POST /doctors/delete/<id>` - Delete doctor

### Appointment Routes
- `GET /appointments` - List all appointments
- `POST /appointments/add` - Schedule appointment
- `POST /appointments/update/<id>` - Update appointment
- `POST /appointments/delete/<id>` - Cancel appointment

### Room Routes
- `GET /rooms` - List all rooms
- `POST /rooms/add` - Add new room
- `POST /rooms/update/<id>` - Update room
- `POST /rooms/delete/<id>` - Delete room

### Admission Routes
- `GET /admissions` - List all admissions
- `POST /admissions/add` - Create admission
- `POST /admissions/update/<id>` - Update admission
- `POST /admissions/delete/<id>` - Delete admission

### Bill Routes
- `GET /bills` - List all bills
- `POST /bills/add` - Create bill
- `POST /bills/update/<id>` - Update bill
- `POST /bills/delete/<id>` - Delete bill

### Department Routes
- `GET /departments` - List all departments
- `POST /departments/add` - Create department
- `POST /departments/update/<id>` - Update department
- `POST /departments/delete/<id>` - Delete department

### Report Routes
- `GET /reports` - Reports dashboard
- `GET /reports/department` - Department analytics
- `GET /reports/doctor` - Doctor performance
- `GET /reports/revenue` - Financial reports
- `GET /reports/appointments` - Appointment trends

## Troubleshooting

### Database Connection Issues
**Error**: "Cannot connect to database"
- Verify MySQL is running: `mysql -u root -p`
- Check `.env` file has correct credentials
- Ensure database exists: `SHOW DATABASES;` in MySQL

### Module Not Found
**Error**: "ModuleNotFoundError: No module named 'flask'"
- Install dependencies: `pip install Flask mysql-connector-python python-dotenv`

### Port Already in Use
**Error**: "Address already in use"
- Change port in `app.py`: `app.run(debug=True, port=5001)`
- Or kill existing process on port 5000

### Foreign Key Constraint Errors
**Error**: "Cannot delete or update a parent row"
- Delete dependent records first (e.g., delete appointments before deleting patient)
- Or use CASCADE delete where configured

### Sample Data Issues
**Error**: "Duplicate entry"
- Database already has data
- Drop and recreate: `DROP DATABASE hospital_management_db;` then run setup again

## Security Considerations

⚠️ **Important**: This is a development/educational project. For production use:

1. **Authentication**: Add user login system with password hashing
2. **Authorization**: Implement role-based access control (Admin, Doctor, Receptionist)
3. **SQL Injection**: Currently using parameterized queries (safe)
4. **HTTPS**: Enable SSL/TLS in production
5. **Environment Variables**: Never commit `.env` file to version control
6. **Input Validation**: Add server-side validation for all forms
7. **Session Management**: Implement secure session handling
8. **Audit Logging**: Track all data modifications

## Future Enhancements

Potential features to add:
- Patient portal for appointment booking
- Doctor dashboard with patient history
- Prescription management system
- Laboratory test integration
- Pharmacy inventory management
- Insurance claim processing
- Email/SMS notifications
- Medical records (PDF) generation
- Multi-hospital support
- Staff attendance tracking

## Database Maintenance

### Backup Database
```powershell
mysqldump -u root -p hospital_management_db > backup.sql
```

### Restore Database
```powershell
mysql -u root -p hospital_management_db < backup.sql
```

### Reset to Fresh State
```powershell
mysql -u root -p < database\hospital_management.sql
mysql -u root -p < database\hospital_sample_data.sql
```

## Testing

### Manual Testing Checklist
- [ ] Add a new patient
- [ ] Schedule an appointment
- [ ] Add a room
- [ ] Create an admission
- [ ] Generate a bill
- [ ] View all reports
- [ ] Search functionality works
- [ ] Edit and delete operations work
- [ ] Foreign key constraints prevent invalid deletions
- [ ] Form validation catches errors

### Database Integrity Tests
Run these queries to verify data integrity:
```sql
-- Check for orphaned appointments (should return 0)
SELECT COUNT(*) FROM APPOINTMENT a
LEFT JOIN PATIENT p ON a.patient_id = p.patient_id
WHERE p.patient_id IS NULL;

-- Verify bill totals are correct
SELECT bill_id, 
       consultation_charges + room_charges + medication_charges + procedure_charges as calculated,
       total_amount
FROM BILL
WHERE ABS((consultation_charges + room_charges + medication_charges + procedure_charges) - total_amount) > 0.01;
```

## Support & Documentation

### Database Schema Diagram
Refer to `database/hospital_management.sql` for complete schema with constraints.

### Code Comments
All major functions in `database.py` and `app.py` include docstrings explaining:
- Purpose
- Parameters
- Return values
- Example usage

### Error Handling
The system includes comprehensive error handling:
- Database connection errors
- Constraint violations
- Invalid input validation
- Graceful failure messages

## 🚀 Deployment

This application is deployed on **Render** with **FreeSQLDatabase** MySQL hosting.

### Quick Deploy Steps:
1. **Database Setup**: Create free MySQL database on FreeSQLDatabase
2. **GitHub**: Push code to GitHub repository
3. **Render**: Deploy from GitHub with environment variables
4. **Configure**: Set DB credentials in Render environment

📖 **Full deployment guide**: See [DEPLOYMENT_GUIDE.md](DEPLOYMENT_GUIDE.md)  
⚡ **Quick steps**: See [QUICK_DEPLOYMENT_STEPS.md](QUICK_DEPLOYMENT_STEPS.md)

### Environment Variables Required:
```
DB_HOST=your_mysql_host
DB_USER=your_mysql_user
DB_PASSWORD=your_mysql_password
DB_NAME=hospital_management_db
DB_PORT=3306
SECRET_KEY=your_secret_key
FLASK_ENV=production
```

## 🎓 Academic Project Details

**Course**: Database Management System (DBMS)  
**Project Type**: Mini Project  
**Features**:
- ✅ 7+ Database Tables
- ✅ All Constraint Types (PRIMARY, FOREIGN, UNIQUE, CHECK, DEFAULT)
- ✅ Normalization (1NF, 2NF, 3NF)
- ✅ Complex JOIN Queries
- ✅ Nested Queries
- ✅ Database Views
- ✅ Comprehensive Reports
- ✅ Full CRUD Operations
- ✅ Online Deployment

## 📞 Support

For deployment issues, check:
1. [DEPLOYMENT_GUIDE.md](DEPLOYMENT_GUIDE.md) - Complete guide
2. Render logs for errors
3. Database connection settings
4. Environment variables configuration

## License

This project is created for educational purposes as a Database Management System (DBMS) project.

## Credits

Built with:
- Flask - https://flask.palletsprojects.com/
- MySQL - https://www.mysql.com/
- Python - https://www.python.org/
- Deployed on Render - https://render.com

---

**Version**: 1.0  
**Last Updated**: January 2025  
**Database**: MySQL 8.0+  
**Framework**: Flask 3.0+  
**Hosting**: Render (Web Service) + FreeSQLDatabase (MySQL)
