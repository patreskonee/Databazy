select
    case
        when u.age < 18 then '0-17'
        when u.age between 18 and 24 then '18-24'
        when u.age between 25 and 34 then '25-34'
        when u.age between 35 and 44 then '35-44'
        when u.age between 45 and 54 then '45-54'
        else '55+'
    end as age_group,
    u.gender,
    count(*) as rating_count,
    round(avg(f.rating)::numeric, 2) as avg_rating
from {{ ref('fact_rating') }} as f
join {{ ref('dim_user') }} as u on u.user_id = f.user_id
where u.age is not null
group by 1, 2
order by 1, 2
