# Project 01: Sales Performance Analysis

**Tools:** Excel, SQL, Power BI  
**Status:** Starter project — analysis to be completed and validated

## Business objective
Explore sales and profit performance by month, region, product category, and sales channel.

## Dataset
- `datasets/sales_orders.csv` (from repository root)
- 1,200 synthetic order records
- Fields include order date, region, category, quantity, sales, cost, profit and order status.

## Questions to answer
1. What are total sales, total profit, and order count?
2. Which product categories generate the most sales and profit?
3. Which regions and channels perform best?
4. How do monthly sales change over the year?
5. How do returns and cancellations affect reported performance?

## Excel tasks
- Convert the data to an Excel Table.
- Check missing values and duplicates.
- Create PivotTables by month, region and category.
- Build KPI cards and charts.
- Clearly define whether cancelled/returned orders are included in each KPI.

## Power BI dashboard brief
Create pages for:
1. Executive overview: Sales, Profit, Orders, Profit Margin.
2. Product and region analysis.
3. Monthly trend and channel mix.

Suggested measures:
- Total Sales = SUM(sales_amount)
- Total Profit = SUM(profit_amount)
- Orders = DISTINCTCOUNT(order_id)
- Profit Margin = DIVIDE([Total Profit], [Total Sales])

Document your filters and treatment of returns/cancellations.

## Deliverables to add after completion
- `sales_analysis.xlsx`
- `dashboard_screenshot.png`
- `insights.md` with validated findings
