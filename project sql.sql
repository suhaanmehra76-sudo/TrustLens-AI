CREATE DATABASE trustlens_ai;
USE trustlens_ai;


CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(15),
    password VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


CREATE TABLE admins (
    admin_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    role VARCHAR(50) DEFAULT 'Admin'
);

CREATE TABLE sms_analysis (
    sms_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    message TEXT NOT NULL,
    prediction VARCHAR(20),
    trust_score DECIMAL(5,2),
    risk_level VARCHAR(20),
    explanation TEXT,
    scan_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);


CREATE TABLE whatsapp_analysis (
    whatsapp_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    message TEXT NOT NULL,
    prediction VARCHAR(20),
    trust_score DECIMAL(5,2),
    risk_level VARCHAR(20),
    explanation TEXT,
    scan_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);


CREATE TABLE email_analysis (
    email_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    subject VARCHAR(255),
    email_text TEXT NOT NULL,
    prediction VARCHAR(20),
    trust_score DECIMAL(5,2),
    risk_level VARCHAR(20),
    explanation TEXT,
    scan_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);


CREATE TABLE url_analysis (
    url_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    url VARCHAR(500) NOT NULL,
    prediction VARCHAR(20),
    trust_score DECIMAL(5,2),
    risk_level VARCHAR(20),
    explanation TEXT,
    scan_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
    );

CREATE TABLE call_analysis (
    call_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    transcript TEXT NOT NULL,
    prediction VARCHAR(20),
    trust_score DECIMAL(5,2),
    risk_level VARCHAR(20),
    explanation TEXT,
    scan_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);
CREATE TABLE scan_history (
    history_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    scan_type VARCHAR(50),
    prediction VARCHAR(20),
    trust_score DECIMAL(5,2),
    risk_level VARCHAR(20),
    scan_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);


CREATE TABLE feedback (
    feedback_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    feedback TEXT,
    rating INT CHECK (rating BETWEEN 1 AND 5),
    date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);


CREATE TABLE activity_logs (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    activity VARCHAR(255),
    login_time DATETIME,
    logout_time DATETIME,
    ip_address VARCHAR(45),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

SHOW tables;