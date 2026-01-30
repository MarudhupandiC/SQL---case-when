
-- use january_2026

-- select 
-- emp_name,
-- department,
-- salary from employees main
-- where exists (
-- select 1
-- from employees sub
-- where sub.department = main.department
-- group by sub.department
-- having main.salary > avg(sub.salary)
-- )

-- select 
-- emp_name,
-- department,
-- salary from employees main
-- where exists (
-- select 1
-- from employees sub
-- where sub.department = main.department
-- group by sub.department
-- having main.salary > avg(sub.salary)
-- )

-- select 
-- emp_name,
-- department,
-- salary from employees main
-- where exists (
-- select 1 from employees sub
-- where sub.department = main.department
-- group by sub.department
-- having main.salary > avg(sub.salary)
-- )

-- select 
-- emp_name,
-- department,
-- salary from employees main
-- where exists (
-- select 1 from employees sub
-- where sub.department = main.department
-- group by sub.department
-- having count(*) > 1
-- )

-- select 
-- emp_name,
-- department,
-- salary from employees main 
-- where exists (
-- select 1 from employees sub
-- where sub.department = main.department
-- group by department
-- having count(*) = 1
-- )

-- select * from employees

-- select 
-- main.emp_name,
-- main.department,
-- main.salary from employees main
-- where not exists (
-- select 1 from employees sub
-- where sub.department = main.department
-- and sub.salary > main.salary
-- )

-- select 
-- main.emp_name,
-- main.department,
-- main.salary from employees main
-- where exists (
-- select 1 from employees sub 
-- where sub.department = main.department
-- and sub.salary > main.salary
-- )

-- select * from employees

-- select 
-- emp_name,
-- department,
-- salary,
-- case
-- when salary >= 50000 then 'High'
-- when salary >= 30000 then 'Medium'
-- else 'Low'
-- end as Salary_level
-- from employees

-- select
-- emp_name,
-- department,
-- salary,
-- case
-- when salary >= avg(salary) over(partition by department)
-- then 'Above salary'
-- else 'Below salary'
-- end as salary_grade
-- from employees

-- select
-- emp_name,
-- department,
-- salary,
-- case
-- when salary >= avg(salary) over(partition by department
-- order by salary) 
-- then 'Above salary'
-- else 'Below salary'
-- end as salary_grade
-- from employees

-- select
-- department,
-- count(case when salary >= 50000 then 1 end) as 'High count',
-- count(case when salary between 35000 and 49999 then 1 end) as 'Medium count',
-- count(case when salary < 30000 then 1 end) as 'Low count' 
-- from employees
-- group by department


-- select
-- department,
-- count(case when salary >= 50000 then 1 end) as 'Highest Salary',
-- count(case when salary between 30000 and 49999 then 1 end) 'Medium Salary',
-- count(case when salary < 30000 then 1 end) as 'Lowest Salary'
-- from employees 
-- group by department

-- select
-- department,
-- sum(salary) as total_salary
-- from employees
-- group by department

-- select
-- department,
-- sum(case when salary >= 50000 then salary else 0 end) as 'Higher salary ',
-- sum(case when salary between 30000 and 49999 then salary else 0 end) as 'Medium salary',
-- sum(case when salary < 30000 then salary else 0 end) as 'Lowest salary'
-- from employees
-- group by department

-- select
-- department,
-- avg(case when salary >= 50000 then salary end) as 'Higher salary',
-- avg(case when salary between 30000 and 49999 then salary end) as 'Medium salary',
-- avg(case when salary < 30000 then salary end) as 'Lowest salary'
-- from employees
-- group by department

-- select
-- emp_name,
-- department,
-- salary
-- from employees
-- order by
-- case
-- when salary >= 50000 then 1
-- when salary >= 35000 then 2
-- else 3
-- end,
-- salary desc

-- select
-- emp_name,
-- department,
-- salary,
-- rank() over(
-- order by
-- case 
-- when salary >= 50000 then 1
-- when salary >= 35000 then 2
-- else 3
-- end,
-- salary  desc
-- ) as salary_rank
-- from employees









































