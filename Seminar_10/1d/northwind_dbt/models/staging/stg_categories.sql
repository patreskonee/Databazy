select
    trim(categoryid)::int as category_id,
    trim(categoryname)::varchar(50) as category_name,
    trim(description)::varchar(255) as description
from {{ source('bronze', 'categories') }}
