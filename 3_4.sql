WITH base_1 AS (
    SELECT
        c.countryfull AS country_name ,
        c.statefull AS state_name ,
       
        count(DISTINCT s.customerkey ) AS customers_number,
        SUM(s.quantity * s.netprice ) AS total_revenue,
        SUM(s.quantity * s.netprice )/ count(DISTINCT s.customerkey ) AS avg_per_cust
    FROM
        sales s
    JOIN customer c 
    ON
        s.customerkey = c.customerkey
    GROUP BY
        country_name ,
        state_name
)
,
    base_2 AS (
    SELECT
        SUM(s.quantity * s.netprice ) AS total_all_revenue
    FROM
        sales s
)
SELECT
         base_1.*,
            base_1.total_revenue / base_2.total_all_revenue AS percentage_of_total_revenue
FROM
    base_1 ,
    base_2