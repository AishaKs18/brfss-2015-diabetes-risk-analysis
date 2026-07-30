# BRFSS 2015 Diabetes Risk Analysis in R

## Project Overview

This project demonstrates a reproducible health data analysis workflow in R using the 2015 Behavioural Risk Factor Surveillance System (BRFSS) dataset. The analysis investigates factors associated with diabetes through descriptive statistics, bivariate analysis, multivariable logistic regression, and model diagnostics.

This project was developed as part of my health data analytics portfolio to demonstrate reproducible research practices and statistical programming skills in R.

---

## Research Question

Which demographic and clinical factors are associated with diabetes among adults in the BRFSS 2015 dataset?

---

## Dataset

*Source:* Behavioural Risk Factor Surveillance System (BRFSS) 2015

The dataset contains *253,680 observations* and *22 variables* describing demographic characteristics, health behaviours, chronic disease indicators, and healthcare access.

Variables analysed include:

- Diabetes status
- High blood pressure
- High cholesterol
- Body Mass Index (BMI)
- Age
- Sex
- Physical activity
- Smoking
- Alcohol consumption
- Fruit and vegetable consumption
- General health
- Education
- Income

---

## Objectives

- Assess data quality
- Prepare data for analysis
- Produce descriptive statistics
- Compare characteristics by diabetes status
- Identify factors associated with diabetes using logistic regression
- Evaluate model performance

---

## Statistical Methods

The following analyses were performed:

- Data quality assessment
- Variable recoding and preparation
- Descriptive statistics
- Bivariate analysis
- Chi-square tests
- Wilcoxon rank-sum tests (via gtsummary)
- Multivariable logistic regression
- Odds ratios with 95% confidence intervals
- Variance Inflation Factor (VIF)
- Hosmer–Lemeshow goodness-of-fit test
- Receiver Operating Characteristic (ROC) curve
- Area Under the Curve (AUC)

---

## Repository Structure


BRFSS-2015-Diabetes-Risk-Analysis/
│
├── Data/
├── Figures/
├── Scripts/
│   ├── 01_Data_Import.R
│   ├── 02_Data_Quality_Check.R
│   ├── 03_Data_Preparation.R
│   ├── 04_Descriptive_Analysis.R
│   ├── 05_Bivariate_Analysis.R
│   ├── 06_Logistic_Regression.R
│   └── 07_Model_Diagnostics.R
│
├── Tables/
├── README.md
├── .gitignore
└── Project BRFSS.Rproj

The figures/ folder contains plots generated automatically by the analysis scripts, including the BMI histogram, BMI boxplot, and ROC curve.
---

## Key Findings

- High blood pressure was strongly associated with diabetes.
- After adjustment for BMI, age and sex, hypertension remained an independent predictor of diabetes.
- Increasing age and BMI were also independently associated with higher odds of diabetes.
- The final multivariable model demonstrated acceptable discrimination with an Area Under the ROC Curve (AUC) of approximately *0.776*.

---

## Software

- R
- RStudio
- dplyr
- gtsummary
- broom
- flextable
- pROC
- car
- ResourceSelection

---

## Reproducibility

To reproduce this analysis:

1. Clone this repository.
2. Open Project BRFSS.Rproj.
3. Run the scripts in numerical order.

---

## Author

*Aishat Temitope Kasali*

Public Health Researcher | Epidemiologist | Health Data Analyst

GitHub: https://github.com/AishaKs18


# Figures

## ROC Curve

The ROC curve below illustrates the performance of the multivariable logistic regression model used to predict diabetes status.

![ROC Curve](Figures/Figure1_ROC_Curve.png)

## BMI Distribution

Histogram of Body Mass Index (BMI) among study participants.

![BMI Histogram](Figures/figure2_bmi_histogram.png)

Boxplot showing the distribution of BMI.

![BMI Boxplot](Figures/figure3_bmi_boxplot.png)
