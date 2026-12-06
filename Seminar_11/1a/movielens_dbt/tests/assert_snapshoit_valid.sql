select
    user_id,
    dbt_scd_id,
    dbt_valid_from,
    dbt_valid_to
from {{ ref('snap_users') }}
where dbt_valid_to < dbt_valid_from