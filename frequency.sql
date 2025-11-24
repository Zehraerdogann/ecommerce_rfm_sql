--FREQUENCY CALCULATION (RFM MODEL)
--Calculates how many orders each customer has placed

--Step 1: Join orders with customers ('customer_unique_id' exist only in the customers table)

WITH frequency AS (
	SELECT 
		c.customer_unique_id,                          --unique customer identifier
		count(o.order_id) AS total_orders              --number of orders placed by the customer
	FROM olist_orders_dataset o
	JOIN olist_customers_dataset c
		ON o.customer_id = c.customer_id               --link order to correct customer
	GROUP BY c.customer_unique_id
),

--Assign frequency scores based on order count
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
		
)

--Final result

SELECT *
FROM frequency_score 
ORDER BY f_score DESC;


