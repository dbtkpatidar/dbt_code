
{% macro contract_date_id(contract_column, schedule_column, date_column, add_days) %}

    concat(
        {{ contract_column }},
        '-',
        {% if schedule_column is not none %}
            {{ schedule_column }},
            '-',
        {% endif %}
        replace(
            to_varchar(
                dateadd(day, {{ add_days }}, {{ date_column }}),
                'YYYY-MM-DD'
            ),
            '-',
            ''
        )
    )::varchar(50)

{% endmacro %}
