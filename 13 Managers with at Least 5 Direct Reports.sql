-- Problem: 570. Managers with at Least 5 Direct Reports
-- Difficulty: Medium
-- Link: https://leetcode.com/problems/managers-with-at-least-5-direct-reports/submissions/1959815460/?envType=study-plan-v2&envId=top-sql-50

--  Write your MySQL query statement below
select e1.name 
from Employee e1
join Employee e2
on e1.id=e2.managerId
group by e2.managerId
having count(e2.managerId)>=5
 
