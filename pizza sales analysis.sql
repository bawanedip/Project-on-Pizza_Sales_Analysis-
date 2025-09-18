use pizza_db;
# 1. Retrieve the total number of orders placed. 
SELECT COUNT(*) AS order_details;

# 2. Calculate the total revenue generated from pizza sales.
SELECT SUM(order_details.quantity * pizzas.price) AS total_revenue
FROM order_details
JOIN pizzas 
  ON order_details.pizza_id = pizzas.pizza_id;
  # Identify the highest-priced pizza.
  SELECT pizza_id, price
FROM pizzas
ORDER BY price DESC
LIMIT 1;

# 4. Identify the most common pizza size ordered.
SELECT p.size, 
       SUM(od.quantity) AS total_ordered
FROM order_details od
JOIN pizzas p 
  ON od.pizza_id = p.pizza_id
GROUP BY p.size
ORDER BY total_ordered DESC
# List the top 5 most ordered pizza types along with their quantities.
SELECT pt.name AS pizza_type,
       SUM(od.quantity) AS total_orders
FROM order_details od
JOIN pizzas p 
    ON od.pizza_id = p.pizza_id
JOIN pizza_types pt 
    ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.name
ORDER BY total_orders DESC
LIMIT 5;
 

  