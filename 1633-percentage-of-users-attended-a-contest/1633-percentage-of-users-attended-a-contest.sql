# Write your MySQL query statement below
select r.contest_id ,
ROUND((COUNT(r.user_id) * 100/ (Select COUNT(*) from users)), 2)
as percentage from register as r 
group by r.contest_id order by percentage desc, contest_id asc;
