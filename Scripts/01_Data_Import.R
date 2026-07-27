############################################################
# Project: BRFSS 2015 Health Indicators
# Script: 01_Data_Import.R
# Purpose: Import the data-set and inspect it's structure
# Author: Aishat Temitope Kasali
# Date: July 2026
###########################################################

##############################
# Load required package
##############################

library(readr)


##############################
# Import raw dataset
##############################

data <- read.csv(
  "data/raw/diabetes_binary_health_indicators_BRFSS2015.csv"
  )

##############################
#Inspect dataset
##############################

dim(data)
str(data)
names(data)
summary(data)
head(data)

message("Raw dataset imported successfully.")
