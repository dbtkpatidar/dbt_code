{% macro contract_date_id(contract_column,day_column, add_days) -%}

concat( {{ contract_column }}, '-',replace(DATEADD(D,{{ add_days }},{{ day_column }}) ,'-',''))::varchar(50)
{%- endmacro %}