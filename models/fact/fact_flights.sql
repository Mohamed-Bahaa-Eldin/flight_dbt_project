

SELECT
    ROW_NUMBER() OVER () AS flight_sk,  


    a.airline_sk         AS airline_fk,
    o.airport_sk         AS origin_fk,
    d.airport_sk         AS dest_fk,
    c.cancellation_sk     AS cancellation_fk,
    dt.datekey_sk        AS datekey_fk,

    src.op_carrier_fl_num as flight_number,


    src.crs_dep_time,
    src.dep_time,
    src.crs_arr_time,
    src.arr_time,


    src.dep_delay,
    src.arr_delay,
    src.cancelled,
    src.diverted,
    src.elapsed_delay,
    src.distance

FROM {{ ref('stg_cleaned') }} AS src LEFT JOIN {{ ref('dim_airline') }} a
    ON src.op_unique_carrier = a.airline_id_bk

LEFT JOIN {{ ref('dim_airport') }} o
    ON src.origin = o.airport_id_bk

LEFT JOIN {{ ref('dim_airport') }} d
    ON src.dest = d.airport_id_bk

LEFT JOIN {{ ref('dim_cancellation') }} c
    ON src.cancellation_code = c.cancellation_bk

LEFT JOIN {{ ref('dim_date') }} dt
    ON src.fl_date = dt.fulldate
