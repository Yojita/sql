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