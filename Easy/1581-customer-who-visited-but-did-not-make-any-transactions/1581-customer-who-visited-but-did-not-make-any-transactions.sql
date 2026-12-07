/* Write your T-SQL query statement below */
SELECT
    v.customer_id,
    COUNT(v.customer_id) AS count_no_trans
FROM
    Visits v LEFT JOIN
    Transactions t ON v.Visit_id = t.Visit_id
WHERE
    t.transaction_id IS NULL
GROUP BY
    v.customer_id