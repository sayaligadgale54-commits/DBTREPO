{{
    config(
        materialized='table',
        transient=false
    )
}}

with customers as (
select  *
from {{ ref('t_customers') }}
),
orders as (
select ORDER_ID as order_id,
CUSTOMER_ID as customer_id,
ORDER_DATE,
STATUS
from {{ source('source1', 'orders') }} 
),
customer_orders as (
select CUSTOMER_ID,
min(ORDER_DATE) as first_order_date,
max(ORDER_DATE) as latest_order_date,
count(*) as number_of_orders
from {{ source('source1', 'orders') }} 
group by 1
),
final as (
select 
customers.customer_id,
customers.FULL_NAME,
customer_orders.first_order_date,
customer_orders.latest_order_date,
coalesce (customer_orders.number_of_orders,0) as number_of_orders
from customers
left join customer_orders 
on customers.customer_id=customer_orders.customer_id
)

select * from final