# Cartesian Products

Code

Ordered pairs, tuples and Cartesian products

Published

Last modified: 2027-01-01 21:56:10 (PST)

> **NOTE:**
>
> Adapted from Kameron Decker Harris’s Fall 2026 lecture notes “Sets 0” to “Sets 3”, which are typed transcriptions of Scott Wehrwein’s Spring 2025 handwritten lecture notes. These come from those notes:
>
> - [tuples](#def-tuple) and [Cartesian products](#def-cartesian-product), including products of three sets.
>
> The exercises are new.

> **NOTE:**
>
> After this chapter, you can:
>
> - write out the [tuples](#def-tuple) of a [Cartesian product](#def-cartesian-product);
> - describe a [set](../chapters/sets.llms.md#def-set) of choices as a Cartesian product.

# 1 Ordered pairs and tuples

> **NOTE:**
>
> **Exercise 1 (Sandwich orders)** A sandwich shop makes sandwiches on rye or wheat bread, with a filling of ham, cheese or tomato. List every choice of one bread and one filling, writing each choice as (bread, filling).

> **NOTE:**
>
> *Solution 1*. (rye, ham), (rye, cheese), (rye, tomato), (wheat, ham), (wheat, cheese) and (wheat, tomato).

> **NOTE:**
>
> **Definition 1 (Ordered pair)** An **[ordered pair](https://en.wiktionary.org/wiki/ordered_pair)** [\[1\]](#ref-wikipedia_ordered_pair) $(a, b)$ is a pair of objects listed in order, with $a$ first and $b$ second; two ordered pairs are equal, $(a, b) = (c, d)$, when $a = c$ and $b = d$.

> **NOTE:**
>
> **Definition 2 (Tuple)** For a [non-negative integer](../chapters/sets.llms.md#def-nonnegative-integers) $n$, an $n$-tuple [\[2\]](#ref-wikipedia_tuple) $(a_1, a_2, \ldots, a_n)$ is a list of $n$ objects in order. Two $n$-tuples are equal when their entries are equal in each position.

> **NOTE:**
>
> **Example 1 (Tuples are not sets)**  
>
> - $(1, 2) \ne (2, 1)$, because their first entries differ, but ${\mathopen{}\left\{1, 2\right\}\mathclose{}} = {\mathopen{}\left\{2, 1\right\}\mathclose{}}$, because order does not matter in a set ([Definition: Set](../chapters/sets.llms.md#def-set)).
> - $(4, 4, 1)$ is a $3$-tuple whose first two entries are equal, but ${\mathopen{}\left\{4, 4, 1\right\}\mathclose{}} = {\mathopen{}\left\{1, 4\right\}\mathclose{}}$ has two elements.

> **NOTE:**
>
> **Example 2 (Dates as tuples)**  
>
> A calendar date can be written as a $3$-[tuple](#def-tuple) (year, month, day), such as $(2027, 1, 4)$ for 4 January 2027. The $3$-tuples $(2027, 1, 4)$ and $(2027, 4, 1)$ are not the same, because their second entries differ, and they name different days. An [ordered pair](#def-ordered-pair) is a $2$-tuple.

> **NOTE:**
>
> **Exercise 2 (Two pairs that are equal)** Let $x$ and $y$ be [real numbers](../chapters/sets.llms.md#def-real-numbers) with $(x + y, \, x - y) = (7, 1)$.
>
> What are $x$ and $y$?

> **NOTE:**
>
> *Solution 2*. By the definition of an [ordered pair](#def-ordered-pair), the first entries must match, and the second entries must match, so
>
> $$\begin{aligned}
> x + y &= 7
> \\ x - y &= 1.
> \end{aligned}
> \tag{1}$$
>
> Adding the two equations gives $2x = 8$, so $x = 4$. Then $y = 7 - 4 = 3$.

# 2 Cartesian products

> **NOTE:**
>
> **Definition 3 (Cartesian product)** The **[Cartesian product](https://en.wiktionary.org/wiki/cartesian_product)** [\[3\]](#ref-wikipedia_cartesian_product) of [sets](../chapters/sets.llms.md#def-set) $A$ and $B$, written $A \times B$, is the set of [ordered pairs](#def-ordered-pair) whose first entry is in $A$ and whose second entry is in $B$:
>
> $$A \times B \stackrel{\text{def}}{=}{\mathopen{}\left\{(a, b) : a \in A \text{ and } b \in B\right\}\mathclose{}}$$

> **NOTE:**
>
> Trefor Bazett forms the Cartesian product of two sets in [Cartesian Product of Two Sets A x B](https://www.youtube.com/watch?v=ufjEv-5nmcA) (7 min) [\[4\]](#ref-bazettdiscrete).
>
> Luvreet Sangha defines the Cartesian product in [2.1.4 Cartesian Product](https://www.youtube.com/watch?v=HPZT9I2oU3k) (4 min) [\[5\]](#ref-sangha2024discrete).

> **NOTE:**
>
> **Definition 4 (Cartesian product of several sets)**  
>
> For a [non-negative integer](../chapters/sets.llms.md#def-nonnegative-integers) $n$ and [sets](../chapters/sets.llms.md#def-set) $A_1, A_2, \ldots, A_n$, the **Cartesian product** [\[3\]](#ref-wikipedia_cartesian_product) $A_1 \times A_2 \times \cdots \times A_n$ is the [set](../chapters/sets.llms.md#def-set) of $n$-[tuples](#def-tuple) whose $i$th entry is in $A_i$ for each $i$:
>
> $$A_1 \times \cdots \times A_n \stackrel{\text{def}}{=}{\mathopen{}\left\{(a_1, \ldots, a_n) : a_i \in A_i \text{ for each } i\right\}\mathclose{}}$$

> **NOTE:**
>
> **Example 3 (Cartesian products)**  
>
> - The choices in [Exercise 1](#exr-menu) are the Cartesian product ${\mathopen{}\left\{\text{rye}, \text{wheat}\right\}\mathclose{}} \times {\mathopen{}\left\{\text{ham}, \text{cheese}, \text{tomato}\right\}\mathclose{}}$ ([Definition 3](#def-cartesian-product)).
> - ${\mathopen{}\left\{\text{ham}, \text{cheese}, \text{tomato}\right\}\mathclose{}} \times {\mathopen{}\left\{\text{rye}, \text{wheat}\right\}\mathclose{}}$ is a different set: it holds $(\text{ham}, \text{rye})$, which is not $(\text{rye}, \text{ham})$ ([Example 1](#exm-tuple-not-set)).
> - $\mathbb{R}\times \mathbb{R}$ is the set of points $(x, y)$ in the plane.
> - Adding a choice of drink gives $3$-tuples ([Definition 4](#def-cartesian-product-many)), such as $(\text{rye}, \text{ham}, \text{tea}) \in {\mathopen{}\left\{\text{rye}, \text{wheat}\right\}\mathclose{}} \times {\mathopen{}\left\{\text{ham}, \text{cheese}, \text{tomato}\right\}\mathclose{}} \times {\mathopen{}\left\{\text{tea}, \text{juice}\right\}\mathclose{}}$.

> **NOTE:**
>
> **Example 4 (Cartesian products)**  
>
> - ${\mathopen{}\left\{1, 2\right\}\mathclose{}} \times {\mathopen{}\left\{5, 6\right\}\mathclose{}} = {\mathopen{}\left\{(1, 5), (1, 6), (2, 5), (2, 6)\right\}\mathclose{}}$. The pair $(5, 1)$ is not in it, because its first entry, $5$, is not in ${\mathopen{}\left\{1, 2\right\}\mathclose{}}$; so $(1, 5) \ne (5, 1)$.
> - The results of rolling a die twice form ${\mathopen{}\left\{1, \ldots, 6\right\}\mathclose{}} \times {\mathopen{}\left\{1, \ldots, 6\right\}\mathclose{}}$, which has $6 \cdot 6 = 36$ elements, such as $(3, 5)$: a 3 on the first roll and a 5 on the second.
> - $[0, 2] \times [0, 3]$ is the set of points $(x, y)$ in the plane with $0 \le x \le 2$ and $0 \le y \le 3$: a rectangle of width $2$ and height $3$.

[Figure 1](#fig-dice-product) draws the product of two die rolls as a grid of points.

Show code

``` downlit
rolls <- expand.grid(first = 1:6, second = 1:6)
rolls$marked <- rolls$first == 3 & rolls$second == 5

ggplot2::ggplot(rolls) +
  ggplot2::aes(x = first, y = second, colour = marked, size = marked) +
  ggplot2::geom_point() +
  ggplot2::scale_x_continuous(breaks = 1:6) + # check-unexplained-choices: allow
  ggplot2::scale_y_continuous(breaks = 1:6) + # check-unexplained-choices: allow
  ggplot2::scale_colour_manual(
    values = c("FALSE" = "#0072B2", "TRUE" = "#D55E00"),
    guide = "none"
  ) +
  ggplot2::scale_size_manual(
    values = c("FALSE" = 2, "TRUE" = 4),
    guide = "none"
  ) +
  ggplot2::coord_equal() +
  ggplot2::labs(x = "First roll", y = "Second roll") +
  ggplot2::theme_minimal()
```

[![A six by six grid of 36 points, with the first roll from 1 to 6 on the horizontal axis and the second roll from 1 to 6 on the vertical axis. The point at first roll 3 and second roll 5 is larger and drawn in a different color from the other 35.](cartesian-products_files/figure-html/dice-product-plot-1.png)](cartesian-products_files/figure-html/dice-product-plot-1.png "Figure 1: Each point is one of the 36 ordered pairs in the Cartesian product {\mathopen{}\left\{1, \ldots, 6\right\}\mathclose{}} \times {\mathopen{}\left\{1, \ldots, 6\right\}\mathclose{}} of two die rolls. The larger point is (3, 5): a 3 on the first roll and a 5 on the second.")

Figure 1: Each point is one of the $36$ [ordered pairs](#def-ordered-pair) in the [Cartesian product](#def-cartesian-product) ${\mathopen{}\left\{1, \ldots, 6\right\}\mathclose{}} \times {\mathopen{}\left\{1, \ldots, 6\right\}\mathclose{}}$ of two die rolls. The larger point is $(3, 5)$: a 3 on the first roll and a 5 on the second.

> **NOTE:**
>
> **Exercise 3 (An element of a product)**  
>
> Which is an [element](../chapters/sets.llms.md#def-element) of the [Cartesian product](#def-cartesian-product) ${\mathopen{}\left\{1, 2\right\}\mathclose{}} \times {\mathopen{}\left\{2, 3\right\}\mathclose{}}$?
>
> 1.  ${\mathopen{}\left\{1, 3\right\}\mathclose{}}$
> 2.  $(3, 2)$
> 3.  $(2, 2)$
> 4.  $6$

> **NOTE:**
>
> *Solution 3*. (c). The first entry $2$ is in ${\mathopen{}\left\{1, 2\right\}\mathclose{}}$, and the second entry $2$ is in ${\mathopen{}\left\{2, 3\right\}\mathclose{}}$.
>
> - Choice (a) is a [set](../chapters/sets.llms.md#def-set), not an [ordered pair](#def-ordered-pair).
> - Choice (b) has its entries in the wrong order: $3 \notin {\mathopen{}\left\{1, 2\right\}\mathclose{}}$.
> - Choice (d) multiplies numbers, but each [element](../chapters/sets.llms.md#def-element) of a product of two sets is an ordered pair.

# 3 Sets written as products

> **NOTE:**
>
> **Exercise 4 (The seats of a small theater)** A small theater has rows A, B, and C, and each row has seats 1 to 4. A ticket names a seat by its row and its number, such as $(\text{B}, 3)$.
>
> What [Cartesian product](#def-cartesian-product) is the [set](../chapters/sets.llms.md#def-set) of all the seats?

> **NOTE:**
>
> *Solution 4*. The rows form one [set](../chapters/sets.llms.md#def-set) and the seat numbers form another, so the set of seats is
>
> $${\mathopen{}\left\{\text{A}, \text{B}, \text{C}\right\}\mathclose{}} \times {\mathopen{}\left\{1, 2, 3, 4\right\}\mathclose{}}.
> \tag{2}$$
>
> The row comes first in this [Cartesian product](#def-cartesian-product), because it comes first on the ticket.

> **NOTE:**
>
> **Exercise 5 (Two broken seats)** In the theater of [Exercise 4](#exr-theater-seats), exactly two seats are broken: $(\text{A}, 1)$ and $(\text{B}, 2)$.
>
> Explain why the [set](../chapters/sets.llms.md#def-set) of broken seats is not a [Cartesian product](#def-cartesian-product) $X \times Y$ of any two sets $X$ and $Y$.

> **NOTE:**
>
> *Solution 5*. Suppose that the [set](../chapters/sets.llms.md#def-set) of broken seats were a [Cartesian product](#def-cartesian-product) $X \times Y$. Since $(\text{A}, 1)$ is in it, $\text{A} \in X$. Since $(\text{B}, 2)$ is in it, $2 \in Y$. Then $(\text{A}, 2)$ would be in $X \times Y$ too, but seat $(\text{A}, 2)$ is not broken.
>
> A Cartesian product holds every choice of a first entry with every choice of a second entry.

> **NOTE:**
>
> **Example 5 (Three coin flips)**  
>
> Let $C = {\mathopen{}\left\{H, T\right\}\mathclose{}}$ be the faces of a coin. The ways three flips can come out form the [Cartesian product](#def-cartesian-product-many) $C \times C \times C$, whose elements are the eight $3$-[tuples](#def-tuple)
>
> $$(H, H, H), (H, H, T), (H, T, H), (H, T, T), (T, H, H), (T, H, T), (T, T, H), (T, T, T).$$
>
> For example, $(H, T, T)$ is heads on the first flip and tails on the second and third.

> **NOTE:**
>
> **Exercise 6 (The colors of a screen)** Computers often store the color of a dot on the screen as a $3$-[tuple](#def-tuple) $(r, g, b)$: the amounts of red, green, and blue light, in that order. Each amount is an [integer](../chapters/sets.llms.md#def-integers) from 0 to 255. For example, $(255, 0, 0)$ is pure red.
>
> What [Cartesian product](#def-cartesian-product-many) is the [set](../chapters/sets.llms.md#def-set) of all the colors?

> **NOTE:**
>
> *Solution 6*. Let $S = {\mathopen{}\left\{0, 1, 2, \ldots, 255\right\}\mathclose{}}$ be the [set](../chapters/sets.llms.md#def-set) of amounts. Each of the three entries can be any [element](../chapters/sets.llms.md#def-element) of $S$, so the set of colors is
>
> $$S \times S \times S.
> \tag{3}$$
>
> It is a [Cartesian product](#def-cartesian-product-many) that uses the same set three times, as in [Example 5](#exm-cartesian-product-many).

# Definitions on this page

- [Definition 1 (Ordered pair)](#def-ordered-pair)
- [Definition 2 (Tuple)](#def-tuple)
- [Definition 3 (Cartesian product)](#def-cartesian-product)
- [Definition 4 (Cartesian product of several sets)](#def-cartesian-product-many)

# References

\[1\]

Wikipedia contributors, “Ordered pair — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Ordered_pair>

\[2\]

Wikipedia contributors, “Tuple — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Tuple>

\[3\]

Wikipedia contributors, “Cartesian product — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Cartesian_product>

\[4\]

T. Bazett, “Discrete math (full course: Sets, logic, proofs, probability, graph theory, etc).” YouTube playlist. Available: <https://www.youtube.com/playlist?list=PLHXZ9OQGMqxersk8fUxiUMSIx0DBqsKZS>

\[5\]

L. Sangha, “Discrete math (full course), math 51, santa clara university.” YouTube playlist, 2024. Available: <https://www.youtube.com/playlist?list=PLShth7hrtLHOsT1pv0cvxP00rq1m6vETw>

Back to top
