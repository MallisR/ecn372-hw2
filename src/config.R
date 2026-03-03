# ------------------------------------------------------------------------------
# Homework 2 configuration
# Paths, seeds, and model tuning parameters
# ------------------------------------------------------------------------------

# Reproducibility
SEED <- 42L

# Data paths
PATH_RAW   <- "train.csv"
PATH_TRAIN <- "train.csv"
PATH_TEST  <- file.path("data", "raw", "test.csv")

# Output directory (optional)
DIR_OUTPUT <- "output"
DIR_FITS   <- file.path(DIR_OUTPUT, "fits")
DIR_ASSESSMENT <- file.path(DIR_OUTPUT, "assessment")

# Cross-validation
N_FOLDS <- 5L
N_FOLDS_OUTER <- N_FOLDS

# Lasso tuning grid
PENALTY_RANGE  <- c(-5, 2)
PENALTY_LEVELS <- 25L