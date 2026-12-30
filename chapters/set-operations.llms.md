# Set Operations

Code

- [Show All Code](javascript:void(0))

- [Hide All Code](javascript:void(0))

- 

  ------------------------------------------------------------------------

- [View Source](javascript:void(0))

Union, intersection, difference and complement

Published

Last modified: 2026-12-30 09:21:43 (PST)

> **NOTE:**
>
> Adapted from Kameron Decker Harris’s Fall 2026 lecture notes “Sets 0” to “Sets 3”, which are typed transcriptions of Scott Wehrwein’s Spring 2025 handwritten lecture notes. These come from those notes:
>
> - union, intersection, difference, complement and the [universal set](#def-universal-set) (with its example of the even integers), with their other notations;
> - Venn diagrams.
>
> The sections follow the order of those notes: union, intersection, and difference come before [complements](#def-complement). The definition and example of an [Euler diagram](#def-euler-diagram) and the exercises are new.
>
> The section on [truth sets](#def-truth-set) is adapted from Section 4.5 of [*Discrete Mathematics for Computer Science: An open educational resource*](https://icsatkcc.github.io/DM4CS/dm4cs.html) by L.J. Miller (2019), licensed [CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/). This adaptation is shared under the same license. The definition, [Theorem 1](#thm-truth-sets-connectives), and [Theorem 2](#thm-truth-sets-implication) come from that section. The example, the exercises, and the [proofs](../chapters/direct-proof.llms.md#def-proof) are new.

> **NOTE:**
>
> After this chapter, you can:
>
> - find the [union](#def-union), [intersection](#def-intersection), [difference](#def-set-difference), and [complement](#def-complement) of [sets](../chapters/sets.llms.md#def-set);
> - take unions and intersections over an [indexed family](#def-indexed-union) of sets;
> - draw a [Venn diagram](#def-venn-diagram) or an [Euler diagram](#def-euler-diagram) of sets;
> - check whether sets are [disjoint](#def-disjoint-sets) or [pairwise disjoint](#def-pairwise-disjoint);
> - find the [truth set](#def-truth-set) of a [predicate](../chapters/propositional-logic.llms.md#def-predicate), and use truth sets to check whether one predicate [implies](../chapters/propositional-logic.llms.md#def-implies) another.

# 1 Union, intersection, and difference

> **NOTE:**
>
> **Exercise 1 (Keywords in two languages)** A code editor [highlights](https://en.wikipedia.org/wiki/Syntax_highlighting) the [keywords](https://en.wikipedia.org/wiki/Reserved_word) of [Python](https://en.wikipedia.org/wiki/Python_(programming_language)) and of [C](https://en.wikipedia.org/wiki/C_(programming_language)). These are the keywords each language uses for branches and loops:
>
> - [Python](https://docs.python.org/3/reference/lexical_analysis.html#keywords): [`if`](https://docs.python.org/3/reference/compound_stmts.html#the-if-statement), [`elif`](https://docs.python.org/3/reference/compound_stmts.html#the-if-statement), [`else`](https://docs.python.org/3/reference/compound_stmts.html#the-if-statement), [`for`](https://docs.python.org/3/reference/compound_stmts.html#the-for-statement), [`while`](https://docs.python.org/3/reference/compound_stmts.html#the-while-statement), [`break`](https://docs.python.org/3/reference/simple_stmts.html#the-break-statement), [`continue`](https://docs.python.org/3/reference/simple_stmts.html#the-continue-statement), [`return`](https://docs.python.org/3/reference/simple_stmts.html#the-return-statement);
> - [C](https://www.open-std.org/jtc1/sc22/wg14/www/docs/n1570.pdf) (section 6.4.1 of the C11 standard draft): [`if`](https://en.cppreference.com/w/c/keyword/if), [`else`](https://en.cppreference.com/w/c/keyword/else), [`switch`](https://en.cppreference.com/w/c/keyword/switch), [`case`](https://en.cppreference.com/w/c/keyword/case), [`default`](https://en.cppreference.com/w/c/keyword/default), [`for`](https://en.cppreference.com/w/c/keyword/for), [`while`](https://en.cppreference.com/w/c/keyword/while), [`do`](https://en.cppreference.com/w/c/keyword/do), [`break`](https://en.cppreference.com/w/c/keyword/break), [`continue`](https://en.cppreference.com/w/c/keyword/continue), [`return`](https://en.cppreference.com/w/c/keyword/return), [`goto`](https://en.cppreference.com/w/c/keyword/goto).
>
> Which of these words are keywords in both languages?

> **NOTE:**
>
> *Solution 1*. Seven words are keywords in both languages: [`if`](https://en.cppreference.com/w/c/keyword/if), [`else`](https://en.cppreference.com/w/c/keyword/else), [`for`](https://en.cppreference.com/w/c/keyword/for), [`while`](https://en.cppreference.com/w/c/keyword/while), [`break`](https://en.cppreference.com/w/c/keyword/break), [`continue`](https://en.cppreference.com/w/c/keyword/continue), and [`return`](https://en.cppreference.com/w/c/keyword/return).
>
> The answer does not depend on the order in which the words are listed. A word listed twice would still count once. A collection where only membership matters, and not order or repetition, is a [set](../chapters/sets.llms.md#def-set), defined on the [Sets](../chapters/sets.llms.md#sec-sets) page. The question asked for the words that belong to both sets, their [intersection](#def-intersection). Other questions about the editor ask for other combinations, such as the words in either list (the [union](#def-union)), or the words in the Python list but not in the C list (the [difference](#def-set-difference)). The rest of the [Set operations](#sec-set-operations) section defines all three.

> **NOTE:**
>
> **Exercise 2 (Two sets from their overlap)** Find sets $A$ and $B$ whose common elements are exactly $2$ and $3$, and whose elements together are exactly $1$, $2$, $3$ and $4$.

> **NOTE:**
>
> *Solution 2*. $A = {\mathopen{}\left\{1, 2, 3\right\}\mathclose{}}$ and $B = {\mathopen{}\left\{2, 3, 4\right\}\mathclose{}}$ work: the elements in both are $2$ and $3$, and the elements in one or the other are $1$, $2$, $3$ and $4$. So do $A = {\mathopen{}\left\{1, 2, 3, 4\right\}\mathclose{}}$ and $B = {\mathopen{}\left\{2, 3\right\}\mathclose{}}$.

> **NOTE:**
>
> **Definition 1 (Union)** The **[union](https://en.wiktionary.org/wiki/union)** [\[1\]](#ref-wikipedia_union_set_theory) of [sets](../chapters/sets.llms.md#def-set) $A$ and $B$, written $A \cup B$, is the set of [elements](../chapters/sets.llms.md#def-element) that are in $A$, in $B$, or in both:
>
> $$A \cup B \stackrel{\text{def}}{=}{\mathopen{}\left\{x : x \in A \text{ or } x \in B\right\}\mathclose{}}$$

> **NOTE:**
>
> **Definition 2 (Union of a family of sets)** Let $I$ be a [set of indices](../chapters/subsets.llms.md#def-index-set), such as $\mathopen{}\left\{1, \ldots, n\right\}\mathclose{}$ or $\mathopen{}\left\{1, 2, 3, \ldots\right\}\mathclose{}$, and let $A_i$ be a [set](../chapters/sets.llms.md#def-set) for each $i \in I$. The **union** of the sets $A_i$, written $\bigcup_{i \in I} A_i$, is the set of [elements](../chapters/sets.llms.md#def-element) that are in at least one $A_i$. For $I = \mathopen{}\left\{1, \ldots, n\right\}\mathclose{}$, it is also written $\bigcup_{i=1}^{n} A_i$ or $A_1 \cup \cdots \cup A_n$, and for $I = \mathopen{}\left\{1, 2, 3, \ldots\right\}\mathclose{}$, it is written $\bigcup_{i=1}^{\infty} A_i$.

> **NOTE:**
>
> **Definition 3 (Intersection)** The **[intersection](https://en.wiktionary.org/wiki/intersection)** [\[2\]](#ref-wikipedia_intersection_set_theory) of [sets](../chapters/sets.llms.md#def-set) $A$ and $B$, written $A \cap B$, is the set of [elements](../chapters/sets.llms.md#def-element) that are in both $A$ and $B$:
>
> $$A \cap B \stackrel{\text{def}}{=}{\mathopen{}\left\{x : x \in A \text{ and } x \in B\right\}\mathclose{}}$$

> **NOTE:**
>
> Trefor Bazett defines the union of two sets in [The union of two sets](https://www.youtube.com/watch?v=EF3m9bSbtdI) (5 min) [\[3\]](#ref-bazettdiscrete).
>
> Trefor Bazett defines set intersection in [a video on intersecting two sets](https://www.youtube.com/watch?v=zEvQTK17xzY) (6 min) [\[3\]](#ref-bazettdiscrete).
>
> Luvreet Sangha draws unions and intersections as Venn diagrams in [2.2.1 Venn Diagrams, Intersection, and Union](https://www.youtube.com/watch?v=dRQYhJhyAMo) (5 min) [\[4\]](#ref-sangha2024discrete).

> **NOTE:**
>
> **Definition 4 (Intersection of a family of sets)** Let $I$ be a nonempty [set of indices](../chapters/subsets.llms.md#def-index-set), such as $\mathopen{}\left\{1, \ldots, n\right\}\mathclose{}$ or $\mathopen{}\left\{1, 2, 3, \ldots\right\}\mathclose{}$, and let $A_i$ be a [set](../chapters/sets.llms.md#def-set) for each $i \in I$. The **intersection** of the sets $A_i$, written $\bigcap_{i \in I} A_i$, is the set of [elements](../chapters/sets.llms.md#def-element) that are in every $A_i$. For $I = \mathopen{}\left\{1, \ldots, n\right\}\mathclose{}$, it is also written $\bigcap_{i=1}^{n} A_i$ or $A_1 \cap \cdots \cap A_n$, and for $I = \mathopen{}\left\{1, 2, 3, \ldots\right\}\mathclose{}$, it is written $\bigcap_{i=1}^{\infty} A_i$.

> **NOTE:**
>
> **Exercise 3 (People who lost access to a file)** On Monday, the people who may open a file are $M = {\mathopen{}\left\{\text{Ana}, \text{Ben}, \text{Cy}, \text{Dee}\right\}\mathclose{}}$. On Tuesday, they are $T = {\mathopen{}\left\{\text{Ben}, \text{Dee}, \text{Eli}\right\}\mathclose{}}$.
>
> Who could open the file on Monday but not on Tuesday?

> **NOTE:**
>
> *Solution 3*. Ana and Cy. They are the [elements](../chapters/sets.llms.md#def-element) of $M$ that are not in $T$, so they form the [set difference](#def-set-difference) $M \setminus T = {\mathopen{}\left\{\text{Ana}, \text{Cy}\right\}\mathclose{}}$.
>
> In the other order, $T \setminus M = {\mathopen{}\left\{\text{Eli}\right\}\mathclose{}}$, the one person who gained access.

> **NOTE:**
>
> **Definition 5 (Set difference)** The **set difference** of [sets](../chapters/sets.llms.md#def-set) $A$ and $B$, written $A \setminus B$, is the set of [elements](../chapters/sets.llms.md#def-element) of $A$ that are not in $B$ [\[5\]](#ref-wiktionary_set_difference), [\[6\]](#ref-wikipedia_complement_set_theory):
>
> $$A \setminus B \stackrel{\text{def}}{=}{\mathopen{}\left\{x \in A : x \notin B\right\}\mathclose{}}$$
>
> Some sources use $A - B$ instead.

> **NOTE:**
>
> **Example 1 (Combining sets of die rolls)** Let $A = {\mathopen{}\left\{2, 4, 6\right\}\mathclose{}}$ (the even rolls) and $B = {\mathopen{}\left\{1, 2, 3\right\}\mathclose{}}$ (the rolls of at most 3). Then:
>
> - $A \cup B = {\mathopen{}\left\{1, 2, 3, 4, 6\right\}\mathclose{}}$, the rolls that are even or at most 3;
> - $A \cap B = {\mathopen{}\left\{2\right\}\mathclose{}}$, the only roll that is both;
> - $A \setminus B = {\mathopen{}\left\{4, 6\right\}\mathclose{}}$, the even rolls greater than 3;
> - ${\mathopen{}\left\{2, 4, 6\right\}\mathclose{}} \cap {\mathopen{}\left\{1, 3, 5\right\}\mathclose{}} = \emptyset$: no roll is both even and odd.

> **NOTE:**
>
> **Example 2 (Unions and intersections of many sets)**  
>
> - $$\begin{aligned}
>   \bigcup_{i=1}^{3} {\mathopen{}\left\{i, i + 1\right\}\mathclose{}} &= {\mathopen{}\left\{1, 2\right\}\mathclose{}} \cup {\mathopen{}\left\{2, 3\right\}\mathclose{}} \cup {\mathopen{}\left\{3, 4\right\}\mathclose{}} \\
>   &= {\mathopen{}\left\{1, 2, 3, 4\right\}\mathclose{}}.
>   \end{aligned}$$
>
> - $\bigcup_{i=0}^{\infty} {\mathopen{}\left\{i\right\}\mathclose{}} = {\mathbb{Z}_{\geq 0}}$: each [non-negative integer](../chapters/sets.llms.md#def-nonnegative-integers) $n$ is in the [set](../chapters/sets.llms.md#def-set) ${\mathopen{}\left\{n\right\}\mathclose{}}$, and each set ${\mathopen{}\left\{i\right\}\mathclose{}}$ contains only the non-negative integer $i$.
>
> - $\bigcap_{i=1}^{\infty} [0, 1/i] = {\mathopen{}\left\{0\right\}\mathclose{}}$: $0$ is in every interval $[0, 1/i]$; a number $x > 0$ is not in $[0, 1/i]$ once $i > 1/x$; and a number $x < 0$ is in none of them.

> **NOTE:**
>
> **Exercise 4 (The union of a family of three sets)** For each $i \in {\mathopen{}\left\{1, 2, 3\right\}\mathclose{}}$, let $A_i = {\mathopen{}\left\{0, i, 2i\right\}\mathclose{}}$.
>
> Find $\bigcup_{i=1}^{3} A_i$, the [union](#def-indexed-union) of the three [sets](../chapters/sets.llms.md#def-set).

> **NOTE:**
>
> *Solution 4*. The [union](#def-indexed-union) holds every number that is in at least one of the three [sets](../chapters/sets.llms.md#def-set): $$\begin{aligned}
> \bigcup_{i=1}^{3} A_i
> &= {\mathopen{}\left\{0, 1, 2\right\}\mathclose{}} \cup {\mathopen{}\left\{0, 2, 4\right\}\mathclose{}} \cup {\mathopen{}\left\{0, 3, 6\right\}\mathclose{}} \\
> &= {\mathopen{}\left\{0, 1, 2, 3, 4, 6\right\}\mathclose{}}.
> \end{aligned}
> \tag{1}$$

# 2 Complements and disjoint sets

> **NOTE:**
>
> **Exercise 5 (Questions skipped on a quiz)** A quiz has questions numbered from $1$ to $10$. Ana answers the questions in $A = {\mathopen{}\left\{1, 2, 4, 5, 7, 8, 10\right\}\mathclose{}}$.
>
> Which questions does Ana skip?

> **NOTE:**
>
> *Solution 5*. Questions $3$, $6$, and $9$. Let $S = {\mathopen{}\left\{1, 2, \ldots, 10\right\}\mathclose{}}$ be the [set](../chapters/sets.llms.md#def-set) of all the questions. The skipped questions are the [complement](#def-complement) of $A$ in $S$: $A^c = {\mathopen{}\left\{3, 6, 9\right\}\mathclose{}}$.
>
> The answer depends on $S$ as well as on $A$. On a quiz with $12$ questions, the same answers would leave ${\mathopen{}\left\{3, 6, 9, 11, 12\right\}\mathclose{}}$.

> **NOTE:**
>
> **Definition 6 (Complement)**  
>
> Let $A$ be a [subset](../chapters/subsets.llms.md#def-subset) of a [set](../chapters/sets.llms.md#def-set) $S$. The **complement** of $A$ in $S$ is the [set difference](#def-set-difference) $S \setminus A$: the [elements](../chapters/sets.llms.md#def-element) of $S$ that are not in $A$ [\[6\]](#ref-wikipedia_complement_set_theory), [\[7\]](#ref-wiktionary_complement). When the set $S$ is clear from context, the complement of $A$ is written $A^c$:
>
> $$A^c \stackrel{\text{def}}{=}S \setminus A = {\mathopen{}\left\{x \in S : x \notin A\right\}\mathclose{}}$$
>
> Some sources use $\overline{A}$ instead.

> **NOTE:**
>
> Trefor Bazett defines the universe and the complement of a set in [Universes and Complements in Set Theory](https://www.youtube.com/watch?v=G4NLidjwbEA) (3 min) [\[3\]](#ref-bazettdiscrete).
>
> Luvreet Sangha defines the complement and the set difference in [2.2.2 Complement and Set Difference](https://www.youtube.com/watch?v=n8Wv434Hb9I) (6 min) [\[4\]](#ref-sangha2024discrete).

> **NOTE:**
>
> **Definition 7 (Universal set, universe)**  
>
> A **universal set** (also called a **universe**) for a group of [sets](../chapters/sets.llms.md#def-set) is a set $S$ that has every one of them as a [subset](../chapters/subsets.llms.md#def-subset) [\[6\]](#ref-wikipedia_complement_set_theory), [\[8\]](#ref-wiktionary_universal_set), [\[9\]](#ref-wiktionary_universe). The [complement](#def-complement) of each of them is taken in $S$.

> **NOTE:**
>
> **Example 3 (A universal set for the even integers)** For the [set](../chapters/sets.llms.md#def-set) of [even integers](../chapters/divisibility.llms.md#def-even-odd), the [universal set](#def-universal-set) might be the set of all [integers](../chapters/divisibility.llms.md#def-integers). Then the [complement](#def-complement) is the set of [odd integers](../chapters/divisibility.llms.md#def-odd) ([Figure 1](#fig-universal-set)).
>
> [![A shaded rectangle labeled with the set of all integers holds an unshaded circle labeled E. The even numbers -2, 0, 4 and 6 are inside the circle. The odd numbers -3, 1, 5 and 9 are outside it, in the shaded part, which is labeled as the complement of E.](set-operations_files/figure-html/universal-set-plot-1.png)](set-operations_files/figure-html/universal-set-plot-1.png "Figure 1: The even integers, E, in the universal set of all integers, with a few numbers written in. The shaded region is the complement, E^c.")
>
> Figure 1: The [even integers](../chapters/divisibility.llms.md#def-even-odd), $E$, in the [universal set](#def-universal-set) of all [integers](../chapters/divisibility.llms.md#def-integers), with a few numbers written in. The shaded region is the [complement](#def-complement), $E^c$.

> **NOTE:**
>
> **Example 4 (A universal set for the vowels)**  
>
> For the [set](../chapters/sets.llms.md#def-set) of vowels, the [universal set](#def-universal-set) might be the set of the 26 letters from A to Z. Then the [complement](#def-complement) is the set of consonants.

> **NOTE:**
>
> **Example 5 (Complements of sets of die rolls)** Let $S = {\mathopen{}\left\{1, 2, 3, 4, 5, 6\right\}\mathclose{}}$ be the possible rolls of a die.
>
> - The complement of the even rolls $A = {\mathopen{}\left\{2, 4, 6\right\}\mathclose{}}$ is $A^c = {\mathopen{}\left\{1, 3, 5\right\}\mathclose{}}$, the odd rolls.
> - The complement of $S$ itself is $S^c = \emptyset$, and the complement of $\emptyset$ is $\emptyset^c = S$.
>
> The complement depends on $S$: in $S = {\mathopen{}\left\{1, 2, 3, 4, 5, 6\right\}\mathclose{}}$, the complement of ${\mathopen{}\left\{2, 4, 6\right\}\mathclose{}}$ is ${\mathopen{}\left\{1, 3, 5\right\}\mathclose{}}$, but in $S = {\mathopen{}\left\{2, 4, 6, 8\right\}\mathclose{}}$, it is ${\mathopen{}\left\{8\right\}\mathclose{}}$.

> **NOTE:**
>
> **Definition 8 (Venn diagram)**  
>
> A **Venn diagram** of $n$ [sets](../chapters/sets.llms.md#def-set) is a diagram that draws each set as a closed curve, usually a circle, inside a rectangle that stands for the set $S$ that the sets are [subsets](../chapters/subsets.llms.md#def-subset) of, as in [Definition 6](#def-complement), and overlaps the curves so that each of the $2^n$ ways to be in some of the sets and not in the others has its own region, even a region that no [element](../chapters/sets.llms.md#def-element) is in [\[10\]](#ref-wikipedia_venn_diagram), [\[11\]](#ref-wiktionary_venn_diagram). Each region stands for the elements that are in exactly the sets whose curves surround it.

> **NOTE:**
>
> **Example 6 (Letters of two words)** Let $L$ be the set of letters in the word LOGIC, and $M$ the set of letters in the word MAGIC, inside the set $S$ of the 26 letters of the alphabet. [Figure 2](#fig-venn-letters) draws them.
>
> [![A Venn diagram: inside a rectangle labelled S, circle L holds L and O, circle M holds M and A, and their shaded overlap holds G, I and C.](../images/venn-letters.png)](../images/venn-letters.png "Figure 2: The letters of LOGIC (L) and of MAGIC (M), with L \cap M shaded.")
>
> Figure 2: The letters of LOGIC ($L$) and of MAGIC ($M$), with $L \cap M$ shaded.
>
> - The shaded region, inside both circles, is $L \cap M = {\mathopen{}\left\{\text{G}, \text{I}, \text{C}\right\}\mathclose{}}$.
> - The part of circle $L$ outside circle $M$ is $L \setminus M = {\mathopen{}\left\{\text{L}, \text{O}\right\}\mathclose{}}$.
> - Everything inside either circle is $L \cup M = {\mathopen{}\left\{\text{L}, \text{O}, \text{G}, \text{I}, \text{C}, \text{M}, \text{A}\right\}\mathclose{}}$.
> - Everything in the rectangle outside circle $L$ is $L^c$, the 21 letters not in LOGIC.

> **NOTE:**
>
> **Exercise 6 (The region of a Venn diagram that holds** $9$)  
>
> A [Venn diagram](#def-venn-diagram) has a circle for the [set](../chapters/sets.llms.md#def-set) $E$ of [even integers](../chapters/divisibility.llms.md#def-even-odd) and a circle for the set $T$ of multiples of $3$, inside a rectangle for $\mathbb{Z}$.
>
> Which region holds $9$?

> **NOTE:**
>
> *Solution 6*.
>
> $9$ is in circle $T$ and outside circle $E$, as [Figure 3](#fig-venn-region) shows:
>
> - $9 = 3 \cdot 3$ is a multiple of $3$, so $9 \in T$;
> - $9$ is not [even](../chapters/divisibility.llms.md#def-even-odd), so $9 \notin E$.
>
> That region is the [set difference](#def-set-difference) $T \setminus E$.
>
> [![A Venn diagram inside a rectangle labeled Z. Two circles overlap: E on the left and T on the right. The number 4 is in E only, 6 is in the overlap, 9 is in T only, in the shaded part, and 5 is outside both circles.](set-operations_files/figure-html/venn-region-plot-1.png)](set-operations_files/figure-html/venn-region-plot-1.png "Figure 3: A Venn diagram of the even integers, E, and the multiples of 3, T, with one number written in each region. The shaded region, T \setminus E, holds 9.")
>
> Figure 3: A [Venn diagram](#def-venn-diagram) of the [even integers](../chapters/divisibility.llms.md#def-even-odd), $E$, and the multiples of $3$, $T$, with one number written in each region. The shaded region, $T \setminus E$, holds $9$.

> **NOTE:**
>
> **Exercise 7 (Bookings that clash)** Three groups book one room. Each booking is the [set](../chapters/sets.llms.md#def-set) of hours it uses:
>
> - $A = {\mathopen{}\left\{9, 10\right\}\mathclose{}}$;
> - $B = {\mathopen{}\left\{11, 12\right\}\mathclose{}}$;
> - $C = {\mathopen{}\left\{12, 13, 14\right\}\mathclose{}}$.
>
> Which two bookings clash?

> **NOTE:**
>
> *Solution 7*. $B$ and $C$ clash, because both use hour $12$: $B \cap C = {\mathopen{}\left\{12\right\}\mathclose{}}$.
>
> The other two pairs share no hour: $A \cap B = \emptyset$ and $A \cap C = \emptyset$. Two [sets](../chapters/sets.llms.md#def-set) with no [element](../chapters/sets.llms.md#def-element) in common are [disjoint](#def-disjoint-sets). A schedule has no clash exactly when its bookings are [pairwise disjoint](#def-pairwise-disjoint).

> **NOTE:**
>
> **Definition 9 (Disjoint sets)** Two [sets](../chapters/sets.llms.md#def-set) $A$ and $B$ are **disjoint** if their [intersection](#def-intersection) is the [empty set](../chapters/sets.llms.md#def-empty-set):
>
> $$A \cap B = \emptyset$$

> **NOTE:**
>
> **Example 7 (Two disjoint sets of die rolls)** For the die rolls $D = {\mathopen{}\left\{1, 2, 3, 4, 5, 6\right\}\mathclose{}}$ ([sets of die rolls](../chapters/sets.llms.md#exm-set)), the sets ${\mathopen{}\left\{1, 2\right\}\mathclose{}}$ and ${\mathopen{}\left\{5, 6\right\}\mathclose{}}$ are disjoint: no roll is in both. The sets ${\mathopen{}\left\{2, 4, 6\right\}\mathclose{}}$ and ${\mathopen{}\left\{1, 2\right\}\mathclose{}}$ are not, because $2$ is in both.

> **NOTE:**
>
> **Definition 10 (Pairwise disjoint sets, mutually disjoint sets)** Some [sets](../chapters/sets.llms.md#def-set) $A_1, A_2, \ldots$ (a list that may end or go on without end) are **pairwise disjoint** [\[12\]](#ref-wikipedia_disjoint_sets) (also called **mutually disjoint**) when every two of them are [disjoint](#def-disjoint-sets):
>
> $$A_i \cap A_j = \emptyset \quad \text{for all } i \neq j$$

> **NOTE:**
>
> **Example 8 (Low, middle and high die rolls)** For the die rolls $D = {\mathopen{}\left\{1, 2, 3, 4, 5, 6\right\}\mathclose{}}$ ([sets of die rolls](../chapters/sets.llms.md#exm-set)), the sets ${\mathopen{}\left\{1, 2\right\}\mathclose{}}$, ${\mathopen{}\left\{3, 4\right\}\mathclose{}}$ and ${\mathopen{}\left\{5, 6\right\}\mathclose{}}$ are [pairwise disjoint](#def-pairwise-disjoint): no roll is in more than one of them. The sets ${\mathopen{}\left\{1, 2\right\}\mathclose{}}$, ${\mathopen{}\left\{3, 4\right\}\mathclose{}}$ and ${\mathopen{}\left\{2, 5\right\}\mathclose{}}$ are not, because $2$ is in both the first and the third.

> **NOTE:**
>
> **Definition 11 (Euler diagram)**  
>
> An **Euler diagram** of some [sets](../chapters/sets.llms.md#def-set) is a diagram that draws each set as a closed curve inside a rectangle that stands for the set $S$ the sets are [subsets](../chapters/subsets.llms.md#def-subset) of [\[13\]](#ref-wikipedia_euler_diagram), [\[14\]](#ref-wiktionary_euler_diagram). It draws a region for a way to be in some of the sets and not in the others only when some [element](../chapters/sets.llms.md#def-element) of $S$ is in exactly those sets. So a subset is drawn as a curve inside the curve of the set that holds it, and [disjoint sets](#def-disjoint-sets) are drawn as curves that do not meet.

> **NOTE:**
>
> **Example 9 (A subset in each kind of diagram)** Let $L$ be the [set](../chapters/sets.llms.md#def-set) of letters in the word LOGIC, as in [Example 6](#exm-venn-diagram), and let $C$ be the set of letters in the word COG. Every letter of COG is in LOGIC, so $C \subseteq L$. [Figure 4](#fig-euler-letters) draws $C$ and $L$ both ways.
>
> [![A Venn diagram in a rectangle S with overlapping circles C and L. The overlap holds C, O and G, circle L outside C holds L and I, and the part of circle C outside L is shaded and holds no letter.](set-operations_files/figure-html/fig-euler-letters-1.png)](set-operations_files/figure-html/fig-euler-letters-1.png "Figure 4 (a): Venn diagram, with C \setminus L shaded")
>
> \(a\) Venn diagram, with $C \setminus L$ shaded
>
> [![An Euler diagram in a rectangle S: circle C lies inside circle L. Circle C holds C, O and G, and circle L outside C holds L and I.](set-operations_files/figure-html/fig-euler-letters-2.png)](set-operations_files/figure-html/fig-euler-letters-2.png "Figure 4 (b): Euler diagram")
>
> \(b\) Euler diagram
>
> Figure 4: The letters of LOGIC ($L$) and of COG ($C$), in a Venn diagram and in an Euler diagram.
>
> Show code
>
> ``` downlit
> # knitr runs a chapter's chunks in chapters/, so the package's R/ is "../R".
> source(file.path("..", "R", "plot_venn.R"))
> source(file.path("..", "R", "plot_one_venn.R"))
> venn <- "Venn"
> euler <- "Euler"
> letters_circles <- data.frame(
>   panel = c(venn, venn, euler, euler),
>   set = c("C", "L", "C", "L"),
>   x = c(2.1, 3.6, 2.6, 3.1),
>   y = 2,
>   r = c(1.1, 1.4, 0.75, 1.4)
> )
> letters_elements <- data.frame(
>   panel = c(venn, venn, euler, euler),
>   x = c(2.85, 4.3, 2.6, 4.05),
>   y = 2,
>   label = c("C\nO\nG", "L\nI", "C O G", "L\nI")
> )
> euler_letters <- plot_venn(
>   letters_circles,
>   panels = list(
>     "Venn" = function(inside) inside$C & !inside$L,
>     "Euler" = function(inside) rep(FALSE, nrow(inside))
>   ),
>   labels = letters_elements
> )
> invisible(lapply(euler_letters, print))
> ```

> **NOTE:**
>
> *Remark 1* (Reading the two diagrams of COG and LOGIC).
>
> - The [Venn diagram](#def-venn-diagram) in [Figure 4 (a)](#fig-euler-letters-1) has a region for $C \setminus L$, the letters of COG that are not in LOGIC. That region is shaded, and it holds no letter: $C \setminus L = \emptyset$.
> - The [Euler diagram](#def-euler-diagram) in [Figure 4 (b)](#fig-euler-letters-2) has no region for $C \setminus L$: it draws circle $C$ inside circle $L$, which shows $C \subseteq L$ at a glance.
>
> A diagram can be both kinds. In [Example 6](#exm-venn-diagram), every region of the Venn diagram of $L$ and $M$ in [Figure 2](#fig-venn-letters) holds a letter, so no region is empty, and that diagram meets [Definition 11](#def-euler-diagram) too.

# 3 Truth sets of predicates

> **NOTE:**
>
> **Definition 12 (Truth set)**  
>
> Let $P(x)$ be a [predicate](../chapters/propositional-logic.llms.md#def-predicate) whose [domain](../chapters/predicates-quantifiers.llms.md#def-domain-of-discourse) is a [set](../chapters/sets.llms.md#def-set) $S$. The **truth set** of $P(x)$ is the set of [elements](../chapters/sets.llms.md#def-element) of $S$ that make $P(x)$ true [\[15\]](#ref-wikipedia_truth_set). In [set-builder notation](../chapters/sets.llms.md#def-set-builder), it is ${{\mathopen{}\left\{x \in S : P(x)\right\}\mathclose{}}}$.

> **NOTE:**
>
> **Example 10 (Truth sets of two predicates about die rolls)**  
>
> Let $S = {\mathopen{}\left\{1, 2, 3, 4, 5, 6\right\}\mathclose{}}$ be the possible rolls of a die.
>
> - For “$x$ is even”, the [truth set](#def-truth-set) is ${{\mathopen{}\left\{x \in S : x \text{ is even}\right\}\mathclose{}}} = {\mathopen{}\left\{2, 4, 6\right\}\mathclose{}}$.
> - For “$x$ is at most $3$”, it is ${{\mathopen{}\left\{x \in S : x \le 3\right\}\mathclose{}}} = {\mathopen{}\left\{1, 2, 3\right\}\mathclose{}}$.
> - No roll makes the [predicate](../chapters/propositional-logic.llms.md#def-predicate) $x > 6$ true, so its truth set is the [empty set](../chapters/sets.llms.md#def-empty-set) $\emptyset$.
>
> The truth set depends on the [domain](../chapters/predicates-quantifiers.llms.md#def-domain-of-discourse): with the domain ${\mathopen{}\left\{4, 5, 6\right\}\mathclose{}}$ in place of $S$, the truth set of “$x$ is at most $3$” is $\emptyset$.

> **NOTE:**
>
> **Exercise 8 (Truth sets of compound predicates about die rolls)**  
>
> Let $S = {\mathopen{}\left\{1, 2, 3, 4, 5, 6\right\}\mathclose{}}$ be the possible rolls of a die, and let $E = {\mathopen{}\left\{2, 4, 6\right\}\mathclose{}}$ and $L = {\mathopen{}\left\{1, 2, 3\right\}\mathclose{}}$ be the [truth sets](#def-truth-set) of “$x$ is even” and “$x$ is at most $3$”, as in [Example 10](#exm-truth-set). Three compound [predicates](../chapters/propositional-logic.llms.md#def-predicate) about a roll $x$ are:
>
> - “$x$ is even [and](../chapters/propositional-logic.llms.md#def-and) at most $3$”;
> - “$x$ is even [or](../chapters/propositional-logic.llms.md#def-or) at most $3$”;
> - “$x$ is [not](../chapters/propositional-logic.llms.md#def-not) at most $3$”.
>
> Express the truth set of each one in terms of $E$, $L$, and $S$, using an [intersection](#def-intersection), a [union](#def-union), or a [complement](#def-complement).

> **NOTE:**
>
> *Solution 8*. Checking each roll from $1$ to $6$ gives these [truth sets](#def-truth-set):
>
> - $2$ is the only roll that is even and at most $3$, so the truth set of “$x$ is even and at most $3$” is ${\mathopen{}\left\{2\right\}\mathclose{}}$, the [intersection](#def-intersection) $E \cap L$;
> - every roll but $5$ is even or at most $3$, so the truth set of “$x$ is even or at most $3$” is ${\mathopen{}\left\{1, 2, 3, 4, 6\right\}\mathclose{}}$, the [union](#def-union) $E \cup L$;
> - the rolls that are not at most $3$ are $4$, $5$, and $6$, so the truth set of “$x$ is not at most $3$” is ${\mathopen{}\left\{4, 5, 6\right\}\mathclose{}}$, the [complement](#def-complement) $S \setminus L$ of $L$ in $S$.

> **NOTE:**
>
> **Theorem 1 (The truth sets of and, or, and not are the intersection, union, and complement)** Let $P(x)$ and $Q(x)$ be [predicates](../chapters/propositional-logic.llms.md#def-predicate) whose [domain](../chapters/predicates-quantifiers.llms.md#def-domain-of-discourse) is a [set](../chapters/sets.llms.md#def-set) $S$, and let $A = {{\mathopen{}\left\{x \in S : P(x)\right\}\mathclose{}}}$ and $B = {{\mathopen{}\left\{x \in S : Q(x)\right\}\mathclose{}}}$ be their [truth sets](#def-truth-set). Then [and](../chapters/propositional-logic.llms.md#def-and) gives the [intersection](#def-intersection) of the truth sets, [or](../chapters/propositional-logic.llms.md#def-or) gives their [union](#def-union), and [not](../chapters/propositional-logic.llms.md#def-not) gives the [complement](#def-complement) in $S$:
>
> $$\begin{aligned}
> {{\mathopen{}\left\{x \in S : P(x) \land Q(x)\right\}\mathclose{}}} &= A \cap B \\
> {{\mathopen{}\left\{x \in S : P(x) \lor Q(x)\right\}\mathclose{}}} &= A \cup B \\
> {{\mathopen{}\left\{x \in S : \neg P(x)\right\}\mathclose{}}} &= S \setminus A
> \end{aligned}
> \tag{2}$$

> **NOTE:**
>
> *Proof*. Two [sets](../chapters/sets.llms.md#def-set) are [equal](../chapters/sets.llms.md#def-set-equality) when they have the same [elements](../chapters/sets.llms.md#def-element), so for each line it is enough to show that an element $x$ of $S$ is in the left-hand side [if and only if](../chapters/propositional-logic.llms.md#def-necessary-sufficient) ($\iff$) it is in the right-hand side.
>
> For the first line:
>
> $$\begin{aligned}
> x \in {{\mathopen{}\left\{x \in S : P(x) \land Q(x)\right\}\mathclose{}}}
> &\iff P(x) \land Q(x)
> && \text{(set-builder notation)} \\
> &\iff P(x) \text{ and } Q(x)
> && \text{(and)} \\
> &\iff x \in A \text{ and } x \in B
> && \text{(set-builder notation)} \\
> &\iff x \in A \cap B
> && \text{(intersection)}
> \end{aligned}
> \tag{3}$$
>
> The second line follows the same steps, with “or” in place of “and” and [union](#def-union) in place of [intersection](#def-intersection). For the third line:
>
> $$\begin{aligned}
> x \in {{\mathopen{}\left\{x \in S : \neg P(x)\right\}\mathclose{}}}
> &\iff \neg P(x)
> && \text{(set-builder notation)} \\
> &\iff P(x) \text{ is false}
> && \text{(not)} \\
> &\iff x \notin A
> && \text{(set-builder notation)} \\
> &\iff x \in S \setminus A
> && \text{(set difference, since } x \in S\text{)}
> \end{aligned}
> \tag{4}$$

> **NOTE:**
>
> **Exercise 9 (Small rolls are at most four)**  
>
> Let $S = {\mathopen{}\left\{1, 2, 3, 4, 5, 6\right\}\mathclose{}}$ be the possible rolls of a die.
>
> Judging from the [truth sets](#def-truth-set) of $x \le 2$ and of $x \le 4$, is $\forall x \in S, ((x \le 2) \Rightarrow (x \le 4))$ true?

> **NOTE:**
>
> *Solution 9*. The [truth sets](#def-truth-set) of $x \le 2$ and $x \le 4$ are ${\mathopen{}\left\{1, 2\right\}\mathclose{}}$ and ${\mathopen{}\left\{1, 2, 3, 4\right\}\mathclose{}}$.
>
> Yes, $\forall x \in S, ((x \le 2) \Rightarrow (x \le 4))$ is true. For one roll, $(x \le 2) \Rightarrow (x \le 4)$ is false only if the roll makes $x \le 2$ true and $x \le 4$ false, that is, only if the roll is an [element](../chapters/sets.llms.md#def-element) of the first truth set that is not in the second. No roll is, since ${\mathopen{}\left\{1, 2\right\}\mathclose{}}$ is a [subset](../chapters/subsets.llms.md#def-subset) of ${\mathopen{}\left\{1, 2, 3, 4\right\}\mathclose{}}$.

> **NOTE:**
>
> **Theorem 2 (A predicate implies another exactly when its truth set is a subset of the other’s)** Let $P(x)$ and $Q(x)$ be [predicates](../chapters/propositional-logic.llms.md#def-predicate) whose [domain](../chapters/predicates-quantifiers.llms.md#def-domain-of-discourse) is a [set](../chapters/sets.llms.md#def-set) $S$, and let $A = {{\mathopen{}\left\{x \in S : P(x)\right\}\mathclose{}}}$ and $B = {{\mathopen{}\left\{x \in S : Q(x)\right\}\mathclose{}}}$ be their [truth sets](#def-truth-set). Then $\forall x \in S, (P(x) \Rightarrow Q(x))$ is true [if and only if](../chapters/propositional-logic.llms.md#def-necessary-sufficient) $A$ is a [subset](../chapters/subsets.llms.md#def-subset) of $B$:
>
> $$\mathopen{}\left(\forall x \in S, (P(x) \Rightarrow Q(x))\right)\mathclose{}
> \iff
> A \subseteq B
> \tag{5}$$

> **NOTE:**
>
> *Proof*. By the definition of a [subset](../chapters/subsets.llms.md#def-subset), $A \subseteq B$ says that every [element](../chapters/sets.llms.md#def-element) of $S$ in $A$ is in $B$:
>
> $$\begin{aligned}
> A \subseteq B
> &\iff \forall x \in S, ((x \in A) \Rightarrow (x \in B))
> && \text{(subset)} \\
> &\iff \forall x \in S, (P(x) \Rightarrow Q(x))
> && \text{(set-builder notation)}
> \end{aligned}
> \tag{6}$$

> **NOTE:**
>
> **Exercise 10 (Truth sets of three predicates on the positive integers)**  
>
> The [domain](../chapters/predicates-quantifiers.llms.md#def-domain-of-discourse) of these three [predicates](../chapters/propositional-logic.llms.md#def-predicate) is the [set](../chapters/sets.llms.md#def-set) ${\mathbb{Z}_{> 0}}$ of [positive integers](../chapters/divisibility.llms.md#def-positive-integer):
>
> - $P(n)$: $n$ is [prime](../chapters/contrapositive-contradiction.llms.md#def-prime) and $n < 20$;
> - $Q(n)$: $n$ is a power of $2$;
> - $R(n)$: $n$ [divides](../chapters/divisibility.llms.md#def-divides) $16$.
>
> Using [Theorem 2](#thm-truth-sets-implication), which of the three predicates [implies](../chapters/propositional-logic.llms.md#def-implies) one of the other two for every $n \in {\mathbb{Z}_{> 0}}$?

> **NOTE:**
>
> *Solution 10*. The [truth sets](#def-truth-set) are:
>
> - for $P(n)$, the [primes](../chapters/contrapositive-contradiction.llms.md#def-prime) below $20$: ${\mathopen{}\left\{2, 3, 5, 7, 11, 13, 17, 19\right\}\mathclose{}}$;
> - for $Q(n)$, the powers of $2$: ${\mathopen{}\left\{1, 2, 4, 8, 16, 32, \ldots\right\}\mathclose{}}$;
> - for $R(n)$, the positive divisors of $16 = 2^4$: ${\mathopen{}\left\{1, 2, 4, 8, 16\right\}\mathclose{}}$.
>
> Every positive divisor of $2^4$ is $2^k$ for some $k$ from $0$ to $4$, so the truth set of $R(n)$ is a [subset](../chapters/subsets.llms.md#def-subset) of the truth set of $Q(n)$, and by [Theorem 2](#thm-truth-sets-implication), $R(n)$ [implies](../chapters/propositional-logic.llms.md#def-implies) $Q(n)$ for every $n \in {\mathbb{Z}_{> 0}}$.
>
> No other truth set is a subset of another, so nothing else implies anything:
>
> - $3$ is in the truth set of $P(n)$ but not in those of $Q(n)$ or $R(n)$;
> - $1$ is in the truth sets of $Q(n)$ and $R(n)$ but not in that of $P(n)$, since $1$ is not prime;
> - $32$ is in the truth set of $Q(n)$ but not in that of $R(n)$.
>
> Each of these [elements](../chapters/sets.llms.md#def-element) is a [counterexample](../chapters/predicates-quantifiers.llms.md#def-counterexample) showing that one [predicate](../chapters/propositional-logic.llms.md#def-predicate) does not imply another.

> **NOTE:**
>
> **Exercise 11 (An entailment question about two truth sets)**  
>
> Let the [domain](../chapters/predicates-quantifiers.llms.md#def-domain-of-discourse) be the [integers](../chapters/divisibility.llms.md#def-integers). The [truth set](#def-truth-set) of “$x$ is a multiple of $2$” is not a [subset](../chapters/subsets.llms.md#def-subset) of the truth set of “$x$ is a multiple of $6$”, because $4$ is in the first truth set but not in the second.
>
> What does the number $4$ show about whether “$x$ is a multiple of $2$” [entails](../chapters/rules-of-inference.llms.md#def-logical-entailment) “$x$ is a multiple of $6$”?

> **NOTE:**
>
> *Solution 11*. The number $4$ shows that “$x$ is a multiple of $2$” does not [entail](../chapters/rules-of-inference.llms.md#def-logical-entailment) “$x$ is a multiple of $6$”, because $x = 4$ makes the first [predicate](../chapters/propositional-logic.llms.md#def-predicate) true and the second one false. So the same number shows two things: the [truth set](#def-truth-set) of “$x$ is a multiple of $2$” is not a [subset](../chapters/subsets.llms.md#def-subset) of the truth set of “$x$ is a multiple of $6$”, and the first predicate does not entail the second.

> **NOTE:**
>
> **Corollary 1 (Entailment is a subset relation between truth sets)** Let $P(x)$ and $Q(x)$ be [predicates](../chapters/propositional-logic.llms.md#def-predicate) whose [domain](../chapters/predicates-quantifiers.llms.md#def-domain-of-discourse) is a [set](../chapters/sets.llms.md#def-set) $S$. Then $P(x)$ [logically entails](../chapters/rules-of-inference.llms.md#def-logical-entailment) $Q(x)$ [if and only if](../chapters/propositional-logic.llms.md#def-necessary-sufficient) the [truth set](#def-truth-set) of $P(x)$ is a [subset](../chapters/subsets.llms.md#def-subset) of the truth set of $Q(x)$ [\[16\]](#ref-wikipedia_logical_consequence):
>
> $${{\mathopen{}\left\{x \in S : P(x)\right\}\mathclose{}}} \subseteq {{\mathopen{}\left\{x \in S : Q(x)\right\}\mathclose{}}}.
> \tag{7}$$

> **NOTE:**
>
> *Proof*. By [Theorem: Entailment is implication with no exception](../chapters/rules-of-inference.llms.md#thm-entailment-implication), $P(x)$ [entails](../chapters/rules-of-inference.llms.md#def-logical-entailment) $Q(x)$ exactly when $\forall x \in S, \mathopen{}\left(P(x) \Rightarrow Q(x)\right)\mathclose{}$ is true. By [Theorem 2](#thm-truth-sets-implication), that is true exactly when [Equation 7](#eq-entailment-subset) holds.

> **NOTE:**
>
> **Example 11 (Entailment between inequalities)** Let the [domain](../chapters/predicates-quantifiers.llms.md#def-domain-of-discourse) be the [real numbers](../chapters/sets.llms.md#def-real-numbers). The [truth set](#def-truth-set) of “$x < 0$” is the [unbounded interval](../chapters/subsets.llms.md#def-unbounded-interval) $(-\infty, 0)$, and the truth set of “$x < 3$” is $(-\infty, 3)$. So [Corollary 1](#cor-entailment-subset) turns each question about [entailment](../chapters/rules-of-inference.llms.md#def-logical-entailment) into a question about two [intervals](../chapters/subsets.llms.md#def-interval):
>
> - “$x < 0$” [entails](../chapters/rules-of-inference.llms.md#def-logical-entailment) “$x < 3$”, because $(-\infty, 0) \subseteq (-\infty, 3)$.
> - “$x < 3$” does not entail “$x < 0$”, because $(-\infty, 3) \not\subseteq (-\infty, 0)$: the number $1$ is in $(-\infty, 3)$ but not in $(-\infty, 0)$.
>
> [Figure 5](#fig-entailment-subset) draws both intervals.
>
> Show code
>
> ``` downlit
> ray_labels <- c("x < 0", "x < 3")
> rays <- tibble::tibble(
>   label = factor(ray_labels, levels = rev(ray_labels)),
>   start = c(0, 3)
> )
> arrow_size <- grid::unit(0.1, "inches")
> ray_arrow <- grid::arrow(length = arrow_size)
>
> ggplot2::ggplot(rays) +
>   ggplot2::geom_vline(
>     xintercept = 1,
>     linetype = "dashed",
>     colour = "#D55E00"
>   ) +
>   ggplot2::geom_segment(
>     ggplot2::aes(x = start, xend = -3, y = label, yend = label),
>     linewidth = 1,
>     colour = "#0072B2",
>     arrow = ray_arrow
>   ) +
>   ggplot2::geom_point(
>     ggplot2::aes(x = start, y = label),
>     shape = 21,
>     size = 3.5,
>     stroke = 1,
>     fill = "white"
>   ) +
>   ggplot2::scale_x_continuous(
>     breaks = -3:4, # check-unexplained-choices: allow
>     limits = c(-3, 4)
>   ) +
>   ggplot2::labs(x = "Value of x", y = NULL) +
>   ggplot2::theme_minimal(base_size = 13)
> ```
>
> [![Two horizontal rays above one number line, each starting at a hollow dot and pointing left. The top ray starts at 0 and the bottom ray starts at 3. All of the top ray lies directly above the bottom ray. A dashed vertical line at 1 crosses the bottom ray and passes to the right of the top ray.](set-operations_files/figure-html/entailment-subset-plot-1.png)](set-operations_files/figure-html/entailment-subset-plot-1.png "Figure 5: The truth set of each inequality in Example 11. A hollow dot marks an endpoint the interval leaves out, and an arrow marks an interval that continues without end. Every point of the top ray lies above a point of the bottom ray. The dashed line at 1 crosses the bottom ray and misses the top one.")
>
> Figure 5: The [truth set](#def-truth-set) of each [inequality](../chapters/divisibility.llms.md#def-inequality) in [Example 11](#exm-entailment-subset). A hollow dot marks an [endpoint](../chapters/subsets.llms.md#def-interval) the [interval](../chapters/subsets.llms.md#def-interval) leaves out, and an arrow marks an interval that continues without end. Every point of the top ray lies above a point of the bottom ray. The dashed line at $1$ crosses the bottom ray and misses the top one.

> **NOTE:**
>
> - Devlin [\[17\]](#ref-devlin1993joy) is an undergraduate introduction to axiomatic set theory. It covers the axioms of set theory, ordinals, and cardinals, which go well beyond the countable sets and functions in these notes.
> - Halmos [\[18\]](#ref-halmos1974naive) is a short, informal treatment of the same axioms, covering relations, functions, families of sets, and cardinal numbers.
> - Enderton [\[19\]](#ref-enderton2001logic) is a standard introduction to mathematical logic. Its first chapter collects the facts about sets, relations, and functions that the later chapters use.
> - Barker-Plummer et al. [\[20\]](#ref-barkerplummer2011language) teaches propositional and first-order logic, the language behind statements such as “for every set $A$ there exists…”.
>
> For optional practice proving facts about subsets, unions, intersections and complements, the [Set Theory Game](../chapters/set-proofs.llms.md#rem-set-theory-game) checks each proof in Lean.
>
> Courses at Western Washington University:
>
> - [CSCI 301, Formal Languages and Functional Programming](https://catalog.wwu.edu/preview_course_nopop.php?catoid=23&coid=165288) covers sets, trees, functions, and relations, then regular and context-free languages and their machines, with programming in a functional language.

# Definitions on this page

- [Definition 1 (Union)](#def-union)
- [Definition 2 (Union of a family of sets)](#def-indexed-union)
- [Definition 3 (Intersection)](#def-intersection)
- [Definition 4 (Intersection of a family of sets)](#def-indexed-intersection)
- [Definition 5 (Set difference)](#def-set-difference)
- [Definition 6 (Complement)](#def-complement)
- [Definition 7 (Universal set, universe)](#def-universal-set)
- [Definition 8 (Venn diagram)](#def-venn-diagram)
- [Definition 9 (Disjoint sets)](#def-disjoint-sets)
- [Definition 10 (Pairwise disjoint sets, mutually disjoint sets)](#def-pairwise-disjoint)
- [Definition 11 (Euler diagram)](#def-euler-diagram)
- [Definition 12 (Truth set)](#def-truth-set)

# References

\[1\]

Wikipedia contributors, “Union (set theory) — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Union_(set_theory)>

\[2\]

Wikipedia contributors, “Intersection (set theory) — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Intersection_(set_theory)>

\[3\]

T. Bazett, “Discrete math (full course: Sets, logic, proofs, probability, graph theory, etc).” YouTube playlist. Available: <https://www.youtube.com/playlist?list=PLHXZ9OQGMqxersk8fUxiUMSIx0DBqsKZS>

\[4\]

L. Sangha, “Discrete math (full course), math 51, santa clara university.” YouTube playlist, 2024. Available: <https://www.youtube.com/playlist?list=PLShth7hrtLHOsT1pv0cvxP00rq1m6vETw>

\[5\]

Wiktionary contributors, “Set difference — Wiktionary, the free dictionary.” 2026. Available: <https://en.wiktionary.org/wiki/set_difference>

\[6\]

Wikipedia contributors, “Complement (set theory) — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Complement_(set_theory)>

\[7\]

Wiktionary contributors, “Complement — Wiktionary, the free dictionary.” 2026. Available: <https://en.wiktionary.org/wiki/complement>

\[8\]

Wiktionary contributors, “Universal set — Wiktionary, the free dictionary.” 2026. Available: <https://en.wiktionary.org/wiki/universal_set>

\[9\]

Wiktionary contributors, “Universe — Wiktionary, the free dictionary.” 2026. Available: <https://en.wiktionary.org/wiki/universe>

\[10\]

Wikipedia contributors, “Venn diagram — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Venn_diagram>

\[11\]

Wiktionary contributors, “Venn diagram — Wiktionary, the free dictionary.” 2026. Available: <https://en.wiktionary.org/wiki/Venn_diagram>

\[12\]

Wikipedia contributors, “Disjoint sets — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Disjoint_sets>

\[13\]

Wikipedia contributors, “Euler diagram — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Euler_diagram>

\[14\]

Wiktionary contributors, “Euler diagram — Wiktionary, the free dictionary.” 2026. Available: <https://en.wiktionary.org/wiki/Euler_diagram>

\[15\]

Wikipedia contributors, “Solution set — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Truth_set>

\[16\]

Wikipedia contributors, “Logical consequence — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Logical_consequence>

\[17\]

K. Devlin, *The joy of sets: Fundamentals of contemporary set theory*, 2nd ed. in Undergraduate texts in mathematics. New York: Springer, 1993. doi: [10.1007/978-1-4612-0903-4](https://doi.org/10.1007/978-1-4612-0903-4).

\[18\]

P. R. Halmos, *Naive set theory*. in Undergraduate texts in mathematics. New York: Springer, 1974. doi: [10.1007/978-1-4757-1645-0](https://doi.org/10.1007/978-1-4757-1645-0).

\[19\]

H. B. Enderton, *A mathematical introduction to logic*, 2nd ed. San Diego, CA: Academic Press, 2001. doi: [10.1016/C2009-0-22107-6](https://doi.org/10.1016/C2009-0-22107-6).

\[20\]

D. Barker-Plummer, J. Barwise, and J. Etchemendy, *Language, proof and logic*, 2nd ed. Stanford, CA: CSLI Publications, 2011. Available: <https://www.amazon.com/dp/1575866323>

Back to top
