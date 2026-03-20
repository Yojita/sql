/*Find highest salary employee in each department.*/
SELECT e.name, d.dept_name
FROM employees e
         JOIN departments d
              ON e.dept_id = d.dept_id
WHERE e.salary = (
    SELECT MAX(salary)
    FROM employees
    WHERE dept_id = e.dept_id
);

/*Find employees earning more than their manager.*/
select e.name, em.name  from employees e
join employees em
on e.manager_id = em.emp_id
where e.salary > em.salary;

/*Find department with maximum total salary.*/
select d.dept_name from departments d
left join  employees e
on d.dept_id = e.dept_id
group by(d.dept_id)
    having
sum(e.salary)
order by (sum(e.salary)) desc
limit 1;

/*Find employees working in same department as Alice.*/
select e.name from employees e
where e.dept_id = (select dept_id from employees where name = 'Alice');

/*Find employees not working in HR department.*/
select e.name from employees e
join departments d
on e.dept_id = d.dept_id
where dept_name !='HR';

/*List departments with average salary > 60000.*/
select d.dept_name from departments d
join employees e on e.dept_id = d.dept_id
group by(d.dept_id) having (avg(e.salary > 60000));

/*Find managers who manage more than one employee.*/
select em.name em from employees em
join employees e on em.emp_id = e.manager_id
group by(em.name) having (count(e.emp_id )> 1);

/*Find second highest salary in each department.*/
select d.dept_name, d.dept_id from departments d
join employees e on e.dept_id = d.dept_id
group by(dept_id) order by(e.salary) desc limit 1 offset 1;