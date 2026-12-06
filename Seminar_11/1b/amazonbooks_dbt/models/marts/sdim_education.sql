select
    education_id,
    education_name
from {{ ref('stg_education_levels') }}
