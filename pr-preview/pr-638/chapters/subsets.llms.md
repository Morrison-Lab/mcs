# Subsets

Code

Subsets, intervals, power sets, indexed families and counting subsets

Published

Last modified: 2026-12-31 19:24:07 (PST)

> **NOTE:**
>
> Adapted from Kameron Decker Harris’s Fall 2026 lecture notes “Sets 0” to “Sets 3”, which are typed transcriptions of Scott Wehrwein’s Spring 2025 handwritten lecture notes. These come from those notes:
>
> - [subsets](#def-subset), [strict subsets](#def-strict-subset), and [power sets](#def-power-set).
>
> The exercises are new.

> **NOTE:**
>
> After this chapter, you can:
>
> - tell an [element](../chapters/sets.llms.md#def-element) of a [set](../chapters/sets.llms.md#def-set) from a [subset](#def-subset) of it, and a subset from a [strict subset](#def-strict-subset);
> - write an [interval](#def-interval) of [real numbers](../chapters/sets.llms.md#def-real-numbers) with brackets;
> - write out the [power set](#def-power-set) of a small set;
> - write an [indexed family](#def-indexed-family) of sets with an [index set](#def-index-set);
> - count the subsets of a given size with a [binomial coefficient](#def-binomial-coefficient).

# 1 Subsets and power sets

> **NOTE:**
>
> **Exercise 1 (An element that is also a subset)** Let $B = {\mathopen{}\left\{1, {\mathopen{}\left\{1\right\}\mathclose{}}\right\}\mathclose{}}$. A set $A$ is a subset of $B$ when every element of $A$ is an element of $B$. Find a set that is both an element of $B$ and a subset of $B$.

> **NOTE:**
>
> *Solution 1*. The set ${\mathopen{}\left\{1\right\}\mathclose{}}$ works. It is listed in $B$, so it is an element of $B$. And $1$, the one element of ${\mathopen{}\left\{1\right\}\mathclose{}}$, is also listed in $B$, so every element of ${\mathopen{}\left\{1\right\}\mathclose{}}$ is an element of $B$.

> **NOTE:**
>
> **Definition 1 (Subset)** A [set](../chapters/sets.llms.md#def-set) $A$ is a **[subset](https://en.wiktionary.org/wiki/subset)** [\[1\]](#ref-wikipedia_subset) of a set $B$, written $A \subseteq B$, if every [element](../chapters/sets.llms.md#def-element) of $A$ is an element of $B$.

> **NOTE:**
>
> **Example 1 (Even die rolls)** The even die rolls form a subset of the possible rolls: ${\mathopen{}\left\{2, 4, 6\right\}\mathclose{}} \subseteq {\mathopen{}\left\{1, 2, 3, 4, 5, 6\right\}\mathclose{}}$, because each of $2$, $4$, and $6$ is a possible roll. The set ${\mathopen{}\left\{2, 4, 7\right\}\mathclose{}}$ is not a subset of ${\mathopen{}\left\{1, 2, 3, 4, 5, 6\right\}\mathclose{}}$, because $7$ is not a possible roll.

> **NOTE:**
>
> **Definition 2 (Strict subset, proper subset)** A [set](../chapters/sets.llms.md#def-set) $A$ is a **[strict subset](https://en.wikipedia.org/wiki/Strict_subset)** (also called a **[proper subset](https://en.wiktionary.org/wiki/proper_subset)**) of a set $B$, written $A \subsetneq B$, if $A$ is a [subset](#def-subset) of $B$ and $A \neq B$.

> **NOTE:**
>
> *Remark 1* (The symbol $\subset$). Sources disagree about the symbol $\subset$: some use it for “subset” ($\subseteq$), and others for “strict subset” ($\subsetneq$) [\[1\]](#ref-wikipedia_subset). For example, ${\mathopen{}\left\{1, 2\right\}\mathclose{}} \subset {\mathopen{}\left\{1, 2\right\}\mathclose{}}$ is true in the first reading, because ${\mathopen{}\left\{1, 2\right\}\mathclose{}} \subseteq {\mathopen{}\left\{1, 2\right\}\mathclose{}}$, and false in the second, because the two sets are equal. These notes avoid $\subset$ and write $\subseteq$ or $\subsetneq$.

> **NOTE:**
>
> **Example 2 (Strict subsets)**  
>
> - ${\mathopen{}\left\{2, 4, 6\right\}\mathclose{}} \subsetneq {\mathopen{}\left\{1, 2, 3, 4, 5, 6\right\}\mathclose{}}$, because ${\mathopen{}\left\{2, 4, 6\right\}\mathclose{}} \subseteq {\mathopen{}\left\{1, 2, 3, 4, 5, 6\right\}\mathclose{}}$ ([Example 1](#exm-subset)), and $1$ is in the second set but not the first.
> - ${\mathbb{Z}_{\geq 0}}\subsetneq \mathbb{Z}$, because every [non-negative integer](../chapters/sets.llms.md#def-nonnegative-integers) is an [integer](../chapters/sets.llms.md#def-integers), and $-1$ is an integer that is not a non-negative integer.
> - $\mathbb{Z} \subseteq \mathbb{Z}$, because every integer is an integer, but $\mathbb{Z}$ is not a strict subset of itself.

> **NOTE:**
>
> **Definition 3 (Superset)** A [set](../chapters/sets.llms.md#def-set) $B$ is a **[superset](https://en.wiktionary.org/wiki/superset)** of a set $A$, written $B \supseteq A$, if every [element](../chapters/sets.llms.md#def-element) of $A$ is an element of $B$.

> **NOTE:**
>
> *Remark 2* (Superset and subset). $B \supseteq A$ means the same thing as $A \subseteq B$ ([subset](#def-subset)). For example, ${\mathopen{}\left\{1, 2, 3\right\}\mathclose{}} \supseteq {\mathopen{}\left\{1, 3\right\}\mathclose{}}$, and ${\mathopen{}\left\{1, 3\right\}\mathclose{}} \subseteq {\mathopen{}\left\{1, 2, 3\right\}\mathclose{}}$. But ${\mathopen{}\left\{1, 3\right\}\mathclose{}}$ is not a superset of ${\mathopen{}\left\{1, 2\right\}\mathclose{}}$, because $2 \in {\mathopen{}\left\{1, 2\right\}\mathclose{}}$ and $2 \notin {\mathopen{}\left\{1, 3\right\}\mathclose{}}$.

> **NOTE:**
>
> **Definition 4 (Strict superset)** A [set](../chapters/sets.llms.md#def-set) $B$ is a **[strict superset](https://en.wikipedia.org/wiki/Strict_superset)** of a set $A$, written $B \supsetneq A$, if $B$ is a [superset](#def-superset) of $A$ and $B \neq A$.

> **NOTE:**
>
> *Remark 3* (Strict superset and strict subset). $B \supsetneq A$ means the same thing as $A \subsetneq B$ ([strict subset](#def-strict-subset)). For example, ${\mathopen{}\left\{1, 2, 3\right\}\mathclose{}} \supsetneq {\mathopen{}\left\{1, 3\right\}\mathclose{}}$, because ${\mathopen{}\left\{1, 2, 3\right\}\mathclose{}}$ contains $2$ and ${\mathopen{}\left\{1, 3\right\}\mathclose{}}$ does not.

> **NOTE:**
>
> **Example 3 (Strict subsets and supersets of die rolls)** For the even rolls $A = {\mathopen{}\left\{2, 4, 6\right\}\mathclose{}}$ and the possible rolls $B = {\mathopen{}\left\{1, 2, 3, 4, 5, 6\right\}\mathclose{}}$:
>
> - $A \subsetneq B$, because $A \subseteq B$ ([Example 1](#exm-subset)) and $1 \in B$ but $1 \notin A$, so $A \neq B$;
> - $B \supseteq A$ and $B \supsetneq A$, for the same reasons;
> - $B \subseteq B$, but $B$ is not a strict subset of itself, because $B = B$; likewise $B \supseteq B$, but $B$ is not a strict superset of itself, because $B = B$.

> **NOTE:**
>
> **Definition 5 (Lower bound and upper bound)** For a [subset](#def-subset) $S \subseteq \mathbb{R}$ of the [real numbers](../chapters/sets.llms.md#def-real-numbers), a [real number](../chapters/sets.llms.md#def-real-numbers) $a$ is a **lower bound** of $S$ if $a \le x$ for every $x \in S$, and a real number $b$ is an **upper bound** of $S$ if $x \le b$ for every $x \in S$; each is a **bound** of $S$.

> **NOTE:**
>
> **Definition 6 (Interval)** An **[interval](https://en.wiktionary.org/wiki/interval)** [\[2\]](#ref-wikipedia_interval_mathematics) is a [subset](#def-subset) of the [real numbers](../chapters/sets.llms.md#def-real-numbers) that consists of all real numbers between two bounds $a \le b$ ([Definition 5](#def-bound)), possibly including one or both bounds, or of all real numbers on one side of a single bound, or all of $\mathbb{R}$. The bounds $a$ and $b$ that define the interval are its **endpoints**.

> **NOTE:**
>
> **Definition 7 (Closed interval)** For [real numbers](../chapters/sets.llms.md#def-real-numbers) $a \le b$, the **[closed interval](https://en.wiktionary.org/wiki/closed_interval)** is the interval ([Definition 6](#def-interval)) $[a, b] \stackrel{\text{def}}{=}{\mathopen{}\left\{x \in \mathbb{R}: a \le x \le b\right\}\mathclose{}}$ that includes both bounds ([Definition 5](#def-bound)).

> **NOTE:**
>
> **Definition 8 (Open interval)** For [real numbers](../chapters/sets.llms.md#def-real-numbers) $a \le b$, the **[open interval](https://en.wiktionary.org/wiki/open_interval)** is the interval ([Definition 6](#def-interval)) $(a, b) \stackrel{\text{def}}{=}{\mathopen{}\left\{x \in \mathbb{R}: a < x < b\right\}\mathclose{}}$ that includes neither bound ([Definition 5](#def-bound)).

> **NOTE:**
>
> **Definition 9 (Half-open intervals)** For [real numbers](../chapters/sets.llms.md#def-real-numbers) $a \le b$, the **[half-open intervals](https://en.wiktionary.org/wiki/half-open_intervals)** are the intervals ([Definition 6](#def-interval)) $[a, b) \stackrel{\text{def}}{=}{\mathopen{}\left\{x \in \mathbb{R}: a \le x < b\right\}\mathclose{}}$ and $(a, b] \stackrel{\text{def}}{=}{\mathopen{}\left\{x \in \mathbb{R}: a < x \le b\right\}\mathclose{}}$ that include one bound ([Definition 5](#def-bound)) and not the other.

> **NOTE:**
>
> **Definition 10 (Unbounded intervals)** For [real numbers](../chapters/sets.llms.md#def-real-numbers) $a$ and $b$, the **[unbounded](https://en.wiktionary.org/wiki/unbounded) [intervals](https://en.wiktionary.org/wiki/intervals)** are the intervals ([Definition 6](#def-interval)) with at most one bound ([Definition 5](#def-bound)):
>
> - $[a, \infty) \stackrel{\text{def}}{=}{\mathopen{}\left\{x \in \mathbb{R}: x \ge a\right\}\mathclose{}}$ and $(a, \infty) \stackrel{\text{def}}{=}{\mathopen{}\left\{x \in \mathbb{R}: x > a\right\}\mathclose{}}$;
> - $(-\infty, b] \stackrel{\text{def}}{=}{\mathopen{}\left\{x \in \mathbb{R}: x \le b\right\}\mathclose{}}$ and $(-\infty, b) \stackrel{\text{def}}{=}{\mathopen{}\left\{x \in \mathbb{R}: x < b\right\}\mathclose{}}$;
> - $(-\infty, \infty) \stackrel{\text{def}}{=}\mathbb{R}$.

> **NOTE:**
>
> *Remark 4* (Brackets and parentheses in interval notation). In the notation for an [interval](#def-interval), a bracket marks an [endpoint](#def-interval) that belongs to the interval, while a parenthesis marks an endpoint that is excluded. The symbols $\infty$, $-\infty$ denote no [real number](../chapters/sets.llms.md#def-real-numbers), so they always get a parenthesis.

> **NOTE:**
>
> **Example 4 (Which numbers are in an interval)**  
>
> - $1 \in [1, 2]$, but $1 \notin (1, 2)$.
> - $2 \in (1, 2]$, but $2 \notin [1, 2)$.
> - $1.5$ is in all four of $[1, 2]$, $(1, 2)$, $[1, 2)$, and $(1, 2]$.
> - $[0, \infty)$ is the set of non-negative real numbers: $0 \in [0, \infty)$ and $1000 \in [0, \infty)$, but $-0.1 \notin [0, \infty)$.

[Figure 1](#fig-intervals-one-two) draws the four [intervals](#def-interval) from that example on one number line.

Show code

``` downlit
intervals <- tibble::tribble(
  ~label,    ~has_left, ~has_right,
  "[1, 2]",  TRUE,      TRUE,
  "(1, 2)",  FALSE,     FALSE,
  "[1, 2)",  TRUE,      FALSE,
  "(1, 2]",  FALSE,     TRUE
)
intervals$label <- factor(intervals$label, levels = rev(intervals$label))

endpoints <- rbind(
  data.frame(label = intervals$label, x = 1, contained = intervals$has_left),
  data.frame(label = intervals$label, x = 2, contained = intervals$has_right)
)
endpoints$fill <- ifelse(endpoints$contained, "black", "white")

ggplot2::ggplot(intervals) +
  ggplot2::geom_vline(
    xintercept = 1.5,
    linetype = "dashed",
    colour = "#D55E00"
  ) +
  ggplot2::geom_segment(
    ggplot2::aes(x = 1, xend = 2, y = label, yend = label),
    linewidth = 1,
    colour = "#0072B2"
  ) +
  ggplot2::geom_point(
    data = endpoints,
    ggplot2::aes(x = x, y = label, fill = fill),
    shape = 21,
    size = 3.5,
    stroke = 1
  ) +
  ggplot2::scale_fill_identity() +
  ggplot2::labs(x = NULL, y = NULL) +
  ggplot2::theme_minimal(base_size = 13)
```

[![Four horizontal segments from 1 to 2, one per row, labelled with the intervals from 1 to 2 that are closed, open, closed on the left only, and closed on the right only. Each endpoint is a filled dot when the interval contains it and a hollow dot when it does not. A dashed vertical line at 1.5 crosses all four segments.](subsets_files/figure-html/intervals-one-two-plot-1.png)](subsets_files/figure-html/intervals-one-two-plot-1.png "Figure 1: The four intervals from 1 to 2 in Example 4. A filled dot marks an endpoint the interval contains, and a hollow dot marks one it leaves out. The dashed line at 1.5 crosses all four.")

Figure 1: The four [intervals](#def-interval) from $1$ to $2$ in [Example 4](#exm-interval). A filled dot marks an [endpoint](#def-interval) the interval contains, and a hollow dot marks one it leaves out. The dashed line at $1.5$ crosses all four.

> **NOTE:**
>
> **Exercise 2 (Ages that get the child price)** A museum charges the child price to visitors who are at least $3$ years old and less than $13$ years old. Treat an age as a [real number](../chapters/sets.llms.md#def-real-numbers) of years.
>
> Which [interval](#def-interval) is the [set](../chapters/sets.llms.md#def-set) of ages that get the child price?

> **NOTE:**
>
> *Solution 2*. $[3, 13)$. A visitor who turns $3$ today gets the child price, so the [interval](#def-interval) includes $3$, with a bracket. A visitor who turns $13$ today does not, so the interval leaves out $13$, with a parenthesis.

> **NOTE:**
>
> **Definition 11 (Extended non-negative real numbers)** The **extended non-negative real numbers**, denoted $[0, \infty]$, are the non-negative [real numbers](../chapters/sets.llms.md#def-real-numbers) together with an extra [element](../chapters/sets.llms.md#def-element) $\infty$, with $x < \infty$ for every real number $x$ [\[3\]](#ref-wikipedia_extended_real_number_line):
>
> $$[0, \infty] \stackrel{\text{def}}{=}[0, \infty) \cup {\mathopen{}\left\{\infty\right\}\mathclose{}}$$
>
> Addition extends to $[0, \infty]$: for every $x \in [0, \infty]$, both $x + \infty$ and $\infty + x$ are $\infty$.

> **NOTE:**
>
> *Remark 5* (Arithmetic with $\infty$). $\infty$ is not a real number, so some real-number arithmetic does not extend to it: $\infty - \infty$ is left undefined, and $\infty + 1 = \infty + 2$ does not imply $1 = 2$. Measure theory uses $[0, \infty]$ because the size of a set, such as the length of the whole real line, can be infinite [\[3\]](#ref-wikipedia_extended_real_number_line).

> **NOTE:**
>
> **Example 5 (Adding with** $\infty$) In $[0, \infty]$, $2 + 3 = 5$ as usual, while $2 + \infty = \infty$ and $\infty + \infty = \infty$.

> **NOTE:**
>
> **Theorem 1 (The unit interval is not countable)** The interval $[0, 1]$ is not [countable](../chapters/cardinality.llms.md#def-countable-set).

> **NOTE:**
>
> *Proof*. The proof of [Theorem: The real numbers are not countable](../chapters/cardinality.llms.md#thm-reals-uncountable) works with $[0, 1]$ in place of $\mathbb{R}$. The interval $[0, 1]$ is not finite, since it contains the number $\frac{1}{n}$ for every positive integer $n$. The number $d$ that the proof builds has decimal places that are all $4$s and $5$s, so it has only one decimal expansion ([Remark: Numbers with only one decimal expansion](../chapters/cardinality.llms.md#rem-unique-expansion)), and $d \in [0.4, 0.6] \subseteq [0, 1]$. So no sequence of the numbers in $[0, 1]$ lists all of them.

> **NOTE:**
>
> *Remark 6* (Cantor’s diagonal argument). The proofs of [Theorem: The real numbers are not countable](../chapters/cardinality.llms.md#thm-reals-uncountable) and [Theorem 1](#thm-interval-uncountable) are Cantor’s diagonal argument [\[4\]](#ref-wikipedia_cantors_diagonal_argument). Given a list of numbers, each proof builds a number $d$ that differs from the $n$th number of the list in its $n$th decimal place, as the bold digits in [Example: The diagonal number for a list](../chapters/cardinality.llms.md#exm-reals-uncountable) show.

> **NOTE:**
>
> **Exercise 3 (Subsets that every set has)** Let $A = {\mathopen{}\left\{2, 3, 5\right\}\mathclose{}}$.
>
> Which two [subsets](#def-subset) of $A$ would still be subsets of $A$ whatever [elements](../chapters/sets.llms.md#def-element) $A$ had?

> **NOTE:**
>
> *Solution 3*. $A$ has eight [subsets](#def-subset): $\emptyset$, ${\mathopen{}\left\{2\right\}\mathclose{}}$, ${\mathopen{}\left\{3\right\}\mathclose{}}$, ${\mathopen{}\left\{5\right\}\mathclose{}}$, ${\mathopen{}\left\{2, 3\right\}\mathclose{}}$, ${\mathopen{}\left\{2, 5\right\}\mathclose{}}$, ${\mathopen{}\left\{3, 5\right\}\mathclose{}}$, and ${\mathopen{}\left\{2, 3, 5\right\}\mathclose{}}$.
>
> Six of them name particular [elements](../chapters/sets.llms.md#def-element) of $A$, so they stop being subsets if $A$ loses those elements. The other two do not depend on which elements $A$ has. The [empty set](../chapters/sets.llms.md#def-empty-set) $\emptyset$ has no element outside $A$, because it has no element at all. The [set](../chapters/sets.llms.md#def-set) $A$ itself has every one of its elements in $A$. So every set has the empty set and itself as subsets, as the next two [theorems](../chapters/direct-proof.llms.md#def-theorem) state.

> **NOTE:**
>
> **Theorem 2 (The empty set is a subset of every set)** The [empty set](../chapters/sets.llms.md#def-empty-set) is a [subset](#def-subset) of every [set](../chapters/sets.llms.md#def-set) $A$:
>
> $$\emptyset \subseteq A \tag{1}$$

> **NOTE:**
>
> *Proof*. By [Definition 1](#def-subset), $\emptyset \subseteq A$ fails only if some element of $\emptyset$ is not in $A$. The [empty set](../chapters/sets.llms.md#def-empty-set) has no elements, so no such element exists.

> **NOTE:**
>
> **Theorem 3 (Every set is a subset of itself )** Every [set](../chapters/sets.llms.md#def-set) $A$ is a [subset](#def-subset) of itself:
>
> $$A \subseteq A \tag{2}$$

> **NOTE:**
>
> *Proof*. Every element of $A$ is an element of $A$, which is [Definition 1](#def-subset) with $B = A$.

> **NOTE:**
>
> **Exercise 4 (Lamps that could be on)** A traffic signal has three lamps: red, yellow, and green. Each lamp is on or off, and a fault can leave any of them on at the same time, or none.
>
> Which [sets](../chapters/sets.llms.md#def-set) of lamps could be on?

> **NOTE:**
>
> *Solution 4*. [Denote](../chapters/expressions-algorithms.llms.md#def-denotes) the red, yellow, and green lamps by $r$, $y$, and $g$. There are eight [sets](../chapters/sets.llms.md#def-set): $$\emptyset, \quad
> {\mathopen{}\left\{r\right\}\mathclose{}}, \quad {\mathopen{}\left\{y\right\}\mathclose{}}, \quad {\mathopen{}\left\{g\right\}\mathclose{}}, \quad
> {\mathopen{}\left\{r, y\right\}\mathclose{}}, \quad {\mathopen{}\left\{r, g\right\}\mathclose{}}, \quad {\mathopen{}\left\{y, g\right\}\mathclose{}}, \quad
> {\mathopen{}\left\{r, y, g\right\}\mathclose{}}.
> \tag{3}$$
>
> Each one is a [subset](#def-subset) of ${\mathopen{}\left\{r, y, g\right\}\mathclose{}}$, and every subset appears. The [set](../chapters/sets.llms.md#def-set) that holds all eight is the [power set](#def-power-set) of ${\mathopen{}\left\{r, y, g\right\}\mathclose{}}$.

> **NOTE:**
>
> **Definition 12 (Power set)** The **[power set](https://en.wiktionary.org/wiki/power_set)** [\[5\]](#ref-wikipedia_power_set) of a [set](../chapters/sets.llms.md#def-set) $A$, written ${\mathcal{P}\mathopen{}\left(A\right)\mathclose{}}$, is the set of all [subsets](#def-subset) of $A$:
>
> $${\mathcal{P}\mathopen{}\left(A\right)\mathclose{}} \stackrel{\text{def}}{=}{\mathopen{}\left\{S : S \subseteq A\right\}\mathclose{}}$$

> **NOTE:**
>
> Luvreet Sangha lists power sets and matches their elements with bit strings in [2.1.3 Power Set and Bit Strings](https://www.youtube.com/watch?v=f6XxP0zcRPY) (7 min) [\[6\]](#ref-sangha2024discrete).
>
> Trefor Bazett uses power sets to compare sizes of infinite sets in [Power Sets and the Cardinality of the Continuum](https://www.youtube.com/watch?v=-P1zMabaQi8) (15 min) [\[7\]](#ref-bazettdiscrete).

> **NOTE:**
>
> **Example 6 (The power set of a two-element set)**  
>
> The [power set](#def-power-set) of ${\mathopen{}\left\{0, 1\right\}\mathclose{}}$ has four elements:
>
> $${\mathcal{P}\mathopen{}\left({\mathopen{}\left\{0, 1\right\}\mathclose{}}\right)\mathclose{}} = {\mathopen{}\left\{\emptyset, {\mathopen{}\left\{0\right\}\mathclose{}}, {\mathopen{}\left\{1\right\}\mathclose{}}, {\mathopen{}\left\{0, 1\right\}\mathclose{}}\right\}\mathclose{}}$$
>
> It contains the [empty set](../chapters/sets.llms.md#def-empty-set), since the empty set is a [subset](#def-subset) of every [set](../chapters/sets.llms.md#def-set) by [Theorem 2](#thm-empty-subset), and it contains ${\mathopen{}\left\{0, 1\right\}\mathclose{}}$ itself, by [Theorem 3](#thm-subset-reflexive). Its elements are [sets](../chapters/sets.llms.md#def-set): ${\mathopen{}\left\{0\right\}\mathclose{}} \in {\mathcal{P}\mathopen{}\left({\mathopen{}\left\{0, 1\right\}\mathclose{}}\right)\mathclose{}}$, but $0 \notin {\mathcal{P}\mathopen{}\left({\mathopen{}\left\{0, 1\right\}\mathclose{}}\right)\mathclose{}}$.

> **NOTE:**
>
> **Definition 13 (Collection of sets, family of sets)** A **[collection of sets](https://en.wikipedia.org/wiki/Collection_of_sets)** (also called a **[family of sets](https://en.wikipedia.org/wiki/Family_of_sets)**) [\[8\]](#ref-wikipedia_family_of_sets) is a [set](../chapters/sets.llms.md#def-set) whose [elements](../chapters/sets.llms.md#def-element) are themselves sets.

> **NOTE:**
>
> **Example 7 (A collection that is not a power set)**  
>
> The set
>
> $$C = {\mathopen{}\left\{{\mathopen{}\left\{1\right\}\mathclose{}}, {\mathopen{}\left\{1, 2\right\}\mathclose{}}, {\mathopen{}\left\{1, 2, 3\right\}\mathclose{}}\right\}\mathclose{}} \tag{4}$$
>
> is a [collection](#def-collection): each of its three elements is a [set](../chapters/sets.llms.md#def-set). It is not the [power set](#def-power-set) of any set, because every power set contains the [empty set](../chapters/sets.llms.md#def-empty-set) ([Theorem 2](#thm-empty-subset)), and $\emptyset \notin C$. Its elements are sets, but its elements’ elements are numbers: ${\mathopen{}\left\{1\right\}\mathclose{}} \in C$, but $1 \notin C$.

> **NOTE:**
>
> **Exercise 5 (Is the collection containing the empty set equal to the empty set?)** The [collection](#def-collection) ${\mathopen{}\left\{\emptyset\right\}\mathclose{}}$, written in [roster notation](../chapters/sets.llms.md#def-roster-notation), lists one element, the [empty set](../chapters/sets.llms.md#def-empty-set) $\emptyset$. Collections whose elements include $\emptyset$ come up often, since every [power set](#def-power-set) contains $\emptyset$.
>
> Is ${\mathopen{}\left\{\emptyset\right\}\mathclose{}}$ equal to $\emptyset$?
>
> > **TIP:**
> >
> > Compare the elements of the two sets, using [set equality](../chapters/sets.llms.md#def-set-equality).

> **NOTE:**
>
> *Solution 5*. No: ${\mathopen{}\left\{\emptyset\right\}\mathclose{}}$ is not equal to $\emptyset$. The [collection](#def-collection) ${\mathopen{}\left\{\emptyset\right\}\mathclose{}}$ has one element, the [empty set](../chapters/sets.llms.md#def-empty-set). The empty set has no elements. The two [sets](../chapters/sets.llms.md#def-set) do not have the same elements, so they are not equal.

> **NOTE:**
>
> **Proposition 1 (The collection containing the empty set is not the empty set)** The [collection](#def-collection) whose only element is the [empty set](../chapters/sets.llms.md#def-empty-set) is not the empty set:
>
> $${\mathopen{}\left\{\emptyset\right\}\mathclose{}} \neq \emptyset \tag{5}$$

> **NOTE:**
>
> *Proof*. The set ${\mathopen{}\left\{\emptyset\right\}\mathclose{}}$ lists $\emptyset$ in [roster notation](../chapters/sets.llms.md#def-roster-notation), so $\emptyset \in {\mathopen{}\left\{\emptyset\right\}\mathclose{}}$. The empty set has no elements ([Definition: Empty set](../chapters/sets.llms.md#def-empty-set)), so $\emptyset \notin \emptyset$. So ${\mathopen{}\left\{\emptyset\right\}\mathclose{}}$ has an element that $\emptyset$ does not have. Two sets are equal only when they have the same elements ([Definition: Set equality](../chapters/sets.llms.md#def-set-equality)), so ${\mathopen{}\left\{\emptyset\right\}\mathclose{}} \neq \emptyset$.

> **NOTE:**
>
> **Example 8 (The power set of the empty set)**  
>
> The [empty set](../chapters/sets.llms.md#def-empty-set) is a [subset](#def-subset) of itself, by [Theorem 2](#thm-empty-subset). It has no other subset, because every other [set](../chapters/sets.llms.md#def-set) has an element, and that element is not in $\emptyset$. So the [power set](#def-power-set) of $\emptyset$ is
>
> $${\mathcal{P}\mathopen{}\left(\emptyset\right)\mathclose{}} = {\mathopen{}\left\{\emptyset\right\}\mathclose{}} \tag{6}$$
>
> By [Proposition 1](#prp-empty-set-singleton), ${\mathcal{P}\mathopen{}\left(\emptyset\right)\mathclose{}} \neq \emptyset$: the empty set has no elements, but its power set has one.

> **NOTE:**
>
> **Definition 14 (Label)** A **[label](https://en.wiktionary.org/wiki/label)** is a name or symbol attached to an object, so that we can refer to the object and tell it apart from other objects.

> **NOTE:**
>
> **Example 9 (Labels)** The numbers $1, 2, 3$ can label three students in a class list. Then “student 2” refers to one particular student. The letters $A$ and $B$ can label two sets.

> **NOTE:**
>
> **Definition 15 (Index set)** An **[index set](https://en.wikipedia.org/wiki/Index_set)** [\[9\]](#ref-wikipedia_index_set) is a set whose elements are used as [labels](#def-label) for objects. Each element of the index set is called an index.

> **NOTE:**
>
> **Example 10 (Index sets)** The set $\{1, \ldots, n\}$ labels the entries of a vector with $n$ entries. The set of nonnegative real numbers can label moments in time.

> **NOTE:**
>
> **Definition 16 (Indexed family)** An **[indexed family](https://en.wikipedia.org/wiki/Indexed_family)** [\[10\]](#ref-wikipedia_indexed_family) is a collection of objects, one for each element of a given [index set](#def-index-set). The object for the index $i$ is written $a_i$.

> **NOTE:**
>
> **Example 11 (Indexed families)** The entries $x_1, \ldots, x_n$ of a vector are an indexed family of numbers, with index set $\{1, \ldots, n\}$. The functions $f_\theta$, one for each parameter value $\theta$ in a parameter set, are an indexed family of functions.

> **NOTE:**
>
> **Exercise 6 (A family of sets of multiples)** Take the [index set](#def-index-set) $I = {\mathopen{}\left\{2, 3, 4\right\}\mathclose{}}$. For each $i \in I$, let $M_i$ be the [set](../chapters/sets.llms.md#def-set) of multiples of $i$ from $1$ to $12$.
>
> Which sets of this [indexed family](#def-indexed-family) contain $8$?

> **NOTE:**
>
> *Solution 6*. $M_2$ and $M_4$. The [indexed family](#def-indexed-family) has one [set](../chapters/sets.llms.md#def-set) for each [index](#def-index-set):
>
> - $M_2 = {\mathopen{}\left\{2, 4, 6, 8, 10, 12\right\}\mathclose{}}$;
> - $M_3 = {\mathopen{}\left\{3, 6, 9, 12\right\}\mathclose{}}$;
> - $M_4 = {\mathopen{}\left\{4, 8, 12\right\}\mathclose{}}$.

# 2 Counting subsets

> **NOTE:**
>
> **Exercise 7 (Frozen yogurt toppings)** A frozen yogurt shop has five toppings: sprinkles, fudge, granola, berries and nuts. A customer picks two toppings and may pick the same topping twice. The order does not matter: sprinkles then fudge is the same choice as fudge then sprinkles. Counting such choices is a first step toward counting the subsets of a set.
>
> > **TIP:**
> >
> > Write each choice as a [set](../chapters/sets.llms.md#def-set) in [roster notation](../chapters/sets.llms.md#def-roster-notation), such as ${\mathopen{}\left\{\text{sprinkles}, \text{fudge}\right\}\mathclose{}}$. Listing an element twice does not add an element ([Example: Rosters of vowels and clock hours](../chapters/sets.llms.md#exm-roster-notation)). An [ordered pair](../chapters/cartesian-products.llms.md#def-ordered-pair) of toppings keeps the order of the picks.
>
> Compute the number of different choices.

> **NOTE:**
>
> *Solution 7*. There are $15$ choices. Each choice is a [set](../chapters/sets.llms.md#def-set) of one or two toppings:
>
> - **Two different toppings.** With $5$ choices for the first topping and $4$ for the second, there are $5 \cdot 4 = 20$ ways to pick the two in order. Each choice comes from two of these ways, since ${\mathopen{}\left\{\text{nuts}, \text{fudge}\right\}\mathclose{}} = {\mathopen{}\left\{\text{fudge}, \text{nuts}\right\}\mathclose{}}$. That leaves $20 / 2 = 10$ choices.
> - **The same topping twice.** The choice is a set with one [element](../chapters/sets.llms.md#def-element), such as ${\mathopen{}\left\{\text{nuts}\right\}\mathclose{}}$, and there are $5$ of these.
>
> In all, there are $10 + 5 = 15$ choices.

> **NOTE:**
>
> **Definition 17 (Binomial coefficient)** For a [finite set](../chapters/cardinality.llms.md#def-finite-set) $A$ with $n$ elements and a nonnegative integer $k$, the **[binomial coefficient](https://en.wiktionary.org/wiki/binomial_coefficient)** ${\binom{n}{k}}$, read “$n$ choose $k$”, is the number of [subsets](#def-subset) of $A$ that have exactly $k$ elements:
>
> $${\binom{n}{k}} \stackrel{\text{def}}{=}{\mathopen{}\left|{\mathopen{}\left\{S : S \subseteq A \text{ and } {\mathopen{}\left|S\right|\mathclose{}} = k\right\}\mathclose{}}\right|\mathclose{}}$$

> **NOTE:**
>
> **Example 12 (Subsets of** ${\mathopen{}\left\{a, b, c\right\}\mathclose{}}$ by size)  
>
> The [set](../chapters/sets.llms.md#def-set) ${\mathopen{}\left\{a, b, c\right\}\mathclose{}}$ has $3$ elements. Its subsets with exactly $2$ elements are ${\mathopen{}\left\{a, b\right\}\mathclose{}}$, ${\mathopen{}\left\{a, c\right\}\mathclose{}}$ and ${\mathopen{}\left\{b, c\right\}\mathclose{}}$, so ${\binom{3}{2}} = 3$. Its only subset with $0$ elements is the [empty set](../chapters/sets.llms.md#def-empty-set), so ${\binom{3}{0}} = 1$, and its only subset with $3$ elements is ${\mathopen{}\left\{a, b, c\right\}\mathclose{}}$ itself, so ${\binom{3}{3}} = 1$.

> **NOTE:**
>
> **Example 13 (Ordered pairs are not subsets)**  
>
> The [set](../chapters/sets.llms.md#def-set) ${\mathopen{}\left\{a, b, c\right\}\mathclose{}}$ has $6$ [ordered pairs](../chapters/cartesian-products.llms.md#def-ordered-pair) of different elements: $(a, b)$, $(b, a)$, $(a, c)$, $(c, a)$, $(b, c)$ and $(c, b)$. That count is not ${\binom{3}{2}}$, because $(a, b)$ and $(b, a)$ are different pairs but give the same [subset](#def-subset) ${\mathopen{}\left\{a, b\right\}\mathclose{}}$. The [binomial coefficient](#def-binomial-coefficient) ${\binom{3}{2}} = 3$ counts subsets, which ignore order ([Example 12](#exm-binomial-coefficient)).

> **NOTE:**
>
> **Theorem 4 (Choosing two elements)** For every integer $n \ge 0$, the [binomial coefficient](#def-binomial-coefficient) ${\binom{n}{2}}$ is half of $n$ times $n - 1$:
>
> $${\binom{n}{2}} = \frac{n(n - 1)}{2}$$

> **NOTE:**
>
> *Proof* (Counting the choices of two in order). Let $A$ be a [set](../chapters/sets.llms.md#def-set) with $n$ [elements](../chapters/sets.llms.md#def-element). Then $A$ has ${\binom{n}{2}}$ [subsets](#def-subset) with $2$ elements. Count the [ordered pairs](../chapters/cartesian-products.llms.md#def-ordered-pair) $(a, b)$ with $a \in A$, $b \in A$ and $a \neq b$. There are $n$ choices for $a$, and for each of them there are $n - 1$ choices for $b$, so there are $n(n - 1)$ choices of $(a, b)$.
>
> The [set](../chapters/sets.llms.md#def-set) ${\mathopen{}\left\{a, b\right\}\mathclose{}}$ is a subset of $A$ with $2$ elements, and it equals ${\mathopen{}\left\{b, a\right\}\mathclose{}}$. So each $2$-element subset of $A$ comes from exactly two of these ordered pairs, namely $(a, b)$ and $(b, a)$. Hence $n(n - 1) = 2 {\binom{n}{2}}$, and dividing both sides by $2$ gives the claim.

> **NOTE:**
>
> **Example 14 (Pairs from three and from five elements)**  
>
> By [Theorem 4](#thm-binomial-two), ${\binom{3}{2}} = \frac{3 \cdot 2}{2} = 3$, which matches the three subsets listed in [Example 12](#exm-binomial-coefficient). Likewise ${\binom{5}{2}} = \frac{5 \cdot 4}{2} = 10$, the number of ways to pick two different toppings from five in [Solution 7](#sol-toppings).

> **NOTE:**
>
> **Exercise 8 (Choosing two elements with repeats allowed)** Let $S$ be a set with $N$ elements. Choose two elements of $S$, where the same element may be chosen twice and the order does not matter. The five-topping choices of [Exercise 7](#exr-toppings) are the case $N = 5$, and the same count arises whenever two items are drawn from $N$ kinds with repeats allowed.
>
> > **TIP:**
> >
> > Split the choices by whether the two elements differ, as in [Solution 7](#sol-toppings), and count the first kind with the [binomial coefficient](#def-binomial-coefficient) and [Theorem 4](#thm-binomial-two).
>
> Compute the number of different choices as a formula in $N$.

> **NOTE:**
>
> *Solution 8*. There are ${\binom{N + 1}{2}}$ choices. As in [Solution 7](#sol-toppings), each choice is a [set](../chapters/sets.llms.md#def-set) ${\mathopen{}\left\{a, b\right\}\mathclose{}}$ with $a, b \in S$, and the set has one of two forms.
>
> - **Two different [elements](../chapters/sets.llms.md#def-element).** These are the $2$-element [subsets](#def-subset) of $S$, and there are ${\binom{N}{2}} = \frac{N(N - 1)}{2}$ of them by [Theorem 4](#thm-binomial-two).
> - **The same element twice.** These are the sets ${\mathopen{}\left\{a\right\}\mathclose{}}$ with $a \in S$, and there are $N$ of them.
>
> The sum $\frac{N(N - 1)}{2} + N$ equals $\frac{N(N + 1)}{2}$, which is ${\binom{N + 1}{2}}$ by [Theorem 4](#thm-binomial-two) with $n = N + 1$.

> **NOTE:**
>
> **Example 15 (Adding the two counts of choices with repeats)**  
>
> In a [set](../chapters/sets.llms.md#def-set) with $N$ [elements](../chapters/sets.llms.md#def-element), [Theorem 4](#thm-binomial-two) counts $\frac{N(N - 1)}{2}$ choices of two different elements. Another $N$ choices take one element twice. Their sum is the one that [Solution 8](#sol-pairs-with-repetition) uses:
>
> $$\begin{aligned}
> \frac{N(N - 1)}{2} + N
> &= \frac{N(N - 1)}{2} + \frac{2N}{2}
> && \text{writing } N = \tfrac{2N}{2} \\
> &= \frac{N(N - 1) + 2N}{2}
> && \text{adding the fractions} \\
> &= \frac{N((N - 1) + 2)}{2}
> && \text{factoring out } N \\
> &= \frac{N(N + 1)}{2}
> && \text{adding } -1 + 2
> \end{aligned}
> \tag{7}$$

> **NOTE:**
>
> **Example 16 (Checking the count on five toppings)**  
>
> Choosing two of $N$ [elements](../chapters/sets.llms.md#def-element), with repeats allowed and the order ignored, gives ${\binom{N + 1}{2}}$ choices, as [Solution 8](#sol-pairs-with-repetition) shows.
>
> For the five toppings of [Exercise 7](#exr-toppings), $N = 5$, and [Theorem 4](#thm-binomial-two) with $n = 6$ gives:
>
> $$\begin{aligned}
> {\binom{6}{2}} &= \frac{6 \cdot 5}{2} \\
> &= 15
> \end{aligned}
> \tag{8}$$
>
> [Solution 7](#sol-toppings) also counts $15$ choices.

# Definitions on this page

- [Definition 1 (Subset)](#def-subset)
- [Definition 2 (Strict subset, proper subset)](#def-strict-subset)
- [Definition 3 (Superset)](#def-superset)
- [Definition 4 (Strict superset)](#def-strict-superset)
- [Definition 5 (Lower bound and upper bound)](#def-bound)
- [Definition 6 (Interval)](#def-interval)
- [Definition 7 (Closed interval)](#def-closed-interval)
- [Definition 8 (Open interval)](#def-open-interval)
- [Definition 9 (Half-open intervals)](#def-half-open-interval)
- [Definition 10 (Unbounded intervals)](#def-unbounded-interval)
- [Definition 11 (Extended non-negative real numbers)](#def-extended-nonneg-reals)
- [Definition 12 (Power set)](#def-power-set)
- [Definition 13 (Collection of sets, family of sets)](#def-collection)
- [Definition 14 (Label)](#def-label)
- [Definition 15 (Index set)](#def-index-set)
- [Definition 16 (Indexed family)](#def-indexed-family)
- [Definition 17 (Binomial coefficient)](#def-binomial-coefficient)

# References

\[1\]

Wikipedia contributors, “Subset — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Subset>

\[2\]

Wikipedia contributors, “Interval (mathematics) — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Interval_(mathematics)>

\[3\]

Wikipedia contributors, “Extended real number line — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Extended_real_number_line>

\[4\]

Wikipedia contributors, “Cantor’s diagonal argument — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Cantor%27s_diagonal_argument>

\[5\]

Wikipedia contributors, “Power set — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Power_set>

\[6\]

L. Sangha, “Discrete math (full course), math 51, santa clara university.” YouTube playlist, 2024. Available: <https://www.youtube.com/playlist?list=PLShth7hrtLHOsT1pv0cvxP00rq1m6vETw>

\[7\]

T. Bazett, “Discrete math (full course: Sets, logic, proofs, probability, graph theory, etc).” YouTube playlist. Available: <https://www.youtube.com/playlist?list=PLHXZ9OQGMqxersk8fUxiUMSIx0DBqsKZS>

\[8\]

Wikipedia contributors, “Family of sets — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Family_of_sets>

\[9\]

Wikipedia contributors, “Index set — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Index_set>

\[10\]

Wikipedia contributors, “Indexed family — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Indexed_family>

Back to top
