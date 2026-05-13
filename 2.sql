use employee;
CREATE TABLE employee1(
    employee_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL,
    exp INT CHECK (exp >= 2),
    salary INT CHECK (salary BETWEEN 12000 AND 30000),
    department_name VARCHAR(20) 
        CHECK (department_name IN ('HR', 'Sales', 'Accts', 'IT')),
    manager_name VARCHAR(50)
);
INSERT INTO employee1
(name, exp, salary, department_name, manager_name)
VALUES
('Aman', 3, 15000, 'HR', 'Raj'),
('Ankit', 5, 22000, 'Sales', 'Ravi'),
('Ajay', 4, 18000, 'IT', 'Raj'),
('Sneha', 6, 27000, 'Accts', 'Kiran'),
('Arjun', 2, 12000, 'HR', 'Ravi'),
('Pooja', 7, 30000, 'Sales', 'Kiran');

SELECT employee_id, name, salary
FROM employee1;

SELECT employee_id AS 'Employee ID',
       name AS 'Name of Employee',
       salary AS 'Salary of Employee'
FROM employee1;

SELECT name,
       salary,
       salary + 2000 AS incremented_salary
FROM employee1;

SELECT department_name,
       SUM(salary) AS total_salary
FROM employee1
GROUP BY department_name;

SELECT department_name,
       SUM(salary) AS total_salary,
       MAX(salary) AS maximum_salary,
       AVG(salary) AS average_salary
FROM employee1
GROUP BY department_name;

SELECT *
FROM employee1
ORDER BY salary;

SELECT ROW_NUMBER() OVER(ORDER BY employee_id) AS sequence_no,
       name
FROM employee1;

SELECT name,
       salary,
       RANK() OVER(ORDER BY salary DESC) AS ranking
FROM employee1;

ALTER TABLE employee1
ADD age INT;

ALTER TABLE employee1
MODIFY age INT DEFAULT 26 CHECK(age BETWEEN 26 AND 60);

UPDATE employee1
SET age = 26;

SELECT COUNT(DISTINCT department_name) AS total_departments
FROM employee1;

SELECT UPPER(name)
FROM employee1;

SELECT SUBSTRING(name,1,4)
FROM employee1;

SELECT name,
       INSTR(name,'a')
FROM employee1;

SELECT department_name,
       COUNT(*) AS total_employees
FROM employee1
GROUP BY department_name;

SELECT manager_name,
       COUNT(*) AS total_employees
FROM employee1
GROUP BY manager_name;

SELECT *
FROM employee1
WHERE employee_id IN (101,102,110);

SELECT *
FROM employee1
WHERE employee_id BETWEEN 101 AND 110;

SELECT *
FROM employee1
WHERE department_name = 'HR';

SELECT *
FROM employee1
WHERE department_name IN ('HR','Accts');

SELECT *
FROM employee1
WHERE name LIKE 'A%';

SELECT *
FROM employee1
WHERE name LIKE '%a%';

SELECT department_name,
       AVG(salary) AS avg_salary
FROM employee1
GROUP BY department_name
HAVING AVG(salary) < 12000;

SELECT *
FROM employee1
WHERE department_name != 'Accts'
AND salary NOT BETWEEN 10000 AND 20000;