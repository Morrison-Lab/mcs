# Draws a pruned prefix tree of the strings counted in a counting exercise.
#
# Each node is a prefix (an initial string), and its children extend it by
# one symbol, so the nodes at depth d are the prefixes of length d and the
# leaves are the full strings counted.
# Drawing every node is out of the question (the lock has 10 000 codes),
# so only the prefixes on one path, `path`, show their children;
# every other prefix gets a dashed stub for the subtree left out.
# A label at the right of each depth gives the number of prefixes there.
#
# Sourced by chapters/_subfiles/counting/_lock-codes*-tree_fig.qmd;
# the path is relative to chapters/, where knitr runs a chapter's chunks.

# Mid dot, written as a code point to keep this file ASCII.
mid_dot <- intToUtf8(183)

# Counts as the notes write them: a space between thousands from 10 000 on.
format_count <- function(n) {
  ifelse(n >= 10000, formatC(n, big.mark = " ", format = "d"), as.character(n))
}

# The children of `prefix` (a character vector of symbols):
# every symbol, or with `distinct`, every symbol not already in the prefix.
next_symbols <- function(prefix, alphabet, distinct) {
  if (distinct) setdiff(alphabet, prefix) else alphabet
}

# Nodes, edges and stubs of the pruned tree, as data frames.
# `kinds` names the fill group of each kind of node.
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
    symbols <- next_symbols(prefix, alphabet, distinct)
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

# One label per depth: the number of prefixes of that length,
# as the product of the numbers of choices.
prefix_tree_counts <- function(alphabet, path, distinct, noun) {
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
}

# `noun` names the full strings in the count labels, and `leaf` in the legend.
# `example`, if given, names the leaf at the end of `path`
# (such as "the code 0447 of the exercise"), which then gets its own fill.
plot_prefix_tree <- function(alphabet, path, distinct = FALSE,
                             noun = "codes", leaf = "a full code (leaf)",
                             example = NULL) {
  kinds <- c(
    expanded = "a prefix whose children are drawn",
    pruned = "a prefix whose children are left out",
    leaf = leaf,
    example = if (is.null(example)) leaf else example
  )
  fills <- c("#CCE5F6", "#E6E6E6", "#F9DDBF", "#F2B880")
  names(fills) <- kinds
  fills <- fills[!duplicated(names(fills))]

  layout <- prefix_tree_layout(alphabet, path, distinct, kinds)
  layout$nodes$kind <- factor(layout$nodes$kind, levels = names(fills))
  counts <- prefix_tree_counts(alphabet, path, distinct, noun)
  counts$x <- length(alphabet) + 1

  ggplot2::ggplot() +
    ggplot2::geom_segment(
      data = layout$edges,
      ggplot2::aes(x = x, y = y, xend = xend, yend = yend),
      colour = "grey50"
    ) +
    ggplot2::geom_segment(
      data = layout$stubs,
      ggplot2::aes(x = x, y = y, xend = xend, yend = yend),
      colour = "grey50",
      linetype = "dashed"
    ) +
    ggplot2::geom_label(
      data = layout$nodes,
      ggplot2::aes(x = x, y = y, label = label, fill = kind),
      size = 3.5,
      key_glyph = "rect"
    ) +
    ggplot2::geom_label(
      data = counts,
      ggplot2::aes(x = x, y = y, label = label),
      hjust = 0,
      size = 3.5,
      fill = "white"
    ) +
    ggplot2::scale_fill_manual(values = fills) +
    ggplot2::scale_x_continuous(
      limits = c(0.5, length(alphabet) + 5),
      expand = c(0, 0)
    ) +
    ggplot2::labs(fill = NULL) +
    ggplot2::guides(fill = ggplot2::guide_legend(nrow = 2)) +
    ggplot2::theme_void() +
    # An opaque background keeps the black text readable in dark mode.
    ggplot2::theme(
      legend.position = "bottom",
      plot.background = ggplot2::element_rect(fill = "white", colour = NA)
    )
}
