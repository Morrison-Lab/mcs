# Functions

Code

Functions, their domains, images, inverses and compositions, and operations

Published

Last modified: 2026-12-11 00:28:06 (PST)

> **NOTE:**
>
> These definitions were taught in the Functional Programming and Relations chapters, which moved to [*Introduction to Functional Programming*](https://morrison-lab.github.io/ifp/) and [*Discrete Structures for Computing*](https://morrison-lab.github.io/dsc/) on 2026-12-08. They stay here, with the same ids, because the other chapters and the lab’s other notes cite them. Expressions, parse trees and algorithms are in the [Expressions and Algorithms](../chapters/expressions-algorithms.llms.md) chapter.

# 1 Functions, arguments and values

> **NOTE:**
>
> **Definition 1 (Function, map, mapping, transformation)** A **[function](https://en.wiktionary.org/wiki/function)** $f$ from a set $A$ to a set $B$, ([Wikipedia contributors 2026f](#ref-wikipedia_function_mathematics)) written $f : A \to B$, [assigns](#rem-function-as-set-of-pairs) to each element $a \in A$ exactly one element $f(a) \in B$.
>
> A function is also called a **[map](https://en.wiktionary.org/wiki/map)** (or **[mapping](https://en.wiktionary.org/wiki/mapping)**) or a **[transformation](https://en.wiktionary.org/wiki/transformation)**; on this site the three words mean the same thing, although some authors reserve “transformation” for a function from a set to itself. We also say that $f$ **maps** each $a \in A$ to $f(a)$.

> **NOTE:**
>
> **Example 1 (Doubling a die roll)** The rule $f(a) = 2a$ defines a function $f : {\mathopen{}\left\{1, 2, 3, 4, 5, 6\right\}\mathclose{}} \to \mathbb{R}$, because it assigns exactly one real number to each possible roll; for example, $f(3) = 6$. A rule that assigned both $2$ and $-2$ to the roll $1$ would not be a function, because a function assigns exactly one value to each element.

> **NOTE:**
>
> **Definition 2 (Argument, input)** An **[argument](https://en.wiktionary.org/wiki/argument)** (or **[input](https://en.wiktionary.org/wiki/input)**) of a [function](#def-function) $f : A \to B$ is an element $a \in A$ that $f$ is applied to.

> **NOTE:**
>
> **Example 2 (Arguments of doubling a die roll)** For the function $f(a) = 2a$ in [Example 1](#exm-function), the roll $3$ is an argument of $f$, because $f$ can be applied to it. The number $7$ is not an argument of $f$, because it is not an element of ${\mathopen{}\left\{1, 2, 3, 4, 5, 6\right\}\mathclose{}}$.

> **NOTE:**
>
> **Definition 3 (Value, output)** The **[value](https://en.wiktionary.org/wiki/value)** (or **[output](https://en.wiktionary.org/wiki/output)**) of a [function](#def-function) $f : A \to B$ at an [argument](#def-argument) $a \in A$ is the element $f(a) \in B$ that $f$ [assigns](#rem-function-as-set-of-pairs) to $a$.

> **NOTE:**
>
> **Example 3 (Values of doubling a die roll)** For the function $f(a) = 2a$ in [Example 1](#exm-function), the value of $f$ at the argument $3$ is $f(3) = 6$, and the value at the argument $5$ is $f(5) = 10$.

> **NOTE:**
>
> *Remark 1* (Functions in programs). Programming languages use the word “function” too, for a named piece of code that runs when it is applied to [arguments](#def-argument). Such a function need not be a [function](#def-function) in the sense above: it can change something outside itself, such as a variable or the screen, return different [values](#def-value) for the same arguments, or never return a value at all. [*Multilingual Functional Programming*](https://morrison-lab.github.io/ifp/chapters/writing-functions.html) defines a function in a program, and says when one computes a function in the sense above.

> **NOTE:**
>
> **Definition 4 (Operator)** An **[operator](https://en.wiktionary.org/wiki/operator)** ([Wikipedia contributors 2026m](#ref-wikipedia_operator_mathematics)) is a [function](#def-function) whose [arguments](#def-argument) and [values](#def-value) are both functions or both vectors.

> **NOTE:**
>
> **Example 4 (The derivative as an operator)** Let $D$ [map](#def-function) each differentiable function $f : \mathbb{R}\to \mathbb{R}$ to its derivative function $D f = f'$. Then $D$ is an operator, because its arguments and its values are functions. For example, $D$ maps $f(x) = x^2$ to the function $(D f)(x) = 2x$ ([Figure 1](#fig-derivative-operator)).

Show code

``` downlit
x_grid <- seq(-2, 2, length.out = 201)
operator_data <- rbind(
  data.frame(x = x_grid, value = x_grid^2, curve = "f(x) = x^2"),
  data.frame(x = x_grid, value = 2 * x_grid, curve = "(D f)(x) = 2x")
)

derivative_operator_plot <- ggplot2::ggplot(
  operator_data,
  ggplot2::aes(x = x, y = value, colour = curve, linetype = curve)
) +
  ggplot2::geom_line() +
  ggplot2::scale_colour_manual(
    values = c("f(x) = x^2" = "#0072B2", "(D f)(x) = 2x" = "#D55E00")
  ) +
  ggplot2::scale_linetype_manual(
    values = c("f(x) = x^2" = "solid", "(D f)(x) = 2x" = "dashed")
  ) +
  ggplot2::labs(x = "x", y = "Value", colour = NULL, linetype = NULL) +
  ggplot2::theme_minimal()

if (knitr::is_html_output()) {
  htmltools::div(
    role = "img",
    `aria-label` = fig_alt,
    plotly::ggplotly(derivative_operator_plot)
  )
} else {
  derivative_operator_plot
}
```

Figure 1: The derivative operator $D$ of [Example 4](#exm-operator) maps the function $f(x) = x^2$ (solid) to the function $(D f)(x) = 2x$ (dashed): one whole function in, one whole function out.

> **NOTE:**
>
> *Remark 2* (Other uses of “operator”). Some authors call every function an operator, and others reserve the word for functions whose domain and codomain are the same set, as in the [linear operator](https://morrison-lab.github.io/mds/linear-algebra-linear-maps.html#def-linear-operator).

> **NOTE:**
>
> **Definition 5 (Functional)** A **[functional](https://en.wiktionary.org/wiki/functional)** ([Wikipedia contributors 2026g](#ref-wikipedia_functional_mathematics)) is a [function](#def-function) whose [arguments](#def-argument) are functions or vectors and whose [values](#def-value) are real numbers.

> **NOTE:**
>
> **Example 5 (Evaluation, integration and expectation as functionals)**  
>
> - Evaluation at $0$ [maps](#def-function) each function $f : \mathbb{R}\to \mathbb{R}$ to the number $f(0)$.
> - The definite integral maps each continuous function $f : [0, 1] \to \mathbb{R}$ to the number $\int_0^1 f(x)\,dx$. For $f(x) = x^2$, the value is $\frac{1}{3}$ ([Figure 2](#fig-functionals)).
> - The [expectation](https://morrison-lab.github.io/pds/expectation.html#def-expectation) maps each random variable, which is a function, to a real number, its population mean.
> - Summing the entries maps each vector $\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{x}}\vphantom{x}}\in \mathbb{R}^n$ to the number $\sum_{i=1}^n x_i$.
>
> Each takes a function or a vector as its argument and returns a number, so each is a functional. The derivative operator in [Example 4](#exm-operator) is not a functional, because its values are functions, not numbers.

Show code

``` downlit
curve_data <- data.frame(x = seq(0, 1, length.out = 101))
curve_data$value <- curve_data$x^2
evaluation_point <- data.frame(x = 0, value = 0, label = "f(0) = 0")

functionals_plot <- ggplot2::ggplot(
  curve_data,
  ggplot2::aes(x = x, y = value)
) +
  ggplot2::geom_area(fill = "#56B4E9", alpha = 0.4) +
  ggplot2::geom_line(colour = "#0072B2") +
  ggplot2::geom_point(data = evaluation_point, size = 3) +
  ggplot2::geom_text(
    data = evaluation_point,
    ggplot2::aes(label = label),
    nudge_x = 0.12,
    nudge_y = 0.08
  ) +
  ggplot2::annotate("text", x = 0.75, y = 0.15, label = "area = 1/3") +
  ggplot2::labs(x = "x", y = "f(x) = x^2") +
  ggplot2::theme_minimal()

if (knitr::is_html_output()) {
  htmltools::div(
    role = "img",
    `aria-label` = fig_alt,
    plotly::ggplotly(functionals_plot)
  )
} else {
  functionals_plot
}
```

Figure 2: Two functionals from [Example 5](#exm-functional) applied to $f(x) = x^2$ on $[0, 1]$: evaluation at $0$ maps $f$ to the height $f(0) = 0$ of the marked point, and the definite integral maps $f$ to the shaded area $\frac{1}{3}$. Each maps the whole function to one number.

> **NOTE:**
>
> **Definition 6 (Elementwise application of a function to a vector)** Let $f : A \to B$ be a function ([definition](#def-function)), and let $\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{x}}\vphantom{x}}= {\mathopen{}\left(x_1, x_2, \ldots, x_n\right)\mathclose{}}^{\top}$ be a vector whose entries all lie in $A$. The **elementwise application** of $f$ to $\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{x}}\vphantom{x}}$, written $f^{\odot}(\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{x}}\vphantom{x}})$, is the vector of the values of $f$ at the entries of $\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{x}}\vphantom{x}}$:
>
> $$f^{\odot}(\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{x}}\vphantom{x}}) = {\mathopen{}\left(f(x_1), f(x_2), \ldots, f(x_n)\right)\mathclose{}}^{\top}.$$
>
> It is a function $f^{\odot} : A^n \to B^n$, where $A^n$ is the $n$-fold Cartesian product of $A$ with itself ([definition](../chapters/sets.llms.md#def-cartesian-product)).

> **NOTE:**
>
> **Example 6 (The exponential and logistic functions applied to a vector)** Let $\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{x}}\vphantom{x}}= {\mathopen{}\left(-1, 0, 2\right)\mathclose{}}^{\top}$. With $\operatorname{exp}(t) = e^t$ and the logistic function $\operatorname{expit}(t) = \frac{1}{1 + e^{-t}}$,
>
> $$\begin{aligned}
> \operatorname{exp}^{\odot}(\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{x}}\vphantom{x}}) &= {\mathopen{}\left(e^{-1}, e^{0}, e^{2}\right)\mathclose{}}^{\top}, \\
> \operatorname{expit}^{\odot}(\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{x}}\vphantom{x}}) &= {\mathopen{}\left(\operatorname{expit}(-1), \operatorname{expit}(0), \operatorname{expit}(2)\right)\mathclose{}}^{\top}.
> \end{aligned}$$
>
> The code evaluates both, using R’s [`exp()`](https://rdrr.io/r/base/Log.html) and [`plogis()`](https://rdrr.io/r/stats/Logistic.html), which apply to a vector entry by entry.
>
> ``` downlit
> x <- c(-1, 0, 2)
> exp_x <- exp(x)
> expit_x <- plogis(x)
> exp_x
> #> [1] 0.3678794 1.0000000 7.3890561
> expit_x
> #> [1] 0.2689414 0.5000000 0.8807971
> ```
>
> So $\operatorname{exp}^{\odot}(\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{x}}\vphantom{x}}) \approx$ (0.3679, 1, 7.3891) and $\operatorname{expit}^{\odot}(\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{x}}\vphantom{x}}) \approx$ (0.2689, 0.5, 0.8808). Each entry of the output depends only on the entry of $\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{x}}\vphantom{x}}$ in the same position.

> **NOTE:**
>
> *Remark 3* (Notation and software for elementwise application).
>
> - The superscript $\odot$ keeps $f^{\odot}$ apart from $f$ itself. Where a function $f$ takes a whole vector as its argument, as in the multivariable calculus of [vector calculus](https://morrison-lab.github.io/vcods/vector-calculus.html), $f(\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{x}}\vphantom{x}})$ means $f$ evaluated at the vector, which is generally not the vector of its values at the entries.
> - If $f$ has parameters, as in $f_{\mathord{\smash[b]{\underset{\raise.3ex\hbox{$\scriptstyle\sim$}}{\beta}}\vphantom{\beta}}}$, the same parameters are used at every entry.
> - Software usually applies a scalar function to a vector this way, without a special symbol: R and NumPy evaluate `exp(x)` entry by entry. The matrix exponential of a square matrix is a different function from $\operatorname{exp}^{\odot}$.

# 2 Domains, images and ranges

> **NOTE:**
>
> **Definition 7 (Relation)** A **[relation](https://en.wiktionary.org/wiki/relation)** $\sim$ on a set $S$ ([Wikipedia contributors 2026a](#ref-wikipedia_binary_relation)) is a rule that, for each [ordered pair](../chapters/sets.llms.md#def-ordered-pair) of elements $a, b \in S$, says whether $a \sim b$ holds (“$a$ is related to $b$”).

> **NOTE:**
>
> **Example 7 (Relations on the real numbers)** $=$, $<$ and $\le$ are relations on $\mathbb{R}$. For $<$, the pair $(2, 5)$ is related, since $2 < 5$, but the pair $(5, 2)$ is not, since $5 < 2$ is false: the order of the pair matters.

> **NOTE:**
>
> **Definition 8 (Domain)** The **[domain](https://en.wiktionary.org/wiki/domain)** ([Wikipedia contributors 2026d](#ref-wikipedia_domain_of_a_function)) of a [function](#def-function) $f : A \to B$ is the set $A$ of elements that $f$ assigns values to.

> **NOTE:**
>
> **Definition 9 (Codomain)** The **[codomain](https://en.wiktionary.org/wiki/codomain)** ([Wikipedia contributors 2026c](#ref-wikipedia_codomain)) of a [function](#def-function) $f : A \to B$ is the set $B$ that its values are required to lie in.

> **NOTE:**
>
> **Definition 10 (Graph of a function)** The **graph** ([Wikipedia contributors 2026h](#ref-wikipedia_graph_of_a_function)) of a [function](#def-function) $f : A \to B$ is the set of [ordered pairs](../chapters/sets.llms.md#def-ordered-pair) $(a, f(a))$, one for each element $a$ of its domain:
>
> $${\mathopen{}\left\{(a, f(a)) : a \in A\right\}\mathclose{}}$$

> **NOTE:**
>
> **Example 8 (The graph of a function on three points)** Let $f : {\mathopen{}\left\{-1, 0, 2\right\}\mathclose{}} \to \mathbb{R}$ with $f(a) = a^2$. Then $f(-1) = 1$, $f(0) = 0$, and $f(2) = 4$, so the graph of $f$ is ${\mathopen{}\left\{(-1, 1), (0, 0), (2, 4)\right\}\mathclose{}}$. The pair $(1, 1)$ is not in the graph, because $1$ is not in the domain of $f$.

Show code

``` downlit
graph_points <- data.frame(a = c(-1, 0, 2), value = c(-1, 0, 2)^2)
parabola <- data.frame(a = seq(-1.5, 2.5, length.out = 201))
parabola$value <- parabola$a^2

graph_three_points_plot <- ggplot2::ggplot() +
  ggplot2::geom_line(
    data = parabola,
    ggplot2::aes(x = a, y = value),
    colour = "grey80"
  ) +
  ggplot2::geom_point(
    data = graph_points,
    ggplot2::aes(x = a, y = value, colour = "in the graph"),
    size = 3
  ) +
  ggplot2::geom_point(
    data = data.frame(a = 1, value = 1),
    ggplot2::aes(x = a, y = value, colour = "not in the graph"),
    shape = 1,
    size = 3,
    stroke = 1.2
  ) +
  ggplot2::scale_colour_manual(
    values = c("in the graph" = "#0072B2", "not in the graph" = "#D55E00")
  ) +
  ggplot2::scale_x_continuous(breaks = -1:2) +
  ggplot2::labs(x = "Input, a", y = "Output, f(a) = a^2", colour = NULL) +
  ggplot2::theme_minimal() +
  ggplot2::theme(legend.position = "bottom")

if (knitr::is_html_output()) {
  htmltools::div(
    role = "img",
    `aria-label` = fig_alt,
    plotly::ggplotly(graph_three_points_plot) |>
      plotly::layout(legend = list(orientation = "h", y = -0.2))
  )
} else {
  graph_three_points_plot
}
```

Figure 3: The [graph](#def-graph) of $f(a) = a^2$ on the [domain](#def-domain) ${\mathopen{}\left\{-1, 0, 2\right\}\mathclose{}}$. The pair $(1, 1)$ lies on the curve $y = a^2$ but not in the graph of $f$, because $1$ is not in the domain.

Show code

``` downlit
rolls <- data.frame(roll = 1:6, double = 2 * (1:6))

doubling_die_plot <- ggplot2::ggplot(rolls) +
  ggplot2::aes(x = roll, y = double) +
  ggplot2::geom_segment(
    ggplot2::aes(xend = 0, yend = double),
    linetype = "dotted",
    colour = "grey50"
  ) +
  ggplot2::geom_point(
    ggplot2::aes(colour = "graph of f"),
    size = 3
  ) +
  ggplot2::geom_point(
    ggplot2::aes(x = 0, colour = "image of f"),
    shape = 15,
    size = 3
  ) +
  ggplot2::scale_x_continuous(breaks = 0:6, limits = c(0, 6)) +
  ggplot2::scale_y_continuous(breaks = seq(0, 12, 2), limits = c(0, 12)) +
  ggplot2::scale_colour_manual(
    values = c("graph of f" = "#0072B2", "image of f" = "#D55E00")
  ) +
  ggplot2::labs(
    x = "Input, a (the roll)",
    y = "Output, f(a) = 2a",
    colour = NULL
  ) +
  ggplot2::theme_minimal() +
  ggplot2::theme(legend.position = "bottom")

if (knitr::is_html_output()) {
  htmltools::div(
    role = "img",
    `aria-label` = fig_alt,
    plotly::ggplotly(doubling_die_plot) |>
      plotly::layout(legend = list(orientation = "h", y = -0.2))
  )
} else {
  doubling_die_plot
}
```

Figure 4: The [function](#def-function) $f(a) = 2a$ on the die rolls. The six points are the [graph](#def-graph) of $f$. The markers on the vertical axis are the [image of](#def-image) $f$: only the multiples of $2$ from $2$ to $12$ are [values](#def-value) of $f$, though the [codomain](#def-codomain) is all of $\mathbb{R}$.

> **NOTE:**
>
> *Remark 4* (The graph of a real function is a curve). For a function $f : \mathbb{R}\to \mathbb{R}$, the graph is a curve in the plane, with $a$ on the horizontal axis and $f(a)$ on the vertical axis.

Show code

``` downlit
curve_data <- data.frame(a = seq(-2.5, 2.5, length.out = 201))
curve_data$value <- curve_data$a^2
marked <- data.frame(a = c(-1, 0, 2), value = c(-1, 0, 2)^2)
marked$label <- sprintf("(%d, %d)", marked$a, marked$value)

graph_real_function_plot <- ggplot2::ggplot() +
  ggplot2::geom_line(
    data = curve_data,
    ggplot2::aes(x = a, y = value),
    colour = "#0072B2"
  ) +
  ggplot2::geom_point(
    data = marked,
    ggplot2::aes(x = a, y = value),
    size = 3
  ) +
  ggplot2::geom_text(
    data = marked,
    ggplot2::aes(x = a, y = value, label = label),
    nudge_x = 0.35,
    nudge_y = 0.4
  ) +
  ggplot2::labs(x = "Input, a", y = "Output, f(a) = a^2") +
  ggplot2::theme_minimal()

if (knitr::is_html_output()) {
  htmltools::div(
    role = "img",
    `aria-label` = fig_alt,
    plotly::ggplotly(graph_real_function_plot)
  )
} else {
  graph_real_function_plot
}
```

Figure 5: The [graph](#def-graph) of $f(a) = a^2$ on all of $\mathbb{R}$ is the whole curve $y = a^2$, shown here for $-2.5 \le a \le 2.5$. Each point of the curve is a pair $(a, f(a))$; the three pairs from [Example 8](#exm-graph) are marked.

> **NOTE:**
>
> *Remark 5* (What a function is fundamentally). [Definition 1](#def-function) defines what a function *does*: it assigns an output to each input. In formal set theory, what a function *is* is described in terms of [ordered pairs](../chapters/sets.llms.md#def-ordered-pair) and its graph ([Definition 10](#def-graph)): the set of pairs $G = {\mathopen{}\left\{(a, f(a)) : a \in A\right\}\mathclose{}} \subseteq A \times B$. Authors define a function formally in one of two ways:
>
> 1.  **As its graph** ([Halmos 1974, sec. 8](#ref-halmos1974naive), p. 30): a function is a subset of $A \times B$ containing exactly one pair $(a, b)$ for each $a \in A$, where $b = f(a)$, and the statement $f(a) = b$ is notation for $(a, b) \in f$. Under this convention, the codomain $B$ is specified alongside the graph in the declaration $f : A \to B$.
> 2.  **As a triple** $(A, B, G)$: the function consists of the domain $A$, the codomain $B$, and the graph $G \subseteq A \times B$. This explicit packaging retains the codomain $B$ as part of the function itself, distinguishing functions that have the same graph but different codomains (such as a function mapping into $\mathbb{R}$ versus into integers).
>
> For example, the die-doubling function in [Example 1](#exm-function) has the graph of six ordered pairs ${\mathopen{}\left\{(1, 2), (2, 4), (3, 6), (4, 8), (5, 10), (6, 12)\right\}\mathclose{}}$.
>
> This distinction clarifies what a function is and is not:
>
> - **Not an algebraic formula:** A function is not fundamentally an equation or algebraic expression. While many functions are specified by a formula (such as $f(x) = x^2$), many others cannot be written in closed form (such as empirical measurements or a lookup table), yet every function has a well-defined set of input-output pairs.
> - **Not a curve:** A curve or plot is a geometric visualization of a function whose domain and codomain are subsets of $\mathbb{R}$, but functions can map between arbitrary sets (such as sets of words, matrices, or probability distributions).
> - **Sets of pairs with unique first entries:** Any subset of $A \times B$ in which no two distinct pairs share the same first element defines a function from the set of those first elements to $B$.
>
> In computer science, viewing a function as a set of key-value pairs corresponds directly to a **dictionary**, **lookup table**, or **hash map**. Evaluating an expression computes outputs on demand; caching computed outputs $(a, f(a))$ on demand to return on future calls without recomputing is known as **memoization**.

> **NOTE:**
>
> **Definition 11 (Image)** The **[image](https://en.wiktionary.org/wiki/image)** ([Wikipedia contributors 2026i](#ref-wikipedia_image_mathematics)) of a [function](#def-function) $f : A \to B$ is the set of values to which $f$ actually [maps](#def-function) the elements of $A$:
>
> $$f(A) \stackrel{\text{def}}{=}{\mathopen{}\left\{f(a) : a \in A\right\}\mathclose{}}$$
>
> For a single element $a \in A$, the value $f(a)$ is also called the **image of** $a$ under $f$.

> **NOTE:**
>
> **Example 9 (Domain, codomain, and image of the doubled die roll)** For the function $f : {\mathopen{}\left\{1, 2, 3, 4, 5, 6\right\}\mathclose{}} \to \mathbb{R}$ with $f(a) = 2a$ from [Example 1](#exm-function):
>
> - the domain is ${\mathopen{}\left\{1, 2, 3, 4, 5, 6\right\}\mathclose{}}$;
> - the codomain is $\mathbb{R}$;
> - the image is ${\mathopen{}\left\{2, 4, 6, 8, 10, 12\right\}\mathclose{}}$.
>
> The image is a subset of the codomain, and here a much smaller one: most real numbers, such as $3$ and $-1$, are not values of $f$.

> **NOTE:**
>
> **Definition 12 (Preimage, inverse image)** Let $f : A \to B$ be a [function](#def-function), and let $S$ be a [subset](../chapters/sets.llms.md#def-subset) of $B$. The **[preimage](https://en.wiktionary.org/wiki/preimage)** ([Wikipedia contributors 2026i](#ref-wikipedia_image_mathematics)) (also called the **[inverse image](https://en.wiktionary.org/wiki/inverse_image)**) of $S$ under $f$ is the [set](../chapters/sets.llms.md#def-set) of elements of $A$ whose [values](#def-value) are in $S$:
>
> $$f^{-1}(S) \stackrel{\text{def}}{=}{\mathopen{}\left\{a \in A : f(a) \in S\right\}\mathclose{}}$$

> **NOTE:**
>
> **Example 10 (The preimage of a set of doubled die rolls)** For the [function](#def-function) $f : {\mathopen{}\left\{1, 2, 3, 4, 5, 6\right\}\mathclose{}} \to \mathbb{R}$ with $f(a) = 2a$ from [Example 1](#exm-function), the [preimage](#def-preimage) of ${\mathopen{}\left\{4, 6\right\}\mathclose{}}$ is ${\mathopen{}\left\{2, 3\right\}\mathclose{}}$, because $f(2) = 4$ and $f(3) = 6$. The preimage of ${\mathopen{}\left\{3\right\}\mathclose{}}$ is the [empty set](../chapters/sets.llms.md#def-empty-set), because $2a = 3$ has no solution among the die rolls.

Show code

``` downlit
rolls <- data.frame(roll = 1:6, double = 2 * (1:6))
levels_shown <- data.frame(
  height = c(3, 4, 6),
  hits = c(
    "preimage is empty",
    "preimage contains a roll",
    "preimage contains a roll"
  )
)

preimage_plot <- ggplot2::ggplot() +
  ggplot2::geom_hline(
    data = levels_shown,
    ggplot2::aes(yintercept = height, linetype = hits),
    colour = "#D55E00"
  ) +
  ggplot2::geom_point(
    data = rolls,
    ggplot2::aes(x = roll, y = double),
    size = 3,
    colour = "#0072B2"
  ) +
  ggplot2::scale_x_continuous(breaks = 1:6) +
  ggplot2::scale_y_continuous(breaks = c(2, 3, 4, 6, 8, 10, 12)) +
  ggplot2::scale_linetype_manual(
    values = c(
      "preimage contains a roll" = "solid",
      "preimage is empty" = "dashed"
    )
  ) +
  ggplot2::labs(
    x = "Input, a (the roll)",
    y = "Output, f(a) = 2a",
    linetype = NULL
  ) +
  ggplot2::theme_minimal() +
  ggplot2::theme(legend.position = "bottom")

if (knitr::is_html_output()) {
  htmltools::div(
    role = "img",
    `aria-label` = fig_alt,
    plotly::ggplotly(preimage_plot) |>
      plotly::layout(legend = list(orientation = "h", y = -0.2))
  )
} else {
  preimage_plot
}
```

Figure 6: The [preimage](#def-preimage) of a [set](../chapters/sets.llms.md#def-set) of [values](#def-value) is the set of rolls whose points lie at those heights. The heights $4$ and $6$ are reached at the rolls $2$ and $3$, so the preimage of ${\mathopen{}\left\{4, 6\right\}\mathclose{}}$ is ${\mathopen{}\left\{2, 3\right\}\mathclose{}}$. The height $3$ is reached by no roll, so its preimage is empty.

> **NOTE:**
>
> **Definition 13 (Range)** The word **[range](https://en.wiktionary.org/wiki/range)** of a [function](#def-function) $f : A \to B$ has two conflicting meanings, and sources use one or the other:
>
> - the [image](#def-image) of $f$, the set $f(A)$ of values to which $f$ actually [maps](#def-function) the elements of $A$;
> - the [codomain](#def-codomain) of $f$, the set $B$ that its values are required to lie in.
>
> To avoid the ambiguity, these notes write “image” or “codomain” instead, and recommend that you do too ([Wikipedia contributors 2026n](#ref-wikipedia_range_of_a_function)).

> **NOTE:**
>
> **Example 11 (Two ranges of a squaring function)** For $f : \mathbb{R}\to \mathbb{R}$ with $f(a) = a^2$, “the range of $f$” could mean the image $[0, \infty)$ or the codomain $\mathbb{R}$. The image is always a subset of the codomain, because every value $f(a)$ lies in the codomain.

> **NOTE:**
>
> *Remark 6* (Image and range). Many sources call the [image](#def-image) the “range”, but others use “range” for the [codomain](#def-codomain). [Definition 13](#def-range) gives the two meanings and the terms these notes use instead.

# 3 Inverses and composition

> **NOTE:**
>
> **Definition 14 (Inverse function)** Let $f : A \to B$ be a [function](#def-function). A function $g : B \to A$ is the **[inverse function](https://en.wiktionary.org/wiki/inverse_function)** ([Wikipedia contributors 2026j](#ref-wikipedia_inverse_function)) of $f$, written $f^{-1}$, if both
>
> - $g(f(a)) = a$ for every $a \in A$, and
> - $f(g(b)) = b$ for every $b \in B$.
>
> A function that has an inverse function is **invertible**.

> **NOTE:**
>
> *Remark 7* ($f^{-1}$ is not $1/f$). The $-1$ in $f^{-1}$ does not mean a reciprocal: $f^{-1}(b)$ is the input that $f$ [maps](#def-function) to $b$, not $\frac{1}{f(b)}$. For example, with $f(x) = 2x$ on $\mathbb{R}$, $f^{-1}(4) = 2$, but $\frac{1}{f(4)} = \frac{1}{8}$.

> **NOTE:**
>
> **Example 12 (An invertible function, and one that is not)**  
>
> - Let $f : \mathbb{R}\to \mathbb{R}$ with $f(x) = 2x + 1$. Its inverse function is $f^{-1}(y) = \frac{y - 1}{2}$. For example, $f(3) = 7$ and
>
>   $$\begin{aligned}
>   f^{-1}(7) &= \frac{7 - 1}{2} \\
>   &= 3.
>   \end{aligned}$$
>
> - Let $h : \mathbb{R}\to \mathbb{R}$ with $h(x) = x^2$. Then $h(-2) = 4$ and $h(2) = 4$, so an inverse function would need $h^{-1}(4)$ to equal both $-2$ and $2$. So $h$ is not invertible.

Show code

``` downlit
x_f <- seq(-2, 4, length.out = 101)
x_inverse <- seq(-3, 9, length.out = 101)
lines_data <- data.frame(
  x = c(x_f, x_inverse, x_inverse),
  y = c(2 * x_f + 1, (x_inverse - 1) / 2, x_inverse),
  curve = rep(
    c("f", "inverse of f", "y = x"),
    times = c(length(x_f), length(x_inverse), length(x_inverse))
  )
)
marked <- data.frame(x = c(3, 7), y = c(7, 3))
labels_data <- data.frame(
  x = c(1.2, 7, 7.5),
  y = c(5.2, 0.6, 8.2),
  label = c("f", "inverse of f", "y = x")
)

inverse_function_plot <- ggplot2::ggplot() +
  ggplot2::geom_line(
    data = lines_data,
    ggplot2::aes(x = x, y = y, colour = curve, linetype = curve)
  ) +
  ggplot2::geom_point(data = marked, ggplot2::aes(x = x, y = y), size = 3) +
  ggplot2::geom_text(
    data = labels_data,
    ggplot2::aes(x = x, y = y, label = label)
  ) +
  ggplot2::coord_fixed(xlim = c(-3, 9), ylim = c(-3, 9)) +
  ggplot2::scale_colour_manual(
    values = c("f" = "#0072B2", "inverse of f" = "#D55E00", "y = x" = "grey40")
  ) +
  ggplot2::scale_linetype_manual(
    values = c("f" = "solid", "inverse of f" = "solid", "y = x" = "dashed")
  ) +
  ggplot2::labs(x = "Input, x", y = "Output, y") +
  ggplot2::theme_minimal() +
  ggplot2::theme(legend.position = "none")

if (knitr::is_html_output()) {
  htmltools::div(
    role = "img",
    `aria-label` = fig_alt,
    plotly::ggplotly(inverse_function_plot)
  )
} else {
  inverse_function_plot
}
```

Figure 7: The [graph](#def-graph) of the [inverse function](#def-inverse-function) $f^{-1}$ of $f(x) = 2x + 1$ is the graph of $f$ reflected across the line $y = x$, so $(3, 7)$ becomes $(7, 3)$.

Show code

``` downlit
x_square <- seq(-3, 3, length.out = 101)
square_data <- data.frame(x = x_square, y = x_square^2)
marked <- data.frame(x = c(-2, 2), y = c(4, 4))

not_invertible_plot <- ggplot2::ggplot() +
  ggplot2::geom_hline(yintercept = 4, colour = "grey40", linetype = "dotted") +
  ggplot2::geom_line(
    data = square_data,
    ggplot2::aes(x = x, y = y),
    colour = "#0072B2"
  ) +
  ggplot2::geom_point(data = marked, ggplot2::aes(x = x, y = y), size = 3) +
  ggplot2::annotate("text", x = -2.8, y = 4.6, label = "y = 4") +
  ggplot2::scale_x_continuous(breaks = -3:3) +
  ggplot2::labs(x = "Input, x", y = "Output, h(x) = x^2") +
  ggplot2::theme_minimal()

if (knitr::is_html_output()) {
  htmltools::div(
    role = "img",
    `aria-label` = fig_alt,
    plotly::ggplotly(not_invertible_plot)
  )
} else {
  not_invertible_plot
}
```

Figure 8: The horizontal line $y = 4$ meets the [graph](#def-graph) of $h(x) = x^2$ twice, at $x = -2$ and $x = 2$, so $h$ has no [inverse function](#def-inverse-function).

> **NOTE:**
>
> **Definition 15 (Composition)** Let $g : A \to B$ and $f : B \to C$ be [functions](#def-function). The **[composition](https://en.wiktionary.org/wiki/composition)** ([Wikipedia contributors 2026e](#ref-wikipedia_function_composition)) of $f$ and $g$ is the function $f \circ g : A \to C$ defined by
>
> $$(f \circ g)(a) \stackrel{\text{def}}{=}f(g(a)) \quad \text{for each } a \in A.$$

> **NOTE:**
>
> **Definition 16 (Inner function)**  
>
> In a composition $f \circ g$ ([Definition 15](#def-composition)), $g$ is the **[inner](https://en.wiktionary.org/wiki/inner) [function](https://en.wiktionary.org/wiki/function)**, applied first.

> **NOTE:**
>
> **Definition 17 (Outer function)**  
>
> In a composition $f \circ g$ ([Definition 15](#def-composition)), $f$ is the **[outer](https://en.wiktionary.org/wiki/outer) [function](https://en.wiktionary.org/wiki/function)**, applied to the result.

> **NOTE:**
>
> **Example 13 (The order of composition matters)** Let $g : \mathbb{R}\to \mathbb{R}$ with $g(x) = x + 1$, and $f : \mathbb{R}\to \mathbb{R}$ with $f(x) = x^2$.
>
> - $$\begin{aligned}
>   (f \circ g)(2) &= f(g(2)) \\
>   &= f(3) \\
>   &= 9:
>   \end{aligned}$$
>
>   $g$ is the inner function, and $f$ is the outer function.
>
> - $$\begin{aligned}
>   (g \circ f)(2) &= g(f(2)) \\
>   &= g(4) \\
>   &= 5:
>   \end{aligned}$$
>
>   now $f$ is the inner function, and $g$ is the outer function.
>
> Since $9 \ne 5$, $f \circ g$ and $g \circ f$ are different functions.

Show code

``` downlit
x_grid <- seq(-3, 3, length.out = 241)
fg_label <- "f(g(x)) = (x + 1)^2"
gf_label <- "g(f(x)) = x^2 + 1"
compositions <- data.frame(
  x = rep(x_grid, 2),
  composition = rep(c(fg_label, gf_label), each = length(x_grid)),
  value = c((x_grid + 1)^2, x_grid^2 + 1)
)
at_two <- data.frame(
  x = 2,
  composition = c(fg_label, gf_label),
  value = c(9, 5)
)

composition_plot <- ggplot2::ggplot() +
  ggplot2::geom_line(
    data = compositions,
    ggplot2::aes(x = x, y = value, colour = composition)
  ) +
  ggplot2::geom_point(
    data = at_two,
    ggplot2::aes(x = x, y = value, colour = composition),
    size = 3
  ) +
  ggplot2::geom_text(
    data = at_two,
    ggplot2::aes(x = x, y = value, label = value),
    nudge_x = -0.3,
    nudge_y = 0.5
  ) +
  ggplot2::scale_colour_manual(values = c("#0072B2", "#D55E00")) +
  ggplot2::labs(x = "Input, x", y = "Output, value", colour = NULL) +
  ggplot2::theme_minimal() +
  ggplot2::theme(legend.position = "bottom")

if (knitr::is_html_output()) {
  htmltools::div(
    role = "img",
    `aria-label` = fig_alt,
    plotly::ggplotly(composition_plot) |>
      plotly::layout(legend = list(orientation = "h", y = -0.2))
  )
} else {
  composition_plot
}
```

Figure 9: The [compositions](#def-composition) $f \circ g$ and $g \circ f$ of [Example 13](#exm-composition) are different [functions](#def-function). At $x = 2$ they take the [values](#def-value) $9$ and $5$.

# 4 Operations

> **NOTE:**
>
> **Definition 18 (Operation)** For a [set](../chapters/sets.llms.md#def-set) $S$ and $k \in {\mathbb{Z}_{> 0}}$, an **[operation](https://en.wiktionary.org/wiki/operation)** $g$ on $S$ with $k$ [inputs](#def-argument) is a [function](#def-function) from the [Cartesian product](../chapters/sets.llms.md#def-cartesian-product-many) of $k$ copies of $S$ to $S$ ([Wikipedia contributors 2026l](#ref-wikipedia_operation_mathematics)):
>
> $$g: \underbrace{S \times \cdots \times S}_{k \text{ copies}} \to S \tag{1}$$
>
> So $g$ takes $k$ elements of $S$ and returns an element of $S$.

> **NOTE:**
>
> **Example 14 (Operations with one and two inputs)**  
>
> - Addition of [real numbers](../chapters/sets.llms.md#def-real-numbers) is an [operation](#def-operation) on $\mathbb{R}$ with $2$ inputs: it takes $x, y \in \mathbb{R}$ and returns $x + y \in \mathbb{R}$.
> - Negation is an operation on $\mathbb{R}$ with $1$ input: it takes $x \in \mathbb{R}$ and returns $-x \in \mathbb{R}$.
> - [Union](../chapters/sets.llms.md#def-union) is an operation with $2$ inputs on the [power set](../chapters/sets.llms.md#def-power-set) ${\mathcal{P}\mathopen{}\left(A\right)\mathclose{}}$ of a set $A$: the union of two [subsets](../chapters/sets.llms.md#def-subset) of $A$ is again a subset of $A$.

> **NOTE:**
>
> *Remark 8* (One symbol for matching operations on different sets). An [operation](#def-operation) is defined on one set, so addition of pairs of real numbers and addition of triples of real numbers (2-[tuples](../chapters/sets.llms.md#def-tuple) and 3-tuples) are two different operations. They follow the same rule, entry by entry, so they are written with the same symbol $+$. [Vector addition](https://morrison-lab.github.io/lads/linear-algebra-vectors.html#def-vector-addition) takes both inputs from one set $\mathbb{R}^n$, so it is a [family](../chapters/sets.llms.md#def-indexed-family) of operations, one for each $n$, and the family is often written and discussed as if it were one operation.

> **NOTE:**
>
> **Definition 19 (Closed under an operation)** A set $A$ is **closed under** ([Wikipedia contributors 2026b](#ref-wikipedia_closure_mathematics)) an operation, such as addition of numbers or union of sets, if applying the operation to elements of $A$ always gives an element of $A$. This property is called closure under the operation.

> **NOTE:**
>
> **Example 15 (Closed and not closed)**  
>
> - The [even](../chapters/direct-proof.llms.md#def-even-odd) integers are closed under addition: for example, $2 + 4 = 6$ is even, and $2m + 2n = 2(m + n)$ is even for all integers $m$ and $n$.
> - The odd integers are not closed under addition: $1$ and $3$ are odd, but $1 + 3 = 4$ is even.
> - The [collection](../chapters/sets.llms.md#def-collection) of all [subsets](../chapters/sets.llms.md#def-subset) of a [set](../chapters/sets.llms.md#def-set) $S$ is closed under [union](../chapters/sets.llms.md#def-union): the union of two subsets of $S$ is again a [subset](../chapters/sets.llms.md#def-subset) of $S$.

> **NOTE:**
>
> **Definition 20 (Logistic function, sigmoid, expit)** The **[logistic function](https://en.wiktionary.org/wiki/logistic_function)**, also called the **[sigmoid](https://en.wiktionary.org/wiki/sigmoid)** or **[expit](https://en.wikipedia.org/wiki/Expit)**, is the [function](#def-function) $\operatorname{expit}: \mathbb{R}\to (0, 1)$ with ([Wikipedia contributors 2026k](#ref-wikipedia_logistic_function))
>
> $${\operatorname{expit}\mathopen{}\left(\eta\right)\mathclose{}} \stackrel{\text{def}}{=}\frac{1}{1 + \text{e}^{-\eta}}.$$

> **NOTE:**
>
> **Example 16 (Values of the logistic function)** The [logistic function](#def-logistic-function) at $\eta= -2$, $\eta= 0$ or $\eta= 2$ has these [values](#def-value):
>
> ``` downlit
> eta <- c(-2, 0, 2)
> data.frame(eta = eta, sigmoid = 1 / (1 + exp(-eta)))
> ```
>
> The [value](#def-value) at $\eta= 0$ is $1 / (1 + \text{e}^{-0}) = 1/2$. The values at $\pm 2$ add to 1; each lies in $(0, 1)$.

Show code

``` downlit
# the Greek letter eta, written as a code point to keep this file ASCII
eta_symbol <- intToUtf8(0x3b7)
eta_grid <- seq(-6, 6, length.out = 241)
logistic_curve <- data.frame(eta = eta_grid, sigmoid = plogis(eta_grid))
logistic_points <- data.frame(eta = c(-2, 0, 2), sigmoid = plogis(c(-2, 0, 2)))
logistic_points$label <- sprintf("%.3f", logistic_points$sigmoid)

# plotly shows the Unicode letter; the PDF device cannot encode it and warns,
# so the other formats write eta as plotmath
logistic_axis_labels <- if (knitr::is_html_output()) {
  ggplot2::labs(
    x = paste0("Log-odds, ", eta_symbol),
    y = paste0("Probability, logistic(", eta_symbol, ")")
  )
} else {
  ggplot2::labs(
    x = quote("Log-odds, " * eta),
    y = quote("Probability, logistic(" * eta * ")")
  )
}

logistic_function_plot <- ggplot2::ggplot() +
  ggplot2::geom_hline(
    yintercept = c(0, 1),
    linetype = "dotted",
    colour = "grey50"
  ) +
  ggplot2::geom_line(
    data = logistic_curve,
    ggplot2::aes(x = eta, y = sigmoid),
    colour = "#0072B2"
  ) +
  ggplot2::geom_point(
    data = logistic_points,
    ggplot2::aes(x = eta, y = sigmoid),
    size = 3,
    colour = "#D55E00"
  ) +
  ggplot2::geom_text(
    data = logistic_points,
    ggplot2::aes(x = eta, y = sigmoid, label = label),
    nudge_x = 0.2,
    nudge_y = -0.06,
    hjust = 0
  ) +
  ggplot2::scale_x_continuous(breaks = seq(-6, 6, 2)) +
  logistic_axis_labels +
  ggplot2::theme_minimal()

if (knitr::is_html_output()) {
  htmltools::div(
    role = "img",
    `aria-label` = fig_alt,
    plotly::ggplotly(logistic_function_plot)
  )
} else {
  logistic_function_plot
}
```

Figure 10: The [logistic function](#def-logistic-function) for $\eta$ from $-6$ to $6$. Its [values](#def-value) lie strictly between $0$ and $1$, and the marked points are the values at $\eta= -2$, $0$ and $2$ from [Example 16](#exm-logistic-function).

# Definitions on this page

- [Definition 1 (Function, map, mapping, transformation)](#def-function)
- [Definition 2 (Argument, input)](#def-argument)
- [Definition 3 (Value, output)](#def-value)
- [Definition 4 (Operator)](#def-operator)
- [Definition 5 (Functional)](#def-functional)
- [Definition 6 (Elementwise application of a function to a vector)](#def-elementwise-function)
- [Definition 7 (Relation)](#def-relation)
- [Definition 8 (Domain)](#def-domain)
- [Definition 9 (Codomain)](#def-codomain)
- [Definition 10 (Graph of a function)](#def-graph)
- [Definition 11 (Image)](#def-image)
- [Definition 12 (Preimage, inverse image)](#def-preimage)
- [Definition 13 (Range)](#def-range)
- [Definition 14 (Inverse function)](#def-inverse-function)
- [Definition 15 (Composition)](#def-composition)
- [Definition 16 (Inner function)](#def-inner-function)
- [Definition 17 (Outer function)](#def-outer-function)
- [Definition 18 (Operation)](#def-operation)
- [Definition 19 (Closed under an operation)](#def-closed-under)
- [Definition 20 (Logistic function, sigmoid, expit)](#def-logistic-function)

# References

Halmos, Paul R. 1974. *Naive Set Theory*. Undergraduate Texts in Mathematics. Springer. <https://doi.org/10.1007/978-1-4757-1645-0>.

Wikipedia contributors. 2026a. *Binary Relation — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Binary_relation>.

Wikipedia contributors. 2026b. *Closure (Mathematics) — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Closure_(mathematics)>.

Wikipedia contributors. 2026c. *Codomain — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Codomain>.

Wikipedia contributors. 2026d. *Domain of a Function — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Domain_of_a_function>.

Wikipedia contributors. 2026e. *Function Composition — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Function_composition>.

Wikipedia contributors. 2026f. *Function (Mathematics) — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Function_(mathematics)>.

Wikipedia contributors. 2026g. *Functional (Mathematics) — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Functional_(mathematics)>.

Wikipedia contributors. 2026h. *Graph of a Function — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Graph_of_a_function>.

Wikipedia contributors. 2026i. *Image (Mathematics) — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Image_(mathematics)>.

Wikipedia contributors. 2026j. *Inverse Function — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Inverse_function>.

Wikipedia contributors. 2026k. *Logistic Function — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Logistic_function>.

Wikipedia contributors. 2026l. *Operation (Mathematics) — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Operation_(mathematics)>.

Wikipedia contributors. 2026m. *Operator (Mathematics) — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Operator_(mathematics)>.

Wikipedia contributors. 2026n. *Range of a Function — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Range_of_a_function>.

Back to top
