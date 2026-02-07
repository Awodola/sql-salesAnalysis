/* 8. Order frequency per customer */
select
    c.Customer_Name,
    count(o.Order_ID) as total_orders
from dbo.order_table o
join dbo.customer_table c on o.Order_ID = c.Order_ID
where c.Status = 'Completed'
group by c.Customer_Name
order by total_orders desc;
