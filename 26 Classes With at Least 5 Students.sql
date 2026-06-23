-- Problem: 596. Classes With at Least 5 Students
-- Difficulty: Easy
-- Link: https://leetcode.com/problems/classes-with-at-least-5-students/submissions/1959964499/?envType=study-plan-v2&envId=top-sql-50

--  Write your MySQL query statement below
select class 
from Courses
group by class
having count(student)>=5