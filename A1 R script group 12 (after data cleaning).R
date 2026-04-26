# ==========================================
# 1. INSTALL REQUIRED PACKAGES (RUN ONCE ONLY)
# ==========================================
# These packages are used for data manipulation, visualization, and analysis
install.packages("tidyverse")   # Data manipulation (dplyr, ggplot, etc.)
install.packages("lubridate")   # Date-time handling
install.packages("ggplot2")     # Data visualization
install.packages("corrplot")    # Correlation heatmap
install.packages("psych")       # Descriptive statistics

# ==========================================
# 2. LOAD LIBRARIES
# ==========================================
# Load all required libraries into the R environment
library(tidyverse)
library(lubridate)
library(ggplot2)
library(corrplot)
library(psych)
library(dplyr)

# ==========================================
# 3. LOAD DATASET
# ==========================================
# Read CSV file into R as a dataframe
data <- read.csv("cleaned_flatElectricity.csv")

# Convert timestamp column into proper date-time format
data$timestamp <- as.POSIXct(data$timestamp)

# Display structure and first few rows to understand dataset
str(data)     # Shows data types and structure
head(data)    # Shows first 6 rows

# ==========================================
# 4. DATA CLEANING
# ==========================================
# Remove rows with missing values to ensure clean analysis
data <- na.omit(data)

# Convert electricity columns into numeric (important for calculations)
data$FlatA_Ele <- as.numeric(data$FlatA_Ele)
data$FlatB_Ele <- as.numeric(data$FlatB_Ele)
data$FlatC_Ele <- as.numeric(data$FlatC_Ele)
data$FlatD_Ele <- as.numeric(data$FlatD_Ele)

# ==========================================
# 5. DESCRIPTIVE STATISTICS
# ==========================================
# Generate statistical summary (mean, median, min, max, etc.)
summary(data)

# More detailed statistics (standard deviation, skewness, etc.)
describe(data)

# ==========================================
# 6. VISUALIZATION
# ==========================================

# ------------------------------------------
# Plot 1: Electricity Usage Over Time
# ------------------------------------------
# This graph shows how electricity usage changes over time for all flats
ggplot(data, aes(x = timestamp)) +
  geom_line(aes(y = FlatA_Ele, linetype = "Flat A")) +  # Line for Flat A
  geom_line(aes(y = FlatB_Ele, linetype = "Flat B")) +  # Line for Flat B
  geom_line(aes(y = FlatC_Ele, linetype = "Flat C")) +  # Line for Flat C
  geom_line(aes(y = FlatD_Ele, linetype = "Flat D")) +  # Line for Flat D
  labs(title = "Electricity Usage Over Time (All Flats)",
       x = "Time",
       y = "Electricity Consumption") +
  theme_minimal()

# ------------------------------------------
# Plot 2: Histogram Distribution
# ------------------------------------------
# This histogram shows how electricity usage values are distributed
# (Example uses Flat A data)
ggplot(data, aes(x = FlatA_Ele)) +
  geom_histogram(bins = 30) +  # Divide data into 30 bins
  labs(title = "Distribution of Flat A Electricity Usage",
       x = "Electricity Usage",
       y = "Frequency")

# ==========================================
# 7. CORRELATION ANALYSIS
# ==========================================

# Remove timestamp column (non-numeric) before correlation
numeric_data <- data %>% select(-timestamp)

# Calculate correlation matrix between variables
cor_matrix <- cor(numeric_data)

# Print correlation values
print(cor_matrix)

# Visualize correlation using heatmap
# Darker colors represent stronger relationships
corrplot(cor_matrix, method = "color", type = "upper")

# ==========================================
# 8. SPECIFIC CORRELATION ANALYSIS
# ==========================================

# Check relationship between Flat A and Flat B electricity usage
cor(data$FlatA_Ele, data$FlatB_Ele)

# Check relationship between Flat A usage and its difference value
cor(data$FlatA_Ele, data$FlatA_diff)

# Check relationship between Flat C and Flat D
cor(data$FlatC_Ele, data$FlatD_Ele)