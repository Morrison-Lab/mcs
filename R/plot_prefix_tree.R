#' Plot a prefix tree cut down to one path
#'
#' Draws the strings counted in a counting exercise as a tree of prefixes.
#' Drawing every node is impractical (a 4-digit lock has 10 000
#' codes), so only the prefixes on `path` show their children; every other
#' prefix gets a dashed stub for the subtree left out.
#' A label at the right of each depth gives the number of prefixes there.
#'
#' The counting pages source this file and the four it calls
#' (see `chapters/_subfiles/counting/_lock-codes_sol.qmd`).
#'
#' @inheritParams prefix_tree_counts
#' @param leaf The legend's name for a full string.
#' @param example If given, the legend's name for the leaf at the end of
#'   `path` (such as "the code 0447 of the exercise"), which then gets its
#'   own fill.
#' @returns A ggplot.
#' @noRd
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

  # lint-project lints R/ without loading the package, so object_usage_linter
  # cannot see the sibling functions or the imported .data pronoun.
  # nolint start: object_usage_linter.
  layout <- prefix_tree_layout(alphabet, path, distinct, kinds)
  layout$nodes$kind <- factor(layout$nodes$kind, levels = names(fills))
  counts <- prefix_tree_counts(alphabet, path, distinct, noun)
  counts$x <- length(alphabet) + 1

  segment <- ggplot2::aes(
    x = .data$x, y = .data$y, xend = .data$xend, yend = .data$yend
  )
  ggplot2::ggplot() +
    ggplot2::geom_segment(
      data = layout$edges,
      segment,
      colour = "grey50"
    ) +
    ggplot2::geom_segment(
      data = layout$stubs,
      segment,
      colour = "grey50",
      linetype = "dashed"
    ) +
    ggplot2::geom_label(
      data = layout$nodes,
      ggplot2::aes(
        x = .data$x, y = .data$y, label = .data$label, fill = .data$kind
      ),
      size = 3.5,
      key_glyph = "rect"
    ) +
    ggplot2::geom_label(
      data = counts,
      ggplot2::aes(x = .data$x, y = .data$y, label = .data$label),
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
  # nolint end
}
