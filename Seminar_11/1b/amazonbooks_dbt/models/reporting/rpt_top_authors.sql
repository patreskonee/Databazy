select
    a.author_name,
    count(*) as rating_count,
    round(avg(f.rating)::numeric, 2) as avg_rating
from {{ ref('fact_rating') }} as f
join {{ ref('dim_book') }} as b on b.isbn = f.isbn
join {{ ref('sdim_author') }} as a on a.author_id = b.author_id
where a.author_name <> 'unknown'
group by a.author_name
order by rating_count desc
limit 20
