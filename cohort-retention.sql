-- First observed sale cohort, repeat share by calendar month, only mature months.
WITH RECURSIVE calendar(month) AS (
  SELECT MIN(month) FROM sale WHERE month <= :through
  UNION ALL SELECT strftime('%Y-%m', month||'-01', '+1 month') FROM calendar WHERE month < :through
),
activity AS (SELECT DISTINCT customer_id,month FROM sale WHERE month <= :through),
first_sale AS (
  SELECT customer_id,MIN(month) AS cohort FROM activity GROUP BY customer_id
),
cohort_sizes AS (SELECT cohort,COUNT(*) AS size FROM first_sale GROUP BY cohort),
active AS (
  SELECT f.cohort,a.month,COUNT(*) AS active_customers
  FROM activity a JOIN first_sale f USING(customer_id) GROUP BY f.cohort,a.month
)
SELECT s.cohort,c.month AS observation_month,
       12*(CAST(substr(c.month,1,4) AS INTEGER)-CAST(substr(s.cohort,1,4) AS INTEGER))
         +CAST(substr(c.month,6,2) AS INTEGER)-CAST(substr(s.cohort,6,2) AS INTEGER) AS month_offset,
       s.size AS cohort_size,COALESCE(a.active_customers,0) AS active_customers,
       CAST(COALESCE(a.active_customers,0) AS REAL)/s.size AS retention_rate
FROM cohort_sizes s JOIN calendar c ON c.month>=s.cohort
LEFT JOIN active a ON a.cohort=s.cohort AND a.month=c.month
ORDER BY s.cohort,c.month;
