{{ config(materialized='table') }}

with times as (

    -- نولد كل الأوقات من 00:00 لحد 23:59
    select
        make_time(h, m, 0) as time_value,
        h as hour,
        m as minute,
        (h * 60 + m) as minute_of_day,
        to_char(make_time(h, m, 0), 'HH24:MI') as time_text
    from generate_series(0, 23) as h,
         generate_series(0, 59) as m
),

base_dim as (
    select
        row_number() over (order by time_value) as time_sk,
        time_value,
        hour,
        minute,
        minute_of_day,
        time_text
    from times
),

fallback as (
    select
        -1 as time_sk,
        null::time as time_value,
        -1 as hour,
        -1 as minute,
        -1 as minute_of_day,
        'UNKNOWN' as time_text
)

select * from fallback
union all
select * from base_dim
order by time_sk
