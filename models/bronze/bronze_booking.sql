{{ config(materialized= 'incremental') }}

SELECT * FROM {{source('datafeed_shared_schema','BOOKINGS')}}

{% if is_incremental()  %}

 where created_at >(select max(created_at) from {{this}})

{% endif %}
