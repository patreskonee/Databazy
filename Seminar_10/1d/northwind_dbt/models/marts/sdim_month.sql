select
    m as month_id,
    m as month,
    trim(to_char(make_date(2000, m, 1), 'month')) as month_name
from generate_series(1, 12) as m
