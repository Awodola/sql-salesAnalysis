/* 19. Products and categories with high cancellation rates */
with cte_cancellation as (
    select
        o.Category,
        o.Product,
        count(distinct o.Order_ID) as total_orders,
        count(distinct case when c.Status = 'Cancelled' then o.Order_ID end) as cancelled_orders
    from dbo.order_table o
    join dbo.customer_table c on o.Order_ID = c.Order_ID
    group by o.Category, o.Product
)
select
    Category,
    Product,
    total_orders,
    cancelled_orders,
    concat(round(cast(cancelled_orders as float) / total_orders * 100, 2), ' %') as cancellation_rate
from cte_cancellation
order by cancellation_rate desc;