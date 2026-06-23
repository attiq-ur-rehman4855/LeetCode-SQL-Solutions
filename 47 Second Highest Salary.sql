-- Problem: 176. Second Highest Salary
-- Difficulty: Medium
-- Link: https://leetcode.com/problems/second-highest-salary/submissions/1955811585/?envType=study-plan-v2&envId=top-sql-50

--  Write your MySQL query statement below
-- SELECT max(salary) as SecondHighestSalary 
-- FROM employee
-- where salary not in (select max(salary) from employee)


SELECT (
    SELECT DISTINCT salary 
    FROM Employee
    ORDER BY salary DESC
    LIMIT 1 OFFSET 1
) AS SecondHighestSalary;