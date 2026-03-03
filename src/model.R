# ------------------------------------------------------------------------------
# Model definitions: recipe and parsnip specifications for Homework 2
# Source after setup.R (and thus config and data helpers).
# ------------------------------------------------------------------------------

# ------------------------------------------------------------------------------
# Recipe
# ------------------------------------------------------------------------------

# Base recipe for predicting log_shares
# - Outcome: log_shares
# - Removes url (if still present)
# - Removes zero-variance predictors
# - Normalizes numeric predictors
make_news_recipe <- function(data) {
  recipes::recipe(log_shares ~ ., data = data) %>%
    # Drop URL column defensively (in case it is still present)
    recipes::step_rm(dplyr::any_of("url")) %>%
    # Remove predictors with zero variance
    recipes::step_zv(recipes::all_predictors()) %>%
    # Normalize numeric predictors
    recipes::step_normalize(recipes::all_numeric_predictors())
}

# ------------------------------------------------------------------------------
# Model specifications (parsnip)
# ------------------------------------------------------------------------------

# Ordinary least squares linear regression
spec_lm <- function() {
  parsnip::linear_reg() %>%
    parsnip::set_engine("lm") %>%
    parsnip::set_mode("regression")
}

# Ridge regression (glmnet) with tunable penalty (lambda)
spec_ridge <- function() {
  parsnip::linear_reg(
    penalty = tune::tune(),
    mixture = 0
  ) %>%
    parsnip::set_engine("glmnet") %>%
    parsnip::set_mode("regression")
}

# Lasso regression (glmnet) with tunable penalty (lambda)
spec_lasso <- function() {
  parsnip::linear_reg(
    penalty = tune::tune(),
    mixture = 1
  ) %>%
    parsnip::set_engine("glmnet") %>%
    parsnip::set_mode("regression")
}


