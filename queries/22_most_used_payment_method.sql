/* 22. Most frequently used payment methods */
with cte_payment as (
    select
        Payment_Method,
        count(distinct o.Order_ID) as total_orders
    from dbo.order_table o
    join dbo.customer_table c on o.Order_ID = c.Order_ID
    where c.Status = 'Completed'
    group by Payment_Method
)
select
    Payment_Method,
    total_orders,
    sum(total_orders) over() as total_orders_all,
    concat(round(cast(total_orders as float) / sum(total_orders) over() * 100, 2), ' %') as usage_percentage
from cte_payment
order by total_orders desc;