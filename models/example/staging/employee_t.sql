{{
    config(
        materialized='table'
        
    )
}}

select gender,

     {{case_macro('gender')}}
from {{source('datafeed_shared_schema', 'EMPLOYEE_T')}}