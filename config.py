"""
Configuration file for Hospital Management System
Loads environment variables for database connection and Flask settings
"""

import os
from dotenv import load_dotenv

# Load environment variables from .env file
load_dotenv()

class Config:
    """Application configuration class"""
    
    # Flask Configuration
    SECRET_KEY = os.getenv('SECRET_KEY', 'dev-secret-key-change-in-production')
    
    # Database Configuration
    DB_CONFIG = {
        'host': os.getenv('DB_HOST', 'localhost'),
        'user': os.getenv('DB_USER', 'root'),
        'password': os.getenv('DB_PASSWORD', ''),
        'database': os.getenv('DB_NAME', 'hospital_management_db'),
        'port': int(os.getenv('DB_PORT', 3306)),
        'autocommit': False,
        'raise_on_warnings': False,  # Changed to False for production
        'connection_timeout': 10,
        'pool_size': 5,
        'pool_name': 'hospital_pool'
    }
    
    # Application Settings
    DEBUG = os.getenv('FLASK_ENV', 'development') == 'development'
    TESTING = False
    
    # Production Settings
    ENV = os.getenv('FLASK_ENV', 'development')
    
    # Session Configuration
    SESSION_COOKIE_SECURE = os.getenv('FLASK_ENV') == 'production'
    SESSION_COOKIE_HTTPONLY = True
    SESSION_COOKIE_SAMESITE = 'Lax'
