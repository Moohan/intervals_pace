#' Parse and Validate Time Components
#'
#' Safely parses hour, minute, and second components, and performs bounds validation.
#' Centralizes logic to prevent duplication between calculation and validation steps.
#'
#' @param hours Numeric or character hour component
#' @param minutes Numeric or character minute component
#' @param seconds Numeric or character second component
#' @return A list with parsed numeric values (hours, minutes, seconds, total_seconds) and NULL errors,
#'   or a list with a character vector of error messages.
#' @export
parse_time_components <- function(hours, minutes, seconds) {
  h <- suppressWarnings(as.numeric(hours))
  m <- suppressWarnings(as.numeric(minutes))
  s <- suppressWarnings(as.numeric(seconds))

  if (is.na(h) || is.na(m) || is.na(s)) {
    return(list(errors = "Time components must be valid numbers."))
  }

  errors <- character()
  if (h < 0 || m < 0 || s < 0) {
    errors <- c(errors, "Time components cannot be negative.")
  }
  if (m > 60 || s > 60) {
    errors <- c(errors, "Minutes and seconds must be between 0 and 60.")
  }

  if (length(errors) > 0) {
    return(list(errors = errors))
  }

  total_seconds <- h * 3600 + m * 60 + s
  return(list(
    hours = h,
    minutes = m,
    seconds = s,
    total_seconds = total_seconds,
    errors = NULL
  ))
}

#' Validate 5K time inputs and other pace calculator inputs
#'
#' @param hours Numeric or character hour component
#' @param minutes Numeric or character minute component
#' @param seconds Numeric or character second component
#' @param distance Character string for interval distance
#' @param pct_faster Numeric percentage faster
#' @return A character vector of validation error messages, or NULL if valid
#' @export
validate_inputs <- function(hours, minutes, seconds, distance, pct_faster) {
  errors <- character()

  parsed_time <- parse_time_components(hours, minutes, seconds)
  if (!is.null(parsed_time$errors)) {
    errors <- c(errors, parsed_time$errors)
    return(errors)
  }

  if (parsed_time$total_seconds <= 0) {
    errors <- c(errors, "Enter a 5K time greater than 00:00:00.")
  }

  # Validate distance
  if (is.null(distance) || is.na(distance) || !(distance %in% c("100m", "200m", "400m", "800m"))) {
    errors <- c(errors, "Unsupported interval distance selected.")
  }

  # Validate pct_faster
  pct <- suppressWarnings(as.numeric(pct_faster))
  if (is.na(pct)) {
    errors <- c(errors, "Percentage faster must be a valid number.")
  } else if (pct < 0 || pct > 100) {
    errors <- c(errors, "Percentage faster must be between 0% and 100%.")
  }

  if (length(errors) == 0) {
    return(NULL)
  }
  return(errors)
}
