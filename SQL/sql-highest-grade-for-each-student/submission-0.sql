-- Write your query below
with ranked_score as(
    select *, 
    dense_rank() over (partition by student_id order by score desc, exam_id asc) as rank
    from exam_results
)
select student_id, exam_id, score 
from ranked_score
where rank = 1