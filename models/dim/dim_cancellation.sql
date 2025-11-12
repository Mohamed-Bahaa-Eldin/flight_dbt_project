with dim_cancellation as (
    select distinct cancellation_code
	from{{ ref('stg_cleaned') }}

	)
select 
	row_number() over (order by cancellation_code) as cancellation_sk,
	cancellation_code as cancellation_bk ,
	case cancellation_code
		when 'A' then 'Airline' 
		when 'B' then 'Weather'
		when 'C' then 'nationa air system'
		when 'Non' then 'not cancelled'
	end as description
FROM dim_cancellation
