WITH y_1 AS (
    SELECT
        SUM(s.quantity * s.netprice ) revenue_2016 ,
        count(DISTINCT s.orderkey ) orders_no_2016
    FROM
        sales s
    WHERE
        date_part('year', s.orderdate ) = '2016'
),
y_2 AS (
    SELECT
        SUM(s.quantity * s.netprice )revenue_2017,
        count(DISTINCT s.orderkey ) orders_no_2017
    FROM
        sales s
    WHERE
        date_part('year', s.orderdate ) = '2017'
)   
SELECT
    (
        SELECT
            revenue_2016
        FROM
            y_1
    ) ,
    (
        SELECT
            revenue_2017
        FROM
            y_2
    ),
    (
        SELECT
            orders_no_2016
        FROM
            y_1
    ) ,
    (
        SELECT
            orders_no_2017
        FROM
            y_2
    ),
    (
        (
            (
                SELECT
                    revenue_2017
                FROM
                    y_2
            )-(
                SELECT
                    revenue_2016
                FROM
                    y_1
            )
        ) /(
            SELECT
                revenue_2016
            FROM
                y_1
        )
    *100) AS revenue_growth,
    (
            (
                    (
                SELECT
                            orders_no_2017
                FROM
                            y_2
            )-(
                SELECT
                            orders_no_2016
                FROM
                            y_1
            )
        )*1.0/(
            SELECT
                        orders_no_2016
            FROM
                        y_1
        )
    *100)AS order_growth