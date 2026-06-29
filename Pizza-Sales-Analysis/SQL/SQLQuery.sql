select * from pizza_sales

--select sum(total_price) AS Total_Revenue from pizza_sales

--select (sum(total_price)/count(distinct order_id)) AS Avg_Order_Value from pizza_sales

--select sum(quantity) AS Total_Pizzas_Sold from pizza_sales

--select count(distinct order_id) AS Total_Orders from pizza_sales

/*select 
cast(cast(sum(quantity) AS decimal (10,2)) / 
cast(count(distinct order_id) AS decimal (10,2)) 
AS decimal (10,2))
AS Avg_Pizza_Per_Order from pizza_sales */

/*select DATENAME(DW, order_date) as order_day,
count(distinct order_id) as Total_Orders
from pizza_sales
group by DATENAME(DW, order_date)*/

/*select DATENAME(MONTH, order_date) as Month_Name,
count(distinct order_id) as Total_Orders
from pizza_sales
group by DATENAME(MONTH, order_date) */


/*select pizza_category, cast(sum(total_price) as decimal(10,2)) as Total_Revenue,
cast(sum(total_price) * 100 / (select sum(total_price) from pizza_sales) as decimal(10,2)) as PCT
from pizza_sales
group by pizza_category*/

/*select pizza_size, cast(sum(total_price) as decimal(10,2)) as Total_Revenue,
cast(sum(total_price) * 100 / (select sum(total_price) from pizza_sales) as decimal(10,2)) as PCT
from pizza_sales
group by pizza_size
order by PCT desc*/

/*select pizza_category, sum(quantity) as Total_Pizza_Sold 
from pizza_sales
--where month(order_date) = 2
group by pizza_category
--order by Total_Pizza_Sold desc*/

/*select TOP 5 pizza_name, sum(total_price) as Revenue
from pizza_sales
group by pizza_name
order by Revenue desc*/

/*select TOP 5 pizza_name, sum(total_price) as Revenue
from pizza_sales
group by pizza_name
order by Revenue asc*/

/*select TOP 5 pizza_name, sum(quantity) as Total_Pizza_Sold
from pizza_sales
group by pizza_name
order by Total_Pizza_Sold desc*/

/*select TOP 5 pizza_name, sum(quantity) as Total_Pizza_Sold
from pizza_sales
group by pizza_name
order by Total_Pizza_Sold asc*/

/*select TOP 5 pizza_name, count(distinct order_id) as Total_Order
from pizza_sales
group by pizza_name
order by Total_Order desc*/

select TOP 5 pizza_name, count(distinct order_id) as Total_Order
from pizza_sales
group by pizza_name
order by Total_Order asc

 