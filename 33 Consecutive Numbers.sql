-- Problem: 180. Consecutive Numbers
-- Difficulty: Medium
-- Link: https://leetcode.com/problems/consecutive-numbers/submissions/1958032386/?envType=study-plan-v2&envId=top-sql-50

--  Write your MySQL query statement below
select L1.num as ConsecutiveNums
from Logs L1,Logs L2,Logs L3
where L1.id-L2.id=1
and L2.id-L3.id=1
and L1.num = L2.num
and L2.num = L3.num
and L1.num = L3.num
group by L1.num



-- SELECT L1.num AS ConsecutiveNums
-- FROM Logs L1
-- JOIN Logs L2 
--     ON L1.id = L2.id + 1
-- JOIN Logs L3 
--     ON L2.id = L3.id + 1
-- WHERE L1.num = L2.num
--   AND L2.num = L3.num
--   AND L1.num = L3.num
-- GROUP BY L1.num;