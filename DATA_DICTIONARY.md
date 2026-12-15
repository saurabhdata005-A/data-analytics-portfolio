# Dataset Dictionary

All values in these CSV files are synthetic and randomly generated for learning.

## sales_orders.csv
- order_id: Unique generated order identifier
- order_date: Generated order date during 2025
- customer_id: Generated customer key
- region: North, South, East or West
- sales_channel: Online, Retail or Partner
- category / product: Product grouping and generated product
- quantity: Units in the order
- unit_price: Synthetic unit price
- discount_pct: Discount fraction (e.g. 0.10 = 10%)
- sales_amount: Quantity × unit price after discount
- cost_amount: Synthetic cost
- profit_amount: Sales minus cost
- order_status: Delivered, Returned or Cancelled

## customers.csv
- customer_id: Generated customer key
- customer_segment: New, Regular or Premium
- signup_date: Generated signup date
- city: Generated city
- age_band: Broad age band
