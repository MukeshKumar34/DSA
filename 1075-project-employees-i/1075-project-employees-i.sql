select 
p.project_id , 
ROUND(SUM(e.experience_years) / COUNT(p.employee_id), 2)as average_years 
from project as p 
join employee as e on p.employee_id  = e.employee_id 
group by p.project_id