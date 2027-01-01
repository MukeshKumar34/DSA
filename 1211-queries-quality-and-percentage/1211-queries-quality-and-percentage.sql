# Write your MySQL query statement below
select  q.query_name , 
ROUND(
    SUM(q.rating / q.position) / COUNT(q.query_name),2) as quality ,
    ROUND(
        SUM(CASE WHEN q.rating < 3 THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*),
        2)
         as poor_query_percentage 
    from queries as q
    group by q.query_name;