SELECT 
    TRIM(id)::INT AS age_group_id,
    TRIM(name)::varchar(50) AS age_group_name
 FROM {{source('bronze', 'age_group')}}