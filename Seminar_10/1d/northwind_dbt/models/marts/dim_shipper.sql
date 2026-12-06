select
    shipper_id,
    shipper_name
from {{ ref('stg_shippers') }}
