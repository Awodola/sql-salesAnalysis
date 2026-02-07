/* 23. Payment methods generating the highest revenue */
select
    Payment_Method,
    total_revenue,
    sum(total_revenue) over() as total_revenue_all,
    concat(round(cast(total_revenue as float) / sum(total_revenue) over() * 100, 2), ' %') as revenue_percentage
from (
    select
        Payment_Method,
        sum(o.Total_Sales) as total_revenue
    from dbo.order_table o
    join dbo.customer_table c on o.Order_ID = c.Order_ID
    where c.Status = 'Completed'
    group by Payment_Method
) t
order by revenue_percentage desc;