WITH base_1 AS (
	SELECT
		p.productkey AS product_key,
		sum(s.quantity * s.netprice ) AS revenue ,
		(
			sum(s.quantity * s.netprice )-sum(s.quantity * s.unitcost )
		)/ sum(s.quantity * s.netprice )* 100 AS profit_margin
	FROM
		sales s
	JOIN product p 
ON
		s.productkey = p.productkey
	GROUP BY
		p.productkey
)
SELECT
	CASE
		WHEN revenue>100000
		AND profit_margin > 50 THEN 'Star'
		WHEN revenue>100000
		AND profit_margin <= 50 THEN 'Cash Cow'
		WHEN revenue <= 100000
		AND profit_margin >50 THEN 'Question Mark'
		ELSE 'Dog' 
	END AS portfolio_status , count(product_key) AS product_no
FROM
		base_1
GROUP BY portfolio_status 