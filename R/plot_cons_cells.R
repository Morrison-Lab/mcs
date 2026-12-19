#' Plot a box-and-pointer diagram of cons cells
#'
#' Draws each cons cell as two boxes side by side:
#' the left box holds the cell's first element,
#' and the right box holds an arrow to the cell that is its rest,
#' or a slash when its rest is the empty list.
#' Named pointers, such as `L`, are labels with an arrow to a cell.
#'
#' The Recursion page sources this file
#' (see `chapters/_subfiles/recursion/_first-rest-cells_exm.qmd`).
#'
#' @param cells A data frame with one row per cell and the columns
#'   `x` and `y` (where the cell is drawn: the line between its two boxes),
#'   `value` (a character label for its first element),
#'   `rest` (the row number of the cell its rest points to, or `NA` for
#'   the empty list), and `kind` (a character label for the cell's fill).
#' @param pointers A data frame with one row per named pointer and the
#'   columns `label`, `to` (the row number of the cell it points to), and
#'   `side` (`"left"`, `"top"` or `"bottom"`: where the arrow enters the
#'   cell's left box).
#' @param fills A named character vector of fill colors, one per `kind`.
#' @returns A ggplot.
#' @noRd
plot_cons_cells <- function(cells, pointers, fills) {
  stopifnot(
    is.data.frame(cells),
    all(c("x", "y", "value", "rest", "kind") %in% names(cells)),
    is.data.frame(pointers),
    all(c("label", "to", "side") %in% names(pointers)),
    all(pointers$side %in% c("left", "top", "bottom")),
    all(cells$kind %in% names(fills))
  )
  half <- 0.5
  box_height <- 0.5

  boxes <- rbind(
    data.frame(
      xmin = cells$x - half, xmax = cells$x,
      y = cells$y, kind = cells$kind
    ),
    data.frame(
      xmin = cells$x, xmax = cells$x + half,
      y = cells$y, kind = cells$kind
    )
  )
  boxes$kind <- factor(boxes$kind, levels = names(fills))

  has_rest <- !is.na(cells$rest)
  links <- data.frame(
    x = cells$x[has_rest] + half / 2,
    y = cells$y[has_rest],
    xend = cells$x[cells$rest[has_rest]] - half,
    yend = cells$y[cells$rest[has_rest]]
  )
  ends <- data.frame(
    x = cells$x[!has_rest] + 0.05,
    xend = cells$x[!has_rest] + half - 0.05,
    y = cells$y[!has_rest] - box_height / 2 + 0.05,
    yend = cells$y[!has_rest] + box_height / 2 - 0.05
  )

  target_x <- cells$x[pointers$to] - half / 2
  target_y <- cells$y[pointers$to]
  offset <- 0.45
  pointer_arrows <- data.frame(
    label = pointers$label,
    xend = ifelse(
      pointers$side == "left", cells$x[pointers$to] - half, target_x
    ),
    yend = target_y + ifelse(
      pointers$side == "top", box_height / 2,
      ifelse(pointers$side == "bottom", -box_height / 2, 0)
    )
  )
  pointer_arrows$x <- pointer_arrows$xend -
    ifelse(pointers$side == "left", offset, 0)
  pointer_arrows$y <- pointer_arrows$yend + ifelse(
    pointers$side == "top", offset,
    ifelse(pointers$side == "bottom", -offset, 0)
  )
  pointer_arrows$hjust <- ifelse(pointers$side == "left", 1.1, 0.5)
  pointer_arrows$vjust <- ifelse(
    pointers$side == "top", -0.3,
    ifelse(pointers$side == "bottom", 1.3, 0.5)
  )

  arrowhead <- ggplot2::arrow(length = ggplot2::unit(0.08, "inches"))

  # lint-project lints R/ without loading the package, so object_usage_linter
  # cannot see the imported .data pronoun.
  # nolint start: object_usage_linter.
  ggplot2::ggplot() +
    ggplot2::geom_rect(
      data = boxes,
      ggplot2::aes(
        xmin = .data$xmin, xmax = .data$xmax,
        ymin = .data$y - box_height / 2, ymax = .data$y + box_height / 2,
        fill = .data$kind
      ),
      colour = "black"
    ) +
    ggplot2::geom_text(
      data = cells,
      ggplot2::aes(x = .data$x - half / 2, y = .data$y, label = .data$value),
      size = 3.8
    ) +
    ggplot2::geom_point(
      data = links,
      ggplot2::aes(x = .data$x, y = .data$y),
      size = 1.2
    ) +
    ggplot2::geom_segment(
      data = links,
      ggplot2::aes(
        x = .data$x, y = .data$y, xend = .data$xend, yend = .data$yend
      ),
      arrow = arrowhead
    ) +
    ggplot2::geom_segment(
      data = ends,
      ggplot2::aes(
        x = .data$x, y = .data$y, xend = .data$xend, yend = .data$yend
      )
    ) +
    ggplot2::geom_segment(
      data = pointer_arrows,
      ggplot2::aes(
        x = .data$x, y = .data$y, xend = .data$xend, yend = .data$yend
      ),
      colour = "grey40",
      arrow = arrowhead
    ) +
    ggplot2::geom_text(
      data = pointer_arrows,
      ggplot2::aes(
        x = .data$x, y = .data$y, label = .data$label,
        hjust = .data$hjust, vjust = .data$vjust
      ),
      family = "mono",
      size = 3.5
    ) +
    ggplot2::scale_fill_manual(values = fills, drop = FALSE) +
    ggplot2::coord_equal(clip = "off") +
    ggplot2::labs(fill = NULL) +
    ggplot2::theme_void() +
    # An opaque background keeps the black text readable in dark mode.
    ggplot2::theme(
      legend.position = if (length(fills) > 1) "bottom" else "none",
      plot.background = ggplot2::element_rect(fill = "white", colour = NA),
      plot.margin = ggplot2::margin(10, 40, 10, 60)
    )
  # nolint end
}
