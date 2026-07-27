# BRFSS 2015 Diabetes Risk Analysis in R

## Overview

This project analyses the 2015 Behavioral Risk Factor Surveillance System (BRFSS) dataset using R to identify factors associated with diabetes among adults.

The analysis follows a complete epidemiological workflow from data import to model diagnostics.

## Objectives

- Import and inspect the data
- Assess data quality
- Prepare the dataset for analysis
- Produce descriptive statistics
- Perform bivariate analysis
- Fit logistic regression models
- Evaluate model performance

## Dataset

- Source: BRFSS 2015 Health Indicators
- Observations: 253,680
- Variables: 22

## Methods

- Data Quality Assessment
- Data Preparation
- Descriptive Statistics
- Bivariate Analysis
- Logistic Regression
- Model Diagnostics

## Project Structure

text
data/
├── raw/
└── cleaned/

scripts/
├── 01_Data_Import.R
├── 02_Data_Quality_Check.R
├── 03_Data_Preparation.R
├── 04_Descriptive_Analysis.R
├── 05_Bivariate_Analysis.R
├── 06_Logistic_Regression.R
└── 07_Model_Diagnostics.R

tables/
├── Table1.docx
├── Table2.docx
└── Table3.docx

figures/
└── Figure1_ROC_Curve.png


## Packages

- dplyr
- gtsummary
- broom
- flextable
- car
- pROC
- ResourceSelection

## Key Findings

- High blood pressure was strongly associated with diabetes.
- Increasing BMI increased the odds of diabetes.
- Older age groups had progressively higher odds of diabetes.
- Male participants had slightly higher odds of diabetes after adjustment.
- The model demonstrated acceptable discrimination (AUC = 0.776).

## Author

*Aishat Temitope Kasali*

Public Health Researcher

LinkedIn: https://www.linkedin.com/in/kasaliaishatemitope/

GitHub: https://github.com/AishaKs18
