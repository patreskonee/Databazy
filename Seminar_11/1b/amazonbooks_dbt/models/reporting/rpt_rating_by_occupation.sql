select
    o.occupation_name,
    count(*) as rating_count,
    round(avg(f.rating)::numeric, 2) as avg_rating
from {{ ref('fact_rating') }} as f
join {{ ref('dim_user') }} as u on u.user_id = f.user_id
join {{ ref('sdim_occupation') }} as o on o.occupation_id = u.occupation_id
group by o.occupation_name
order by avg_rating desc
