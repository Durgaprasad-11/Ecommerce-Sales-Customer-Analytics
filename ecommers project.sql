select
p.product_name,
sum(o.sales_amount) as total_sales
from dbo.products as p
left join dbo.[order item] as o
on p.product_id = o.product_id
group by product_name
order by total_sales desc


select top 5
c.customer_id,
c.customer_name,
sum(oi.sales_amount) as total_sales
from dbo.customers as c
left join dbo.orders as o
on c.customer_id = o.customer_id
left join dbo.[order item] as oi
on o.order_id = oi.order_id
group by c.customer_id,
c.customer_name
order by total_sales

select
p.category,
sum(o.sales_amount) as total_sales 
from dbo.products as p
left join dbo.[order item] as o
on p.product_id  = o.product_id
group  by p.category
order by total_sales desc

select
YEAR(o.order_date) as year,
MONTH(o.order_date) as month,
sum(oi.sales_amount) as total_sales
from dbo.orders as o
left join dbo.[order item]as oi
on o.order_id = oi.order_id
group by YEAR(o.order_date),
MONTH(o.order_date)
order by month 

select
order_status,
count(order_id) as total_nof_orders
from dbo.orders
group by order_status

select
return_reason,
count(order_id) as total_returns
from dbo.returns
group by return_reason
order by total_returns desc


select top 5
c.customer_id,
c.customer_name,
count(order_id) as total_orders
from dbo.customers as c
left join dbo.orders as o
on c.customer_id = o.customer_id
group by c.customer_id,
c.customer_name
order by total_orders desc


with total_sales as (
select
c.customer_id,
sum(oi.sales_amount) as total_s
from dbo.customers as c
left join dbo.orders as o
on c.customer_id = o.customer_id
left join dbo.[order item] as oi
on o.order_id = oi.order_id
group by c.customer_id
)
select
customer_id,
total_s
from total_sales
where total_s >(
select
avg(total_s) as avg_s
from total_sales)


with s_highest as (
select
c.customer_id,
sum(oi.sales_amount) as total_s,
DENSE_RANK() over(order by sum(oi.sales_amount) desc) as sales_rn
from dbo.customers as c
left join dbo.orders as o
on c.customer_id = o.customer_id
left join dbo.[order item] as oi
on o.order_id = oi.order_id
group by c.customer_id)
select
customer_id,
total_s
from s_highest
where sales_rn =2



select top 3
p.category,
sum(oi.profit_amount) as total_profit
from dbo.products as p
left join dbo.[order item] as oi
on p.product_id = oi.product_id
group by p.category
order by total_profit desc


select
p.category,
count(Distinct o.order_id) as total_orders,
count(Distinct r.order_id) as return_orders
from dbo.products p
left join dbo.[order item] oi
on p.product_id = oi.product_id
left join dbo.orders o
on o.order_id = oi.order_id
left join dbo.returns r
on o.order_id = r.order_id
group by p.category


SELECT
    YEAR(o.order_date) AS year,
    MONTH(o.order_date) AS month,
    SUM(oi.profit_amount) AS total_profit
FROM dbo.Orders o
LEFT JOIN dbo.[order item] oi
    ON o.order_id = oi.order_id
GROUP BY
    YEAR(o.order_date),
    MONTH(o.order_date)
ORDER BY
    year,
    month;


select
c.customer_id,
c.customer_name,
o.order_id
from dbo.customers c
left join dbo.orders o
on c.customer_id = o.customer_id
where o.order_id is null


select
p.product_id,
p.product_name
from dbo.products as p
left join dbo.[order item] as oi
on p.product_id = oi.product_id
where oi.product_id is null


SELECT
    (SELECT COUNT(*) FROM dbo.Customers) AS total_customers,

    (SELECT COUNT(*) FROM dbo.Orders) AS total_orders,

    (SELECT SUM(sales_amount)
     FROM dbo.[order item]) AS total_revenue,

    (SELECT SUM(profit_amount)
     FROM dbo.[order item]) AS total_profit,

    (SELECT COUNT(*)
     FROM dbo.Returns) AS total_returns;


