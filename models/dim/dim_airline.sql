-- airline_sk                airline_id_bk            airline_name


with dim_airline as (
	select 
	distinct op_unique_carrier as airline_id_bk ,
	case op_unique_carrier
		    WHEN 'AA' THEN 'American Airlines'
            WHEN 'B6' THEN 'JetBlue Airways'
            WHEN 'F9' THEN 'Frontier Airlines'
            WHEN 'G4' THEN 'Allegiant Air'
            WHEN 'DL' THEN 'Delta Air Lines'
            WHEN 'UA' THEN 'United Airlines'
            WHEN 'WN' THEN 'Southwest Airlines'
            WHEN 'OH' THEN 'PSA Airlines'
            WHEN 'MQ' THEN 'Envoy Air'
            WHEN 'NK' THEN 'Spirit Airlines'
            WHEN 'HA' THEN 'Hawaiian Airlines'
            WHEN '9E' THEN 'Endeavor Air'
            WHEN 'OO' THEN 'SkyWest Airlines'
            WHEN 'AS' THEN 'Alaska Airlines'
            WHEN 'YX' THEN 'Republic Airways'
            ELSE 'Unknown Airline'
		end as airline_name
	from{{ ref('stg_cleaned') }}
    )

	select 
	ROW_NUMBER() over (order by airline_id_bk) as airline_sk ,
	airline_id_bk ,
	airline_name
	from dim_airline