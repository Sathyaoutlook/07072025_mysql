-- ✅ 13. Doctor Specialty Filter System

CREATE DATABASE ClinicDB;
USE ClinicDB;

CREATE TABLE Doctors (
    doctor_id INT PRIMARY KEY,
    doctor_name VARCHAR(100),
    specialty VARCHAR(100),
    is_available BOOLEAN
);

CREATE TABLE Patients (
    patient_id INT PRIMARY KEY,
    patient_name VARCHAR(100),
    doctor_id INT,
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id)
);

INSERT INTO Doctors VALUES 
(1, 'Dr. Smith', 'Cardiology', TRUE),
(2, 'Dr. Adams', 'Neurology', TRUE),
(3, 'Dr. Jane', 'Pediatrics', FALSE),
(4, 'Dr. Ray', 'Dermatology', TRUE);

INSERT INTO Patients VALUES 
(101, 'Alice', 1),
(102, 'Bob', 1),
(103, 'Charlie', 2),
(104, 'David', 2),
(105, 'Eva', 2),
(106, 'Frank', 4);

SELECT * FROM Doctors 
WHERE specialty LIKE '%ology%';

SELECT doctor_id, COUNT(*) AS patient_count
FROM Patients
GROUP BY doctor_id;

SELECT doctor_id
FROM Patients
GROUP BY doctor_id
HAVING COUNT(*) > 2;

START TRANSACTION;

UPDATE Doctors SET is_available = FALSE WHERE doctor_id = 2;
UPDATE Doctors SET is_available = TRUE WHERE doctor_id = 3;

COMMIT;
