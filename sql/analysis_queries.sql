## Q1:What is the average academic performance of each student across all their subjects?

SELECT 
    s.student_id,
    s.student_name,
    d.department_name,
    ROUND(AVG(m.marks), 2) AS average_marks

FROM Students AS s

JOIN Marks AS m
    ON s.student_id = m.student_id

JOIN Departments AS d
    ON s.department_id = d.department_id

GROUP BY
    s.student_id,
    s.student_name,
    d.department_name

ORDER BY average_marks DESC;



## Q2:Who are the top 10 performing students based on their average marks?

SELECT
    s.student_id,
    s.student_name,
    d.department_name,
    ROUND(AVG(m.marks), 2) AS average_marks

FROM Students AS s

JOIN Marks AS m
    ON s.student_id = m.student_id

JOIN Departments AS d
    ON s.department_id = d.department_id

GROUP BY
    s.student_id,
    s.student_name,
    d.department_name

ORDER BY average_marks DESC

LIMIT 10;


## Q3: Which department has the highest average academic performance?

SELECT
    d.department_id,
    d.department_name,
    ROUND(AVG(m.marks), 2) AS average_marks

FROM Students AS s

JOIN Departments AS d
    ON s.department_id = d.department_id

JOIN Marks AS m
    ON s.student_id = m.student_id

GROUP BY
    d.department_id,
    d.department_name

ORDER BY average_marks DESC;


## Q4: Which subjects have the highest and lowest average marks?

SELECT
    s.subject_id,
    s.subject_name,
    ROUND(AVG(m.marks), 2) AS average_marks

FROM Subjects AS s

JOIN Marks AS m
    ON s.subject_id = m.subject_id

GROUP BY
    s.subject_id,
    s.subject_name

ORDER BY average_marks DESC;

## Q5: Which students are scoring below the overall average marks?

SELECT
    s.student_id,
    s.student_name,
    ROUND(AVG(m.marks), 2) AS average_marks

FROM Students AS s

JOIN Marks AS m
    ON s.student_id = m.student_id

GROUP BY
    s.student_id,
    s.student_name

HAVING AVG(m.marks) < (
    SELECT AVG(marks)
    FROM Marks
)

ORDER BY average_marks ASC;

## Q6:What is the average attendance percentage of each department?

SELECT
    d.department_id,
    d.department_name,
    ROUND(AVG(a.attendance_percentage), 2) AS average_attendance_percentage

FROM Students AS s

JOIN Departments AS d
    ON s.department_id = d.department_id

JOIN Attendance AS a
    ON s.student_id = a.student_id

GROUP BY
    d.department_id,
    d.department_name

ORDER BY average_attendance_percentage DESC;


## Q7: Which students have attendance below 75%?

SELECT
    s.student_id,
    s.student_name,
    d.department_name,
    a.attendance_percentage

FROM Students AS s

JOIN Departments AS d
    ON s.department_id = d.department_id

JOIN Attendance AS a
    ON s.student_id = a.student_id

WHERE a.attendance_percentage < 75

ORDER BY a.attendance_percentage;


## Q8: How many students belong to each department, and what percentage of the total student population does each department represent?

SELECT
        d.department_name,
        COUNT(s.student_id) AS deptwise_total_students,
        (SELECT COUNT(*) FROM Students) AS Total_students,
        ROUND(COUNT(s.student_id) * 100.00 / (SELECT COUNT(*) FROM Students), 2) AS student_percentage
        
FROM Students s

JOIN Departments d

ON s.department_id = d.department_id

GROUP BY d.department_id, d.department_name;


## Q9: How many students fall into each academic performance category?

WITH Student_Performance AS (
    SELECT
        s.student_id,
        s.student_name,
        AVG(m.marks) AS average_marks,

        CASE
            WHEN AVG(m.marks) >= 80 THEN 'High Performer'
            WHEN AVG(m.marks) >= 60 THEN 'Average Performer'
            ELSE 'Low Performer'
        END AS category

    FROM Students AS s

    JOIN Marks AS m
        ON s.student_id = m.student_id

    GROUP BY
        s.student_id,
        s.student_name
)

SELECT
    category,
    COUNT(*) AS total_students

FROM Student_Performance

GROUP BY category

ORDER BY total_students DESC;


## Q10: Which students scored above 90 in at least one subject?

SELECT
    s.student_id,
    s.student_name,
    sub.subject_name,
    m.marks

FROM Marks AS m

JOIN Subjects AS sub
    ON m.subject_id = sub.subject_id

JOIN Students AS s
    ON s.student_id = m.student_id

WHERE m.marks > 90

ORDER BY m.marks DESC;












