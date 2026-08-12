-- Database Setup for Employee Leave Management System

CREATE DATABASE IF NOT EXISTS leave_management_db;
USE leave_management_db;

-- 1. users Table
CREATE TABLE IF NOT EXISTS users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL, -- Stored as BCrypt hash
    role ENUM('ADMIN', 'EMPLOYEE') NOT NULL DEFAULT 'EMPLOYEE',
    department VARCHAR(50) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. leave_types Table
CREATE TABLE IF NOT EXISTS leave_types (
    leave_type_id INT PRIMARY KEY,
    type_name VARCHAR(50) NOT NULL,
    max_days_per_year INT NOT NULL
);

-- 3. leave_requests Table
CREATE TABLE IF NOT EXISTS leave_requests (
    leave_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    leave_type_id INT NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    reason TEXT NOT NULL,
    status ENUM('PENDING', 'APPROVED', 'REJECTED') NOT NULL DEFAULT 'PENDING',
    applied_on TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    reviewed_by INT NULL,
    reviewed_on TIMESTAMP NULL,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (leave_type_id) REFERENCES leave_types(leave_type_id),
    FOREIGN KEY (reviewed_by) REFERENCES users(user_id) ON DELETE SET NULL
);

-- Seed Initial Leave Types
INSERT INTO leave_types (leave_type_id, type_name, max_days_per_year) VALUES
(1, 'Sick Leave', 12),
(2, 'Casual Leave', 15),
(3, 'Earned Leave', 20)
ON DUPLICATE KEY UPDATE type_name=VALUES(type_name), max_days_per_year=VALUES(max_days_per_year);

-- Seed Default Admin User
-- Password: 'admin123'
INSERT INTO users (full_name, email, password, role, department) VALUES
('System Administrator', 'admin@lms.com', '$2a$10$6rlA3cTZ6Dh1UXQxoU6NGu3nowJtLHVaJK.h3jCY9gtf7hYm7tcFC', 'ADMIN', 'IT Operations')
ON DUPLICATE KEY UPDATE full_name=VALUES(full_name), password=VALUES(password), role=VALUES(role), department=VALUES(department);

-- Seed Default Employee Users
-- Password: 'emp123'
INSERT INTO users (full_name, email, password, role, department) VALUES
('Jane Doe', 'jane@lms.com', '$2a$10$HjG1L2g0k7l59.z/XyU.uO4XfE/hR9b06yQc2vA4Jb9WfT4NqZq2C', 'EMPLOYEE', 'Engineering'),
('John Smith', 'john@lms.com', '$2a$10$HjG1L2g0k7l59.z/XyU.uO4XfE/hR9b06yQc2vA4Jb9WfT4NqZq2C', 'EMPLOYEE', 'Human Resources')
ON DUPLICATE KEY UPDATE full_name=VALUES(full_name), password=VALUES(password), role=VALUES(role), department=VALUES(department);

-- Seed Sample Leave Requests
-- 1. Jane applied for sick leave (already approved)
INSERT INTO leave_requests (user_id, leave_type_id, start_date, end_date, reason, status, reviewed_by, reviewed_on)
SELECT u.user_id, 1, DATE_SUB(CURDATE(), INTERVAL 5 DAY), DATE_SUB(CURDATE(), INTERVAL 4 DAY), 'Recovering from mild seasonal flu', 'APPROVED', a.user_id, NOW()
FROM users u, users a
WHERE u.email = 'jane@lms.com' AND a.email = 'admin@lms.com'
LIMIT 1;

-- 2. John applied for casual leave (pending review)
INSERT INTO leave_requests (user_id, leave_type_id, start_date, end_date, reason, status)
SELECT u.user_id, 2, DATE_ADD(CURDATE(), INTERVAL 2 DAY), DATE_ADD(CURDATE(), INTERVAL 4 DAY), 'Attending sister\'s wedding ceremony' , 'PENDING'
FROM users u
WHERE u.email = 'john@lms.com'
LIMIT 1;
