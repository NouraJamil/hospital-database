USE hospital;

-- 1. Pediatric doctors with their phone numbers and weekly schedules
SELECT Name, PhoneNumber, Schedule
FROM Doctor
WHERE Specialty = 'Pediatrics';

-- 2. Patients diagnosed with migraine, with their doctor and appointment date
SELECT p.Name AS PatientName, d.Name AS DoctorName, a.AppointmentDate
FROM Patient AS p, Doctor AS d, Appointment AS a
WHERE p.PatientID = a.PatientID
  AND d.DoctorID = a.DoctorID
  AND a.Reason = 'Migraine';

-- 3. Number of appointments per department in March 2025
SELECT Department.Name AS DepartmentName, COUNT(Appointment.AppointmentID) AS AppointmentCount
FROM Appointment
JOIN Doctor ON Appointment.DoctorID = Doctor.DoctorID
JOIN Department ON Doctor.DepartmentID = Department.DepartmentID
WHERE Appointment.AppointmentDate BETWEEN '2025-03-01' AND '2025-03-31'
GROUP BY Department.DepartmentID, Department.Name;

-- 4. Total number of doctors in each city
SELECT Address, COUNT(DoctorID) AS Doctors
FROM Doctor
GROUP BY Address;

-- 5. Doctors not affiliated with any department, with their number of appointments
SELECT Doctor.Name, COUNT(Appointment.AppointmentID) AS Appointments
FROM Doctor
LEFT JOIN Appointment ON Doctor.DoctorID = Appointment.DoctorID
WHERE Doctor.DepartmentID IS NULL
GROUP BY Doctor.Name
ORDER BY Appointments DESC;

-- 6. Patients who have at least one appointment (using EXISTS)
SELECT *
FROM Patient AS P
WHERE EXISTS (
    SELECT *
    FROM Appointment AS A
    WHERE A.PatientID = P.PatientID
);

-- 7. Doctors available on Monday
SELECT DoctorID, Name, Schedule
FROM Doctor
WHERE Schedule LIKE '%Mon%';

-- 8. One-week prescriptions from appointments after April 1, 2025
SELECT pr.Medication, p.Name AS PatientName, a.AppointmentDate
FROM Prescription pr
JOIN Patient p ON pr.PatientID = p.PatientID
JOIN Appointment a ON pr.AppointmentID = a.AppointmentID
WHERE pr.Duration = 'One week'
  AND a.AppointmentDate > '2025-04-01';

-- 9. Update the address of 'Sara Abdullah' to 'Dammam'
SELECT Name, Address FROM Patient WHERE Name = 'Sara Abdullah';  -- before

UPDATE Patient
SET Address = 'Dammam'
WHERE Name = 'Sara Abdullah';

SELECT Name, Address FROM Patient WHERE Name = 'Sara Abdullah';  -- after

-- 10. Delete all patients who have no appointments
SELECT * FROM Patient;  -- before

DELETE FROM Patient
WHERE NOT EXISTS (
    SELECT *
    FROM Appointment AS A
    WHERE A.PatientID = Patient.PatientID
);

SELECT * FROM Patient;  -- after
