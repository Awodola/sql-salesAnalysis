/* 1. Total revenue generated within the observed date range */
select
    min(o.Date)        as first_date,
    max(o.Date)        as last_date,
    sum(o.Total_Sales) as total_revenue
from dbo.order_table o
join dbo.customer_table c on o.Order_ID = c.Order_ID
where c.Status = 'Completed';