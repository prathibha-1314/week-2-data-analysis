-- Week 2 SQL for Data Analysis. Import data/sales_data.csv as table sales.
SELECT * FROM sales LIMIT 10;

-- WHERE + ORDER BY
SELECT order_id, customer_name, category, total_price, region
FROM sales
WHERE total_price >= 10000
ORDER BY total_price DESC;

-- Aggregations
SELECT SUM(total_price) AS total_revenue,
       AVG(total_price) AS average_transaction_value,
       COUNT(*) AS transaction_count
FROM sales;

-- Category revenue
SELECT category, SUM(total_price) AS total_revenue
FROM sales GROUP BY category
ORDER BY total_revenue DESC;

-- Top customers
SELECT customer_name, SUM(total_price) AS total_revenue,
       COUNT(DISTINCT order_id) AS order_count
FROM sales GROUP BY customer_name
ORDER BY total_revenue DESC LIMIT 10;

-- Average order value: sum line totals by order, then average orders
SELECT AVG(order_total) AS average_order_value
FROM (
  SELECT order_id, SUM(total_price) AS order_total
  FROM sales GROUP BY order_id
) AS order_totals;

-- Multi-column grouping
SELECT region, category, SUM(total_price) AS total_revenue
FROM sales GROUP BY region, category
ORDER BY region ASC, total_revenue DESC;

-- CASE classification
SELECT order_id, total_price,
       CASE WHEN total_price >= 20000 THEN 'High'
            WHEN total_price >= 5000 THEN 'Medium'
            ELSE 'Low' END AS order_value_band
FROM sales;

-- Subquery: customers above average customer revenue
SELECT customer_name, customer_revenue
FROM (
  SELECT customer_name, SUM(total_price) AS customer_revenue
  FROM sales GROUP BY customer_name
) AS customer_totals
WHERE customer_revenue > (
  SELECT AVG(customer_revenue)
  FROM (
    SELECT SUM(total_price) AS customer_revenue
    FROM sales GROUP BY customer_name
  ) AS averages
)
ORDER BY customer_revenue DESC;

-- JOIN using derived customer totals
SELECT s.customer_name, s.region, s.total_price, c.customer_total
FROM sales AS s
JOIN (
  SELECT customer_name, SUM(total_price) AS customer_total
  FROM sales GROUP BY customer_name
) AS c ON s.customer_name = c.customer_name
ORDER BY c.customer_total DESC;
