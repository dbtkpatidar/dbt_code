{{
    config(
        materialized='table',
        transient=false,
        alias ='P_EMP_STG'
        
    )
}}

select gender,

     {{case_macro('gender')}} gen,
     {{initcap_macro('fname','mname', 'lname')}}
from {{source('datafeed_shared_schema', 'EMPLOYEE_T')}}