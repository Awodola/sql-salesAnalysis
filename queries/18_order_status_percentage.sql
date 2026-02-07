/* 18. Distribution of order status */
with cte_status as (
    select
        c.Status,
        count(distinct o.Order_ID) as total_orders
    from dbo.customer_table c
    left join dbo.order_table o on c.Order_ID = o.Order_ID
    group by c.Status
)
select
    Status,
    total_orders,
    sum(total_orders) over() as total_order_count,
    concat(round(cast(total_orders as float) / sum(total_orders) over() * 100, 2), ' %') as percentage
from cte_status
order by percentage desc;