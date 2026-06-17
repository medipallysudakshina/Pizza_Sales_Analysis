select * from pizza_sales;

select sum(total_price) as total_revenue
from pizza_sales;

select sum(total_price)/COUNT(DISTINCT order_id) as avg_order_value
from pizza_sales;

select SUM(quantity) AS total_pizzas_sold
from pizza_sales;

select COUNT(DISTINCT order_id) as total_orders
from pizza_sales;

select CAST(CAST(SUM(quantity) AS DECIMAL(10,2))/CAST(COUNT(DISTINCT order_id) AS DECIMAL(10,2)) AS DECIMAL(10,2)) as average_pizzas_sold
from pizza_sales;

--Daily Trend
select DATENAME(DW,order_date) as week_name ,COUNT(DISTINCT order_id) as Total_orders
from pizza_sales
group by DATENAME(DW,order_date);

--Hourly Trend 
select DATEPART(Hour,order_time) as hours ,COUNT(DISTINCT order_id) as Total_orders
from pizza_sales
group by DATEPART(Hour,order_time)
order by Total_orders DESC;

--% of sales by pizza category 
select pizza_category,(sum(total_price)*100 /(select sum(total_price) from pizza_sales)) as percentage_of_sales
from pizza_sales
group by pizza_category;

--If we need only for the month of JAnuary then 
select pizza_category,(sum(total_price)*100 /(select sum(total_price) 
											  from pizza_sales 
											  where MONTH(order_date)=1)) as percentage_of_sales
from pizza_sales 
where MONTH(order_date)=1
group by pizza_category;

--% of Sales by Pizza Size 
select pizza_size,CAST(sum(total_price) AS DECIMAL(10,2)) as total_price,CAST(sum(total_price)*100 /(select sum(total_price)
												from pizza_sales)AS DECIMAL(10,2)) as percentage_of_sales
from pizza_sales
group by pizza_size
order by percentage_of_sales desc;

--Total pizzas sold by each pizza category 
select pizza_category,sum(quantity) as total_pizzas_sold
from pizza_sales
group by pizza_category;

--Top 5 best sellers by total pizzas sold
select Top 5 pizza_name,sum(quantity) as total_pizzas_sold
from pizza_sales
group by pizza_name
order by total_pizzas_sold;

--Bottom 5 worst sellers by total pizzas sold
select Top 5 pizza_name,sum(quantity) as total_pizzas_sold
from pizza_sales
where MONTH(order_date)=1
group by pizza_name
order by sum(quantity) ASC;