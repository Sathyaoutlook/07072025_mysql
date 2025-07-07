-- ✅ 1. Employee Performance Analyzer

CREATE DATABASE EmployeeDB;
USE EmployeeDB;

CREATE TABLE Departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50) NOT NULL
);

CREATE TABLE Employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(100) NOT NULL,
    dept_id INT,
    performance_rating INT,
    FOREIGN KEY (dept_id) REFERENCES Departments(dept_id)
);

CREATE TABLE Salaries (
    emp_id INT PRIMARY KEY,
    salary DECIMAL(10,2) CHECK (salary > 3000),
    FOREIGN KEY (emp_id) REFERENCES Employees(emp_id)
);

INSERT INTO Departments VALUES 
(1, 'HR'),
(2, 'Engineering'),
(3, 'Sales');

INSERT INTO Employees VALUES 
(101, 'Alice', 2, 9),
(102, 'Bob', 1, 7),
(103, 'Charlie', 2, 10),
(104, 'Diana', 3, 6),
(105, 'Eve', 3, 8);

INSERT INTO Salaries VALUES 
(101, 7500),
(102, 5000),
(103, 8200),
(104, 4800),
(105, 6900);

SELECT emp_name, performance_rating 
FROM Employees 
WHERE performance_rating > 7 
ORDER BY performance_rating DESC;

SELECT d.dept_name, AVG(s.salary) AS avg_salary
FROM Employees e
JOIN Departments d ON e.dept_id = d.dept_id
JOIN Salaries s ON e.emp_id = s.emp_id
GROUP BY d.dept_name;

SELECT emp_name, 
       CASE 
           WHEN salary >= 8000 THEN 'High'
           WHEN salary >= 6000 THEN 'Medium'
           ELSE 'Low'
       END AS salary_category
FROM Employees e
JOIN Salaries s ON e.emp_id = s.emp_id;

START TRANSACTION;
UPDATE Salaries SET salary = salary + 500 WHERE emp_id = 104;
ROLLBACK;
