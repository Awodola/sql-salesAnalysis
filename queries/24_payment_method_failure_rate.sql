/* 24. Payment methods associated with higher failure rates */
with cte_payment as (
    select
        Payment_Method,
        count(distinct o.Order_ID) as total_orders,
        count(distinct case when c.Status = 'Cancelled' then o.Order_ID end) as cancelled_orders
    from dbo.order_table o
    join dbo.customer_table c on o.Order_ID = c.Order_ID
    group by Payment_Method
)
select
    Payment_Method,
    total_orders,
    cancelled_orders,
    concat(round(cast(cancelled_orders as float) / total_orders * 100, 2), ' %') as failure_rate
from cte_payment
order by failure_rate desc;