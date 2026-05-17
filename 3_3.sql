WITH base_1 AS (
    SELECT
        s.customerkey AS customer_key,
        CASE
            WHEN lower (s2.description) = 'online store' THEN 'online channel'
            WHEN lower (s2.description) != 'online store' THEN 'store channel'
        END AS channel_type ,
        count(s.orderkey) AS orders_number,
        sum(s.quantity * s.netprice ) AS revenue_cus_chann ,
        s.quantity * s.netprice AS revenue_cust_chann
    FROM
        store s2
    JOIN sales s 
ON
        s2.storekey = s.storekey
    GROUP BY
        channel_type ,
        customer_key,revenue_cust_chann
)
SELECT channel_type , count (customer_key ) AS customers_number, SUM(revenue_cus_chann ) AS total_revenue ,AVG(revenue_cus_chann ) AS  avg_revenue_cust_chann , AVG(orders_number ) AS avg_order_customer,AVG(revenue_cus_chann ) AS avg_rev_per_customer
FROM base_1 
GROUP BY channel_type 