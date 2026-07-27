########################################################
# Project: BRFSS 2015 Health Indicators
# Script: 04_Descriptive_Analysis.R
# Purpose: Generate descriptive statistics and Table 1.
# Author: Aishat Temitope Kasali
# Date: July 2026
#######################################################


########################################
# Load required packages
########################################

library(dplyr)
library(gtsummary)
library(flextable)

########################################
# Load cleaned dataset
########################################

data_clean <- readRDS("data/cleaned/data_clean.rds")


#######################################
# Generate Table 1
#######################################

table1 <- data_clean %>%
  tbl_summary(
    statistic = list(
      all_continuous() ~ "{median} ({p25}, {p75})",
      all_categorical() ~ "{n} ({p}%)"
    ),
    label = list(
      Diabetes_binary ~ "Diabetes",
      HighBP ~ "High Blood Pressure",
      HighChol ~ "High Cholesterol",
      CholCheck ~ "Cholesterol Check",
      BMI ~ "Body Mass Index (BMI)",
      Smoker ~ "Current Smoker",
      Stroke ~ "History of Stroke",
      HeartDiseaseorAttack ~ "Heart Disease or Heart Attack",
      PhysActivity ~ "Physical Activity",
      Fruits ~ "Consumes Fruit",
      Veggies ~ "Consumes Vegetables",
      HvyAlcoholConsump ~ "Heavy Alcohol Consumption",
      AnyHealthcare ~ "Has Healthcare Coverage",
      NoDocbcCost ~ "Could Not See Doctor Due to Cost",
      GenHlth ~ "General Health",
      MentHlth ~ "Poor Mental Health (Days)",
      PhysHlth ~ "Poor Physical Health (Days)",
      DiffWalk ~ "Difficulty Walking",
      Sex ~ "Sex",
      Age ~ "Age Category",
      Education ~ "Education Level",
      Income ~ "Income Level"
    )
  ) %>%
  bold_labels()

##########################################
# Display Table 1
##########################################

table1


#########################################
# Export Table 1 to Microsoft Word
#########################################

ft <- as_flex_table(table1)

ft <- set_caption(
  ft,
  caption = "Table 1. Baseline Characteristics of Study Participants"
)

save_as_docx(
  "Table 1" = ft,
  path = "tables/Table1.docx"
)

message("Table 1 successfully created and saved to 'tables/table1.docx'")
