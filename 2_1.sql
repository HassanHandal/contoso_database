WITH base_1 AS (SELECT
	p.categoryname AS category ,
	SUM(s.quantity * s.netprice ) AS total_revenue,
	sum(s.quantity) AS total_unit_sold,
	count(DISTINCT p.productkey ) AS product_per_cat,
		sum(s.quantity * s.netprice ) AS revenue,
		sum(s.unitcost *s.quantity ) AS COST , SUM(p.price ) AS sum_price
FROM
	product p
JOIN sales s 
ON
	p.productkey = s.productkey
GROUP BY
	p.categoryname)
	SELECT category , total_revenue ,total_unit_sold ,product_per_cat , sum_price /product_per_cat AS average_price_point, (revenue -"cost")/revenue AS profit_margin 
	FROM base_1 