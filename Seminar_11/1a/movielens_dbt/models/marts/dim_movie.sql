select
    m.movie_id,
    m.title,
    m.release_year,
    string_agg(g.name, ', ' order by g.name) as genres
from {{ ref('stg_movies') }} m
left join {{ ref('stg_genres_movies') }} gm on gm.movie_id = m.movie_id
left join {{ ref('stg_genres') }} g on g.genre_id = gm.genre_id
group by m.movie_id, m.title, m.release_year