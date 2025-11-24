/* 
=========================================================
RFM ANALYSIS – COMBINED RECENCY, FREQUENCY & MONETARY
This SQL script calculates:
1. Recency (how recently the customer purchased)
2. Frequency (how many orders they made)
3. Monetary (how much money they spent)
Then it generates an RFM score for each customer.
=========================================================
*/

-----------------------------------------------------------
-- STEP 1: REFERENCE DATE (Most recent purchase date)
-----------------------------------------------------------

WITH reference_date AS (
    SELECT MAX(CAST(order_purchase_timestamp AS timestamp)) AS max_date
    FROM olist_orders_dataset
),

-----------------------------------------------------------
-- STEP 2: RECENCY - Last purchase date per customer
-----------------------------------------------------------

recency AS (
    SELECT
        c.customer_unique_id,
        MAX(CAST(o.order_purchase_timestamp AS timestamp)) AS last_order_date
    FROM olist_orders_dataset o
    JOIN olist_customers_dataset c 
        ON o.customer_id = c.customer_id
    GROUP BY c.customer_unique_id
),

recency_score AS (
    SELECT
        r.customer_unique_id,
        DATE_PART('day', ref.max_date - r.last_order_date) AS recency_days,
        CASE 
            WHEN DATE_PART('day', ref.max_date - r.last_order_date) <= 30 THEN 5
            WHEN DATE_PART('day', ref.max_date - r.last_order_date) <= 60 THEN 4
            WHEN DATE_PART('day', ref.max_date - r.last_order_date) <= 120 THEN 3
            WHEN DATE_PART('day', ref.max_date - r.last_order_date) <= 240 THEN 2
            ELSE 1
        END AS r_score
    FROM recency r
    CROSS JOIN reference_date ref
),

-----------------------------------------------------------
-- STEP 3: FREQUENCY - Total number of orders per customer
-----------------------------------------------------------

frequency AS (
    SELECT
        c.customer_unique_id,
        COUNT(o.order_id) AS total_orders
    FROM olist_orders_dataset o
    JOIN olist_customers_dataset c 
        ON o.customer_id = c.customer_id
    GROUP BY c.customer_unique_id
),

frequency_score AS (
    SELECT
        customer_unique_id,
        total_orders,
        CASE
            WHEN total_orders >= 8 THEN 5
            WHEN total_orders >= 5 THEN 4
            WHEN total_orders >= 3 THEN 3
            WHEN total_orders = 2 THEN 2
            ELSE 1
        END AS f_score
    FROM frequency
),

-----------------------------------------------------------
-- STEP 4: MONETARY - Total amount spent per customer
-----------------------------------------------------------

order_totals AS (
    SELECT 
        order_id,
        SUM(price + freight_value) AS order_total
    FROM olist_order_items_dataset
    GROUP BY order_id
),

monetary AS (
    SELECT
        c.customer_unique_id,
        SUM(ot.order_total) AS total_spent
    FROM order_totals ot
    JOIN olist_orders_dataset ord
        ON ot.order_id = ord.order_id
    JOIN olist_customers_dataset c
        ON ord.customer_id = c.customer_id
    GROUP BY c.customer_unique_id
),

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

-----------------------------------------------------------
-- STEP 5: FINAL RFM CALCULATION
-- Combines R, F, and M scores into a 3-digit RFM code
-----------------------------------------------------------

SELECT
    r.customer_unique_id,
    r.r_score,
    f.f_score,
    m.m_score,
    CONCAT(r.r_score, f.f_score, m.m_score) AS rfm_code
FROM recency_score r
JOIN frequency_score f USING (customer_unique_id)
JOIN monetary_score m USING (customer_unique_id)
ORDER BY rfm_code DESC;
