SELECT 
    TRIM(id)::INT AS occupation_id,
    TRIM(name)::varchar(50) AS occupation_name
FROM {{source('bronze', 'occupations')}}