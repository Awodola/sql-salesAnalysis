/* 13. Locations with high cancellation volume */
select
    Customer_Location,
    count(*) as cancellation_count
from dbo.order_table o
join dbo.customer_table c on o.Order_ID = c.Order_ID
where c.Status in ('Cancelled', 'Cancellation')
group by Customer_Location
order by cancellation_count desc;