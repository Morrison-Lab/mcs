#' Plot one Venn diagram with the region a rule picks shaded
#'
#' @param sets The rows of `circles` that this diagram draws.
#' @param grid A data frame of points `x` and `y` that cover the rectangle.
#' @param rule A function of the inside-each-circle data frame,
#'   as described for `panels` in `plot_venn()`.
#' @param text A data frame of labels `x`, `y` and `label`, or `NULL`.
#' @inheritParams plot_venn
#' @returns A ggplot.
#' @noRd
plot_one_venn <- function(sets, grid, rule, text, universe) {
  angles <- seq(0, 2 * pi, length.out = 200)
  inside <- lapply(seq_len(nrow(sets)), function(j) {
    (grid$x - sets$x[[j]])^2 + (grid$y - sets$y[[j]])^2 <= sets$r[[j]]^2
  })
  inside <- as.data.frame(stats::setNames(inside, sets$set))
  outlines <- do.call(rbind, lapply(seq_len(nrow(sets)), function(j) {
    data.frame(
      set = sets$set[[j]],
      x = sets$x[[j]] + sets$r[[j]] * cos(angles),
      y = sets$y[[j]] + sets$r[[j]] * sin(angles)
    )
  }))
  # a circle's name sits just above its top edge
  names_at <- data.frame(
    x = sets$x, y = sets$y + sets$r + 0.3, label = sets$set
  )
  shaded <- grid[rule(inside), , drop = FALSE]

  # lint-project lints R/ without loading the package, so object_usage_linter
  # cannot see the imported .data pronoun (as in plot_prefix_tree.R).
  # nolint start: object_usage_linter.
  venn_plot <- ggplot2::ggplot() +
    ggplot2::geom_raster(
      data = shaded,
      ggplot2::aes(x = .data$x, y = .data$y),
      fill = "#56B4E9", alpha = 0.6
    ) +
    ggplot2::annotate(
      "rect", xmin = 0, xmax = 6, ymin = 0, ymax = 4,
      fill = NA, colour = "black"
    ) +
    ggplot2::geom_path(
      data = outlines,
      ggplot2::aes(x = .data$x, y = .data$y, group = .data$set)
    ) +
    ggplot2::geom_text(
      data = names_at,
      ggplot2::aes(x = .data$x, y = .data$y, label = .data$label),
      fontface = "italic", size = 6
    ) +
    ggplot2::annotate(
      "text", x = 0.3, y = 3.7, label = universe,
      fontface = "italic", size = 6
    ) +
    ggplot2::coord_equal(xlim = c(0, 6), ylim = c(0, 4), expand = FALSE) +
    ggplot2::theme_void()

  if (!is.null(text) && nrow(text) > 0) {
    venn_plot <- venn_plot +
      ggplot2::geom_text(
        data = text,
        ggplot2::aes(x = .data$x, y = .data$y, label = .data$label),
        size = 6
      )
  }
  # nolint end
  venn_plot
}
