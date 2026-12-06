select
    ratingid::int as rating_id,
    trim(isbn)::varchar(30) as isbn,
    trim(userid)::int as user_id,
    trim(rating)::double precision as rating,
    trim(datetime)::timestamp as rated_at
from {{ source('bronze', 'ratings') }}