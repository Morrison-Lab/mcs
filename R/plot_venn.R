#' Plot Venn diagrams with chosen regions shaded
#'
#' Draws one panel per entry of `panels`, each a rectangle for the universal
#' set with circles for its subsets, and shades in each panel the points its
#' rule picks.
#' Two panels that shade the same region show that two set expressions are
#' equal, as in De Morgan's laws.
#'
#' The Venn examples of the Set Proofs page source this file
#' (see `chapters/_subfiles/set-proofs/_de-morgan-venn_exm.qmd`).
#'
#' @param circles A data frame with one row per circle:
#'   `set` (its name, which also labels the circle), the center `x` and `y`,
#'   and the radius `r`.
#'   An optional `panel` column names the panel a circle belongs to;
#'   without it, every panel draws every circle.
#'   The universal set is the rectangle from 0 to 6 across and 0 to 4 up.
#' @param panels A named list of functions, one per panel, in order.
#'   Each takes a data frame with one logical column per set of that panel,
#'   named as in `circles`, that says whether a point is inside that circle,
#'   and returns a logical vector: `TRUE` where the panel is shaded.
#'   The names title the panels.
#' @param labels A data frame of text, such as the elements of each region,
#'   with columns `x`, `y` and `label`,
#'   and an optional `panel` column as for `circles`.
#' @param universe The name written in the corner of the rectangle.
#' @param ncol The number of panels in each row.
#' @returns A ggplot.
#' @noRd
plot_venn <- function(circles, panels, labels = NULL, universe = "S",
                      ncol = length(panels)) {
  titles <- factor(names(panels), levels = names(panels))
  # the rows of a data frame that belong to one panel
  in_panel <- function(rows, title) {
    if (is.null(rows$panel)) {
      return(rows)
    }
    rows[rows$panel == title, setdiff(names(rows), "panel"), drop = FALSE]
  }
  grid <- expand.grid(
    x = seq(0.01, 5.99, length.out = 300),
    y = seq(0.01, 3.99, length.out = 200)
  )
  angles <- seq(0, 2 * pi, length.out = 200)

  layers <- lapply(seq_along(panels), function(i) {
    sets <- in_panel(circles, names(panels)[[i]])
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
      x = sets$x, y = sets$y + sets$r + 0.2, label = sets$set
    )
    text <- if (is.null(labels)) NULL else in_panel(labels, names(panels)[[i]])
    list(
      shaded = grid[panels[[i]](inside), , drop = FALSE],
      outlines = outlines,
      names_at = names_at,
      text = text
    )
  })
  # stack one part of every panel, with a panel column for the facets
  stack <- function(part) {
    do.call(rbind, lapply(seq_along(layers), function(i) {
      rows <- layers[[i]][[part]]
      if (is.null(rows) || nrow(rows) == 0) {
        return(NULL)
      }
      cbind(rows, panel = titles[[i]])
    }))
  }

  # lint-project lints R/ without loading the package, so object_usage_linter
  # cannot see the imported .data pronoun (as in plot_prefix_tree.R).
  # nolint start: object_usage_linter.
  venn_plot <- ggplot2::ggplot() +
    ggplot2::geom_raster(
      data = stack("shaded"),
      ggplot2::aes(x = .data$x, y = .data$y),
      fill = "#56B4E9", alpha = 0.6
    ) +
    ggplot2::annotate(
      "rect", xmin = 0, xmax = 6, ymin = 0, ymax = 4,
      fill = NA, colour = "black"
    ) +
    ggplot2::geom_path(
      data = stack("outlines"),
      ggplot2::aes(x = .data$x, y = .data$y, group = .data$set)
    ) +
    ggplot2::geom_text(
      data = stack("names_at"),
      ggplot2::aes(x = .data$x, y = .data$y, label = .data$label),
      fontface = "italic", size = 5
    ) +
    ggplot2::annotate(
      "text", x = 0.25, y = 3.75, label = universe,
      fontface = "italic", size = 5
    ) +
    ggplot2::facet_wrap(ggplot2::vars(.data$panel), ncol = ncol, drop = FALSE) +
    ggplot2::coord_equal(xlim = c(0, 6), ylim = c(0, 4), expand = FALSE) +
    ggplot2::theme_void(base_size = 14) +
    ggplot2::theme(
      strip.text = ggplot2::element_text(margin = ggplot2::margin(b = 4))
    )

  text <- stack("text")
  if (!is.null(text)) {
    venn_plot <- venn_plot +
      ggplot2::geom_text(
        data = text,
        ggplot2::aes(x = .data$x, y = .data$y, label = .data$label),
        size = 5
      )
  }
  # nolint end
  venn_plot
}
