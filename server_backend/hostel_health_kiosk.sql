create database hostel_health_kiosk;
use hostel_health_kiosk;
CREATE TABLE students (
    registration_number VARCHAR(20) PRIMARY KEY,

    full_name VARCHAR(100) NOT NULL,
    gender ENUM('Male','Female','Other'),
    date_of_birth DATE,
    age INT,

    hostel_name VARCHAR(50),
    room_number VARCHAR(10),
    phone_number VARCHAR(15),
    email VARCHAR(100),
    address TEXT,

    department VARCHAR(50),
    course VARCHAR(50),
    academic_year INT,
    residence_type ENUM('Hosteller','Day Scholar') DEFAULT 'Hosteller',

    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(15),
    emergency_contact_address TEXT,

    blood_group VARCHAR(5),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO students (
    registration_number,
    full_name,
    gender,
    date_of_birth,
    age,
    hostel_name,
    room_number,
    phone_number,
    email,
    address,
    department,
    course,
    academic_year,
    residence_type,
    emergency_contact_name,
    emergency_contact_phone,
    emergency_contact_address,
    blood_group
) VALUES
(
    '23BCE11839',
    'Jhanvi Nair',
    'Female',
    '2005-10-16',
    20,
    'Block 2 Girls Hostel',
    'H213',
    '9645785321',
    'jhanvi.23bce11839@vitbhopal.ac.in',
    'Delhi',
    'SCOPE',
    'BTech Computer Science Engineering',
    '2023-27',
    'Hosteller',
    'Jhanvi Dad',
    '9875624863',
    'Delhi',
    'A-'
),
(
    '23BAS10095',
    'Avany Abhilash Soni',
    'Female',
    '2005-04-27',
    20,
    'Block 2 Girls Hostel',
    'H213',
    '9853261475',
    'avany.23bas10095@vitbhopal.ac.in',
    'Kerala',
    'SMEC',
    'BTech Aerospace Engineering',
    '2023-27',
    'Hosteller',
    'Avany Dad',
    '9865234178',
    'Kerala',
    'B+'
),
(
    '23BMR10012',
    'K P Harishankar',
    'Male',
    '2005-01-01',
    20,
    'Block 3 Boys Hostel',
    'G004',
    '9873214568',
    'kp.23bmr10012@vitbhopal.ac.in',
    'Delhi',
    'SMEC',
    'BTech Mechanical Engineering with Robotics',
    '2023-27',
    'Hosteller',
    'KP Dad',
    '9865723145',
    'Delhi',
    'O+'
),
(
    '23BCY10326',
    'Ishaan Shrivastava',
    'Male',
    '2005-10-10',
    20,
    'Block 1 Boys Hostel',
    'B211',
    '9658856321',
    'ishaan.23bcy10326@vitbhopal.ac.in',
    'Mumbai',
    'SCOPE',
    'BTech in Cyber Security',
    '2023-27',
    'Hosteller',
    'Ishaan Dad',
    '9856247832',
    'Mumbai',
    'A-'
),
(
    '23BCY10354',
    'Aastha Purohit',
    'Female',
    '2005-07-22',
    20,
    'Block 2 Girls Hostel',
    'H213',
    '9756841258',
    'aastha.23bcy10354@vitbhopal.ac.in',
    'Bhopal',
    'SCOPE',
    'BTech Cyber Security',
    '2023-27',
    'Hosteller',
    'Aastha Dad',
    '9564781253',
    'Bhopal',
    'A+'
);
CREATE TABLE health_sessions (
    session_id INT AUTO_INCREMENT PRIMARY KEY,

    registration_number VARCHAR(20) NOT NULL,
    session_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    overall_status ENUM('Normal','Warning','Critical'),
    notes TEXT,

    CONSTRAINT fk_session_student
        FOREIGN KEY (registration_number)
        REFERENCES students(registration_number)
        ON DELETE CASCADE
);
CREATE TABLE login_credentials (
    registration_number VARCHAR(20) PRIMARY KEY,
    password VARCHAR(20) NOT NULL DEFAULT '123456',

    CONSTRAINT fk_login_student
        FOREIGN KEY (registration_number)
        REFERENCES students(registration_number)
        ON DELETE CASCADE
);
INSERT INTO login_credentials (registration_number) VALUES
('23BCE11839'),
('23BAS10095'),
('23BMR10012'),
('23BCY10326'),
('23BCY10354');
CREATE TABLE vitals (
    vitals_id INT AUTO_INCREMENT PRIMARY KEY,
    session_id INT NOT NULL,

    temperature DECIMAL(4,1),
    heart_rate INT,
    spo2 INT,
    bmi DECIMAL(4,1),

    bp_systolic INT,
    bp_diastolic INT,

    status ENUM('Normal','Warning','Critical'),

    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_vitals_session
        FOREIGN KEY (session_id)
        REFERENCES health_sessions(session_id)
        ON DELETE CASCADE
);
CREATE TABLE allergies (
    allergy_id INT AUTO_INCREMENT PRIMARY KEY,

    registration_number VARCHAR(20) NOT NULL,
    allergy_name VARCHAR(100) NOT NULL,
    severity ENUM('Mild','Moderate','Severe'),
    notes TEXT,
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_allergy_student
        FOREIGN KEY (registration_number)
        REFERENCES students(registration_number)
        ON DELETE CASCADE
);
INSERT INTO allergies (
    registration_number,
    allergy_name,
    severity,
    notes
) VALUES
(
    '23BCE11839',
    'Dust mite allergy',
    'Mild',
    'Causes sneezing and mild respiratory discomfort'
),
(
    '23BMR10012',
    'Lactose intolerance',
    'Severe',
    'Avoid dairy products completely'
),
(
    '23BAS10095',
    'Peanut allergy',
    'Mild',
    'Mild skin irritation if exposed'
);
CREATE TABLE medications (
    medication_id INT AUTO_INCREMENT PRIMARY KEY,

    registration_number VARCHAR(20) NOT NULL,
    medication_name VARCHAR(100) NOT NULL,
    dosage VARCHAR(50),
    frequency VARCHAR(50),

    start_date DATE,
    end_date DATE,
    is_current BOOLEAN DEFAULT TRUE,

    prescribed_by VARCHAR(100),
    notes TEXT,

    CONSTRAINT fk_medication_student
        FOREIGN KEY (registration_number)
        REFERENCES students(registration_number)
        ON DELETE CASCADE
);
INSERT INTO medications (
    registration_number,
    medication_name,
    dosage,
    frequency,
    start_date,
    end_date,
    is_current,
    prescribed_by,
    notes
) VALUES
(
    '23BAS10095',
    'Headache medication',
    '1 tablet',
    'Once daily',
    '2026-01-01',
    NULL,
    TRUE,
    'Dr. A Kumar',
    'Taken daily for headache management'
),
(
    '23BCY10354',
    'Typhoid medication',
    '2 tablets',
    'Morning and Night',
    '2026-02-01',
    '2026-02-07',
    FALSE,
    'Dr. Jay',
    '7-day course for typhoid treatment'
),
(
    '23BCE11839',
    'PCOD pills',
    '1 tablet',
    'Every night',
    '2026-01-01',
    '2026-01-21',
    TRUE,
    'Dr. Sheela',
    'Taken from 1st to 21st of every month'
);
CREATE TABLE doctors (
    doctor_id INT AUTO_INCREMENT PRIMARY KEY,

    doctor_name VARCHAR(100) NOT NULL,
    specialization VARCHAR(100),
    contact_number VARCHAR(15),
    availability_status BOOLEAN DEFAULT TRUE
);
INSERT INTO doctors (
    doctor_name,
    specialization,
    contact_number,
    availability_status
) VALUES
(
    'Dr. Anil Kumar',
    'General Physician',
    '9123456701',
    TRUE
),
(
    'Dr. Priya Sharma',
    'Gynecologist',
    '9123456702',
    TRUE
),
(
    'Dr. Rohan Mehta',
    'Cardiologist',
    '9123456703',
    FALSE
),
(
    'Dr. Neha Iyer',
    'Endocrinologist',
    '9123456704',
    TRUE
);
CREATE TABLE consultations (
    consultation_id INT AUTO_INCREMENT PRIMARY KEY,

    session_id INT NOT NULL,
    doctor_id INT NOT NULL,

    consultation_notes TEXT,
    recommendation TEXT,

    consulted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_consultation_session
        FOREIGN KEY (session_id)
        REFERENCES health_sessions(session_id)
        ON DELETE CASCADE,

    CONSTRAINT fk_consultation_doctor
        FOREIGN KEY (doctor_id)
        REFERENCES doctors(doctor_id)
);
CREATE TABLE emergency_contacts (
    contact_id INT AUTO_INCREMENT PRIMARY KEY,

    service_name VARCHAR(50) NOT NULL,
    contact_number VARCHAR(20) NOT NULL,
    location VARCHAR(100),

    is_active BOOLEAN DEFAULT TRUE
);
INSERT INTO emergency_contacts (service_name, contact_number, location) VALUES
('Ambulance', '108', 'VIT Bhopal University'),
('Campus Security', '100', 'VIT Bhopal Security Office'),
('Medical Room', '0755-2970000', 'VIT Bhopal Health Centre'),
('Hostel Warden', '9876543210', 'VIT Bhopal Hostel, Hostels');
CREATE TABLE emergency_logs (
    log_id INT AUTO_INCREMENT PRIMARY KEY,

    registration_number VARCHAR(20) NOT NULL,
    contact_id INT NOT NULL,

    triggered_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    remarks TEXT,

    CONSTRAINT fk_emergency_student
        FOREIGN KEY (registration_number)
        REFERENCES students(registration_number)
        ON DELETE CASCADE,

    CONSTRAINT fk_emergency_contact
        FOREIGN KEY (contact_id)
        REFERENCES emergency_contacts(contact_id)
);