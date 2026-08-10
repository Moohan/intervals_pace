#' Top-level UI Function
#'
#' @return Shiny fluidPage layout
#' @export
app_ui <- function() {
  shiny::fluidPage(
    shiny::tags$head(
      shiny::tags$link(rel = "stylesheet", type = "text/css", href = "styles.css")
    ),

    shiny::titlePanel("Running interval calculator"),

    pace_calculator_ui("pace_calc")
  )
}
