/**
 * Hospital Management System - JavaScript
 * DBMS Mini Project
 */

// Auto-hide flash messages after 5 seconds
document.addEventListener('DOMContentLoaded', function() {
    // Flash message auto-hide
    const flashMessages = document.querySelectorAll('.alert');
    flashMessages.forEach(function(message) {
        setTimeout(function() {
            message.style.transition = 'opacity 0.5s ease';
            message.style.opacity = '0';
            setTimeout(function() {
                message.remove();
            }, 500);
        }, 5000);
    });
    
    // Form validation for dates
    const dateInputs = document.querySelectorAll('input[type="date"]');
    const today = new Date().toISOString().split('T')[0];
    
    dateInputs.forEach(input => {
        // Set max date for date of birth (must be in the past)
        if (input.id === 'date_of_birth') {
            input.max = today;
        }
        // Set default value for appointment/admission/bill dates if empty
        if (input.id === 'appointment_date' || input.id === 'admission_date' || input.id === 'bill_date') {
            if (!input.value) {
                input.value = today;
            }
        }
    });
    
    // Confirm delete operations
    const deleteLinks = document.querySelectorAll('a[href*="delete"]');
    deleteLinks.forEach(link => {
        if (!link.onclick) {
            link.addEventListener('click', function(e) {
                if (!confirm('Are you sure you want to delete this record?')) {
                    e.preventDefault();
                    return false;
                }
            });
        }
    });
    
    // Active nav link highlighting
    const currentPath = window.location.pathname;
    const navLinks = document.querySelectorAll('.nav-link');
    
    navLinks.forEach(link => {
        if (link.getAttribute('href') === currentPath) {
            link.classList.add('active');
        }
    });
    
    // Auto-focus first input in forms
    const firstInput = document.querySelector('.form-container input:not([type="hidden"]):not([readonly])');
    if (firstInput) {
        firstInput.focus();
    }
});

// Search functionality enhancement
function searchTable(inputId, tableId) {
    const input = document.getElementById(inputId);
    const table = document.getElementById(tableId);
    
    if (!input || !table) return;
    
    input.addEventListener('keyup', function() {
        const filter = input.value.toLowerCase();
        const rows = table.getElementsByTagName('tr');
        
        for (let i = 1; i < rows.length; i++) { // Skip header row
            const row = rows[i];
            const text = row.textContent.toLowerCase();
            
            if (text.includes(filter)) {
                row.style.display = '';
            } else {
                row.style.display = 'none';
            }
        }
    });
}

// Print report functionality
function printReport() {
    window.print();
}

// Export table to CSV (basic implementation)
function exportTableToCSV(filename) {
    const table = document.querySelector('table');
    if (!table) return;
    
    let csv = [];
    const rows = table.querySelectorAll('tr');
    
    rows.forEach(row => {
        const cols = row.querySelectorAll('td, th');
        const csvRow = [];
        cols.forEach(col => {
            csvRow.push(col.textContent);
        });
        csv.push(csvRow.join(','));
    });
    
    const csvContent = csv.join('\n');
    const blob = new Blob([csvContent], { type: 'text/csv' });
    const url = window.URL.createObjectURL(blob);
    const a = document.createElement('a');
    a.href = url;
    a.download = filename || 'report.csv';
    a.click();
    window.URL.revokeObjectURL(url);
}

// Console welcome message
console.log('%cHospital Management System', 'font-size: 20px; font-weight: bold; color: #2563eb;');
console.log('%cDBMS Mini Project - 5th Semester B.Tech CSE', 'font-size: 12px; color: #64748b;');
console.log('%cBuilt with Flask + MySQL + HTML/CSS/JS', 'font-size: 10px; color: #10b981;');
