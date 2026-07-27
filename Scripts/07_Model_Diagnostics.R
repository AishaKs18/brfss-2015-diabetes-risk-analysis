#############################################################
# Project: BRFSS 2015 Health Indicators
# Script: 07_Model_Diagnostics.R
# Purpose: Assess the performance and assumptions of the
#          multivariable logistic regression model.
# Author: Aishat Temitope Kasali
# Date: July 2026
############################################################


######################################
# Load required packages
######################################

library(dplyr)
library(car)
library(pROC)
library(ResourceSelection)

#####################################
# Load cleaned data-set
#####################################

data_clean <- readRDS("data/cleaned/data_clean.rds")


#####################################
# Fit multivariable logistic regression model
#####################################

model2 <- glm(
  Diabetes_binary ~ HighBP + BMI + Age + Sex,
  data = data_clean,
  family = binomial
)


######################################
# Check multicollinearity
######################################

vif(model2)


############################################
# Hosmer-Lemeshow goodness-of-fit test
############################################

hoslem.test(
  as.numeric(data_clean$Diabetes_binary) - 1,
  fitted(model2)
)


##################################################
# Receiver Operating Characteristic (ROC) Curve
##################################################

roc_curve <- roc(
  data_clean$Diabetes_binary,
  fitted(model2)
)

png("figures/Figure1_ROC_Curve.png", width = 800, height = 600)

plot(
  roc_curve,
  col = "blue",
  lwd = 2,
  main = "ROC Curve for Multivariable Logistic Regression Model"
)
dev.off()


###########################################
# Area under the curve (AUC)
###########################################

auc(roc_curve)



message("Model diagnostics completed successfully.")
