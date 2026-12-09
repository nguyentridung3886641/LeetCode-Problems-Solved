/* Write your T-SQL query statement below */
SELECT
    stu.student_id,
    stu.student_name,
    sub.subject_name,
    COUNT(exm.subject_name) AS attended_exams
FROM
    Students stu CROSS JOIN
    Subjects sub LEFT JOIN
    Examinations exm ON 
    stu.student_id = exm.student_id AND sub.subject_name = exm.subject_name
GROUP BY
    stu.student_id,
    stu.student_name,
    sub.subject_name
ORDER BY
    student_id,
    subject_name