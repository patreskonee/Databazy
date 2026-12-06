select
    trim(productid)::int as product_id,
    trim(productname)::varchar(50) as product_name,
    trim(supplierid)::int as supplier_id,
    trim(categoryid)::int as category_id,
    trim(unit)::varchar(50) as unit,
    trim(price)::numeric(10, 2) as price
from {{ source('bronze', 'products') }}
