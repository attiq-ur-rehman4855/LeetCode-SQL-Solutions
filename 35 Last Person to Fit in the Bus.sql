-- Problem: 1204. Last Person to Fit in the Bus
-- Difficulty: Medium
-- Link: https://leetcode.com/problems/last-person-to-fit-in-the-bus/submissions/1967020509/?envType=study-plan-v2&envId=top-sql-50

--  Write your MySQL query statement below
SELECT person_name
FROM (
    SELECT 
        person_name,
        SUM(weight) OVER (ORDER BY turn) AS total_weight
    FROM Queue
) t
WHERE total_weight <= 1000
ORDER BY total_weight DESC
LIMIT 1;