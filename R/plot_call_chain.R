#' Plot the chain of calls a recursive algorithm makes
#'
#' Draws each call as a box, left to right in the order the calls are made.
#' An arrow above each pair of boxes shows one call making the next,
#' and an arrow below shows the value the later call returns to the earlier one.
#' The last call answers directly (the base case) and gets its own fill.
#' An arrow out of the first box shows the answer of the whole computation.
#'
#' The Recursion page sources this file
#' (see `chapters/_subfiles/recursion/_digit-count-calls_exm.qmd`).
#'
#' @param calls A character vector of the calls, in the order they are made,
#'   such as `c("d(2026)", "d(202)")`.
#' @param returns A character vector, as long as `calls`, of what each call
#'   returns, such as `c("2", "1")`.
#' @param base The legend's name for the last call.
#' @param legend_rows The number of rows of the legend:
#'   2 fits a narrow figure.
#' @returns A ggplot.
#' @noRd
plot_call_chain <- function(calls, returns,
                            base = "a call that answers directly (base case)",
                            legend_rows = 1) {
  stopifnot(
    is.character(calls),
    is.character(returns),
    length(calls) >= 1,
    length(returns) == length(calls)
  )
  n_calls <- length(calls)
  kinds <- c("a call that makes a recursive call", base)
  fills <- c("#CCE5F6", "#F9DDBF")
  names(fills) <- kinds

  boxes <- data.frame(
    x = seq_len(n_calls),
    y = 0,
    label = calls,
    kind = factor(
      ifelse(seq_len(n_calls) == n_calls, base, kinds[1]),
      levels = kinds
    )
  )
  # box i returns to box i - 1; box 1 returns the answer out to the left
  returned <- data.frame(
    x = seq_len(n_calls) - 0.67,
    xend = seq_len(n_calls) - 0.33,
    y = -0.25,
    label = paste("returns", returns)
  )
  made <- data.frame(
    x = seq_len(n_calls - 1) + 0.33,
    xend = seq_len(n_calls - 1) + 0.67,
    y = 0.25,
    label = rep("calls", n_calls - 1)
  )
  arrowhead <- ggplot2::arrow(length = ggplot2::unit(0.08, "inches"))

  # lint-project lints R/ without loading the package, so object_usage_linter
  # cannot see the imported .data pronoun.
  # nolint start: object_usage_linter.
  ggplot2::ggplot() +
    ggplot2::geom_segment(
      data = made,
      ggplot2::aes(
        x = .data$x, xend = .data$xend, y = .data$y, yend = .data$y
      ),
      colour = "grey40",
      arrow = arrowhead
    ) +
    ggplot2::geom_text(
      data = made,
      ggplot2::aes(
        x = (.data$x + .data$xend) / 2, y = .data$y, label = .data$label
      ),
      vjust = -0.6,
      size = 3.2
    ) +
    ggplot2::geom_segment(
      data = returned,
      ggplot2::aes(
        x = .data$xend, xend = .data$x, y = .data$y, yend = .data$y
      ),
      colour = "#B35806",
      arrow = arrowhead
    ) +
    ggplot2::geom_text(
      data = returned,
      ggplot2::aes(
        x = (.data$x + .data$xend) / 2, y = .data$y, label = .data$label
      ),
      vjust = 1.6,
      size = 3.2,
      colour = "#B35806"
    ) +
    ggplot2::geom_label(
      data = boxes,
      ggplot2::aes(
        x = .data$x, y = .data$y, label = .data$label, fill = .data$kind
      ),
      size = 3.8,
      key_glyph = "rect"
    ) +
    ggplot2::scale_fill_manual(values = fills, drop = FALSE) +
    ggplot2::scale_x_continuous(
      limits = c(-0.1, n_calls + 0.5),
      expand = c(0, 0)
    ) +
    ggplot2::scale_y_continuous(limits = c(-0.6, 0.6)) +
    ggplot2::labs(fill = NULL) +
    ggplot2::guides(fill = ggplot2::guide_legend(nrow = legend_rows)) +
    ggplot2::theme_void() +
    # An opaque background keeps the black text readable in dark mode.
    ggplot2::theme(
      legend.position = "bottom",
      plot.background = ggplot2::element_rect(fill = "white", colour = NA)
    )
  # nolint end
}
