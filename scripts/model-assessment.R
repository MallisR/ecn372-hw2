# ------------------------------------------------------------------------------
# Model assessment using 5-fold cross validation
# Evaluates: Lasso, intercept-only, and full OLS
# ------------------------------------------------------------------------------

source(file.path("src", "setup.R"))
source(file.path("src", "data.R"))

set.seed(SEED)
dir.create(DIR_ASSESSMENT, showWarnings = FALSE, recursive = TRUE)

train_data <- load_train_data()

# Recipes
rec <- recipe(log_shares ~ ., data = train_data) %>%
  step_normalize(all_numeric_predictors())

rec_intercept <- recipe(log_shares ~ 1, data = train_data)

# Create 5-fold CV splits
folds <- vfold_cv(train_data, v = N_FOLDS)

# ------------------------------------------------------------------------------
# LASSO
# ------------------------------------------------------------------------------

lasso_spec <- linear_reg(
  penalty = tune(),
  mixture = 1
) %>%
  set_engine("glmnet")

penalty_grid <- grid_regular(
  penalty(range = PENALTY_RANGE),
  levels = PENALTY_LEVELS
)

wf_lasso <- workflow() %>%
  add_recipe(rec) %>%
  add_model(lasso_spec)

message("Running CV for Lasso...")

lasso_res <- tune_grid(
  wf_lasso,
  resamples = folds,
  grid = penalty_grid,
  metrics = metric_set(rmse)
)

lasso_metrics <- collect_metrics(lasso_res)

best_lasso <- select_best(lasso_res, metric = "rmse")

# ------------------------------------------------------------------------------
# INTERCEPT MODEL
# ------------------------------------------------------------------------------

message("Running CV for intercept-only model...")

wf_intercept <- workflow() %>%
  add_recipe(rec_intercept) %>%
  add_model(linear_reg() %>% set_engine("lm"))

res_intercept <- fit_resamples(
  wf_intercept,
  resamples = folds,
  metrics = metric_set(rmse)
)

metrics_intercept <- collect_metrics(res_intercept)

# ------------------------------------------------------------------------------
# FULL OLS
# ------------------------------------------------------------------------------

message("Running CV for full OLS...")

wf_full <- workflow() %>%
  add_recipe(rec) %>%
  add_model(linear_reg() %>% set_engine("lm"))

res_full <- fit_resamples(
  wf_full,
  resamples = folds,
  metrics = metric_set(rmse)
)

metrics_full <- collect_metrics(res_full)

# ------------------------------------------------------------------------------
# Combine results
# ------------------------------------------------------------------------------

out <- tibble(
  model = c("lasso", "intercept", "full"),
  rmse = c(
    min(lasso_metrics$mean),
    metrics_intercept$mean,
    metrics_full$mean
  )
)

write_csv(out, file.path(DIR_ASSESSMENT, "assessment_rmse.csv"))

print(out)

message("Assessment results saved.")