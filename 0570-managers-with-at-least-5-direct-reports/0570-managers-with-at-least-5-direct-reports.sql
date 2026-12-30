select e.name from employee as e inner join
employee as e2 on e.id = e2.managerId  
GROUP BY  e.id, e.name  HAVING 
COUNT(e2.managerId) >= 5