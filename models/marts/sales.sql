
{{config(materialized='view')}}

with source_customers as (
    select * from {{source('raw_sales_data','customers')}}
)
select *,
from source_customers