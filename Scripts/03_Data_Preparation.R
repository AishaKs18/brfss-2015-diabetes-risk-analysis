##############################################################
# Project: BRFSS 2015 Health Indicators
# Script: 03_Data_Preparation.R
# Purpose: Re-code variables and prepare data-set for analysis
# Author: Aishat Temitope Kasali
# Date: July 2026
#############################################################

#Load required packages
library(dplyr)

#######################################################
# Re-code binary variables
#######################################################

data_clean <- data %>%
  mutate(
    across(
      c(
        Diabetes_binary,
        HighBP,
        HighChol,
        CholCheck,
        Smoker,
        Stroke,
        HeartDiseaseorAttack,
        PhysActivity,
        Fruits,
        Veggies,
        HvyAlcoholConsump,
        AnyHealthcare,
        NoDocbcCost,
        DiffWalk
      ),
      ~ factor(., levels = c(0,1), labels = c("No","Yes"))
    )
  )


#####################################################
# Re-code sex
#####################################################

data_clean <- data_clean %>%
  mutate(
    Sex = factor(
      Sex,
      levels = 0:1,
      labels = c("Female", "Male")
    )
  )


####################################################
# Re code general health
####################################################

data_clean <- data_clean %>%
  mutate(
    GenHlth = factor(
      GenHlth,
      levels = 1:5,
      labels = c("Excellent", "Very Good", "Good", "Fair", "Poor")
    )
  )


###################################################
# Re-code Age
###################################################

data_clean <- data_clean %>%
  mutate(
    Age = factor(
      Age,
      levels = 1:13,
      labels = c(
        "18-24",
        "25-29",
        "30-34",
        "35-39",
        "40-44",
        "45-49",
        "50-54",
        "55-59",
        "60-64",
        "65-69",
        "70-74",
        "75-79",
        "80+"
      )
    )
  )



####################################################
# Re-code Education
####################################################

data_clean <- data_clean %>%
  mutate(
    Education = factor(
      Education,
      levels = 1:6,
      labels = c(
        "Never attended",
        "Primary",
        "Some secondary",
        "Completed secondary",
        "Some college",
        "College graduate"
      )
    )
  )



##################################################
# Re-code Income
##################################################

data_clean <- data_clean %>%
  mutate(
    Income = factor(
      Income,
      levels = 1:8,
      labels = c(
        "<$10,000",
        "$10,000-$14,999",
        "$15,000-$19,999",
        "$20,000-$24,999",
        "$25,000-$34,999",
        "$35,000-$49,999",
        "$50,000-$74,999",
        "$75,000+"
      )
    )
  )



#############################################
# Validate re-coding
#############################################

str(data_clean)

levels(data_clean$Sex)
levels(data_clean$GenHlth)
levels(data_clean$Age)
levels(data_clean$Education)
levels(data_clean$Income)


############################################
# Save cleaned data set
############################################

saveRDS(data_clean,"data/cleaned/data_clean.rds")





