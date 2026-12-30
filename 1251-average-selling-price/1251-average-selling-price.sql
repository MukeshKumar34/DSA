# Write your MySQL query statement below
select  p.product_id , 
COALESCE(ROUND(SUM(p.price * u.units)/ sum(u.units),2),0)
as average_price from prices as p 
left join unitssold as u
 on p.product_id = u.product_id  
 and u.purchase_date BETWEEN p.start_date AND p.end_date
 group by p.product_id