# ==========================================
# Customer Churn Prediction using R
# ==========================================
# 1. Load Required Libraries
library(ggplot2)
library(dplyr)
library(caret)

# 2. Data Generation
set.seed(123)

data <- data.frame(
  Age = sample(18:70, 200, replace = TRUE),
  MonthlyCharges = runif(200, 20, 120),
  Tenure = sample(1:72, 200, replace = TRUE),
  ContractType = sample(c("Monthly", "Yearly"), 200, replace = TRUE),
  Churn = sample(c("Yes", "No"), 200, replace = TRUE)
)

# 3. Data Preprocessing
data$ContractType <- as.factor(data$ContractType)
data$Churn <- as.factor(data$Churn)

# 4. Exploratory Data Analysis
print("Summary of Dataset:")
summary(data)

print("Churn Distribution:")
table(data$Churn)

# 5. Data Visualization

# Bar Plot
ggplot(data, aes(x = Churn, fill = Churn)) +
  geom_bar() +
  theme_minimal() +
  ggtitle("Churn Distribution")

# Histogram
ggplot(data, aes(x = MonthlyCharges, fill = Churn)) +
  geom_histogram(binwidth = 10) +
  ggtitle("Monthly Charges Distribution")

# 6. Model Building (Logistic Regression)
model <- glm(
  Churn ~ Age + MonthlyCharges + Tenure + ContractType,
  data = data,
  family = "binomial"
)

print("Model Summary:")
summary(model)

# 7. Model Evaluation
pred <- predict(model, type = "response")

pred_class <- ifelse(pred > 0.5, "Yes", "No")
pred_class <- as.factor(pred_class)

print("Confusion Matrix:")
confusionMatrix(pred_class, data$Churn)

# ==========================================
# End of Script
# ==========================================
