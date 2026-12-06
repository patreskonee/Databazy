with addresses as (
    select distinct
        address
    from {{ ref('stg_customers') }}
)

select
    row_number() over (order by address)::int as address_id,
    address
from addresses
