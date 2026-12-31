# Hospital Management Database

A relational **MySQL** database for a hospital, covering patients, doctors, departments, appointments, and prescriptions, with SQL queries that answer real reporting questions.

## Entity Relationship Diagram

![Hospital database ERD](docs/erd.png)

## Tables

| Table | What it stores |
|---|---|
| **Patient** | Personal details, contact info, and medical history |
| **Department** | Hospital departments and the doctor who heads each one |
| **Doctor** | Specialty, contact info, weekly schedule, and department |
| **Appointment** | Date, time, and reason for each visit, linking a patient to a doctor |
| **Prescription** | Medication, dosage, and duration given during an appointment |

### Relationships

- A **department** has many doctors, and one doctor is its **head**
- A **patient** can have many appointments, and a **doctor** can have many appointments
- An **appointment** can have many prescriptions

`Department` and `Doctor` reference each other (a doctor belongs to a department, and a department has a head doctor). To handle this circular relationship, both tables are created first, and the `HeadDoctorID` foreign key is added afterwards with `ALTER TABLE`.

## Queries

[`queries.sql`](queries.sql) contains 10 queries, including:

| # | Question | SQL concepts |
|---|---|---|
| 1 | Pediatric doctors and their schedules | `SELECT`, `WHERE` |
| 2 | Patients diagnosed with migraine, with their doctor | Joins across three tables |
| 3 | Appointments per department in March 2025 | `JOIN`, `BETWEEN`, `GROUP BY`, `COUNT` |
| 4 | Number of doctors in each city | `GROUP BY`, `COUNT` |
| 5 | Doctors with no department and their appointment count | `LEFT JOIN`, `IS NULL`, `ORDER BY` |
| 6 | Patients with at least one appointment | `EXISTS` subquery |
| 7 | Doctors available on Monday | `LIKE` |
| 8 | One-week prescriptions after April 1, 2025 | Multiple `JOIN`s with conditions |
| 9 | Update a patient's address | `UPDATE` |
| 10 | Delete patients with no appointments | `DELETE` with `NOT EXISTS` |

### Example

Number of appointments per department in March 2025:

```sql
SELECT Department.Name AS DepartmentName, COUNT(Appointment.AppointmentID) AS AppointmentCount
FROM Appointment
JOIN Doctor ON Appointment.DoctorID = Doctor.DoctorID
JOIN Department ON Doctor.DepartmentID = Department.DepartmentID
WHERE Appointment.AppointmentDate BETWEEN '2025-03-01' AND '2025-03-31'
GROUP BY Department.DepartmentID, Department.Name;
```

| DepartmentName | AppointmentCount |
|---|---|
| Internal Medicine | 2 |

## How to run

1. Open **MySQL Workbench** (or any MySQL client).
2. Run [`hospital.sql`](hospital.sql) to create the database, tables, and sample data.
3. Run the queries in [`queries.sql`](queries.sql).

## Built with

- MySQL
- MySQL Workbench
