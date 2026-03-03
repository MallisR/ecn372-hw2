# ------------------------------------------------------------------------------
# Project setup for Homework 2
# Ensures correct working directory, loads config, and loads packages
# ------------------------------------------------------------------------------

# Ensure script runs from project root
if (basename(getwd()) == "scripts") {
  setwd("..")
}

# Load configuration settings
source(file.path("src", "config.R"))

# Required packages
.pkgs <- c("tidyverse", "tidymodels", "glmnet")

install_and_load <- function(pkgs = .pkgs) {
  
  missing <- pkgs[!sapply(pkgs, requireNamespace, quietly = TRUE)]
  
  if (length(missing) > 0) {
    install.packages(missing, repos = "https://cloud.r-project.org/")
  }
  
  for (p in pkgs) {
    library(p, character.only = TRUE)
  }
}

install_and_load()