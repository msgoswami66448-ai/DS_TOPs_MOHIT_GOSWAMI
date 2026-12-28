
import json
import pandas as pd


# Load Saved Model
with open("fest_model.json", "r") as file:

    model = json.load(file)


# Prediction Function
def predict_attendance(row):

    column = model["best_column"]

    threshold = model["best_threshold"]

    direction = model["best_direction"]

    value = row[column]

    if direction == "greater":

        prediction = int(value > threshold)

    else:

        prediction = int(value <= threshold)

    return prediction


# New Students
students = pd.DataFrame({

    "reg_days_before": [3, 10, 25],

    "hostel_distance_km": [2, 7, 12]

})


# Predict
students["prediction"] = students.apply(
    predict_attendance,
    axis=1
)


# Display Results
for i, row in students.iterrows():

    if row["prediction"] == 1:

        result = "Will Attend"

    else:

        result = "Will Not Attend"

    print(
        f"Student {i+1}: {result}"
    )
