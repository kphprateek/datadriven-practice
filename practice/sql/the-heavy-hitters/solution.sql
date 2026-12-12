WITH t1 AS (
    SELECT p.product_id, p.product_name, t.total_amount
    FROM transactions AS t
    JOIN products AS p
    ON t.product_id = p.product_id
),

t2 AS (
    SELECT product_id, product_name,
           SUM(total_amount) AS s1
    FROM t1
    GROUP BY product_id, product_name
),

t3 AS (
    SELECT product_name,
           s1 AS total_revenue,
           RANK() OVER (ORDER BY s1 DESC) AS position
    FROM t2
)

SELECT *
FROM t3
WHERE position <= 10
ORDER BY position;
