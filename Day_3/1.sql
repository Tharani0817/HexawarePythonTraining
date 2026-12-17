SELECT VERSION(), CURRENT_USER();
CREATE DATABASE IF NOT EXISTS EmployeeDB;
SHOW DATABASES;
USE EmployeeDB;
CREATE TABLE Department (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50) NOT NULL UNIQUE
) ENGINE=InnoDB;
CREATE TABLE Employee (
    eid INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    age INT NOT NULL CHECK (age BETWEEN 18 AND 65),
    salary DECIMAL(10,2) NOT NULL CHECK (salary >= 0),
    designation VARCHAR(50) NOT NULL,
    dept_id INT,
    manager_id INT,
    joining_date DATE NOT NULL,
    email VARCHAR(100) UNIQUE,
    FOREIGN KEY (dept_id) REFERENCES Department(dept_id),
    FOREIGN KEY (manager_id) REFERENCES Employee(eid)
) ENGINE=InnoDB;

SHOW TABLES;
DESC Department;

DESC Employee;
select database();

INSERT INTO Department VALUES
(10, 'Engineering'),
(20, 'Quality Assurance'),
(30, 'Operations'),
(40, 'Finance');
SELECT * FROM Department;

INSERT INTO Employee
(eid, name, age, salary, designation, dept_id, manager_id, joining_date, email)
VALUES
(1, 'Kiran', 30, 60000, 'Manager', 10, NULL,
 '2021-01-10', 'kiran@example.com'),

(2, 'Arjun', 35, 75000, 'Manager', 30, NULL,
 '2020-03-15', 'arjun@example.com');
 INSERT INTO Employee
(eid, name, age, salary, designation, dept_id, manager_id,
 joining_date, email)
VALUES
(3, 'Rahul', 25, 35000, 'Developer', 10, 1,
 '2023-06-01', 'rahul@example.com'),

(4, 'Priya', 28, 45000, 'Tester', 20, 1,
 '2022-08-12', 'priya@example.com'),

(5, 'Sneha', 24, 30000, 'Developer', 10, 1,
 '2024-01-08', NULL),

(6, 'Meera', 29, 50000, 'Analyst', NULL, 2,
 '2022-11-05', 'meera@example.com');
 
 SELECT * FROM Employee;

START TRANSACTION;
INSERT INTO Employee
(name, age, salary, designation, dept_id, joining_date)
VALUES
('ram', 26, 38000, 'Tester', 20, '2025-01-10');
SELECT LAST_INSERT_ID() AS new_id;
ROLLBACK;

START TRANSACTION;

INSERT INTO Employee
(name, age, salary, designation, joining_date)
VALUES
('Varun', 25, 32000, 'Developer', '2025-02-01'),
('Neha', 27, 42000, 'Tester', '2025-02-02');

SELECT ROW_COUNT() AS inserted_rows;

ROLLBACK;

CREATE TEMPORARY TABLE ManagerNames (
    name VARCHAR(100)
);
INSERT INTO ManagerNames (name)
SELECT name
FROM Employee
WHERE designation = 'Manager';
SELECT * FROM ManagerNames;
DROP TEMPORARY TABLE ManagerNames;
SELECT * FROM Employee ORDER BY eid;
SELECT *
FROM Employee
WHERE eid = 3;
SELECT *
FROM Employee
WHERE name = 'Priya';
SELECT
    name AS employee_name,
    salary * 12 AS annual_salary
FROM Employee
WHERE eid = 3;

SELECT name
FROM Employee
WHERE salary >= 45000;

SELECT name
FROM Employee
WHERE age > 25 AND salary > 40000;

SELECT name
FROM Employee
WHERE (designation = 'Manager' OR designation = 'Developer')
AND salary >= 35000;

SELECT name
FROM Employee
WHERE NOT designation = 'Manager';

SELECT name, salary
FROM Employee
WHERE salary BETWEEN 30000 AND 50000;

SELECT name, designation
FROM Employee
WHERE designation IN ('Manager', 'Tester');

SELECT name, designation
FROM Employee
WHERE designation NOT IN ('Manager', 'Tester');

SELECT name
FROM Employee
WHERE name LIKE '%a';

SELECT name
FROM Employee
WHERE name LIKE '_a%';

SELECT name, joining_date
FROM Employee
WHERE joining_date >= '2022-01-01'
AND joining_date < '2023-01-01';

SELECT name
FROM Employee
WHERE email IS NULL;
SELECT name
FROM Employee
WHERE dept_id IS NOT NULL;
SELECT
    name,
    COALESCE(email, 'Not provided') AS contact
FROM Employee
WHERE eid = 5;

SELECT
    UPPER(name),
    CHAR_LENGTH(name),
    CONCAT(name, ' - ', designation) AS label
FROM Employee
WHERE eid = 3;

SELECT
    ROUND(salary * 1.075, 2) AS proposed_salary,
    YEAR(joining_date) AS joined_year
FROM Employee
WHERE eid = 3;
SELECT CURRENT_DATE();

SELECT name, designation, salary
FROM Employee
ORDER BY designation ASC, salary DESC, eid ASC;

SELECT name, salary
FROM Employee
ORDER BY salary DESC, eid ASC
LIMIT 3;

SELECT eid, name
FROM Employee
ORDER BY eid
LIMIT 2 OFFSET 3;

SELECT DISTINCT designation
FROM Employee
ORDER BY designation;

START TRANSACTION;
SELECT eid, name, salary
FROM Employee
WHERE eid = 3;
UPDATE Employee
SET salary = 35000
WHERE eid = 3;
SELECT eid, name, salary
FROM Employee
WHERE eid = 3;

ROLLBACK;
select * from employee;

START TRANSACTION;

UPDATE Employee
SET
    age = 29,
    salary = 55000,
    designation = 'Senior Tester'
WHERE eid = 4;

SELECT *
FROM Employee
WHERE eid = 4;

ROLLBACK;

START TRANSACTION;

UPDATE Employee
SET salary = salary + 5000
WHERE designation = 'Developer';

SELECT name, salary,eid
FROM Employee
WHERE designation = 'Developer';

ROLLBACK;


START TRANSACTION;

SELECT * FROM Employee WHERE eid = 5;

DELETE FROM Employee
WHERE eid = 5;

SELECT COUNT(*) FROM Employee;

ROLLBACK;

START TRANSACTION;

SELECT eid, name
FROM Employee
WHERE salary < 40000;
DELETE FROM Employee
WHERE eid IN (3, 5);
SELECT COUNT(*) FROM Employee;

ROLLBACK;
delete from employee where eid=7;

CREATE TABLE Employee_DeleteLab (
    eid INT PRIMARY KEY
);
INSERT INTO Employee_DeleteLab
SELECT eid FROM Employee;
SELECT * FROM Employee_DeleteLab;

