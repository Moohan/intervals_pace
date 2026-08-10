# Source application files explicitly in dependency order
source("R/pace_calculations.R")
source("R/validation.R")
source("R/formatting.R")
source("R/mod_pace_calculator.R")
source("R/app_ui.R")
source("R/app_server.R")

# Construct and run the Shiny application
shiny::shinyApp(ui = app_ui(), server = app_server)
