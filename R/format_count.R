#' Format a count as the notes write it
#'
#' Puts a space between the thousands from 10 000 on, and leaves smaller
#' counts as they are.
#'
#' @param n A whole number, or a vector of them.
#' @returns A character vector.
#' @noRd
format_count <- function(n) {
  ifelse(n >= 10000, formatC(n, big.mark = " ", format = "d"), as.character(n))
}
