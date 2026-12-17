-- Join at customer grain, sum in cents, show segment share and rank.
WITH totals AS (
  SELECT s.month,c.segment,COUNT(*) AS orders,
         COUNT(DISTINCT s.customer_id) AS active_customers,SUM(s.net_cents) AS net_cents
  FROM sale s JOIN customer c ON c.id=s.customer_id
  WHERE s.month<=:through GROUP BY s.month,c.segment
)
SELECT month,segment,orders,active_customers,net_cents,
       DENSE_RANK() OVER(PARTITION BY month ORDER BY net_cents DESC) AS segment_rank,
       CAST(net_cents AS REAL)/NULLIF(SUM(net_cents) OVER(PARTITION BY month),0) AS monthly_share
FROM totals ORDER BY month,segment_rank,segment;
