-- Project 02: Customer Purchase Analysis
-- Load sales_orders.csv as sales_orders and customers.csv as customers.
-- Dataset is synthetic and intended for practice.

-- 1. Total orders and unique purchasing customers
SELECT
    COUNT(DISTINCT order_id) AS total_orders,
    COUNT(DISTINCT customer_id) AS unique_customers
FROM sales_orders;

-- 2. Sales by customer segment
SELECT
    c.customer_segment,
    ROUND(SUM(o.sales_amount), 2) AS total_sales
FROM sales_orders o
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.customer_segment
ORDER BY total_sales DESC;

-- 3. Top 10 customers by sales
SELECT
    customer_id,
    COUNT(DISTINCT order_id) AS order_count,
    ROUND(SUM(sales_amount), 2) AS total_sales
FROM sales_orders
GROUP BY customer_id
ORDER BY total_sales DESC
LIMIT 10;

-- 4. Average order value by region
SELECT
    region,
    ROUND(AVG(sales_amount), 2) AS average_order_value
FROM sales_orders
GROUP BY region
ORDER BY average_order_value DESC;

-- 5. Customers purchasing in multiple months
SELECT customer_id, COUNT(DISTINCT DATE_FORMAT(order_date, '%Y-%m')) AS active_months
FROM sales_orders
GROUP BY customer_id
HAVING COUNT(DISTINCT DATE_FORMAT(order_date, '%Y-%m')) > 1
ORDER BY active_months DESC;

-- 6. Customer-level summary
SELECT
    c.customer_id,
    c.customer_segment,
    COUNT(DISTINCT o.order_id) AS order_count,
    ROUND(SUM(o.sales_amount), 2) AS total_sales,
    ROUND(AVG(o.sales_amount), 2) AS avg_order_value
FROM customers c
LEFT JOIN sales_orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_segment
ORDER BY total_sales DESC;
