import random
from datetime import date, timedelta
from pathlib import Path

random.seed(42)

OUTPUT = Path("hr_seed.sql")

departments = [
    (1, "Credit Operations"),
    (2, "Risk Management"),
    (3, "Finance"),
    (4, "Customer Services"),
    (5, "Technology"),
]

designation_ranges = {
    "Executive": (18000, 35000),
    "Senior Executive": (35000, 60000),
    "Manager": (60000, 100000),
    "Senior Manager": (100000, 150000),
}

def random_salary(low, high):
    # Salary is rounded to the nearest ₹500 within the requested band.
    return random.randrange(low // 500, high // 500 + 1) * 500

def sql_quote(value):
    return "'" + str(value).replace("'", "''") + "'"

employees = []
for dept_id, _ in departments:
    for local_no in range(1, 25):
        emp_id = (dept_id - 1) * 24 + local_no
        designation = random.choices(
            list(designation_ranges.keys()),
            weights=[45, 30, 18, 7],
            k=1
        )[0]
        low, high = designation_ranges[designation]
        salary = random_salary(low, high)
        join_start = date(2017, 1, 1)
        join_end = date(2025, 12, 31)
        join_date = join_start + timedelta(days=random.randint(0, (join_end - join_start).days))
        employees.append((
            emp_id,
            f"Emp_{emp_id:03d}",
            dept_id,
            designation,
            salary,
            join_date.isoformat()
        ))

reviews = []
review_id = 1
for emp_id, *_ in employees:
    for review_year in (2024, 2025):
        rating = random.choices([1, 2, 3, 4, 5], weights=[8, 12, 25, 35, 20], k=1)[0]
        reviews.append((review_id, emp_id, review_year, rating))
        review_id += 1

lines = [
    "-- Fictional NBFC HR seed data",
    "-- Generated reproducibly with random.seed(42)",
    "CREATE DATABASE IF NOT EXISTS nbfc_hr;",
    "USE nbfc_hr;",
    "",
    "DROP TABLE IF EXISTS performance_reviews;",
    "DROP TABLE IF EXISTS employees;",
    "DROP TABLE IF EXISTS departments;",
    "",
    """CREATE TABLE departments (
        dept_id INT PRIMARY KEY,
        dept_name VARCHAR(100) NOT NULL
    );""",
    "",
    """CREATE TABLE employees (
        emp_id INT PRIMARY KEY,
        emp_name VARCHAR(30) NOT NULL,
        dept_id INT NOT NULL,
        designation VARCHAR(30) NOT NULL,
        monthly_salary_inr INT NOT NULL,
        join_date DATE NOT NULL,
        CONSTRAINT fk_employees_department
            FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
    );""",
    "",
    """CREATE TABLE performance_reviews (
        review_id INT PRIMARY KEY,
        emp_id INT NOT NULL,
        review_year INT NOT NULL,
        rating INT NOT NULL,
        CONSTRAINT fk_reviews_employee
            FOREIGN KEY (emp_id) REFERENCES employees(emp_id)
    );""",
    "",
    "INSERT INTO departments (dept_id, dept_name) VALUES"
]
lines.append(",\n".join(f"({i}, {sql_quote(name)})" for i, name in departments) + ";")
lines += ["", "INSERT INTO employees (emp_id, emp_name, dept_id, designation, monthly_salary_inr, join_date) VALUES"]
lines.append(",\n".join(
    f"({emp_id}, {sql_quote(name)}, {dept_id}, {sql_quote(designation)}, {salary}, {sql_quote(join_date)})"
    for emp_id, name, dept_id, designation, salary, join_date in employees
) + ";")
lines += ["", "INSERT INTO performance_reviews (review_id, emp_id, review_year, rating) VALUES"]
lines.append(",\n".join(
    f"({review_id}, {emp_id}, {year}, {rating})"
    for review_id, emp_id, year, rating in reviews
) + ";")
lines += [
    "",
    "-- Seed row counts: departments=5, employees=120, performance_reviews=240",
    "SELECT COUNT(*) AS department_count FROM departments;",
    "SELECT COUNT(*) AS employee_count FROM employees;",
    "SELECT COUNT(*) AS review_count FROM performance_reviews;",
    ""
]
OUTPUT.write_text("\n".join(lines), encoding="utf-8")
print(f"Created {OUTPUT.resolve()}")
