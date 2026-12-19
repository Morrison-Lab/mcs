# Counting

Code

The addition and product principles, permutations, combinations, inclusion-exclusion and the pigeonhole principle

Published

Last modified: 2026-12-19 09:18:58 (PST)

> **NOTE:**
>
> The topics of this chapter follow chapters 9 to 12 of Vladlen Koltun’s CS 103X lecture notes ([2008](#ref-koltun2008cs103x)):
>
> - the addition and product principles;
> - permutations;
> - combinations and the formula for binomial coefficients;
> - inclusion-exclusion;
> - the pigeonhole principle.
>
> Everything else is new: the exercises, the examples, the theorems’ wording and their proofs.

> **NOTE:**
>
> After this chapter, you can:
>
> - count a [union](../chapters/set-operations.llms.md#def-union) of [disjoint sets](../chapters/set-operations.llms.md#def-disjoint-sets) with the [addition principle](#thm-addition-principle);
> - count a [Cartesian product](../chapters/sets.llms.md#def-cartesian-product) with the [product principle](#thm-product-principle);
> - count the $k$-permutations of a [set](../chapters/sets.llms.md#def-set), and its [subsets](../chapters/subsets.llms.md#def-subset) of size $k$ with a [binomial coefficient](../chapters/subsets.llms.md#def-binomial-coefficient);
> - count a union of two sets that overlap with [inclusion-exclusion](#thm-inclusion-exclusion);
> - show that two [elements](../chapters/sets.llms.md#def-element) share an [image](../chapters/functions.llms.md#def-image) with the [pigeonhole principle](#thm-pigeonhole).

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

# 1 The addition and product principles

> **NOTE:**
>
> **Theorem 1 (Addition principle: the size of a union of two disjoint finite sets is the sum of their sizes)** If $A$ and $B$ are [disjoint](../chapters/set-operations.llms.md#def-disjoint-sets) [finite sets](../chapters/sets.llms.md#def-finite-set), then the [cardinality](../chapters/sets.llms.md#def-cardinality) of their [union](../chapters/set-operations.llms.md#def-union) is the sum of their cardinalities:
>
> $${\mathopen{}\left|A \cup B\right|\mathclose{}} = {\mathopen{}\left|A\right|\mathclose{}} + {\mathopen{}\left|B\right|\mathclose{}}.
> \tag{1}$$

> **NOTE:**
>
> *Proof*. Let $m = {\mathopen{}\left|A\right|\mathclose{}}$ and $n = {\mathopen{}\left|B\right|\mathclose{}}$. List the elements of $A$ as $a_1, \ldots, a_m$, each exactly once, and the elements of $B$ as $b_1, \ldots, b_n$. The combined list $a_1, \ldots, a_m, b_1, \ldots, b_n$ has $m + n$ entries, and every element of $A \cup B$ appears in it. No element appears twice: each list has no repeats, and no element of $A$ is also an element of $B$, because $A \cap B = \emptyset$. So the combined list names each element of $A \cup B$ exactly once, and ${\mathopen{}\left|A \cup B\right|\mathclose{}} = m + n$.

> **NOTE:**
>
> Trefor Bazett adds the sizes of [disjoint sets](../chapters/set-operations.llms.md#def-disjoint-sets) in [The summation rule for disjoint unions](https://www.youtube.com/watch?v=gLfpNYg9Hyk) (6 min) ([n.d.](#ref-bazettdiscrete)).
>
> Luvreet Sangha splits counting problems into cases and adds the counts in [6.1.2 Counting Problems with Addition (Cases)](https://www.youtube.com/watch?v=6kn69pgVOOU) (5 min) ([2024](#ref-sangha2024discrete)).

> **NOTE:**
>
> **Example 1 (Choosing one course)**  
>
> A student must take one more course, either one of the 4 mathematics courses offered this term or one of the 6 computer science courses. No course is in both [lists](../chapters/recursion.llms.md#def-list), so the two [sets](../chapters/sets.llms.md#def-set) of courses are [disjoint](../chapters/set-operations.llms.md#def-disjoint-sets), and by the [addition principle](#thm-addition-principle) the student has $4 + 6 = 10$ choices.

> **NOTE:**
>
> *Remark 1* (More than two sets). Applying the [addition principle](#thm-addition-principle) once for each new [set](../chapters/sets.llms.md#def-set), an [induction](../chapters/induction.llms.md#def-proof-by-induction) on the number of sets shows that the [union](../chapters/set-operations.llms.md#def-union) of [pairwise disjoint](../chapters/set-operations.llms.md#def-pairwise-disjoint) [finite sets](../chapters/sets.llms.md#def-finite-set) $A_1, \ldots, A_k$ has ${\mathopen{}\left|A_1\right|\mathclose{}} + \cdots + {\mathopen{}\left|A_k\right|\mathclose{}}$ elements.

> **NOTE:**
>
> **Theorem 2 (Product principle: the size of a Cartesian product of two finite sets is the product of their sizes)** If $A$ and $B$ are [finite sets](../chapters/sets.llms.md#def-finite-set), then the [cardinality](../chapters/sets.llms.md#def-cardinality) of their [Cartesian product](../chapters/sets.llms.md#def-cartesian-product) is the product of their cardinalities:
>
> $${\mathopen{}\left|A \times B\right|\mathclose{}} = {\mathopen{}\left|A\right|\mathclose{}} \cdot {\mathopen{}\left|B\right|\mathclose{}}.
> \tag{2}$$

> **NOTE:**
>
> *Proof*. Let $n = {\mathopen{}\left|B\right|\mathclose{}}$. We prove the claim by [induction](../chapters/induction.llms.md#def-proof-by-induction) on $m = {\mathopen{}\left|A\right|\mathclose{}}$.
>
> [Base case](../chapters/induction.llms.md#def-proof-by-induction), $m = 0$: then $A$ is the [empty set](../chapters/sets.llms.md#def-empty-set), so $A \times B$ has no [ordered pairs](../chapters/sets.llms.md#def-ordered-pair), and ${\mathopen{}\left|A \times B\right|\mathclose{}} = 0 = 0 \cdot n$.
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
> Luvreet Sangha counts passwords, license plates and other [strings](../chapters/recursion.llms.md#def-string) by multiplying the choices at each step in [6.1.1 Counting Problems with Multiplication](https://www.youtube.com/watch?v=Of4WiVIXv2M) (10 min) ([2024](#ref-sangha2024discrete)).

> **NOTE:**
>
> **Example 2 (Shirts and pants)**  
>
> With 3 shirts $S = {\mathopen{}\left\{\text{red}, \text{blue}, \text{gray}\right\}\mathclose{}}$ and 2 pairs of pants $P = {\mathopen{}\left\{\text{jeans}, \text{khakis}\right\}\mathclose{}}$, an outfit is an [ordered pair](../chapters/sets.llms.md#def-ordered-pair) in $S \times P$, such as $(\text{red}, \text{jeans})$. By the [product principle](#thm-product-principle) there are $3 \cdot 2 = 6$ outfits.

> **NOTE:**
>
> **Theorem 3 (There are** $n^k$ $k$-tuples of elements of a set of $n$ elements) Let $A$ be a [finite set](../chapters/sets.llms.md#def-finite-set) with $n$ elements, and let $k$ be a [natural number](../chapters/sets.llms.md#def-natural-numbers). The number of $k$-[tuples](../chapters/sets.llms.md#def-tuple) whose entries are all in $A$, with repeats allowed, is $n^k$:
>
> $${\mathopen{}\left|A \times \cdots \times A\right|\mathclose{}} = n^k,
> \tag{4}$$
>
> where the [Cartesian product](../chapters/sets.llms.md#def-cartesian-product-many) has $k$ copies of $A$.

> **NOTE:**
>
> *Proof*. The $k$-tuples with entries in $A$ make up the [Cartesian product](../chapters/sets.llms.md#def-cartesian-product-many) $A \times \cdots \times A$ of $k$ copies of $A$. We prove that it has $n^k$ elements by [induction](../chapters/induction.llms.md#def-proof-by-induction) on $k$. For $k = 0$, the only $0$-tuple is the empty tuple $()$, so there is $1 = n^0$ of them. Suppose that there are $n^k$ such $k$-tuples. A $(k + 1)$-tuple $(a_1, \ldots, a_k, a_{k+1})$ matches the [ordered pair](../chapters/sets.llms.md#def-ordered-pair) $((a_1, \ldots, a_k), a_{k+1})$, whose first entry is a $k$-tuple and whose second entry is in $A$. By the [product principle](#thm-product-principle), there are $n^k \cdot n = n^{k + 1}$ such pairs, so there are $n^{k + 1}$ such $(k + 1)$-tuples.

> **NOTE:**
>
> **Example 3 (Bit strings)**  
>
> A bit [string](../chapters/recursion.llms.md#def-string) of length 8, such as `01100101`, is an 8-[tuple](../chapters/sets.llms.md#def-tuple) with entries in ${\mathopen{}\left\{0, 1\right\}\mathclose{}}$. By the [count of tuples](#thm-tuples-count), there are $2^8 = 256$ of them, which is why one byte can store 256 different values.

# 2 Permutations

> **NOTE:**
>
> **Definition 1 (Permutation,** $k$-permutation) Let $A$ be a [finite set](../chapters/sets.llms.md#def-finite-set) with $n$ elements, and let $k$ be a [nonnegative integer](../chapters/sets.llms.md#def-nonnegative-integers). A **[permutation](https://en.wiktionary.org/wiki/permutation)** of $A$ ([Wikipedia contributors 2026b](#ref-wikipedia_permutation)) is a [list](../chapters/recursion.llms.md#def-list) of all the elements of $A$ in some order, with no element appearing twice. A $k$-permutation of $A$ is a $k$-[tuple](../chapters/sets.llms.md#def-tuple) of elements of $A$ in which no element appears twice. So a permutation of $A$ is an $n$-permutation of $A$.

> **NOTE:**
>
> Trefor Bazett counts the ways to rearrange the letters of a word in [Permutations: How many ways to rearrange the letters in a word?](https://www.youtube.com/watch?v=a7X8N1h0yWg) (7 min) ([n.d.](#ref-bazettdiscrete)).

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
> **Theorem 4 (A set of** $n$ elements has $\frac{{{n}!}}{{{(n - k)}!}}$ $k$-permutations) Let $A$ be a [finite set](../chapters/sets.llms.md#def-finite-set) with $n$ elements, and let $k$ be a [nonnegative integer](../chapters/sets.llms.md#def-nonnegative-integers) that is at most $n$. The number of $k$-[permutations](#def-permutation) of $A$ is
>
> $$n (n - 1) \cdots (n - k + 1) = \frac{{{n}!}}{{{(n - k)}!}}.
> \tag{6}$$
>
> In particular, $A$ has ${{n}!}$ [permutations](#def-permutation).

> **NOTE:**
>
> *Proof*. Let $P(k)$ denote the number of $k$-permutations of $A$. We prove that $P(k) = \frac{{{n}!}}{{{(n - k)}!}}$ by [induction](../chapters/induction.llms.md#def-proof-by-induction) on $k$.
>
> [Base case](../chapters/induction.llms.md#def-proof-by-induction), $k = 0$: the only $0$-tuple is the empty [tuple](../chapters/sets.llms.md#def-tuple), which repeats nothing, so $P(0) = 1 = \frac{{{n}!}}{{{n}!}}$.
>
> Inductive step: suppose $P(k) = \frac{{{n}!}}{{{(n - k)}!}}$ for some $k$ less than $n$. Every $(k + 1)$-permutation is a $k$-permutation with one more entry at the end, and that entry is one of the $n - k$ elements of $A$ not already used. So for each of the $P(k)$ $k$-permutations there are $n - k$ ways to extend it, and different choices give different $(k + 1)$-permutations. The extensions of different $k$-permutations are [disjoint sets](../chapters/set-operations.llms.md#def-disjoint-sets), so by the [addition principle](#rem-addition-principle-many),
>
> $$P(k + 1)
> = (n - k) \, P(k)
> = (n - k) \frac{{{n}!}}{{{(n - k)}!}}
> = \frac{{{n}!}}{{{(n - k - 1)}!}}.
> \tag{7}$$
>
> The last step uses ${{(n - k)}!} = (n - k) \cdot {{(n - k - 1)}!}$, from the [definition of the factorial](../chapters/growth-rates.llms.md#def-factorial).

> **NOTE:**
>
> **Example 5 (Medals in a race)**  
>
> Eight runners finish a race with no ties. The gold, silver and bronze medalists, in that order, form a $3$-[permutation](#def-permutation) of the 8 runners. By the [count of permutations](#thm-permutations-count), there are $8 \cdot 7 \cdot 6 = \frac{{{8}!}}{{{5}!}} = 336$ ways to award the medals.

# 3 Combinations

> **NOTE:**
>
> **Theorem 5 (The binomial coefficient** ${\binom{n}{k}}$ equals $\frac{{{n}!}}{{{k}!} \, {{(n - k)}!}}$) Let $n$ be a [nonnegative integer](../chapters/sets.llms.md#def-nonnegative-integers), and let $k$ be a nonnegative integer that is at most $n$. Then the [binomial coefficient](../chapters/subsets.llms.md#def-binomial-coefficient) ${\binom{n}{k}}$ is
>
> $${\binom{n}{k}} = \frac{{{n}!}}{{{k}!} \, {{(n - k)}!}}.
> \tag{8}$$

> **NOTE:**
>
> *Proof*. Let $A$ be a [finite set](../chapters/sets.llms.md#def-finite-set) with $n$ elements. Count the $k$-[permutations](#def-permutation) of $A$ in two ways.
>
> First, by the [count of permutations](#thm-permutations-count), there are $\frac{{{n}!}}{{{(n - k)}!}}$ of them.
>
> Second, the entries of a $k$-permutation form a [subset](../chapters/subsets.llms.md#def-subset) of $A$ with $k$ elements. Sort the $k$-permutations by that subset. For each of the ${\binom{n}{k}}$ subsets $S$ with $k$ elements, the $k$-permutations whose entries form $S$ are the [permutations](#def-permutation) of $S$, and by the count of permutations there are ${{k}!}$ of them. Different subsets give [disjoint sets](../chapters/set-operations.llms.md#def-disjoint-sets) of $k$-permutations, so by the [addition principle](#rem-addition-principle-many) there are ${\binom{n}{k}} \cdot {{k}!}$ $k$-permutations in all.
>
> The two counts are equal:
>
> $${\binom{n}{k}} \cdot {{k}!} = \frac{{{n}!}}{{{(n - k)}!}}.
> \tag{9}$$
>
> Dividing both sides by ${{k}!}$ gives the formula.

> **NOTE:**
>
> Trefor Bazett counts the ways to choose $r$ items from $n$ in [Combinations Formula](https://www.youtube.com/watch?v=6KYp4zjqT6s) (7 min) ([n.d.](#ref-bazettdiscrete)).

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
> \tag{10}$$
>
> committees. If the committee instead has a chair, a secretary and a treasurer, the order matters, and there are $10 \cdot 9 \cdot 8 = 720$ ways to fill the roles, ${{3}!} = 6$ times as many. In the same way, a poker hand is a 5-element subset of a 52-card deck, and there are ${\binom{52}{5}} = 2\,598\,960$ hands.

# 4 Inclusion-exclusion

> **NOTE:**
>
> **Theorem 6 (Inclusion-exclusion: the size of a union of two finite sets is the sum of their sizes minus the size of their intersection)** If $A$ and $B$ are [finite sets](../chapters/sets.llms.md#def-finite-set), then the [cardinality](../chapters/sets.llms.md#def-cardinality) of their [union](../chapters/set-operations.llms.md#def-union) is
>
> $${\mathopen{}\left|A \cup B\right|\mathclose{}} = {\mathopen{}\left|A\right|\mathclose{}} + {\mathopen{}\left|B\right|\mathclose{}} - {\mathopen{}\left|A \cap B\right|\mathclose{}}.
> \tag{11}$$

> **NOTE:**
>
> *Proof*. The [sets](../chapters/sets.llms.md#def-set) $A$ and ${B \setminus A}$ are [disjoint](../chapters/set-operations.llms.md#def-disjoint-sets), and their [union](../chapters/set-operations.llms.md#def-union) is $A \cup B$. The sets ${B \setminus A}$ and $A \cap B$ are also disjoint, and their union is $B$. Applying the [addition principle](#thm-addition-principle) to each pair gives
>
> $${\mathopen{}\left|A \cup B\right|\mathclose{}} = {\mathopen{}\left|A\right|\mathclose{}} + {\mathopen{}\left|{B \setminus A}\right|\mathclose{}}
> \tag{12}$$
>
> and
>
> $${\mathopen{}\left|B\right|\mathclose{}} = {\mathopen{}\left|{B \setminus A}\right|\mathclose{}} + {\mathopen{}\left|A \cap B\right|\mathclose{}}.
> \tag{13}$$
>
> Solving [Equation 13](#eq-inclusion-exclusion-b) for ${\mathopen{}\left|{B \setminus A}\right|\mathclose{}}$ and substituting into [Equation 12](#eq-inclusion-exclusion-union) gives the claim.

> **NOTE:**
>
> Trefor Bazett counts the [union](../chapters/set-operations.llms.md#def-union) of two [sets](../chapters/sets.llms.md#def-set) that overlap in [Counting formula for two intersecting sets](https://www.youtube.com/watch?v=U_kOuvs6zcw) (8 min) ([n.d.](#ref-bazettdiscrete)), and of three sets in [Counting with Triple Intersections](https://www.youtube.com/watch?v=41TcebW7-4c) (11 min) ([n.d.](#ref-bazettdiscrete)).
>
> Luvreet Sangha works examples of inclusion and exclusion in [6.1.4 Principle of Inclusion/Exclusion](https://www.youtube.com/watch?v=Pbf3mmSjLnw) (11 min) ([2024](#ref-sangha2024discrete)).

> **NOTE:**
>
> **Example 7 (Multiples of 2 or 3)**  
>
> How many of the [integers](../chapters/divisibility.llms.md#def-integers) from 1 to 100 are multiples of 2 or of 3? Let $A$ be the [set](../chapters/sets.llms.md#def-set) of multiples of 2 in that range and $B$ the set of multiples of 3. Then ${\mathopen{}\left|A\right|\mathclose{}} = 50$ and ${\mathopen{}\left|B\right|\mathclose{}} = 33$. A number is a multiple of both 2 and 3 exactly when it is a multiple of 6, so ${\mathopen{}\left|A \cap B\right|\mathclose{}} = 16$. By [inclusion-exclusion](#thm-inclusion-exclusion), ${\mathopen{}\left|A \cup B\right|\mathclose{}} = 50 + 33 - 16 = 67$. Adding $50 + 33$ alone would count each of the 16 multiples of 6 twice.

> **NOTE:**
>
> *Remark 2* (Three sets). For three [finite sets](../chapters/sets.llms.md#def-finite-set), the same reasoning gives
>
> $${\mathopen{}\left|A \cup B \cup C\right|\mathclose{}}
> = {\mathopen{}\left|A\right|\mathclose{}} + {\mathopen{}\left|B\right|\mathclose{}} + {\mathopen{}\left|C\right|\mathclose{}}
> - {\mathopen{}\left|A \cap B\right|\mathclose{}} - {\mathopen{}\left|A \cap C\right|\mathclose{}} - {\mathopen{}\left|B \cap C\right|\mathclose{}}
> + {\mathopen{}\left|A \cap B \cap C\right|\mathclose{}}.
> \tag{14}$$
>
> The sum of the three sizes counts an element in exactly two of the [sets](../chapters/sets.llms.md#def-set) twice, and the three pairwise terms subtract it once. An element in all three sets is counted three times, then subtracted three times, and the last term adds it back once. The general principle alternates in the same way for any number of sets ([Wikipedia contributors 2026a](#ref-wikipedia_inclusion_exclusion_principle)).

# 5 The pigeonhole principle

> **NOTE:**
>
> **Theorem 7 (Pigeonhole principle: two different elements of a larger finite set have the same image under a function to a smaller set)** Let $A$ and $B$ be [finite sets](../chapters/sets.llms.md#def-finite-set), where $A$ has more elements than $B$ (${\mathopen{}\left|A\right|\mathclose{}} > {\mathopen{}\left|B\right|\mathclose{}}$), and let $f : A \to B$ be a [function](../chapters/functions.llms.md#def-function). Then some two different elements of $A$ have the same [image](../chapters/functions.llms.md#def-image):
>
> $$\exists a, a' \in A : (a \neq a') \land (f(a) = f(a')).
> \tag{15}$$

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
> Luvreet Sangha states the pigeonhole principle and works short examples in [6.2.1 Pigeonhole Principle Method + Quick Examples](https://www.youtube.com/watch?v=ndCADOFRU5E) (14 min) ([2024](#ref-sangha2024discrete)).

> **NOTE:**
>
> **Example 8 (Birth months)**  
>
> Among any 13 people, two were born in the same month. Let $A$ be the [set](../chapters/sets.llms.md#def-set) of the 13 people, $B$ the set of the 12 months, and $f : A \to B$ the [function](../chapters/functions.llms.md#def-function) that gives each person’s birth month. Since ${\mathopen{}\left|A\right|\mathclose{}} = 13 > 12 = {\mathopen{}\left|B\right|\mathclose{}}$, the [pigeonhole principle](#thm-pigeonhole) gives two different people with the same birth month. It does not say which two, or which month.

> **NOTE:**
>
> **Example 9 (Two numbers that add to 9)**  
>
> Choose any 5 different numbers from ${\mathopen{}\left\{1, 2, \ldots, 8\right\}\mathclose{}}$. Then two of the chosen numbers add up to 9. To see why, split the eight numbers into the four pairs ${\mathopen{}\left\{1, 8\right\}\mathclose{}}$, ${\mathopen{}\left\{2, 7\right\}\mathclose{}}$, ${\mathopen{}\left\{3, 6\right\}\mathclose{}}$ and ${\mathopen{}\left\{4, 5\right\}\mathclose{}}$, each of which adds up to 9. Send each chosen number to the pair that contains it. This is a [function](../chapters/functions.llms.md#def-function) from a [set](../chapters/sets.llms.md#def-set) of 5 numbers to a set of 4 pairs, so by the [pigeonhole principle](#thm-pigeonhole) two different chosen numbers go to the same pair, and those two numbers add up to 9. With only 4 numbers the claim can fail. No two of $1, 2, 3, 4$ add up to 9.

> **NOTE:**
>
> *Remark 3* (Pigeons and holes). The name comes from the picture of $n + 1$ pigeons flying into $n$ holes: some hole must get at least two pigeons ([Wikipedia contributors 2026c](#ref-wikipedia_pigeonhole_principle)). In the language of [functions](../chapters/functions.llms.md#def-function), the [pigeonhole principle](#thm-pigeonhole) says that a function from a larger [finite set](../chapters/sets.llms.md#def-finite-set) to a smaller one is never [injective](https://morrison-lab.github.io/dsc/chapters/functions-as-relations.html#def-injective).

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

# References

Bazett, Trefor. n.d. *Discrete Math (Full Course: Sets, Logic, Proofs, Probability, Graph Theory, Etc)*. YouTube playlist. <https://www.youtube.com/playlist?list=PLHXZ9OQGMqxersk8fUxiUMSIx0DBqsKZS>.

Koltun, Vladlen. 2008. *Discrete Structures Lecture Notes*. Stanford University, CS 103X. <https://web.stanford.edu/class/cs103x/cs103x-notes.pdf>.

Sangha, Luvreet. 2024. *Discrete Math (Full Course), Math 51, Santa Clara University*. YouTube playlist. <https://www.youtube.com/playlist?list=PLShth7hrtLHOsT1pv0cvxP00rq1m6vETw>.

Wikipedia contributors. 2026a. *Inclusion–Exclusion Principle — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Inclusion%E2%80%93exclusion_principle>.

Wikipedia contributors. 2026b. *Permutation — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Permutation>.

Wikipedia contributors. 2026c. *Pigeonhole Principle — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Pigeonhole_principle>.

Back to top
