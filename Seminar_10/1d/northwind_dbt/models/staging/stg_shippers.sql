select
    trim(shipperid)::int as shipper_id,
    trim(shippername)::varchar(50) as shipper_name,
    trim(phone)::varchar(30) as phone
from {{ source('bronze', 'shippers') }}
