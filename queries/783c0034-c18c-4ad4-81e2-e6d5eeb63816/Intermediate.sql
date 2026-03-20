/*List employees and their manager names.*/
select e.name as employeeName, em.name as managerName from employees e
left join employees em on e.manager_id = em.emp_id;

/*Find employees who do not have managers.*/
select e.name asemployeeName from employees e where e.manager_id is null;

/*Find employees who are not assigned to any project.*/
select e.name as employeeName from employees e
left join employee_projects ep
on e.emp_id = ep.emp_id
where ep.project_id is null;

/*Find projects with no employees assigned.*/
select p.project_name from projects p
left join employee_projects ep
on p.project_id = ep.project_id
where ep.emp_id is null;

/*List employee name with project name.*/
select e.name as employeeName, p.project_name as projectName from employees e
left join projects p on e.dept_id = p.dept_id;

/*Find employees working on Payment Gateway project.*/
select e.name as employeeName from employees e
    left join projects p on e.dept_id = p.dept_id
where p.project_name = 'Payment Gateway';

/*Find number of employees working on each project.*/
select p.project_name, count(ep.project_id) as empCount from projects p
left join employee_projects ep on ep.project_id = p.project_id
group by(p.project_id);

/*Find departments that have projects but no employees.*/
select d.dept_name from departments d
left join employees e on d.dept_id = e.dept_id
where e.dept_id is null;