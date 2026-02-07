/* 21. Order status distribution by payment method */
with cte_status as (
    select
        Payment_Method,
        c.Status,
        count(distinct o.Order_ID) as order_count
    from dbo.order_table o
    join dbo.customer_table c on o.Order_ID = c.Order_ID
    group by Payment_Method, c.Status
),
cte_total as (
    select
        Payment_Method,
        sum(order_count) as total_orders
    from cte_status
    group by Payment_Method
)
select
    s.Payment_Method,
    s.Status,
    s.order_count,
    concat(round(cast(s.order_count as float) / t.total_orders * 100, 2), ' %') as percentage
from cte_status s
join cte_total t on s.Payment_Method = t.Payment_Method
order by s.Payment_Method, percentage desc;