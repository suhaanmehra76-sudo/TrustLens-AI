CREATE DATABASE trustlens_ai;
USE trustlens_ai;
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    password VARCHAR(255)
);
CREATE TABLE analysis (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    message TEXT,
    trust_score INT,
    result VARCHAR(20),
    analysis_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id)
);
DESCRIBE users;
DESCRIBE analysis;
INSERT INTO users (name, email, password)
VALUES ('Sneha', 'sneha@gmail.com', '123456');
INSERT INTO analysis (user_id, message, trust_score, result)
VALUES (1, 'Congratulations! You won ₹50,000. Click here.', 20, 'Scam');
SELECT * FROM users;
SELECT * FROM analysis;


