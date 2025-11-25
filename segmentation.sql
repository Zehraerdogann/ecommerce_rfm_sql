/* 
=========================================================
CUSTOMER SEGMENTATION BASED ON RFM SCORES
This script assigns each customer to a marketing segment
based on their RFM code.
Segments include:
- Champions
- Loyal Customers
- Potential Loyalists
- At Risk
- Hibernating
- Lost Customers
=========================================================
*/

WITH rfm AS (
    SELECT
        r.customer_unique_id,
        r.r_score,
        f.f_score,
        m.m_score,
        CONCAT(r.r_score, f.f_score, m.m_score) AS rfm_code
    FROM recency_score r
    JOIN frequency_score f USING (customer_unique_id)
    JOIN monetary_score m USING (customer_unique_id)
)

SELECT
    customer_unique_id,
    r_score,
    f_score,
    m_score,
    rfm_code,

    CASE
        -------------------------------------------------
        --  BEST CUSTOMERS
        -------------------------------------------------
        WHEN r_score = 5 AND f_score = 5 AND m_score = 5
            THEN 'Champions'

        WHEN r_score = 5 AND f_score >= 4 AND m_score >= 4
            THEN 'Loyal Customers'

        -------------------------------------------------
        --  VERY GOOD & PROMISING
        -------------------------------------------------
        WHEN r_score = 5 AND f_score = 3 AND m_score >= 3
            THEN 'Potential Loyalists'

        WHEN r_score = 4 AND f_score >= 3 AND m_score >= 3
            THEN 'Recent Customers'

        -------------------------------------------------
        -- NEED ATTENTION
        -------------------------------------------------
        WHEN r_score = 3 AND f_score >= 2 AND m_score >= 2
            THEN 'Needs Attention'

        -------------------------------------------------
        --  INACTIVE / RISK SEGMENTS
        -------------------------------------------------
        WHEN r_score = 2 AND f_score >= 2 AND m_score >= 2
            THEN 'At Risk'

        WHEN r_score = 1 AND f_score >= 2
            THEN 'Hibernating'

        -------------------------------------------------
        -- LOWEST VALUE
        -------------------------------------------------
        WHEN r_score = 1 AND f_score = 1 AND m_score = 1
            THEN 'Lost Customers'

        ELSE 'Other'
    END AS customer_segment

FROM rfm
ORDER BY customer_segment, rfm_code DESC;
