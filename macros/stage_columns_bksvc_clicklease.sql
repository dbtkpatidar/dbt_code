{% macro stage_columns_bksvc_clicklease() %}

    cast(LESSEE_ID as varchar(100)) client_customer_id,
    concat(LESSEE_ID, '-', client_id) customer_id,
    cast(LESSEE_NAME as varchar(300)) customer_name,
    cast("LEASE BILLING STREET" as varchar(100)) business_street,
    cast("LEASE BILLING CITY" as varchar(100)) business_city,
    cast("LEASE BILLING STATE" as varchar(100)) business_state_code,
    {{ empty_date_to_null('"NEXT DUE DATE"')}} next_due_date,
    {{ empty_date_to_null('"MATURITY DATE"') }} maturty_date,
    {{ empty_date_to_null('"PAID THROUGH DATE"') }} paid_thru_date,
    cast(zeroifnull("EQUIPMENT COST") as numeric(10,2)) orig_contract_amt,
    cast("ORIGINAL GROSS RECEIVABLES" as numeric(10,2)) receivable_original_bal,
    cast("TOTAL RECEIVABLE BALANCE" as numeric(10,2)) receivable_bal,
    cast("ORIGINAL RESIDUAL AMOUNT" as numeric(10,2)) residual_original_bal,
    cast(zeroifnull("RESIDUAL AMOUNT") as numeric(10,2)) residual_bal,
    cast(zeroifnull("CURRENT YIELD") as float) borrower_rate,
    cast("ORIGINAL CONTRACT TERM" as numeric) term,
    cast("REMAINING MONTHS" as numeric) remaining_term,
    cast(zeroifnull("INTERNAL COMMISSIONS") as numeric(10,2)) internal_commission_amt,
    cast(zeroifnull("EXTERNAL COMMISSIONS") as numeric(10,2)) external_commission_amt,
    cast(zeroifnull("DAYS PAST DUE") as numeric) num_days_delin,
    _etl_loaded_at
    
{% endmacro %}