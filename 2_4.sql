WITH base_1 AS (
	SELECT
			p.productname ,
			MAX(s.orderdate) AS last_order_date,
			SUM(s.quantity) AS units_sold
	FROM
			sales s
	JOIN product p 
ON
			s.productkey = p.productkey
	GROUP BY
			p.productname
)
	SELECT
		productname ,
		CASE
			WHEN units_sold <10
		OR last_order_date <'2025-10-01' THEN 'yes'
		ELSE 'no'
	END AS Slow_moving
FROM
		base_1
