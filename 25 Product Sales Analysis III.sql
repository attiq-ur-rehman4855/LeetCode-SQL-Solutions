-- Problem: 1070. Product Sales Analysis III
-- Difficulty: Medium
-- Link: https://leetcode.com/problems/product-sales-analysis-iii/submissions/1961371049/?envType=study-plan-v2&envId=top-sql-50

--  Write your MySQL query statement below
-- SELECT s.product_id,
--        s.year AS first_year,
--        s.quantity,
--        s.price
-- FROM Sales s
-- JOIN (
--     SELECT product_id, MIN(year) AS first_year
--     FROM Sales
--     GROUP BY product_id
-- ) t
-- ON s.product_id = t.product_id
-- AND s.year = t.first_year;





select product_id ,year as first_year , quantity , price
from sales
where(product_id,year) in
(
select product_id ,min(year) as first_year 
from Sales
group by product_id
)











