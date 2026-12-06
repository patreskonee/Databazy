select
    d.year,
    d.month,
    d.month_name,
    count(*) as rating_count,
    round(avg(f.rating)::numeric, 2) as avg_rating
from {{ ref('fact_rating') }} as f
join {{ ref('dim_date') }} as d on d.date_id = f.date_id
group by d.year, d.month, d.month_name
order by d.year, d.month
