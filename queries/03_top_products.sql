/* 3. Products generating the highest revenue */
select
    Category,
    Product,
    total_revenue,
    sum(total_revenue) over() as total_revenue_all,
    concat(round(cast(total_revenue as float) / sum(total_revenue) over() * 100, 2), ' %') as revenue_percentage
from (
    select
        o.Category,
        o.Product,
        sum(o.Total_Sales) as total_revenue
    from dbo.order_table o
    join dbo.customer_table c on o.Order_ID = c.Order_ID
    where c.Status = 'Completed'
    group by o.Category, o.Product
) t
order by total_revenue desc;