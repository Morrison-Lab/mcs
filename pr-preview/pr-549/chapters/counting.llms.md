# Counting

Code

The addition and product principles, permutations, combinations, inclusion-exclusion and the pigeonhole principle

Published

Last modified: 2026-12-27 21:41:25 (PST)

> **NOTE:**
>
> The topics of this chapter follow chapters 9 to 12 of Vladlen Koltun’s CS 103X lecture notes [\[1\]](#ref-koltun2008cs103x):
>
> - the addition and product principles;
> - permutations;
> - combinations and the formula for binomial coefficients;
> - inclusion-exclusion;
> - the pigeonhole principle.
>
> Everything else is new: the exercises, the examples, the theorems’ wording and their proofs.
>
> [Pascal’s rule](#thm-pascal-rule) is adapted from Definition 8.4.1 of [*Discrete Mathematics for Computer Science: An open educational resource*](https://icsatkcc.github.io/DM4CS/section8_4-recursion.html) by L.J. Miller (2019), licensed [CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/). This adaptation is shared under the same license. The book gives the rule as a [recursive definition](../chapters/recursion.llms.md#def-recursive-definition), and here it is a theorem. Its proof, [Exercise 7](#exr-concerto-sets-winter), and [Example 7](#exm-pascal-triangle) are new.

> **NOTE:**
>
> After this chapter, you can:
>
> - count a [union](../chapters/set-operations.llms.md#def-union) of [disjoint sets](../chapters/set-operations.llms.md#def-disjoint-sets) with the [addition principle](#thm-addition-principle);
> - count a [Cartesian product](../chapters/cartesian-products.llms.md#def-cartesian-product) with the [product principle](#thm-product-principle);
> - count the $k$-permutations of a [set](../chapters/sets.llms.md#def-set), and its [subsets](../chapters/subsets.llms.md#def-subset) of size $k$ with a [binomial coefficient](../chapters/subsets.llms.md#def-binomial-coefficient);
> - count a union of two sets that overlap with [inclusion-exclusion](#thm-inclusion-exclusion);
> - count the [derangements](#def-derangement) of a small set with inclusion-exclusion;
> - show that two [elements](../chapters/sets.llms.md#def-element) share an [image](../chapters/functions.llms.md#def-image) with the [pigeonhole principle](#thm-pigeonhole).

# 1 Lock codes

> **NOTE:**
>
> **Exercise 1 (Codes for a bike lock)** A bike lock has four dials, and each dial shows one of the ten digits 0 to 9. A code is the four digits in order, such as 0 4 4 7. How many codes are there?

> **NOTE:**
>
> *Solution 1*. There are 10 choices for the first dial. For each of them there are 10 choices for the second dial, so the first two dials have $10 \cdot 10 = 100$ settings. Going on dial by dial, there are $10 \cdot 10 \cdot 10 \cdot 10 = 10\,000$ codes. [Figure 1](#fig-lock-codes-tree) draws these choices as a [tree](https://morrison-lab.github.io/dsc/chapters/rooted-trees.html#def-rooted-tree) of prefixes, where a prefix of a code is an initial [string](../chapters/recursion.llms.md#def-string) of it, such as 04 for the code 0447.
>
> This answer multiplies the number of choices at each step. The [product principle](#thm-product-principle) says why that is right.
>
> Show code
>
> ``` downlit
> # knitr runs a chapter's chunks in chapters/, so the package's R/ is "../R".
> helpers <- c(
>   "format_count", "next_symbols", "prefix_tree_layout",
>   "prefix_tree_counts", "plot_prefix_tree"
> )
> for (helper in helpers) source(file.path("..", "R", paste0(helper, ".R")))
> plot_prefix_tree(
>   alphabet = as.character(0:9),
>   path = c("0", "4", "4", "7"),
>   example = "the code 0447 of the exercise"
> )
> ```
>
> [![A tree drawn with its root, labeled empty, at the top. The root has ten children, the one-digit prefixes 0 to 9. Only prefix 0 shows its children, the ten prefixes 00 to 09; the other nine end in dashed stubs. Of those, only 04 shows its children, 040 to 049, and of those, only 044 shows its children, the ten codes 0440 to 0449, with 0447 highlighted. Labels at the right count each level: 10 prefixes, 10 times 10 = 100 prefixes, 10 times 10 times 10 = 1000 prefixes, and 10 times 10 times 10 times 10 = 10 000 codes.](counting_files/figure-html/lock-codes-tree-plot-1.png)](counting_files/figure-html/lock-codes-tree-plot-1.png "Figure 1: This tree shows the codes of Exercise 1, cut down to one path. Each node is a prefix of a code, and its children add one more digit, so each prefix has 10 children and the leaves at the bottom are the codes. Only the prefixes on the path to 0447 show their children. Every other prefix has 10 children too, left out at its dashed stub.")
>
> Figure 1: This [tree](https://morrison-lab.github.io/dsc/chapters/rooted-trees.html#def-rooted-tree) shows the codes of [Exercise 1](#exr-lock-codes), cut down to one path. Each node is a prefix of a code, and its children add one more digit, so each prefix has 10 children and the leaves at the bottom are the codes. Only the prefixes on the path to 0447 show their children. Every other prefix has 10 children too, left out at its dashed stub.

> **NOTE:**
>
> **Exercise 2 (Codes for a bike lock with four different digits)** How many codes for the lock of [Exercise 1](#exr-lock-codes) use four different digits?

> **NOTE:**
>
> *Solution 2*. There are still 10 choices for the first dial, but only 9 for the second, since it must differ from the first, then 8 for the third and 7 for the fourth. So $10 \cdot 9 \cdot 8 \cdot 7 = 5040$ codes use four different digits. [Figure 2](#fig-lock-codes-distinct-tree) draws these choices as a [tree](https://morrison-lab.github.io/dsc/chapters/rooted-trees.html#def-rooted-tree) of prefixes, where a prefix of a code is an initial [string](../chapters/recursion.llms.md#def-string) of it, such as 04 for the code 0471.
>
> The count of [permutations](#thm-permutations-count) gives this answer as a formula.
>
> Show code
>
> ``` downlit
> # knitr runs a chapter's chunks in chapters/, so the package's R/ is "../R".
> helpers <- c(
>   "format_count", "next_symbols", "prefix_tree_layout",
>   "prefix_tree_counts", "plot_prefix_tree"
> )
> for (helper in helpers) source(file.path("..", "R", paste0(helper, ".R")))
> plot_prefix_tree(
>   alphabet = as.character(0:9),
>   path = c("0", "4", "7", "1"),
>   distinct = TRUE
> )
> ```
>
> [![A tree drawn with its root, labeled empty, at the top. The root has ten children, the one-digit prefixes 0 to 9. Only prefix 0 shows its children, the nine prefixes 01 to 09; the other nine one-digit prefixes end in dashed stubs. Of those, only 04 shows its children, the eight prefixes 041, 042, 043, 045, 046, 047, 048, and 049, and of those, only 047 shows its children, the seven codes 0471, 0472, 0473, 0475, 0476, 0478, and 0479. Labels at the right count each level: 10 prefixes, 10 times 9 = 90 prefixes, 10 times 9 times 8 = 720 prefixes, and 10 times 9 times 8 times 7 = 5040 codes.](counting_files/figure-html/lock-codes-distinct-tree-plot-1.png)](counting_files/figure-html/lock-codes-distinct-tree-plot-1.png "Figure 2: This tree shows the codes of Exercise 2, cut down to one path. A prefix’s children add one digit that the prefix does not already use, so a prefix of length 0, 1, 2, or 3 has 10, 9, 8, or 7 children. Only the prefixes on the path to 0471 show their children. Every other prefix of the same length has as many children, left out at its dashed stub.")
>
> Figure 2: This [tree](https://morrison-lab.github.io/dsc/chapters/rooted-trees.html#def-rooted-tree) shows the codes of [Exercise 2](#exr-lock-codes-distinct), cut down to one path. A prefix’s children add one digit that the prefix does not already use, so a prefix of length 0, 1, 2, or 3 has 10, 9, 8, or 7 children. Only the prefixes on the path to 0471 show their children. Every other prefix of the same length has as many children, left out at its dashed stub.

# 2 The addition and product principles

> **NOTE:**
>
> **Theorem 1 (Addition principle: the size of a union of two disjoint finite sets is the sum of their sizes)** If $A$ and $B$ are [disjoint](../chapters/set-operations.llms.md#def-disjoint-sets) [finite sets](../chapters/cardinality.llms.md#def-finite-set), then the [cardinality](../chapters/cardinality.llms.md#def-cardinality) of their [union](../chapters/set-operations.llms.md#def-union) is the sum of their cardinalities:
>
> $${\mathopen{}\left|A \cup B\right|\mathclose{}} = {\mathopen{}\left|A\right|\mathclose{}} + {\mathopen{}\left|B\right|\mathclose{}}.
> \tag{1}$$

> **NOTE:**
>
> *Proof*. Let $m = {\mathopen{}\left|A\right|\mathclose{}}$ and $n = {\mathopen{}\left|B\right|\mathclose{}}$. List the elements of $A$ as $a_1, \ldots, a_m$, each exactly once, and the elements of $B$ as $b_1, \ldots, b_n$. The combined list $a_1, \ldots, a_m, b_1, \ldots, b_n$ has $m + n$ entries, and every element of $A \cup B$ appears in it. No element appears twice: each list has no repeats, and no element of $A$ is also an element of $B$, because $A \cap B = \emptyset$. So the combined list names each element of $A \cup B$ exactly once, and ${\mathopen{}\left|A \cup B\right|\mathclose{}} = m + n$.

> **NOTE:**
>
> Trefor Bazett adds the sizes of [disjoint sets](../chapters/set-operations.llms.md#def-disjoint-sets) in [The summation rule for disjoint unions](https://www.youtube.com/watch?v=gLfpNYg9Hyk) (6 min) [\[2\]](#ref-bazettdiscrete).
>
> Luvreet Sangha splits counting problems into cases and adds the counts in [6.1.2 Counting Problems with Addition (Cases)](https://www.youtube.com/watch?v=6kn69pgVOOU) (5 min) [\[3\]](#ref-sangha2024discrete).

> **NOTE:**
>
> **Example 1 (Choosing one course)**  
>
> A student must take one more course, either one of the 4 mathematics courses offered this term or one of the 6 computer science courses. No course is in both [lists](../chapters/recursion.llms.md#def-list), so the two [sets](../chapters/sets.llms.md#def-set) of courses are [disjoint](../chapters/set-operations.llms.md#def-disjoint-sets), and by the [addition principle](#thm-addition-principle) the student has $4 + 6 = 10$ choices.

> **NOTE:**
>
> *Remark 1* (More than two sets). Applying the [addition principle](#thm-addition-principle) once for each new [set](../chapters/sets.llms.md#def-set), an [induction](../chapters/induction.llms.md#def-proof-by-induction) on the number of sets shows that the [union](../chapters/set-operations.llms.md#def-union) of [pairwise disjoint](../chapters/set-operations.llms.md#def-pairwise-disjoint) [finite sets](../chapters/cardinality.llms.md#def-finite-set) $A_1, \ldots, A_k$ has ${\mathopen{}\left|A_1\right|\mathclose{}} + \cdots + {\mathopen{}\left|A_k\right|\mathclose{}}$ elements.

> **NOTE:**
>
> **Theorem 2 (Product principle: the size of a Cartesian product of two finite sets is the product of their sizes)** If $A$ and $B$ are [finite sets](../chapters/cardinality.llms.md#def-finite-set), then the [cardinality](../chapters/cardinality.llms.md#def-cardinality) of their [Cartesian product](../chapters/cartesian-products.llms.md#def-cartesian-product) is the product of their cardinalities:
>
> $${\mathopen{}\left|A \times B\right|\mathclose{}} = {\mathopen{}\left|A\right|\mathclose{}} \cdot {\mathopen{}\left|B\right|\mathclose{}}.
> \tag{2}$$

> **NOTE:**
>
> *Proof*. Let $n = {\mathopen{}\left|B\right|\mathclose{}}$. We prove the claim by [induction](../chapters/induction.llms.md#def-proof-by-induction) on $m = {\mathopen{}\left|A\right|\mathclose{}}$.
>
> [Base case](../chapters/induction.llms.md#def-proof-by-induction), $m = 0$: then $A$ is the [empty set](../chapters/sets.llms.md#def-empty-set), so $A \times B$ has no [ordered pairs](../chapters/cartesian-products.llms.md#def-ordered-pair), and ${\mathopen{}\left|A \times B\right|\mathclose{}} = 0 = 0 \cdot n$.
>
> Inductive step: suppose the claim holds for every [set](../chapters/sets.llms.md#def-set) with $m$ elements, and let ${\mathopen{}\left|A\right|\mathclose{}} = m + 1$. Choose an element $a$ of $A$, and let $A'$ be $A$ with $a$ removed, a set with $m$ elements. Each pair in $A \times B$ has first entry $a$ or first entry in $A'$, and not both, so $A \times B$ is the [union](../chapters/set-operations.llms.md#def-union) of the [disjoint sets](../chapters/set-operations.llms.md#def-disjoint-sets) ${\mathopen{}\left\{a\right\}\mathclose{}} \times B$ and $A' \times B$. The pairs $(a, b)$ in ${\mathopen{}\left\{a\right\}\mathclose{}} \times B$ match the elements $b$ of $B$ one for one, so ${\mathopen{}\left|{\mathopen{}\left\{a\right\}\mathclose{}} \times B\right|\mathclose{}} = n$. By the [addition principle](#thm-addition-principle) and the [induction hypothesis](../chapters/induction.llms.md#def-proof-by-induction),
>
> $${\mathopen{}\left|A \times B\right|\mathclose{}}
> = {\mathopen{}\left|A' \times B\right|\mathclose{}} + {\mathopen{}\left|{\mathopen{}\left\{a\right\}\mathclose{}} \times B\right|\mathclose{}}
> = m n + n
> = (m + 1) n.
> \tag{3}$$

> **NOTE:**
>
> Luvreet Sangha counts passwords, license plates and other [strings](../chapters/recursion.llms.md#def-string) by multiplying the choices at each step in [6.1.1 Counting Problems with Multiplication](https://www.youtube.com/watch?v=Of4WiVIXv2M) (10 min) [\[3\]](#ref-sangha2024discrete).

> **NOTE:**
>
> **Example 2 (Shirts and pants)**  
>
> With 3 shirts $S = {\mathopen{}\left\{\text{red}, \text{blue}, \text{gray}\right\}\mathclose{}}$ and 2 pairs of pants $P = {\mathopen{}\left\{\text{jeans}, \text{khakis}\right\}\mathclose{}}$, an outfit is an [ordered pair](../chapters/cartesian-products.llms.md#def-ordered-pair) in $S \times P$, such as $(\text{red}, \text{jeans})$. By the [product principle](#thm-product-principle) there are $3 \cdot 2 = 6$ outfits.

> **NOTE:**
>
> **Exercise 3 (Pairs of bits)** How many [ordered pairs](../chapters/cartesian-products.llms.md#def-ordered-pair) have both entries in the [set](../chapters/sets.llms.md#def-set) ${\mathopen{}\left\{0, 1\right\}\mathclose{}}$?

> **NOTE:**
>
> *Solution 3*. There are four: $(0, 0)$, $(0, 1)$, $(1, 0)$, and $(1, 1)$. Each of the two entries has $2$ choices, so the count is $2 \cdot 2 = 2^2 = 4$.

> **NOTE:**
>
> **Theorem 3 (There are** $n^k$ $k$-tuples of elements of a set of $n$ elements) Let $A$ be a [finite set](../chapters/cardinality.llms.md#def-finite-set) with $n$ elements, and let $k$ be a [non-negative integer](../chapters/sets.llms.md#def-nonnegative-integers). The number of $k$-[tuples](../chapters/cartesian-products.llms.md#def-tuple) whose entries are all in $A$, with repeats allowed, is $n^k$:
>
> $${\mathopen{}\left|A \times \cdots \times A\right|\mathclose{}} = n^k,
> \tag{4}$$
>
> where the [Cartesian product](../chapters/cartesian-products.llms.md#def-cartesian-product-many) has $k$ copies of $A$.

> **NOTE:**
>
> *Proof*. The $k$-tuples with entries in $A$ make up the [Cartesian product](../chapters/cartesian-products.llms.md#def-cartesian-product-many) $A \times \cdots \times A$ of $k$ copies of $A$. We prove that it has $n^k$ elements by [induction](../chapters/induction.llms.md#def-proof-by-induction) on $k$. For $k = 0$, the only $0$-tuple is the empty tuple $()$, so there is $1 = n^0$ of them. Suppose that there are $n^k$ such $k$-tuples. A $(k + 1)$-tuple $(a_1, \ldots, a_k, a_{k+1})$ matches the [ordered pair](../chapters/cartesian-products.llms.md#def-ordered-pair) $((a_1, \ldots, a_k), a_{k+1})$, whose first entry is a $k$-tuple and whose second entry is in $A$. By the [product principle](#thm-product-principle), there are $n^k \cdot n = n^{k + 1}$ such pairs, so there are $n^{k + 1}$ such $(k + 1)$-tuples.

> **NOTE:**
>
> **Example 3 (Bit strings)**  
>
> A bit [string](../chapters/recursion.llms.md#def-string) of length 8, such as `01100101`, is an 8-[tuple](../chapters/cartesian-products.llms.md#def-tuple) with entries in ${\mathopen{}\left\{0, 1\right\}\mathclose{}}$. By the [count of tuples](#thm-tuples-count), there are $2^8 = 256$ of them, which is why one byte can store 256 different values.

# 3 Permutations

> **NOTE:**
>
> **Exercise 4 (Two concertos, one after the other)** Vivaldi’s *The Four Seasons* is a group of four violin concertos: Spring, Summer, Autumn, and Winter [\[4\]](#ref-wikipedia_four_seasons_vivaldi). A concert plays one of them before the intermission and a different one after it.
>
> How many programs are possible?

> **NOTE:**
>
> *Solution 4*. A program is an [ordered pair](../chapters/cartesian-products.llms.md#def-ordered-pair) of two different concertos. There are 4 choices for the first concerto. For each of them, 3 concertos are left for the second, so there are $4 \cdot 3 = 12$ programs. [Figure 3](#fig-concerto-pairs) shows all of them.
>
> Show code
>
> ``` downlit
> seasons <- c("Spring", "Summer", "Autumn", "Winter")
> pairs <- expand.grid(first = seasons, second = seasons)
> different <- pairs$first != pairs$second
> programs <- pairs[different, ]
>
> ggplot2::ggplot(programs) +
>   ggplot2::aes(x = second, y = first) +
>   ggplot2::geom_tile(fill = "#56B4E9", colour = "white", linewidth = 1) +
>   ggplot2::scale_x_discrete(limits = seasons, position = "top") +
>   ggplot2::scale_y_discrete(limits = rev(seasons)) +
>   ggplot2::labs(x = "Second concerto", y = "First concerto") +
>   ggplot2::theme_minimal() +
>   ggplot2::theme(panel.grid = ggplot2::element_blank())
> ```
>
> [![A grid with one row for each first concerto and one column for each second concerto, both in the order Spring, Summer, Autumn, Winter. The 12 cells off the diagonal are filled, and the 4 diagonal cells, where the two concertos are the same, are empty.](counting_files/figure-html/concerto-pairs-plot-1.png)](counting_files/figure-html/concerto-pairs-plot-1.png "Figure 3: Each filled cell is one of the 12 programs of Exercise 4. Each row has 3 of them.")
>
> Figure 3: Each filled cell is one of the 12 programs of [Exercise 4](#exr-concerto-pairs). Each row has 3 of them.

> **NOTE:**
>
> **Definition 1 (Permutation,** $k$-permutation) Let $A$ be a [finite set](../chapters/cardinality.llms.md#def-finite-set) with $n$ elements, and let $k$ be a [nonnegative integer](../chapters/sets.llms.md#def-nonnegative-integers). A **[permutation](https://en.wiktionary.org/wiki/permutation)** of $A$ [\[5\]](#ref-wikipedia_permutation) is a [list](../chapters/recursion.llms.md#def-list) of all the elements of $A$ in some order, with no element appearing twice. A $k$-permutation of $A$ is a $k$-[tuple](../chapters/cartesian-products.llms.md#def-tuple) of elements of $A$ in which no element appears twice. So a permutation of $A$ is an $n$-permutation of $A$.

> **NOTE:**
>
> Trefor Bazett counts the ways to rearrange the letters of a word in [Permutations: How many ways to rearrange the letters in a word?](https://www.youtube.com/watch?v=a7X8N1h0yWg) (7 min) [\[2\]](#ref-bazettdiscrete).

> **NOTE:**
>
> **Example 4 (Permutations of** ${\mathopen{}\left\{a, b, c\right\}\mathclose{}}$)  
>
> The [set](../chapters/sets.llms.md#def-set) ${\mathopen{}\left\{a, b, c\right\}\mathclose{}}$ has six [permutations](#def-permutation):
>
> $$(a, b, c), \quad (a, c, b), \quad (b, a, c), \quad (b, c, a), \quad (c, a, b), \quad (c, b, a).
> \tag{5}$$
>
> Its $2$-permutations are the six pairs $(a, b)$, $(b, a)$, $(a, c)$, $(c, a)$, $(b, c)$ and $(c, b)$. The pair $(a, a)$ is not one, because $a$ appears twice.

> **NOTE:**
>
> **Exercise 5 (All four concertos in some order)** A longer concert plays all four concertos of [Exercise 4](#exr-concerto-pairs), each one once. [Solution 4](#sol-concerto-pairs) counts 12 ways to choose the first two.
>
> In how many orders can the concert play all four?

> **NOTE:**
>
> *Solution 5*.
>
> By [Solution 4](#sol-concerto-pairs), there are $4 \cdot 3$ ways to choose the first two concertos in order. For each of them, 2 concertos are left for the third place, and then only 1 is left for the last place. So the number of orders is:
>
> $$4 \cdot 3 \cdot 2 \cdot 1 = {{4}!} = 24.
> \tag{6}$$
>
> The [count of permutations](#thm-permutations-count) extends this step-by-step count to a [set](../chapters/sets.llms.md#def-set) of any [finite size](../chapters/cardinality.llms.md#def-finite-set).

> **NOTE:**
>
> **Theorem 4 (A set of** $n$ elements has $\frac{{{n}!}}{{{(n - k)}!}}$ $k$-permutations) Let $A$ be a [finite set](../chapters/cardinality.llms.md#def-finite-set) with $n$ elements, and let $k$ be a [nonnegative integer](../chapters/sets.llms.md#def-nonnegative-integers) that is at most $n$. The number of $k$-[permutations](#def-permutation) of $A$ is
>
> $$n (n - 1) \cdots (n - k + 1) = \frac{{{n}!}}{{{(n - k)}!}}.
> \tag{7}$$
>
> In particular, $A$ has ${{n}!}$ [permutations](#def-permutation).

> **NOTE:**
>
> *Proof*. Let $P(k)$ denote the number of $k$-permutations of $A$. We prove that $P(k) = \frac{{{n}!}}{{{(n - k)}!}}$ by [induction](../chapters/induction.llms.md#def-proof-by-induction) on $k$.
>
> [Base case](../chapters/induction.llms.md#def-proof-by-induction), $k = 0$: the only $0$-tuple is the empty [tuple](../chapters/cartesian-products.llms.md#def-tuple), which repeats nothing, so $P(0) = 1 = \frac{{{n}!}}{{{n}!}}$.
>
> Inductive step: suppose $P(k) = \frac{{{n}!}}{{{(n - k)}!}}$ for some $k$ less than $n$. Every $(k + 1)$-permutation is a $k$-permutation with one more entry at the end, and that entry is one of the $n - k$ elements of $A$ not already used. So for each of the $P(k)$ $k$-permutations there are $n - k$ ways to extend it, and different choices give different $(k + 1)$-permutations. The extensions of different $k$-permutations are [disjoint sets](../chapters/set-operations.llms.md#def-disjoint-sets), so by the [addition principle](#rem-addition-principle-many),
>
> $$P(k + 1)
> = (n - k) \, P(k)
> = (n - k) \frac{{{n}!}}{{{(n - k)}!}}
> = \frac{{{n}!}}{{{(n - k - 1)}!}}.
> \tag{8}$$
>
> The last step uses ${{(n - k)}!} = (n - k) \cdot {{(n - k - 1)}!}$, from the [definition of the factorial](../chapters/growth-rates.llms.md#def-factorial).

> **NOTE:**
>
> **Example 5 (Medals in a race)**  
>
> Eight runners finish a race with no ties. The gold, silver and bronze medalists, in that order, form a $3$-[permutation](#def-permutation) of the 8 runners. By the [count of permutations](#thm-permutations-count), there are $8 \cdot 7 \cdot 6 = \frac{{{8}!}}{{{5}!}} = 336$ ways to award the medals.

# 4 Combinations

> **NOTE:**
>
> **Exercise 6 (Two concertos in no particular order)** A student will learn two of the four concertos of [Exercise 4](#exr-concerto-pairs). Only which two matters, not their order. [Solution 4](#sol-concerto-pairs) counts 12 ordered programs.
>
> How many choices does the student have?

> **NOTE:**
>
> *Solution 6*. A choice is a [subset](../chapters/subsets.llms.md#def-subset) with two [elements](../chapters/sets.llms.md#def-element), such as ${\mathopen{}\left\{\text{Spring}, \text{Winter}\right\}\mathclose{}}$. Each choice matches exactly two of the 12 programs. For this one, they are Spring then Winter, and Winter then Spring. So the student has $12 / 2 = 6$ choices. [Figure 4](#fig-concerto-sets) numbers them.
>
> The [formula for binomial coefficients](#thm-binomial-formula) uses the same idea: count the ordered programs, and then take the quotient by the number of orders of each choice.

> **NOTE:**
>
> *Solution* (Numbering the 6 choices on the grid of programs).
>
> Show code
>
> ``` downlit
> seasons <- c("Spring", "Summer", "Autumn", "Winter")
> choices <- as.data.frame(t(combn(seasons, 2)))
> names(choices) <- c("first", "second")
> choices$choice <- seq_len(nrow(choices))
> swapped <- data.frame(
>   first = choices$second,
>   second = choices$first,
>   choice = choices$choice
> )
> programs <- rbind(choices, swapped)
>
> ggplot2::ggplot(programs) +
>   ggplot2::aes(x = second, y = first) +
>   ggplot2::geom_tile(fill = "#56B4E9", colour = "white", linewidth = 1) +
>   ggplot2::geom_text(ggplot2::aes(label = choice), size = 5) +
>   ggplot2::scale_x_discrete(limits = seasons, position = "top") +
>   ggplot2::scale_y_discrete(limits = rev(seasons)) +
>   ggplot2::labs(x = "Second concerto", y = "First concerto") +
>   ggplot2::theme_minimal() +
>   ggplot2::theme(panel.grid = ggplot2::element_blank())
> ```
>
> [![The grid of 12 programs, with first concertos as rows and second concertos as columns. Each filled cell holds a number from 1 to 6, and each number appears twice, in mirror-image cells across the diagonal: 1 is Spring and Summer, 2 is Spring and Autumn, 3 is Spring and Winter, 4 is Summer and Autumn, 5 is Summer and Winter, 6 is Autumn and Winter.](counting_files/figure-html/concerto-sets-plot-1.png)](counting_files/figure-html/concerto-sets-plot-1.png "Figure 4: The 12 programs, numbered by the choice that each one matches. Each number from 1 to 6 appears twice, once for each order of its two concertos.")
>
> Figure 4: The 12 programs, numbered by the choice that each one matches. Each number from 1 to 6 appears twice, once for each order of its two concertos.

> **NOTE:**
>
> **Theorem 5 (The binomial coefficient** ${\binom{n}{k}}$ equals $\frac{{{n}!}}{{{k}!} \, {{(n - k)}!}}$) Let $n$ be a [nonnegative integer](../chapters/sets.llms.md#def-nonnegative-integers), and let $k$ be a nonnegative integer that is at most $n$. Then the [binomial coefficient](../chapters/subsets.llms.md#def-binomial-coefficient) ${\binom{n}{k}}$ is
>
> $${\binom{n}{k}} = \frac{{{n}!}}{{{k}!} \, {{(n - k)}!}}.
> \tag{9}$$

> **NOTE:**
>
> *Proof*. Let $A$ be a [finite set](../chapters/cardinality.llms.md#def-finite-set) with $n$ elements. Count the $k$-[permutations](#def-permutation) of $A$ in two ways.
>
> First, by the [count of permutations](#thm-permutations-count), there are $\frac{{{n}!}}{{{(n - k)}!}}$ of them.
>
> Second, the entries of a $k$-permutation form a [subset](../chapters/subsets.llms.md#def-subset) of $A$ with $k$ elements. Sort the $k$-permutations by that subset. For each of the ${\binom{n}{k}}$ subsets $S$ with $k$ elements, the $k$-permutations whose entries form $S$ are the [permutations](#def-permutation) of $S$, and by the count of permutations there are ${{k}!}$ of them. Different subsets give [disjoint sets](../chapters/set-operations.llms.md#def-disjoint-sets) of $k$-permutations, so by the [addition principle](#rem-addition-principle-many) there are ${\binom{n}{k}} \cdot {{k}!}$ $k$-permutations in all.
>
> The two counts are equal:
>
> $${\binom{n}{k}} \cdot {{k}!} = \frac{{{n}!}}{{{(n - k)}!}}.
> \tag{10}$$
>
> Dividing both sides by ${{k}!}$ gives the formula.

> **NOTE:**
>
> Trefor Bazett counts the ways to choose $r$ items from $n$ in [Combinations Formula](https://www.youtube.com/watch?v=6KYp4zjqT6s) (7 min) [\[2\]](#ref-bazettdiscrete).

> **NOTE:**
>
> **Example 6 (Committees and poker hands)**  
>
> A club of 10 members picks a committee of 3, with no roles inside the committee. A committee is a [subset](../chapters/subsets.llms.md#def-subset) of the members with 3 elements, so by the [formula for binomial coefficients](#thm-binomial-formula) there are
>
> $${\binom{10}{3}}
> = \frac{{{10}!}}{{{3}!} \, {{7}!}}
> = \frac{10 \cdot 9 \cdot 8}{3 \cdot 2 \cdot 1}
> = 120
> \tag{11}$$
>
> committees. If the committee instead has a chair, a secretary and a treasurer, the order matters, and there are $10 \cdot 9 \cdot 8 = 720$ ways to fill the roles, ${{3}!} = 6$ times as many. In the same way, a poker hand is a 5-element subset of a 52-card deck, and there are ${\binom{52}{5}} = 2\,598\,960$ hands.

> **NOTE:**
>
> **Exercise 7 (Concerto choices with and without Winter)** [Solution 6](#sol-concerto-sets) counts 6 choices of two concertos out of four. Sort those choices by whether they include Winter.
>
> How many choices include Winter, and how many do not? Count each kind using only the other three concertos.

> **NOTE:**
>
> *Solution 7*. A choice that includes Winter needs one more concerto from the other three, so there are ${\binom{3}{1}} = 3$ such choices. A choice without Winter takes both of its concertos from the other three, so there are ${\binom{3}{2}} = 3$ such choices. No choice is of both kinds, so the two counts add up to the 6 choices of [Solution 6](#sol-concerto-sets).
>
> So the [binomial coefficients](../chapters/subsets.llms.md#def-binomial-coefficient) satisfy ${\binom{4}{2}} = {\binom{3}{1}} + {\binom{3}{2}}$.

> **NOTE:**
>
> **Theorem 6 (Pascal’s rule:** ${\binom{n}{k}}$ equals ${\binom{n - 1}{k - 1}} + {\binom{n - 1}{k}}$) Let $n$ be an [integer](../chapters/divisibility.llms.md#def-integers), and let $k$ be a [positive integer](../chapters/divisibility.llms.md#def-positive-integer) less than $n$. Then the [binomial coefficient](../chapters/subsets.llms.md#def-binomial-coefficient) ${\binom{n}{k}}$ equals the sum of the binomial coefficients ${\binom{n - 1}{k - 1}}$ and ${\binom{n - 1}{k}}$:
>
> $${\binom{n}{k}} = {\binom{n - 1}{k - 1}} + {\binom{n - 1}{k}}.
> \tag{12}$$
>
> Also, ${\binom{n}{0}} = 1$ and ${\binom{n}{n}} = 1$ for every [nonnegative integer](../chapters/sets.llms.md#def-nonnegative-integers) $n$.

> **NOTE:**
>
> *Proof*. Let $A$ be a [finite set](../chapters/cardinality.llms.md#def-finite-set) with $n$ [elements](../chapters/sets.llms.md#def-element). The only [subset](../chapters/subsets.llms.md#def-subset) of $A$ with no elements is the [empty set](../chapters/sets.llms.md#def-empty-set), and the only subset with all $n$ elements is $A$ itself, so ${\binom{n}{0}} = 1$ and ${\binom{n}{n}} = 1$.
>
> Now let $k$ be a [positive integer](../chapters/divisibility.llms.md#def-positive-integer) less than $n$. Pick one element $a$ of $A$. Sort the subsets of $A$ with $k$ elements into two kinds.
>
> A subset that contains $a$ is $a$ together with $k - 1$ elements of ${A \setminus {\mathopen{}\left\{a\right\}\mathclose{}}}$, which has $n - 1$ elements. So there are ${\binom{n - 1}{k - 1}}$ subsets of this kind.
>
> A subset that does not contain $a$ is a subset of ${A \setminus {\mathopen{}\left\{a\right\}\mathclose{}}}$ with $k$ elements. So there are ${\binom{n - 1}{k}}$ subsets of this kind.
>
> No subset is of both kinds, so by the [addition principle](#thm-addition-principle) $A$ has ${\binom{n - 1}{k - 1}} + {\binom{n - 1}{k}}$ subsets with $k$ elements in all.

> **NOTE:**
>
> **Example 7 (Pascal’s rule builds the binomial coefficients row by row)**  
>
> Arrange the [binomial coefficients](../chapters/subsets.llms.md#def-binomial-coefficient) ${\binom{n}{k}}$ in a table, with one row for each $n$ and one column for each $k$ from $0$ to $n$. By [Pascal’s rule](#thm-pascal-rule), each row starts and ends with $1$, and each other entry is the sum of the entry directly above it and the entry above and one column to the left. So the rule is a [recursive definition](../chapters/recursion.llms.md#def-recursive-definition) of the binomial coefficients: each row comes from the row before it. [Table 1](#tbl-pascal-triangle) shows the rows for $n$ from $0$ to $6$.
>
> | $n$ | $k = 0$ | $k = 1$ | $k = 2$ | $k = 3$ | $k = 4$ | $k = 5$ | $k = 6$ |
> |----:|--------:|--------:|--------:|--------:|--------:|--------:|--------:|
> |   0 |       1 |         |         |         |         |         |         |
> |   1 |       1 |       1 |         |         |         |         |         |
> |   2 |       1 |       2 |       1 |         |         |         |         |
> |   3 |       1 |       3 |       3 |       1 |         |         |         |
> |   4 |       1 |       4 |       6 |       4 |       1 |         |         |
> |   5 |       1 |       5 |      10 |      10 |       5 |       1 |         |
> |   6 |       1 |       6 |      15 |      20 |      15 |       6 |       1 |
>
> Table 1: The [binomial coefficients](../chapters/subsets.llms.md#def-binomial-coefficient) ${\binom{n}{k}}$ for $n$ from $0$ to $6$, built with Pascal’s rule.
>
> For example, the row for $n = 6$ gives
>
> $${\binom{6}{3}} = {\binom{5}{2}} + {\binom{5}{3}} = 10 + 10 = 20.
> \tag{13}$$
>
> The [formula for binomial coefficients](#thm-binomial-formula) gives the same count:
>
> $${\binom{6}{3}} = \frac{{{6}!}}{{{3}!} \, {{3}!}} = \frac{720}{36} = 20.
> \tag{14}$$
>
> The rule uses only additions, while the formula multiplies large numbers and then takes a quotient.

# 5 Inclusion-exclusion

> **NOTE:**
>
> **Exercise 8 (Members of two clubs)** A school has a chess club with 18 members and a robotics club with 15 members. Seven students belong to both clubs.
>
> How many students belong to at least one of the two clubs?

> **NOTE:**
>
> *Solution 8*. Adding the two club sizes gives $18 + 15 = 33$, but that sum counts each of the 7 students in both clubs twice: once with the chess club and once with the robotics club. Subtracting 7 counts each of them once, so $33 - 7 = 26$ students belong to at least one club.
>
> The [inclusion-exclusion principle](#thm-inclusion-exclusion) says why that is right.

> **NOTE:**
>
> **Theorem 7 (Inclusion-exclusion: the size of a union of two finite sets is the sum of their sizes minus the size of their intersection)** If $A$ and $B$ are [finite sets](../chapters/cardinality.llms.md#def-finite-set), then the [cardinality](../chapters/cardinality.llms.md#def-cardinality) of their [union](../chapters/set-operations.llms.md#def-union) is the sum of their sizes minus the size of their [intersection](../chapters/set-operations.llms.md#def-intersection):
>
> $${\mathopen{}\left|A \cup B\right|\mathclose{}}
> = \underbrace{{\mathopen{}\left|A\right|\mathclose{}} + {\mathopen{}\left|B\right|\mathclose{}}}_{\text{inclusion}}
> \underbrace{- {\mathopen{}\left|A \cap B\right|\mathclose{}}}_{\text{exclusion}}.
> \tag{15}$$
>
> The inclusion terms count each [element](../chapters/sets.llms.md#def-element) of $A \cap B$ twice, and the exclusion term subtracts one of those counts.

> **NOTE:**
>
> *Proof*. The [sets](../chapters/sets.llms.md#def-set) $A$ and ${B \setminus A}$ are [disjoint](../chapters/set-operations.llms.md#def-disjoint-sets), and their [union](../chapters/set-operations.llms.md#def-union) is $A \cup B$. The sets ${B \setminus A}$ and $A \cap B$ are also disjoint, and their union is $B$. Applying the [addition principle](#thm-addition-principle) to each pair gives
>
> $${\mathopen{}\left|A \cup B\right|\mathclose{}} = {\mathopen{}\left|A\right|\mathclose{}} + {\mathopen{}\left|{B \setminus A}\right|\mathclose{}}
> \tag{16}$$
>
> and
>
> $${\mathopen{}\left|B\right|\mathclose{}} = {\mathopen{}\left|{B \setminus A}\right|\mathclose{}} + {\mathopen{}\left|A \cap B\right|\mathclose{}}.
> \tag{17}$$
>
> Solving [Equation 17](#eq-inclusion-exclusion-b) for ${\mathopen{}\left|{B \setminus A}\right|\mathclose{}}$ and substituting into [Equation 16](#eq-inclusion-exclusion-union) gives the claim.

> **NOTE:**
>
> Trefor Bazett counts the [union](../chapters/set-operations.llms.md#def-union) of two [sets](../chapters/sets.llms.md#def-set) that overlap in [Counting formula for two intersecting sets](https://www.youtube.com/watch?v=U_kOuvs6zcw) (8 min) [\[2\]](#ref-bazettdiscrete), and of three sets in [Counting with Triple Intersections](https://www.youtube.com/watch?v=41TcebW7-4c) (11 min) [\[2\]](#ref-bazettdiscrete).
>
> Luvreet Sangha works examples of inclusion and exclusion in [6.1.4 Principle of Inclusion/Exclusion](https://www.youtube.com/watch?v=Pbf3mmSjLnw) (11 min) [\[3\]](#ref-sangha2024discrete).

> **NOTE:**
>
> **Example 8 (Multiples of 2 or 3)**  
>
> How many of the [integers](../chapters/divisibility.llms.md#def-integers) from 1 to 100 are multiples of 2 or of 3? Let $A$ be the [set](../chapters/sets.llms.md#def-set) of multiples of 2 in that range and $B$ the set of multiples of 3. Then ${\mathopen{}\left|A\right|\mathclose{}} = 50$ and ${\mathopen{}\left|B\right|\mathclose{}} = 33$. A number is a multiple of both 2 and 3 exactly when it is a multiple of 6, so ${\mathopen{}\left|A \cap B\right|\mathclose{}} = 16$. By [inclusion-exclusion](#thm-inclusion-exclusion), ${\mathopen{}\left|A \cup B\right|\mathclose{}} = 50 + 33 - 16 = 67$. Adding $50 + 33$ alone would count each of the 16 multiples of 6 twice.

> **NOTE:**
>
> *Remark 2* (Three sets). For three [finite sets](../chapters/cardinality.llms.md#def-finite-set), the same reasoning gives
>
> $${\mathopen{}\left|A \cup B \cup C\right|\mathclose{}}
> = \underbrace{{\mathopen{}\left|A\right|\mathclose{}} + {\mathopen{}\left|B\right|\mathclose{}} + {\mathopen{}\left|C\right|\mathclose{}}}_{\text{inclusion}}
> \underbrace{- {\mathopen{}\left|A \cap B\right|\mathclose{}} - {\mathopen{}\left|A \cap C\right|\mathclose{}} - {\mathopen{}\left|B \cap C\right|\mathclose{}}}_{\text{exclusion}}
> \underbrace{+ {\mathopen{}\left|A \cap B \cap C\right|\mathclose{}}}_{\text{inclusion}}.
> \tag{18}$$
>
> The sum of the three sizes counts an element in exactly two of the [sets](../chapters/sets.llms.md#def-set) twice, and the three pairwise terms subtract it once. An element in all three sets is counted three times, then subtracted three times, and the last term adds it back once. The general principle alternates in the same way for any number of sets [\[6\]](#ref-wikipedia_inclusion_exclusion_principle).

> **NOTE:**
>
> **Definition 2 (Derangement)** Let $n$ be a [positive integer](../chapters/divisibility.llms.md#def-positive-integer). A **derangement** of ${\mathopen{}\left\{1, 2, \ldots, n\right\}\mathclose{}}$ is a [permutation](#def-permutation) $(a_1, a_2, \ldots, a_n)$ of that [set](../chapters/sets.llms.md#def-set) in which $a_i \neq i$ for every $i$, so that no number is in its own position [\[1, Sec. 11.2\]](#ref-koltun2008cs103x), [\[7\]](#ref-wiktionary_derangement), [\[8\]](#ref-wikipedia_derangement). Let $D_n$ [denote](../chapters/expressions-algorithms.llms.md#def-denotes) the number of derangements of ${\mathopen{}\left\{1, 2, \ldots, n\right\}\mathclose{}}$.

> **NOTE:**
>
> **Example 9 (The derangements of three numbers)**  
>
> Let $S$ be the [set](../chapters/sets.llms.md#def-set) of the ${{3}!} = 6$ [permutations](#def-permutation) of ${\mathopen{}\left\{1, 2, 3\right\}\mathclose{}}$. For $i = 1, 2, 3$, let $A_i$ be the set of permutations $(a_1, a_2, a_3)$ in $S$ with $a_i = i$. A permutation is a [derangement](#def-derangement) exactly when it is in none of the sets $A_i$. Each permutation in $S$ is either in $A_1 \cup A_2 \cup A_3$ or a derangement, and not both, so by the [addition principle](#thm-addition-principle)
>
> $$D_3 = {\mathopen{}\left|S\right|\mathclose{}} - {\mathopen{}\left|A_1 \cup A_2 \cup A_3\right|\mathclose{}}.
> \tag{19}$$
>
> Fixing $a_1 = 1$ leaves the permutations of the other two numbers, so ${\mathopen{}\left|A_1\right|\mathclose{}} = {{2}!} = 2$, and in the same way ${\mathopen{}\left|A_2\right|\mathclose{}} = {\mathopen{}\left|A_3\right|\mathclose{}} = 2$. Fixing two positions fixes the third one too, so each [intersection](../chapters/set-operations.llms.md#def-intersection) of two of the sets holds only $(1, 2, 3)$, and so does $A_1 \cap A_2 \cap A_3$. By inclusion-exclusion for three sets, [Equation 18](#eq-inclusion-exclusion-three),
>
> $${\mathopen{}\left|A_1 \cup A_2 \cup A_3\right|\mathclose{}} = 2 + 2 + 2 - 1 - 1 - 1 + 1 = 4.
> \tag{20}$$
>
> So $D_3 = 6 - 4 = 2$. The table shows all six permutations and their fixed positions. The two derangements are $(2, 3, 1)$ and $(3, 1, 2)$.
>
> | Permutation | Positions $i$ with $a_i = i$ |
> |:-----------:|:----------------------------:|
> | $(1, 2, 3)$ |           1, 2, 3            |
> | $(1, 3, 2)$ |              1               |
> | $(2, 1, 3)$ |              3               |
> | $(2, 3, 1)$ |             none             |
> | $(3, 1, 2)$ |             none             |
> | $(3, 2, 1)$ |              2               |

> **NOTE:**
>
> **Theorem 8 (The number of derangements of** $n$ numbers is ${{n}!} \sum_{k=0}^{n} \frac{(-1)^k}{{{k}!}}$ ) Let $n$ be a [positive integer](../chapters/divisibility.llms.md#def-positive-integer). Then the number $D_n$ of [derangements](#def-derangement) of ${\mathopen{}\left\{1, 2, \ldots, n\right\}\mathclose{}}$ is
>
> $$D_n = \sum_{k=0}^{n} (-1)^k {\binom{n}{k}} {{(n - k)}!}
> \tag{21}$$
>
> and
>
> $$D_n = {{n}!} \sum_{k=0}^{n} \frac{(-1)^k}{{{k}!}}.
> \tag{22}$$

> **NOTE:**
>
> *Proof*. The method of [Example 9](#exm-derangements-three) works for every $n$, with the inclusion-exclusion principle for $n$ [sets](../chapters/sets.llms.md#def-set), which these notes do not state [\[6\]](#ref-wikipedia_inclusion_exclusion_principle). Fixing $k$ chosen positions leaves the ${{(n - k)}!}$ [permutations](#def-permutation) of the other numbers, and there are ${\binom{n}{k}}$ ways to choose the $k$ positions. The term with $k = 0$ is ${{n}!}$, all the permutations, and the other terms subtract the permutations that keep some number in its own position. These terms give [Equation 21](#eq-derangements-count).
>
> By the [binomial formula](#thm-binomial-formula), ${\binom{n}{k}} {{(n - k)}!} = \frac{{{n}!}}{{{k}!}}$. Substituting this identity into each term of [Equation 21](#eq-derangements-count) gives [Equation 22](#eq-derangements-count-factorials). Koltun [\[1, Sec. 11.2\]](#ref-koltun2008cs103x) derives both formulas.

> **NOTE:**
>
> *Remark 3* (About 37% of the permutations of a large set are derangements). As $n$ grows, the sum in [Equation 22](#eq-derangements-count-factorials) approaches $1/\text{e}$, where $\text{e}\approx 2.718$, so about 37% of the [permutations](#def-permutation) of a large [set](../chapters/sets.llms.md#def-set) are [derangements](#def-derangement) [\[1, Sec. 11.2\]](#ref-koltun2008cs103x).

> **NOTE:**
>
> **Exercise 9 (Handing back four quizzes)** A teacher hands four graded quizzes back to the four students who wrote them, one quiz to each student. There are ${{4}!} = 24$ ways to hand the quizzes back.
>
> In how many of these ways does no student get their own quiz?

> **NOTE:**
>
> *Solution 9*. Number the students and their quizzes 1 to 4. A way to hand the quizzes back is a [permutation](#def-permutation) $(a_1, a_2, a_3, a_4)$ of ${\mathopen{}\left\{1, 2, 3, 4\right\}\mathclose{}}$, where student $i$ gets quiz $a_i$. No student gets their own quiz exactly when that permutation is a [derangement](#def-derangement), so the answer is $D_4$. By [Equation 21](#eq-derangements-count) with $n = 4$,
>
> $$D_4
> = {{4}!}
> - {\binom{4}{1}} {{3}!}
> + {\binom{4}{2}} {{2}!}
> - {\binom{4}{3}} {{1}!}
> + {\binom{4}{4}} {{0}!}.
> \tag{23}$$
>
> The five terms are 24, 24, $6 \cdot 2 = 12$, $4 \cdot 1 = 4$, and 1, so
>
> $$D_4 = 24 - 24 + 12 - 4 + 1 = 9.
> \tag{24}$$
>
> So in 9 of the 24 ways, no student gets their own quiz. The fraction $9 / 24 = 0.375$ is already close to $1/\text{e}\approx 0.368$.

# 6 The pigeonhole principle

> **NOTE:**
>
> **Exercise 10 (One concerto each weekday)** A radio station plays one of the four concertos of [Exercise 4](#exr-concerto-pairs) each day from Monday to Friday.
>
> Must it play some concerto on two different days?

> **NOTE:**
>
> *Solution 10*. The radio station of [Exercise 10](#exr-concerto-week) must play some concerto on two different days. If every day had a different concerto, the five days would need five concertos, and there are only four. [Figure 5](#fig-concerto-week) shows one possible week.
>
> Four days would not force a repeat. From Monday to Thursday, the station could play Spring, Summer, Autumn, and Winter in turn.
>
> The schedule is a [function](../chapters/functions.llms.md#def-function) from the [set](../chapters/sets.llms.md#def-set) of days to the set of concertos. The [pigeonhole principle](#thm-pigeonhole) makes the same claim about every function from a [finite set](../chapters/cardinality.llms.md#def-finite-set) to a smaller one.

> **NOTE:**
>
> *Solution* (Drawing one possible week).
>
> Show code
>
> ``` downlit
> days <- c("Monday", "Tuesday", "Wednesday", "Thursday", "Friday")
> seasons <- c("Spring", "Summer", "Autumn", "Winter")
> schedule <- data.frame(
>   day = days,
>   concerto = c("Summer", "Winter", "Spring", "Winter", "Autumn"),
>   day_height = 5:1
> )
> season_heights <- c(Spring = 4.5, Summer = 3.5, Autumn = 2.5, Winter = 1.5)
> schedule$concerto_height <- season_heights[schedule$concerto]
> times_played <- table(schedule$concerto)
> schedule$repeated <- times_played[schedule$concerto] > 1
> concertos <- data.frame(concerto = seasons, height = season_heights)
>
> ggplot2::ggplot(schedule) +
>   ggplot2::geom_segment(
>     ggplot2::aes(
>       x = 0, xend = 1, y = day_height, yend = concerto_height,
>       colour = repeated
>     ),
>     arrow = ggplot2::arrow(length = ggplot2::unit(0.1, "inches")),
>     linewidth = 0.8
>   ) +
>   ggplot2::geom_text(
>     ggplot2::aes(x = -0.05, y = day_height, label = day),
>     hjust = 1
>   ) +
>   ggplot2::geom_text(
>     data = concertos,
>     ggplot2::aes(x = 1.05, y = height, label = concerto),
>     hjust = 0
>   ) +
>   ggplot2::scale_colour_manual(
>     values = c("FALSE" = "grey50", "TRUE" = "#D55E00"),
>     guide = "none"
>   ) +
>   ggplot2::xlim(-0.5, 1.5) +
>   ggplot2::theme_void()
> ```
>
> [![Five days, Monday to Friday, in a column on the left, and four concertos, Spring, Summer, Autumn, and Winter, in a column on the right. One arrow leaves each day: Monday to Summer, Tuesday to Winter, Wednesday to Spring, Thursday to Winter, and Friday to Autumn. The two arrows that end at Winter are highlighted.](counting_files/figure-html/concerto-week-plot-1.png)](counting_files/figure-html/concerto-week-plot-1.png "Figure 5: A schedule for one week, with an arrow from each day to its concerto. Tuesday and Thursday both play Winter.")
>
> Figure 5: A schedule for one week, with an arrow from each day to its concerto. Tuesday and Thursday both play Winter.

> **NOTE:**
>
> **Theorem 9 (Pigeonhole principle: two different elements of a larger finite set have the same image under a function to a smaller set)** Let $A$ and $B$ be [finite sets](../chapters/cardinality.llms.md#def-finite-set), where $A$ has more elements than $B$ (${\mathopen{}\left|A\right|\mathclose{}} > {\mathopen{}\left|B\right|\mathclose{}}$), and let $f : A \to B$ be a [function](../chapters/functions.llms.md#def-function). Then some two different elements of $A$ have the same [image](../chapters/functions.llms.md#def-image):
>
> $$\exists a, a' \in A : (a \neq a') \land (f(a) = f(a')).
> \tag{25}$$

> **NOTE:**
>
> *Proof*. We prove the claim by [induction](../chapters/induction.llms.md#def-proof-by-induction) on $n = {\mathopen{}\left|B\right|\mathclose{}}$.
>
> [Base case](../chapters/induction.llms.md#def-proof-by-induction), $n = 0$: then $B$ is empty and $A$ is not, so no [function](../chapters/functions.llms.md#def-function) from $A$ to $B$ exists, and the claim holds [vacuously](../chapters/predicates-quantifiers.llms.md#def-vacuous-truth).
>
> Inductive step: suppose the claim holds whenever the [codomain](../chapters/functions.llms.md#def-codomain) has $n$ elements, and let ${\mathopen{}\left|B\right|\mathclose{}} = n + 1$ and ${\mathopen{}\left|A\right|\mathclose{}} > n + 1$. Choose an element $b$ of $B$.
>
> - **Case 1: two different elements of** $A$ have [image](../chapters/functions.llms.md#def-image) $b$. Then we are done.
> - **Case 2: at most one element of** $A$ has image $b$. Let $A'$ be $A$ with that element removed, if there is one. Then ${\mathopen{}\left|A'\right|\mathclose{}} \ge {\mathopen{}\left|A\right|\mathclose{}} - 1$, and hence ${\mathopen{}\left|A'\right|\mathclose{}} > n$. Let $B'$ be $B$ with $b$ removed, so ${\mathopen{}\left|B'\right|\mathclose{}} = n$. Every element of $A'$ has an image in $B'$, so $f$ restricted to $A'$ is a function from $A'$ to $B'$. By the [induction hypothesis](../chapters/induction.llms.md#def-proof-by-induction), two different elements of $A'$ have the same image, and they are also elements of $A$.

> **NOTE:**
>
> Luvreet Sangha states the pigeonhole principle and works short examples in [6.2.1 Pigeonhole Principle Method + Quick Examples](https://www.youtube.com/watch?v=ndCADOFRU5E) (14 min) [\[3\]](#ref-sangha2024discrete).

> **NOTE:**
>
> **Example 10 (Birth months)**  
>
> Among any 13 people, two were born in the same month. Let $A$ be the [set](../chapters/sets.llms.md#def-set) of the 13 people, $B$ the set of the 12 months, and $f : A \to B$ the [function](../chapters/functions.llms.md#def-function) that gives each person’s birth month. Since ${\mathopen{}\left|A\right|\mathclose{}} = 13 > 12 = {\mathopen{}\left|B\right|\mathclose{}}$, the [pigeonhole principle](#thm-pigeonhole) gives two different people with the same birth month. It does not say which two, or which month.

> **NOTE:**
>
> **Example 11 (Two numbers that add to 9)**  
>
> Choose any 5 different numbers from ${\mathopen{}\left\{1, 2, \ldots, 8\right\}\mathclose{}}$. Then two of the chosen numbers add up to 9. To see why, split the eight numbers into the four pairs ${\mathopen{}\left\{1, 8\right\}\mathclose{}}$, ${\mathopen{}\left\{2, 7\right\}\mathclose{}}$, ${\mathopen{}\left\{3, 6\right\}\mathclose{}}$ and ${\mathopen{}\left\{4, 5\right\}\mathclose{}}$, each of which adds up to 9. Send each chosen number to the pair that contains it. This is a [function](../chapters/functions.llms.md#def-function) from a [set](../chapters/sets.llms.md#def-set) of 5 numbers to a set of 4 pairs, so by the [pigeonhole principle](#thm-pigeonhole) two different chosen numbers go to the same pair, and those two numbers add up to 9. With only 4 numbers the claim can fail. No two of $1, 2, 3, 4$ add up to 9.

> **NOTE:**
>
> *Remark 4* (Pigeons and holes). The name comes from the picture of $n + 1$ pigeons flying into $n$ holes: some hole must get at least two pigeons [\[9\]](#ref-wikipedia_pigeonhole_principle). In the language of [functions](../chapters/functions.llms.md#def-function), the [pigeonhole principle](#thm-pigeonhole) says that a function from a larger [finite set](../chapters/cardinality.llms.md#def-finite-set) to a smaller one is never [injective](https://morrison-lab.github.io/dsc/chapters/functions-as-relations.html#def-injective).

> **NOTE:**
>
> - Richard Hammack’s [*Book of Proof*](https://richardhammack.github.io/BookOfProof/) covers counting in Chapter 3: the multiplication, addition, and subtraction principles, [permutations](#def-permutation), counting [subsets](../chapters/subsets.llms.md#def-subset), inclusion-exclusion, and the pigeonhole principle.
> - Margaret Fleck’s [*Building Blocks for Theoretical Computer Science*](https://mfleck.cs.illinois.edu/building-blocks/version-1.4/functions-one-to-one.html) covers the pigeonhole principle and permutations in Sections 8.3 and 8.4.

> **NOTE:**
>
> - Mitchel Keller and William Trotter’s [*Applied Combinatorics*](https://www.appliedcombinatorics.org/), free online under a [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) license, covers counting with [strings](../chapters/recursion.llms.md#def-string), [sets](../chapters/sets.llms.md#def-set), and [binomial coefficients](../chapters/subsets.llms.md#def-binomial-coefficient), then inclusion-exclusion and [recurrence relations](../chapters/recurrences-growth.llms.md#def-recurrence-relation).
> - Miller’s [*Discrete Mathematics for Computer Science*](https://icsatkcc.github.io/DM4CS/dm4cs.html) covers [the rule of products](https://icsatkcc.github.io/DM4CS/section2_1-the-rule-of-products.html), [permutations](#def-permutation), the law of addition, combinations, [binomial coefficients](../chapters/subsets.llms.md#def-binomial-coefficient), and counting with repetition in Chapter 2.

# Definitions on this page

- [Definition 1 (Permutation,](#def-permutation) $k$-permutation)
- [Definition 2 (Derangement)](#def-derangement)

# References

\[1\]

V. Koltun, “Discrete structures lecture notes.” Stanford University, CS 103X, 2008. Available: <https://web.stanford.edu/class/cs103x/cs103x-notes.pdf>

\[2\]

T. Bazett, “Discrete math (full course: Sets, logic, proofs, probability, graph theory, etc).” YouTube playlist. Available: <https://www.youtube.com/playlist?list=PLHXZ9OQGMqxersk8fUxiUMSIx0DBqsKZS>

\[3\]

L. Sangha, “Discrete math (full course), math 51, santa clara university.” YouTube playlist, 2024. Available: <https://www.youtube.com/playlist?list=PLShth7hrtLHOsT1pv0cvxP00rq1m6vETw>

\[4\]

Wikipedia contributors, “The four seasons (Vivaldi) — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/The_Four_Seasons_(Vivaldi)>

\[5\]

Wikipedia contributors, “Permutation — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Permutation>

\[6\]

Wikipedia contributors, “Inclusion–exclusion principle — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Inclusion%E2%80%93exclusion_principle>

\[7\]

Wiktionary contributors, “Derangement — Wiktionary, the free dictionary.” 2026. Available: <https://en.wiktionary.org/wiki/derangement>

\[8\]

Wikipedia contributors, “Derangement — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Derangement>

\[9\]

Wikipedia contributors, “Pigeonhole principle — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Pigeonhole_principle>

Back to top
