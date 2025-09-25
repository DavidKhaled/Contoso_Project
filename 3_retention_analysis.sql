WITH churned_customer AS (
	SELECT
		customerkey,
		MAX(cohort_year) AS cohort_year,
		MAX(full_name) AS full_name,
		MAX(orderdate) AS last_purchase_date,
		CASE
			WHEN MAX(orderdate) < (SELECT MAX(orderdate) FROM cohort_analysis) - INTERVAL '6 months' THEN 'Churned'
			ELSE 'Active'
		END AS customer_status
	FROM
		cohort_analysis
	WHERE
		first_purchase_date < (SELECT MAX(orderdate) FROM cohort_analysis) - INTERVAL '6 months'
	GROUP BY
		customerkey
)
SELECT
	cohort_year,
	customer_status,
	COUNT(customerkey) AS num_customers,
	SUM(COUNT(customerkey)) OVER(PARTITION BY cohort_year) AS total_customers,
	ROUND(COUNT(customerkey) / SUM(COUNT(customerkey)) OVER(PARTITION BY cohort_year),2) AS status_percentage
FROM
	churned_customer 
GROUP BY
	cohort_year,
	customer_status