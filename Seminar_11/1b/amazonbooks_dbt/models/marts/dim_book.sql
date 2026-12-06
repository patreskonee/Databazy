select
    b.isbn,
    b.title,
    b.release_year,
    a.author_id,
    p.publisher_id
from {{ ref('stg_books') }} as b
join {{ ref('sdim_author') }} as a on a.author_name = b.author
join {{ ref('sdim_publisher') }} as p on p.publisher_name = b.publisher
