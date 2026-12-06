with countries as (
    select distinct
        country
    from {{ ref('stg_customers') }}
)

select
    row_number() over (order by country)::int as country_id,
    country as country_name
from countries
