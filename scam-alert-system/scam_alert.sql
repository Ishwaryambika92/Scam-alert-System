-- ==========================================
-- DATABASE : Scam Alert System
-- ==========================================

CREATE DATABASE ScamAlertDB;

USE ScamAlertDB;

-- ==========================================
-- USERS TABLE
-- ==========================================

CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(15),
    password VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ==========================================
-- SCAM REPORTS TABLE
-- ==========================================

CREATE TABLE scam_reports (
    report_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    phone VARCHAR(15),
    company_name VARCHAR(100),
    scam_type VARCHAR(50),
    scam_date DATE,
    description TEXT,
    evidence VARCHAR(255),
    status ENUM('Pending','Verified','Rejected') DEFAULT 'Pending',
    reported_on TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ==========================================
-- CONTACT MESSAGES TABLE
-- ==========================================

CREATE TABLE contact_messages (
    message_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100),
    email VARCHAR(100),
    phone VARCHAR(15),
    subject VARCHAR(200),
    message TEXT,
    sent_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ==========================================
-- SAFETY TIPS TABLE
-- ==========================================

CREATE TABLE safety_tips (
    tip_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(100),
    description TEXT
);

-- ==========================================
-- ADMIN TABLE
-- ==========================================

CREATE TABLE admin (
    admin_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    password VARCHAR(255) NOT NULL
);

-- ==========================================
-- SAMPLE ADMIN
-- ==========================================

INSERT INTO admin (username, password)
VALUES
('admin', 'password123');

-- ==========================================
-- SAMPLE SAFETY TIPS
-- ==========================================

INSERT INTO safety_tips (title, description)
VALUES
('Never Pay Money',
'Legitimate companies never ask candidates to pay money for jobs.'),

('Verify Company',
'Always check the official company website before accepting any offer.'),

('Do Not Share OTP',
'Never share OTPs, passwords or banking details with recruiters.'),

('Check Email Address',
'Verify that recruiter emails use the official company domain.');

-- ==========================================
-- SAMPLE SCAM REPORTS
-- ==========================================

INSERT INTO scam_reports
(full_name,email,phone,company_name,scam_type,scam_date,description,status)

VALUES

('Aarav Sharma',
'aarav.sharma@email.com',
'9876543210',
'ABC Career Solutions',
'Fake Job Offer',
'2026-06-25',
'The recruiter asked for a registration fee before scheduling an interview.',
'Verified'),

('Priya Nair',
'priya.nair@email.com',
'9123456789',
'Bright Future Consultancy',
'Internship Scam',
'2026-06-24',
'The company demanded payment for internship training and stopped responding.',
'Pending'),

('Ranuil Verma',
'ranuil.verma@email.com',
'9988776655',
'Quick Jobs India',
'Call Scam',
'2026-06-20',
'Received repeated fake HR interview calls asking for bank details.',
'Verified');

-- ==========================================
-- SAMPLE CONTACT MESSAGES
-- ==========================================

INSERT INTO contact_messages
(full_name,email,phone,subject,message)

VALUES

('Ananya Gupta',
'ananya.gupta@email.com',
'9012345678',
'Suggestion',
'Please add a feature to search scam phone numbers.');

-- ==========================================
-- DISPLAY DATA
-- ==========================================

SELECT * FROM users;

SELECT * FROM scam_reports;

SELECT * FROM contact_messages;

SELECT * FROM safety_tips;

SELECT * FROM admin;