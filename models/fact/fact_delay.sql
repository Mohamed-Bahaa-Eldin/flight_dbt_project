
WITH base AS (
    SELECT
        f.flight_sk,
        s.arr_delay,
        s.carrier_delay,
        s.weather_delay,
        s.nas_delay,
        s.security_delay,
        s.late_aircraft_delay
    FROM {{ ref('fact_flights') }} f
    LEFT JOIN {{ ref('stg_cleaned') }} s
        ON f.flight_number = s.op_carrier_fl_num
        AND f.crs_dep_time = s.crs_dep_time
        AND f.datekey_fk = EXTRACT(YEAR FROM s.fl_date)::int * 10000
                        + EXTRACT(MONTH FROM s.fl_date)::int * 100
                        + EXTRACT(DAY FROM s.fl_date)::int
)


SELECT flight_sk, 1 AS reason_delay_sk, carrier_delay AS delay
FROM base
WHERE carrier_delay > 0

UNION ALL

SELECT flight_sk, 2 AS reason_delay_sk, weather_delay AS delay
FROM base
WHERE weather_delay > 0

UNION ALL

SELECT flight_sk, 3 AS reason_delay_sk, nas_delay AS delay
FROM base
WHERE nas_delay > 0

UNION ALL

SELECT flight_sk, 4 AS reason_delay_sk, security_delay AS delay
FROM base
WHERE security_delay > 0

UNION ALL

SELECT flight_sk, 5 AS reason_delay_sk, late_aircraft_delay AS delay
FROM base
WHERE late_aircraft_delay > 0

UNION ALL

SELECT
    flight_sk,
    6 AS reason_delay_sk,
    arr_delay AS delay
FROM base
WHERE arr_delay > 0
  AND carrier_delay = 0
  AND weather_delay = 0
  AND nas_delay = 0
  AND security_delay = 0
  AND late_aircraft_delay = 0

