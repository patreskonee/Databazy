select
    trim(userid)::int as user_id,
    trim(fname)::varchar(45) as first_name,
    trim(lname)::varchar(45) as last_name,
    trim(age)::int as age,
    trim(gender)::varchar(10) as gender,
    trim(occupationid)::int as occupation_id,
    trim(educationid)::int as education_id
from {{ source('bronze', 'users') }}