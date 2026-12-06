SELECT 
    TRIM(id)::INT AS movie_id,
    TRIM(title)::varchar(200) AS title,
    TRIM(release_year)::INT AS release_year
FROM {{source('bronze', 'movies')}}