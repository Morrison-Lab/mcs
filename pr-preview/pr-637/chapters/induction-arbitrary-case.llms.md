# Induction on Arbitrary Cases

Code

- [Show All Code](javascript:void(0))

- [Hide All Code](javascript:void(0))

- 

  ------------------------------------------------------------------------

- [View Source](javascript:void(0))

Taking an object apart instead of building it up

Published

Last modified: 2026-12-31 18:57:53 (PST)

> **NOTE:**
>
> [Theorem 1](#thm-two-coloring), the idea of its [proof](../chapters/direct-proof.llms.md#def-proof), and the advice in [Remark 1](#rem-arbitrary-case) are adapted from the [Proofs](https://opendsa-server.cs.vt.edu/OpenDSA/Books/CS3/html/Proofs.html) page of the online textbook by OpenDSA Project Contributors [\[1\]](#ref-opendsa2026cs3). The page is Copyright (c) 2012-2020 by the OpenDSA Project Contributors, and is distributed under an [MIT license](https://opendsa-server.cs.vt.edu/home/license). The wording, the exercises, their solutions, and the figure are new.

> **NOTE:**
>
> After this page, you can:
>
> - say why an inductive step must start from an arbitrary object of the larger size;
> - find the objects that a step misses when it builds up from a smaller one;
> - write a [proof by induction](../chapters/induction.llms.md#def-proof-by-induction) that removes a part, uses the [induction hypothesis](../chapters/induction.llms.md#def-proof-by-induction), and puts the part back.

# 1 Building up can miss cases

> **NOTE:**
>
> **Exercise 1 (A step that builds up)** Not every [set](../chapters/sets.llms.md#def-set) of [integers](../chapters/sets.llms.md#def-integers) is a run of consecutive integers. Here is a “[proof](../chapters/direct-proof.llms.md#def-proof)” that every set of $n \ge 1$ integers is one.
>
> - **[Base case](../chapters/induction.llms.md#def-proof-by-induction).** A set of $1$ integer is a run of length $1$.
> - **Inductive step.** Suppose every set of $k$ integers is a run of consecutive integers. Take such a run and add the next integer. The new set is a run of $k + 1$ consecutive integers.
>
> What is wrong with the inductive step?

> **NOTE:**
>
> *Solution 1*. The step has to show that *every* [set](../chapters/sets.llms.md#def-set) of $k + 1$ [integers](../chapters/sets.llms.md#def-integers) is a run. It only shows that the sets it builds are runs. For $k = 1$, it builds sets such as ${\mathopen{}\left\{1, 2\right\}\mathclose{}}$ and ${\mathopen{}\left\{5, 6\right\}\mathclose{}}$, and it never builds ${\mathopen{}\left\{1, 3\right\}\mathclose{}}$, which has $2$ integers and is not a run.
>
> A step that starts from an arbitrary set of $k + 1$ integers finds the problem. Remove the largest integer. By the [induction hypothesis](../chapters/induction.llms.md#def-proof-by-induction), the $k$ integers that are left are a run. But the integer we removed need not be the next one after them, so putting it back need not give a run.

> **NOTE:**
>
> *Remark 1* (Start from an arbitrary case of the larger size).
>
> When $P(n)$ is a claim about every object of size $n$, write the inductive step in this order:
>
> 1.  Take an arbitrary object of size $k + 1$.
> 2.  Remove a part, so that an object of size $k$ is left.
> 3.  Use the [induction hypothesis](../chapters/induction.llms.md#def-proof-by-induction) on what is left.
> 4.  Put the part back, and show that the claim holds for the whole object.
>
> A step that instead starts from an object of size $k$ and adds a part also has to show that every object of size $k + 1$ can be built in that way.

# 2 Coloring the regions between lines

> **NOTE:**
>
> **Exercise 2 (Coloring the regions between three lines)** Two crossing lines cut the plane into four regions. Each region is blue or orange, and regions that share a side have different colors. A third line, $L$, then crosses both lines at two different points. It cuts some of the regions in two, and the two pieces of a cut region have the same color.
>
> How can you fix the coloring without starting again?

> **NOTE:**
>
> *Solution 2*. In [Exercise 2](#exr-recolor-third-line), the line $L$ cuts three of the four regions in two. The two pieces of a cut region share a side on $L$, and they have the same color. To fix the coloring, swap blue and orange everywhere on one side of $L$, as in [Figure 1](#fig-recolor-third-line). The two pieces of each cut region then have different colors. Regions that share a side on one of the first two lines still have different colors, because both of them were swapped or neither was.
>
> [![Three square panels. In the first, two crossing lines make four regions, colored blue and orange so that neighbors differ. In the second, a dashed third line cuts three of the regions in two, and the two pieces of each one have the same color. In the third, the colors above the dashed line are swapped, and all seven regions differ from their neighbors.](induction-arbitrary-case_files/figure-html/recolor-third-line-plot-1.png)](induction-arbitrary-case_files/figure-html/recolor-third-line-plot-1.png "Figure 1: Coloring the regions that three lines make. Blue and orange are the two colors, and the dashed line is the third line, L.")
>
> Figure 1: Coloring the regions that three lines make. Blue and orange are the two colors, and the dashed line is the third line, $L$.
>
> Show code
>
> ``` downlit
> steps <- c("1. Without the line", "2. Put the line back", "3. Swap above it")
> cells <- seq(-0.995, 0.995, by = 0.01)
> plane <- expand.grid(x = cells, y = cells, step = steps)
>
> above_first <- plane$y > 0.8 * plane$x + 0.1
> above_second <- plane$y > -1.2 * plane$x + 0.1
> above_third <- plane$y > 0.15 * plane$x - 0.4
> swapped <- plane$step == steps[3] & above_third
> plane$color <- xor(xor(above_first, above_second), swapped)
>
> two_lines <- data.frame(slope = c(0.8, -1.2), intercept = c(0.1, 0.1))
> third_line <- data.frame(slope = 0.15, intercept = -0.4, step = steps[2:3])
>
> two_coloring_plot <- ggplot2::ggplot(plane) +
>   ggplot2::geom_raster(ggplot2::aes(x = x, y = y, fill = color)) +
>   ggplot2::geom_abline(
>     data = two_lines,
>     ggplot2::aes(slope = slope, intercept = intercept)
>   ) +
>   ggplot2::geom_abline(
>     data = third_line,
>     ggplot2::aes(slope = slope, intercept = intercept),
>     linetype = "dashed", linewidth = 0.9
>   ) +
>   ggplot2::facet_wrap(ggplot2::vars(step)) +
>   ggplot2::scale_fill_manual(
>     values = c("FALSE" = "#9AD0F0", "TRUE" = "#F0B840"), guide = "none"
>   ) +
>   ggplot2::coord_equal(expand = FALSE) +
>   ggplot2::theme_void(base_size = 11) +
>   ggplot2::theme(
>     panel.spacing = ggplot2::unit(1, "lines"),
>     strip.text = ggplot2::element_text(margin = ggplot2::margin(b = 4))
>   )
>
> two_coloring_plot
> ```

> **NOTE:**
>
> **Theorem 1 (Two colors are enough for the regions between lines)**  
>
> Let $n$ be a [non-negative integer](../chapters/sets.llms.md#def-nonnegative-integers). However $n$ different lines are drawn in the plane, each region that they cut the plane into can be given one of two colors so that no two regions that share a side have the same color. Two regions that meet only at a point do not share a side.

> **NOTE:**
>
> *Proof*. We use [induction](../chapters/induction.llms.md#def-proof-by-induction), following [Remark: The shape of a proof by induction](../chapters/induction.llms.md#rem-induction-template) with $n_0 = 0$. Let $P(n)$ be the [statement](../chapters/propositional-logic.llms.md#def-proposition) that the regions made by any $n$ different lines can be colored in this way.
>
> **[Base case](../chapters/induction.llms.md#def-proof-by-induction).** With $0$ lines the whole plane is one region, so either color works.
>
> **Inductive step.** Let $k \ge 0$ be an [integer](../chapters/sets.llms.md#def-integers), and suppose $P(k)$. Take any $k + 1$ different lines, and choose one of them, $L$. Remove $L$. By the [induction hypothesis](../chapters/induction.llms.md#def-proof-by-induction) $P(k)$, the regions made by the other $k$ lines can be colored so that no two regions that share a side have the same color.
>
> Now put $L$ back. It cuts some regions in two, and each piece keeps the color of the region it came from. Then swap the two colors everywhere on one side of $L$, and leave the other side alone.

> **NOTE:**
>
> *Proof* (continued). Let two regions share a side. That side lies on one of the $k + 1$ lines.
>
> - **The side lies on** $L$. The two regions are pieces of the same old region, on opposite sides of $L$. They had the same color, and exactly one of them was swapped, so now their colors differ.
> - **The side lies on another line.** The two regions are on the same side of $L$, and they come from two old regions that share a side, so their colors differed. Either both were swapped or neither was, so their colors still differ.
>
> So $P(k + 1)$ holds, and by [induction](../chapters/induction.llms.md#def-proof-by-induction) $P(n)$ holds for every [non-negative integer](../chapters/sets.llms.md#def-nonnegative-integers) $n$.

> **NOTE:**
>
> **Example 1 (A chessboard)** A chessboard has $7$ vertical and $7$ horizontal lines inside it. Extended in both directions, they are $14$ different lines that cut the plane into $8 \cdot 8 = 64$ regions. [Two colors are enough](#thm-two-coloring) for these regions, and the usual pattern of the board, in [Figure 2](#fig-chessboard), is one such coloring.
>
> [![An 8 by 8 grid of cells, colored blue and orange in turn, so that cells that share a side have different colors.](induction-arbitrary-case_files/figure-html/chessboard-plot-1.png)](induction-arbitrary-case_files/figure-html/chessboard-plot-1.png "Figure 2: The 64 regions of a chessboard, with blue and orange as the two colors.")
>
> Figure 2: The $64$ regions of a chessboard, with blue and orange as the two colors.
>
> Show code
>
> ``` downlit
> cells <- expand.grid(column = 1:8, row = 1:8)
> cells$color <- (cells$column + cells$row) %% 2 == 0
>
> chessboard_plot <- ggplot2::ggplot(cells) +
>   ggplot2::aes(x = column, y = row, fill = color) +
>   ggplot2::geom_tile() +
>   ggplot2::geom_vline(xintercept = 1:7 + 0.5) +
>   ggplot2::geom_hline(yintercept = 1:7 + 0.5) +
>   ggplot2::scale_fill_manual(
>     values = c("FALSE" = "#9AD0F0", "TRUE" = "#F0B840"), guide = "none"
>   ) +
>   ggplot2::coord_equal(expand = FALSE) +
>   ggplot2::theme_void()
>
> chessboard_plot
> ```

# References

\[1\]

OpenDSA Project Contributors, “CS3 data structures & algorithms.” 2026. Available: <https://opendsa-server.cs.vt.edu/OpenDSA/Books/CS3/html/>

Back to top
