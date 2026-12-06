select
    trim(orderdetailid)::int as order_detail_id,
    trim(orderid)::int as order_id,
    trim(productid)::int as product_id,
    trim(quantity)::int as quantity
from {{ source('bronze', 'orderdetails') }}
