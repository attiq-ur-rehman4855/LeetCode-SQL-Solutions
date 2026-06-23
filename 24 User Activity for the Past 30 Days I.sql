-- Problem: 1141. User Activity for the Past 30 Days I
-- Difficulty: Easy
-- Link: https://leetcode.com/problems/user-activity-for-the-past-30-days-i/submissions/1961606397/?envType=study-plan-v2&envId=top-sql-50

--  Write your MySQL query statement below
-- select 
-- activity_date as day ,
-- count(distinct user_id) as active_users
-- from Activity
-- where 
-- activity_date between date_sub('2019-07-27',interval 29 day) and '2019-07-27'
-- group by activity_date




select activity_date as day , count(distinct user_id) as active_users
from Activity
where activity_date between date_sub('2019-07-27', interval 29 day) and '2019-07-27' 
group by activity_date 










