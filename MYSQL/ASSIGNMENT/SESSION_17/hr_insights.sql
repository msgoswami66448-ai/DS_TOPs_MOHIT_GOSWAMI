-- HR insights for the fictional NBFC database
USE nbfc_hr;

-- 1. Department-wise headcount and salary report (expected 5 rows; 24 employees each)
SELECT
    d.dept_name,
    COUNT(e.emp_id) AS headcount,
    ROUND(AVG(e.monthly_salary_inr), 0) AS avg_salary_inr,
    MIN(e.monthly_salary_inr) AS min_salary_inr,
    MAX(e.monthly_salary_inr) AS max_salary_inr,
    SUM(e.monthly_salary_inr) AS total_salary_bill_inr
FROM departments AS d
INNER JOIN employees AS e
    ON e.dept_id = d.dept_id
GROUP BY d.dept_id, d.dept_name
ORDER BY total_salary_bill_inr DESC;


-- 2. Top three distinct salary ranks within each department (ties are retained)
WITH ranked_employees AS (
    SELECT
        d.dept_name,
        e.dept_id,
        e.emp_name,
        e.designation,
        e.monthly_salary_inr,
        DENSE_RANK() OVER (
            PARTITION BY e.dept_id
            ORDER BY e.monthly_salary_inr DESC
        ) AS salary_rank
    FROM employees AS e
    INNER JOIN departments AS d
        ON d.dept_id = e.dept_id
)
SELECT
    dept_name,
    emp_name,
    designation,
    monthly_salary_inr,
    salary_rank
FROM ranked_employees
WHERE salary_rank BETWEEN 1 AND 3
ORDER BY dept_name, salary_rank, emp_name;


-- Insight: Employees earning over 1.3 times their department average but receiving a low 2025 performance rating.
WITH employee_salary_avg AS (
    SELECT
        e.emp_id,
        e.emp_name,
        d.dept_name,
        e.monthly_salary_inr AS salary,
        AVG(e.monthly_salary_inr) OVER (
            PARTITION BY e.dept_id
        ) AS dept_avg
    FROM employees AS e
    INNER JOIN departments AS d
        ON d.dept_id = e.dept_id
),
low_rated_2025 AS (
    SELECT
        emp_id,
        rating
    FROM performance_reviews
    WHERE review_year = 2025
      AND rating <= 2
)
SELECT
    esa.emp_name,
    esa.dept_name,
    esa.salary,
    ROUND(esa.dept_avg, 2) AS dept_avg,
    lr.rating
FROM employee_salary_avg AS esa
INNER JOIN low_rated_2025 AS lr
    ON lr.emp_id = esa.emp_id
WHERE esa.salary > 1.3 * esa.dept_avg
ORDER BY esa.dept_name, esa.salary DESC;
