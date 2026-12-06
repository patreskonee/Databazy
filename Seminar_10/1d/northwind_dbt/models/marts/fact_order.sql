select
    od.order_detail_id,
    o.order_id,
    od.quantity,
    p.price as product_price,
    d.date_id,
    sh.shipper_id,
    pr.product_id,
    c.customer_id,
    e.employee_id
from {{ ref('stg_order_details') }} od
join {{ ref('stg_orders') }} o
    on o.order_id = od.order_id
join {{ ref('stg_products') }} p
    on p.product_id = od.product_id
join {{ ref('dim_date') }} d
    on d.full_date = o.order_date
join {{ ref('dim_shipper') }} sh
    on sh.shipper_id = o.shipper_id
join {{ ref('dim_product') }} pr
    on pr.product_id = od.product_id
join {{ ref('dim_customer') }} c
    on c.customer_id = o.customer_id
join {{ ref('dim_employee') }} e
    on e.employee_id = o.employee_id
