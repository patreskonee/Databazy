with cities as (
    select distinct
        city,
        postal_code
    from {{ ref('stg_customers') }}
)

select
    row_number() over (order by city, postal_code)::int as city_id,
    city as city_name,
    postal_code
from cities
