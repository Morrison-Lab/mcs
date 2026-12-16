#' The symbols that can extend a prefix
#'
#' @param prefix A character vector of symbols: the prefix so far.
#' @param alphabet A character vector of every symbol.
#' @param distinct Whether a symbol may appear at most once in a string.
#' @returns Every symbol of `alphabet`, or with `distinct`, every symbol not
#'   already in `prefix`.
#' @noRd
next_symbols <- function(prefix, alphabet, distinct) {
  if (distinct) setdiff(alphabet, prefix) else alphabet
}
