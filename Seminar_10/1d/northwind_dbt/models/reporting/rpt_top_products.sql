select
    p.product_id,
    p.product_name,
    sum(f.quantity) as total_quantity,
    round(sum(f.quantity * f.product_price), 2) as total_revenue,
    rank() over (order by sum(f.quantity * f.product_price) desc) as revenue_rank
from {{ ref('fact_order') }} f
join {{ ref('dim_product') }} p
    on p.product_id = f.product_id
group by
    p.product_id,
    p.product_name
