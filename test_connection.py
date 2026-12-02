"""
Database Connection Test Script
Run this to diagnose MySQL connection issues
"""

import mysql.connector
from mysql.connector import Error
from config import Config
import os

print("=" * 70)
print("MYSQL CONNECTION DIAGNOSTIC TEST")
print("=" * 70)

# Check .env file
print("\n1. Checking .env file...")
env_path = os.path.join(os.path.dirname(__file__), '.env')
if os.path.exists(env_path):
    print("   ✓ .env file exists")
    with open(env_path, 'r') as f:
        content = f.read()
        if 'your_mysql_password_here' in content:
            print("   ✗ ERROR: .env still has placeholder password!")
            print("   → Open .env file and set your actual MySQL password")
        else:
            print("   ✓ Password appears to be set")
else:
    print("   ✗ .env file not found!")

# Display configuration
print("\n2. Database Configuration:")
print(f"   Host: {Config.DB_CONFIG['host']}")
print(f"   User: {Config.DB_CONFIG['user']}")
print(f"   Database: {Config.DB_CONFIG['database']}")
print(f"   Port: {Config.DB_CONFIG['port']}")
password_set = Config.DB_CONFIG.get('password', '')
if password_set:
    print(f"   Password: {'*' * len(password_set)} (length: {len(password_set)})")
else:
    print("   Password: (empty) ✗")

# Test MySQL connection without database
print("\n3. Testing MySQL server connection (without database)...")
try:
    test_config = {
        'host': Config.DB_CONFIG['host'],
        'user': Config.DB_CONFIG['user'],
        'password': Config.DB_CONFIG['password'],
        'port': Config.DB_CONFIG['port']
    }
    conn = mysql.connector.connect(**test_config)
    print("   ✓ MySQL server is reachable")
    print(f"   ✓ Authentication successful for user '{Config.DB_CONFIG['user']}'")
    conn.close()
except Error as e:
    print(f"   ✗ Connection failed: {e}")
    print("\n   Possible solutions:")
    print("   - Check if MySQL service is running")
    print("   - Verify your MySQL password in .env file")
    print("   - Try logging in with: mysql -u root -p")
    exit(1)

# Test connection with database
print("\n4. Testing connection to database '{}'...".format(Config.DB_CONFIG['database']))
try:
    conn = mysql.connector.connect(**Config.DB_CONFIG)
    print("   ✓ Successfully connected to database!")
    
    # Check if tables exist
    cursor = conn.cursor()
    cursor.execute("SHOW TABLES")
    tables = cursor.fetchall()
    
    expected_tables = ['DEPARTMENT', 'STUDENT', 'FACULTY', 'COURSE', 'ENROLLMENT', 'ATTENDANCE']
    found_tables = [table[0] for table in tables]
    
    print(f"\n5. Checking database tables...")
    print(f"   Found {len(found_tables)} tables: {', '.join(found_tables)}")
    
    missing_tables = [t for t in expected_tables if t not in found_tables]
    if missing_tables:
        print(f"   ✗ Missing tables: {', '.join(missing_tables)}")
        print("\n   → Run the database setup script:")
        print("     mysql -u root -p < database/run_all_scripts.sql")
    else:
        print("   ✓ All required tables exist!")
    
    # Check sample data
    cursor.execute("SELECT COUNT(*) FROM STUDENT")
    student_count = cursor.fetchone()[0]
    cursor.execute("SELECT COUNT(*) FROM DEPARTMENT")
    dept_count = cursor.fetchone()[0]
    
    print(f"\n6. Sample data check:")
    print(f"   Students: {student_count}")
    print(f"   Departments: {dept_count}")
    
    if student_count == 0 or dept_count == 0:
        print("   ⚠ No sample data found!")
        print("   → Run: mysql -u root -p < database/sample_data.sql")
    else:
        print("   ✓ Sample data exists!")
    
    cursor.close()
    conn.close()
    
except Error as e:
    print(f"   ✗ Database connection failed: {e}")
    
    if "Unknown database" in str(e):
        print("\n   → Database doesn't exist! Create it by running:")
        print("     mysql -u root -p < database/student_management.sql")
    exit(1)

print("\n" + "=" * 70)
print("✓ ALL CHECKS PASSED!")
print("=" * 70)
print("\nYour database is configured correctly.")
print("You can now run: python app.py")
print("=" * 70)
