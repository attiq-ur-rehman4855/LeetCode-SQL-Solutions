-- Problem: 1068. Product Sales Analysis I
-- Difficulty: Easy
-- Link: https://leetcode.com/problems/product-sales-analysis-i/description/?envType=study-plan-v2&envId=top-sql-50

--  Write your MySQL query statement below
select p.product_name,s.price,s.year
from Sales s
left join Product p 
on s.product_id=p.product_id