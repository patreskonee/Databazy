select
    trim(supplierid)::int as supplier_id,
    trim(suppliername)::varchar(100) as supplier_name,
    trim(contactname)::varchar(100) as contact_name,
    trim(address)::varchar(100) as address,
    trim(city)::varchar(50) as city,
    trim(postalcode)::varchar(20) as postal_code,
    trim(country)::varchar(50) as country,
    trim(phone)::varchar(30) as phone
from {{ source('bronze', 'suppliers') }}
