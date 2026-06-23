-- Problem: 610. Triangle Judgement
-- Difficulty: Easy
-- Link: https://leetcode.com/problems/triangle-judgement/submissions/1950807078/?envType=study-plan-v2&envId=top-sql-50

--  Write your MySQL query statement below
select x  , y  , z,
case 
    when
        x+y>z and
        x+z>y and
        y+z>x
    then 'Yes' else 'No' 
end as triangle  
from Triangle