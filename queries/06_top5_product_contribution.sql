/* 6. Percentage of total revenue contributed by top 5 products */
with cte_product_revenue as (
    select
        Product,
        sum(o.Total_Sales) as product_revenue,
        row_number() over(order by sum(o.Total_Sales) desc) as revenue_rank,
        sum(sum(o.Total_Sales)) over() as total_revenue
    from dbo.order_table o
    join dbo.customer_table c on o.Order_ID = c.Order_ID
    where c.Status = 'Completed'
    group by Product
)
select
    Product,
    product_revenue,
    total_revenue,
    revenue_rank,
    round(cast(product_revenue as float) / total_revenue * 100, 2) as product_percentage,
    concat(sum(round(cast(product_revenue as float) / total_revenue * 100, 2)) over(), ' %') as top5_percentage
from cte_product_revenue
where revenue_rank <= 5
order by product_revenue desc;