SELECT
    TO_DATE(date_id::TEXT, 'YYYYMMDD') AS rating_month,
    COUNT(*) AS total_ratings,
    ROUND(AVG(rating), 2) AS average_rating
FROM {{ ref('fact_ratings') }}
GROUP BY
    TO_DATE(date_id::TEXT, 'YYYYMMDD')
ORDER BY
    rating_month