-- Problem: 619. Biggest Single Number
-- Difficulty: Easy
-- Link: https://leetcode.com/problems/biggest-single-number/submissions/1960849734/?envType=study-plan-v2&envId=top-sql-50

--  Write your MySQL query statement below
select max(num) as num
from
(select num from MyNumbers
group by num
having(count(num)=1)) as new_table