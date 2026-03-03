# ------------------------------------------------------------------------------
# Compute test MSE for final model (Lasso). Target: log(shares).
# Run from project root: Rscript scripts/model-test.R
# ------------------------------------------------------------------------------

# Suppress all output except final MSE
options(warn = -1)
sink(tempfile())
source(file.path("src", "setup.R"))
source(file.path("src", "data.R"))
sink()
options(warn = 0)

# Load trained model from output/fits/fit_lasso.rds
# (Model is created by model-fit.R, which runs before this script via Makefile)
model_path <- file.path(DIR_FITS, "fit_lasso.rds")
if (!file.exists(model_path)) {
  stop("Model file not found. Run model-fit.R first.")
}
final_lasso <- readRDS(model_path)

# Load test data from data/raw/test.csv
test_data <- load_test_data()

# Generate predictions using the trained model
pred_lasso <- predict(final_lasso, new_data = test_data)

# Compute Mean Squared Error (MSE)
test_mse <- mean((test_data$log_shares - pred_lasso$.pred)^2)

# Print ONLY the MSE in exact format: "MSE: 1234.56"
cat("MSE:", round(test_mse, 2), "\n")