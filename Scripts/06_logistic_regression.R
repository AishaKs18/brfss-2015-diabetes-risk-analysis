####################################################################
# Project: BRFSS 2015 Health Indicators
# Script: 06_Logistic_Regression.R
# Purpose: Fit univariable and multivariable logistic regression
#          models and generate Table 3.
# Author: Aishat Temitope Kasali
#Date: July 2026
####################################################################



###################################
#Load required packages
###################################

library(dplyr)
library(gtsummary)
library(broom)
library(flextable)


###################################
# Load cleaned data-set
###################################

data_clean <- readRDS("data/cleaned/data_clean.rds")


###################################
# Univariable logistic regression
###################################

model1 <- glm(
  Diabetes_binary ~ HighBP,
  data = data_clean,
  family = binomial
)
summary(model1)
exp(coef(model1))


###################################
# Multivariable logistic regression
###################################

model2 <- glm(
  Diabetes_binary ~ HighBP + BMI + Age + Sex,
  data = data_clean,
  family = binomial
)
summary(model2)
exp(coef(model2))
exp(confint(model2))
tidy(model2, exponentiate = TRUE, conf.int = TRUE)


####################################
# Generate Table 3
####################################

reg_table <- tbl_regression(
  model2,
  exponentiate = TRUE
) %>%
  modify_caption("Table 3. Multivariable Logistic Regression of Factors Associated with Diabetes"
  ) %>%
  bold_labels()


#####################################
# Display Table 3
#####################################

reg_table
    

####################################
# Export Table 3 to Microsoft Word
####################################

ft_reg <- as_flex_table(reg_table)
save_as_docx(
  "Table 3. Multivariable Logistic Regression of Factors Associated with Diabetes" = ft_reg,
  path = "tables/table3.docx"
)


message("Table 3 successfully created and saved as 'tables/table3.docx'")
