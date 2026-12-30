# Expressions and Algorithms

Code

Expressions, parse trees, and algorithms, the two ways to write down a function

Published

Last modified: 2026-12-29 21:39:01 (PST)

> **NOTE:**
>
> These definitions were taught in the Functional Programming chapter, which moved to [*Introduction to Functional Programming*](https://morrison-lab.github.io/ifp/) on 2026-12-08, and then sat in the [Functions](../chapters/functions.llms.md) chapter until 2026-12-10. They keep the same ids, because the other chapters and the lab’s other notes cite them.

> **NOTE:**
>
> After this chapter, you can:
>
> - draw the [parse tree](#def-parse-tree) of an [expression](#def-expression);
> - say which [function](../chapters/functions.llms.md#def-function) an expression [denotes](#def-denotes);
> - write an [algorithm](#def-algorithm) as unambiguous steps, and say which function it [computes](#def-computes).

# 1 Expressions and parse trees

> **NOTE:**
>
> **Definition 1 (Expression)** An **[expression](https://en.wiktionary.org/wiki/expression)** [\[1\]](#ref-wikipedia_expression_mathematics) is a string of symbols, built from constants, variables, [operations](../chapters/functions.llms.md#def-operation) and [function](../chapters/functions.llms.md#def-function) names according to the rules of the notation.

> **NOTE:**
>
> **Definition 2 (Denotes)** An [expression](#def-expression) **[denotes](https://en.wiktionary.org/wiki/denotes)** a [function](../chapters/functions.llms.md#def-function) when evaluating the expression at each [input](../chapters/functions.llms.md#def-argument) of the function, with the expression’s variables taking that input, gives the function’s [value](../chapters/functions.llms.md#def-value) at that input.

> **NOTE:**
>
> **Example 1 (Two expressions for one function)**  
>
> The [expressions](#def-expression) $\beta_{2} x^2 + \beta_{1} x + \beta_{0}$ and $(\beta_{2} x + \beta_{1})\,x + \beta_{0}$ [denote](#def-denotes) the same [function](../chapters/functions.llms.md#def-function) of $x$ for any fixed $\beta_{2}$, $\beta_{1}$, and $\beta_{0}$, because they give the same value at every $x$.
>
> Precedence parses $\beta_{2} x^2 + \beta_{1} x + \beta_{0}$ as a sum of three terms: the power $x^2$ is applied first, then $\beta_{2}$ multiplies $x^2$ and $\beta_{1}$ multiplies $x$, and the three terms are added. The parentheses in $(\beta_{2} x + \beta_{1})\,x + \beta_{0}$ force a different [parse tree](#def-parse-tree): $\beta_{2}$ multiplies $x$, $\beta_{1}$ is added, the sum multiplies $x$, and $\beta_{0}$ is added.

> **NOTE:**
>
> **Definition 3 (Parse tree)** The **[parse tree](https://en.wiktionary.org/wiki/parse_tree)** [\[2\]](#ref-wikipedia_parse_tree) of an [expression](#def-expression) is the tree that shows how its symbols group into operations. Its leaves are the constants and variables of the expression, and each internal node is an operation applied to the nodes below it.

> **NOTE:**
>
> **Example 2 (The parse tree of a polynomial)** The [parse tree](#def-parse-tree) of $(\beta_{2} x + \beta_{1})\,x + \beta_{0}$, with each [operation](../chapters/functions.llms.md#def-operation) having two children, is drawn in [Figure 1](#fig-parse-trees) (left) and written out as a list here:
>
> - the root $+$, whose children are
>   - the node $\times$, whose children are
>     - the node $+$, whose children are
>       - the node $\times$, whose children are the leaves $\beta_{2}$ and $x$,
>       - the leaf $\beta_{1}$;
>     - the leaf $x$;
>   - the leaf $\beta_{0}$.
>
> Read from the leaves up, the parse tree says to multiply $\beta_{2}$ by $x$, add $\beta_{1}$, multiply by $x$, and add $\beta_{0}$. The [expression](#def-expression) $\beta_{2} x^2 + \beta_{1} x + \beta_{0}$ has a different parse tree ([Figure 1](#fig-parse-trees), right). Its root is the $+$ whose children are $\beta_{2} x^2 + \beta_{1} x$ and $\beta_{0}$, and the first of these children is a $+$ whose children are $\beta_{2} x^2$ and $\beta_{1} x$.

Show code

``` downlit
# Each tree is a nested list: the first element is the node's label,
# and the remaining elements are its children.
times <- intToUtf8(215)
# The coefficients beta_2, beta_1 and beta_0, written with Unicode subscripts.
beta <- function(j) intToUtf8(c(946, 8320 + j))
trees <- list(
  "(beta[2] * x + beta[1]) * x + beta[0]" = list(
    "+",
    list(times, list("+", list(times, beta(2), "x"), beta(1)), "x"),
    beta(0)
  ),
  "beta[2] * x^2 + beta[1] * x + beta[0]" = list(
    "+",
    list(
      "+",
      list(times, beta(2), list("^", "x", "2")),
      list(times, beta(1), "x")
    ),
    beta(0)
  )
)

# Leaves sit at consecutive x positions;
# each operation sits above the mean of its children.
layout_tree <- function(node, depth = 0, next_x = 0) {
  if (!is.list(node)) {
    return(list(
      nodes = data.frame(label = node, x = next_x, y = -depth, is_leaf = TRUE),
      edges = NULL,
      next_x = next_x + 1
    ))
  }
  nodes <- NULL
  edges <- NULL
  child_x <- numeric()
  for (child in node[-1]) {
    sub <- layout_tree(child, depth + 1, next_x)
    next_x <- sub$next_x
    child_x <- c(child_x, sub$nodes$x[1])
    edges <- rbind(
      edges,
      sub$edges,
      data.frame(
        x = NA_real_,
        y = -depth,
        xend = sub$nodes$x[1],
        yend = sub$nodes$y[1]
      )
    )
    nodes <- rbind(nodes, sub$nodes)
  }
  me <- data.frame(
    label = node[[1]],
    x = mean(child_x),
    y = -depth,
    is_leaf = FALSE
  )
  edges$x[is.na(edges$x)] <- me$x
  list(nodes = rbind(me, nodes), edges = edges, next_x = next_x)
}

laid_out <- lapply(trees, layout_tree)
tree_nodes <- do.call(rbind, Map(
  function(res, name) cbind(res$nodes, tree = name),
  laid_out,
  names(trees)
))
tree_edges <- do.call(rbind, Map(
  function(res, name) cbind(res$edges, tree = name),
  laid_out,
  names(trees)
))
tree_nodes$kind <- ifelse(tree_nodes$is_leaf, "leaf", "operation")
tree_nodes$tree <- factor(tree_nodes$tree, levels = names(trees))
tree_edges$tree <- factor(tree_edges$tree, levels = names(trees))

ggplot2::ggplot() +
  ggplot2::geom_segment(
    data = tree_edges,
    ggplot2::aes(x = x, y = y, xend = xend, yend = yend),
    colour = "grey50"
  ) +
  ggplot2::geom_label(
    data = tree_nodes,
    ggplot2::aes(x = x, y = y, label = label, fill = kind),
    size = 5,
    linewidth = 0
  ) +
  ggplot2::scale_fill_manual(
    values = c(operation = "#CCE5F6", leaf = "#F9DDBF")
  ) +
  ggplot2::facet_wrap(
    ~tree,
    scales = "free_x",
    labeller = ggplot2::label_parsed
  ) +
  ggplot2::labs(fill = "node type") +
  ggplot2::theme_void() +
  ggplot2::theme(
    legend.position = "bottom",
    strip.text = ggplot2::element_text(size = 12)
  )
```

[![Two parse trees, drawn with the root at the top. In the left tree the root plus has children times and the leaf beta 0. That times has children plus and the leaf x. The plus below it has children times and the leaf beta 1, and that times has the leaves beta 2 and x. In the right tree the root plus has children plus and the leaf beta 0. That plus has two children, both times. The first times has the leaf beta 2 and a power node with leaves x and 2. The second times has the leaves beta 1 and x.](expressions-algorithms_files/figure-html/parse-trees-plot-1.png)](expressions-algorithms_files/figure-html/parse-trees-plot-1.png "Figure 1: The parse trees of (\beta_{2} x + \beta_{1})\,x + \beta_{0} and \beta_{2} x^2 + \beta_{1} x + \beta_{0}. Each operation is a node with one child per argument, and the leaves are the symbols that are not operations. The caret is the power operation, which takes a base and an exponent.")

Figure 1: The [parse trees](#def-parse-tree) of $(\beta_{2} x + \beta_{1})\,x + \beta_{0}$ and $\beta_{2} x^2 + \beta_{1} x + \beta_{0}$. Each operation is a node with one child per [argument](../chapters/functions.llms.md#def-argument), and the leaves are the symbols that are not operations. The caret is the [power](https://morrison-lab.github.io/mds/algebra-basics.html#def-power) operation, which takes a [base](https://morrison-lab.github.io/mds/algebra-basics.html#def-power-base) and an [exponent](https://morrison-lab.github.io/mds/algebra-basics.html#def-power-exponent).

> **NOTE:**
>
> *Remark 1* (An expression is one way to write a function). An [expression](#def-expression) does not say how to compute the [output](../chapters/functions.llms.md#def-value) it fixes, and many [expressions](#def-expression) [denote](#def-denotes) the same [function](../chapters/functions.llms.md#def-function). A function is the input-output relationship itself; an expression is one way of writing it down.

> **NOTE:**
>
> *Remark 2* (Precedence decides the parse tree). The rules of operator precedence (PEMDAS: parentheses, exponents, multiplication and division, addition and subtraction) decide how the symbols group. They turn the string into its parse tree ([Definition 3](#def-parse-tree)).

# 2 Algorithms

> **NOTE:**
>
> **Definition 4 (Algorithm)** An **[algorithm](https://en.wiktionary.org/wiki/algorithm)** [\[3\]](#ref-wikipedia_algorithm) is a finite list of unambiguous steps that, applied to any valid [input](../chapters/functions.llms.md#def-argument), halts and returns an [output](../chapters/functions.llms.md#def-value).

> **NOTE:**
>
> *Remark 3* (Every algorithm halts). Every [algorithm](#def-algorithm) halts on every valid [input](../chapters/functions.llms.md#def-argument), because the definition requires it. Knuth [\[4, Sec. 1.1\]](#ref-knuth1997art) calls this requirement *finiteness*. He calls a procedure that has every other property of an algorithm, but may run forever on some input, a *computational method*. So a program that loops forever on some valid input is not an algorithm, and if it has every other property of one, it is a computational method.
>
> No algorithm can tell, for every program and every input, whether the program halts on that input. That question is the [halting problem](https://morrison-lab.github.io/acc/computability.html#def-halting-problem), and it is [undecidable](https://morrison-lab.github.io/acc/computability.html#thm-halting-undecidable). So no general test decides whether a given procedure is an algorithm in the sense of the definition.

> **NOTE:**
>
> **Definition 5 (Computes)** An [algorithm](#def-algorithm) **[computes](https://en.wiktionary.org/wiki/computes)** a [function](../chapters/functions.llms.md#def-function) when, for each [input](../chapters/functions.llms.md#def-argument), it returns the function’s [value](../chapters/functions.llms.md#def-value) at that input.

> **NOTE:**
>
> **Example 3 (Two algorithms for one function)**  
>
> Take the [function](../chapters/functions.llms.md#def-function) that [Example 1](#exm-expression) writes two ways. Evaluating the [parse tree](#def-parse-tree) of $\beta_{2} x^2 + \beta_{1} x + \beta_{0}$, with $x^2$ computed as $x \cdot x$, takes three multiplications and two additions. Evaluating the parse tree of Horner’s form $(\beta_{2} x + \beta_{1})\,x + \beta_{0}$ takes two multiplications and two additions. We evaluate both forms at $\beta_{2} = 2$, $\beta_{1} = -3$, $\beta_{0}= 5$, and $x = 1.5$, in R and in Python, and give each intermediate quantity a name. (The code writes $\beta_{2}$, $\beta_{1}$, and $\beta_{0}$ as `beta2`, `beta1`, and `beta0`.) The two [algorithms](#def-algorithm) [compute](#def-computes) the same function, so the two [values](../chapters/functions.llms.md#def-value) must agree.
>
> ## R
>
> ``` downlit
> beta2 <- 2
> beta1 <- -3
> beta0 <- 5
> x <- 1.5
> # Expanded form: 3 multiplications, 2 additions
> square_term <- beta2 * x * x
> linear_term <- beta1 * x
> expanded <- square_term + linear_term + beta0
> # Horner's form: 2 multiplications, 2 additions
> inner <- beta2 * x + beta1
> horner <- inner * x + beta0
> c(square_term, linear_term, expanded)
> #> [1]  4.5 -4.5  5.0
> c(inner, horner)
> #> [1] 0 5
> ```
>
> ## Python
>
> ``` python
> beta2 = 2
> beta1 = -3
> beta0 = 5
> x = 1.5
> # Expanded form: 3 multiplications, 2 additions
> square_term = beta2 * x * x
> linear_term = beta1 * x
> expanded = square_term + linear_term + beta0
> # Horner's form: 2 multiplications, 2 additions
> inner = beta2 * x + beta1
> horner = inner * x + beta0
> print(square_term, linear_term, expanded)
> #> 4.5 -4.5 5.0
> print(inner, horner)
> #> 0.0 5.0
> ```
>
> The expanded form adds 4.5, -4.5, and 5 to reach 5. Horner’s form multiplies 0 by 1.5 and adds 5 to reach 5. Different steps give the same [value](../chapters/functions.llms.md#def-value).

> **NOTE:**
>
> *Remark 4* (Procedures that are not algorithms here). By the definition of an [algorithm](#def-algorithm), every algorithm [computes](#def-computes) some [function](../chapters/functions.llms.md#def-function). That holds because an algorithm has unambiguous steps and halts on every valid [input](../chapters/functions.llms.md#def-argument). A procedure that makes random choices can return different [values](../chapters/functions.llms.md#def-value) for the same input. A procedure that never halts returns no [value](../chapters/functions.llms.md#def-value) for some inputs. Neither computes a function, and neither is an algorithm in this sense, although some texts call them [algorithms](#def-algorithm).

> **NOTE:**
>
> *Remark 5* (How functions, expressions and algorithms relate). The three ideas fit together this way:
>
> - A [function](../chapters/functions.llms.md#def-function) is the input-output relationship.
> - An [expression](#def-expression) [denotes](#def-denotes) a function, and many expressions denote the same one.
> - An [algorithm](#def-algorithm) [computes](#def-computes) a function, and many algorithms compute the same one.
>
> An expression is not an algorithm, because it does not say what to do, or in what order. Given values for its variables, evaluating its parse tree from the leaves up is one algorithm for the function it denotes, and a different expression for the same function gives a different tree and a different algorithm.

> **NOTE:**
>
> *Remark 6* (Values with no known algorithm). Some functions have no known finite algorithm for their exact values, and [expressions](#def-expression) that [denote](#def-denotes) them, such as a limit, a supremum, an integral with no closed form, or an $\arg \min$ over a set with no formula for the minimizer, cannot be evaluated by following their tree. Such a value can still be well defined and approximated by an algorithm.

> **NOTE:**
>
> **Example 4 (A minimizer with no known formula)** The minimizer $\arg \min_{x \in \mathbb{R}} \mathopen{}\left(x - \cos x\right)\mathclose{}^2$ is well defined, because $x - \cos x$ is strictly increasing and equals zero at one point, yet that point has no known closed-form expression, so no known finite list of arithmetic steps returns it exactly. An algorithm such as bisection approximates it as closely as we like.

> **NOTE:**
>
> **Exercise 1 (Is an expression an algorithm?)** How do a [function](../chapters/functions.llms.md#def-function), an [expression](#def-expression) and an [algorithm](#def-algorithm) differ?

> **NOTE:**
>
> *Solution 1*. A [function](../chapters/functions.llms.md#def-function) is the input-output relationship. An [expression](#def-expression) is a string of symbols that [denotes](#def-denotes) a function, and many [expressions](#def-expression) denote the same one. An [algorithm](#def-algorithm) is a [finite](../chapters/functions.llms.md#def-finite-sequence) list of steps that [computes](#def-computes) a function, and many [algorithms](#def-algorithm) compute the same one.

> **NOTE:**
>
> **Exercise 2 (Is an expression an algorithm? (part 2))** Use the setup of [Exercise 1](#exr-expression-or-algorithm).
>
> Which of the three is $\beta_{2} x^2 + \beta_{1} x + \beta_{0}$: a [function](../chapters/functions.llms.md#def-function), an [expression](#def-expression), or an [algorithm](#def-algorithm)?

> **NOTE:**
>
> *Solution 2*. $\beta_{2} x^2 + \beta_{1} x + \beta_{0}$ is an [expression](#def-expression): it [denotes](#def-denotes) a [function](../chapters/functions.llms.md#def-function), and it is not an [algorithm](#def-algorithm).

> **NOTE:**
>
> **Exercise 3 (Is an expression an algorithm? (part 3))** Use the setup of [Exercise 1](#exr-expression-or-algorithm).
>
> Does the [expression](#def-expression) $\beta_{2} x^2 + \beta_{1} x + \beta_{0}$ tell you which arithmetic steps to carry out?

> **NOTE:**
>
> *Solution 3*. Not by itself. The [expression](#def-expression) says *what* to compute, not *how* to compute it. Once $\beta_{2}$, $\beta_{1}$, $\beta_{0}$, and $x$ are known, evaluating its [parse tree](#def-parse-tree) from the leaves up is an [algorithm](#def-algorithm).

> **NOTE:**
>
> **Exercise 4 (Is an expression an algorithm? (part 4))** Use the setup of [Exercise 1](#exr-expression-or-algorithm).
>
> What do the rules of precedence (PEMDAS) contribute to the [expression](#def-expression) $\beta_{2} x^2 + \beta_{1} x + \beta_{0}$?

> **NOTE:**
>
> *Solution 4*. Precedence resolves how the symbols group: $\beta_{2} x^2 + \beta_{1} x + \beta_{0}$ groups into three parts added together, with $x^2$ evaluated before the multiplication by $\beta_{2}$, and that grouping is a [tree](#def-parse-tree). Precedence is a rule for reading the [expression](#def-expression), not a step in an [algorithm](#def-algorithm) that evaluates it.

> **NOTE:**
>
> **Exercise 5 (Is an expression an algorithm? (part 5))** Use the setup of [Exercise 1](#exr-expression-or-algorithm).
>
> Give a second [expression](#def-expression) that [denotes](#def-denotes) the same [function](../chapters/functions.llms.md#def-function) as $\beta_{2} x^2 + \beta_{1} x + \beta_{0}$ and needs fewer multiplications.

> **NOTE:**
>
> *Solution 5*. $(\beta_{2} x + \beta_{1})\,x + \beta_{0}$, Horner’s form. It uses two multiplications and two additions, where the first form, with $x^2$ computed as $x \cdot x$, uses three multiplications and two additions. The two [expressions](#def-expression) denote the same [function](../chapters/functions.llms.md#def-function) and describe different [algorithms](#def-algorithm).

> **NOTE:**
>
> - Margaret Fleck’s *Building Blocks for Theoretical Computer Science* draws the [parse tree](#def-parse-tree) of an arithmetic [expression](#def-expression) in [Chapter 14](https://mfleck.cs.illinois.edu/building-blocks/version-1.4/trees.html) (Sections 14.1 and 14.5), and writes [algorithms](#def-algorithm) as pseudocode, with nested loops, binary search, and mergesort, in [Chapter 16](https://mfleck.cs.illinois.edu/building-blocks/version-1.4/algorithms.html).

# Definitions on this page

- [Definition 1 (Expression)](#def-expression)
- [Definition 2 (Denotes)](#def-denotes)
- [Definition 3 (Parse tree)](#def-parse-tree)
- [Definition 4 (Algorithm)](#def-algorithm)
- [Definition 5 (Computes)](#def-computes)

# References

\[1\]

Wikipedia contributors, “Expression (mathematics) — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Expression_(mathematics)>

\[2\]

Wikipedia contributors, “Parse tree — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Parse_tree>

\[3\]

Wikipedia contributors, “Algorithm — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Algorithm>

\[4\]

D. E. Knuth, *The art of computer programming, volume 1: Fundamental algorithms*, 3rd ed. Addison-Wesley, 1997.

Back to top
