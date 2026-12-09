/* Write your T-SQL query statement below */
WITH NOConf AS (
    SELECT
        user_id,
        COUNT(action) AS conf_count
    FROM Confirmations
    WHERE action LIKE 'confirmed'
    GROUP BY user_id
)

SELECT
    s.user_id,
    ROUND(ISNULL(cc.conf_count, 0) / (COUNT(*) * 1.0), 2) AS confirmation_rate
FROM
    Signups s LEFT JOIN
    Confirmations c ON s.user_id = c.user_id LEFT JOIN
    NOConf cc ON s.user_id = cc.user_id
GROUP BY
    s.user_id,
    cc.conf_count