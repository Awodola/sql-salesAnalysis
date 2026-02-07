/* 14. Marketing efficiency by location */
select
    Customer_Location,
    order_count,
    revenue_rank,
    total_revenue,
    sum(total_revenue) over() as total_revenue_all,
    concat(round(cast(total_revenue as float) / sum(total_revenue) over() * 100, 2), ' %') as revenue_percentage
from (
    select
        c.Customer_Location,
        count(o.Order_ID)                        as order_count,
        row_number() over(order by count(o.Order_ID)) as revenue_rank,
        sum(o.Total_Sales)                       as total_revenue
    from dbo.order_table o
    join dbo.customer_table c on o.Order_ID = c.Order_ID
    where c.Status = 'Completed'
    group by c.Customer_Location
) t
order by total_revenue desc;