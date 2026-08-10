library(testthat)

# Source all R files in dependency order
source("R/validation.R")
source("R/pace_calculations.R")
source("R/formatting.R")
source("R/mod_pace_calculator.R")
source("R/app_ui.R")
source("R/app_server.R")

# Run tests
test_dir("tests/testthat")
