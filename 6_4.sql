WITH a1 AS (
    SELECT
        s.customerkey AS customerkey ,
        date_trunc('month', MIN(s.orderdate) ) AS month_buy
    FROM
        sales s
    JOIN "date" d 
ON
        d."date" = s.orderdate
        AND s.orderdate >= to_date('2016-01-01', 'YYYY-MM-DD')
        AND s.orderdate < to_date('2017-01-01', 'YYYY-MM-DD')
    GROUP BY
        s.customerkey
),
a2 AS (
    SELECT
        customerkey,
      d.monthshort  AS monthshort
    FROM
        a1
    JOIN "date" d ON
        a1.month_buy = d."date"
)
 ,
a3 AS (
    SELECT
        DISTINCT 
        s.customerkey AS customerkey,
        s.orderdate ,
        d.monthshort  AS monthshort
    FROM
        sales s
    JOIN "date" d 
ON
        d."date" = s.orderdate
        AND s.orderdate >= to_date('2016-01-01', 'YYYY-MM-DD')
            AND s.orderdate < to_date('2017-01-01', 'YYYY-MM-DD')
)
SELECT
    a3.customerkey ,
    a2.monthshort AS cohortmonth ,
    a3.monthshort AS activitymonth
FROM
    a3
LEFT JOIN a2 
ON
    a2.customerkey = a3.customerkey
