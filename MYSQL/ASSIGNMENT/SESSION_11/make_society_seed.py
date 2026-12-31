import random
from pathlib import Path

random.seed(42)

OUT = Path(__file__).with_name("society_seed.sql")

# 50 flats: towers A-D, BHK 1-3.
flats = []
for flat_id in range(1, 51):
    tower = ["A", "B", "C", "D"][(flat_id - 1) % 4]
    bhk = random.randint(1, 3)
    flats.append((flat_id, tower, bhk))

# 600 readings: exactly one per flat for every month of 2025.
# Larger BHK flats have a higher base consumption range.
readings = []
reading_id = 1
for month in range(1, 13):
    for flat_id, tower, bhk in flats:
        low = 40 + (bhk - 1) * 65
        high = 260 + (bhk - 1) * 170
        units = random.randint(low, min(high, 600))
        bill = round(units * 7.5, 2)
        readings.append((reading_id, flat_id, f"2025-{month:02d}-01", units, bill))
        reading_id += 1

sql = [
    "-- society_seed.sql",
    "-- Generated with random.seed(42); MySQL 8.0+",
    "CREATE DATABASE IF NOT EXISTS society_db;",
    "USE society_db;",
    "",
    "DROP TABLE IF EXISTS meter_readings;",
    "DROP TABLE IF EXISTS flats;",
    "",
    "CREATE TABLE flats (",
    "    flat_id INT PRIMARY KEY,",
    "    tower CHAR(1) NOT NULL,",
    "    bhk INT NOT NULL CHECK (bhk BETWEEN 1 AND 3)",
    ");",
    "",
    "CREATE TABLE meter_readings (",
    "    reading_id INT PRIMARY KEY,",
    "    flat_id INT NOT NULL,",
    "    reading_month DATE NOT NULL,",
    "    units_kwh INT NOT NULL CHECK (units_kwh BETWEEN 40 AND 600),",
    "    bill_inr DECIMAL(10,2) NOT NULL,",
    "    CONSTRAINT fk_meter_flat FOREIGN KEY (flat_id) REFERENCES flats(flat_id),",
    "    CONSTRAINT uq_flat_month UNIQUE (flat_id, reading_month)",
    ");",
    "",
    "INSERT INTO flats (flat_id, tower, bhk) VALUES"
]
sql.append(",\n".join(f"({fid}, '{tower}', {bhk})" for fid, tower, bhk in flats) + ";")
sql += ["", "INSERT INTO meter_readings (reading_id, flat_id, reading_month, units_kwh, bill_inr) VALUES"]
sql.append(",\n".join(
    f"({rid}, {fid}, '{month}', {units}, {bill:.2f})"
    for rid, fid, month, units, bill in readings
) + ";")
sql += [
    "",
    "-- Seed verification: expected 50 flats and 600 readings.",
    "SELECT COUNT(*) AS flat_count FROM flats;",
    "SELECT COUNT(*) AS reading_count FROM meter_readings;",
    "SELECT COUNT(DISTINCT reading_month) AS month_count FROM meter_readings;",
    ""
]
OUT.write_text("\n".join(sql), encoding="utf-8")
print(f"Created {OUT}")
