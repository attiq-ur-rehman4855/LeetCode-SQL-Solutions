-- Problem: 1075. Project Employees I
-- Difficulty: Easy
-- Link: https://leetcode.com/problems/project-employees-i/submissions/1961375123/?envType=study-plan-v2&envId=top-sql-50

--  Write your MySQL query statement below
-- select p.project_id  , round(avg(e.experience_years),2) as average_years
-- from Project p
-- left join Employee e
-- on p.employee_id=e.employee_id
-- group by p.project_id
 






select distinct p.project_id,
round(avg(e.experience_years),2) as average_years 
from Project p
left join Employee e
on p.employee_id = e.employee_id
group by p.project_id












