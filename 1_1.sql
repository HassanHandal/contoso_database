WITH base_1 AS (
    SELECT
        SUM(s.quantity * s.netprice ) AS total_revenue ,
        SUM(s.quantity * s.unitcost ) AS Total_cost ,
        count(DISTINCT s.customerkey ) AS customer_count,
        count(DISTINCT s.orderkey ) AS order_count,
        count(s.quantity ) AS total_units_number
    FROM
        sales s
    WHERE
        s.orderdate >= to_date('2025-01-01', 'YYYY-MM-DD')
        AND s.orderdate < to_date('2025-04-01', 'YYYY-MM-DD' )
)
SELECT
    *,
    total_revenue - total_cost AS Gross_Profit,
    ROUND((total_revenue - total_cost)/ total_revenue * 100, 2) || '%' AS Profit_margin,
    total_revenue / order_count AS avg_order_value
FROM
    base_1