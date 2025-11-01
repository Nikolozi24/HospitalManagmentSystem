CREATE VIEW daily_appointments 
AS
SELECT * FROM Appointments
WHERE CAST(date AS DATE) = CAST(GETDATE() AS DATE);

CREATE VIEW doctor_patient_summary AS
SELECT 
    d.name AS doctor_name,
    d.specialty,
    dep.name AS department_name,
    p.name AS patient_name,
    p.gender,
    p.contact AS patient_contact
FROM Doctors d
JOIN Departments dep ON d.department = dep.dept_id
JOIN Appointments a ON d.id = a.doctor_id
JOIN Patients p ON a.patient_id = p.id;

CREATE VIEW unpaid_bills 
AS
SELECT p.name, p.contact, p.adress AS patient_address, b.amount 
FROM Billing b 
JOIN Patients p ON b.p_id = p.id 
WHERE b.payment_status = 'unpaid';

CREATE VIEW room_occupancy
AS
SELECT r.id,
       r.r_type,
       CASE 
           WHEN r.avalability = 1 THEN 'available'
           ELSE 'occupied' 
       END AS status,
       p.name AS patient_name
FROM Rooms r 
LEFT JOIN Patients p ON r.assigned_patient = p.id;

