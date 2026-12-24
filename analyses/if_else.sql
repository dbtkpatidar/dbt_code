{% set flag =2 %}
SELECT * FROM {{source('datafeed_shared_schema','BOOKINGS')}}
{% if flag == 1 %}
    WHERE NIGHTS_BOOKED>1
{% else %}
    WHERE NIGHTS_BOOKED=1    
    
{% endif %}