SELECT 
    TRIM(id)::INT AS genre_id,
    TRIM(name)::varchar(50) AS name
FROM {{source('bronze', 'genres')}}