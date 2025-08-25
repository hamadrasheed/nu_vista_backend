-- create database
CREATE DATABASE IF NOT EXISTS vista
  CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE vista;

-- clinics table
CREATE TABLE IF NOT EXISTS clinics (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(120) NOT NULL,
  specialty ENUM('Dermatology','Endocrinology/Diabetes') NOT NULL,
  postcode VARCHAR(10) NOT NULL,
  address VARCHAR(255) NOT NULL,
  phone VARCHAR(30),
  next_available DATETIME NOT NULL
);

-- simple appointments table
CREATE TABLE IF NOT EXISTS appointments (
  id INT AUTO_INCREMENT PRIMARY KEY,
  clinic_id INT NOT NULL,
  patient_sender VARCHAR(64) NOT NULL,
  appt_time DATETIME NOT NULL,
  booked_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  notes TEXT,
  FOREIGN KEY (clinic_id) REFERENCES clinics(id)
);

-- seed sample UK-ish data (mix of cities)
INSERT INTO clinics (name, specialty, postcode, address, phone, next_available) VALUES
('Newcastle Skin Clinic', 'Dermatology', 'NE1 4LP', '12 Grey St, Newcastle', '+44 191 000 0001', DATE_ADD(NOW(), INTERVAL 2 DAY)),
('Tyne Endocrine Centre', 'Endocrinology/Diabetes', 'NE2 3AB', '21 Jesmond Rd, Newcastle', '+44 191 000 0002', DATE_ADD(NOW(), INTERVAL 3 DAY)),
('City Dermatology', 'Dermatology', 'E1 6AN', '45 Brick Ln, London', '+44 20 0000 0003', DATE_ADD(NOW(), INTERVAL 1 DAY)),
('Whitechapel Diabetes Clinic', 'Endocrinology/Diabetes', 'E1 2BT', 'Royal London vicinity, London', '+44 20 0000 0004', DATE_ADD(NOW(), INTERVAL 1 DAY)),
('Manchester Derm Hub', 'Dermatology', 'M1 1AE', 'Piccadilly, Manchester', '+44 161 000 0005', DATE_ADD(NOW(), INTERVAL 4 DAY)),
('Manchester EndoCare', 'Endocrinology/Diabetes', 'M2 5DB', 'Deansgate, Manchester', '+44 161 000 0006', DATE_ADD(NOW(), INTERVAL 2 DAY)),
('Westminster Skin Centre', 'Dermatology', 'SW1A 1AA', 'Parliament Sq, London', '+44 20 0000 0007', DATE_ADD(NOW(), INTERVAL 5 DAY));
