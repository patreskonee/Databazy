with days as (
    select distinct
        extract(day from order_date)::int as day,
        trim(to_char(order_date, 'day')) as day_of_week
    from {{ ref('stg_orders') }}
)

select
    row_number() over (order by day, day_of_week)::int as day_id,
    day,
    day_of_week
from days
