select distinct
    dense_rank() over (order by author)::int as author_id,
    author as author_name
from {{ ref('stg_books') }}
