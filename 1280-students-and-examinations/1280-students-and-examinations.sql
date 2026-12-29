# Write your MySQL query statement below
Select  s.student_id , s.student_name , s1.subject_name,
Count(e.subject_name) as attended_exams 
from students as s 
cross join subjects as s1 
left join examinations  as e 
on s.student_id = e.student_id  and s1.subject_name = e.subject_name 
group by s.student_id , s.student_name , s1.subject_name 
order by s.student_id , s1.subject_name 