SELECT
    c.givenname AS first_name,
    c.surname AS last_name,
    c.countryfull AS country_name ,
    COALESCE( SUM(s.quantity * s.netprice ), 0) AS CLV,
    COALESCE( count(DISTINCT s.orderkey ), 0) AS order_number,
    COALESCE( AVG(s.quantity * s.netprice), 0) AS aov,
    MAX(s.orderdate)AS last_order_date,
    MIN(s.orderdate) AS first_order_date
FROM
    customer c
LEFT JOIN sales s 
ON
    c.customerkey = s.customerkey
GROUP BY
    first_name ,
    last_name ,
    country_name
ORDER BY clv DESC
LIMIT 50