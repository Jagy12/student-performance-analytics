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

##Q11:  Which subject has the highest average marks in each department?

WITH Ranked_Subjects AS (
    SELECT
        d.department_id,
        d.department_name,
        sub.subject_id,
        sub.subject_name,
        ROUND(AVG(m.marks), 2) AS average_marks,

        DENSE_RANK() OVER (
            PARTITION BY d.department_id
            ORDER BY AVG(m.marks) DESC
        ) AS subject_rank

    FROM Students s

    JOIN Departments d
        ON s.department_id = d.department_id

    JOIN Marks m
        ON s.student_id = m.student_id

    JOIN Subjects sub
        ON m.subject_id = sub.subject_id

    GROUP BY
        d.department_id,
        d.department_name,
        sub.subject_id,
        sub.subject_name
)

SELECT
    department_name,
    subject_name,
    average_marks,
    subject_rank
FROM Ranked_Subjects
WHERE subject_rank = 1
ORDER BY department_name;  

## Q12: Who are the top 3 students based on their average marks in each department?

WITH Top_3_Students AS (
    SELECT
        d.department_id,
        d.department_name,
        s.student_id,
        s.student_name,
        ROUND(AVG(m.marks), 2) AS average_marks,

        DENSE_RANK() OVER (
            PARTITION BY d.department_id
            ORDER BY AVG(m.marks) DESC
        ) AS student_rank

    FROM Students s

    JOIN Departments d
        ON s.department_id = d.department_id

    JOIN Marks m
        ON s.student_id = m.student_id

    GROUP BY
        d.department_id,
        d.department_name,
        s.student_id,
        s.student_name
)

SELECT
    department_name,
    student_id,
    student_name,
    average_marks,
    student_rank
FROM Top_3_Students
WHERE student_rank <= 3
ORDER BY department_name, student_rank;

-- ## Q13: Find students who scored higher than their department's average

WITH Student_Averages AS (
    SELECT 
        d.department_id,
        d.department_name,
        s.student_id,
        s.student_name,
        ROUND(AVG(m.marks), 2) AS student_average

    FROM Students s

    JOIN Departments d
        ON s.department_id = d.department_id

    JOIN Marks m
        ON s.student_id = m.student_id

    GROUP BY 
        d.department_id,
        d.department_name,
        s.student_id,
        s.student_name
),

Department_Averages AS (
    SELECT 
        department_id,
        department_name,
        student_id,
        student_name,
        student_average,

        AVG(student_average) OVER (
            PARTITION BY department_id
        ) AS department_average

    FROM Student_Averages
)

SELECT
    department_name,
    student_name,
    student_average,
    ROUND(department_average, 2) AS department_average
FROM Department_Averages
WHERE student_average > department_average
ORDER BY department_name, student_average DESC;


## Q14: Find the department with the highest attendance percentage
SELECT
    d.department_id,
    d.department_name,
    ROUND(AVG(a.attendance_percentage), 2) AS average_attendance
FROM Students s
JOIN Departments d
    ON s.department_id = d.department_id
JOIN Attendance a
    ON s.student_id = a.student_id
GROUP BY
    d.department_id,
    d.department_name
ORDER BY average_attendance DESC
LIMIT 1;

## Q15: Find students who have both high marks and low attendance

SELECT
    s.student_id,
    s.student_name,
    d.department_name,
    ROUND(AVG(m.marks), 2) AS average_marks,
    ROUND(AVG(a.attendance_percentage), 2) AS average_attendance

FROM Students s

JOIN Departments d
    ON s.department_id = d.department_id

JOIN Marks m
    ON s.student_id = m.student_id

JOIN Attendance a
    ON a.student_id = s.student_id

GROUP BY
    s.student_id,
    s.student_name,
    d.department_id,
    d.department_name

HAVING
    AVG(m.marks) > 80
    AND AVG(a.attendance_percentage) < 75;

## Q16: Find the percentage of students who passed in each department

WITH Student_Averages AS (
    SELECT
        d.department_id,
        d.department_name,
        s.student_id,
        s.student_name,
        ROUND(AVG(m.marks), 2) AS student_average,

        CASE
            WHEN AVG(m.marks) >= 60 THEN 'Pass'
            ELSE 'Fail'
        END AS result

    FROM Students AS s

    JOIN Departments AS d
        ON s.department_id = d.department_id

    JOIN Marks AS m
        ON s.student_id = m.student_id

    GROUP BY
        d.department_id,
        d.department_name,
        s.student_id,
        s.student_name
)
SELECT
    department_name,
    COUNT(*) AS total_students,
    COUNT(CASE WHEN result = 'Pass' THEN 1 END) AS passed_students,
    ROUND(
        COUNT(CASE WHEN result = 'Pass' THEN 1 END) * 100.0 / COUNT(*),
        2
    ) AS pass_percentage
FROM Student_Averages
GROUP BY department_id, department_name
ORDER BY pass_percentage DESC;

## Q17: Find students whose marks have improved or declined compared with the previous subject

WITH Previous_Marks AS(
    SELECT
        s.student_id,
        s.student_name,
        m.marks,
        sub.subject_id,
        sub.subject_name,
        LAG(m.marks) OVER(PARTITION BY s.student_id ORDER BY sub.subject_id) AS previous_marks

    FROM Students s
    JOIN marks m
    ON s.student_id = m.student_id
    JOIN Subjects sub
    ON m.subject_id = sub.subject_id
)
SELECT
    student_id,
    student_name,
    subject_name,
    marks,
    previous_marks,
    (marks - previous_marks) AS marks_difference,
CASE
    WHEN previous_marks IS NULL THEN 'No Previous Record'
    WHEN (marks - previous_marks) > 0 THEN "Improved"
    WHEN (marks - previous_marks) < 0 THEN "Declined"
    ELSE "No Change"
END AS performance_status

FROM Previous_Marks;

## 18: Find the students who scored the highest marks in each subject.

WITH Top_performer AS(
    SELECT 
        sub.subject_id,
        sub.subject_name,
        s.student_id,
        s.student_name,
        m.marks,
        DENSE_RANK() OVER(PARTITION BY sub.subject_id ORDER BY m.marks DESC) AS top_performer_rank

FROM Students s
JOIN Marks m
on s.student_id = m.student_id
JOIN Subjects sub
ON m.subject_id = sub.subject_id
)
SELECT 
    subject_name,
    student_id,
    student_name,
    marks,
    top_performer_rank
FROm Top_performer
WHERE top_performer_rank = 1;

## Q19: Identify departments where average marks are above the overall average marks.

SELECT 
    d.department_id,
    d.department_name,
    ROUND(AVG(m.marks),2) AS department_average,
    (SELECT ROUND(AVG(marks), 2) FROM Marks) AS overall_average
FROM Students s
JOIN Departments d
ON s.department_id = d.department_id
JOIN Marks m
ON s.student_id = m.student_id
GROUP BY
    d.department_id,
    d.department_name
HAVING AVG(m.marks) > (
    SELECT AVG(marks)
    FROM Marks
)
;

## Q20: Find the relationship between attendance and academic performance.

SELECT
    s.student_id,
    s.student_name,
    d.department_name,
    ROUND(AVG(m.marks), 2) AS average_marks,
    a.attendance_percentage,
    CASE
        WHEN a.attendance_percentage >= 90 THEN 'Excellent'
        WHEN a.attendance_percentage >= 75 THEN 'Good'
        ELSE 'Poor'
    END AS attendance_category
FROM Students s
JOIN Departments d
    ON s.department_id = d.department_id
JOIN Marks m
    ON s.student_id = m.student_id
JOIN Attendance a
    ON s.student_id = a.student_id
GROUP BY
    s.student_id,
    s.student_name,
    d.department_name,
    a.attendance_percentage;



















