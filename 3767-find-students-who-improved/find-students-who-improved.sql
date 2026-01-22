-- select 
--     student_id , 
--     subject , score  as first_score ,
--     latest_score from 
--     (select * ,
--         lead(score) over(partition by student_id , subject order by score  ) as latest_score 
--         from Scores) t
--     where latest_score is not null and 
--     latest_score  > score 

-- select * ,
--     lead(score) over(partition by student_id , subject order by score ) as latest_score 
-- from Scores
-- order by exam_date desc 


-- with cte3 as (select * from (select * ,
--     row_number() over(partition by student_id  ,subject order by exam_date) as firanked
-- from Scores) t 
-- where firanked = 1 
-- ),
-- cte4 as (select * from (select * ,
--     row_number() over(partition by student_id  ,subject order by exam_date desc ) as lasranked
-- from Scores) t 
-- where lasranked = 1
-- )


-- select c.student_id ,c.subject ,c.score as first_score  ,o.score  as latest_score from cte3 c 
-- join cte4 o 
-- on c.student_id  = o.student_id 
-- and c.subject = o.subject
-- where c.score < o.score 


select DISTINCT
       student_id,
       subject,
       first_score,
       latest_score 
       from (select student_id , subject ,
first_value(score) over(partition by student_id ,subject order by exam_date ) as first_score ,
first_value(score) over(partition by student_id ,subject order by exam_date desc ) as latest_score 
from Scores ) t
where first_score < latest_score


