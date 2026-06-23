-- Problem: 602. Friend Requests II: Who Has the Most Friends
-- Difficulty: Medium
-- Link: https://leetcode.com/problems/friend-requests-ii-who-has-the-most-friends/submissions/1960589929/?envType=study-plan-v2&envId=top-sql-50

--  Write your MySQL query statement below
select id , count(id) as num from
(select requester_id as id from RequestAccepted
union all
select accepter_id as id from RequestAccepted) temp
group by id
order by num desc 
limit 1

-- is query mein sirf aik person ki id return ho g 
-- suppose agr teen log aisy hain jo sab se zyada friend rakhty hain to teeno log ki id return honi chahiye to us k liye query ho gee

-- ////////////////
-- SELECT id, COUNT(id) AS num
-- FROM (
--     SELECT requester_id AS id FROM RequestAccepted
--     UNION ALL
--     SELECT accepter_id AS id FROM RequestAccepted
-- ) temp
-- GROUP BY id
-- HAVING num = (
--     SELECT MAX(cnt)
--     FROM (
--         SELECT COUNT(*) AS cnt
--         FROM (
--             SELECT requester_id AS id FROM RequestAccepted
--             UNION ALL
--             SELECT accepter_id AS id FROM RequestAccepted
--         ) t
--         GROUP BY id
--     ) x
-- );