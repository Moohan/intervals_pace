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

  # Parse hours, minutes, seconds suppressing NA coercion warnings
  h <- suppressWarnings(as.numeric(hours))
  m <- suppressWarnings(as.numeric(minutes))
  s <- suppressWarnings(as.numeric(seconds))

  if (is.na(h) || is.na(m) || is.na(s)) {
    errors <- c(errors, "Time components must be valid numbers.")
    return(errors)
  }

  if (h < 0 || m < 0 || s < 0) {
    errors <- c(errors, "Time components cannot be negative.")
  }

  if (m > 60 || s > 60) {
    errors <- c(errors, "Minutes and seconds must be between 0 and 60.")
  }

  total_secs <- h * 3600 + m * 60 + s
  if (length(errors) == 0 && total_secs <= 0) {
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
