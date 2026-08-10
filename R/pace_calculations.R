#' Convert time components (hours, minutes, seconds) to total seconds
#'
#' @param hours Numeric or character hour component
#' @param minutes Numeric or character minute component
#' @param seconds Numeric or character second component
#' @return Numeric total seconds
#' @export
time_to_seconds <- function(hours, minutes, seconds) {
  h <- as.numeric(hours)
  m <- as.numeric(minutes)
  s <- as.numeric(seconds)

  if (is.na(h)) h <- 0
  if (is.na(m)) m <- 0
  if (is.na(s)) s <- 0

  return(h * 3600 + m * 60 + s)
}

#' Calculate 5K pace in seconds per kilometer
#'
#' @param total_seconds Numeric total seconds for 5K
#' @return Numeric pace in seconds per km
#' @export
calculate_pace_5k <- function(total_seconds) {
  if (is.null(total_seconds) || is.na(total_seconds) || total_seconds <= 0) {
    return(NA_real_)
  }
  return(total_seconds / 5)
}

#' Get the recommended percentage faster for a given distance
#'
#' @param distance Character string of distance (e.g. "100m", "200m", "400m", "800m")
#' @return Numeric recommended percentage
#' @export
get_recommended_percentage <- function(distance) {
  if (is.null(distance) || is.na(distance)) {
    return(10)
  }

  pct <- switch(distance,
    "100m" = 15,
    "200m" = 12,
    "400m" = 10,
    "800m" = 8,
    10 # Default fallback
  )
  return(pct)
}

#' Calculate target pace in seconds per kilometer
#'
#' @param pace_5k_seconds Numeric 5K pace in seconds per km
#' @param pct_faster Numeric percentage faster (e.g. 10)
#' @return Numeric target pace in seconds per km
#' @export
calculate_target_pace <- function(pace_5k_seconds, pct_faster) {
  if (is.null(pace_5k_seconds) || is.na(pace_5k_seconds) || pace_5k_seconds <= 0) {
    return(NA_real_)
  }
  if (is.null(pct_faster) || is.na(pct_faster) || pct_faster < 0) {
    return(NA_real_)
  }

  adjust <- (pct_faster / 100) + 1
  return(pace_5k_seconds / adjust)
}

#' Calculate target interval time in seconds
#'
#' @param pace_5k_seconds Numeric 5K pace in seconds per km
#' @param pct_faster Numeric percentage faster
#' @param distance Character string of distance
#' @return Numeric target time in seconds
#' @export
calculate_target_time <- function(pace_5k_seconds, pct_faster, distance) {
  if (is.null(pace_5k_seconds) || is.na(pace_5k_seconds) || pace_5k_seconds <= 0) {
    return(NA_real_)
  }
  if (is.null(pct_faster) || is.na(pct_faster) || pct_faster < 0) {
    return(NA_real_)
  }
  if (is.null(distance) || is.na(distance)) {
    return(NA_real_)
  }

  fraction_of_km <- switch(distance,
    "100m" = 0.1,
    "200m" = 0.2,
    "400m" = 0.4,
    "800m" = 0.8,
    NA_real_
  )

  if (is.na(fraction_of_km)) {
    return(NA_real_)
  }

  target_pace_seconds <- calculate_target_pace(pace_5k_seconds, pct_faster)
  return(target_pace_seconds * fraction_of_km)
}
