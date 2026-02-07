
/* 7. Top customers by total spending */
select
    Customer_Name,
    total_spending,
    sum(total_spending) over() as total_revenue,
    concat(round(cast(total_spending as float) / sum(total_spending) over() * 100, 2), ' %') as spending_share
from (
    select
        c.Customer_Name,
        sum(o.Total_Sales) as total_spending
    from dbo.order_table o
    join dbo.customer_table c on o.Order_ID = c.Order_ID
    where c.Status = 'Completed'
    group by c.Customer_Name
) t
order by total_spending desc;
