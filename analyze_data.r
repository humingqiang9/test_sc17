# R script to load a CSV file and print summary statistics

# Load the CSV file
# Note: Replace 'data.csv' with the path to your actual CSV file
data <- read.csv("data.csv")

# Print the structure of the data
cat("Data Structure:\n")
str(data)

# Print summary statistics
cat("\nSummary Statistics:\n")
print(summary(data))

# Print dimensions of the dataset
cat("\nDataset Dimensions (rows, columns):\n")
print(dim(data))

# Print column names
cat("\nColumn Names:\n")
print(names(data))

# If the dataset has numeric columns, print additional statistics
numeric_cols <- sapply(data, is.numeric)
if(any(numeric_cols)) {
  cat("\nAdditional Statistics for Numeric Columns:\n")
  print(sapply(data[numeric_cols], function(x) {
    c(Mean = mean(x, na.rm = TRUE),
      Median = median(x, na.rm = TRUE),
      StdDev = sd(x, na.rm = TRUE))
  }))
}