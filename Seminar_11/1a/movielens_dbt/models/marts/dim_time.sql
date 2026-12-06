with seconds as (
    select
        sec / 3600 as h,
        (sec / 60) % 60 as m,
        sec % 60 as s
    from generate_series(0, 86399) as gs(sec)
)
select
    to_char(make_time(h, m, s), 'hh24miss')::int as time_id,
    make_time(h, m, s) as rated_time,
    h as hour,
    m as minute,
    s as second,
    case
        when h between 5 and 11 then 'morning'
        when h between 12 and 17 then 'afternoon'
        when h between 18 and 21 then 'evening'
        else 'night'
    end as time_of_day
from seconds