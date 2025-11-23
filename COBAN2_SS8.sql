 CREATE DATABASE Employees_MN;
CREATE TABLE Employee (
    employee_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    department VARCHAR(50),
    salary DECIMAL(10,2),
    hire_date DATE
);
INSERT INTO Employee (employee_id, full_name, department, salary, hire_date) VALUES
(1, 'Nguyen Van A', 'IT', 1500.00, '2015-03-15'),
(2, 'Tran Thi B', 'Sales', 1200.00, '2018-07-20'),
(3, 'Le Van C', 'HR', 1000.00, '2016-01-10'),
(4, 'Pham Thi D', 'IT', 1600.00, '2019-11-05'),
(5, 'Hoang Van E', 'Sales', 1300.00, '2017-05-12');


SELECT COUNT(*) AS number_of_employees FROM Employees;

SELECT SUM(salary) AS total_monthly_salary FROM Employees;

SELECT AVG(salary) AS average_salary FROM Employees;

SELECT MAX(salary) AS highest_salary FROM Employees;

SELECT MIN(salary) AS lowest_salary FROM Employees;

SELECT MIN(hire_date) AS earliest_hire_date FROM Employees;

SELECT SUM(salary) AS it_department_salary
FROM Employees
WHERE department = 'IT';