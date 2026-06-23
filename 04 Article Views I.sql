-- Problem: 1148. Article Views I
-- Difficulty: Easy
-- Link: https://leetcode.com/problems/article-views-i/submissions/1947678451/?envType=study-plan-v2&envId=top-sql-50

--  Write your MySQL query statement below
select distinct author_id as id
from Views
where author_id=viewer_id order by author_id ASC