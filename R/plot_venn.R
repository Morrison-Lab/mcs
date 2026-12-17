#' Plot Venn diagrams with chosen regions shaded
#'
#' Draws one Venn diagram per entry of `panels`, each a rectangle for the
#' universal set with circles for its subsets, and shades in each diagram the
#' points its rule picks.
#' Two diagrams that shade the same region show that two set expressions are
#' equal, as in De Morgan's laws.
#' Each diagram is its own plot, so a chunk that prints them all can show them
#' as the labeled subfigures of one figure (`fig-subcap` and `layout-ncol`).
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
#'   The names match the `panel` columns of `circles` and `labels`.
#' @param labels A data frame of text, such as the elements of each region,
#'   with columns `x`, `y` and `label`,
#'   and an optional `panel` column as for `circles`.
#' @param universe The name written in the corner of the rectangle.
#' @returns A list of ggplots, one per panel, named as `panels`.
#' @noRd
plot_venn <- function(circles, panels, labels = NULL, universe = "S") {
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
  plots <- lapply(names(panels), function(title) {
    sets <- in_panel(circles, title)
    text <- if (is.null(labels)) NULL else in_panel(labels, title)
    # lint-project lints R/ without loading the package, so it cannot see
    # plot_one_venn() in R/plot_one_venn.R
    # nolint start: object_usage_linter.
    plot_one_venn(sets, grid, panels[[title]], text, universe)
    # nolint end
  })
  stats::setNames(plots, names(panels))
}
