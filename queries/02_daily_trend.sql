/* 2.1 Daily revenue trend within each month */
with cte_daily as (
    select
        datetrunc(month, o.Date) as order_month,
        datetrunc(day,   o.Date) as order_day,
        sum(o.Total_Sales)       as daily_revenue
    from dbo.order_table o
    join dbo.customer_table c on o.Order_ID = c.Order_ID
    where c.Status = 'Completed'
    group by datetrunc(month, o.Date), datetrunc(day, o.Date)
),
cte_final as (
    select
        order_month,
        order_day,
        daily_revenue,
        lag(daily_revenue) over(partition by order_month order by order_day) as previous_day
    from cte_daily
)
select
    order_month,
    order_day,
    daily_revenue,
    previous_day,
    case
        when previous_day is null or previous_day = 0 then null
        else concat(round((cast(daily_revenue as float) - previous_day) / previous_day * 100, 2), ' %')
    end as daily_trend
from cte_final
order by order_month, order_day;