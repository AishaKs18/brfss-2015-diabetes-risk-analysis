##########################################################
# Project: BRFSS 2015 Health Indicators
# Script: 02_Data_Quality_Check.R
# Purpose: Assess data quality by checking missing values,
#          duplicates, variable coding and potential outliers. 
# Author: Aishat Temitope Kasali
# Date: July 2026
#########################################################

#Load required packages
library(dplyr)

##############################################
# Missing Values
##############################################

sum(is.na(data$BMI))

data %>%
  summarise(
    across(
      everything(),
      ~ sum(is.na(.))
    )
  )


#############################################
# Duplicate Values
#############################################

sum(duplicated(data))
data[duplicated(data), ]

# Findings:
# A total of 24,206 duplicate response patterns were identified.
# The BRFSS dataset contains no unique participant identifier;
# therefore, identical records may represent different respondents.
# Consequently, duplicate rows were retained.



############################################
# Check Variable Coding
############################################

table(data$HighBP)
table(data$Sex)
table(data$Stroke)
table(data$Age)
table(data$GenHlth)


###########################################
# Check BMI Distribution
###########################################

summary(data$BMI)
hist(data$BMI)
boxplot(data$BMI)


##########################################
# Save cleaned workspace
##########################################

save(data, file = "data/data_checked.rds")
