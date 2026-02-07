/* 10. Revenue concentration by customer location */
select
    c.Customer_Location,
    sum(o.Total_Sales) as total_revenue
from dbo.order_table o
join dbo.customer_table c on o.Order_ID = c.Order_ID
where c.Status = 'Completed'
group by c.Customer_Location
order by total_revenue desc;
