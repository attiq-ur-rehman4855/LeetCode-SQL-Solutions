-- Problem: 620. Not Boring Movies
-- Difficulty: Easy
-- Link: https://leetcode.com/problems/not-boring-movies/submissions/1960853896/?envType=study-plan-v2&envId=top-sql-50

--  Write your MySQL query statement below
select *
from Cinema
where id %2 != 0
and description !='boring'
order by rating desc