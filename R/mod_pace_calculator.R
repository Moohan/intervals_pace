#' Pace Calculator Module UI
#'
#' @param id Character string for namespacing
#' @return Shiny HTML tags
#' @export
pace_calculator_ui <- function(id) {
  ns <- shiny::NS(id)

  shiny::tagList(
    shiny::fluidRow(
      # Column 1: Instructions & Actions
      shiny::column(
        width = 4,
        shiny::wellPanel(
          shiny::tags$h3("Instructions", style = "margin-top: 0; font-size: 1.25em; font-weight: bold;"),
          shiny::tags$ul(
            style = "padding-left: 20px;",
            shiny::tags$li("Enter your current 5K time using the dropdowns."),
            shiny::tags$li("Choose an interval distance with the dropdown."),
            shiny::tags$li("(Optional) - choose how much faster you'd like to run the interval, this will be auto-filled with a distance-based recommendation."),
            shiny::tags$li("Click the button!")
          ),
          shiny::uiOutput(ns("warning_panel")),
          shiny::fluidRow(
            shiny::column(
              width = 12,
              shiny::actionButton(
                inputId = ns("go"),
                label = "Work out target pace",
                icon = shiny::icon("running"),
                class = "btn-primary",
                style = "width: 100%; margin-top: 15px;"
              )
            )
          )
        )
      ),

      # Column 2: Current 5K Time Inputs
      shiny::column(
        width = 4,
        shiny::wellPanel(
          shiny::tags$h3("Current 5K time", style = "margin-top: 0; font-size: 1.25em; font-weight: bold;"),
          shiny::fixedRow(
            shiny::column(
              width = 4,
              shiny::selectInput(
                inputId = ns("input_hours"),
                label = "Hours (hh)",
                choices = 0:2,
                selected = "0"
              )
            ),
            shiny::column(
              width = 4,
              shiny::selectInput(
                inputId = ns("input_mins"),
                label = "Minutes (mm)",
                choices = 0:60,
                selected = "0"
              )
            ),
            shiny::column(
              width = 4,
              shiny::selectInput(
                inputId = ns("input_secs"),
                label = "Seconds (ss)",
                choices = 0:60,
                selected = "0"
              )
            )
          ),
          shiny::fluidRow(
            shiny::column(
              width = 12,
              shiny::textOutput(outputId = ns("time_5k"))
            )
          )
        )
      ),

      # Column 3: Interval Configuration
      shiny::column(
        width = 4,
        shiny::wellPanel(
          shiny::tags$h3("Interval setup", style = "margin-top: 0; font-size: 1.25em; font-weight: bold;"),
          shiny::selectInput(
            inputId = ns("input_distance"),
            label = "Interval distance",
            choices = c("100m", "200m", "400m", "800m"),
            selected = "400m"
          ),
          shiny::sliderInput(
            inputId = ns("input_faster"),
            label = "Target pace (% faster than 5K pace)",
            min = 0,
            max = 50,
            value = 10,
            step = 1
          ),
          shiny::textOutput(outputId = ns("pct_faster_text"))
        )
      )
    ),

    shiny::fluidRow(shiny::br()),

    # Results Row
    shiny::fluidRow(
      shiny::column(
        width = 12,
        shiny::uiOutput(ns("results_panel"))
      )
    )
  )
}

#' Pace Calculator Module Server
#'
#' @param id Character string for namespacing
#' @return None
#' @export
pace_calculator_server <- function(id) {
  shiny::moduleServer(id, function(input, output, session) {
    # Reactive state for results and validation errors
    rv <- shiny::reactiveValues(
      results = NULL,
      errors = NULL
    )

    # Reactive expression for the raw total seconds of 5K time
    time_5k_seconds <- shiny::reactive({
      total <- time_to_seconds(input$input_hours, input$input_mins, input$input_secs)
      if (total <= 0) {
        return(NA_real_)
      }
      return(total)
    })

    # Render current 5K time readout
    output$time_5k <- shiny::renderText({
      secs <- time_5k_seconds()
      if (is.na(secs)) {
        ""
      } else {
        paste("Current 5K time:", format_5k_time(secs))
      }
    })

    # Observe changes to interval distance and update the slider recommendation
    shiny::observeEvent(input$input_distance, {
      rec <- get_recommended_percentage(input$input_distance)
      current_val <- input$input_faster
      if (is.null(current_val) || is.na(current_val) || length(current_val) == 0 || current_val != rec) {
        shiny::updateSliderInput(
          session = session,
          inputId = "input_faster",
          value = rec
        )
      }
    })

    # Display the distance-based recommendation text
    output$pct_faster_text <- shiny::renderText({
      rec <- get_recommended_percentage(input$input_distance)
      sprintf("The recommendation for %s is to run %d%% faster than your 5K pace.", input$input_distance, rec)
    })

    # INLINE EXPLICIT INVALIDATION RULE:
    # When ANY input changes, immediately clear/hide any previous calculations and errors.
    # The user MUST click the action button again to recalculate.
    shiny::observeEvent(list(
      input$input_hours,
      input$input_mins,
      input$input_secs,
      input$input_distance,
      input$input_faster
    ), {
      rv$results <- NULL
      rv$errors <- NULL
    }, ignoreInit = TRUE)

    # Perform validation and calculate on button click
    shiny::observeEvent(input$go, {
      errs <- validate_inputs(
        hours = input$input_hours,
        minutes = input$input_mins,
        seconds = input$input_secs,
        distance = input$input_distance,
        pct_faster = input$input_faster
      )

      if (!is.null(errs)) {
        rv$errors <- errs
        rv$results <- NULL
      } else {
        rv$errors <- NULL
        total_secs <- time_to_seconds(input$input_hours, input$input_mins, input$input_secs)
        pace_5k_sec <- calculate_pace_5k(total_secs)
        tgt_pace_sec <- calculate_target_pace(pace_5k_sec, input$input_faster)
        tgt_time_sec <- calculate_target_time(pace_5k_sec, input$input_faster, input$input_distance)

        rv$results <- list(
          pace_5k = pace_5k_sec,
          target_pace = tgt_pace_sec,
          target_time = tgt_time_sec,
          distance = input$input_distance,
          pct_faster = input$input_faster
        )
      }
    })

    # Render inline validation alerts
    output$warning_panel <- shiny::renderUI({
      if (is.null(rv$errors) || length(rv$errors) == 0) {
        return(NULL)
      }

      shiny::div(
        class = "alert alert-danger",
        style = "margin-top: 15px; margin-bottom: 0;",
        shiny::tags$p(shiny::tags$strong("Validation Error:"), style = "margin-bottom: 5px; font-weight: bold;"),
        shiny::tags$ul(
          style = "margin-bottom: 0; padding-left: 20px;",
          lapply(rv$errors, function(err) shiny::tags$li(err))
        )
      )
    })

    # Render calculated outputs
    output$results_panel <- shiny::renderUI({
      if (is.null(rv$results)) {
        return(NULL)
      }

      shiny::wellPanel(
        style = "background-color: #f8f9fa; border-left: 5px solid #28a745; margin-top: 10px;",
        shiny::tags$h3("Calculated Targets", style = "margin-top: 0; margin-bottom: 15px; font-weight: bold; font-size: 1.3em;"),
        shiny::tags$div(
          style = "font-size: 1.15em; line-height: 1.8; font-family: monospace; white-space: pre-wrap; background-color: #ffffff; padding: 15px; border: 1px solid #dee2e6; border-radius: 4px;",
          paste(
            paste0("Your current 5K pace is ", format_pace(rv$results$pace_5k)),
            sprintf("If you aim to do %s paced %d%% faster", rv$results$distance, rv$results$pct_faster),
            paste0("Your target pace should be ", format_pace(rv$results$target_pace)),
            paste0("Alternatively the interval time should be ", format_interval_time(rv$results$target_time)),
            sep = "\n"
          )
        )
      )
    })
  })
}
