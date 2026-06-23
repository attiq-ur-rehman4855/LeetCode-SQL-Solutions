-- Problem: 1164. Product Price at a Given Date
-- Difficulty: Medium
-- Link: https://leetcode.com/problems/product-price-at-a-given-date/submissions/1950961182/?envType=study-plan-v2&envId=top-sql-50

--  Write your MySQL query statement below
select product_id , new_price as price
from products
where (product_id , change_date) IN
(
    select product_id , max(change_date)
    from products where
    change_date<='2019-08-16'
    group by product_id
)
union
select product_id , 10 as price
from products
where (product_id) Not IN
(
    select product_id 
    from products where
    change_date<='2019-08-16'
    group by product_id
)