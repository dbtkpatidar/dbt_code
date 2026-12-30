SELECT
    product_name,
    price,
    {{ calculate_final_price('price', 10) }} AS final_price

FROM {{source('datafeed_shared_schema', 'prd_orders')}}