{% macro clone_macro(src_db, tgt_db) %}
   {% set tab %}
    CREATE OR REPLACE {{tgt_db}} clone {{src_db}}
   {% endset %}
   {% do run_query(tab) %}
    
    
{% endmacro %}