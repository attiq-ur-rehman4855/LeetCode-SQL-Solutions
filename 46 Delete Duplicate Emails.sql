-- Problem: 196. Delete Duplicate Emails
-- Difficulty: Easy
-- Link: https://leetcode.com/problems/delete-duplicate-emails/submissions/1959112193/?envType=study-plan-v2&envId=top-sql-50

--  Write your MySQL query statement below
delete p1
from person p1 , person p2
where p1.email=p2.email
and p1.id>p2.id