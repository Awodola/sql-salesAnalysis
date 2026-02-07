/* 2. Monthly revenue trend with month-over-month change */
with cte_monthly as (
    select
        datetrunc(month, o.Date) as order_month,
        sum(o.Total_Sales)       as total_revenue
    from dbo.order_table o
    join dbo.customer_table c on o.Order_ID = c.Order_ID
    where c.Status = 'Completed'
    group by datetrunc(month, o.Date)
),
cte_final as (
    select
        order_month,
        total_revenue,
        lag(total_revenue) over(order by order_month) as previous_month
    from cte_monthly
)
select
    order_month,
    total_revenue,
    previous_month,
    case
        when previous_month is null then null
        else concat(round((cast(total_revenue as float) - previous_month) / previous_month * 100, 2), ' %')
    end as monthly_trend
from cte_final;