select
    supplier_id,
    supplier_name,
    address,
    city,
    country
from {{ ref('stg_suppliers') }}
