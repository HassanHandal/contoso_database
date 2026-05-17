SELECT
	p.productname ,
	SUM(s.quantity) AS units_sold ,
	p.categoryname ,
	p.brand ,
	sum(s.quantity * s.netprice ) AS total_rev ,
	count(DISTINCT s.orderkey ) AS distinct_order
FROM
	sales s
JOIN product p 
ON
	s.productkey = p.productkey
GROUP BY
	p.productname ,
	p.categoryname ,
	p.brand
ORDER BY
	units_sold DESC 
LIMIT 10
