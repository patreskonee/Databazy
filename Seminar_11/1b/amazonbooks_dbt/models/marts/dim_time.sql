select distinct
    to_char(rated_at, 'hh24miss')::int as time_id,
    date_trunc('second', rated_at)::time as full_time,
    extract(hour from rated_at)::int as hour,
    extract(minute from rated_at)::int as minute
from {{ ref('stg_ratings') }}
where rated_at is not null
