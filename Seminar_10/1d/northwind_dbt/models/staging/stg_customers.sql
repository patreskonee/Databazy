select
    trim(customerid)::int as customer_id,
    trim(customername)::varchar(100) as customer_name,
    trim(contactname)::varchar(100) as contact_name,
    trim(address)::varchar(100) as address,
    trim(city)::varchar(50) as city,
    trim(postalcode)::varchar(20) as postal_code,
    trim(country)::varchar(50) as country
from {{ source('bronze', 'customers') }}
