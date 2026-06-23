-- Problem: 1934. Confirmation Rate
-- Difficulty: Medium
-- Link: https://leetcode.com/problems/confirmation-rate/submissions/1983776712/?envType=study-plan-v2&envId=top-sql-50

--  Write your MySQL query statement below
-- select s.user_id,
-- round(avg(case when c.action='confirmed' then 1 else 0 end),2)as confirmation_rate
-- from Signups s
-- left join Confirmations c
-- on s.user_id = c.user_id
-- group by c.user_id
SELECT 
    s.user_id,
    ROUND(
        AVG(CASE WHEN c.action = 'confirmed' THEN 1 ELSE 0 END), 
        2
    ) AS confirmation_rate
FROM Signups s
LEFT JOIN Confirmations c
ON s.user_id = c.user_id
GROUP BY s.user_id;
