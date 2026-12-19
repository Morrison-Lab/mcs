#' Plot how a recursive definition builds elements one rule at a time
#'
#' Draws each element as a box, left to right in the order the definition
#' builds them.
#' The first box comes from the base case and gets its own fill.
#' An arrow between each pair of boxes is labeled with the step the
#' recursive rule takes to build the next element from the one before.
#'
#' The Recursion page sources this file
#' (see `chapters/_subfiles/recursion/_natural-numbers-recursive_exm.qmd`).
#'
#' @param elements A character vector of the elements, in the order they
#'   are built, such as `c("0", "1", "2")`.
#' @param steps A character vector, one shorter than `elements`, of what the
#'   rule does to build each element from the one before, such as
#'   `c("add 1", "add 1")`.
#' @param more Whether to end with an arrow to "...", for a set that goes on.
#' @param parse Whether to read `elements` as plotmath, such as `"lambda"`
#'   for the empty string.
#'   Plotmath draws a Greek letter on every graphics device, where a literal
#'   one fails on the PDF device.
#' @returns A ggplot.
#' @noRd
plot_build_chain <- function(elements, steps, more = FALSE, parse = FALSE) {
  stopifnot(
    is.character(elements),
    is.character(steps),
    length(elements) >= 1,
    length(steps) == length(elements) - 1,
    is.logical(more),
    length(more) == 1,
    is.logical(parse),
    length(parse) == 1
  )
  n_elements <- length(elements)
  kinds <- c(
    "built by the base case",
    "built by the recursive rule"
  )
  fills <- c("#F9DDBF", "#CCE5F6")
  names(fills) <- kinds

  boxes <- data.frame(
    x = seq_len(n_elements),
    y = 0,
    label = elements,
    kind = factor(
      ifelse(seq_len(n_elements) == 1, kinds[1], kinds[2]),
      levels = kinds
    )
  )
  arrows <- data.frame(
    x = seq_len(n_elements - 1) + 0.3,
    xend = seq_len(n_elements - 1) + 0.7,
    label = steps
  )
  if (more) {
    # The rule keeps going, so the last arrow repeats the last step.
    last_step <- if (length(steps) > 0) steps[length(steps)] else ""
    arrows <- rbind(
      arrows,
      data.frame(
        x = n_elements + 0.3, xend = n_elements + 0.7, label = last_step
      )
    )
  }
  arrowhead <- ggplot2::arrow(length = ggplot2::unit(0.08, "inches"))
  right_end <- n_elements + if (more) 1.3 else 0.5

  # lint-project lints R/ without loading the package, so object_usage_linter
  # cannot see the imported .data pronoun.
  # nolint start: object_usage_linter.
  chain <- ggplot2::ggplot() +
    ggplot2::geom_segment(
      data = arrows,
      ggplot2::aes(x = .data$x, xend = .data$xend, y = 0, yend = 0),
      colour = "grey40",
      arrow = arrowhead
    ) +
    ggplot2::geom_text(
      data = arrows,
      ggplot2::aes(
        x = (.data$x + .data$xend) / 2, y = 0, label = .data$label
      ),
      vjust = -0.9,
      size = 3.2
    ) +
    ggplot2::geom_label(
      data = boxes,
      ggplot2::aes(
        x = .data$x, y = .data$y, label = .data$label, fill = .data$kind
      ),
      size = 3.8,
      parse = parse,
      key_glyph = "rect"
    )
  if (more) {
    chain <- chain +
      ggplot2::annotate("text", x = n_elements + 1, y = 0, label = "...")
  }
  chain +
    ggplot2::scale_fill_manual(values = fills, drop = FALSE) +
    ggplot2::scale_x_continuous(
      limits = c(0.5, right_end),
      expand = c(0, 0)
    ) +
    ggplot2::scale_y_continuous(limits = c(-0.3, 0.4)) +
    ggplot2::labs(fill = NULL) +
    ggplot2::theme_void() +
    # An opaque background keeps the black text readable in dark mode.
    ggplot2::theme(
      legend.position = "bottom",
      plot.background = ggplot2::element_rect(fill = "white", colour = NA)
    )
  # nolint end
}
