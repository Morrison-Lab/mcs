# Sets

Code

Elements, sets of numbers, and set-builder notation

Published

Last modified: 2026-12-31 19:46:44 (PST)

> **NOTE:**
>
> Adapted from Kameron Decker Harris’s Fall 2026 lecture notes “Sets 0” to “Sets 3”, which are typed transcriptions of Scott Wehrwein’s Spring 2025 handwritten lecture notes. These come from those notes:
>
> - roster notation, and that order and repetition do not matter in a set;
> - the table of sets of numbers;
> - [set-builder notation](#def-set-builder) with a test and with an [expression](../chapters/expressions-algorithms.llms.md#def-expression).
>
> The sections follow the order of those notes: [roster notation](#def-roster-notation) comes before [set-builder notation](#def-set-builder). The exercises are new.

> **NOTE:**
>
> After this chapter, you can:
>
> - write a [set](#def-set) in [roster notation](#def-roster-notation) and in [set-builder notation](#def-set-builder), with a test or with an [expression](#def-set-builder-expression);
> - check whether an object is an [element](#def-element) of a set;
> - check from the definition whether an [integer](#def-integers) is [even or odd](#def-even-odd).

# 1 Sets and their elements

> **NOTE:**
>
> **Exercise 1 (Days that begin with T)** Let $W$ be the set of days of the week whose English names begin with the letter T. List the elements of $W$.

> **NOTE:**
>
> *Solution 1*. $W = {\mathopen{}\left\{\text{Tuesday}, \text{Thursday}\right\}\mathclose{}}$.

> **NOTE:**
>
> **Definition 1 (Set)**  
>
> Informally, a **[set](https://en.wikipedia.org/wiki/Set_(mathematics))** is a collection of distinct objects.

> **NOTE:**
>
> **Definition 2 (Element)**  
>
> The objects in a [set](#def-set) are its **[elements](https://en.wiktionary.org/wiki/element)** [\[1\]](#ref-wikipedia_element_mathematics). The notation $a \in A$ means that $a$ is an element of the set $A$, and $a \notin A$ means that $a$ is not an element of $A$.

> **NOTE:**
>
> **Definition 3 (Set equality)** Two [sets](#def-set) are **equal** when they have exactly the same [elements](#def-element) [\[2\]](#ref-wikipedia_set_mathematics).

> **NOTE:**
>
> **Example 1 (Order and repetition do not change a set)** Compare the [sets](#def-set) $A = {\mathopen{}\left\{1, 2\right\}\mathclose{}}$ and $B = {\mathopen{}\left\{2, 1, 1\right\}\mathclose{}}$, using [Definition 3](#def-set-equality).
>
> The [elements](#def-element) of $A$ are $1$ and $2$, and both are elements of $B$. The elements of $B$ are also $1$ and $2$, and both are elements of $A$. So the two sets have exactly the same elements. In symbols, $A = B$.
>
> The order in which $B$ is written does not matter, and neither does the repeated $1$. The first two panels of [Figure 1](#fig-set-equality) compare $A$ and $B$.

> **NOTE:**
>
> **Example 2 (One element is enough to tell two sets apart)** Compare the [sets](#def-set) $A = {\mathopen{}\left\{1, 2\right\}\mathclose{}}$ and $C = {\mathopen{}\left\{1, 3\right\}\mathclose{}}$, using [Definition 3](#def-set-equality).
>
> The number $2$ is an [element](#def-element) of $A$, but $2 \notin C$. So the two sets do not have exactly the same elements. In symbols, $A \ne C$.
>
> The sets share the element $1$, but one element that belongs to only one of them is enough to show that they are not [equal](#def-set-equality). The first and last panels of [Figure 1](#fig-set-equality) compare $A$ and $C$.

Show code

``` downlit
# One row per number as written, centered above the numbers 1, 2, 3.
written <- tibble::tribble(
  ~set,            ~position, ~number,
  "A = {1, 2}",    1.5,       1,
  "A = {1, 2}",    2.5,       2,
  "B = {2, 1, 1}", 1,         2,
  "B = {2, 1, 1}", 2,         1,
  "B = {2, 1, 1}", 3,         1,
  "C = {1, 3}",    1.5,       1,
  "C = {1, 3}",    2.5,       3
)

# Every candidate number in every panel, marked by whether an arrow reaches it.
set_names <- unique(written$set)
candidates <- expand.grid(number = 1:3, set = set_names)
written_keys <- paste(written$set, written$number)
candidate_keys <- paste(candidates$set, candidates$number)
is_element <- candidate_keys %in% written_keys
candidates$membership <- ifelse(is_element, "element", "not an element")

membership_colors <- c("element" = "#56B4E9", "not an element" = "white")
arrow_length <- grid::unit(0.08, "inches")
arrow_head <- grid::arrow(length = arrow_length)
key_border <- ggplot2::element_rect(colour = "grey40")
strip_text <- ggplot2::element_text(size = 13)
panel_gap <- grid::unit(0.5, "inches")
x_limits <- c(0.7, 3.3)
y_limits <- c(-0.15, 1.12)

written |>
  ggplot2::ggplot() +
  ggplot2::geom_segment(
    ggplot2::aes(x = position, y = 0.88, xend = number, yend = 0.16),
    arrow = arrow_head,
    colour = "grey40"
  ) +
  ggplot2::geom_text(
    ggplot2::aes(x = position, y = 1, label = number),
    size = 5
  ) +
  ggplot2::geom_label(
    data = candidates,
    ggplot2::aes(x = number, y = 0, label = number, fill = membership),
    size = 5,
    key_glyph = "polygon"
  ) +
  ggplot2::scale_fill_manual(values = membership_colors) +
  ggplot2::scale_y_continuous(limits = y_limits) +
  ggplot2::scale_x_continuous(limits = x_limits) +
  ggplot2::facet_wrap(~set) +
  ggplot2::theme_void() +
  ggplot2::theme(
    legend.position = "bottom",
    legend.key = key_border,
    panel.spacing.x = panel_gap,
    strip.text = strip_text
  )
```

[![Three panels, one for each written set. In each panel the numbers as written are in the top row, and an arrow runs from each one to the same number in the bottom row, which holds the numbers 1, 2, and 3. The arrows for A, written 1, 2, reach 1 and 2. The arrows for B, written 2, 1, 1, also reach only 1 and 2. The arrows for C, written 1, 3, reach 1 and 3.](sets_files/figure-html/set-equality-plot-1.png)](sets_files/figure-html/set-equality-plot-1.png "Figure 1: Three written sets and the numbers they contain. The top row of each panel shows the numbers as written, and each arrow points to the same number in the bottom row. A and B reach the same numbers, so they are equal. C reaches 3 instead of 2, so it is not equal to A.")

Figure 1: Three written [sets](#def-set) and the numbers they contain. The top row of each panel shows the numbers as written, and each arrow points to the same number in the bottom row. $A$ and $B$ reach the same numbers, so they are [equal](#def-set-equality). $C$ reaches $3$ instead of $2$, so it is not equal to $A$.

> **NOTE:**
>
> *Remark 1* (Naive and formal set theory). [Definition 1](#def-set) is the informal (“naive”) notion of a set, which is all these notes need. Formal set theory states axioms for sets instead [\[2\]](#ref-wikipedia_set_mathematics). One of those axioms, the *axiom of extensionality*, is [Definition 3](#def-set-equality): two sets are equal when they have exactly the same [elements](#def-element).

> **NOTE:**
>
> *Remark 2* (Russell’s paradox). The naive view of [Remark 1](#rem-naive-set) lets any description of objects define a [set](#def-set). That freedom leads to a [contradiction](../chapters/equivalence-negation.llms.md#def-contradiction) known as *Russell’s paradox* [\[3, Sec. 1.10\]](#ref-hammack2018book). Suppose that $R$ is a set whose [elements](#def-element) are exactly the sets that are not elements of themselves. If $R \in R$, then $R$ is a set that is an element of itself, so $R \notin R$. If $R \notin R$, then $R$ is a set that is not an element of itself, so $R \in R$. Each case contradicts itself, so no such set $R$ exists. The [axioms](../chapters/direct-proof.llms.md#def-axiom) of formal set theory avoid the paradox by saying which descriptions define sets.

> **NOTE:**
>
> Trefor Bazett introduces sets, their notation and their properties in [Intro to Sets](https://www.youtube.com/watch?v=B1v2-nGXNzs) (7 min) [\[4\]](#ref-bazettdiscrete).
>
> Luvreet Sangha defines sets and subsets in [2.1.1 Sets and Subsets](https://www.youtube.com/watch?v=fobOw_nP4jI) (7 min) [\[5\]](#ref-sangha2024discrete).

> **NOTE:**
>
> **Example 3 (Sets of die rolls)** The possible results of rolling a six-sided die form the set ${\mathopen{}\left\{1, 2, 3, 4, 5, 6\right\}\mathclose{}}$, with $3 \in {\mathopen{}\left\{1, 2, 3, 4, 5, 6\right\}\mathclose{}}$ and $7 \notin {\mathopen{}\left\{1, 2, 3, 4, 5, 6\right\}\mathclose{}}$. The sets ${\mathopen{}\left\{1, 2, 3\right\}\mathclose{}}$ and ${\mathopen{}\left\{3, 2, 1\right\}\mathclose{}}$ are equal, because they have the same elements; the order in which the elements are listed does not matter.

> **NOTE:**
>
> **Definition 4 (Roster notation)** Writing a [set](#def-set) by listing its elements between braces, as in ${\mathopen{}\left\{1, 2, 3\right\}\mathclose{}}$, is called **[roster notation](https://en.wikipedia.org/wiki/Roster_notation)** [\[2\]](#ref-wikipedia_set_mathematics). An ellipsis, “$\ldots$”, can stand for elements that follow a clear pattern, as in ${\mathopen{}\left\{10, 20, 30, \ldots, 90\right\}\mathclose{}}$.

> **NOTE:**
>
> **Example 4 (Rosters of vowels and clock hours)**  
>
> In [roster notation](#def-roster-notation), the vowels of English are ${\mathopen{}\left\{a, e, i, o, u\right\}\mathclose{}}$, and the hours on a clock face are ${\mathopen{}\left\{1, 2, 3, \ldots, 12\right\}\mathclose{}}$, where the ellipsis stands for the hours from $4$ to $11$. Listing an [element](#def-element) twice does not add an element, and the order in which they are written does not matter: ${\mathopen{}\left\{a, a, e\right\}\mathclose{}}$, ${\mathopen{}\left\{e, a\right\}\mathclose{}}$ and ${\mathopen{}\left\{a, e\right\}\mathclose{}}$ are the same [set](#def-set), since they have the same elements.

# 2 Integers, rational numbers, and real numbers

> **NOTE:**
>
> **Definition 5 (Integers)** The **[integers](https://en.wiktionary.org/wiki/integers)** [\[6\]](#ref-wikipedia_integer) are the whole numbers, together with their negatives and $0$:
>
> $$\mathbb{Z} \stackrel{\text{def}}{=}\mathopen{}\left\{\ldots, -3, -2, -1, 0, 1, 2, 3, \ldots\right\}\mathclose{}$$
>
> An **integer** is an [element](#def-element) of $\mathbb{Z}$.

> **NOTE:**
>
> **Definition 6 (Positive integers)** The integers ([Definition 5](#def-integers)) greater than $0$ are the **[positive integers](https://en.wikipedia.org/wiki/Positive_integers)**.

> **NOTE:**
>
> **Definition 7 (Negative integers)** The integers ([Definition 5](#def-integers)) less than $0$ are the **[negative integers](https://en.wikipedia.org/wiki/Negative_integers)**.

> **NOTE:**
>
> **Example 5 (Integers and non-integers)**  
>
> - $-7$, $0$, and $12$ are integers.
> - $\frac{1}{2}$ and $-2.5$ are not integers.
> - $\frac{6}{3}$ is an integer, because $\frac{6}{3} = 2$.

> **NOTE:**
>
> **Exercise 2 (Two times something, plus maybe one)** Write each of $14$, $15$, $-7$ and $0$ as $2k$ or as $2k + 1$, for an integer $k$.

> **NOTE:**
>
> *Solution 2*.
>
> - $14 = 2 \cdot 7$.
> - $15 = 2 \cdot 7 + 1$.
> - $-7 = 2 \cdot (-4) + 1$.
> - $0 = 2 \cdot 0$.

> **NOTE:**
>
> **Definition 8 (Even integer)** An integer ([Definition 5](#def-integers)) $n$ is **even** [\[7\]](#ref-wikipedia_parity_mathematics) if $n = 2k$ for some integer $k$.

> **NOTE:**
>
> **Definition 9 (Odd integer)** An integer ([Definition 5](#def-integers)) $n$ is **odd** [\[7\]](#ref-wikipedia_parity_mathematics) if $n = 2k + 1$ for some integer $k$.

> **NOTE:**
>
> **Example 6 (Even and odd integers)**  
>
> - $6$ is even, because $6 = 2 \cdot 3$.
> - $0$ is even, because $0 = 2 \cdot 0$.
> - $-3$ is odd, because $-3 = 2 \cdot(-2) + 1$.
> - $7$ is odd, because $7 = 2 \cdot 3 + 1$.
> - $2.5$ is neither even nor odd, because it is not an integer.

> **NOTE:**
>
> **Definition 10 (Non-negative integers, natural numbers)**  
>
> The **non-negative integers** are the [integers](#def-integers) greater than or equal to $0$ [\[8\]](#ref-wikipedia_non-negative_integers):
>
> $${\mathbb{Z}_{\geq 0}}\stackrel{\text{def}}{=}\mathopen{}\left\{0, 1, 2, 3, \ldots\right\}\mathclose{} \tag{1}$$
>
> The international standard ISO 80000-2 calls this [set](#def-set) the natural numbers and denotes it $\mathbb{N}$ [\[9\]](#ref-iso80000_2_2019), [\[10\]](#ref-wikipedia_natural_number).

> **NOTE:**
>
> **Exercise 3 (Which numbers are natural?)** List the [natural numbers](#def-nonnegative-integers) less than 3. Is your answer the same in every textbook?

> **NOTE:**
>
> *Solution 3*. The answer depends on whether the source counts $0$ as a natural number:
>
> - if the [natural numbers](#def-nonnegative-integers) start at $0$, they are $0$, $1$, and $2$;
> - if the natural numbers start at $1$, they are $1$ and $2$.
>
> Both conventions are in common use, so the answer is not the same in every textbook. These notes follow ISO 80000-2, under which the natural numbers are the [non-negative integers](#def-nonnegative-integers), so here they are $0$, $1$, and $2$.

> **NOTE:**
>
> These notes follow ISO 80000-2, which includes $0$ in $\mathbb{N}$, as the earlier standard ISO 31-11 (1978) did. Other sources may define $\mathbb{N}$ differently, so check each source’s definition before reading its formulas:
>
> - Many sources start $\mathbb{N}$ at $1$ instead.
> - To remove the ambiguity, some sources write $\mathbb{N}_1$ or $\mathbb{Z}^+$ for $\mathopen{}\left\{1, 2, 3, \ldots\right\}\mathclose{}$, and $\mathbb{N}_0$ or $\mathbb{Z}^{0+}$ for $\mathopen{}\left\{0, 1, 2, \ldots\right\}\mathclose{}$.
> - Some older texts write $J$ for the [natural numbers](#def-nonnegative-integers).
>
> These notes denote the [non-negative integers](#def-nonnegative-integers) by ${\mathbb{Z}_{\geq 0}}$, and say “[positive integer](#def-positive-integer)” for numbers that start at $1$.
>
> Source: [Wikipedia, “Natural number”, “Terminology and notation” and “Zero as natural number”](https://en.wikipedia.org/w/index.php?title=Natural_number&oldid=1388446538), which cites ISO 80000-2:2019 and the textbooks using each notation.

> **NOTE:**
>
> Sources differ in the words they use:
>
> - “[Positive integers](#def-positive-integer)” ($\mathopen{}\left\{1, 2, 3, \ldots\right\}\mathclose{}$) and “[non-negative integers](#def-nonnegative-integers)” ($\mathopen{}\left\{0, 1, 2, \ldots\right\}\mathclose{}$) are unambiguous.
> - “Whole numbers” usually includes $0$, but can also mean all of the [integers](#def-integers), negative ones included.
> - “Counting numbers” usually starts at $1$, but some sources include $0$.
>
> Source: [Wikipedia, “Natural number”, “Terminology and notation”](https://en.wikipedia.org/w/index.php?title=Natural_number&oldid=1388446538).

> **NOTE:**
>
> **Definition 11 (Rational numbers)**  
>
> A **rational number** [\[11\]](#ref-wikipedia_rational_number) is a number that can be written as a fraction $\frac{a}{b}$, where $a$ and $b$ are [integers](#def-integers) and the denominator $b$ is not zero. We denote the [set](#def-set) of rational numbers by $\mathbb{Q}$.

> **NOTE:**
>
> **Example 7 (Rational numbers)**  
>
> - $\frac{3}{4}$ is rational, with $a = 3$ and $b = 4$.
> - $0.75$ is rational, because $0.75 = \frac{3}{4}$.
> - Every integer is rational: for example, $-5 = \frac{-5}{1}$.
> - $0.333\ldots$, with the $3$s repeating forever, is rational, because $0.333\ldots = \frac{1}{3}$.

> **NOTE:**
>
> **Definition 12 (Real numbers)** A **real number** [\[12\]](#ref-wikipedia_real_number) is a number that can be written as a decimal expansion: an integer part, followed by a decimal point and a finite or infinite list of decimal places after it. Equivalently, the real numbers are the points on the number line. The [set](#def-set) of real numbers is written $\mathbb{R}$.

> **NOTE:**
>
> *Remark 3* (A working definition). [Definition 12](#def-real-numbers) is a working definition, not a construction: it does not say what an infinite decimal expansion is, or how to add or multiply two of them. Rudin [\[13, Appendix to Chapter 1\]](#ref-rudin1976principles) constructs the [real numbers](#def-real-numbers) rigorously. Some real numbers have two decimal expansions: for example, $0.999\ldots$ and $1.000\ldots$ are the same real number, $1$.

> **NOTE:**
>
> **Example 8 (Real numbers)**  
>
> - $3$, $-0.5$, and $\frac{1}{3} = 0.333\ldots$ are real numbers.
> - $\pi = 3.14159\ldots$ is a real number.
> - Every rational number ([Definition 11](#def-rational-numbers)) is a real number, so ${\mathbb{Z}_{\geq 0}}\subseteq \mathbb{Z} \subseteq \mathbb{Q} \subseteq \mathbb{R}$.

> **NOTE:**
>
> **Definition 13 (Reciprocal (multiplicative inverse))** The **reciprocal** (also called the **multiplicative inverse**) [\[14\]](#ref-wikipedia_multiplicative_inverse) of a nonzero [real number](#def-real-numbers) $x$ is the real number $\frac{1}{x}$ whose product with $x$ is $1$:
>
> $$x \cdot \frac{1}{x} = 1$$

> **NOTE:**
>
> **Example 9 (Reciprocals)**  
>
> - The [reciprocal](#def-reciprocal) of $5$ is $\frac{1}{5} = 0.2$, because $5 \cdot 0.2 = 1$.
> - The reciprocal of $0.25$ is $4$, because $0.25 \cdot 4 = 1$.
> - The reciprocal of the fraction $\frac{2}{3}$ is $\frac{3}{2}$, because $\frac{2}{3} \cdot \frac{3}{2} = 1$.
> - $0$ has no reciprocal, because $0 \cdot y = 0$ for every real number $y$.

> **NOTE:**
>
> *Remark 4* (Sets of numbers). These notes use these sets of numbers:
>
> | Symbol | Name | Elements |
> |:--:|:---|:---|
> | ${\mathbb{Z}_{\geq 0}}$ | [non-negative integers](#def-nonnegative-integers) | $0, 1, 2, \ldots$ |
> | $\mathbb{Z}$ | [integers](#def-integers) | $\ldots, -2, -1, 0, 1, 2, \ldots$ |
> | $\mathbb{Q}$ | [rational numbers](#def-rational-numbers) | fractions $\frac{a}{b}$ of integers with $b \ne 0$ |
> | $\mathbb{R}$ | [real numbers](#def-real-numbers) | decimal expansions |

# 3 Set-builder notation

> **NOTE:**
>
> **Exercise 4 (Non-negative integers with small cubes)** List the [non-negative integers](#def-nonnegative-integers) $n$ with $n^3 < 100$.

> **NOTE:**
>
> *Solution 4*. $0$, $1$, $2$, $3$ and $4$, whose cubes are $0$, $1$, $8$, $27$ and $64$. Every other [non-negative integer](#def-nonnegative-integers) $n$ has $n \ge 5$, so $n^3 \ge 125$, which is not less than $100$.

> **NOTE:**
>
> **Definition 14 (Set-builder notation)**  
>
> Let $A$ be a [set](#def-set), and let ${P\mathopen{}\left(x\right)\mathclose{}}$ be a condition that is true or false for each [element](#def-element) $x$ of $A$: a [predicate](../chapters/propositional-logic.llms.md#def-predicate) whose [domain](../chapters/predicates-quantifiers.llms.md#def-domain-of-discourse) is $A$. The **set-builder notation** ${{\mathopen{}\left\{x\in A : {P\mathopen{}\left(x\right)\mathclose{}}\right\}\mathclose{}}}$ denotes the set of [elements](#def-element) $x$ of $A$ for which ${P\mathopen{}\left(x\right)\mathclose{}}$ is true [\[15\]](#ref-wiktionary_set-builder_notation), [\[16\]](#ref-wikipedia_set_builder_notation).

> **NOTE:**
>
> Trefor Bazett compares roster and set-builder notation in [Set-Roster vs Set-Builder notation](https://www.youtube.com/watch?v=aTlR03t1dTQ) (5 min) [\[4\]](#ref-bazettdiscrete).

> **NOTE:**
>
> **Example 10 (Even die rolls in set-builder notation)** ${\mathopen{}\left\{x \in {\mathopen{}\left\{1, 2, 3, 4, 5, 6\right\}\mathclose{}} : x \text{ is even}\right\}\mathclose{}} = {\mathopen{}\left\{2, 4, 6\right\}\mathclose{}}$ is the set of [even](#def-even-odd) rolls, and ${\mathopen{}\left\{x \in \mathbb{R}: x > 0\right\}\mathclose{}}$ is the set of positive [real numbers](#def-real-numbers).

> **NOTE:**
>
> **Exercise 5 (The loads that an elevator can carry)** An elevator can carry a load of at most 1000 kilograms. A load can weigh any amount from 0 kilograms up, and the amount need not be a whole number.
>
> Express the [set](#def-set) of the loads that the elevator can carry, in kilograms, in [set-builder notation](#def-set-builder).

> **NOTE:**
>
> *Solution 5*. A load is a [real number](#def-real-numbers), and the test has two parts:
>
> $${\mathopen{}\left\{x \in \mathbb{R}: x \ge 0 \text{ and } x \le 1000\right\}\mathclose{}}.
> \tag{2}$$
>
> Without the first part, $-5$ would be in the [set](#def-set), and no load weighs $-5$ kilograms.

> **NOTE:**
>
> **Exercise 6 (Checking loads against the set)** Let $L$ be the [set](#def-set) of loads, in kilograms, that the elevator of [Exercise 5](#exr-elevator-loads) can carry.
>
> Which of the numbers $0$, $999.9$, $1000$, and $1000.1$ are [elements](#def-element) of $L$?

> **NOTE:**
>
> *Solution 6*. The first three are [elements](#def-element) of $L$. Each is a [real number](#def-real-numbers) that is at least $0$ and at most $1000$. The number $0$ is itself at least $0$, and $1000$ is itself at most $1000$.
>
> $1000.1 \notin L$, because $1000.1 > 1000$.

> **NOTE:**
>
> **Definition 15 (Empty set)** The **[empty set](https://en.wiktionary.org/wiki/empty_set)** [\[17\]](#ref-wikipedia_empty_set), denoted $\emptyset$, is the [set](#def-set) that has no [elements](#def-element).

> **NOTE:**
>
> *Remark 5* (Other notation for the empty set). Other sources write ${\mathopen{}\left\{\right\}\mathclose{}}$ for $\emptyset$ [\[17\]](#ref-wikipedia_empty_set). Some sources call it the **null set**, but in measure theory a “null set” usually means a set of [measure zero](https://morrison-lab.github.io/mds/measures-measure-spaces.html#def-measure-zero), which need not be empty. For example, the interval $[0, 0] = {\mathopen{}\left\{0\right\}\mathclose{}}$ has length $0 - 0 = 0$, so it is a null set in that sense, but it is not empty, because $0 \in {\mathopen{}\left\{0\right\}\mathclose{}}$.

> **NOTE:**
>
> Luvreet Sangha defines the empty set and the cardinality of a set in [2.1.2 Empty Set and Cardinality](https://www.youtube.com/watch?v=yKcnMFCzEdo) (7 min) [\[5\]](#ref-sangha2024discrete).

> **NOTE:**
>
> **Example 11 (Impossible die rolls)** No roll of a six-sided die is greater than 6, so ${\mathopen{}\left\{x \in {\mathopen{}\left\{1, 2, 3, 4, 5, 6\right\}\mathclose{}} : x > 6\right\}\mathclose{}} = \emptyset$.

> **NOTE:**
>
> **Definition 16 (Vacuous truth)** A statement of the form “every element of $A$ has property $P$” is **vacuously true** [\[18\]](#ref-wikipedia_vacuous_truth) when $A$ is the [empty set](#def-empty-set): $A$ has no elements, so no element of $A$ fails to have property $P$.

> **NOTE:**
>
> **Example 12 (Every impossible die roll is even)** The set of die rolls greater than 6 is $\emptyset$ ([Example 11](#exm-empty-set)). So “every die roll greater than 6 is even” is [vacuously true](#def-vacuous-truth), and so is “every die roll greater than 6 is odd”: there is no such roll to fail either statement.

> **NOTE:**
>
> **Exercise 7 (Compare two sets with no elements)** Let $E_1$ and $E_2$ be [sets](#def-set) that have no [elements](#def-element).
>
> Decide whether $E_1 = E_2$, using [set equality](#def-set-equality).

> **NOTE:**
>
> *Solution 7*. Yes: $E_1 = E_2$. Neither [set](#def-set) has an [element](#def-element), so “every element of $E_1$ is an element of $E_2$” is [vacuously true](#def-vacuous-truth), and so is “every element of $E_2$ is an element of $E_1$”. The two sets have the same elements, so they are [equal](#def-set-equality).

> **NOTE:**
>
> **Theorem 1 (There is only one empty set)** Any two [sets](#def-set) $E_1$ and $E_2$ that have no [elements](#def-element) are [equal](#def-set-equality):
>
> $$E_1 = E_2 \tag{3}$$

> **NOTE:**
>
> *Proof*. Neither set has any elements, so every element of $E_1$ is an element of $E_2$ and vice versa, [vacuously](#def-vacuous-truth). Sets with the same elements are [equal](#def-set-equality).

> **NOTE:**
>
> **Definition 17 (Set-builder notation with an expression)** For a [set](#def-set) $A$ and an [expression](../chapters/expressions-algorithms.llms.md#def-expression) ${f\mathopen{}\left(x\right)\mathclose{}}$ that names an object for each [element](#def-element) $x$ of $A$, the notation ${{\mathopen{}\left\{{f\mathopen{}\left(x\right)\mathclose{}} : x\in A\right\}\mathclose{}}}$ stands for the set of the objects ${f\mathopen{}\left(x\right)\mathclose{}}$ for $x\in A$ [\[16\]](#ref-wikipedia_set_builder_notation).

> **NOTE:**
>
> **Example 13 (Squaring die rolls)**  
>
> Squaring each possible roll of a six-sided die gives the [set](#def-set)
>
> $${\mathopen{}\left\{x^2 : x \in {\mathopen{}\left\{1, 2, 3, 4, 5, 6\right\}\mathclose{}}\right\}\mathclose{}} = {\mathopen{}\left\{1, 4, 9, 16, 25, 36\right\}\mathclose{}},$$
>
> written in [set-builder notation with an expression](#def-set-builder-expression). Two choices of $x$ can give the same $x^2$, and that object is then one element of the set: ${\mathopen{}\left\{x^2 : x \in {\mathopen{}\left\{-2, -1, 0, 1, 2\right\}\mathclose{}}\right\}\mathclose{}} = {\mathopen{}\left\{0, 1, 4\right\}\mathclose{}}$, since $(-2)^2 = 2^2$ and $(-1)^2 = 1^2$.

> **NOTE:**
>
> **Example 14 (Two ways to build a set)**  
>
> - The numbers of [Exercise 4](#exr-small-cubes) form the [set](#def-set) ${\mathopen{}\left\{n \in {\mathbb{Z}_{\geq 0}}: n^3 < 100\right\}\mathclose{}} = {\mathopen{}\left\{0, 1, 2, 3, 4\right\}\mathclose{}}$, written in [set-builder notation](#def-set-builder).
> - Their cubes form the set ${\mathopen{}\left\{n^3 : n \in {\mathopen{}\left\{0, 1, 2, 3, 4\right\}\mathclose{}}\right\}\mathclose{}} = {\mathopen{}\left\{0, 1, 8, 27, 64\right\}\mathclose{}}$, written in [set-builder notation with an expression](#def-set-builder-expression).
> - ${\mathopen{}\left\{2^k : k \in {\mathbb{Z}_{\geq 0}}\right\}\mathclose{}} = {\mathopen{}\left\{1, 2, 4, 8, \ldots\right\}\mathclose{}}$, the [powers](https://morrison-lab.github.io/mds/algebra-basics.html#def-power) of $2$.
> - $\mathbb{Q}= {\mathopen{}\left\{\frac{a}{b} : a \in \mathbb{Z},\ b \in \mathbb{Z},\ b \ne 0\right\}\mathclose{}}$, the [rational numbers](#def-rational-numbers).

> **NOTE:**
>
> **Exercise 8 (The fares that a taxi can charge)** A taxi charges 4 dollars, plus 3 dollars for each full mile of the ride. A ride can be shorter than one mile.
>
> Express the [set](#def-set) of possible fares, in dollars, in [set-builder notation with an expression](#def-set-builder-expression).

> **NOTE:**
>
> *Solution 8*. The number $m$ of full miles is a [non-negative integer](#def-nonnegative-integers), and the fare is then $4 + 3m$ dollars:
>
> $${\mathopen{}\left\{4 + 3 m : m \in {\mathbb{Z}_{\geq 0}}\right\}\mathclose{}} = {\mathopen{}\left\{4, 7, 10, 13, \ldots\right\}\mathclose{}}.
> \tag{4}$$
>
> The fare for a ride shorter than one mile is the [element](#def-element) $4$, where $m = 0$.

> **NOTE:**
>
> **Exercise 9 (Turning an expression into a roster)** Express ${\mathopen{}\left\{n (n - 3) : n \in {\mathopen{}\left\{0, 1, 2, 3\right\}\mathclose{}}\right\}\mathclose{}}$ in [roster notation](#def-roster-notation).

> **NOTE:**
>
> *Solution 9*. The [expression](../chapters/expressions-algorithms.llms.md#def-expression) $n (n - 3)$ gives $0$ for $n = 0$ and for $n = 3$, and it gives $-2$ for $n = 1$ and for $n = 2$. A [set](#def-set) does not count repeats, so the four choices of $n$ give two [elements](#def-element):
>
> $${\mathopen{}\left\{n (n - 3) : n \in {\mathopen{}\left\{0, 1, 2, 3\right\}\mathclose{}}\right\}\mathclose{}} = {\mathopen{}\left\{-2, 0\right\}\mathclose{}}.
> \tag{5}$$

> **NOTE:**
>
> - **After this:** [CSCI 401](https://web4u.banner.wwu.edu/pls/wwis/bwckctlg.p_disp_course_detail?cat_term_in=202710&subj_code_in=CSCI&crse_numb_in=401)
>
> Each link opens the course's catalog entry. The topic-by-topic links are on [Where CSCI 201 Fits](https://morrison-lab.github.io/csci201/chapters/course-connections.html).

What builds on this page in CSCI 201: arrows lead from this page's topics, in bold, to later topics. A solid arrow joins two CSCI 201 topics in the order the notes teach them. A dashed arrow is an inferred link: the later topic uses the earlier one, but no syllabus or catalog description links them. Each box's color names the notes site that teaches it: blue for Math for Computer Science and orange for Discrete Structures for Computing. See the [full topic map](https://morrison-lab.github.io/csci201/chapters/topic-map.html).

``` mermaid
%% generated by tools/course_connections.py from data/course-connections.yml; do not edit
flowchart TB
  t_predicates["predicates and quantifiers"]
  t_sets["sets"]
  t_set_proofs["proofs with sets"]
  t_functions["functions"]
  t_relations["relations"]
  t_sets --> t_functions
  t_sets -.-> t_predicates
  t_sets --> t_set_proofs
  t_sets -.-> t_relations
  style t_predicates fill:#DCEAF9,stroke:#1565C0,stroke-width:2px
  style t_sets fill:#DCEAF9,stroke:#1565C0,stroke-width:4px,font-weight:bold
  style t_set_proofs fill:#DCEAF9,stroke:#1565C0,stroke-width:2px
  style t_functions fill:#DCEAF9,stroke:#1565C0,stroke-width:2px
  style t_relations fill:#FCE6CF,stroke:#E65100,stroke-width:2px
  click t_predicates "https://morrison-lab.github.io/mcs/chapters/predicates-quantifiers.html" "Open the notes" _blank
  click t_set_proofs "https://morrison-lab.github.io/mcs/chapters/set-proofs.html" "Open the notes" _blank
  click t_functions "https://morrison-lab.github.io/mcs/chapters/functions.html" "Open the notes" _blank
  click t_relations "https://morrison-lab.github.io/dsc/chapters/relations.html" "Open the notes" _blank
```

# Definitions on this page

- [Definition 1 (Set)](#def-set)
- [Definition 2 (Element)](#def-element)
- [Definition 3 (Set equality)](#def-set-equality)
- [Definition 4 (Roster notation)](#def-roster-notation)
- [Definition 5 (Integers)](#def-integers)
- [Definition 6 (Positive integers)](#def-positive-integer)
- [Definition 7 (Negative integers)](#def-negative-integer)
- [Definition 8 (Even integer)](#def-even-odd)
- [Definition 9 (Odd integer)](#def-odd)
- [Definition 10 (Non-negative integers, natural numbers)](#def-nonnegative-integers)
- [Definition 11 (Rational numbers)](#def-rational-numbers)
- [Definition 12 (Real numbers)](#def-real-numbers)
- [Definition 13 (Reciprocal (multiplicative inverse))](#def-reciprocal)
- [Definition 14 (Set-builder notation)](#def-set-builder)
- [Definition 15 (Empty set)](#def-empty-set)
- [Definition 16 (Vacuous truth)](#def-vacuous-truth)
- [Definition 17 (Set-builder notation with an expression)](#def-set-builder-expression)

# References

\[1\]

Wikipedia contributors, “Element (mathematics) — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Element_(mathematics)>

\[2\]

Wikipedia contributors, “Set (mathematics) — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Set_(mathematics)>

\[3\]

R. Hammack, *Book of proof*, 3rd ed. Richmond, Virginia: Richard Hammack, 2018. Available: <https://richardhammack.github.io/BookOfProof/>

\[4\]

T. Bazett, “Discrete math (full course: Sets, logic, proofs, probability, graph theory, etc).” YouTube playlist. Available: <https://www.youtube.com/playlist?list=PLHXZ9OQGMqxersk8fUxiUMSIx0DBqsKZS>

\[5\]

L. Sangha, “Discrete math (full course), math 51, santa clara university.” YouTube playlist, 2024. Available: <https://www.youtube.com/playlist?list=PLShth7hrtLHOsT1pv0cvxP00rq1m6vETw>

\[6\]

Wikipedia contributors, “Integer — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Integer>

\[7\]

Wikipedia contributors, “Parity (mathematics) — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Parity_(mathematics)>

\[8\]

Wikipedia contributors, “Non-negative integers — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Non-negative_integers>

\[9\]

International Organization for Standardization, “ISO 80000-2:2019, quantities and units — part 2: mathematics.” 2019. Available: <https://www.iso.org/standard/64973.html>

\[10\]

Wikipedia contributors, “Natural number — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Natural_number>

\[11\]

Wikipedia contributors, “Rational number — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Rational_number>

\[12\]

Wikipedia contributors, “Real number — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Real_number>

\[13\]

W. Rudin, *Principles of mathematical analysis*, 3rd ed. in International series in pure and applied mathematics. New York: McGraw-Hill, 1976.

\[14\]

Wikipedia contributors, “Multiplicative inverse — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Multiplicative_inverse>

\[15\]

Wiktionary contributors, “Set-builder notation — Wiktionary, the free dictionary.” 2026. Available: <https://en.wiktionary.org/wiki/set-builder_notation>

\[16\]

Wikipedia contributors, “Set-builder notation — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Set-builder_notation>

\[17\]

Wikipedia contributors, “Empty set — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Empty_set>

\[18\]

Wikipedia contributors, “Vacuous truth — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Vacuous_truth>

Back to top
