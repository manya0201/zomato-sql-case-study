-- ===========================================================
-- ZOMATO SQL CASE STUDY
-- File : 01_Basic_SQL.sql
-- Concepts : SELECT, WHERE, GROUP BY, HAVING, ORDER BY,
--            Aggregate Functions
-- ===========================================================

USE zomato;

-- ===========================================================
-- Question 1
-- Count total customers.
-- ===========================================================

SELECT COUNT(*) AS total_customers
FROM users;


-- ===========================================================
-- Question 2
-- Count total restaurants.
-- ===========================================================

SELECT COUNT(*) AS total_restaurants
FROM restaurants;


-- ===========================================================
-- Question 3
-- Count total food items.
-- ===========================================================

SELECT COUNT(*) AS total_food_items
FROM food;


-- ===========================================================
-- Question 4
-- Count total orders.
-- ===========================================================

SELECT COUNT(*) AS total_orders
FROM orders;


-- ===========================================================
-- Question 5
-- Find all restaurants serving Chinese cuisine.
-- ===========================================================

SELECT *
FROM restaurants
WHERE cuisine = 'Chinese';


-- ===========================================================
-- Question 6
-- Find all vegetarian food items.
-- ===========================================================

SELECT *
FROM food
WHERE type = 'Veg';


-- ===========================================================
-- Question 7
-- Find the average menu price.
-- ===========================================================

SELECT ROUND(AVG(price),2) AS average_menu_price
FROM menu;


-- ===========================================================
-- Question 8
-- Find the cheapest food item on every restaurant's menu.
-- ===========================================================

SELECT
    r.r_name,
    MIN(m.price) AS cheapest_price
FROM restaurants r
JOIN menu m
ON r.r_id = m.r_id
GROUP BY r.r_id, r.r_name;


-- ===========================================================
-- Question 9
-- Find the most expensive food item on every restaurant's menu.
-- ===========================================================

SELECT
    r.r_name,
    MAX(m.price) AS highest_price
FROM restaurants r
JOIN menu m
ON r.r_id = m.r_id
GROUP BY r.r_id, r.r_name;


-- ===========================================================
-- Question 10
-- Find restaurants with more than 3 menu items.
-- ===========================================================

SELECT
    r.r_name,
    COUNT(*) AS total_menu_items
FROM restaurants r
JOIN menu m
ON r.r_id = m.r_id
GROUP BY r.r_id, r.r_name
HAVING COUNT(*) < 3;


-- ===========================================================
-- Question 11
-- Find restaurants with menu price greater than ₹300.
-- ===========================================================

SELECT DISTINCT
    r.r_name
FROM restaurants r
JOIN menu m
ON r.r_id = m.r_id
WHERE m.price > 300;


-- ===========================================================
-- Question 12
-- Find all orders with amount greater than average order amount.
-- ===========================================================

SELECT *
FROM orders
WHERE amount >
(
    SELECT AVG(amount)
    FROM orders
);


-- ===========================================================
-- Question 13
-- Find highest order amount.
-- ===========================================================

SELECT MAX(amount) AS highest_order_amount
FROM orders;


-- ===========================================================
-- Question 14
-- Find lowest order amount.
-- ===========================================================

SELECT MIN(amount) AS lowest_order_amount
FROM orders;


-- ===========================================================
-- Question 15
-- Find average delivery time.
-- ===========================================================

SELECT ROUND(AVG(delivery_time),2) AS average_delivery_time
FROM orders;


-- ===========================================================
-- Question 16
-- Find maximum delivery time.
-- ===========================================================

SELECT MAX(delivery_time) AS maximum_delivery_time
FROM orders;


-- ===========================================================
-- Question 17
-- Find minimum delivery time.
-- ===========================================================

SELECT MIN(delivery_time) AS minimum_delivery_time
FROM orders;


-- ===========================================================
-- Question 18
-- Find total revenue.
-- ===========================================================

SELECT SUM(amount) AS total_revenue
FROM orders;


-- ===========================================================
-- Question 19
-- Find average order amount.
-- ===========================================================

SELECT ROUND(AVG(amount),2) AS average_order_amount
FROM orders;


-- ===========================================================
-- Question 20
-- Find number of unrated orders.
-- ===========================================================

SELECT COUNT(*) AS unrated_orders
FROM orders
WHERE restaurant_rating IS NULL;
