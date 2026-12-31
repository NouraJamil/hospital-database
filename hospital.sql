CREATE DATABASE IF NOT EXISTS hospital;
USE hospital;

CREATE TABLE Patient (
    PatientID INT PRIMARY KEY,
    Name VARCHAR(100),
    DateOfBirth DATE,
    Gender VARCHAR(10),
    PhoneNumber VARCHAR(20),
    Address VARCHAR(255),
    MedicalHistory VARCHAR(1000)
);

CREATE TABLE Department (
    DepartmentID INT PRIMARY KEY,
    Name VARCHAR(100),
    HeadDoctorID INT  -- FK to Doctor, added after the Doctor table is created
);

CREATE TABLE Doctor (
    DoctorID INT PRIMARY KEY,
    Name VARCHAR(100),
    Specialty VARCHAR(100),
    PhoneNumber VARCHAR(20),
    Address VARCHAR(255),
    Schedule VARCHAR(500), 
    DepartmentID INT,
    FOREIGN KEY (DepartmentID) REFERENCES Department(DepartmentID)
);

CREATE TABLE Appointment (
    AppointmentID INT PRIMARY KEY,
    AppointmentDate DATE,
    AppointmentTime TIME,
    Reason VARCHAR(500), 
    PatientID INT,
    DoctorID INT,
    FOREIGN KEY (PatientID) REFERENCES Patient(PatientID),
    FOREIGN KEY (DoctorID) REFERENCES Doctor(DoctorID)
);

CREATE TABLE Prescription (
    PrescriptionID INT PRIMARY KEY,
    Medication VARCHAR(100),
    Dosage VARCHAR(100),
    Duration VARCHAR(100),
    PatientID INT,
    DoctorID INT,
    AppointmentID INT,
    FOREIGN KEY (PatientID) REFERENCES Patient(PatientID),
    FOREIGN KEY (DoctorID) REFERENCES Doctor(DoctorID),
    FOREIGN KEY (AppointmentID) REFERENCES Appointment(AppointmentID)
);

INSERT INTO Patient (PatientID, Name, DateOfBirth, Gender, PhoneNumber, Address, MedicalHistory) VALUES (1, 'Ahmed Saleh', '1975-09-23', 'Male', '0583258354', 'Makkah', 'Hypertension');
INSERT INTO Patient (PatientID, Name, DateOfBirth, Gender, PhoneNumber, Address, MedicalHistory) VALUES (2, 'Sara Abdullah', '1976-04-05', 'Female', '0549158518', 'Riyadh', 'Asthma');
INSERT INTO Patient (PatientID, Name, DateOfBirth, Gender, PhoneNumber, Address, MedicalHistory) VALUES (3, 'Khaled Mansour', '2000-03-26', 'Male', '0521641238', 'Riyadh', NULL);
INSERT INTO Patient (PatientID, Name, DateOfBirth, Gender, PhoneNumber, Address, MedicalHistory) VALUES (4, 'Mona Rashed', '1997-10-23', 'Female', '0543403486', 'Riyadh', NULL);
INSERT INTO Patient (PatientID, Name, DateOfBirth, Gender, PhoneNumber, Address, MedicalHistory) VALUES (5, 'Ali Fahad', '1976-05-22', 'Male', '0567967288', 'Jeddah', NULL);
INSERT INTO Patient (PatientID, Name, DateOfBirth, Gender, PhoneNumber, Address, MedicalHistory) VALUES (6, 'Noura Abdulaziz', '1986-11-12', 'Female', '0526097259', 'Riyadh', NULL);
INSERT INTO Patient (PatientID, Name, DateOfBirth, Gender, PhoneNumber, Address, MedicalHistory) VALUES (7, 'Fahad Abdurrahman', '1977-02-24', 'Male', '0582271139', 'Riyadh', NULL);
INSERT INTO Patient (PatientID, Name, DateOfBirth, Gender, PhoneNumber, Address, MedicalHistory) VALUES (8, 'Reem Nasser', '2001-05-01', 'Female', '0524333913', 'Riyadh', NULL);
INSERT INTO Patient (PatientID, Name, DateOfBirth, Gender, PhoneNumber, Address, MedicalHistory) VALUES (9, 'Abdullah Mazen', '2000-09-22', 'Male', '0512735446', 'Jeddah', NULL);
INSERT INTO Patient (PatientID, Name, DateOfBirth, Gender, PhoneNumber, Address, MedicalHistory) VALUES (10, 'Hind Ibrahim', '1996-07-02', 'Female', '0563237256', 'Makkah', NULL);

INSERT INTO Department (DepartmentID, Name, HeadDoctorID) VALUES (1, 'Surgery', 5);
INSERT INTO Department (DepartmentID, Name, HeadDoctorID) VALUES (2, 'Pediatrics', 2);
INSERT INTO Department (DepartmentID, Name, HeadDoctorID) VALUES (3, 'Neurology', 3);
INSERT INTO Department (DepartmentID, Name, HeadDoctorID) VALUES (4, 'Internal Medicine', 4);
INSERT INTO Department (DepartmentID, Name, HeadDoctorID) VALUES (5, 'Cardiology', 1);

INSERT INTO Doctor (DoctorID, Name, Specialty, PhoneNumber, Address, Schedule, DepartmentID) VALUES (1, 'Dr. Samer Yousif', 'Cardiology', '0550000001', 'Jeddah', 'Mon-Wed 10-1', 5);
INSERT INTO Doctor (DoctorID, Name, Specialty, PhoneNumber, Address, Schedule, DepartmentID) VALUES (2, 'Dr. Najla Turki', 'Pediatrics', '0550000002', 'Jeddah', 'Sun-Wed 8-11', 2);
INSERT INTO Doctor (DoctorID, Name, Specialty, PhoneNumber, Address, Schedule, DepartmentID) VALUES (3, 'Dr. Fawaz Alabdali', 'Neurology', '0550000003', 'Jeddah', 'Sat-Sun 9-12', 3);
INSERT INTO Doctor (DoctorID, Name, Specialty, PhoneNumber, Address, Schedule, DepartmentID) VALUES (4, 'Dr. Hanan Salem', 'Internal Medicine', '0550000004', 'Jeddah', 'Sun-Wed 9-12', 4);
INSERT INTO Doctor (DoctorID, Name, Specialty, PhoneNumber, Address, Schedule, DepartmentID) VALUES (5, 'Dr. Talal Alshammari', 'Surgery', '0550000005', 'Jeddah', 'Sun-Wed 9-12', 1);
INSERT INTO Doctor (DoctorID, Name, Specialty, PhoneNumber, Address, Schedule, DepartmentID) VALUES (6, 'Dr. Huda Fouad', 'Dentistry', '0550000006', 'Jeddah', 'Sun-Wed 9-12', null);
INSERT INTO Doctor (DoctorID, Name, Specialty, PhoneNumber, Address, Schedule, DepartmentID) VALUES (7, 'Dr. Rakan Alotaibi', 'ENT', '0550000007', 'Jeddah', 'Sun-Wed 9-12', null);
INSERT INTO Doctor (DoctorID, Name, Specialty, PhoneNumber, Address, Schedule, DepartmentID) VALUES (8, 'Dr. Nawal Alsaeed', 'Internal Medicine', '0550000008', 'Jeddah', 'Sun-Wed 8-12', 4);
INSERT INTO Doctor (DoctorID, Name, Specialty, PhoneNumber, Address, Schedule, DepartmentID) VALUES (9, 'Dr. Majed Alkhalid', 'Internal Medicine', '0550000009', 'Jeddah', 'Sun-Wed 13-16', 4);
INSERT INTO Doctor (DoctorID, Name, Specialty, PhoneNumber, Address, Schedule, DepartmentID) VALUES (10, 'Dr. Rania Jaber', 'Cardiology', '0550000010', 'Jeddah', 'Sat-Wed 9-12', 5);

ALTER TABLE Department
ADD CONSTRAINT FK_Department_HeadDoctor
FOREIGN KEY (HeadDoctorID) REFERENCES Doctor(DoctorID);

INSERT INTO Appointment (AppointmentID, AppointmentDate, AppointmentTime, Reason, PatientID, DoctorID) VALUES (1, '2025-01-01', '10:00:00', 'Hypertension', 1, 1);
INSERT INTO Appointment (AppointmentID, AppointmentDate, AppointmentTime, Reason, PatientID, DoctorID) VALUES (2, '2025-04-02', '10:00:00', 'Asthma', 2, 2);
INSERT INTO Appointment (AppointmentID, AppointmentDate, AppointmentTime, Reason, PatientID, DoctorID) VALUES (3, '2025-02-03', '09:00:00', 'Migraine', 3, 3);
INSERT INTO Appointment (AppointmentID, AppointmentDate, AppointmentTime, Reason, PatientID, DoctorID) VALUES (4, '2025-03-04', '10:00:00', 'Abdominal Pain', 4, 4);
INSERT INTO Appointment (AppointmentID, AppointmentDate, AppointmentTime, Reason, PatientID, DoctorID) VALUES (5, '2025-04-05', '10:00:00', 'Post-surgery Follow-up', 5, 5);
INSERT INTO Appointment (AppointmentID, AppointmentDate, AppointmentTime, Reason, PatientID, DoctorID) VALUES (6, '2025-03-06', '10:00:00', 'Dental Checkup', 6, 6);
INSERT INTO Appointment (AppointmentID, AppointmentDate, AppointmentTime, Reason, PatientID, DoctorID) VALUES (7, '2025-04-07', '10:00:00', 'Tonsillitis', 7, 7);
INSERT INTO Appointment (AppointmentID, AppointmentDate, AppointmentTime, Reason, PatientID, DoctorID) VALUES (8, '2025-03-08', '10:00:00', 'Medical Checkup', 8, 8);
INSERT INTO Appointment (AppointmentID, AppointmentDate, AppointmentTime, Reason, PatientID, DoctorID) VALUES (9, '2025-02-09', '13:00:00', 'Medical Checkup', 9, 9);
INSERT INTO Appointment (AppointmentID, AppointmentDate, AppointmentTime, Reason, PatientID, DoctorID) VALUES (10, '2025-02-10', '11:00:00', 'Medical Checkup', 10, 10);

INSERT INTO Prescription (PrescriptionID, Medication, Dosage, Duration, PatientID, DoctorID, AppointmentID) VALUES (1, 'Amlodipine 5 mg', 'Once daily', '30 days', 1, 1, 1);
INSERT INTO Prescription (PrescriptionID, Medication, Dosage, Duration, PatientID, DoctorID, AppointmentID) VALUES (2, 'Salbutamol Inhaler', 'Two puffs as needed', 'One month', 2, 2, 2);
INSERT INTO Prescription (PrescriptionID, Medication, Dosage, Duration, PatientID, DoctorID, AppointmentID) VALUES (3, 'Sumatriptan 50 mg', 'One tablet at migraine onset', 'As needed', 3, 3, 3);
INSERT INTO Prescription (PrescriptionID, Medication, Dosage, Duration, PatientID, DoctorID, AppointmentID) VALUES (4, 'Paracetamol 500 mg', 'Three times daily', '5 days', 4, 4, 4);
INSERT INTO Prescription (PrescriptionID, Medication, Dosage, Duration, PatientID, DoctorID, AppointmentID) VALUES (5, 'Ibuprofen 400 mg', 'Three times daily', '5 days', 5, 5, 5);
INSERT INTO Prescription (PrescriptionID, Medication, Dosage, Duration, PatientID, DoctorID, AppointmentID) VALUES (6, 'Chlorhexidine Mouthwash', 'Twice daily', 'One week', 6, 6, 6);
INSERT INTO Prescription (PrescriptionID, Medication, Dosage, Duration, PatientID, DoctorID, AppointmentID) VALUES (7, 'Amoxicillin 500 mg', 'Three times daily', 'One week', 7, 7, 7);
INSERT INTO Prescription (PrescriptionID, Medication, Dosage, Duration, PatientID, DoctorID, AppointmentID) VALUES (8, 'Vitamin D3 50,000 IU', 'Once weekly', '8 weeks', 8, 8, 8);
INSERT INTO Prescription (PrescriptionID, Medication, Dosage, Duration, PatientID, DoctorID, AppointmentID) VALUES (9, 'Omeprazole 20 mg', 'Once daily', '2 weeks', 9, 9, 9);
INSERT INTO Prescription (PrescriptionID, Medication, Dosage, Duration, PatientID, DoctorID, AppointmentID) VALUES (10, 'Atorvastatin 20 mg', 'Once daily', '3 months', 10, 10, 10);