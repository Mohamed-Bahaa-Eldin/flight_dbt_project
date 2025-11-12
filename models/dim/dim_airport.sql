-- airport_sk   airport_id_bk   state      city



with dim_airport as (
	select 
	distinct origin , 
	origin_state_nm,
	origin_city_name 
	from{{ ref('stg_cleaned') }}
	
	union
	
	select 
	distinct dest , 
	dest_state_nm,
	dest_city_name 
	from{{ ref('stg_cleaned') }}
	)

select 
row_number() over (order by origin) as airport_sk,
origin as airport_id_bk , 
origin_state_nm as state ,
origin_city_name as city
from dim_airport