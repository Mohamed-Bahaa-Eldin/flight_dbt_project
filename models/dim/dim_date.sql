{{ config(materialized='table') }}

WITH date_spine AS (
    {{ dbt_utils.date_spine(
        datepart="day",
        start_date="CAST('2020-01-01' AS DATE)",
        end_date="CAST('2030-12-31' AS DATE)"
    ) }}
),

base_dim AS (
    SELECT
        CAST(TO_CHAR(date_day, 'YYYYMMDD') AS INT)      AS datekey_sk,
        date_day                                         AS fulldate,
        EXTRACT(DAY FROM date_day)                       AS daynumber,
        TO_CHAR(date_day, 'Day')                         AS dayname,
        EXTRACT(WEEK FROM date_day)                      AS weeknumber,
        EXTRACT(MONTH FROM date_day)                     AS monthnumber,
        TO_CHAR(date_day, 'Month')                       AS monthname,
        EXTRACT(QUARTER FROM date_day)                   AS quarternumber,
        CONCAT('Q', EXTRACT(QUARTER FROM date_day))      AS quartername,
        EXTRACT(YEAR FROM date_day)                      AS yearnumber,
        CASE 
            WHEN TO_CHAR(date_day, 'DY') IN ('Sat','Sun') THEN 1 
            ELSE 0 
        END                                              AS isweekend
    FROM date_spine
),

fallback AS (
    SELECT
        -1 AS datekey_sk,
        null::date AS fulldate,
        -1 AS daynumber,
        'UNKNOWN' AS dayname,
        -1 AS weeknumber,
        -1 AS monthnumber,
        'UNKNOWN' AS monthname,
        -1 AS quarternumber,
        'UNKNOWN' AS quartername,
        -1 AS yearnumber,
        -1 AS isweekend
)

SELECT * FROM fallback
UNION ALL
SELECT * FROM base_dim
ORDER BY datekey_sk
