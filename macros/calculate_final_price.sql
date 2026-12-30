{% macro calculate_final_price(price,discount_percentage) %}

{{price}} - {{calculate_discount(price, discount_percentage)}}
    
{% endmacro %}