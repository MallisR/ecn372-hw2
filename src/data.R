# ------------------------------------------------------------------------------
# Data helpers: load train/test with modeling prep (drop url, log(shares), drop shares)
# Source after setup.R (and thus config). Uses PATH_TRAIN, PATH_TEST from config.
# ------------------------------------------------------------------------------

load_train_data <- function() {
  read_csv(PATH_TRAIN, show_col_types = FALSE) %>%
    select(-url) %>%
    mutate(log_shares = log(shares)) %>%
    select(-shares)
}

load_test_data <- function() {
  read_csv(PATH_TEST, show_col_types = FALSE) %>%
    select(-url) %>%
    mutate(log_shares = log(shares)) %>%
    select(-shares)
}

# Load split training data (from split-data.R) with modeling prep
load_train_split_data <- function() {
  path_split <- file.path("data", "processed", "train_split.csv")
  read_csv(path_split, show_col_types = FALSE) %>%
    select(-url) %>%
    mutate(log_shares = log(shares)) %>%
    select(-shares)
}