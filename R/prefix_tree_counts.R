#' Count the prefixes at each depth of a prefix tree
#'
#' Gives one label per depth: the number of prefixes of that length, as the
#' product of the numbers of choices, such as `10 * 9 = 90 prefixes` with a
#' mid dot for the product.
#'
#' @inheritParams prefix_tree_layout
#' @param noun The word for the full strings, used at the last depth.
#' @returns A data frame with columns `label` and `y`.
#' @noRd
prefix_tree_counts <- function(alphabet, path, distinct, noun) {
  # Mid dot, written as a code point to keep this file ASCII.
  mid_dot <- intToUtf8(183)
  # lint-project lints R/ without loading the package, so object_usage_linter
  # cannot see next_symbols() and format_count().
  # nolint start: object_usage_linter.
  depth <- length(path)
  choices <- vapply(
    seq_len(depth),
    function(d) {
      length(next_symbols(path[seq_len(d - 1)], alphabet, distinct))
    },
    integer(1)
  )
  totals <- cumprod(choices)
  products <- vapply(
    seq_len(depth),
    function(d) {
      paste(choices[seq_len(d)], collapse = paste0(" ", mid_dot, " "))
    },
    character(1)
  )
  nouns <- ifelse(seq_len(depth) == depth, noun, "prefixes")
  data.frame(
    label = ifelse(
      seq_len(depth) == 1,
      paste(totals, nouns),
      paste(products, "=", format_count(totals), nouns)
    ),
    y = -seq_len(depth)
  )
  # nolint end
}
