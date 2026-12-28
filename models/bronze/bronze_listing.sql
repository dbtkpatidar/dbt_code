{{ config(materialized = 'table') }}

SELECT * FROM {{source('datafeed_shared_schema','LISTINGS')}}