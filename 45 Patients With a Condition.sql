-- Problem: 1527. Patients With a Condition
-- Difficulty: Easy
-- Link: http://leetcode.com/problems/patients-with-a-condition/submissions/1970446910/?envType=study-plan-v2&envId=top-sql-50

--  Write your MySQL query statement below

select patient_id , patient_name , conditions
from Patients 
where conditions like 'DIAB1%' or conditions like '% DIAB1%'