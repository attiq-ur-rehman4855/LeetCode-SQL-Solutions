-- Problem: 1045. Customers Who Bought All Products
-- Difficulty: Medium
-- Link: https://leetcode.com/problems/customers-who-bought-all-products/submissions/1961062903/?envType=study-plan-v2&envId=top-sql-50

--  Write your MySQL query statement below
select customer_id 
from Customer 
group by customer_id
having count(distinct product_key)=(select count(distinct product_key) from Product)