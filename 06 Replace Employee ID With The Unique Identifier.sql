-- Problem: 1378. Replace Employee ID With The Unique Identifier
-- Difficulty: Easy
-- Link: https://leetcode.com/problems/replace-employee-id-with-the-unique-identifier/description/?envType=study-plan-v2&envId=top-sql-50

--  Write your MySQL query statement below
select eu.unique_id , e.name
from EmployeeUNI eu
right join Employees e
on eu.id = e.id