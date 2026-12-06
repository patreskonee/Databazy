select distinct
    to_char(rated_at, 'yyyymmdd')::int as date_id,
    extract(day from rated_at)::int as day,
    extract(month from rated_at)::int as month,
    trim(to_char(rated_at, 'month'))::varchar(15) as month_name,
    extract(quarter from rated_at)::int as quarter,
    extract(year from rated_at)::int as year,
    rated_at::date as full_date
from {{ ref('stg_ratings') }}
where rated_at is not null
