-- ✅ 5. Hospital Appointment & Doctor Tracker

CREATE DATABASE HospitalDB;
USE HospitalDB;

CREATE TABLE Doctors (
    doctor_id INT PRIMARY KEY,
    doctor_name VARCHAR(100),
    specialty VARCHAR(100)
);

CREATE TABLE Patients (
    patient_id INT PRIMARY KEY,
    patient_name VARCHAR(100)
);

CREATE TABLE Appointments (
    appointment_id INT PRIMARY KEY,
    doctor_id INT,
    patient_id INT,
    appointment_date DATE CHECK (appointment_date >= '2020-01-01'),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id),
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id)
);

INSERT INTO Doctors VALUES 
(1, 'Dr. Smith', 'Cardiology'),
(2, 'Dr. Adams', 'Neurology'),
(3, 'Dr. Baker', 'Dermatology');

INSERT INTO Patients VALUES 
(101, 'Alice'),
(102, 'Bob'),
(103, 'Charlie'),
(104, 'Diana');

INSERT INTO Appointments VALUES 
(1001, 1, 101, '2025-07-01'),
(1002, 1, 102, '2025-07-01'),
(1003, 2, 103, '2025-07-02'),
(1004, 3, 104, '2025-07-03'),
(1005, 1, 103, '2025-07-04');

SELECT a.appointment_id, d.doctor_name, d.specialty, a.appointment_date
FROM Appointments a
JOIN Doctors d ON a.doctor_id = d.doctor_id;

SELECT * 
FROM Patients 
WHERE patient_name LIKE '%a%';

SELECT doctor_id, COUNT(*) AS total_patients
FROM Appointments
GROUP BY doctor_id;

DELETE FROM Appointments 
WHERE appointment_id = 1004;

UPDATE Appointments 
SET appointment_date = '2025-07-06' 
WHERE appointment_id = 1003;
