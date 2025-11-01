-- Patient Procedures
CREATE PROCEDURE addPatient
@name VARCHAR(40),
@contact VARCHAR(15),
@DOB DATE,
@gender VARCHAR(15),
@adress VARCHAR(150)
AS
BEGIN
    BEGIN TRY
        INSERT INTO Patients(name, contact, DOB, gender, adress)
        VALUES(@name, @contact, @DOB, @gender, @adress)
    END TRY
    BEGIN CATCH
        SELECT 'error: ' + ERROR_MESSAGE() AS error_message;
    END CATCH
END

CREATE PROCEDURE updatePatientInfo
@id INT,
@name VARCHAR(40),
@contact VARCHAR(15),
@DOB DATE,
@gender VARCHAR(15),
@adress VARCHAR(150)
AS
BEGIN
    BEGIN TRY
        UPDATE Patients
        SET name = @name,
            contact = @contact,
            DOB = @DOB,
            gender = @gender,
            adress = @adress
        WHERE id = @id
    END TRY
    BEGIN CATCH
        SELECT 'error: ' + ERROR_MESSAGE() AS error_message;
    END CATCH
END

CREATE PROCEDURE deletePatientById
@id INT
AS
BEGIN
    BEGIN TRY
        DELETE FROM Patients
        WHERE id = @id
    END TRY
    BEGIN CATCH
        SELECT 'error: ' + ERROR_MESSAGE() AS error_message;
    END CATCH
END

CREATE PROCEDURE findPatientByName
@name VARCHAR(40)
AS
BEGIN
    BEGIN TRY
        SELECT * FROM Patients
        WHERE name = @name
    END TRY
    BEGIN CATCH
        SELECT 'error: ' + ERROR_MESSAGE() AS error_message;
    END CATCH
END

-- Appointment Procedures
CREATE PROCEDURE scheduleAppointment
@patient_id INT,
@doctor_id INT,
@date DATE,
@status INT,
@time TIME
AS
BEGIN
    BEGIN TRY
        INSERT INTO Appointments(patient_id, doctor_id, date, status, time)
        VALUES(@patient_id, @doctor_id, @date, @status, @time)
    END TRY
    BEGIN CATCH
        SELECT 'error: ' + ERROR_MESSAGE() AS error_message;
    END CATCH
END

CREATE PROCEDURE cancelAppointment
@id INT
AS
BEGIN
    BEGIN TRY
        UPDATE Appointments
        SET status = 'Canceled'
        WHERE id = @id
    END TRY
    BEGIN CATCH
        SELECT 'error: ' + ERROR_MESSAGE() AS error_message;
    END CATCH
END

CREATE PROCEDURE updateAppointmentStatus
@id INT,
@status INT
AS
BEGIN
    BEGIN TRY
        UPDATE Appointments
        SET status = @status
        WHERE id = @id
    END TRY
    BEGIN CATCH
        SELECT 'error: ' + ERROR_MESSAGE() AS error_message;
    END CATCH
END

-- Doctor Procedures
CREATE PROCEDURE assignDoctorToDepartment
@name VARCHAR(40),
@specialty VARCHAR(50),
@department INT,
@contact VARCHAR(15)
AS
BEGIN
    BEGIN TRY
        INSERT INTO Doctors(name, specialty, department, contact)
        VALUES(@name, @specialty, @department, @contact)
        SELECT 'DOCTOR SUCCESSFUL ADDED TO DEPARTMENT!' AS message
    END TRY
    BEGIN CATCH
        SELECT 'ERROR: ' + ERROR_MESSAGE() AS message
    END CATCH
END

CREATE PROCEDURE getDoctorsBySpecialty
@specialty VARCHAR(50)
AS
BEGIN
    BEGIN TRY
        DECLARE @count INT = 0
        SELECT @count = COUNT(*) FROM Doctors WHERE specialty = @specialty
        IF @count > 0
            SELECT * FROM Doctors WHERE specialty = @specialty
        ELSE
            SELECT 'DOCTORS DID NOT FOUND!' AS message
    END TRY
    BEGIN CATCH
        SELECT 'ERROR: ' + ERROR_MESSAGE() AS message
    END CATCH
END

CREATE PROCEDURE deleteDoctor
@id INT
AS
BEGIN
    BEGIN TRY
        DELETE FROM Doctors WHERE id = @id
    END TRY
    BEGIN CATCH
        SELECT 'ERROR: ' + ERROR_MESSAGE() AS message
    END CATCH
END

-- Treatment Procedures
CREATE PROCEDURE recordTreatment
@appointment_id INT,
@diagnosis VARCHAR(50),
@presciption VARCHAR(300),
@notes VARCHAR(200)
AS
BEGIN
    BEGIN TRY
        INSERT INTO Treatments(appointment_id, diagnosis, presciption, notes)
        VALUES(@appointment_id, @diagnosis, @presciption, @notes)
        SELECT 'TREATMENT RECORD ADDED SUCCESSFULLY!' AS message
    END TRY
    BEGIN CATCH
        SELECT 'ERROR: ' + ERROR_MESSAGE() AS message
    END CATCH
END

CREATE PROCEDURE updateTreatmentNotes
@id INT,
@notes VARCHAR(200)
AS
BEGIN
    BEGIN TRY
        DECLARE @isExist INT
        SELECT @isExist = COUNT(*) FROM Treatments WHERE id = @id
        IF @isExist > 0
        BEGIN
            UPDATE Treatments SET notes = @notes WHERE id = @id
            SELECT 'NOTES UPDATED SUCCESSFULLY!' AS message
        END
        ELSE
            SELECT 'RECORD WITH THAT ID DOES NOT EXIST!' AS message
    END TRY
    BEGIN CATCH
        SELECT 'ERROR: ' + ERROR_MESSAGE() AS message
    END CATCH
END

CREATE PROCEDURE getTreatmentsByPatient
@patient_id INT
AS
BEGIN
    BEGIN TRY
        DECLARE @counter INT
        SELECT @counter = COUNT(*) FROM Treatments t
        JOIN Appointments a ON t.appointment_id = a.id
        JOIN Patients p ON a.patient_id = p.id
        WHERE p.id = @patient_id
        IF @counter > 0
            SELECT t.diagnosis, t.presciption, t.notes, p.name, p.contact, p.gender, p.adress
            FROM Treatments t
            JOIN Appointments a ON t.appointment_id = a.id
            JOIN Patients p ON a.patient_id = p.id
            WHERE p.id = @patient_id
        ELSE
            SELECT 'PATIENT WITH ID: ' + CAST(@patient_id AS VARCHAR) + ' DOES NOT EXIST!' AS message
    END TRY
    BEGIN CATCH
        SELECT 'RECORD WITH THAT ID DOES NOT EXIST!' AS message
    END CATCH
END

-- Billing Procedures
CREATE PROCEDURE generateBill
@p_id INT,
@t_id INT,
@amount DECIMAL(6,2),
@payment_status VARCHAR(16)
AS
BEGIN
    BEGIN TRY
        INSERT INTO Billing(p_id, t_id, amount, payment_status)
        VALUES(@p_id, @t_id, @amount, @payment_status)
        SELECT 'BILL GENERATE SUCCESSFULLY!' AS message
    END TRY
    BEGIN CATCH
        SELECT 'ERROR: ' + ERROR_MESSAGE() AS message
    END CATCH
END

CREATE PROCEDURE updatePaymentStatus
@id INT,
@payment_status VARCHAR(16)
AS
BEGIN
    BEGIN TRY
        DECLARE @isExist INT
        SELECT @isExist = COUNT(*) FROM Billing WHERE id = @id
        IF @isExist > 0
            UPDATE Billing SET payment_status = @payment_status WHERE id = @id
        ELSE
            SELECT 'BILL WITH THAT ID DOES NOT EXIST!' AS error_message
    END TRY
    BEGIN CATCH
        SELECT 'ERROR: ' + ERROR_MESSAGE() AS error_message
    END CATCH
END

CREATE PROCEDURE getOutstandingBills
@status VARCHAR(16)
AS
BEGIN
    BEGIN TRY
        DECLARE @count INT
        SELECT @count = COUNT(*) FROM Billing WHERE payment_status = @status
        IF @count > 0
            SELECT * FROM Billing WHERE payment_status = 'unpaid'
        ELSE
            SELECT 'UNPAID BILLS DID NOT FOUND!' AS message
    END TRY
    BEGIN CATCH
        SELECT 'ERROR: ' + ERROR_MESSAGE() AS error_message
    END CATCH
END

-- Room Procedures
CREATE PROCEDURE assignRoom
@r_type VARCHAR(10),
@avalability INT,
@assigned_patient INT
AS
BEGIN
    BEGIN TRY
        INSERT INTO Rooms(r_type, avalability, assigned_patient)
        VALUES(@r_type, @avalability, @assigned_patient)
        SELECT 'PATIENT SUCCESSFULLY ASSIGNED TO ROOM' AS message
    END TRY
    BEGIN CATCH
        SELECT 'ERROR: ' + ERROR_MESSAGE() AS error_message
    END CATCH
END
CREATE PROCEDURE releaseRoom
@id INT
AS
BEGIN
    BEGIN TRY
        IF EXISTS(SELECT 1 FROM Rooms WHERE id = @id)
        BEGIN
            UPDATE Rooms
            SET avalability = 1,
                assigned_patient = -1
            WHERE id = @id
            SELECT 'ROOM SUCCESFULLY RELEASED!' AS message
        END
        ELSE
            SELECT 'ROOM DOES NOT EXISTS!' AS message
    END TRY
    BEGIN CATCH
        SELECT 'ERROR: ' + ERROR_MESSAGE() AS error_message
    END CATCH
END

CREATE PROCEDURE getRoomsByAvalability
@avalability INT
AS
BEGIN
    BEGIN TRY
        SELECT * FROM Rooms
        WHERE avalability = @avalability
    END TRY
    BEGIN CATCH
        SELECT 'ERROR: ' + ERROR_MESSAGE() AS error_message
    END CATCH
END
