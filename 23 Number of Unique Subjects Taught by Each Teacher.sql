-- Problem: 2356. Number of Unique Subjects Taught by Each Teacher
-- Difficulty: Easy
-- Link: https://leetcode.com/problems/number-of-unique-subjects-taught-by-each-teacher/submissions/1949750716/?envType=study-plan-v2&envId=top-sql-50

--  Write your MySQL query statement below
select
distinct(teacher_id) , count(distinct subject_id )as cnt
from Teacher
group by teacher_id