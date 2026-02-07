/* 17. High-priced products with low sales volume */
select
    Product,
    Price,
    total_quantity_sold,
    sales_revenue,
    revenue_rank
from (
    select
        o.Product,
        o.Price,
        sum(o.Quantity)    as total_quantity_sold,
        sum(o.Total_Sales) as sales_revenue,
        row_number() over(order by sum(o.Total_Sales)) as revenue_rank
    from dbo.order_table o
    join dbo.customer_table c on o.Order_ID = c.Order_ID
    where c.Status = 'Completed'
    group by o.Product, o.Price
) t
order by Price desc;