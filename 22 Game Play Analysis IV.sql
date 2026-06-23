-- Problem: 550. Game Play Analysis IV
-- Difficulty: Medium
-- Link: https://leetcode.com/problems/game-play-analysis-iv/submissions/1959811604/?envType=study-plan-v2&envId=top-sql-50

--  Write your MySQL query statement below
-- select round(count(distinct player_id) / (select count(distinct player_id) from activity),2) as fraction from
-- activity
-- where (player_id,date_sub(event_date , interval 1 day)) in
-- (select player_id,min(event_date) as first_login
-- from activity group by player_id)



select
round(sum(player_login)/count(distinct player_id),2) as fraction
from
(select player_id,
datediff(event_date,min(event_date) over (partition by player_id))=1 as player_login
from Activity) as new_table