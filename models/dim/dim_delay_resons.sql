with dim_reasons as (
    select * from (
        values
            (1, 'Carrier Delay'),
            (2, 'Weather Delay'),
            (3, 'NAS Delay'),
            (4, 'Security Delay'),
            (5, 'Late Aircraft Delay'),
            (6, 'Other Delay')
    ) as t(reson_id_sk, reson_name)
)

select
    reson_id_sk,
    reson_name
from dim_reasons
order by reson_id_sk
