-- Problem: 1211. Queries Quality and Percentage
-- Difficulty: Easy
-- Link: https://leetcode.com/problems/queries-quality-and-percentage/submissions/1967388601/?envType=study-plan-v2&envId=top-sql-50

--  Write your MySQL query statement below
select query_name , 
round(avg(rating/position),2) as quality , 
round(avg(if(rating<3,1,0)*100),2) as poor_query_percentage
from Queries
group by query_name