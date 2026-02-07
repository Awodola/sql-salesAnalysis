/* 20. Revenue lost due to cancelled orders */
select
    c.Status,
    sum(o.Total_Sales) as revenue_lost
from dbo.order_table o
join dbo.customer_table c on o.Order_ID = c.Order_ID
where c.Status = 'Cancelled'
group by c.Status;