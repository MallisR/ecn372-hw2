Predicting Article Shares

This repository builds a predictive model for article popularity using the provided training data and evaluates the model on a held-out test dataset. The goal is to produce a model that predicts article shares while minimizing test Mean Squared Error (MSE). The project is structured so that it can be reproduced easily by running:

make evaluate

This command fits the model using the training data and evaluates it on the test dataset.

Project Structure

The repository follows the standard project structure used in class.

data/

data/raw/train.csv – training dataset included in the repository

data/raw/test.csv – test dataset used for evaluation (provided by the grader)

src/

config.R – global configuration settings such as paths and model parameters

setup.R – loads required packages and project configuration

data.R – helper functions for reading and preparing the training data

model.R – defines the model specification and workflow

scripts/

split-data.R – creates the training and validation split used during modeling

model-fit.R – trains the candidate models and performs cross-validation tuning

model-test.R – generates predictions on the test dataset and computes the final MSE

output/

output/fits/ – stores fitted model objects and coefficient summaries

Makefile

Defines the make evaluate command which runs the full evaluation pipeline.

Modeling Approach
Goal and Evaluation Metric

The objective of this project is to predict the number of article shares. Because the distribution of shares is highly skewed, the response variable is transformed to log(shares) before modeling.

The primary evaluation metric is Mean Squared Error (MSE) calculated on the test dataset. MSE measures the average squared difference between predicted and actual values, and it penalizes larger prediction errors more heavily.

The final script prints only the test MSE, as required by the assignment.

Data Preprocessing

Preprocessing is handled using the tidymodels framework so that the same transformations are applied consistently during training and prediction.

Key preprocessing steps include:

Log transformation of the response variable

The number of shares varies widely across articles and has a long right-tailed distribution. Taking the logarithm of shares reduces skewness and stabilizes the variance, which improves model stability and predictive performance.

Workflow-based preprocessing

Using tidymodels workflows ensures that preprocessing steps are estimated only on the training data and then applied to the test data. This prevents data leakage, which can lead to overly optimistic model performance.

Data Splitting

The dataset is split into training and validation sets. The training data is used to fit the models, while validation folds are used during cross-validation to tune model parameters.

A separate test dataset is used only for the final model evaluation which you will add. This ensures that the final performance estimate reflects how the model would perform on new unseen data.

Candidate Models

Several models were considered during the modeling process.

Intercept-only model

This baseline model predicts the average response for every observation. It serves as a benchmark to determine whether more complex models provide meaningful improvements.

Ordinary Least Squares (OLS)

A full linear regression model using all predictors was fit as a baseline statistical model. While OLS is simple and interpretable, it can perform poorly when many predictors are present or when predictors are highly correlated.

Lasso Regression

The primary model used in this project is Lasso regression, implemented using the glmnet engine in tidymodels.

Lasso was chosen because it performs regularization and automatic feature selection. By applying an L1 penalty to the regression coefficients, Lasso shrinks less useful coefficients toward zero and can set some exactly to zero. This reduces overfitting and improves generalization when many predictors are available.

Hyperparameter Tuning

The Lasso model contains a tuning parameter called lambda, which controls the strength of the regularization penalty.

To select an appropriate value for lambda, k-fold cross-validation was performed on the training data. The training dataset is divided into several folds, and the model is repeatedly trained and validated across these folds. The lambda value that produces the lowest validation error is selected as the final tuning parameter.

Using cross-validation helps ensure that the model generalizes well and is not overly fitted to a single training split.

Final Model Evaluation

After tuning and fitting the model on the training data, the final model is evaluated using the held-out test dataset.

Predictions are generated for the test observations, and the Mean Squared Error (MSE) is calculated between the predicted and actual values.

The evaluation script prints only the final MSE value in the required format:

MSE: <value>

This ensures compatibility with the grading system.



AI Usage Documentation (AI_USAGE.md)

Tools Used:

Cursor AI

ChatGPT (for guidance and code explanation)

Usage Details:

Setup and Boilerplate

Used AI to help structure setup.R, data.R, and config.R based on lecture examples.

Verified package loading and directory creation logic.

Modeling Scripts

Used AI to clarify how to implement Lasso, intercept-only, and full OLS models in model-fit.R.

Asked AI for guidance on model-assessment.R and model-test.R to ensure proper CV usage and correct prediction computation.

Verified final output requirements (printing only test MSE in evaluate.R).

Process Advice & Debugging

Asked AI how to structure the Makefile and workflow to ensure reproducibility.

Received guidance on testing the pipeline and directory paths.

Extent of Use:

AI was used for guidance, explanations, and code verification, not to produce final solutions independently.

All final code and modeling decisions were reviewed and implemented by me.