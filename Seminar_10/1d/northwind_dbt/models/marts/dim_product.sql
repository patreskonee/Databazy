select
    p.product_id,
    p.product_name,
    p.unit as product_unit,
    c.category_id,
    s.supplier_id
from {{ ref('stg_products') }} p
left join {{ ref('sdim_category') }} c
    on c.category_id = p.category_id
left join {{ ref('sdim_suppliers') }} s
    on s.supplier_id = p.supplier_id
