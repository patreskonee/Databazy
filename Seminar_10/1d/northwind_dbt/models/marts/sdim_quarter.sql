select
    q as quarter_id,
    q as quarter,
    'q' || q as quarter_name
from generate_series(1, 4) as q
