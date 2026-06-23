-- Problem: 1907. Count Salary Categories
-- Difficulty: Medium
-- Link: http://leetcode.com/problems/count-salary-categories/submissions/1981453724/?envType=study-plan-v2&envId=top-sql-50

--  Write your MySQL query statement below
select 'Low Salary' as category,
sum(if(income<20000,1,0)) as accounts_count
from Accounts 
union
select 'Average Salary' as category,
sum(if(income between 20000 and 50000,1,0)) as accounts_count
from Accounts 
union
select 'High Salary' as category,
sum(if(income > 50000,1,0)) as accounts_count
from Accounts 