-- Problem: 1327. List the Products Ordered in a Period
-- Difficulty: Easy
-- Link: https://leetcode.com/problems/list-the-products-ordered-in-a-period/submissions/1968272045/?envType=study-plan-v2&envId=top-sql-50

--  Write your MySQL query statement below
# Write your MySQL query statement below
select p.product_name , sum(o.unit) as unit
from Products p
left join Orders o on
p.product_id = o.product_id
where extract(year_month from o.order_date )= 202002
group by o.product_id
having sum(o.unit)>=100
