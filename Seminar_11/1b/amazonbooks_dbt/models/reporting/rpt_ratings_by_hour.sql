select
    t.hour,
    count(*) as rating_count,
    round(avg(f.rating)::numeric, 2) as avg_rating
from {{ ref('fact_rating') }} as f
join {{ ref('dim_time') }} as t on t.time_id = f.time_id
group by t.hour
order by t.hour
