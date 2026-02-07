/* 4. Categories generating the most revenue */
select
    Category,
    total_revenue,
    sum(total_revenue) over() as total_revenue_all,
    concat(round(cast(total_revenue as float) / sum(total_revenue) over() * 100, 2), ' %') as revenue_contribution
from (
    select
        o.Category,
        sum(o.Total_Sales) as total_revenue
    from dbo.order_table o
    join dbo.customer_table c on o.Order_ID = c.Order_ID
    where c.Status = 'Completed'
    group by o.Category
) t
order by total_revenue desc;