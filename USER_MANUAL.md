# Hospital Management System - User Manual

## Table of Contents
1. [Getting Started](#getting-started)
2. [Dashboard Overview](#dashboard-overview)
3. [Patient Management](#patient-management)
4. [Doctor Management](#doctor-management)
5. [Department Management](#department-management)
6. [Appointment Scheduling](#appointment-scheduling)
7. [Room Management](#room-management)
8. [Admission Management](#admission-management)
9. [Billing System](#billing-system)
10. [Reports & Analytics](#reports--analytics)
11. [Search & Filters](#search--filters)
12. [Common Tasks](#common-tasks)
13. [Tips & Best Practices](#tips--best-practices)

---

## Getting Started

### First Time Setup

1. **Run the automated setup script:**
   ```powershell
   .\setup.ps1
   ```
   This will install all dependencies and set up the database automatically.

2. **Or manually start the system:**
   ```powershell
   python app.py
   ```

3. **Access the system:**
   - Open your web browser
   - Navigate to: `http://localhost:5000`
   - You should see the Hospital Management System dashboard

### Navigation Bar

The top navigation bar provides access to all modules:
- **Home** - Dashboard with statistics
- **Patients** - Patient records management
- **Doctors** - Doctor profiles and schedules
- **Appointments** - Appointment scheduling
- **Admissions** - Admission records
- **Rooms** - Room availability and management
- **Bills** - Billing and payments
- **Departments** - Department information
- **Reports** - Analytics and statistics

---

## Dashboard Overview

### What You'll See

**Statistics Cards (Top Row):**
- 👥 Total Patients
- 👨‍⚕️ Total Doctors
- 📅 Total Appointments
- 🏥 Total Admissions

**Recent Appointments Section:**
- Shows the 5 most recent appointments
- Displays: Patient name, Doctor name, Date, Time, Status
- Color-coded status badges:
  - 🟢 Green = Completed
  - 🟡 Yellow = Scheduled
  - 🔴 Red = Cancelled

**Quick Action Buttons:**
- Add New Patient
- Schedule Appointment
- Add Admission
- Generate Bill

---

## Patient Management

### View All Patients

**Location:** Click "Patients" in navigation bar

**Features:**
- Search box to find patients by name
- Patient list with key information:
  - Patient ID
  - Full Name
  - Gender
  - Age (calculated from date of birth)
  - Contact Phone
  - Email
  - Action buttons (View, Edit, Delete)

### Add New Patient

**Steps:**
1. Click "Patients" → "Add New Patient" button
2. Fill in the form:
   - **First Name** (required)
   - **Last Name** (required)
   - **Date of Birth** (required, format: YYYY-MM-DD)
   - **Gender** (required, select: Male/Female/Other)
   - **Phone** (required, 10 digits)
   - **Email** (required, valid email format)
   - **Address** (optional)
   - **Blood Group** (optional, e.g., A+, B-, O+)
   - **Emergency Contact** (optional, name and phone)
3. Click "Add Patient"
4. Success message appears if patient is added

**Example:**
```
First Name: John
Last Name: Smith
Date of Birth: 1985-06-15
Gender: Male
Phone: 5551234567
Email: john.smith@email.com
Address: 123 Main St, City, State 12345
Blood Group: A+
Emergency Contact: Jane Smith - 5559876543
```

### View Patient Details

**Steps:**
1. Find the patient in the list
2. Click the "View" button (👁️ icon)
3. See complete patient information:
   - Personal details
   - Contact information
   - Medical information (blood group)
   - Emergency contact
   - **Patient History** section showing:
     - All appointments
     - Current admissions
     - Billing history

### Edit Patient Information

**Steps:**
1. View patient details page
2. Click "Edit Patient" button
3. Update any fields
4. Click "Update Patient"
5. Changes are saved immediately

### Delete Patient

**Warning:** Deleting a patient will also delete:
- All their appointments (CASCADE delete)
- All their bills (if no admission reference)

**Steps:**
1. View patient details OR from patient list
2. Click "Delete" button (🗑️ icon)
3. Confirm deletion
4. Patient is removed from system

---

## Doctor Management

### View All Doctors

**Location:** Click "Doctors" in navigation bar

**Features:**
- Search box to find doctors by name or specialization
- Doctor cards showing:
  - Doctor name
  - Specialization
  - Department
  - Consultation fee
  - Contact information
  - Action buttons

### Add New Doctor

**Steps:**
1. Click "Doctors" → "Add New Doctor"
2. Fill in the form:
   - **First Name** (required)
   - **Last Name** (required)
   - **Specialization** (required, e.g., Cardiology, Neurology)
   - **Department** (required, select from dropdown)
   - **Phone** (required, 10 digits)
   - **Email** (required, valid email)
   - **Consultation Fee** (required, in dollars)
3. Click "Add Doctor"

**Example:**
```
First Name: Sarah
Last Name: Johnson
Specialization: Cardiology
Department: Cardiology
Phone: 5552223333
Email: dr.johnson@hospital.com
Consultation Fee: 150
```

### Update Doctor Information

**Steps:**
1. Find doctor in the list
2. Click "Edit" button
3. Modify any fields (e.g., update fee, change department)
4. Click "Update Doctor"

### Delete Doctor

**Warning:** Cannot delete a doctor if they have:
- Active appointments
- Current admissions

**Steps:**
1. Click "Delete" button for the doctor
2. Confirm deletion
3. If doctor has dependencies, you'll see an error message

---

## Department Management

### View All Departments

**Location:** Click "Departments" in navigation bar

**What You See:**
- Department name
- Location/Floor
- Department head or contact
- Number of doctors assigned
- Action buttons

### Add New Department

**Steps:**
1. Click "Departments" → "Add New Department"
2. Fill in:
   - **Department Name** (required, e.g., Cardiology, Pediatrics)
   - **Location** (optional, e.g., Building A - 3rd Floor)
   - **Description** (optional)
3. Click "Add Department"

**Common Department Names:**
- Cardiology
- Neurology
- Pediatrics
- Orthopedics
- General Surgery
- Emergency Medicine
- Radiology
- Oncology

### Update Department

**Steps:**
1. Find department in list
2. Click "Edit"
3. Update information
4. Click "Update Department"

### Delete Department

**Warning:** Cannot delete if doctors are assigned to it (RESTRICT constraint)

**Steps:**
1. First reassign all doctors to another department
2. Then delete the department

---

## Appointment Scheduling

### View All Appointments

**Location:** Click "Appointments" in navigation bar

**Features:**
- Filter by date range
- Search by patient or doctor name
- Appointment list showing:
  - Appointment ID
  - Patient name
  - Doctor name
  - Date and time
  - Status (Scheduled/Completed/Cancelled)
  - Reason for visit
  - Action buttons

### Schedule New Appointment

**Steps:**
1. Click "Appointments" → "Schedule Appointment"
2. Fill in the form:
   - **Patient** (required, select from dropdown)
   - **Doctor** (required, select from dropdown)
   - **Appointment Date** (required, format: YYYY-MM-DD)
   - **Appointment Time** (required, format: HH:MM, 24-hour)
   - **Reason** (optional, brief description)
   - **Status** (default: Scheduled)
3. Click "Schedule Appointment"

**Example:**
```
Patient: John Smith
Doctor: Dr. Sarah Johnson
Date: 2026-12-15
Time: 10:30
Reason: Regular checkup
Status: Scheduled
```

**Conflict Prevention:**
The system prevents double-booking:
- Each doctor can only have one appointment at a specific date/time
- If you try to book a conflicting slot, you'll see an error

### Update Appointment Status

**Common Status Updates:**
- **Scheduled → Completed**: After patient visit
- **Scheduled → Cancelled**: If patient can't make it

**Steps:**
1. Find appointment in list
2. Click "Edit" button
3. Change status dropdown
4. Click "Update Appointment"

### Cancel Appointment

**Steps:**
1. Option A: Change status to "Cancelled"
2. Option B: Delete the appointment entirely
3. Patients will need to reschedule

---

## Room Management

### View All Rooms

**Location:** Click "Rooms" in navigation bar

**Features:**
- Filter by room type or status
- Room cards showing:
  - Room number
  - Room type
  - Floor
  - Capacity
  - Current status (Available/Occupied)
  - Charges per day
  - Action buttons

### Room Types

**Four types available:**
1. **General Ward** - Multi-bed shared rooms, lowest cost
2. **Private Room** - Single-occupancy, moderate cost
3. **ICU** - Intensive care with monitoring, high cost
4. **Emergency** - Emergency care, variable cost

### Add New Room

**Steps:**
1. Click "Rooms" → "Add New Room"
2. Fill in the form:
   - **Room Number** (required, unique, e.g., 101, A-205)
   - **Room Type** (required, select from dropdown)
   - **Floor** (optional, e.g., 1st Floor, Ground)
   - **Capacity** (required, number of beds)
   - **Room Status** (default: Available)
   - **Room Charges** (required, per day rate)
3. Click "Add Room"

**Example:**
```
Room Number: ICU-301
Room Type: ICU
Floor: 3rd Floor
Capacity: 1
Status: Available
Charges: 500
```

### Update Room Status

**When to update:**
- **Available → Occupied**: When patient is admitted
- **Occupied → Available**: When patient is discharged

**Note:** Admission system automatically updates room status

### Delete Room

**Warning:** Cannot delete if room is currently occupied or referenced in admissions

**Steps:**
1. Ensure room is Available
2. Click "Delete" button
3. Confirm deletion

---

## Admission Management

### View All Admissions

**Location:** Click "Admissions" in navigation bar

**Features:**
- Active admissions (no discharge date)
- Past admissions (with discharge date)
- Admission details:
  - Admission ID
  - Patient name
  - Assigned doctor
  - Room number
  - Admission date
  - Discharge date (if applicable)
  - Diagnosis
  - Action buttons

### Create New Admission

**Steps:**
1. Click "Admissions" → "Add New Admission"
2. Fill in the form:
   - **Patient** (required, select from dropdown)
   - **Doctor** (required, attending physician)
   - **Room** (required, only Available rooms shown)
   - **Admission Date** (required, usually today)
   - **Diagnosis** (optional but recommended)
3. Click "Add Admission"

**What Happens:**
- Room status automatically changes to "Occupied"
- Admission record is created
- Patient is now admitted to the hospital

**Example:**
```
Patient: John Smith
Doctor: Dr. Sarah Johnson
Room: ICU-301
Admission Date: 2026-12-01
Diagnosis: Acute chest pain, observation required
```

### Discharge Patient

**Steps:**
1. Find admission in list
2. Click "Edit" button
3. Enter **Discharge Date**
4. Click "Update Admission"

**What Happens:**
- Room status changes back to "Available"
- Admission is marked as completed
- Room becomes available for new patient

### View Admission History

**For a specific patient:**
1. Go to Patient Details page
2. Scroll to "Admission History" section
3. See all past and current admissions

---

## Billing System

### View All Bills

**Location:** Click "Bills" in navigation bar

**Features:**
- Filter by payment status (Paid/Pending/Partial)
- Search by patient name
- Bill list showing:
  - Bill ID
  - Patient name
  - Total amount
  - Payment status
  - Bill date
  - Action buttons

### Generate New Bill

**Steps:**
1. Click "Bills" → "Generate Bill"
2. Fill in the form:
   - **Patient** (required, select from dropdown)
   - **Admission** (optional, select if related to admission)
   - **Bill Date** (required, default: today)
   - **Consultation Charges** (required, doctor fees)
   - **Room Charges** (required if admitted, calculated: days × rate)
   - **Medication Charges** (required, pharmacy costs)
   - **Procedure Charges** (required, tests/surgeries)
   - **Payment Status** (default: Pending)
3. Click "Generate Bill"

**Total Amount Calculation:**
The system automatically calculates:
```
Total = Consultation + Room + Medication + Procedure
```

**Example:**
```
Patient: John Smith
Admission: ADM-001 (3 days in ICU)
Bill Date: 2026-12-05
Consultation Charges: 150
Room Charges: 1500 (3 days × $500)
Medication Charges: 350
Procedure Charges: 2000
Payment Status: Pending
---------------------------------
Total Amount: $4000.00 (auto-calculated)
```

### Update Bill/Payment

**Steps:**
1. Find bill in list
2. Click "Edit" button
3. Update:
   - Any charge amounts
   - Payment status (Pending → Partial → Paid)
4. Click "Update Bill"

**Payment Status Guide:**
- **Pending** - No payment received
- **Partial** - Some amount paid
- **Paid** - Fully paid

### View Patient Bills

**Option 1:** From patient details page
1. Go to patient details
2. Scroll to "Billing History"
3. See all bills for that patient

**Option 2:** From bills page
1. Use search box
2. Enter patient name
3. See filtered results

### Delete Bill

**Warning:** Use carefully, only for billing errors

**Steps:**
1. Click "Delete" button for the bill
2. Confirm deletion
3. Bill is permanently removed

---

## Reports & Analytics

### Access Reports Dashboard

**Location:** Click "Reports" in navigation bar

**Four Report Types Available:**

### 1. Department Report

**What It Shows:**
- Each department's statistics
- Number of patients treated
- Total appointments
- Revenue generated
- Average treatment cost

**Use Cases:**
- Identify busiest departments
- Resource allocation planning
- Performance comparison

**Steps:**
1. Click "Department Report"
2. View department-wise breakdown
3. See bar charts and tables

### 2. Doctor Performance Report

**What It Shows:**
- Each doctor's statistics
- Total appointments conducted
- Completed vs. cancelled appointments
- Total consultation fees collected
- Average appointments per month

**Use Cases:**
- Doctor workload analysis
- Performance evaluation
- Schedule optimization

**Steps:**
1. Click "Doctor Report"
2. View doctor-wise statistics
3. See rankings and charts

### 3. Revenue Report

**What It Shows:**
- Total revenue breakdown
- Department-wise revenue
- Payment status summary (Paid/Pending/Partial)
- Monthly/quarterly trends
- Outstanding payments

**Use Cases:**
- Financial planning
- Revenue forecasting
- Collection follow-up

**Steps:**
1. Click "Revenue Report"
2. View financial summary
3. Export data if needed

### 4. Appointment Trends

**What It Shows:**
- Appointments over time
- Peak hours/days
- Appointment status distribution
- No-show rates
- Seasonal patterns

**Use Cases:**
- Schedule optimization
- Staffing decisions
- Capacity planning

**Steps:**
1. Click "Appointment Trends"
2. Select date range
3. View trend charts

---

## Search & Filters

### Global Search

**Available on most pages:**
- Patients page - Search by name, phone, email
- Doctors page - Search by name, specialization
- Appointments page - Search by patient or doctor name
- Bills page - Search by patient name
- Rooms page - Filter by type or status

**How to Use:**
1. Find the search box at top of list
2. Type your search term
3. Results filter automatically as you type
4. Clear search box to see all results

### Advanced Filters

**Date Filters:**
- Appointments: Filter by date range
- Admissions: Filter by admission/discharge dates
- Bills: Filter by bill date

**Status Filters:**
- Appointments: Filter by Scheduled/Completed/Cancelled
- Rooms: Filter by Available/Occupied
- Bills: Filter by Paid/Pending/Partial

**Type Filters:**
- Rooms: Filter by General/Private/ICU/Emergency
- Doctors: Filter by department

---

## Common Tasks

### Task 1: Admit a New Patient

**Complete Workflow:**
1. Add patient (if new) → Patients → Add New Patient
2. Add room (if needed) → Rooms → Add New Room
3. Create admission → Admissions → Add Admission
4. Generate bill → Bills → Generate Bill

### Task 2: Schedule Follow-up Appointment

**Workflow:**
1. Find patient → Patients → View patient
2. See their doctor from last visit
3. Schedule appointment → Appointments → Schedule
4. Select same doctor, choose date/time

### Task 3: Discharge Patient and Generate Final Bill

**Workflow:**
1. Update admission → Admissions → Edit → Set discharge date
2. Calculate room charges → (Discharge date - Admission date) × Room rate
3. Generate bill → Bills → Generate Bill → Include all charges
4. Update payment status when paid

### Task 4: Handle Emergency Admission

**Quick Steps:**
1. If new patient → Add patient (minimum info: name, DOB, phone)
2. Assign emergency room → Check Rooms → Filter Emergency type
3. Create admission → Admissions → Add (use Emergency doctor)
4. Document diagnosis immediately

### Task 5: Monthly Revenue Report

**Steps:**
1. Go to Reports → Revenue Report
2. Set date range to last month
3. View department breakdown
4. Check payment status
5. Follow up on pending payments

### Task 6: Doctor Schedule Review

**Steps:**
1. Go to Doctors page
2. Select doctor
3. View their appointments (from patient view or report)
4. Check for gaps or overloading
5. Optimize scheduling

---

## Tips & Best Practices

### Data Entry Tips

✅ **DO:**
- Always fill required fields (marked with *)
- Use consistent date format (YYYY-MM-DD)
- Use 24-hour time format (e.g., 14:30, not 2:30 PM)
- Keep phone numbers as 10 digits (no dashes or spaces)
- Use valid email formats
- Enter clear, concise diagnoses
- Document emergency contacts

❌ **DON'T:**
- Leave required fields empty
- Use special characters in names
- Enter duplicate patient records
- Schedule conflicting appointments
- Delete records with dependencies
- Forget to discharge patients

### Workflow Best Practices

**Patient Registration:**
- Always get emergency contact
- Verify phone and email
- Record blood group if known
- Take complete address

**Appointment Scheduling:**
- Check doctor availability first
- Allow buffer time between appointments (15-30 mins)
- Record clear reason for visit
- Update status after visit

**Admission Process:**
- Document diagnosis immediately
- Assign appropriate room type
- Notify family/emergency contact
- Plan for discharge criteria

**Billing:**
- Generate bill at discharge
- Itemize all charges clearly
- Verify insurance information
- Follow up on pending payments

### Security Best Practices

🔒 **Important:**
- Never share database credentials
- Keep `.env` file secure
- Log out when leaving computer
- Regular database backups
- Review access logs periodically

### Performance Tips

⚡ **Optimize:**
- Use search instead of scrolling long lists
- Filter data before viewing reports
- Archive old records periodically
- Run reports during off-peak hours
- Keep browser cache clear

### Troubleshooting Common Issues

**Issue: Can't delete patient**
- **Cause:** Patient has appointments or bills
- **Solution:** Delete appointments/bills first, or keep patient record

**Issue: Can't book appointment**
- **Cause:** Doctor already booked at that time
- **Solution:** Choose different time or different doctor

**Issue: Room showing as Occupied but no active admission**
- **Cause:** Admission not updated with discharge date
- **Solution:** Edit admission, add discharge date

**Issue: Bill total doesn't match**
- **Cause:** Auto-calculation error
- **Solution:** System auto-calculates, check individual charge entries

**Issue: Can't access page**
- **Cause:** Database connection issue
- **Solution:** Check if MySQL is running, verify `.env` settings

---

## Keyboard Shortcuts

**Navigation:**
- `Tab` - Move between form fields
- `Enter` - Submit form
- `Esc` - Close modal/dialog
- `Ctrl + F` - Browser find (search on page)

**Data Entry:**
- `Tab` - Next field
- `Shift + Tab` - Previous field
- `Space` - Select checkbox/radio
- `Arrow keys` - Navigate dropdown

---

## Getting Help

### Error Messages

The system provides clear error messages:
- **Red alerts** - Action failed, check requirements
- **Yellow warnings** - Caution, review before proceeding
- **Green success** - Action completed successfully

### Common Error Messages

**"Foreign key constraint fails"**
- Trying to delete record that's referenced elsewhere
- Solution: Delete dependent records first

**"Duplicate entry"**
- Trying to add record with existing unique value (email, phone, room number)
- Solution: Check for existing record or use different value

**"Cannot connect to database"**
- Database server not running or wrong credentials
- Solution: Check MySQL service, verify `.env` file

**"Invalid date format"**
- Date not in YYYY-MM-DD format
- Solution: Use correct format (e.g., 2026-12-01)

### Support Resources

📚 **Documentation:**
- README.md - Installation and setup
- SQL_EXAMPLES.md - Database query examples
- This manual - User guide

🔧 **Technical Support:**
- Check error messages in browser console (F12)
- Review Flask server logs in terminal
- Verify MySQL error logs

---

## Appendix

### Date Format Reference
- **YYYY-MM-DD** - 2026-12-01
- **HH:MM** - 14:30 (2:30 PM)

### Status Values Reference

**Appointment Status:**
- Scheduled
- Completed
- Cancelled

**Room Status:**
- Available
- Occupied

**Payment Status:**
- Paid
- Pending
- Partial

**Room Types:**
- General Ward
- Private Room
- ICU
- Emergency

### Sample Data Summary

If you loaded sample data, you have:
- 15 Patients (various ages and conditions)
- 15 Doctors (across 8 specializations)
- 8 Departments
- 16 Rooms (4 types)
- 15 Scheduled appointments
- 8 Active admissions
- 8 Bills (various payment statuses)

---

**Version:** 1.0  
**Last Updated:** December 2026  
**For:** Hospital Management System

---

**Quick Reference Card:**
```
🏥 Add Patient → Patients → Add New Patient
📅 Schedule → Appointments → Schedule Appointment
🛏️ Admit → Admissions → Add New Admission
💰 Bill → Bills → Generate Bill
📊 Reports → Reports → Select Report Type
🔍 Search → Use search box on any page
```

For technical issues, refer to README.md or check server logs.
