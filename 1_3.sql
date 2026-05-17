WITH base_1 AS (
	SELECT
		sum(s.quantity * s.netprice ) AS MTD_revenue,
		count(DISTINCT s.orderkey ) AS order_count,
		count(DISTINCT date_trunc('day', s.orderdate ) ) AS no_sales_days,
		50000000 AS Month_Target
	FROM
		sales s
	WHERE
		date_trunc('month', s.orderdate ) = '2016-06-01'
)
SELECT
	* ,
	mtd_revenue / EXTRACT (
		DAY
	FROM
		(
			date_trunc('month', date '2016-06-01')+ INTERVAL '1 month - 1 day'
		)
	) AS Average_per_day,
	(
		mtd_revenue / month_target
	)* 100 || '%' AS MTD_ACH
FROM
	base_1
