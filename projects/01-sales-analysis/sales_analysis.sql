-- Sales Performance Analysis: starter queries
-- Import datasets/sales_orders.csv into a table named sales_orders.

SELECT ROUND(SUM(sales_amount), 2) AS total_sales,
       ROUND(SUM(profit_amount), 2) AS total_profit,
       COUNT(DISTINCT order_id) AS total_orders
FROM sales_orders;

SELECT category,
       ROUND(SUM(sales_amount), 2) AS sales,
       ROUND(SUM(profit_amount), 2) AS profit
FROM sales_orders
GROUP BY category
ORDER BY sales DESC;

SELECT region,
       ROUND(SUM(sales_amount), 2) AS sales
FROM sales_orders
GROUP BY region
ORDER BY sales DESC;

SELECT DATE_FORMAT(order_date, '%Y-%m') AS sales_month,
       ROUND(SUM(sales_amount), 2) AS monthly_sales
FROM sales_orders
GROUP BY DATE_FORMAT(order_date, '%Y-%m')
ORDER BY sales_month;
