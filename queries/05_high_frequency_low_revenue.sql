/* 5. High-frequency products with relatively low revenue */
select
    Category,
    Product,
    total_orders,
    total_revenue,
    sum(total_revenue) over() as total_revenue_all,
    avg(total_revenue) over() as average_product_revenue,
    concat(round(cast(total_revenue as float) / sum(total_revenue) over() * 100, 2), ' %') as revenue_share
from (
    select
        o.Category,
        o.Product,
        count(distinct o.Order_ID) as total_orders,
        sum(o.Total_Sales)         as total_revenue
    from dbo.order_table o
    join dbo.customer_table c on o.Order_ID = c.Order_ID
    where c.Status = 'Completed'
    group by o.Category, o.Product
) t
order by total_orders desc;