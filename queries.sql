-- Q1. SELECT + WHERE: Which orders were above 1000?
SELECT order_id, customer_id, amount
FROM orders
WHERE amount > 1000;

-- Q2. GROUP BY: How many orders and how much revenue per month?
SELECT substr(order_date,1,7) AS month,
       COUNT(*)      AS orders,
       SUM(amount)   AS revenue,
       ROUND(AVG(amount),2) AS avg_order
FROM orders
GROUP BY month
ORDER BY month;

-- Q3. JOIN: Revenue per city.
SELECT c.city, COUNT(o.order_id) AS orders, SUM(o.amount) AS revenue
FROM customers c
JOIN orders o ON o.customer_id = c.customer_id
GROUP BY c.city
ORDER BY revenue DESC;

-- Q4. ORDER BY + LIMIT: Top 3 customers by total spend.
SELECT c.name, SUM(o.amount) AS total_spent
FROM customers c
JOIN orders o ON o.customer_id = c.customer_id
GROUP BY c.customer_id
ORDER BY total_spent DESC
LIMIT 3;

-- Q5. LEFT JOIN: Customers who never ordered.
SELECT c.name
FROM customers c
LEFT JOIN orders o ON o.customer_id = c.customer_id
WHERE o.order_id IS NULL;

-- Q6. CTE: Customers who spent more than the average customer.
WITH customer_totals AS (
  SELECT customer_id, SUM(amount) AS total_spent
  FROM orders
  GROUP BY customer_id
),
avg_total AS (
  SELECT AVG(total_spent) AS avg_spent FROM customer_totals
)
SELECT c.name, t.total_spent
FROM customer_totals t
JOIN customers c ON c.customer_id = t.customer_id
CROSS JOIN avg_total a
WHERE t.total_spent > a.avg_spent
ORDER BY t.total_spent DESC;
