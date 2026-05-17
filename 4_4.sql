WITH base_1 AS (
    SELECT
        s.orderdate,
        sum(s.quantity * s.netprice ) AS daily_revenue
    FROM
        sales s
    WHERE
        s.orderdate >= to_date('2016-01-01', 'YYYY-MM-DD')
        AND s.orderdate < to_date('2017-01-01', 'YYYY-MM-DD')
    GROUP BY
        s.orderdate
)
,
base_2 AS (
    SELECT
        generate_series(DATE '2016-01-01',
        DATE '2016-12-31',
        INTERVAL '1 day')::date AS date_of_day,100000000 /(
            date'2017-01-01'-date'2016-01-01'
        ) AS daily_target
)
SELECT
    base_2.date_of_day ,
    SUM(base_1.daily_revenue) OVER (
    ORDER BY
        base_2.date_of_day
    ) AS running_revenue ,
    sum(base_2.daily_target) OVER (
    ORDER BY
        base_2.date_of_day
    ) AS running_target,
    SUM(base_1.daily_revenue) OVER (
    ORDER BY
        base_2.date_of_day
    )/ sum(base_2.daily_target) OVER (
    ORDER BY
        base_2.date_of_day
    ) AS achievment
FROM
    base_2
LEFT JOIN base_1 
ON
    base_2.date_of_day = base_1.orderdate
