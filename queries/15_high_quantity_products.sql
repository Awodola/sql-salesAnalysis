/* 15. Products with the highest quantities sold */
select
    o.Product,
    sum(o.Quantity)    as total_quantity_sold,
    sum(o.Total_Sales) as total_revenue
from dbo.order_table o
join dbo.customer_table c on o.Order_ID = c.Order_ID
where c.Status = 'Completed'
group by o.Product
order by total_quantity_sold desc;