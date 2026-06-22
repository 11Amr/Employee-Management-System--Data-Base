select * from employees


-- Create New Table 
CREATE TABLE students (    id INTEGER PRIMARY KEY,    first_name TEXT,    
last_name TEXT,    address TEXT,    city TEXT,    country TEXT,    birth_date DATE);

select * from students


-- Drop City Column
Alter table students drop city 

-- Add City Column 
Alter Table students add city TEXT


-- Delete Students Table 
drop table students 

-- ---------------------------------------------------------------------------------------------------
-- Second Session 
-- 1 ) Create Students Table 
CREATE TABLE students (
    student_id INTEGER PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    birth_date DATE,
    address TEXT,
    city TEXT,
    gender TEXT CHECK (gender IN ('M', 'F')),
    grade_level INTEGER,
    gpa FLOAT
);


-- 2 ) Create Employee Table 
CREATE TABLE employee (
    ssn INTEGER PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    birth_date DATE,
    address TEXT,
    gender TEXT CHECK (gender IN ('M', 'F')),
    salary INTEGER CHECK (salary IN ('1000','15000')),
    manager_ssn INTEGER,
    dept_no INTEGER
);

drop Table employee
-- _________________________________________________________________________________________________________________________________

Create Table Students (
Student_ID INTEGER PRIMARY KEY ,
First_Name TEXT NOT NULL , 
Last_Name TEXT NOT NULL , 
Birth_Date DATE ,
Address TEXT ,
City TEXT ,
Gender TEXT CHECK (Gender IN ('M','F')),
Grade_Level INTEGER ,
GPA FLOAT 
);


select * from students




Create Table Emp (
ssn INTEGER PRIMARY KEY ,
first_name TEXT NOT NULL ,
last_name TEXT NOT NULL,
birth_date  DATE ,
address text ,
gender TEXT CHECK (gender IN ('M','F')),
salary INTEGER CHECK (salary IN ('1000'and '15000')),
-- salary INT CHECK (salary >= 1000 AND salary <= 15000)
manager_ssn INTEGER ,
dept_no INTEGER 
);

select * from emp;

-- Basic INSET 
INSERT INTO emp 
VALUES (102672 , 'Ahmed ' , 'mumtaz ' , ' 2001-04-14 ' , 'Sidi Bishr ' , 'M' , 15000 , 200 , 1);

INSERT INTO emp 
VALUES (102673 , 'Mohamed ' , 'mmumtaz ' , ' 2001-04-14 ' , 'Sidi Bishr ' , 'M' , 15000 , 200 , 1);

-- INSERT WITH COLUMNS NAMES 
INSERT INTO emp (ssn , first_name , last_name , birth_date , address , gender , salary , manager_ssn , dept_no)
VALUES (10991 , 'Ahmed ' , 'Kamel ',' 2001-05-14 ' , 'bahrry' , 'M' , 1000 , 300 , 10  );


-- INSERT WITH Specific Columns 
INSERT INTO emp (ssn , first_name ,last_name ,  gender , salary )
VALUES (100 , "Amgad" , 'Business Man ', 'M' , 15000);


-- INSERT WITH Mutli Records 
INSERT INTO emp (ssn , first_name ,last_name ,  gender , salary )
VALUES (101 , "Mahmoud Tarek " , 'Business Man ', 'M' , 15000) ,
 (102 , "AMR" , 'Business Man Man  ', 'M' , 15000) ,
  (103 , "Menna" , 'Business Woman   ', 'F' , 15000);



-- Update Commands
-- -------------------------------------------------------------------------------------------------------
UPDATE emp 
set salary = 1000 
where ssn = 101 ;

select * from emp; 


UPDATE emp 
set salary = 1000 
where ssn  = 14 ;

-- Note : To Disable Safe Update 
SET SQL_SAFE_UPDATES = 0;

Update emp 
set salary = 15000 ;

SELECT * FROM emp ; 

-- Note : To Enable Safe Update 
SET SQL_SAFE_UPDATES = 1;


-- Delete Commands
-- -------------------------------------------------------------------------------------------------------
select * from emp; 

Delete From emp
Where ssn = 102672 ;


set SQL_SAFE_UPDATES=0;
Delete From emp ;

set SQL_SAFE_UPDATES=1;


SELECT * from emp ;
SELECT first_name from emp ;


SELECT * from emp
Where Salary < 1000;

SELECT first_name , last_name from emp
Where Salary = 1000;

-- Truncate Commands
-- -------------------------------------------------------------------------------------------------------
truncate table emp;
drop table employees;
-- --------------------------------------------------------------------------------------------------------------------------------------------
--                                                   Complete DML Commands 

-- 1 - Create 2 Tables departments , employees 

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50)
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    name VARCHAR(50),
    salary INT,
    dept_id INT,
    age INT,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

-- 2. INSERT (Add Data)
INSERT INTO departments 
VALUES 
(1, 'HR'), 
(2, 'IT'),
(3, 'Finance');

INSERT INTO employees VALUES 
(101, 'Ahmed', 5000, 1, 25),
(102, 'Sara', 7000, 2, 30),
(103, 'Ali', 6000, 2, 28),
(104, 'Mona', 8000, 3, 35);

-- 3. SELECT (Retrieve Data)
SELECT * FROM employees;
SELECT * FROM departments;


-- 4. UPDATE (Modify Data)
UPDATE employees
SET salary = 9000
WHERE emp_id = 101;

-- 5. DELETE (Remove Data)
DELETE FROM employees
WHERE emp_id = 104;

-- 6. TRUNCATE
TRUNCATE TABLE employees; 

-- 7. Comparison & Logical Operators
SELECT * FROM employees;


SELECT * FROM employees
WHERE salary > 6000 AND age <= 35;

SELECT * FROM employees
WHERE salary = 7000 OR dept_id = 1;

SELECT * FROM employees
WHERE NOT dept_id = 2;

-- 8. LIKE Operator

SELECT * FROM employees
WHERE name LIKE 'A%';   -- starts with A

SELECT * FROM employees
WHERE name LIKE '%a';   -- ends with a

select * from employees
where age LIKE '%2%' ;

SELECT * FROM employees 
WHERE name LIKE '_a%';

SELECT * FROM employees 
WHERE name LIKE 'Ahm_d';

SELECT * FROM employees
WHERE name not LIKE 'ah%';

SELECT * FROM employees
WHERE name not LIKE 'ah%' and salary > 6000 ;


-- 9. Alias
SELECT name AS employee_name, salary AS emp_salary
FROM employees;


SELECT * FROM emp ;
INSERT INTO emp 
VALUES (14 , '' , '' , ' 2001-4-14 ', 'Sidi bishr Seif Street ' , 'M' , 15000 , 5 , 1 ) ; 

UPDATE emp 
set first_name = 'Mohamed'
WHERE ssn = 14 ; 

UPDATE emp 
set last_name = 'Mumtaz'
WHERE ssn = 14 ; 

SELECT CONCAT(first_name, ' ', last_name) AS fullname 
FROM emp
WHERE ssn = 14 ;



-- 10. ORDER BY
SELECT * FROM employees
ORDER BY salary DESC;

select * from employees
order by salary ASC ;


-- 11. DISTINCT
SELECT DISTINCT dept_id
FROM employees;

SELECT * FROM employees ;
SELECT * FROM departments;

-- 12. JOINS
--    INNER JOIN
--         To Show Employee Name and Department Name He Works for 

SELECT name, dept_name
FROM employees 
INNER JOIN departments 
ON employees.dept_id = departments.dept_id; 

-- and we make this by make ALIAS
--          This Equi Join 
SELECT e.name, d.dept_name
FROM employees e , departments d
WHERE e.dept_id = d.dept_id;

--          This Inner Join  Join 
SELECT e.name, d.dept_name
FROM employees e
INNER JOIN departments d
ON e.dept_id = d.dept_id;


-- LEFT JOIN
SELECT * FROM employees;

SELECT e.name, d.dept_name
FROM employees e
LEFT JOIN departments d
ON e.dept_id = d.dept_id;

-- SELF JOIN
SELECT A.name AS Employee, B.name AS Manager
FROM employees A
JOIN employees B
ON A.dept_id = B.dept_id;



-- 13. Subqueries
SELECT * FROM employees ;

SELECT name, salary
FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees);


-- 14. Aggregate Functions
SELECT * FROM employees;

SELECT 
    MAX(salary) AS max_salary,
    MIN(salary) AS min_salary,
    COUNT(*) AS total_employees
FROM employees;

-- 15. GROUP BY
SELECT * FROM departments ;
SELECT * FROM employees ;

SELECT dept_id, COUNT(*) AS Total_Employees
FROM employees
GROUP BY dept_id 
order by dept_id DESC;


-- 16. HAVING
SELECT dept_id, COUNT(*) AS total_Employees
FROM employees
GROUP BY dept_id
HAVING COUNT(*) > 1;  -- more than 1 employee

-- 17. VIEWS
CREATE VIEW emp_view AS
SELECT e.name, e.salary, d.dept_name
FROM employees e
INNER JOIN departments d
ON e.dept_id = d.dept_id;

SELECT * FROM emp_view;

-- Create View with Condition
CREATE VIEW high_salary_emp AS
SELECT name, salary
FROM employees
WHERE salary > 6000;

SELECT * FROM high_salary_emp;

--  Update View
CREATE OR REPLACE VIEW emp_view AS
SELECT name, salary
FROM employees;

-- Drop View
DROP VIEW emp_view;



-- Finally Delete This employees , departments 
drop table employees ;
drop table departments ;