/*List employee name and their department name*/
USE join_practice;
select e.name, d.dept_name from employees e
inner join departments d on e.dept_id = d.dept_id;

/*List all employees even if they don't belong to a department.*/
select e.name, d.dept_name from employees e
left join departments d on e.dept_id = d.dept_id;

/*List all departments even if they have no employees.*/
select d.dept_name, e.name from departments d
inner join employees e
on d.dept_id = e.dept_id;

/*Find employees working in IT department.*/
select e.name from employees e
left join departments d
on e.dept_id = d.dept_id where d.dept_name='IT';

/*Find employees whose department is NULL.*/
select e.name from employees e where dept_id is null;

/*Display employee name and salary with department name.*/
select e.name, e.salary, d.dept_name from employees e
left join departments d on e.dept_id = d.dept_id;

/*Count employees in each department.*/
select d.dept_name, count(d.dept_id) from departments d
left join employees e on
d.dept_id = e.dept_id
group by(d.dept_id);

/*Find departments having more than 1 employee.*/
select d.dept_name, count(e.dept_id) as empCount from departments d
inner join  employees e
on d.dept_id = e.dept_id
group by(d.dept_id)
having empCount > 1;
