-- Problem: 1484. Group Sold Products By The Date
-- Difficulty: Easy
-- Link: https://leetcode.com/problems/group-sold-products-by-the-date/submissions/1969642206/?envType=study-plan-v2&envId=top-sql-50

--  Write your MySQL query statement below
# Write your MySQL query statement below
select distinct sell_date  , count(distinct product) as num_sold ,
group_concat(distinct product order by product separator ',') as products 
from Activities
group by sell_date
order by sell_date