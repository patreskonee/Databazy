select
    co.country_id,
    co.country_name,
    count(distinct c.customer_id) as customer_count,
    count(distinct f.order_id) as order_count,
    round(sum(f.quantity * f.product_price), 2) as total_revenue
from {{ ref('fact_order') }} f
join {{ ref('dim_customer') }} c
    on c.customer_id = f.customer_id
join {{ ref('sdim_country') }} co
    on co.country_id = c.country_id
group by
    co.country_id,
    co.country_name
