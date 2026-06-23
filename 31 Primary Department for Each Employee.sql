-- Problem: 1789. Primary Department for Each Employee
-- Difficulty: Easy
-- Link: https://leetcode.com/problems/primary-department-for-each-employee/submissions/1974216691/?envType=study-plan-v2&envId=top-sql-50

--  Write your MySQL query statement below
select employee_id , department_id 
from Employee 
group by employee_id
having count(employee_id)=1
union 
select employee_id , department_id 
from Employee 
where primary_flag = 'Y'
group by employee_id