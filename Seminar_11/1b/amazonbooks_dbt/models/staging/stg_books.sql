select
    trim(isbn)::varchar(30) as isbn,
    trim(title)::varchar(255) as title,
    coalesce(nullif(trim(author), ''), 'unknown')::varchar(255) as author,
    trim(release_year)::varchar(10) as release_year,
    coalesce(nullif(trim(publisher), ''), 'unknown')::varchar(255) as publisher
from {{ source('bronze', 'books') }}