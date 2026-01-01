show databases;
use employees;
show tables;
select * from employee_data;

select Emp_Name, Department, Salary, 
rank() over(partition by department order by salary DESC) as Rank_with_gaps,
sum(salary) over(partition by department) as Sum_total_dept,
max(salary) over(partition by department) as Max_dept_salary,
min(salary) over(partition by department) as Min_dept_salary
from employee_data;

