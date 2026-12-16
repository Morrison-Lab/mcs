# Set Operations

Code

Union, intersection, difference and complement

Published

Last modified: 2026-12-16 14:20:41 (PST)

> **NOTE:**
>
> Adapted from Kameron Decker Harris’s Fall 2026 lecture notes “Sets 0” to “Sets 3”, which are typed transcriptions of Scott Wehrwein’s Spring 2025 handwritten lecture notes. These come from those notes:
>
> - union, intersection, difference, complement and the universal set (with its example of the even integers), with their other notations;
> - Venn diagrams.
>
> The exercises are new.

# 1 Union, intersection, and difference

> **NOTE:**
>
> **Exercise 1 (Keywords in two languages)** A code editor [highlights](https://en.wikipedia.org/wiki/Syntax_highlighting) the [keywords](https://en.wikipedia.org/wiki/Reserved_word) of [Python](https://en.wikipedia.org/wiki/Python_(programming_language)) and of [C](https://en.wikipedia.org/wiki/C_(programming_language)). These are the keywords each language uses for branches and loops:
>
> - [Python](https://docs.python.org/3/reference/lexical_analysis.html#keywords): [`if`](https://docs.racket-lang.org/reference/if.html#%28form._%28%28quote._~23~25kernel%29._if%29%29 "if in the Racket documentation"), `elif`, [`else`](https://docs.racket-lang.org/reference/if.html#%28form._%28%28lib._racket%2Fprivate%2Fletstx-scheme..rkt%29._else%29%29 "else in the Racket documentation"), [`for`](https://docs.racket-lang.org/reference/for.html#%28form._%28%28lib._racket%2Fprivate%2Fbase..rkt%29._for%29%29 "for in the Racket documentation"), `while`, `break`, `continue`, `return`;
> - [C](https://www.open-std.org/jtc1/sc22/wg14/www/docs/n1570.pdf) (section 6.4.1 of the C11 standard draft): [`if`](https://docs.racket-lang.org/reference/if.html#%28form._%28%28quote._~23~25kernel%29._if%29%29 "if in the Racket documentation"), [`else`](https://docs.racket-lang.org/reference/if.html#%28form._%28%28lib._racket%2Fprivate%2Fletstx-scheme..rkt%29._else%29%29 "else in the Racket documentation"), `switch`, [`case`](https://docs.racket-lang.org/reference/case.html#%28form._%28%28lib._racket%2Fprivate%2Fmore-scheme..rkt%29._case%29%29 "case in the Racket documentation"), `default`, [`for`](https://docs.racket-lang.org/reference/for.html#%28form._%28%28lib._racket%2Fprivate%2Fbase..rkt%29._for%29%29 "for in the Racket documentation"), `while`, [`do`](https://docs.racket-lang.org/reference/for.html#%28form._%28%28lib._racket%2Fprivate%2Fmore-scheme..rkt%29._do%29%29 "do in the Racket documentation"), `break`, `continue`, `return`, `goto`.
>
> Which of these words are keywords in both languages?

> **NOTE:**
>
> *Solution 1*. Seven words are keywords in both languages: [`if`](https://docs.racket-lang.org/reference/if.html#%28form._%28%28quote._~23~25kernel%29._if%29%29 "if in the Racket documentation"), [`else`](https://docs.racket-lang.org/reference/if.html#%28form._%28%28lib._racket%2Fprivate%2Fletstx-scheme..rkt%29._else%29%29 "else in the Racket documentation"), [`for`](https://docs.racket-lang.org/reference/for.html#%28form._%28%28lib._racket%2Fprivate%2Fbase..rkt%29._for%29%29 "for in the Racket documentation"), `while`, `break`, `continue` and `return`.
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
> **Definition 1 (Union)** The **[union](https://en.wiktionary.org/wiki/union)** ([Wikipedia contributors 2026d](#ref-wikipedia_union_set_theory)) of sets $A$ and $B$, written $A \cup B$, is the set of elements that are in $A$, in $B$, or in both:
>
> $$A \cup B \stackrel{\text{def}}{=}{\mathopen{}\left\{x : x \in A \text{ or } x \in B\right\}\mathclose{}}$$

> **NOTE:**
>
> **Definition 2 (Union of a family of sets)** Let $I$ be a set of indices, such as $\mathopen{}\left\{1, \ldots, n\right\}\mathclose{}$ or $\mathopen{}\left\{1, 2, 3, \ldots\right\}\mathclose{}$, and let $A_i$ be a set for each $i \in I$. The **union** of the sets $A_i$, written $\bigcup_{i \in I} A_i$, is the set of elements that are in at least one $A_i$. For $I = \mathopen{}\left\{1, \ldots, n\right\}\mathclose{}$, it is also written $\bigcup_{i=1}^{n} A_i$ or $A_1 \cup \cdots \cup A_n$, and for $I = \mathopen{}\left\{1, 2, 3, \ldots\right\}\mathclose{}$, it is written $\bigcup_{i=1}^{\infty} A_i$.

> **NOTE:**
>
> **Definition 3 (Intersection)** The **[intersection](https://en.wiktionary.org/wiki/intersection)** ([Wikipedia contributors 2026c](#ref-wikipedia_intersection_set_theory)) of sets $A$ and $B$, written $A \cap B$, is the set of elements that are in both $A$ and $B$:
>
> $$A \cap B \stackrel{\text{def}}{=}{\mathopen{}\left\{x : x \in A \text{ and } x \in B\right\}\mathclose{}}$$

> **NOTE:**
>
> Trefor Bazett defines the union of two sets in [The union of two sets](https://www.youtube.com/watch?v=EF3m9bSbtdI) (5 min) ([n.d.](#ref-bazettdiscrete)).
>
> Trefor Bazett defines set intersection in [a video on intersecting two sets](https://www.youtube.com/watch?v=zEvQTK17xzY) (6 min) ([n.d.](#ref-bazettdiscrete)).
>
> Luvreet Sangha draws unions and intersections as Venn diagrams in [2.2.1 Venn Diagrams, Intersection, and Union](https://www.youtube.com/watch?v=dRQYhJhyAMo) (5 min) ([2024](#ref-sangha2024discrete)).

> **NOTE:**
>
> **Definition 4 (Intersection of a family of sets)** Let $I$ be a nonempty set of indices, such as $\mathopen{}\left\{1, \ldots, n\right\}\mathclose{}$ or $\mathopen{}\left\{1, 2, 3, \ldots\right\}\mathclose{}$, and let $A_i$ be a set for each $i \in I$. The **intersection** of the sets $A_i$, written $\bigcap_{i \in I} A_i$, is the set of elements that are in every $A_i$. For $I = \mathopen{}\left\{1, \ldots, n\right\}\mathclose{}$, it is also written $\bigcap_{i=1}^{n} A_i$ or $A_1 \cap \cdots \cap A_n$, and for $I = \mathopen{}\left\{1, 2, 3, \ldots\right\}\mathclose{}$, it is written $\bigcap_{i=1}^{\infty} A_i$.

> **NOTE:**
>
> **Definition 5 (Set difference)** The **[set difference](https://en.wiktionary.org/wiki/set_difference)** ([Wikipedia contributors 2026a](#ref-wikipedia_complement_set_theory)) of sets $A$ and $B$, written $A \setminus B$, is the set of elements of $A$ that are not in $B$:
>
> $$A \setminus B \stackrel{\text{def}}{=}{\mathopen{}\left\{x \in A : x \notin B\right\}\mathclose{}}$$

> **NOTE:**
>
> *Remark 1* (Other notation for the set difference). Some sources write $A - B$ for $A \setminus B$ ([Wikipedia contributors 2026a](#ref-wikipedia_complement_set_theory)).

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
> - $\bigcup_{i=0}^{\infty} {\mathopen{}\left\{i\right\}\mathclose{}} = \mathbb{N}$: each natural number $n$ is in the set ${\mathopen{}\left\{n\right\}\mathclose{}}$, and each set ${\mathopen{}\left\{i\right\}\mathclose{}}$ contains only the natural number $i$.
>
> - $\bigcap_{i=1}^{\infty} [0, 1/i] = {\mathopen{}\left\{0\right\}\mathclose{}}$: $0$ is in every interval $[0, 1/i]$; a number $x > 0$ is not in $[0, 1/i]$ once $i > 1/x$; and a number $x < 0$ is in none of them.

# 2 Complements and disjoint sets

> **NOTE:**
>
> **Definition 6 (Complement)** Let $A$ be a [subset](../chapters/subsets.llms.md#def-subset) of a set $S$. The **[complement](https://en.wiktionary.org/wiki/complement)** ([Wikipedia contributors 2026a](#ref-wikipedia_complement_set_theory)) of $A$ in $S$ is the set difference ([Definition 5](#def-set-difference)) $S \setminus A$: the elements of $S$ that are not in $A$. When the set $S$ is clear from context, the complement of $A$ is written $A^c$:
>
> $$A^c \stackrel{\text{def}}{=}S \setminus A = {\mathopen{}\left\{x \in S : x \notin A\right\}\mathclose{}}$$

> **NOTE:**
>
> Trefor Bazett defines the universe and the complement of a set in [Universes and Complements in Set Theory](https://www.youtube.com/watch?v=G4NLidjwbEA) (3 min) ([n.d.](#ref-bazettdiscrete)).
>
> Luvreet Sangha defines the complement and the set difference in [2.2.2 Complement and Set Difference](https://www.youtube.com/watch?v=n8Wv434Hb9I) (6 min) ([2024](#ref-sangha2024discrete)).

> **NOTE:**
>
> *Remark 2* (The universal set, and other notation for the complement). The set $S$ in [Definition 6](#def-complement) is sometimes called the *universal set*. Which universal set to use depends on the context: for a set of even integers it might be $\mathbb{Z}$, and for a set of letters it might be the 26 letters of the alphabet. Some sources write $\overline{A}$ for $A^c$ ([Wikipedia contributors 2026a](#ref-wikipedia_complement_set_theory)).

> **NOTE:**
>
> **Example 3 (Complements of sets of die rolls)** Let $S = {\mathopen{}\left\{1, 2, 3, 4, 5, 6\right\}\mathclose{}}$ be the possible rolls of a die.
>
> - The complement of the even rolls $A = {\mathopen{}\left\{2, 4, 6\right\}\mathclose{}}$ is $A^c = {\mathopen{}\left\{1, 3, 5\right\}\mathclose{}}$, the odd rolls.
> - The complement of $S$ itself is $S^c = \emptyset$, and the complement of $\emptyset$ is $\emptyset^c = S$.
>
> The complement depends on $S$: in $S = {\mathopen{}\left\{1, 2, 3, 4, 5, 6\right\}\mathclose{}}$, the complement of ${\mathopen{}\left\{2, 4, 6\right\}\mathclose{}}$ is ${\mathopen{}\left\{1, 3, 5\right\}\mathclose{}}$, but in $S = {\mathopen{}\left\{2, 4, 6, 8\right\}\mathclose{}}$, it is ${\mathopen{}\left\{8\right\}\mathclose{}}$.

> **NOTE:**
>
> **Definition 7 (Venn diagram)**  
>
> A **[Venn diagram](https://en.wiktionary.org/wiki/Venn_diagram)** draws sets as overlapping circles inside a rectangle ([Wikipedia contributors 2026e](#ref-wikipedia_venn_diagram)), which stands for the set $S$ that the sets are subsets of, as in [Definition 6](#def-complement). Each region of the picture stands for the elements that are in some of the sets and not in the others.

> **NOTE:**
>
> **Example 4 (Letters of two words)** Let $L$ be the set of letters in the word LOGIC, and $M$ the set of letters in the word MAGIC, inside the set $S$ of the 26 letters of the alphabet. [Figure 1](#fig-venn-letters) draws them.
>
> [![A Venn diagram: inside a rectangle labelled S, circle L holds L and O, circle M holds M and A, and their shaded overlap holds G, I and C.](../images/venn-letters.png)](../images/venn-letters.png "Figure 1: The letters of LOGIC (L) and of MAGIC (M), with L \cap M shaded.")
>
> Figure 1: The letters of LOGIC ($L$) and of MAGIC ($M$), with $L \cap M$ shaded.
>
> - The shaded region, inside both circles, is $L \cap M = {\mathopen{}\left\{\text{G}, \text{I}, \text{C}\right\}\mathclose{}}$.
> - The part of circle $L$ outside circle $M$ is $L \setminus M = {\mathopen{}\left\{\text{L}, \text{O}\right\}\mathclose{}}$.
> - Everything inside either circle is $L \cup M = {\mathopen{}\left\{\text{L}, \text{O}, \text{G}, \text{I}, \text{C}, \text{M}, \text{A}\right\}\mathclose{}}$.
> - Everything in the rectangle outside circle $L$ is $L^c$, the 21 letters not in LOGIC.

> **NOTE:**
>
> **Definition 8 (Disjoint sets)** Two [sets](../chapters/sets.llms.md#def-set) $A$ and $B$ are **disjoint** if their [intersection](#def-intersection) is the [empty set](../chapters/sets.llms.md#def-empty-set):
>
> $$A \cap B = \emptyset$$

> **NOTE:**
>
> **Example 5 (Two disjoint sets of die rolls)** For the die rolls $D = {\mathopen{}\left\{1, 2, 3, 4, 5, 6\right\}\mathclose{}}$ ([sets of die rolls](../chapters/sets.llms.md#exm-set)), the sets ${\mathopen{}\left\{1, 2\right\}\mathclose{}}$ and ${\mathopen{}\left\{5, 6\right\}\mathclose{}}$ are disjoint: no roll is in both. The sets ${\mathopen{}\left\{2, 4, 6\right\}\mathclose{}}$ and ${\mathopen{}\left\{1, 2\right\}\mathclose{}}$ are not, because $2$ is in both.

> **NOTE:**
>
> **Definition 9 (Pairwise disjoint sets, mutually disjoint sets)** Some [sets](../chapters/sets.llms.md#def-set) $A_1, A_2, \ldots$ (a list that may end or go on without end) are **pairwise disjoint** ([Wikipedia contributors 2026b](#ref-wikipedia_disjoint_sets)) (also called **mutually disjoint**) when every two of them are [disjoint](#def-disjoint-sets):
>
> $$A_i \cap A_j = \emptyset \quad \text{for all } i \neq j$$

> **NOTE:**
>
> **Example 6 (Low, middle and high die rolls)** For the die rolls $D = {\mathopen{}\left\{1, 2, 3, 4, 5, 6\right\}\mathclose{}}$ ([sets of die rolls](../chapters/sets.llms.md#exm-set)), the sets ${\mathopen{}\left\{1, 2\right\}\mathclose{}}$, ${\mathopen{}\left\{3, 4\right\}\mathclose{}}$ and ${\mathopen{}\left\{5, 6\right\}\mathclose{}}$ are [pairwise disjoint](#def-pairwise-disjoint): no roll is in more than one of them. The sets ${\mathopen{}\left\{1, 2\right\}\mathclose{}}$, ${\mathopen{}\left\{3, 4\right\}\mathclose{}}$ and ${\mathopen{}\left\{2, 5\right\}\mathclose{}}$ are not, because $2$ is in both the first and the third.

> **NOTE:**
>
> - Devlin ([1993](#ref-devlin1993joy)) is an undergraduate introduction to axiomatic set theory. It covers the axioms of set theory, ordinals, and cardinals, which go well beyond the countable sets and functions in these notes.
> - Halmos ([1974](#ref-halmos1974naive)) is a short, informal treatment of the same axioms, covering relations, functions, families of sets, and cardinal numbers.
> - Enderton ([2001](#ref-enderton2001logic)) is a standard introduction to mathematical logic. Its first chapter collects the facts about sets, relations, and functions that the later chapters use.
> - Barker-Plummer et al. ([2011](#ref-barkerplummer2011language)) teaches propositional and first-order logic, the language behind statements such as “for every set $A$ there exists…”.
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
- [Definition 7 (Venn diagram)](#def-venn-diagram)
- [Definition 8 (Disjoint sets)](#def-disjoint-sets)
- [Definition 9 (Pairwise disjoint sets, mutually disjoint sets)](#def-pairwise-disjoint)

# References

Barker-Plummer, Dave, Jon Barwise, and John Etchemendy. 2011. *Language, Proof and Logic*. 2nd ed. CSLI Publications. <https://www.amazon.com/dp/1575866323>.

Bazett, Trefor. n.d. *Discrete Math (Full Course: Sets, Logic, Proofs, Probability, Graph Theory, Etc)*. YouTube playlist. <https://www.youtube.com/playlist?list=PLHXZ9OQGMqxersk8fUxiUMSIx0DBqsKZS>.

Devlin, Keith. 1993. *The Joy of Sets: Fundamentals of Contemporary Set Theory*. 2nd ed. Undergraduate Texts in Mathematics. Springer. <https://doi.org/10.1007/978-1-4612-0903-4>.

Enderton, Herbert B. 2001. *A Mathematical Introduction to Logic*. 2nd ed. Academic Press. <https://doi.org/10.1016/C2009-0-22107-6>.

Halmos, Paul R. 1974. *Naive Set Theory*. Undergraduate Texts in Mathematics. Springer. <https://doi.org/10.1007/978-1-4757-1645-0>.

Sangha, Luvreet. 2024. *Discrete Math (Full Course), Math 51, Santa Clara University*. YouTube playlist. <https://www.youtube.com/playlist?list=PLShth7hrtLHOsT1pv0cvxP00rq1m6vETw>.

Wikipedia contributors. 2026a. *Complement (Set Theory) — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Complement_(set_theory)>.

Wikipedia contributors. 2026b. *Disjoint Sets — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Disjoint_sets>.

Wikipedia contributors. 2026c. *Intersection (Set Theory) — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Intersection_(set_theory)>.

Wikipedia contributors. 2026d. *Union (Set Theory) — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Union_(set_theory)>.

Wikipedia contributors. 2026e. *Venn Diagram — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Venn_diagram>.

Back to top
