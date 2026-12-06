select
    d.year,
    m.month,
    m.month_name,
    count(distinct f.order_id) as order_count,
    sum(f.quantity) as total_quantity,
    round(sum(f.quantity * f.product_price), 2) as total_revenue
from {{ ref('fact_order') }} f
join {{ ref('dim_date') }} d
    on d.date_id = f.date_id
join {{ ref('sdim_month') }} m
    on m.month_id = d.month_id
group by
    d.year,
    m.month,
    m.month_name
