# Read the dataset from CSV file using semicolon as separator
raw_data <- read.csv("flatElectricity.csv",
                     stringsAsFactors=FALSE,
                     sep =";")


str(raw_data) # Show first few rows of the dataset
head(raw_data) # Show first few rows of the dataset
summary(raw_data) # Show summary statistics of dataset

# Load required libraries for data manipulation and date-time handling
library(dplyr)
library(lubridate)

# Rename column 'time' to 'timestamp' for clarity
data <- raw_data %>%
  rename(timestamp = time)

# Convert timestamp column to proper date-time format
data$timestamp <- ymd_hms(data$timestamp)

# Sort the data in chronological order by timestamp
data <- data %>% arrange(timestamp)

# Remove rows with missing (NA) values
data <- na.omit(data)

# Remove duplicate rows from dataset
data <- distinct(data)

# Calculate electricity usage differences between consecutive readings
data <- data %>%
  mutate(
    FlatA_diff = FlatA_Ele - lag(FlatA_Ele),
    FlatB_diff = FlatB_Ele - lag(FlatB_Ele),
    FlatC_diff = FlatC_Ele - lag(FlatC_Ele),
    FlatD_diff = FlatD_Ele - lag(FlatD_Ele)
  )

# Remove any NA values created by lag function (first row)
data <- na.omit(data)

# Save the cleaned dataset to a new CSV file
write.csv(data, "cleaned_flatElectricity.csv", row.names = FALSE)