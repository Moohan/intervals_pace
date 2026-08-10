#' Format 5K time for display
#'
#' @param total_seconds Numeric total seconds for 5K
#' @return Character string formatted as HH:MM:SS or MM:SS
#' @export
format_5k_time <- function(total_seconds) {
  if (is.null(total_seconds) || is.na(total_seconds) || total_seconds <= 0) {
    return("")
  }

  t_hms <- hms::as_hms(round(total_seconds))
  if (total_seconds >= 3600) {
    return(strftime(t_hms, format = "%H:%M:%S"))
  } else {
    return(strftime(t_hms, format = "%M:%S"))
  }
}

#' Format pace for display (mins/km)
#'
#' @param seconds_per_km Numeric seconds per kilometer
#' @return Character string formatted as MM:SS mins/km
#' @export
format_pace <- function(seconds_per_km) {
  if (is.null(seconds_per_km) || is.na(seconds_per_km) || seconds_per_km <= 0) {
    return("")
  }

  t_hms <- hms::as_hms(round(seconds_per_km))
  formatted <- strftime(t_hms, format = "%M:%S")
  return(paste0(formatted, " mins/km"))
}

#' Format target interval time for display
#' If under 1 minute, shows to one decimal place with units.
#' If 1 minute or longer, rounds to nearest whole second (MM:SS).
#'
#' @param seconds Numeric target interval seconds
#' @return Character string formatted time
#' @export
format_interval_time <- function(seconds) {
  if (is.null(seconds) || is.na(seconds) || seconds <= 0) {
    return("")
  }

  if (seconds < 60) {
    return(sprintf("%.1f seconds", seconds))
  } else {
    t_hms <- hms::as_hms(round(seconds))
    return(strftime(t_hms, format = "%M:%S"))
  }
}
