
import numpy as np
import pandas as pd

thresholds = np.linspace(0, 15, 100)
print(thresholds)

class ThresholdModel:

    def __init__(self):

        self.best_column = None
        self.best_threshold = None
        self.best_direction = None
        self.best_accuracy = 0

        # Individual column results
        self.column_models = {}

    def fit(self, X, y):

        y = np.asarray(y)

        best_accuracy = -1

        for column in X.columns:

            thresholds = np.linspace(
                X[column].min(),
                X[column].max(),
                100
            )

            column_best_accuracy = -1
            column_best_threshold = None
            column_best_direction = None

            for threshold in thresholds:

                # Direction 1
                pred_greater = (
                    X[column].values > threshold
                ).astype(int)

                acc_greater = np.mean(
                    pred_greater == y
                )

                # Direction 2
                pred_less = (
                    X[column].values <= threshold
                ).astype(int)

                acc_less = np.mean(
                    pred_less == y
                )

                # Best for individual column
                if acc_greater > column_best_accuracy:

                    column_best_accuracy = acc_greater
                    column_best_threshold = threshold
                    column_best_direction = "greater"

                if acc_less > column_best_accuracy:

                    column_best_accuracy = acc_less
                    column_best_threshold = threshold
                    column_best_direction = "less"

                # Best overall model
                if acc_greater > best_accuracy:

                    best_accuracy = acc_greater
                    self.best_column = column
                    self.best_threshold = threshold
                    self.best_direction = "greater"

                if acc_less > best_accuracy:

                    best_accuracy = acc_less
                    self.best_column = column
                    self.best_threshold = threshold
                    self.best_direction = "less"

            self.column_models[column] = {
                "threshold": float(column_best_threshold),
                "direction": column_best_direction,
                "accuracy": float(column_best_accuracy)
            }

        self.best_accuracy = best_accuracy

        return self

    def predict(self, X):

        values = X[self.best_column].values

        if self.best_direction == "greater":

            predictions = (
                values > self.best_threshold
            ).astype(int)

        else:

            predictions = (
                values <= self.best_threshold
            ).astype(int)

        return predictions
