import random
from datetime import date, timedelta
from pathlib import Path

random.seed(42)

OUTPUT = Path("gym_seed.sql")

plans = [
    (1, "Flex Starter", 800),
    (2, "Strength Builder", 2100),
    (3, "Performance Pro", 3900),
    (4, "Elite Annual", 7000),
]

# Five email addresses are each shared by exactly one pair of members.
shared_email_pairs = {
    1: "shared01@example.com", 2: "shared01@example.com",
    3: "shared02@example.com", 4: "shared02@example.com",
    5: "shared03@example.com", 6: "shared03@example.com",
    7: "shared04@example.com", 8: "shared04@example.com",
    9: "shared05@example.com", 10: "shared05@example.com",
}

members = []
for member_id in range(1, 301):
    email = shared_email_pairs.get(member_id, f"member{member_id:03d}@example.com")
    joined_on = date(2024, 1, 1) + timedelta(days=random.randint(0, 730))
    members.append((
        member_id,
        f"Member_{member_id:03d}",
        random.choice([1, 2, 3, 4]),
        email,
        joined_on.isoformat()
    ))

# Members 261–300 intentionally receive no visits.
visits = []
visit_id = 1
start_date = date(2025, 1, 1)
for _ in range(20000):
    member_id = random.randint(1, 260)
    visit_date = start_date + timedelta(days=random.randint(0, 364))
    visits.append((visit_id, member_id, visit_date.isoformat()))
    visit_id += 1

def quote(value):
    return "'" + str(value).replace("'", "''") + "'"

def insert_batches(table, columns, rows, batch_size=1000):
    statements = []
    for start in range(0, len(rows), batch_size):
        batch = rows[start:start + batch_size]
        values = ",\n".join(
            "(" + ", ".join(
                str(v) if isinstance(v, int) else quote(v)
                for v in row
            ) + ")"
            for row in batch
        )
        statements.append(
            f"INSERT INTO {table} ({columns}) VALUES\n{values};"
        )
    return statements

lines = [
    "-- Fictional gym database seed",
    "-- Reproducible data generated with random.seed(42)",
    "-- 300 members; members 261-300 intentionally have no visits.",
    "-- 20,000 visits inserted in batches of 1,000 rows per INSERT.",
    "CREATE DATABASE IF NOT EXISTS gym_db;",
    "USE gym_db;",
    "",
    "DROP TABLE IF EXISTS visits;",
    "DROP TABLE IF EXISTS members;",
    "DROP TABLE IF EXISTS plans;",
    "",
    """CREATE TABLE plans (
        plan_id INT PRIMARY KEY,
        plan_name VARCHAR(80) NOT NULL,
        fee_inr INT NOT NULL
    );""",
    "",
    """CREATE TABLE members (
        member_id INT PRIMARY KEY,
        member_name VARCHAR(40) NOT NULL,
        plan_id INT NOT NULL,
        email VARCHAR(120) NOT NULL,
        joined_on DATE NOT NULL,
        CONSTRAINT fk_members_plan FOREIGN KEY (plan_id)
            REFERENCES plans(plan_id)
    );""",
    "",
    """CREATE TABLE visits (
        visit_id INT PRIMARY KEY,
        member_id INT NOT NULL,
        visit_date DATE NOT NULL,
        CONSTRAINT fk_visits_member FOREIGN KEY (member_id)
            REFERENCES members(member_id)
    );""",
    "",
    "INSERT INTO plans (plan_id, plan_name, fee_inr) VALUES",
    ",\n".join(f"({pid}, {quote(name)}, {fee})" for pid, name, fee in plans) + ";",
    "",
]
lines += insert_batches(
    "members", "member_id, member_name, plan_id, email, joined_on", members, 1000
)
lines.append("")
lines += insert_batches("visits", "visit_id, member_id, visit_date", visits, 1000)
lines += [
    "",
    "-- Expected counts: plans=4, members=300, visits=20000",
    "SELECT COUNT(*) AS plan_count FROM plans;",
    "SELECT COUNT(*) AS member_count FROM members;",
    "SELECT COUNT(*) AS visit_count FROM visits;",
    ""
]
OUTPUT.write_text("\n".join(lines), encoding="utf-8")
print(f"Created {OUTPUT.resolve()}")
