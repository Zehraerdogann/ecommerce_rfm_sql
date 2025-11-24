

--RECENCY CALCULATION (RFM MODEL)
-- Calculates how many days have passed since each customer's last purchase

-- Step 1: Find the most recent purchase date in the dataset
WITH reference_date AS (
    SELECT MAX(CAST(order_purchase_timestamp AS timestamp)) AS max_date
    FROM olist_orders_dataset
),

-- Step 2: Find each customer's latest order date
recency AS (
    SELECT 
        c.customer_unique_id,
        MAX(CAST(o.order_purchase_timestamp AS timestamp)) AS last_order_date
    FROM olist_orders_dataset o
    JOIN olist_customers_dataset c
        ON o.customer_id = c.customer_id
    GROUP BY c.customer_unique_id
),

-- Step 3: Calculate recency in days for each customer
recency_score AS (
    SELECT 
        r.customer_unique_id,
        DATE_PART('day', ref.max_date - r.last_order_date) AS recency_days
    FROM recency r
    CROSS JOIN reference_date ref
)

-- Final output: Show customer + days since last order
SELECT *
FROM recency_score
ORDER BY recency_days ASC;
