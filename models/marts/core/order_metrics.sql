{{
    config(materialized='view')
}}

-- Example Databricks-friendly metrics view at one row per order date, status, and country.
select
    order_date,
    status,
    customer_country,
    count(*) as order_count,
    count(distinct customer_id) as unique_customers,
    sum(revenue) as total_revenue,
    avg(revenue) as average_order_value,
    sum(total_units) as total_units
from {{ ref('fct_orders') }}
group by
    order_date,
    status,
    customer_country
