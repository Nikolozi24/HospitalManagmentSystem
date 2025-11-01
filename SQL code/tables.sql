-- Use the HMS database
USE HMS;

-- Patients Table
CREATE TABLE Patients (
    id INT PRIMARY KEY IDENTITY(1,1),
    name VARCHAR(40),
    contact VARCHAR(15),
    DOB DATE DEFAULT GETDATE(),
    gender VARCHAR(15) CHECK (gender IN ('male', 'female')),
    adress VARCHAR(150)
);

-- Departments Table
CREATE TABLE Departments (
    dept_id INT PRIMARY KEY IDENTITY(1,1),
    name VARCHAR(50),
    head_of_department VARCHAR(60)
);

-- Doctors Table
CREATE TABLE Doctors (
    id INT PRIMARY KEY IDENTITY(1,1),
    name VARCHAR(40),
    specialty VARCHAR(50),
    department INT,
    contact VARCHAR(15),
    FOREIGN KEY (department) REFERENCES Departments(dept_id)
);

-- Appointments Table
CREATE TABLE Appointments (
    id INT PRIMARY KEY IDENTITY(1,1),
    patient_id INT,
    doctor_id INT,
    date DATE DEFAULT GETDATE(),
    status INT,
    time TIME,
    FOREIGN KEY (patient_id) REFERENCES Patients(id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(id)
);

-- Treatments Table
CREATE TABLE Treatments (
    id INT PRIMARY KEY IDENTITY(1,1),
    appointment_id INT,
    diagnosis VARCHAR(50),
    presciption VARCHAR(300),
    notes VARCHAR(200),
    FOREIGN KEY (appointment_id) REFERENCES Appointments(id)
);

-- Billing Table
CREATE TABLE Billing (
    id INT PRIMARY KEY IDENTITY(1,1),
    p_id INT,
    t_id INT,
    amount DECIMAL(6,2),
    payment_status VARCHAR(16) CHECK (payment_status IN ('paid', 'unpaid', 'waiting', 'blocked')),
    date DATE DEFAULT GETDATE(),
    FOREIGN KEY (p_id) REFERENCES Patients(id),
    FOREIGN KEY (t_id) REFERENCES Treatments(id)
);

-- Rooms Table
CREATE TABLE Rooms (
    id INT PRIMARY KEY IDENTITY(1,1),
    r_type VARCHAR(10) CHECK (r_type IN ('ICU', 'general')),
    avalability INT,
    assigned_patient INT,
    FOREIGN KEY (assigned_patient) REFERENCES Patients(id)
);

