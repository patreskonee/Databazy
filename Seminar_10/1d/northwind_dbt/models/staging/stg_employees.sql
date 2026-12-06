select
    trim(employeeid)::int as employee_id,
    trim(lastname)::varchar(50) as last_name,
    trim(firstname)::varchar(50) as first_name,
    trim(birthdate)::date as birth_date
from {{ source('bronze', 'employees') }}
