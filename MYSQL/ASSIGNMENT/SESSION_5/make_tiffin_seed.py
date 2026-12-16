
import random
from datetime import date, timedelta

# Step 1: Set random seed
random.seed(42)

# Step 2: Define fictional customer data
first_names = [
    "Mohit", "Amit", "Rahul", "Priya",
    "Neha", "Karan", "Meera", "Rohan",
    "Pooja", "Vishal", "Anjali", "Harsh"
]

surnames = [
    "Shah", "Patel", "Mehta",
    "Desai", "Joshi", "Trivedi"
]

# Step 3: Define 8 Ahmedabad areas
areas = [
    "Bopal", "Satellite", "Gota", "Naroda",
    "Maninagar", "Vastral", "Nikol", "Navrangpura"
]

meal_types = ["Veg", "Jain", "Diet", "Regular"]

# Step 4: Date range: January to March 2026
start_date = date(2026, 1, 1)
end_date = date(2026, 3, 31)

total_days = (end_date - start_date).days

# Step 5: Generate 300 records
rows = []

for order_id in range(1, 301):

    customer_name = (
        random.choice(first_names)
        + " "
        + random.choice(surnames)
    )

    area = random.choice(areas)
    meal_type = random.choice(meal_types)
    quantity = random.randint(1, 5)
    price_inr = random.randint(60, 250)

    order_date = start_date + timedelta(
        days=random.randint(0, total_days)
    )

    delivery_minutes = random.randint(15, 70)
    rating = random.randint(1, 5)

    rows.append(
        (
            order_id,
            customer_name,
            area,
            meal_type,
            quantity,
            price_inr,
            order_date,
            delivery_minutes,
            rating
        )
    )

# Step 6: Create SQL file
with open("tiffin_seed.sql", "w", encoding="utf-8") as file:

    file.write("CREATE DATABASE IF NOT EXISTS tiffin_db;\n")
    file.write("USE tiffin_db;\n\n")

    file.write("DROP TABLE IF EXISTS tiffin_orders;\n\n")

    file.write("""
CREATE TABLE tiffin_orders (
    order_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    area VARCHAR(50),
    meal_type VARCHAR(50),
    quantity INT,
    price_inr DECIMAL(10,2),
    order_date DATE,
    delivery_minutes INT,
    rating INT
);

""")

    # Step 7: Write INSERT statements
    file.write("INSERT INTO tiffin_orders VALUES\n")

    sql_rows = []

    for row in rows:

        order_id, name, area, meal, qty, price, date_value, delivery, rating = row

        sql_row = (
            f"({order_id}, '{name}', '{area}', '{meal}', "
            f"{qty}, {price}, '{date_value}', {delivery}, {rating})"
        )

        sql_rows.append(sql_row)

    file.write(",\n".join(sql_rows) + ";\n")

print("Successfully generated tiffin_seed.sql")
print("Total records generated:", len(rows))
