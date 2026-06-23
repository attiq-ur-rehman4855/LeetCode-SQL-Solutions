-- Problem: 577. Employee Bonus
-- Difficulty: Easy
-- Link: https://leetcode.com/problems/employee-bonus/description/?envType=study-plan-v2&envId=top-sql-50

--  Write your MySQL query statement below
select e.name,b.bonus
from Employee e
left join Bonus b
on e.empId=b.empId
where b.empId is null or 
b.bonus < 1000
 
