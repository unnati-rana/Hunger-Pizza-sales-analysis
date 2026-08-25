use pizza_project;

-- Retrieve the total number of orders placed
select count(*) as Total_orders from orders;

-- Calculate the total revenue generated from pizza sales
select sum(order_details.quantity * pizzas.price) as Total_revenue
from order_details
join pizzas
on order_details.pizza_id = pizzas.pizza_id;

-- Identify the highest-priced pizza. 
select pizza_types.name, pizzas.price
from pizza_types
join pizzas
on pizza_types.pizza_type_id = pizzas.pizza_type_id
order by pizzas.price DESC
limit 1;

-- Identify the most common pizza size ordered. 
select pizzas.size, sum(order_details.quantity) as Total_quantity
from order_details
join pizzas
on order_details.pizza_id = pizzas.pizza_id
group by pizzas.size
order by Total_quantity DESC
limit 1;

-- List the top 5 most ordered pizza types along with their quantities. 
select pizza_types.name, sum(order_details.quantity) as Total_quantity
from order_details
join pizzas
on order_details.pizza_id = pizzas.pizza_id
join pizza_types
on pizzas.pizza_type_id = pizza_types.pizza_type_id
group by pizza_types.name
order by Total_quantity DESC
limit 5;

-- Join the necessary tables to find the total quantity of each pizza category ordered.
select pizza_types.category, sum(order_details.quantity) as Total_quantity
from order_details
join pizzas
on order_details.pizza_id = pizzas.pizza_id
join pizza_types
on pizzas.pizza_type_id = pizza_types.pizza_type_id
group by pizza_types.category;

-- Determine the distribution of orders by hour of the day.
select hour(orders.time) as order_hour,
count(orders.order_id) as total_orders
from orders
group by hour(orders.time)
order by order_hour;

--  Join relevant tables to find the category-wise distribution of pizzas. 
select pizza_types.category, count(pizzas.pizza_id) as total_pizzas
from pizzas
join pizza_types
on pizzas.pizza_type_id = pizza_types.pizza_type_id
group by pizza_types.category;

--  Group the orders by date and calculate the average number of pizzas ordered per day.
select avg(Total_pizzas) as average_pizzas_per_day
from(
select orders.date, sum(order_details.quantity) as Total_pizzas
from orders
join order_details
on orders.order_id = order_details.order_id
group by orders.date
)as daily_orders;

-- Determine the top 3 most ordered pizza types based on revenue. 
select pizza_types.name, sum(order_details.quantity * pizzas.price) as revenue
from order_details
join pizzas
on order_details.pizza_id = pizzas.pizza_id
join pizza_types
on pizzas.pizza_type_id = pizza_types.pizza_type_id
group by pizza_types.name
order by revenue DESC
limit 3;
