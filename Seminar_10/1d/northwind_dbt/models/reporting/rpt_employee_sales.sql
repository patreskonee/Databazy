select
    e.employee_id,
    e.first_name || ' ' || e.last_name as employee_name,
    count(distinct f.order_id) as order_count,
    sum(f.quantity) as total_quantity,
    round(sum(f.quantity * f.product_price), 2) as total_revenue
from {{ ref('fact_order') }} f
join {{ ref('dim_employee') }} e
    on e.employee_id = f.employee_id
group by
    e.employee_id,
    e.first_name,
    e.last_name
