/* 11. Location revenue ranking with percentage contribution */
with cte_location as (
    select
        c.Customer_Location,
        sum(o.Total_Sales) as total_revenue
    from dbo.order_table o
    join dbo.customer_table c on o.Order_ID = c.Order_ID
    where c.Status = 'Completed'
    group by c.Customer_Location
)
select
    Customer_Location,
    total_revenue,
    sum(total_revenue) over() as total_revenue_all,
    concat(round(cast(total_revenue as float) / sum(total_revenue) over() * 100, 2), ' %') as revenue_percentage
from cte_location
order by total_revenue desc;
