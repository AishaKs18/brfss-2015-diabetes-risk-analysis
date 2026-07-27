#####################################################################
# Project: BRFSS 2015 Health Indicators
# Script: 05_Bivariate_Analysis.R
# Purpose: Compare participant characteristics by diabetes status,
#          and generate Table 2.
# Author: Aishat Temitope Kasali
# Date: July 2026
####################################################################


#########################################
#Load required packages
#########################################

library(dplyr)
library(gtsummary)
library(flextable)

###########################################
# Load cleaned data-set
###########################################

data_clean <- readRDS("data/cleaned/data_clean.rds")


##########################################
# Generate Table 2
##########################################

table2 <- data_clean %>%
  tbl_summary(
    by = Diabetes_binary,
    statistic = list(
      all_continuous() ~ "{median} ({p25}, {p75})",
      all_categorical() ~ "{n} ({p}%)"
    )
  ) %>%
  add_p() %>%
  modify_caption("Table 2. Bivariate Analysis of Participant Characteristics by Diabetes Status") %>%
  bold_labels()

#########################################
# Display Table 2
#########################################

table2


########################################
# Export Table 2 to Microsoft Word
########################################

ft2 <- as_flex_table(table2)

save_as_docx(
  "Table 2. Bivariate Analysis of Participant Characteristics by Diabetes Status" = ft2,
  path = "tables/table2.docx"
)

message("Table 2 successfully created and saved to 'tables/table2.docx'")
