# ------------------------------------------------------------------------------
# Split training data into train/validation sets (80/20)
# Source setup.R, load train.csv, split, and save to data/processed/
# ------------------------------------------------------------------------------

# Source setup (loads config and packages)
source(file.path("src", "setup.R"))

# Load tidymodels for initial_split()
if (!requireNamespace("tidymodels", quietly = TRUE)) {
  install.packages("tidymodels", repos = "https://cloud.r-project.org/")
}
library(tidymodels)

# Set random seed for reproducibility
set.seed(SEED)

# Load training data
train_data <- read_csv(PATH_RAW, show_col_types = FALSE)

# Perform 80/20 train-validation split
split <- initial_split(train_data, prop = 0.8, strata = NULL)

# Extract training and validation sets
train_split <- training(split)
valid_split <- testing(split)

# Create output directory if it doesn't exist
dir_processed <- file.path("data", "processed")
if (!dir.exists(dir_processed)) {
  dir.create(dir_processed, recursive = TRUE)
}

# Save split datasets
write_csv(train_split, file.path(dir_processed, "train_split.csv"))
write_csv(valid_split, file.path(dir_processed, "valid_split.csv"))

cat("Data split complete:\n")
cat("  Training set:", nrow(train_split), "rows\n")
cat("  Validation set:", nrow(valid_split), "rows\n")
cat("  Saved to:", dir_processed, "\n")
