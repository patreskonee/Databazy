select
    occupation_id,
    occupation_name
from {{ ref('stg_occupations') }}
