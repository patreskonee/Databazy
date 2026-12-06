select
    c.category_id,
    c.category_name,
    sum(f.quantity) as total_quantity,
    round(sum(f.quantity * f.product_price), 2) as total_revenue
from {{ ref('fact_order') }} f
join {{ ref('dim_product') }} p
    on p.product_id = f.product_id
join {{ ref('sdim_category') }} c
    on c.category_id = p.category_id
group by
    c.category_id,
    c.category_name
