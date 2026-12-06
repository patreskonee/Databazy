with order_dates as (
    select distinct
        order_date
    from {{ ref('stg_orders') }}
)

select
    to_char(o.order_date, 'yyyymmdd')::int as date_id,
    o.order_date as full_date,
    extract(week from o.order_date)::int as week,
    extract(year from o.order_date)::int as year,
    d.day_id,
    m.month_id,
    q.quarter_id
from order_dates o
join {{ ref('sdim_day') }} d
    on d.day = extract(day from o.order_date)::int
    and d.day_of_week = trim(to_char(o.order_date, 'day'))
join {{ ref('sdim_month') }} m
    on m.month = extract(month from o.order_date)::int
join {{ ref('sdim_quarter') }} q
    on q.quarter = extract(quarter from o.order_date)::int
