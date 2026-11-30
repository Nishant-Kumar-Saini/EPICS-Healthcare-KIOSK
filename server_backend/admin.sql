INSERT INTO students 
(registration_number, full_name, gender, date_of_birth, age, hostel_name, room_number, phone_number, email, address)
VALUES 
('23BCY10326','Ishaan Shrivastava','Male','2004-08-09',21,'A Block','A-101','9876543210','ishaan.23bcy10326@vitbhopal.ac.in','VIT Bhopal');

INSERT INTO login_credentials
(registration_number, password)
VALUES
('23BCY10354','123456');

SELECT * FROM login_credentials;
SELECT * FROM students;
SELECT * FROM health_sessions;
SELECT * FROM vitals;