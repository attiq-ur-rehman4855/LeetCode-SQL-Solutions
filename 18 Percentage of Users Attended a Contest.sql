-- Problem: 1633. Percentage of Users Attended a Contest
-- Difficulty: Easy
-- Link: https://leetcode.com/problems/percentage-of-users-attended-a-contest/submissions/1971586171/?envType=study-plan-v2&envId=top-sql-50

--  Write your MySQL query statement below
select contest_id ,
round(count(distinct user_id )*100 / (select count(user_id ) from Users),2) as percentage
from  Register 
group by contest_id
order by percentage desc, contest_id asc
 
