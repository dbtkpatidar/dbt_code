{% set configs =  [
{ "table" : "DBT_DB.BRONZE.BRONZE_BOOKING",
   "columns" : "*",
   "alias" : "bronze_booking"
},
{ "table" : "DBT_DB.BRONZE.BRONZE_LISTING",
   "columns" : "bronze_listing.host_id, bronze_listing.room_type, bronze_listing.city, bronze_listing.country, bronze_listing.bedrooms, bronze_listing.bathrooms, bronze_listing.price_per_night",
   "alias" : "bronze_listing",
   "join_condition": "bronze_booking.listing_id = bronze_listing.listing_id"
},
   
{   
   "table" : "DBT_DB.BRONZE.BRONZE_HOST",
   "columns" : "bronze_host.host_name, bronze_host.host_since",
   "alias" : "bronze_host",
   "join_condition": "bronze_listing.host_id = bronze_host.host_id"
} ]

%}

SELECT 
{% for config in configs %}
  {{config['columns']}} 
  {% if not loop.last %},
    
  {% endif %}
    
{% endfor %}

FROM

{% for config in configs %}
{% if loop.first %}
{{config['table']}} as {{config['alias']}}
{% else %}
LEFT JOIN {{config['table']}} as {{config['alias']}} on {{config['join_condition']}}    
{% endif %}

{% endfor %}
