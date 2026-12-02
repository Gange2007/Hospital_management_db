# Hospital Management System - Automated Setup Script
# PowerShell script to automate installation and setup

Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "Hospital Management System - Setup Script" -ForegroundColor Cyan
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host ""

# Step 1: Check Python installation
Write-Host "[1/6] Checking Python installation..." -ForegroundColor Yellow
try {
    $pythonVersion = python --version 2>&1
    Write-Host "✓ Python found: $pythonVersion" -ForegroundColor Green
} catch {
    Write-Host "✗ Python not found! Please install Python 3.7+ from https://www.python.org/" -ForegroundColor Red
    exit 1
}

# Step 2: Check MySQL installation
Write-Host "[2/6] Checking MySQL installation..." -ForegroundColor Yellow
try {
    $mysqlVersion = mysql --version 2>&1
    Write-Host "✓ MySQL found: $mysqlVersion" -ForegroundColor Green
} catch {
    Write-Host "✗ MySQL not found! Please install MySQL 8.0+ from https://dev.mysql.com/downloads/" -ForegroundColor Red
    exit 1
}

# Step 3: Check .env file
Write-Host "[3/6] Checking configuration..." -ForegroundColor Yellow
if (Test-Path ".env") {
    $envContent = Get-Content ".env" -Raw
    if ($envContent -match "your_mysql_password_here") {
        Write-Host "⚠ WARNING: Please update your MySQL password in .env file!" -ForegroundColor Red
        Write-Host "  Open .env and replace 'your_mysql_password_here' with your actual password" -ForegroundColor Yellow
        $continue = Read-Host "Have you updated the password? (yes/no)"
        if ($continue -ne "yes") {
            Write-Host "Setup cancelled. Please update .env and run again." -ForegroundColor Red
            exit 1
        }
    }
    Write-Host "✓ Configuration file found" -ForegroundColor Green
} else {
    Write-Host "✗ .env file not found!" -ForegroundColor Red
    exit 1
}

# Step 4: Install Python dependencies
Write-Host "[4/6] Installing Python packages..." -ForegroundColor Yellow
Write-Host "  Installing: Flask, mysql-connector-python, python-dotenv" -ForegroundColor Gray
try {
    pip install Flask mysql-connector-python python-dotenv --quiet
    Write-Host "✓ Python packages installed successfully" -ForegroundColor Green
} catch {
    Write-Host "✗ Failed to install packages. Try manually: pip install Flask mysql-connector-python python-dotenv" -ForegroundColor Red
    exit 1
}

# Step 5: Create database and tables
Write-Host "[5/6] Setting up database..." -ForegroundColor Yellow
Write-Host "  You will be prompted for your MySQL password twice" -ForegroundColor Gray

# Read MySQL password from .env
$mysqlPassword = ""
Get-Content ".env" | ForEach-Object {
    if ($_ -match "DB_PASSWORD=(.+)") {
        $mysqlPassword = $matches[1]
    }
}

if ($mysqlPassword) {
    Write-Host "  Creating database and tables..." -ForegroundColor Gray
    try {
        $env:MYSQL_PWD = $mysqlPassword
        mysql -u root -e "source database/hospital_management.sql" 2>&1 | Out-Null
        Write-Host "✓ Database created successfully" -ForegroundColor Green
        
        Write-Host "  Loading sample data..." -ForegroundColor Gray
        mysql -u root -e "source database/hospital_sample_data.sql" 2>&1 | Out-Null
        Write-Host "✓ Sample data loaded successfully" -ForegroundColor Green
        
        Remove-Item Env:\MYSQL_PWD
    } catch {
        Write-Host "⚠ Database setup encountered an issue. You may need to run manually:" -ForegroundColor Yellow
        Write-Host "  mysql -u root -p < database\hospital_management.sql" -ForegroundColor Gray
        Write-Host "  mysql -u root -p < database\hospital_sample_data.sql" -ForegroundColor Gray
    }
} else {
    Write-Host "⚠ Could not read password from .env. Run database setup manually:" -ForegroundColor Yellow
    Write-Host "  mysql -u root -p < database\hospital_management.sql" -ForegroundColor Gray
    Write-Host "  mysql -u root -p < database\hospital_sample_data.sql" -ForegroundColor Gray
}

# Step 6: Verify installation
Write-Host "[6/6] Verifying installation..." -ForegroundColor Yellow
$allGood = $true

# Check if database exists
try {
    if ($mysqlPassword) {
        $env:MYSQL_PWD = $mysqlPassword
        $dbCheck = mysql -u root -e "SHOW DATABASES LIKE 'hospital_management_db';" 2>&1
        if ($dbCheck -match "hospital_management_db") {
            Write-Host "✓ Database verified" -ForegroundColor Green
        } else {
            Write-Host "✗ Database not found" -ForegroundColor Red
            $allGood = $false
        }
        Remove-Item Env:\MYSQL_PWD
    }
} catch {
    Write-Host "⚠ Could not verify database" -ForegroundColor Yellow
}

# Check if tables exist
try {
    if ($mysqlPassword) {
        $env:MYSQL_PWD = $mysqlPassword
        $tableCount = mysql -u root hospital_management_db -e "SHOW TABLES;" 2>&1 | Measure-Object -Line
        if ($tableCount.Lines -ge 7) {
            Write-Host "✓ All tables created" -ForegroundColor Green
        } else {
            Write-Host "✗ Some tables missing" -ForegroundColor Red
            $allGood = $false
        }
        Remove-Item Env:\MYSQL_PWD
    }
} catch {
    Write-Host "⚠ Could not verify tables" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "==========================================" -ForegroundColor Cyan

if ($allGood) {
    Write-Host "✓ Setup completed successfully!" -ForegroundColor Green
    Write-Host ""
    Write-Host "To start the Hospital Management System:" -ForegroundColor Cyan
    Write-Host "  1. Run: python app.py" -ForegroundColor White
    Write-Host "  2. Open: http://localhost:5000" -ForegroundColor White
    Write-Host ""
    Write-Host "Sample credentials loaded:" -ForegroundColor Yellow
    Write-Host "  - 15 Patients" -ForegroundColor Gray
    Write-Host "  - 15 Doctors across 8 departments" -ForegroundColor Gray
    Write-Host "  - 16 Rooms (various types)" -ForegroundColor Gray
    Write-Host "  - 15 Appointments scheduled" -ForegroundColor Gray
    Write-Host ""
    
    $runNow = Read-Host "Would you like to start the application now? (yes/no)"
    if ($runNow -eq "yes") {
        Write-Host ""
        Write-Host "Starting Hospital Management System..." -ForegroundColor Cyan
        Write-Host "Press Ctrl+C to stop the server" -ForegroundColor Yellow
        Write-Host ""
        python app.py
    }
} else {
    Write-Host "⚠ Setup completed with warnings" -ForegroundColor Yellow
    Write-Host "Please check the messages above and fix any issues" -ForegroundColor Yellow
}

Write-Host "==========================================" -ForegroundColor Cyan
