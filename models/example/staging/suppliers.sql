{{ config(materialized = 'ephemeral') }}

with source as (

select * from {{ source('datafeed_shared_schema', 'STG_SUPPLIER_DATA') }}    
), rename as (

select 
id as supply_id,
sku as product_id,
name as supply_name,
cost as supply_cost,
perishable as is_parishable_supply
from source
)

select * from rename