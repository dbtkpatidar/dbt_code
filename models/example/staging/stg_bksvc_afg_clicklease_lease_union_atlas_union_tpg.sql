select 
    {{ stage_bksvc_contract_fields(
        contract_no = 'contractnum', 
        as_of_date = 'monthended',  
        investor_code = 'investor_code', 
        contract_type = 'null',
        type_lease_loan = 'Lease',
        _etl_loaded_at = '_etl_loaded_at', 
        client_id = 'orion_client_id', 
        vendor_code = "'CLCK'")
    }}
 
    {{ stage_columns_bksvc_clicklease() }}

  FROM {{source('datafeed_shared_schema', 'BKSVC_CLICKLEASE')}}  

  UNION ALL

    {{ stage_bksvc_contract_fields(
        contract_no = 'contractnum',
        as_of_date = 'monthended',
        investor_code = 'investor_code',
        contract_type = 'null',
        type_lease_loan = 'Lease',
        _etl_loaded_at = '_etl_loaded_at',
        client_id = 'orion_client_id',
        vendor_code = "'CLCK_ATLAS'")
    }}

    {{ stage_columns_bksvc_clicklease() }}

    FROM {{source('datafeed_shared_schema', 'BKSVC_CLICKLEASE_ATLAS')}}

    UNION ALL

    {{ stage_bksvc_contract_fields(
        contract_no = 'contractnum',
        as_of_date = 'monthended',
        investor_code = 'investor_code',
        contract_type = 'null',
        type_lease_loan = 'Lease',
        _etl_loaded_at = '_etl_loaded_at',
        client_id = 'orion_client_id',
        vendor_code = "'CLCK_TPG'")
    }}

    {{ stage_columns_bksvc_clicklease() }}

    FROM {{source('datafeed_shared_schema', 'BKSVC_CLICKLEASE_TPG')}}

    