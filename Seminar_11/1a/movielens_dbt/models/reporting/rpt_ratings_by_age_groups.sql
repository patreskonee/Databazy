SELECT
    u.age_group,
    COUNT(r.rating) AS total_ratings,
    ROUND(AVG(r.rating), 2) AS average_rating,
    COUNT(DISTINCT u.user_id) AS total_users
FROM {{ ref('fact_ratings') }} r
JOIN {{ ref('dim_users') }} u
    ON r.user_id = u.user_id
GROUP BY
    u.age_group
ORDER BY
    average_rating DESC