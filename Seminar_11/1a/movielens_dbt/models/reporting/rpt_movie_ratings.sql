SELECT
    m.movie_id,
    m.title,
    m.release_year,
    ROUND(AVG(r.rating), 2) AS average_rating
FROM {{ ref('fact_ratings') }} r
JOIN {{ ref('dim_movie') }} m
    ON r.movie_id = m.movie_id
GROUP BY
    m.movie_id,
    m.title,
    m.release_year