-- MONETARY CALCULATION (RFM MODEL)
-- Calculates the total spending of each customer

-- Step 1: Calculate the total amount per order
-- price + freight_value = full cost of each order
WITH order_totals AS (
    SELECT
        order_id,
        SUM(price + freight_value) AS order_total
    FROM olist_order_items_dataset
    GROUP BY order_id
),

-- Step 2: Link totals to customers and compute total spending
monetary AS (
    SELECT
        c.customer_unique_id,
        SUM(ot.order_total) AS total_spent
    FROM order_totals ot
    JOIN olist_orders_dataset o
        ON ot.order_id = o.order_id
    JOIN olist_customers_dataset c
        ON o.customer_id = c.customer_id
    GROUP BY c.customer_unique_id
),

-- Step 3: Assign M score based on spending levels
monetary_score AS (
    SELECT
        customer_unique_id,
        total_spent,
        CASE
            WHEN total_spent >= 1000 THEN 5
            WHEN total_spent >= 500 THEN 4
            WHEN total_spent >= 200 THEN 3
            WHEN total_spent >= 50 THEN 2
            ELSE 1
        END AS m_score
    FROM monetary
)

-- Final output
SELECT *
FROM monetary_score
ORDER BY m_score DESC;
