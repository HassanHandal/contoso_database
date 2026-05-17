WITH a1 AS (SELECT s.orderkey  ,s.productkey AS product_A ,s2.productkey AS product_B
FROM sales s 
JOIN sales s2 
ON s.orderkey = s2.orderkey 
AND s.productkey > s2.productkey )
SELECT product_a ,product_b , count(orderkey ) AS count_together
FROM a1 
GROUP BY product_a ,product_b
HAVING COUNT(orderkey) >10
ORDER BY count_together DESC
