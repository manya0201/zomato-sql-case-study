-- ===========================================================
-- ZOMATO SQL CASE STUDY
-- File Name : 03_Subqueries.sql
-- Author    : Manya Abrol
-- Concepts  : Subqueries, Correlated Subqueries
-- ===========================================================

USE zomato;

-- ===========================================================
-- Question 41
-- Find repeat customers.
-- ===========================================================

SELECT u.user_id, u.name, COUNT(o.order_id) AS total_orders
FROM users u
JOIN orders o
ON u.user_id = o.user_id
GROUP BY u.user_id, u.name
HAVING COUNT(o.order_id) > 1;


-- ===========================================================
-- Question 42
-- Find customers ordering from more than one restaurant.
-- ===========================================================

SELECT u.user_id, u.name, COUNT(DISTINCT o.r_id) AS restaurants_visited
FROM users u
JOIN orders o
ON u.user_id = o.user_id
GROUP BY u.user_id, u.name
HAVING COUNT(DISTINCT o.r_id) > 1;


-- ===========================================================
-- Question 43
-- Find restaurants whose revenue is above average.
-- ===========================================================

SELECT r.r_name, SUM(o.amount) AS revenue
FROM restaurants r
JOIN orders o
ON r.r_id = o.r_id
GROUP BY r.r_id, r.r_name
HAVING SUM(o.amount) >
(
    SELECT AVG(revenue)
    FROM
    (
        SELECT SUM(amount) AS revenue
        FROM orders
        GROUP BY r_id
    ) AS avg_revenue
);


-- ===========================================================
-- Question 44
-- Find restaurants whose average rating is above average.
-- ===========================================================

SELECT r.r_name, ROUND(AVG(o.restaurant_rating),2) AS avg_rating
FROM restaurants r
JOIN orders o
ON r.r_id = o.r_id
GROUP BY r.r_id, r.r_name
HAVING AVG(o.restaurant_rating) >
(
    SELECT AVG(avg_rating)
    FROM
    (
        SELECT AVG(restaurant_rating) AS avg_rating
        FROM orders
        GROUP BY r_id
    ) AS ratings
);


-- ===========================================================
-- Question 45
-- Find customers spending above average.
-- ===========================================================

SELECT u.user_id, u.name, SUM(o.amount) AS total_spending
FROM users u
JOIN orders o
ON u.user_id = o.user_id
GROUP BY u.user_id, u.name
HAVING SUM(o.amount) >
(
    SELECT AVG(total_spending)
    FROM
    (
        SELECT SUM(amount) AS total_spending
        FROM orders
        GROUP BY user_id
    ) AS spending
);


-- ===========================================================
-- Question 46
-- Find customers spending below average.
-- ===========================================================

SELECT u.user_id, u.name, SUM(o.amount) AS total_spending
FROM users u
JOIN orders o
ON u.user_id = o.user_id
GROUP BY u.user_id, u.name
HAVING SUM(o.amount) <
(
    SELECT AVG(total_spending)
    FROM
    (
        SELECT SUM(amount) AS total_spending
        FROM orders
        GROUP BY user_id
    ) AS spending
);


-- ===========================================================
-- Question 47
-- Find restaurants whose average delivery time exceeds
-- the overall average delivery time.
-- ===========================================================

SELECT r.r_name, ROUND(AVG(o.delivery_time),2) AS avg_delivery_time
FROM restaurants r
JOIN orders o
ON r.r_id = o.r_id
GROUP BY r.r_id, r.r_name
HAVING AVG(o.delivery_time) >
(
    SELECT AVG(delivery_time)
    FROM orders
);

-- ===========================================================
-- Question 48
-- Find restaurant with highest average order value.
-- ===========================================================

SELECT
    r.r_name,
    ROUND(AVG(o.amount),2) AS average_order_value
FROM restaurants r
JOIN orders o
ON r.r_id = o.r_id
GROUP BY r.r_id, r.r_name
HAVING AVG(o.amount) =
(
    SELECT MAX(avg_amount)
    FROM
    (
        SELECT AVG(amount) AS avg_amount
        FROM orders
        GROUP BY r_id
    ) AS avg_table
);


-- ===========================================================
-- Question 49
-- Find delivery partner with highest average rating.
-- ===========================================================

SELECT d.partner_name, ROUND(AVG(o.delivery_rating),2) AS average_rating
FROM delivery_partner d
JOIN orders o
ON d.partner_id = o.partner_id
GROUP BY d.partner_id, d.partner_name
HAVING AVG(o.delivery_rating) =
(
    SELECT MAX(avg_rating)
    FROM
    (
        SELECT AVG(delivery_rating) AS avg_rating
        FROM orders
        GROUP BY partner_id
    ) AS ratings
);


-- ===========================================================
-- Question 50
-- Find delivery partner with lowest average rating.
-- ===========================================================

SELECT d.partner_name, ROUND(AVG(o.delivery_rating),2) AS average_rating
FROM delivery_partner d
JOIN orders o
ON d.partner_id = o.partner_id
GROUP BY d.partner_id, d.partner_name
ORDER BY average_rating
LIMIT 1;

-- ===========================================================
-- Question 51
-- Find restaurants that have never received a rating.
-- ===========================================================

SELECT r.r_name
FROM restaurants r
WHERE r.r_id NOT IN
(
    SELECT DISTINCT r_id
    FROM orders
    WHERE restaurant_rating IS NOT NULL
);


-- ===========================================================
-- Question 52
-- Find customers who have never rated a restaurant.
-- ===========================================================

SELECT u.user_id, u.name
FROM users u
WHERE u.user_id NOT IN
(
    SELECT DISTINCT user_id
    FROM orders
    WHERE restaurant_rating IS NOT NULL
);