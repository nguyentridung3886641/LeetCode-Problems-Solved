/* Write your T-SQL query statement below */
SELECT (
    SELECT
        DISTINCT salary
    FROM (
        SELECT
            salary,
            DENSE_RANK() OVER(ORDER BY salary DESC) AS rank
        FROM
            Employee
        WHERE
            salary IS NOT NULL
    ) AS temp
    WHERE rank = 2
) AS SecondHighestSalary