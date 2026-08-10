#' Top-level Server Function
#'
#' @param input Shiny input object
#' @param output Shiny output object
#' @param session Shiny session object
#' @return None
#' @export
app_server <- function(input, output, session) {
  pace_calculator_server("pace_calc")
}
