#' Lay out a prefix tree cut down to one path
#'
#' Each node is a prefix (an initial string), and its children extend it by
#' one symbol, so the nodes at depth d are the prefixes of length d.
#' Only the prefixes on `path` get children; every other prefix gets a stub.
#'
#' @inheritParams next_symbols
#' @param path A character vector of symbols: the string whose prefixes are
#'   drawn with their children.
#' @param kinds A named character vector giving the fill group of each kind of
#'   node, with names `expanded`, `pruned`, `leaf` and `example`.
#' @returns A list of three data frames: `nodes`, `edges` and `stubs`.
#' @noRd
prefix_tree_layout <- function(alphabet, path, distinct, kinds) {
  depth <- length(path)
  width <- length(alphabet)
  nodes <- data.frame(
    label = "empty",
    x = (width + 1) / 2,
    y = 0,
    kind = kinds[["expanded"]]
  )
  edges <- NULL
  stubs <- NULL
  parent_x <- nodes$x
  for (d in seq_len(depth)) {
    prefix <- path[seq_len(d - 1)]
    # lint-project lints R/ without loading the package, so
    # object_usage_linter cannot see next_symbols().
    # nolint start: object_usage_linter.
    symbols <- next_symbols(prefix, alphabet, distinct)
    # nolint end
    # Center the children under the full width of the alphabet.
    child_x <- seq_along(symbols) + (width - length(symbols)) / 2
    on_path <- symbols == path[d]
    kind <- if (d == depth) {
      ifelse(on_path, kinds[["example"]], kinds[["leaf"]])
    } else {
      ifelse(on_path, kinds[["expanded"]], kinds[["pruned"]])
    }
    nodes <- rbind(nodes, data.frame(
      label = paste0(paste(prefix, collapse = ""), symbols),
      x = child_x,
      y = -d,
      kind = kind
    ))
    edges <- rbind(edges, data.frame(
      x = parent_x, y = -(d - 1), xend = child_x, yend = -d
    ))
    if (d < depth) {
      stubs <- rbind(stubs, data.frame(
        x = child_x[!on_path], y = -d, xend = child_x[!on_path], yend = -d - 0.4
      ))
    }
    parent_x <- child_x[on_path]
  }
  list(nodes = nodes, edges = edges, stubs = stubs)
}
