WITH sales as(
    select sales_id,
    date_sk,
    product_sk,
    customer_sk,
    {{ multiply('quantity', 'unit_price') }} as calculated_total_amount,
    payment_method
    from {{ ref('Bronze_sales') }}
),
customer as(
    SELECT customer_sk, gender FROM {{ ref('Bronze_customer') }}
),
product as(
    SELECT product_sk, category FROM {{ ref('Bronze_product') }}
),
combined_info as(
    SELECT
    s.sales_id,
    s.date_sk,
    s.product_sk,
    s.customer_sk,
    s.calculated_total_amount,
    s.payment_method,
    c.gender,
    p.category
    from sales as s
    join customer as c on s.customer_sk = c.customer_sk
    join product as p on s.product_sk = p.product_sk
)
select category,
gender,
payment_method,
sum(calculated_total_amount) as total_sales 
from combined_info
group by category, gender,payment_method