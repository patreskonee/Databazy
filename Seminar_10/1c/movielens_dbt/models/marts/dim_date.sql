with dates as (
    select gs.d::date as full_date
    from generate_series(
        (select min(rated_at)::date from {{ ref('stg_ratings') }}),
        (select max(rated_at)::date from {{ ref('stg_ratings') }}),
        interval '1 day'
    ) as gs(d)
)
select
    to_char(full_date, 'yyyymmdd')::int as date_id,
    full_date,
    extract(day from full_date)::int as day,
    extract(month from full_date)::int as month,
    extract(year from full_date)::int as year,
    extract(isodow from full_date)::int as day_of_week,
    initcap(trim(to_char(full_date, 'day'))) as day_name,
    extract(week from full_date)::int as week,
    initcap(trim(to_char(full_date, 'month'))) as month_name,
    extract(quarter from full_date)::int as quarter
from dates