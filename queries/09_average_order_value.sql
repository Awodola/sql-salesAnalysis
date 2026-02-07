/* 9. Average Order Value (AOV) per customer */
select
    Customer_Name,
    total_orders,
    total_revenue,
    round(cast(total_revenue as float) / total_orders, 2) as average_order_value
from (
    select
        c.Customer_Name,
        count(distinct o.Order_ID) as total_orders,
        sum(o.Total_Sales)         as total_revenue
    from dbo.order_table o
    join dbo.customer_table c on o.Order_ID = c.Order_ID
    where c.Status = 'Completed'
    group by c.Customer_Name
) t;
