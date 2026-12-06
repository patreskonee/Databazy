select
    u.user_id,
    u.first_name,
    u.last_name,
    u.age,
    u.gender,
    o.occupation_id,
    e.education_id
from {{ ref('stg_users') }} as u
left join {{ ref('sdim_occupation') }} as o on o.occupation_id = u.occupation_id
left join {{ ref('sdim_education') }} as e on e.education_id = u.education_id
