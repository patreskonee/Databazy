select
    c.customer_id,
    c.customer_name,
    c.contact_name,
    ci.city_id,
    a.address_id,
    co.country_id
from {{ ref('stg_customers') }} c
left join {{ ref('sdim_city') }} ci
    on ci.city_name = c.city
    and ci.postal_code = c.postal_code
left join {{ ref('sdim_address') }} a
    on a.address = c.address
left join {{ ref('sdim_country') }} co
    on co.country_name = c.country
