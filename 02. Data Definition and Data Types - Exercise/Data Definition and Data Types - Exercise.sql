-- 01 Create Tables
CREATE TABLE minions(
id INT NOT NULL UNIQUE PRIMARY KEY AUTO_INCREMENT,
name VARCHAR(100),
age INT
);

CREATE TABLE towns(
town_id INT NOT NULL UNIQUE PRIMARY KEY AUTO_INCREMENT,
name VARCHAR(100)
);


-- 02 Alter Minions Table
ALTER TABLE minions
ADD COLUMN town_id INT;

ALTER TABLE minions
ADD CONSTRAINT fk_town_id
FOREIGN KEY (town_id) REFERENCES towns(id);

-- 03 Insert Records in Both Tables

INSERT INTO towns(id, name) VALUES
(1, 'Sofia'),
(2, 'Plovdiv'),
(3, 'Varna');


INSERT INTO minions VALUES
(1, 'Kevin', 22, 1),
(2, 'Bob', 15, 3),
(3, 'Steward', NULL,2);

-- 04 Truncate Table Minions
TRUNCATE TABLE minions;

-- 05 Drop All Tables
DROP TABLES minions, towns;

-- 06 Create Table People

CREATE TABLE people(
id INT UNIQUE NOT NULL PRIMARY KEY AUTO_INCREMENT,
name VARCHAR(200) NOT NULL,
picture TEXT,
height DOUBLE(5,2),
weight DOUBLE(5,2),
gender CHAR(1) NOT NULL,
birthdate DATE NOT NULL,
biography TEXT
);

INSERT INTO people VALUES
(1, 'Martin', 'TEST', 1.90, 90, 'm', '1991-10-02', '123' ),
(2, 'Ivan', 'TEST', 1.90, 90, 'm', '1991-10-02', '123' ),
(3, 'Alex', 'TEST', 1.90, 90, 'm', '1991-10-02', '123' ),
(4, 'Ani', 'TEST', 1.90, 90, 'm', '1991-10-02', '123' ),
(5, 'Budi', 'TEST', 1.90, 90, 'm', '1991-10-02', '123' );


-- 07  Create Table Users

CREATE TABLE users(
id INT NOT NULL UNIQUE PRIMARY KEY AUTO_INCREMENT,
username VARCHAR(30)NOT NULL,
password VARCHAR(26)NOT NULL,
profile_picture TEXT,
last_login_time DATETIME,
is_deleted BOOLEAN
);

INSERT INTO users (username, password, profile_picture, last_login_time, is_deleted) VALUES
('Martin', '12345', NULL, '2023-02-02 20:11:43', false),
('Gosho', '12345', NULL, '2023-02-02 20:11:43', false),
('Pesho', '12345', NULL, '2023-02-02 20:11:43', false),
('Ivan', '12345', NULL, '2023-02-02 20:11:43', false),
('Dragan', '12345', NULL, '2023-02-02 20:11:43', false);


-- 08 Change Primary Key
ALTER TABLE users
DROP PRIMARY KEY,
ADD CONSTRAINT pk_users
PRIMARY KEY (id, username);

-- 09 Set Default Value of a Field

ALTER TABLE users
CHANGE COLUMN last_login_time last_login_time DATETIME DEFAULT NOW();


-- 10 Set Unique Field

ALTER TABLE users
DROP PRIMARY KEY,
ADD PRIMARY KEY (id);

ALTER TABLE users
MODIFY username VARCHAR(30) NOT NULL UNIQUE;

-- 11 Movies Database

CREATE TABLE directors(
id INT UNIQUE AUTO_INCREMENT NOT NULL PRIMARY KEY,
director_name VARCHAR(100) NOT NULL,
notes TEXT
);

CREATE TABLE genres(
id INT NOT NULL UNIQUE AUTO_INCREMENT PRIMARY KEY,
genre_name VARCHAR(100) NOT NULL,
notes TEXT
);

CREATE TABLE categories(
id INT NOT NULL UNIQUE AUTO_INCREMENT PRIMARY KEY,
category_name VARCHAR (100) NOT NULL,
notes text
);


CREATE TABLE movies(
id INT NOT NULL UNIQUE AUTO_INCREMENT PRIMARY KEY,
title VARCHAR(255) NOT NULL,
director_id INT,
copyright_yeat DATE,
length DECIMAL(10,2),
genre_id INT,
category_id INT,
rating DECIMAL(5,2),
notes TEXT
);


INSERT INTO directors VALUES
(1, 'Pesho', 'Mladost'),
(2, 'Gosho', 'Mladost'),
(3, 'Stamat', 'Mladost'),
(4, 'Ivan', 'Mladost'),
(5, 'Pesho', 'Sci-fi');


INSERT INTO genres VALUES
(1, 'Sci-Fi', 'Mladost'),
(2, 'Triller', 'Mladost'),
(3, 'Actopm', 'Mladost'),
(4, 'Ivan', 'Mladost'),
(5, 'Pehso', 'Sci-fi');

INSERT INTO categories VALUES
(1, 'Above 18', 'Mladost'),
(2, 'Below 18', 'Mladost'),
(3, 'Stamat', 'Mladost'),
(4, 'Ivan', 'Mladost'),
(5, 'Pesho', 'Sci-fi');

INSERT INTO movies VALUES
(1, 'Harry Poter', 1 , '2003-12-12', 2.30, 3 , 2, 9.5, 'Potter'),
(2, 'Castle', 1 , '2003-12-12', 2.30, 3 , 2, 9.5, 'Potter'),
(3, 'Pod prikritie', 1 , '2003-12-12', 2.30, 3 , 2, 9.5, 'Potter'),
(4, 'Listopad', 1 , '2003-12-12', 2.30, 3 , 2, 9.5, 'Potter'),
(5, 'Test', 1 , '2003-12-12', 2.30, 3 , 2, 9.5, 'Potter');

-- 12 Car Rental Database
CREATE TABLE categories(
id INT PRIMARY KEY AUTO_INCREMENT,
category VARCHAR(100),
daily_rate DOUBLE(10,2),
weekly_rate DOUBLE(10,2),
monthly_rate DOUBLE(10,2),
weekend_rate DOUBLE(10,2)
);



CREATE TABLE cars(
id INT PRIMARY KEY AUTO_INCREMENT,
plate_number VARCHAR(10),
make VARCHAR(50),
model VARCHAR(50),
car_year DATE,
category_id INT,
doors INT,
picture BLOB,
car_condition VARCHAR(50),
available BOOLEAN
);

CREATE TABLE employees(
id INT PRIMARY KEY AUTO_INCREMENT,
first_name VARCHAR(60),
last_name VARCHAR(60),
title VARCHAR(100),
notes TEXT
);

CREATE TABLE customers(
id INT PRIMARY KEY AUTO_INCREMENT,
driver_licence_number INT,
full_name VARCHAR(200),
address VARCHAR(255),
city VARCHAR(60),
zip_code INT,
notes TEXT
);


CREATE TABLE rental_orders(
id INT PRIMARY KEY AUTO_INCREMENT,
employee_id INT,
customer_id INT,
car_id INT,
car_condition VARCHAR(60),
tank_level DOUBLE (5,2),
kilometrage_start INT,
kilometrage_end INT,
total_kilometrage INT,
start_date DATE,
end_date DATE,
total_days INT,
rate_applied DOUBLE (5,2),
tax_rate DOUBLE (5,2),
order_status VARCHAR(50),
notes TEXT
);

INSERT INTO categories(category, daily_rate, weekly_rate, monthly_rate, weekend_rate) VALUES
('SUV', 12, 20.5, 30.5, 40),
('Motorcycle', 12, 20.5, 30.5, 40),
('Bike', 12, 20.5, 30.5, 40);


INSERT INTO cars(plate_number, make, model, car_year, category_id, doors, picture, car_condition, available) VALUES
('SV1111SV', 'Toyota', 'Prius', '2014-12-31',5,4,NULL, 'NOT GOOD NOT BAD', true),
('SV1222SV', 'Toyota', 'Prius', '2014-12-31',5,4,NULL, 'NOT GOOD NOT BAD', true),
('SV1333SV', 'Toyota', 'Prius', '2014-12-31',5,4,NULL, 'NOT GOOD NOT BAD', true);

INSERT INTO employees (first_name, last_name, title, notes) VALUES
('Gosho', 'Georgiev','Sales','Vacation'),
('Pesho', 'Georgiev','Sales','Vacation'),
('Ivan', 'Georgiev','Sales','Vacation');


INSERT INTO customers (driver_licence_number, full_name, address, city, zip_code, notes) VALUES
(12345, 'Gosho Georgiev', 'Oborishte 15', 'Sofia', 1000, 'Test'),
(12345, 'Gosho Georgiev', 'Oborishte 15', 'Sofia', 1000, 'Test'),
(12345, 'Gosho Georgiev', 'Oborishte 15', 'Sofia', 1000, 'Test');


INSERT INTO rental_orders (employee_id, customer_id, car_id, car_condition, tank_level, kilometrage_start, kilometrage_end, total_kilometrage, start_date, end_date, total_days, rate_applied, tax_rate, order_status, notes) VALUES
(1,1,1,'Good', 100, 50000, 60000, 10000, '2024-09-09', '2024-09-10', 1,5.5,10,'Finished', 'Test'),
(2,1,1,'Good', 100, 50000, 60000, 10000, '2024-09-09', '2024-09-10', 1,5.5,10,'Finished', 'Test'),
(3,1,1,'Good', 100, 50000, 60000, 10000, '2024-09-09', '2024-09-10', 1, 5.5,10,'Finished', 'Test');


-- 13 Basic Insert

INSERT INTO towns(name) VALUES
('Sofia'),
('Plovdiv'),
('Varna'),
('Burgas');

INSERT INTO departments(name) VALUES
('Engineering'),
('Sales'),
('Marketing'),
('Software Development'),
('Quality Assurance');

INSERT INTO employees(first_name, middle_name, last_name, job_title, department_id, hire_date, salary) VALUES
('Ivan', 'Ivanov', 'Ivanov', '.NET Developer', 4, '2013-02-01', 3500 ),
('Petar', 'Petrov', 'Petrov', 'Senior Engineer', 1, '2004-03-02', 4000 ),
('Maria', 'Petrova', 'Ivanova', 'Intern', 5, '2016-08-28', 525.25 ),
('Georgi', 'Terziev', 'Ivanov', 'CEO', 2, '2007-12-09', 3000 ),
('Peter', 'Pan', 'Pan', 'Intern', 3, '2016-8-28', 599.88 );

-- 14 Basic Select All Fields
SELECT * FROM towns;
SELECT * FROM employees;
SELECT * FROM departments;


-- 15 Basic Select All Fields and Order Them

SELECT * FROM towns ORDER BY name;
SELECT * FROM departments ORDER BY name;
SELECT * FROM employees ORDER BY salary DESC;

-- 16 Basic Select Some Fields

SELECT name FROM towns ORDER BY name;
SELECT name FROM departments ORDER BY name;
SELECT first_name, last_name, job_title, salary FROM employees ORDER BY salary DESC;


-- 17 Increase Employees Salary

UPDATE employees SET salary = salary * 1.10;
SELECT salary FROM employees;


