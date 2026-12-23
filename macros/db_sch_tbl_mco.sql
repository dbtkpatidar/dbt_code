{% macro db_sch_tbl_mco(args) %}
   {% set tab %}
       create database mco;
       create schema mcosch ;
       create table emp900000(id int)
    {% endset %}
    {% do run_query(tab) %}

   
   
    
{% endmacro %}