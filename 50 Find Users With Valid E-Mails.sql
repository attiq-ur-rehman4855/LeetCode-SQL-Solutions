-- Problem: 1517. Find Users With Valid E-Mails
-- Difficulty: Easy
-- Link: https://leetcode.com/problems/find-users-with-valid-e-mails/submissions/1970440599/?envType=study-plan-v2&envId=top-sql-50

--  Write your MySQL query statement below
select * from Users 
where mail REGEXP '^[a-zA-Z][a-zA-Z0-9_.-]*@leetcode[.]com$'
and binary mail like '%@leetcode.com'