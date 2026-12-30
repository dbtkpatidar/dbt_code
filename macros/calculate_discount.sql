{% macro calculate_discount(price, discount_percentage) %}

{{price}}*{{discount_percentage}}/100
    
{% endmacro %}