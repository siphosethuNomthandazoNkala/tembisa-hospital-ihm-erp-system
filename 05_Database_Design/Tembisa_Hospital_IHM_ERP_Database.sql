CREATE DATABASE Tembisa_Hospital_IHM_ERP;

USE Tembisa_Hospital_IHM_ERP;

CREATE TABLE Department (
    department_id INT AUTO_INCREMENT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    description VARCHAR(255),
    location VARCHAR(100)
);
SHOW TABLES;

CREATE TABLE User (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    role VARCHAR(20) NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    contact_no VARCHAR(15),
    email VARCHAR(100),
    department_id INT,
    FOREIGN KEY (department_id)
        REFERENCES Department(department_id)
);

CREATE TABLE Patient (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    date_of_birth DATE,
    gender VARCHAR(20),
    contact_no VARCHAR(15),
    address VARCHAR(255),
    medical_aid_no VARCHAR(50)
);

CREATE TABLE Appointment (
    appointment_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NOT NULL,
    department_id INT NOT NULL,
    user_id INT NOT NULL,
    appointment_date DATE NOT NULL,
    appointment_time TIME NOT NULL,
    status VARCHAR(20) NOT NULL,
    reason VARCHAR(255),
    FOREIGN KEY (patient_id)
        REFERENCES Patient(patient_id),
    FOREIGN KEY (department_id)
        REFERENCES Department(department_id),
    FOREIGN KEY (user_id)
        REFERENCES User(user_id)
);

CREATE TABLE Medical_Record (
    record_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NOT NULL,
    appointment_id INT,
    diagnosis VARCHAR(255),
    treatment VARCHAR(255),
    record_date DATE NOT NULL,
    notes VARCHAR(500),
    FOREIGN KEY (patient_id)
        REFERENCES Patient(patient_id),
    FOREIGN KEY (appointment_id)
        REFERENCES Appointment(appointment_id)
);


CREATE TABLE Prescription (
    prescription_id INT AUTO_INCREMENT PRIMARY KEY,
    record_id INT NOT NULL,
    medication VARCHAR(100) NOT NULL,
    dosage VARCHAR(50) NOT NULL,
    frequency VARCHAR(50),
    duration VARCHAR(50),
    issue_date DATE NOT NULL,
    FOREIGN KEY (record_id)
        REFERENCES Medical_Record(record_id)
);


USE Tembisa_Hospital_IHM_ERP;

SHOW TABLES;


INSERT INTO Department
(department_name, description, location)
VALUES
('Emergency', 'Emergency medical services', 'Block A'),
('Outpatient', 'Outpatient consultations', 'Block B'),
('Pharmacy', 'Medication dispensing services', 'Block C'),
('Maternity', 'Maternity and maternal care', 'Block D'),
('Paediatrics', 'Child healthcare services', 'Block E');


SELECT * FROM Department;


INSERT INTO User
(username, password_hash, role, full_name, contact_no, email, department_id)
VALUES
('reception01', 'DEMO_HASH_001', 'Receptionist', 'Lerato Mokoena', '0711111111', 'lerato.demo@example.com', 1),
('doctor01', 'DEMO_HASH_002', 'Doctor', 'Thabo Nkosi', '0722222222', 'thabo.demo@example.com', 2),
('nurse01', 'DEMO_HASH_003', 'Nurse', 'Nomsa Dlamini', '0733333333', 'nomsa.demo@example.com', 4),
('pharmacy01', 'DEMO_HASH_004', 'Pharmacist', 'Ayanda Khumalo', '0744444444', 'ayanda.demo@example.com', 3),
('admin01', 'DEMO_HASH_005', 'Administrator', 'Sibusiso Ndlovu', '0755555555', 'sibusiso.demo@example.com', 1);


SELECT * FROM User;

INSERT INTO Patient
(full_name, date_of_birth, gender, contact_no, address, medical_aid_no)
VALUES
('Demo Patient One', '1995-04-12', 'Female', '0700000001', 'Mbombela', 'DEMO-MED-001'),
('Demo Patient Two', '1988-09-23', 'Male', '0700000002', 'Pretoria', 'DEMO-MED-002'),
('Demo Patient Three', '2001-01-05', 'Female', '0700000003', 'Tembisa', NULL);

SELECT * FROM Patient;

SELECT patient_id, full_name FROM Patient;

SELECT department_id, department_name FROM Department;

SELECT user_id, username, role, department_id FROM User;

INSERT INTO Appointment
(patient_id, department_id, user_id, appointment_date, appointment_time, status, reason)
VALUES
(1, 2, 2, '2026-12-17', '09:00:00', 'Scheduled', 'General consultation'),
(2, 1, 1, '2026-12-17', '10:30:00', 'Scheduled', 'Emergency assessment'),
(3, 4, 3, '2026-12-18', '11:00:00', 'Completed', 'Maternity consultation'),
(1, 3, 4, '2026-12-19', '14:00:00', 'Scheduled', 'Medication review'),
(2, 5, 2, '2026-12-20', '08:30:00', 'Cancelled', 'Paediatric consultation');

SELECT * FROM Appointment;

INSERT INTO Medical_Record
(patient_id, appointment_id, diagnosis, treatment, record_date, notes)
VALUES
(1, 1, 'Common cold', 'Rest and fluids', '2026-12-17', 'Demo medical record'),
(2, 2, 'Minor injury', 'Wound cleaning and dressing', '2026-12-17', 'Demo medical record'),
(3, 3, 'Routine maternity check', 'Routine antenatal care', '2026-12-18', 'Demo medical record'),
(1, 4, 'Follow-up consultation', 'Medication review', '2026-12-19', 'Demo medical record');

SELECT * FROM Medical_Record;

INSERT INTO Prescription
(record_id, medication, dosage, frequency, duration, issue_date)
VALUES
(1, 'Demo Medication A', '500 mg', 'Twice daily', '5 days', '2026-12-17'),
(2, 'Demo Medication B', '250 mg', 'Once daily', '3 days', '2026-12-17'),
(3, 'Demo Medication C', '1 tablet', 'Once daily', '30 days', '2026-12-18'),
(4, 'Demo Medication D', '10 mg', 'Once daily', '7 days', '2026-12-19');

SELECT * FROM Prescription;
SELECT * FROM Patient;
SELECT full_name, date_of_birth, gender
FROM Patient;

SELECT *
FROM Patient
WHERE patient_id = 1;

SELECT full_name, gender
FROM Patient
WHERE gender = 'Female';

SELECT *
FROM Patient
WHERE address = 'Tembisa';

SELECT *
FROM Patient
ORDER BY full_name ASC;

SELECT *
FROM Patient
ORDER BY full_name DESC;

SELECT *
FROM Appointment
ORDER BY appointment_date ASC;

SELECT
    Patient.full_name,
    Appointment.appointment_date,
    Appointment.appointment_time,
    Appointment.status
FROM Patient
INNER JOIN Appointment
ON Patient.patient_id = Appointment.patient_id;

SELECT
    Patient.full_name,
    Department.department_name,
    Appointment.appointment_date,
    Appointment.status
FROM Appointment
INNER JOIN Patient
ON Appointment.patient_id = Patient.patient_id
INNER JOIN Department
ON Appointment.department_id = Department.department_id;

SELECT
    Patient.full_name AS Patient_Name,
    Department.department_name AS Department,
    User.full_name AS Staff_Member,
    User.role AS Staff_Role,
    Appointment.appointment_date AS Appointment_Date,
    Appointment.appointment_time AS Appointment_Time,
    Appointment.status AS Appointment_Status
FROM Appointment
INNER JOIN Patient
    ON Appointment.patient_id = Patient.patient_id
INNER JOIN Department
    ON Appointment.department_id = Department.department_id
INNER JOIN User
    ON Appointment.user_id = User.user_id;
    
    SELECT
    Department.department_name,
    COUNT(Appointment.appointment_id) AS Total_Appointments
FROM Department
LEFT JOIN Appointment
    ON Department.department_id = Appointment.department_id
GROUP BY Department.department_name;

SELECT
    status,
    COUNT(*) AS Total
FROM Appointment
GROUP BY status;

SELECT COUNT(*) AS Total_Patients
FROM Patient;

SELECT COUNT(*) AS Total_Appointments
FROM Appointment;

SELECT MAX(appointment_date) AS Latest_Appointment
FROM Appointment;

SELECT MIN(appointment_date) AS Earliest_Appointment
FROM Appointment;

SELECT *
FROM Patient
WHERE full_name LIKE '%Demo%';

SELECT *
FROM Department
WHERE department_name LIKE 'P%';

SELECT *
FROM Appointment
WHERE appointment_date
BETWEEN '2026-12-17' AND '2026-12-19';

SELECT *
FROM Appointment
WHERE status = 'Scheduled'
ORDER BY appointment_date ASC;

SELECT *
FROM Patient
WHERE patient_id IN (
    SELECT patient_id
    FROM Appointment
);

SELECT *
FROM Appointment
WHERE department_id = (
    SELECT department_id
    FROM Department
    WHERE department_name = 'Outpatient'
);

SELECT *
FROM Patient
WHERE patient_id IN (
    SELECT patient_id
    FROM Medical_Record
);

SHOW TABLES;

SELECT
    Patient.full_name,
    Medical_Record.diagnosis,
    Prescription.medication,
    Prescription.dosage,
    Prescription.frequency
FROM Patient
INNER JOIN Medical_Record
    ON Patient.patient_id = Medical_Record.patient_id
INNER JOIN Prescription
    ON Medical_Record.record_id = Prescription.record_id;
    
    SELECT
    Patient.full_name,
    Department.department_name,
    Appointment.status
FROM Appointment
INNER JOIN Patient
    ON Appointment.patient_id = Patient.patient_id
INNER JOIN Department
    ON Appointment.department_id = Department.department_id;