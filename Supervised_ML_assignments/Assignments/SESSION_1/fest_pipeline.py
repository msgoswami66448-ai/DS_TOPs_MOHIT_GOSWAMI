
import numpy as np
import pandas as pd
import json

from threshold_model import ThresholdModel


# 1. Load Data
def load_data():

    df = pd.read_csv(r"D:\Projects\New folder\Dishant_sir_projects\Supervised_ML_assignments\SESSION_1\fest_registrations.csv")

    return df


# 2. Preprocessing
def preprocess(df):

    X = df[
        ["reg_days_before", "hostel_distance_km"]
    ]

    y = df["attended"]

    return X, y


# 3. Train Model
def train(X_train, y_train):

    model = ThresholdModel()

    model.fit(X_train, y_train)

    return model


# 4. Evaluate Model
def evaluate(model, X_test, y_test):

    predictions = model.predict(X_test)

    accuracy = np.mean(
        predictions == np.asarray(y_test)
    )

    print(
        "Test Accuracy:",
        round(accuracy * 100, 2),
        "%"
    )

    return accuracy


# 5. Save Model
def save_model(model):

    model_data = {
        "best_column": model.best_column,
        "best_threshold": float(model.best_threshold),
        "best_direction": model.best_direction,
        "training_accuracy": float(model.best_accuracy)
    }

    with open("fest_model.json", "w") as file:

        json.dump(model_data, file, indent=4)

    print("Model saved successfully!")


# Main Workflow
if __name__ == "__main__":

    # Load
    df = load_data()

    # Preprocess
    X, y = preprocess(df)

    # Split
    X_train = X.iloc[:210]
    X_test = X.iloc[210:]

    y_train = y.iloc[:210]
    y_test = y.iloc[210:]

    # Train
    model = train(X_train, y_train)

    # Evaluate
    evaluate(model, X_test, y_test)

    # Save
    save_model(model)
