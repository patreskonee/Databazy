select
    trim(occupationid)::int as occupation_id,
    trim(name)::varchar(25) as occupation_name
from {{ source('bronze', 'occupations') }}