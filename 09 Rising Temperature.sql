-- Problem: 197. Rising Temperature
-- Difficulty: Easy
-- Link: https://leetcode.com/problems/rising-temperature/description/?envType=study-plan-v2&envId=top-sql-50

--  Write your MySQL query statement below          
-- -- select w1.id
-- -- from Weather w1,Weather w2
-- -- where datediff(w1.recordDate ,w2.recordDate )=1
-- -- and w1.temperature>w2.temperature

-- -- select w1.id
-- -- from Weather w1 
-- -- join Weather w2
-- -- where datediff(w1.recordDate,w2.recordDate)=1
-- -- and w1.temperature>w2.temperature

-- select w1.id
-- from Weather w1 
-- join Weather w2
-- on datediff(w1.recordDate,w2.recordDate)=1
-- and w1.temperature>w2.temperature


-- -- ham ne self join tab use krna hy jab ham ne aik row ko doosri row se compare krna hy 
select w1.id from
Weather w1
join Weather w2
where datediff(w1.recordDate,w2.recordDate)=1
and w1.temperature > w2.temperature 








