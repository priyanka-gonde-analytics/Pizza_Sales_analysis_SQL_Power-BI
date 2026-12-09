Create database Pizza_sales;
use pizza_sales;
select * from pizza_sales;

select * from pizza_sales;

describe pizza_sales;

-- changing the data type of order_date added new column 
alter table pizza_sales
add column order_date_new date;

update pizza_sales
set order_date_new= str_to_date(order_date, '%d-%m-%Y');

select order_date, order_date_new from pizza_sales;

alter table pizza_sales
drop column order_date;

-- Total_Revenue
select sum(total_price) as total_revenue
from pizza_sales;

-- Average Order value
select sum(total_price) / count(distinct order_id) 
as average_order_value from pizza_sales;

-- Total Pizza Sold
select sum(quantity) as total_pizza_sold from pizza_sales;

-- Total Orders
select count(distinct order_id) as total_orders 
from pizza_sales;

-- Average Pizza per order
select cast(cast(sum(quantity) as decimal(10,2)) / 
cast(count(distinct order_id) as decimal(10,2)) as decimal
(10,2))
as average_pizaa_per_order from pizza_sales;

--  Daily Trend for total orders
select dayname(order_date_new) as order_day,
count(distinct order_id) as Total_orders
from pizza_sales
group by dayname(order_date_new), dayofweek(order_date_new);

-- Monthly trend of order
select monthname(order_date_new) as month_name,
count(distinct order_id) as Total_orders
from pizza_sales
group by monthname(order_date_new)
order by total_orders desc;


-- Percentage of Sales By Pizza category
select pizza_category , sum(total_price) as total_sales,
sum(total_price)*100
/ (select sum(total_price)from pizza_sales) as sales_percentage
from pizza_sales 
group by pizza_category;

-- January month Percentage of sales by category
select pizza_category , cast(sum(total_price) as decimal(10,2)
) as total_sales,
cast(sum(total_price)*100
/ (select sum(total_price)from pizza_sales 
where month(order_date_new)=1) as decimal(10,2))
as sales_percentage
from pizza_sales
where month(order_date_new)=1 
group by pizza_category;

-- Percentage of pizza as per size
select pizza_size, cast(sum(total_price)*100 /
(select sum(total_price) from pizza_sales) as decimal(10,2))
 as percentage 
from pizza_sales
group by pizza_size
order by percentage desc;

-- Top 5 Best Sellers by Revenue
select pizza_name, sum(total_price) as Total_revenue
from pizza_sales
group by pizza_name
order by total_revenue desc
limit 5;

-- Top 5 Best Sellers by Total quantity
select pizza_name, sum(quantity) as Total_qty
from pizza_sales
group by pizza_name
order by total_qty desc
limit 5;

-- Top 5 Best Sellers by Total orders
select pizza_name, sum(distinct order_id) as Total_orders
from pizza_sales
group by pizza_name
order by total_orders desc
limit 5;

select * from pizza_sales;
