SELECT
    CAST(transaction_date AS DATE) AS revenue_date,
    SUM(total_amount) AS net_revenue
FROM transactions
WHERE (total_amount > 0
       AND transaction_date >= '2026-04-01'
       AND transaction_date <  '2026-07-01')
   OR total_amount < 0
GROUP BY CAST(transaction_date AS DATE)
ORDER BY revenue_date;
