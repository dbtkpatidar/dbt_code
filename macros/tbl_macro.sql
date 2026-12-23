{% macro tbl_macro(args) %}

  {% set tab %}
   CREATE TABLE EMP900(ID INT)
  {% endset %}
  {% do run_query(tab) %}
    
{% endmacro %}