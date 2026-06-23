-- Problem: 185. Department Top Three Salaries
-- Difficulty: Hard
-- Link: https://leetcode.com/problems/department-top-three-salaries/submissions/1959062049/?envType=study-plan-v2&envId=top-sql-50

--  Write your MySQL query statement below

select Department , Employee , Salary from
(select d.name as Department , e.name as Employee , e.salary as Salary, 
dense_rank() over(partition by d.name order by e.salary desc) as ranks
from employee e
join department d 
on e.departmentId = d.id) temp
where ranks<=3