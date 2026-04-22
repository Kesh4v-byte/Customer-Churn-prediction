📊 Customer Churn Prediction using R

This project demonstrates a simple Customer Churn Prediction system built using R. It uses synthetic data to analyze customer behavior and predict whether a customer is likely to churn using Logistic Regression.

🚀 Features
📁 Synthetic dataset generation
🔍 Data preprocessing and transformation
📊 Exploratory Data Analysis (EDA)
📈 Data visualization using ggplot2
🤖 Logistic Regression model for churn prediction
📉 Model evaluation using confusion matrix


🛠️ Technologies Used
R Programming Language

Libraries:
ggplot2 – Data visualization
dplyr – Data manipulation
caret – Model evaluation


📂 Project Structure
Customer-Churn-Prediction/
│
├── churn_prediction.R   # Main script
└── README.md            # Project documentation


📊 Dataset Description

The dataset is synthetically generated and contains the following features:
Feature	Description
Age	Customer age (18–70)
MonthlyCharges	Monthly bill amount
Tenure	Number of months with the company
ContractType	Monthly or Yearly contract
Churn	Target variable (Yes/No)

🔎 Workflow
1. Data Generation
Random dataset created using base R functions.
2. Data Preprocessing
Conversion of categorical variables into factors.
3. Exploratory Data Analysis
Summary statistics
Churn distribution analysis
4. Data Visualization
Bar plot for churn distribution
Histogram for monthly charges
5. Model Building

Logistic Regression using:

glm(..., family = "binomial")


6. Model Evaluation
Predictions generated
Classification using threshold (0.5)
Performance evaluated with confusion matrix


📈 Sample Output
Dataset summary
Churn distribution table
Visual plots
Model coefficients
Confusion matrix showing prediction accuracy

▶️ How to Run

Install required packages (if not already installed):

install.packages(c("ggplot2", "dplyr", "caret"))

Run the script:

source("churn_prediction.R")

📌 Future Improvements
Use real-world datasets
Apply advanced models (Random Forest, XGBoost)
Hyperparameter tuning
Deploy as a web app using Shiny
