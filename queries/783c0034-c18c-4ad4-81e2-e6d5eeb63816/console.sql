
CREATE DATABASE join_practice;

USE join_practice;
CREATE TABLE departments (
                             dept_id INT PRIMARY KEY,
                             dept_name VARCHAR(50)
);

CREATE TABLE employees (
                           emp_id INT PRIMARY KEY,
                           name VARCHAR(50),
                           salary INT,
                           dept_id INT,
                           manager_id INT
);

CREATE TABLE projects (
                          project_id INT PRIMARY KEY,
                          project_name VARCHAR(50),
                          dept_id INT
);

CREATE TABLE employee_projects (
                                   emp_id INT,
                                   project_id INT
);

select database();
INSERT INTO departments VALUES
                            (10,'HR'),
                            (20,'IT'),
                            (30,'Finance'),
                            (40,'Marketing');

INSERT INTO employees VALUES
                          (1,'Alice',60000,10,NULL),
                          (2,'Bob',70000,20,1),
                          (3,'Charlie',80000,20,1),
                          (4,'David',55000,30,2),
                          (5,'Eva',90000,NULL,2),
                          (6,'Frank',50000,10,1);

INSERT INTO projects VALUES
                         (101,'Recruitment System',10),
                         (102,'Payment Gateway',20),
                         (103,'Tax System',30),
                         (104,'Ad Campaign',40);

INSERT INTO employee_projects VALUES
                                  (1,101),
                                  (2,102),
                                  (3,102),
                                  (4,103),
                                  (6,101);

select * from employees;
SELECT *
FROM employees
WHERE name LIKE 'A%';
select salary from employees order by salary desc;
select * from employees order by dept_id desc, salary desc;
select dept_id, avg(salary) from employees group by dept_id having avg(salary) > 60000;




