WITH base_1 AS (
    SELECT
        s.customerkey ,
        
        CASE
            WHEN (
                to_date('2025-10-01', 'YYYY-MM-DD')-max(s.orderdate)
            )<30 THEN 'Recent'
            WHEN (
                to_date('2025-10-01', 'YYYY-MM-DD')-max(s.orderdate)
            )>= 30
            AND (
                to_date('2025-10-01', 'YYYY-MM-DD')-max(s.orderdate)
            )<90 THEN 'Moderate'
            WHEN (
                to_date('2025-10-01', 'YYYY-MM-DD')-max(s.orderdate)
            )>= 90
            AND (
                to_date('2025-10-01', 'YYYY-MM-DD')-max(s.orderdate)
            )<180 THEN 'Lapsed'
            ELSE 'Lost'
        END AS Recency,
        CASE
            WHEN count(s.orderkey)= 1 THEN 'One Order'
            WHEN count(s.orderkey)>= 2
            AND count(s.orderkey) <= 5 THEN 'Occasional'
            WHEN count(s.orderkey)>= 6
            AND count(s.orderkey)<= 10 THEN 'Regular'
            ELSE 'Loyal'
        END AS Frequency,
        CASE
            WHEN SUM(s.quantity * s.netprice ) <1000 THEN 'Low'
            WHEN SUM(s.quantity * s.netprice )>= 1000
            AND SUM(s.quantity * s.netprice ) < 5000 THEN 'Medium'
            WHEN SUM(s.quantity * s.netprice ) >= 5000
            AND SUM(s.quantity * s.netprice )< 10000 THEN 'High'
            ELSE 'VIP'
        END AS Monetary
    FROM
        customer c
    JOIN sales s 
ON
        c.customerkey = s.customerkey
    GROUP BY
        s.customerkey
)
SELECT
    
        CASE
        WHEN lower(recency) = 'lost'
        AND (
                lower(frequency) = 'one order'
                OR lower(frequency) = 'occasional'
        )
        AND lower(monetary) = 'low' THEN 'Probably not worth pursuing'
        WHEN lower(recency) = 'recent'
        AND (
                lower(frequency) = 'one order'
                OR lower(frequency) = 'occasional'
        )
        AND lower(monetary) = 'low' THEN 'Upsell campaign'
        WHEN lower(recency) = 'lapsed'
        AND (
                lower(frequency) = 'regular'
                OR lower(frequency) = 'loyal'
        )
        AND lower(monetary) = 'high' THEN 'Win-back campaign urgently!'
        WHEN lower(recency) = 'recent'
        AND (
                lower(frequency) = 'regular'
                OR lower(frequency) = 'loyal'
        )
        AND lower(monetary) = 'high' THEN 'VIP loyalty program'
    END AS marketing_strategy ,count(base_1.customerkey)
FROM
    base_1
    GROUP BY marketing_strategy
