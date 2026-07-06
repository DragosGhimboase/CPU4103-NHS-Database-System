DROP DATABASE IF EXISTS NHS_Database;
CREATE DATABASE NHS_Database;
USE NHS_Database;

CREATE TABLE Patient (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(255) NOT NULL,
    last_name VARCHAR(255) NOT NULL,
    address VARCHAR(255),
    date_of_birth DATE,
    phone_number VARCHAR(255),
    email VARCHAR(255),
    password_hash VARCHAR(255)
);

CREATE TABLE Doctor (
    doctor_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(255) NOT NULL,
    last_name VARCHAR(255) NOT NULL,
    specialty VARCHAR(255),
    phone_number VARCHAR(255),
    email VARCHAR(255)
);

CREATE TABLE Clinic (
    clinic_id INT AUTO_INCREMENT PRIMARY KEY,
    clinic_name VARCHAR(255) NOT NULL,
    address VARCHAR(255),
    phone_number VARCHAR(255)
);

CREATE TABLE Appointment (
    appointment_id INT AUTO_INCREMENT PRIMARY KEY,
    appointment_date DATE NOT NULL,
    appointment_time TIME NOT NULL,
    notes TEXT,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    clinic_id INT NOT NULL,
    FOREIGN KEY (patient_id) REFERENCES Patient(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctor(doctor_id),
    FOREIGN KEY (clinic_id) REFERENCES Clinic(clinic_id)
);

CREATE TABLE Medication (
    medication_id INT AUTO_INCREMENT PRIMARY KEY,
    medication_name VARCHAR(255) NOT NULL,
    dosage VARCHAR(255)
);

CREATE TABLE Prescription (
    prescription_id INT AUTO_INCREMENT PRIMARY KEY,
    appointment_id INT NOT NULL,
    medication_id INT NOT NULL,
    FOREIGN KEY (appointment_id) REFERENCES Appointment(appointment_id),
    FOREIGN KEY (medication_id) REFERENCES Medication(medication_id)
);
INSERT INTO Patient (first_name, last_name, address, date_of_birth, phone_number, email, password_hash)
VALUES
('John', 'Smith', '123 Hill Road', '1980-04-12', '07123456701', 'john.smith@email.com', SHA2('PatientPass1',256)),
('Mary', 'Jones', '456 Lake Avenue', '1975-09-22', '07123456702', 'mary.jones@email.com', SHA2('PatientPass2',256)),
('Ahmed', 'Khan', '78 Queen Street', '1990-01-15', '07123456703', 'ahmed.khan@email.com', SHA2('PatientPass3',256)),
('Sarah', 'Brown', '34 King Road', '1988-06-30', '07123456704', 'sarah.brown@email.com', SHA2('PatientPass4',256)),
('David', 'Wilson', '12 Green Lane', '1969-11-05', '07123456705', 'david.wilson@email.com', SHA2('PatientPass5',256)),
('Emma', 'Taylor', '91 Park Avenue', '1995-03-18', '07123456706', 'emma.taylor@email.com', SHA2('PatientPass6',256)),
('James', 'White', '44 River Road', '1982-08-09', '07123456707', 'james.white@email.com', SHA2('PatientPass7',256)),
('Olivia', 'Martin', '19 Church Street', '2001-12-01', '07123456708', 'olivia.martin@email.com', SHA2('PatientPass8',256)),
('Daniel', 'Clark', '65 Station Road', '1978-02-26', '07123456709', 'daniel.clark@email.com', SHA2('PatientPass9',256)),
('Sophia', 'Lewis', '27 Victoria Road', '1992-07-14', '07123456710', 'sophia.lewis@email.com', SHA2('PatientPass10',256));

INSERT INTO Doctor (first_name, last_name, specialty, phone_number, email)
VALUES
('Adam', 'Adams', 'Cardiology', '07234567801', 'adams@nhs.uk'),
('Michael', 'Brown', 'General Practice', '07234567802', 'brown@nhs.uk'),
('Laura', 'Green', 'Dermatology', '07234567803', 'green@nhs.uk'),
('Raj', 'Patel', 'Paediatrics', '07234567804', 'patel@nhs.uk'),
('Helen', 'Wilson', 'Neurology', '07234567805', 'wilson@nhs.uk'),
('Mark', 'Evans', 'Orthopaedics', '07234567806', 'evans@nhs.uk'),
('Anna', 'Taylor', 'Endocrinology', '07234567807', 'taylor@nhs.uk'),
('Paul', 'Roberts', 'Respiratory Medicine', '07234567808', 'roberts@nhs.uk'),
('Imran', 'Khan', 'Psychiatry', '07234567809', 'khan@nhs.uk'),
('Grace', 'Lewis', 'Gastroenterology', '07234567810', 'lewis@nhs.uk');

INSERT INTO Clinic (clinic_name, address, phone_number)
VALUES
('Clinic A', '10 Main Street', '07345678901'),
('Clinic B', '22 River Road', '07345678902'),
('Clinic C', '15 Station Road', '07345678903'),
('Clinic D', '40 Green Lane', '07345678904'),
('Clinic E', '88 High Street', '07345678905'),
('Clinic F', '9 King Street', '07345678906'),
('Clinic G', '51 Queen Road', '07345678907'),
('Clinic H', '73 Park Avenue', '07345678908'),
('Clinic I', '6 Church Road', '07345678909'),
('Clinic J', '18 Victoria Street', '07345678910');

INSERT INTO Medication (medication_name, dosage)
VALUES
('Aspirin', '75mg'),
('Beta Blocker', '50mg'),
('Paracetamol', '500mg'),
('Ibuprofen', '400mg'),
('Amoxicillin', '250mg'),
('Metformin', '500mg'),
('Salbutamol', '100mcg'),
('Omeprazole', '20mg'),
('Atorvastatin', '20mg'),
('Cetirizine', '10mg');

INSERT INTO Appointment (appointment_date, appointment_time, notes, patient_id, doctor_id, clinic_id)
VALUES
('2024-05-01', '10:00:00', 'Follow-up in 2 weeks', 1, 1, 1),
('2024-05-03', '09:00:00', 'First visit', 2, 2, 2),
('2024-05-10', '11:30:00', 'Blood pressure check', 1, 1, 1),
('2024-05-12', '14:00:00', 'Skin rash examination', 3, 3, 3),
('2024-05-14', '15:30:00', 'Child health review', 4, 4, 4),
('2024-05-16', '12:00:00', 'Neurology consultation', 5, 5, 5),
('2024-05-18', '13:15:00', 'Knee pain assessment', 6, 6, 6),
('2024-05-20', '08:45:00', 'Diabetes review', 7, 7, 7),
('2024-05-22', '16:00:00', 'Asthma symptoms', 8, 8, 8),
('2024-05-24', '10:45:00', 'Mental health follow-up', 9, 9, 9);

INSERT INTO Prescription (appointment_id, medication_id)
VALUES
(1, 1),
(1, 2),
(2, 3),
(3, 1),
(4, 10),
(5, 3),
(6, 4),
(7, 4),
(8, 6),
(9, 7);
show tables
SELECT * FROM Patient;
SELECT * FROM Doctor;
SELECT * FROM Clinic;
SELECT * FROM Appointment;
SELECT * FROM Medication;
SELECT * FROM Prescription;
SELECT 
    CONCAT(d.first_name, ' ', d.last_name) AS doctor_name,
    COUNT(a.appointment_id) AS total_appointments
FROM Doctor d
LEFT JOIN Appointment a ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_id, doctor_name;
SELECT 
    p.first_name,
    p.last_name,
    CONCAT(d.first_name, ' ', d.last_name) AS doctor_name,
    d.specialty,
    c.clinic_name,
    a.appointment_date,
    a.appointment_time
FROM Appointment a
INNER JOIN Patient p ON a.patient_id = p.patient_id
INNER JOIN Doctor d ON a.doctor_id = d.doctor_id
INNER JOIN Clinic c ON a.clinic_id = c.clinic_id;
SELECT 
    a.appointment_id,
    p.first_name,
    p.last_name,
    m.medication_name,
    m.dosage
FROM Prescription pr
INNER JOIN Appointment a ON pr.appointment_id = a.appointment_id
INNER JOIN Patient p ON a.patient_id = p.patient_id
INNER JOIN Medication m ON pr.medication_id = m.medication_id;
SELECT 
    c.clinic_name,
    COUNT(a.appointment_id) AS total_appointments
FROM Clinic c
LEFT JOIN Appointment a ON c.clinic_id = a.clinic_id
GROUP BY c.clinic_id, c.clinic_name;
SELECT 
    p.patient_id,
    p.first_name,
    p.last_name,
    COUNT(a.appointment_id) AS number_of_appointments
FROM Patient p
INNER JOIN Appointment a ON p.patient_id = a.patient_id
GROUP BY p.patient_id, p.first_name, p.last_name
HAVING COUNT(a.appointment_id) > 1;
DELIMITER //

CREATE PROCEDURE GetPatientAppointments(IN input_patient_id INT)
BEGIN
    SELECT 
        p.first_name,
        p.last_name,
        a.appointment_date,
        a.appointment_time,
        CONCAT(d.first_name, ' ', d.last_name) AS doctor_name,
        c.clinic_name,
        a.notes
    FROM Appointment a
    INNER JOIN Patient p ON a.patient_id = p.patient_id
    INNER JOIN Doctor d ON a.doctor_id = d.doctor_id
    INNER JOIN Clinic c ON a.clinic_id = c.clinic_id
    WHERE p.patient_id = input_patient_id;
END //

DELIMITER ;

CALL GetPatientAppointments(1);

CREATE TABLE AppointmentAudit (
    audit_id INT AUTO_INCREMENT PRIMARY KEY,
    appointment_id INT,
    action_type VARCHAR(100),
    action_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DELIMITER //

CREATE TRIGGER AfterAppointmentInsert
AFTER INSERT ON Appointment
FOR EACH ROW
BEGIN
    INSERT INTO AppointmentAudit (appointment_id, action_type)
    VALUES (NEW.appointment_id, 'New Appointment Added');
END //

DELIMITER ;

INSERT INTO Appointment (appointment_date, appointment_time, notes, patient_id, doctor_id, clinic_id)
VALUES ('2024-06-01', '09:30:00', 'Trigger test appointment', 10, 10, 10);

SELECT * FROM AppointmentAudit;

CREATE USER IF NOT EXISTS 'admin_user'@'localhost' IDENTIFIED BY 'AdminPass123!';
CREATE USER IF NOT EXISTS 'doctor_user'@'localhost' IDENTIFIED BY 'DoctorPass123!';
CREATE USER IF NOT EXISTS 'patient_user'@'localhost' IDENTIFIED BY 'PatientPass123!';
CREATE USER IF NOT EXISTS 'receptionist_user'@'localhost' IDENTIFIED BY 'ReceptionPass123!';

GRANT ALL PRIVILEGES ON NHS_Database.* TO 'admin_user'@'localhost';

GRANT SELECT, INSERT, UPDATE ON NHS_Database.Patient TO 'doctor_user'@'localhost';
GRANT SELECT, INSERT, UPDATE ON NHS_Database.Appointment TO 'doctor_user'@'localhost';
GRANT SELECT, INSERT ON NHS_Database.Prescription TO 'doctor_user'@'localhost';
GRANT SELECT ON NHS_Database.Medication TO 'doctor_user'@'localhost';

GRANT SELECT ON NHS_Database.Appointment TO 'patient_user'@'localhost';
GRANT SELECT ON NHS_Database.Prescription TO 'patient_user'@'localhost';
GRANT SELECT ON NHS_Database.Medication TO 'patient_user'@'localhost';

GRANT SELECT, INSERT, UPDATE ON NHS_Database.Patient TO 'receptionist_user'@'localhost';
GRANT SELECT, INSERT, UPDATE ON NHS_Database.Appointment TO 'receptionist_user'@'localhost';
GRANT SELECT ON NHS_Database.Doctor TO 'receptionist_user'@'localhost';
GRANT SELECT ON NHS_Database.Clinic TO 'receptionist_user'@'localhost';


SHOW CREATE TABLE Appointment;

SELECT
patient_id,
first_name,
last_name,
password_hash
FROM Patient;

SELECT
    CONCAT(d.first_name, ' ', d.last_name) AS doctor_name,
    COUNT(a.appointment_id) AS total_appointments
FROM Doctor d
LEFT JOIN Appointment a
ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_id, doctor_name;