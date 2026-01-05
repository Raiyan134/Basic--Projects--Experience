Create database bankingsystem;
use bankingsystem;

SET SQL_SAFE_UPDATES = 0;

drop table settings;
DELETE FROM author WHERE employee_id = 'EM25042025N035104';
delete FROM request WHERE user_id = 'EM01052025A142927';
DELETE FROM admin WHERE id = 'admin';
DELETE FROM users WHERE Username = 'arkhanz';
DELETE FROM employees WHERE user_name = 'ar';
delete from endorsement where endorsement_id='ED230158n5626ADA1';
delete from password where id ='EM20042025N235205';

describe users;
describe transaction;
DESCRIBE request;
describe author;
describe employees;
describe feedback;
describe card_checkbook;
describe loan;
describe endorsement;
describe password;
describe admin;

select * from endorsement;
select * from author;
SELECT * FROM request;
SELECT * FROM employees;
SELECT * FROM feedback;
SELECT * FROM users;
SELECT * FROM Transaction;
SELECT * FROM password;
select * from loan;
SELECT * FROM Admin;
select * from card_checkbook;
select * from notification;
select * from employee_attendance;

UPDATE card_checkbook
SET remaining_checkbook_pages = '25'
WHERE checkbook_number = 'CB205704n5626A695';

UPDATE card_checkbook
SET used_pages = null
WHERE checkbook_number = 'CB205704n5626A695';

UPDATE admin
SET previous_working_days  = '25'
WHERE id = 'admin';

UPDATE employees
SET balance = 0.00
WHERE designation = 'cashier';

UPDATE employees
SET balance = 0.00
WHERE designation = 'auditor';

UPDATE admin
SET salary_date = null
WHERE id = 'admin';

ALTER TABLE request 
MODIFY COLUMN request_type ENUM('Transaction', 'Loan', 'New User', 'Delete', 'Credit Card', 'Debit Card', 'Checkbook', 'Endorsement', 'Reactivate', 'Modify', 'Salary') NOT NULL;

ALTER TABLE admin
add COLUMN sound ENUM('On','Off') default 'On' after serial_no;

INSERT INTO Admin (    Serial_No,      sound,    Name,    father,    mother,     user_id,    ID,   previous_working_days,
    Encrypted_password,
    first_name,    last_name,    phone_number,    email_address,    salary,    balance,
    dob,    blood_group,    education,    designation,
    house,    road,    thana,    district,    division,    code,
    houseno,    roadno,    thananame,    districtname,    divisionname,    postcode
)
VALUES (    1,      'On',   'Ar Khan',    'Rezaul Karim Khan',    'Anwara Khatun',      'admin',    'admin',   '25',
    '$argon2i$v=19$m=65536,t=4,p=1$KYXjndMrj+GyzVPtlba0SQ$Y1rviy2jnWPV3xgTUyTXFohySfRO3fs8WQlzEQpKQPU',
    'Ar',    'Khan',    '01727671870',    'ar.khan.zayed2000@gmail.com',    '70000',    '150000',
    '2000-07-10',    'AB+',    'Master''s Degree',    'General Manager',
    '307',    '22',    'Dakshinkhan',    'Dhaka',    'Dhaka',    '1229',
    '24',    '10',    'Belkuchi',    'Shirajganj',    'Rajshahi',    '6740'
);

UPDATE password
SET user_id_employees = null
WHERE id = 'EM20042025N235205';


CREATE TABLE users (
    user_id VARCHAR(17) PRIMARY KEY,
    username VARCHAR(50),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    fathers_name VARCHAR(50),
    mothers_name VARCHAR(50),
    account_type ENUM('Savings','Fixed Deposit','Current / Checking','Business','Corporate','Joint','Salary','Loan','Student','Senior Citizen') NOT NULL,
    
    present_address VARCHAR(255),
    present_road_no VARCHAR(20),
    present_thana VARCHAR(50),
    present_division VARCHAR(50),
    present_district VARCHAR(50),
    present_post_code VARCHAR(10),

    permanent_address VARCHAR(255),
    permanent_road_no VARCHAR(20),
    permanent_thana VARCHAR(50),
    permanent_division VARCHAR(50),
    permanent_district VARCHAR(50),
    permanent_post_code VARCHAR(10),

    dob DATE,
    nationality VARCHAR(50),
    blood_group ENUM('A+','A-','B+','B-','O+','O-','AB+','AB-'),
    
    profession ENUM(
        'Manager','Software Developer','Data Scientist','Doctor','Teacher','Engineer','Lawyer','Architect','Nurse','Accountant',
        'Chef','Researcher','Pharmacist','Salesperson','Graphic Designer','Journalist','Pilot','Photographer','Marketing Specialist',
        'Entrepreneur','Other'
    ) NOT NULL,

    education ENUM(
        'High School','Associate''s Degree','Bachelor''s Degree','Master''s Degree','Doctoral Degree (PhD)',
        'Postdoctoral Studies','Diploma','Certificate Program','Trade/Technical Certification',
        'Professional Qualification','Vocational Training','Online Degree','Other'
    ) NOT NULL,

    phone_number VARCHAR(15),
    email_address VARCHAR(100),
    emergency_number VARCHAR(15),
    emergency_email VARCHAR(100),

    agreed_terms TINYINT(1),
    balance DECIMAL(65,2) DEFAULT 0.00,

    registration_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status ENUM('requested','reactivated','rejected','accepted','suspended') DEFAULT 'requested',
    Flag ENUM('Normal','Suspicious') DEFAULT 'Normal'
);

CREATE TABLE employees (
    employee_id VARCHAR(17) PRIMARY KEY,
    
    status ENUM('Regular', 'Suspended', 'Fired') DEFAULT 'Regular',

    user_name VARCHAR(50) UNIQUE,

    designation ENUM('Auditor', 'Cashier', 'Loan Officer', 'Recruiter', 'Customer Service') NOT NULL,
    employee_id varchar(20) unique,

    first_name VARCHAR(50),
    last_name VARCHAR(50),
    fathers_name VARCHAR(50),
    mothers_name VARCHAR(50),

    present_address VARCHAR(255),
    present_road_no VARCHAR(20),
    present_thana VARCHAR(50),
    present_division VARCHAR(50),
    present_district VARCHAR(50),
    present_post_code VARCHAR(10),

    permanent_address VARCHAR(255),
    permanent_road_no VARCHAR(20),
    permanent_thana VARCHAR(50),
    permanent_division VARCHAR(50),
    permanent_district VARCHAR(50),
    permanent_post_code VARCHAR(10),

    dob DATE,
    nationality VARCHAR(50),

    blood_group ENUM('A+', 'A-', 'B+', 'B-', 'O+', 'O-', 'AB+', 'AB-'),

    education ENUM(
        'High School',
        'Associate''s Degree',
        'Bachelor''s Degree',
        'Master''s Degree',
        'Doctoral Degree (PhD)',
        'Postdoctoral Studies',
        'Diploma',
        'Certificate Program',
        'Trade/Technical Certification',
        'Professional Qualification',
        'Vocational Training',
        'Online Degree Program'
    ) NOT NULL,

    phone_number VARCHAR(15),
    email_address VARCHAR(100),
    emergency_number VARCHAR(15),
    emergency_email VARCHAR(100),

    salary DECIMAL(65,2),
    balance DECIMAL(65,2) DEFAULT 0.00,

    registration_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE transaction (
    transaction_id VARCHAR(50) PRIMARY KEY,
    transaction_date DATE,
    transaction_time TIME,
    amount DECIMAL(30,2),

    sender_name VARCHAR(100) NOT NULL,
    sender_id VARCHAR(17),
    receiver_name VARCHAR(100),
    receiver_id VARCHAR(17),

    medium ENUM('APP', 'Card', 'Checkbook'),
    medium_number VARCHAR(30),
    transaction_type VARCHAR(50),

    transaction_approval ENUM('Complete','Approved','Pending','Rejected') DEFAULT 'Complete',
    transaction_status ENUM('Success','Failed','Processing') DEFAULT 'Success',
    flag ENUM('Normal','Suspicious') DEFAULT 'Normal'
);


CREATE TABLE loan (
    loan_id VARCHAR(18) PRIMARY KEY,
    
    user_id VARCHAR(17),
    
    loan_date DATE,
    loan_time TIME,
    
    amount DECIMAL(18,2),
    due_loan DECIMAL(18,2),
    
    name VARCHAR(100),
    notes TEXT,
    
    status ENUM('Approved', 'Rejected', 'Requested') DEFAULT 'Requested',
    Current_status ENUM('Returned', 'Due'),
    
    flag ENUM('Normal', 'Suspicious') DEFAULT 'Normal',
    
    INDEX (user_id)
);

CREATE TABLE card_checkbook (
    user_id VARCHAR(17) PRIMARY KEY,

    user_name VARCHAR(100),

    card_status ENUM('Not Issued', 'Requested', 'Debit Card', 'Credit Card', 'Both', 'Rejected', 'Blocked') DEFAULT 'Not Issued',

    card_number VARCHAR(20) UNIQUE,
    credit_card_number VARCHAR(20) UNIQUE,

    cd_password VARCHAR(1000),
    credit_card_password VARCHAR(1000),

    card_cvc VARCHAR(4),
    credit_card_cvc VARCHAR(4),

    card_expiry_date VARCHAR(5),
    credit_card_expiry VARCHAR(5),

    card_limit DECIMAL(18,2),
    card_credit DECIMAL(18,2),
    card_balance DECIMAL(18,2),

    checkbook_number VARCHAR(20) UNIQUE,
    pages VARCHAR(200000),
    remaining_checkbook_pages INT,

    flag ENUM('Normal', 'Suspicious') DEFAULT 'Normal',

    used_pages VARCHAR(2000)
);

CREATE TABLE request (
    request_id VARCHAR(25) NOT NULL PRIMARY KEY,
    request_type ENUM('Transaction', 'Loan', 'New User', 'Delete', 'Credit Card', 'Debit Card', 'Checkbook', 'Endorsement', 'Reactivate', 'Modify', 'Salary') NOT NULL,
    additional_note TEXT,
    request_date DATE,
    request_time TIME,
    request_status ENUM('Pending', 'Approved', 'Rejected') DEFAULT 'Pending',
    flag ENUM('Normal', 'Suspicious') DEFAULT 'Normal',
    user_id VARCHAR(17)
);

CREATE TABLE feedback (
    feedback_id VARCHAR(18) PRIMARY KEY UNIQUE,

    user_id VARCHAR(17),
    feedback_date DATE,
    feedback_time TIME,
    feedback TEXT,

    status ENUM('Opened', 'Unopened') DEFAULT 'Unopened',

    FOREIGN KEY (user_id) REFERENCES users(user_id)
);


CREATE TABLE author (
    employee_id VARCHAR(17) PRIMARY KEY,
    
    designation ENUM(
    'Auditor',
    'Cashier',
    'Loan Officer',
    'Recruiter',
    'Customer Service',
    'General Manager'
) NOT NULL,
    
    encrypted_password VARCHAR(1000) NOT NULL,
    updated_at timestamp
    
);

CREATE TABLE password (
    id VARCHAR(17) NOT NULL UNIQUE,
    encrypted_password VARCHAR(255) NOT NULL,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    
    -- Foreign key columns
    user_id_users VARCHAR(17) DEFAULT NULL,

    PRIMARY KEY (id),
    
    -- Foreign keys for users and employees (both are nullable)
    FOREIGN KEY (user_id_users) REFERENCES users(user_id) ON DELETE CASCADE
    );

CREATE TABLE endorsement (
    endorsement_id VARCHAR(20) PRIMARY KEY,

    user_name VARCHAR(100),
    endorsement_date DATE,
    endorsement_time TIME,
    expire_date DATE,

    endorsement_amount DECIMAL(12,2),
    used_amount INT,
    remaining_endorsement_balance INT,

    user_id VARCHAR(20),
    
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    INDEX (user_id)
);

DELIMITER $$
CREATE TABLE Admin (
    Serial_No INT AUTO_INCREMENT PRIMARY KEY,
    sound ENUM('On','Off') default 'On',
    previous_working_days varchar(3),
    previous_absent_days varchar(3),
    Name VARCHAR(100) NOT NULL,
    user_id varchar(50) not null,
    ID VARCHAR(50) NOT NULL UNIQUE,
    Encrypted_password VARCHAR(1024),
    first_name VARCHAR(50) not null,
    last_name VARCHAR(50) not null,
    father VARCHAR(50) not null,
    mother VARCHAR(50) not null,
    phone_number VARCHAR(20) not null,
    email_address VARCHAR(100) not null,
    salary decimal (65,2),
    salary_date date,
    balance decimal (65,2) default 0.00,
    
    dob DATE,
    blood_group ENUM('A+','A-','B+','B-','O+','O-','AB+','AB-'),
    education ENUM('High School','Associate''s Degree','Bachelor''s Degree','Master''s Degree','Doctoral Degree (PhD)','Postdoctoral Studies','Diploma','Certificate Program',
		'Trade/Technical Certification','Professional Qualification','Vocational Training','Online Degree','Other') NOT NULL,
	designation varchar (25),
    
    house VARCHAR(255),
    road VARCHAR(20),
    thana VARCHAR(50),
    division VARCHAR(50),
    district VARCHAR(50),
    code VARCHAR(10),

    houseno VARCHAR(255),
    roadno VARCHAR(20),
    thananame VARCHAR(50),
    divisionname VARCHAR(50),
    districtname VARCHAR(50),
    postcode VARCHAR(10),
    
    `1` VARCHAR(10) DEFAULT 'A',
    `2` VARCHAR(10) DEFAULT 'A',
    `3` VARCHAR(10) DEFAULT 'A',
    `4` VARCHAR(10) DEFAULT 'A',
    `5` VARCHAR(10) DEFAULT 'A',
    `6` VARCHAR(10) DEFAULT 'A',
    `7` VARCHAR(10) DEFAULT 'A',
    `8` VARCHAR(10) DEFAULT 'A',
    `9` VARCHAR(10) DEFAULT 'A',
    `10` VARCHAR(10) DEFAULT 'A',
    `11` VARCHAR(10) DEFAULT 'A',
    `12` VARCHAR(10) DEFAULT 'A',
    `13` VARCHAR(10) DEFAULT 'A',
    `14` VARCHAR(10) DEFAULT 'A',
    `15` VARCHAR(10) DEFAULT 'A',
    `16` VARCHAR(10) DEFAULT 'A',
    `17` VARCHAR(10) DEFAULT 'A',
    `18` VARCHAR(10) DEFAULT 'A',
    `19` VARCHAR(10) DEFAULT 'A',
    `20` VARCHAR(10) DEFAULT 'A',
    `21` VARCHAR(10) DEFAULT 'A',
    `22` VARCHAR(10) DEFAULT 'A',
    `23` VARCHAR(10) DEFAULT 'A',
    `24` VARCHAR(10) DEFAULT 'A',
    `25` VARCHAR(10) DEFAULT 'A',
    `26` VARCHAR(10) DEFAULT 'A',
    `27` VARCHAR(10) DEFAULT 'A',
    `28` VARCHAR(10) DEFAULT 'A',
    `29` VARCHAR(10) DEFAULT 'A',
    `30` VARCHAR(10) DEFAULT 'A',
    `31` VARCHAR(10) DEFAULT 'A'
)$$
DELIMITER $$
CREATE TRIGGER limit_admin_rows
BEFORE INSERT ON Admin
FOR EACH ROW
BEGIN
    DECLARE admin_count INT DEFAULT 0;

    SELECT COUNT(*) INTO admin_count FROM Admin;

    IF admin_count >= 2 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Only two admin accounts are allowed';
    END IF;
END$$
DELIMITER ;

CREATE TABLE notification (
    `No.` INT AUTO_INCREMENT PRIMARY KEY,
    user_id VARCHAR(17),
    notification_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    text VARCHAR(1000),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE employee_attendance (
    serial_number INT AUTO_INCREMENT UNIQUE,       -- or SERIAL in PostgreSQL
    employee_id VARCHAR(17) PRIMARY KEY,
    user_name VARCHAR(100),
    `1` VARCHAR(10) DEFAULT 'A',
    `2` VARCHAR(10) DEFAULT 'A',
    `3` VARCHAR(10) DEFAULT 'A',
    `4` VARCHAR(10) DEFAULT 'A',
    `5` VARCHAR(10) DEFAULT 'A',
    `6` VARCHAR(10) DEFAULT 'A',
    `7` VARCHAR(10) DEFAULT 'A',
    `8` VARCHAR(10) DEFAULT 'A',
    `9` VARCHAR(10) DEFAULT 'A',
    `10` VARCHAR(10) DEFAULT 'A',
    `11` VARCHAR(10) DEFAULT 'A',
    `12` VARCHAR(10) DEFAULT 'A',
    `13` VARCHAR(10) DEFAULT 'A',
    `14` VARCHAR(10) DEFAULT 'A',
    `15` VARCHAR(10) DEFAULT 'A',
    `16` VARCHAR(10) DEFAULT 'A',
    `17` VARCHAR(10) DEFAULT 'A',
    `18` VARCHAR(10) DEFAULT 'A',
    `19` VARCHAR(10) DEFAULT 'A',
    `20` VARCHAR(10) DEFAULT 'A',
    `21` VARCHAR(10) DEFAULT 'A',
    `22` VARCHAR(10) DEFAULT 'A',
    `23` VARCHAR(10) DEFAULT 'A',
    `24` VARCHAR(10) DEFAULT 'A',
    `25` VARCHAR(10) DEFAULT 'A',
    `26` VARCHAR(10) DEFAULT 'A',
    `27` VARCHAR(10) DEFAULT 'A',
    `28` VARCHAR(10) DEFAULT 'A',
    `29` VARCHAR(10) DEFAULT 'A',
    `30` VARCHAR(10) DEFAULT 'A',
    `31` VARCHAR(10) DEFAULT 'A'
);


