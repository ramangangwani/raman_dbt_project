{%- set inct_flag = 1 -%}
{%- set last_load = 3 -%}
{%- set cols_name = ['sales_id', 'gross_amount', 'payment_method']%}

select {% for col in cols_name %}
    {{ col }}{% if not loop.last %}, {% endif %}
{% endfor %}
from {{ ref('Bronze_sales') }}
{% if inct_flag == 1 %}
where date_sk > {{ last_load }}
{% endif %}