/* Write your T-SQL query statement below */
SELECT
    p.product_id,
    ISNULL(ROUND(SUM(p.price * us.units * 1.0) / NULLIF(SUM(us.units), 0), 2), 0) AS average_price
FROM
    Prices p LEFT JOIN
    UnitsSold us ON
    (us.purchase_date BETWEEN p.start_date AND p.end_date) AND
    p.product_id = us.product_id
GROUP BY
    p.product_id