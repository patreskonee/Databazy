select
    r.rating_id,
    r.rating,
    d.date_id,
    b.isbn,
    u.user_id,
    t.time_id
from {{ ref('stg_ratings') }} as r
join {{ ref('dim_user') }} as u on u.user_id = r.user_id
join {{ ref('dim_book') }} as b on b.isbn = r.isbn
join {{ ref('dim_date') }} as d on d.full_date = r.rated_at::date
join {{ ref('dim_time') }} as t on t.full_time = date_trunc('second', r.rated_at)::time
where r.rating is not null
