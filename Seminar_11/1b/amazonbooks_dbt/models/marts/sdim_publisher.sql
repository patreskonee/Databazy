select distinct
    dense_rank() over (order by publisher)::int as publisher_id,
    publisher as publisher_name
from {{ ref('stg_books') }}
