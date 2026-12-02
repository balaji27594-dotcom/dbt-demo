{{ config(materialized='metric_view') }}

version: 0.1
source: "{{ ref('fct_orders') }}"
dimensions:
  - name: order_date
    expr: order_date
  - name: status
    expr: status
  - name: customer_country
    expr: customer_country
measures:
  - name: order_count
    expr: count(1)
  - name: unique_customers
    expr: count(distinct customer_id)
  - name: total_revenue
    expr: sum(revenue)
  - name: average_order_value
    expr: avg(revenue)
  - name: total_units
    expr: sum(total_units)
