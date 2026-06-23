-- Problem: 626. Exchange Seats
-- Difficulty: Medium
-- Link: https://leetcode.com/problems/exchange-seats/submissions/1960860169/?envType=study-plan-v2&envId=top-sql-50

--  Write your MySQL query statement below
select 
case
when id = (select max(id) from seat) and id % 2=1 then id
when id % 2=1 then id+1 else id-1 end as id,student
from seat
order by id