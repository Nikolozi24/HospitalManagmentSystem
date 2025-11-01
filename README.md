# 🏥 Hospital Management System (HMS) – SQL Project

A comprehensive SQL-based Hospital Management System designed to streamline the management of patients, doctors, appointments, treatments, billing, and room assignments. This project includes a normalized relational schema, robust stored procedures, reusable views, and utility functions to support daily hospital operations.

---

## 📚 Contents

- [Features](#features)
- [Database Schema](#database-schema)
- [Stored Procedures](#stored-procedures)
- [Views](#views)
- [Functions](#functions)
- [Getting Started](#getting-started)
- [Sample Queries](#sample-queries)
- [Contributing](#contributing)
- [License](#license)

---

## ✨ Features

- Patient registration and management
- Doctor assignment and department linking
- Appointment scheduling and status tracking
- Treatment recording with diagnosis and prescriptions
- Billing system with payment tracking
- Room assignment and occupancy monitoring
- Predefined views for reporting
- Utility functions for age and billing calculations

---

## 🗃️ Database Schema

| Table         | Description                                      |
|---------------|--------------------------------------------------|
| `Patients`    | Stores patient details                           |
| `Departments` | Hospital departments and their heads             |
| `Doctors`     | Doctor profiles and specialties                  |
| `Appointments`| Patient-doctor appointment records               |
| `Treatments`  | Diagnoses, prescriptions, and notes              |
| `Billing`     | Payment records linked to treatments             |
| `Rooms`       | Room types, availability, and assignments        |

All tables are normalized with appropriate foreign key constraints and data validation rules.

---

## ⚙️ Stored Procedures

| Category       | Procedures                                                                 |
|----------------|----------------------------------------------------------------------------|
| Patients       | `addPatient`, `updatePatientInfo`, `deletePatientById`, `findPatientByName` |
| Appointments   | `scheduleAppointment`, `cancelAppointment`, `updateAppointmentStatus`       |
| Doctors        | `assignDoctorToDepartment`, `getDoctorsBySpecialty`, `deleteDoctor`         |
| Treatments     | `recordTreatment`, `updateTreatmentNotes`, `getTreatmentsByPatient`         |
| Billing        | `generateBill`, `updatePaymentStatus`, `getOutstandingBills`                |
| Rooms          | `assignRoom`, `releaseRoom`, `getRoomsByAvalability`                        |

All procedures include error handling via `TRY...CATCH` blocks and return meaningful messages.

---

## 👁️ Views

| View Name               | Purpose                                                  |
|-------------------------|----------------------------------------------------------|
| `daily_appointments`    | Lists all appointments scheduled for the current day     |
| `doctor_patient_summary`| Maps doctors to their current patients and departments   |
| `unpaid_bills`          | Displays unpaid bills with patient contact info          |
| `room_occupancy`        | Shows room status (available/occupied) and patient names |

These views simplify reporting and dashboard integration.

---

## 🧮 Functions

| Function Name     | Description                                      |
|-------------------|--------------------------------------------------|
| `calculateAge`    | Returns the age of a patient from their DOB      |
| `getTotalBill`    | Calculates total billing amount for a patient    |

---

## 🚀 Getting Started

### 1. Clone the Repository

```bash
git clone https://github.com/your-username/hms-sql.git
cd hms-sql

