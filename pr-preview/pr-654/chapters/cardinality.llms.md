# Cardinality

Code

Finite and infinite sets

Published

Last modified: 2027-01-01 23:35:36 (PST)

> **NOTE:**
>
> Adapted from Kameron Decker Harris’s Fall 2026 lecture notes “Sets 0” to “Sets 3”, which are typed transcriptions of Scott Wehrwein’s Spring 2025 handwritten lecture notes. [Cardinality](#def-cardinality), and the pattern of the example of a [set](../chapters/sets.llms.md#def-set) whose [elements](../chapters/sets.llms.md#def-element) are sets, come from those notes. The exercises are new.

> **NOTE:**
>
> After this chapter, you can:
>
> - tell a [finite set](#def-finite-set) from an [infinite set](#def-infinite-set);
> - find the [cardinality](#def-cardinality) of a [finite set](#def-finite-set), including a [set](../chapters/sets.llms.md#def-set) whose [elements](../chapters/sets.llms.md#def-element) are sets.

# 1 Finite and infinite sets

> **NOTE:**
>
> **Exercise 1 (Letters in a word)** How many different letters does the word MISSISSIPPI use?

> **NOTE:**
>
> *Solution 1*. Four: M, I, S and P. The set of its letters is ${\mathopen{}\left\{\text{M}, \text{I}, \text{S}, \text{P}\right\}\mathclose{}}$, and listing a letter again, as the word does, does not add an element ([Example: Rosters of vowels and clock hours](../chapters/sets.llms.md#exm-roster-notation)).

> **NOTE:**
>
> **Definition 1 (Finite set)** A [set](../chapters/sets.llms.md#def-set) $A$ is **finite** [\[1\]](#ref-wikipedia_finite_set) if it is [empty](../chapters/sets.llms.md#def-empty-set), or if, for some [positive integer](../chapters/sets.llms.md#def-positive-integer) $n$, its [elements](../chapters/sets.llms.md#def-element) can be listed as $a_1, \ldots, a_n$, with each element listed exactly once:
>
> $$A = {\mathopen{}\left\{a_1, \ldots, a_n\right\}\mathclose{}}. \tag{1}$$

> **NOTE:**
>
> **Definition 2 (Cardinality)** The **cardinality** of a [finite set](#def-finite-set) $A$, written $\mathopen{}\left|A\right|\mathclose{}$, is its number of [elements](../chapters/sets.llms.md#def-element) [\[2\]](#ref-wikipedia_cardinality), [\[3\]](#ref-wiktionary_cardinality). The [empty set](../chapters/sets.llms.md#def-empty-set) has cardinality $\mathopen{}\left|\emptyset\right|\mathclose{} = 0$. If the elements of $A$ can be listed as $a_1, \ldots, a_n$, with each element listed exactly once, then $\mathopen{}\left|A\right|\mathclose{} = n$.

> **NOTE:**
>
> *Remark 1* (Two meanings of $\mathopen{}\left|\cdot\right|\mathclose{}$). Applied to a set, the bars $\mathopen{}\left|A\right|\mathclose{}$ mean the cardinality of $A$. Applied to a number, $\mathopen{}\left|x\right|\mathclose{}$ means its [absolute value](https://morrison-lab.github.io/mds/algebra-basics.html#def-absolute-value), or its [modulus](https://morrison-lab.github.io/mds/algebra-complex.html#def-complex-modulus) when $x$ is complex. For example, $\mathopen{}\left|{\mathopen{}\left\{-3\right\}\mathclose{}}\right|\mathclose{} = 1$, but $\mathopen{}\left|-3\right|\mathclose{} = 3$.

> **NOTE:**
>
> **Definition 3 (Infinite set)** A set that is not finite ([Definition 1](#def-finite-set)) is **infinite** [\[4\]](#ref-wikipedia_infinite_set).

> **NOTE:**
>
> **Example 1 (Finite and infinite sets)**  
>
> - ${\mathopen{}\left\{2, 4, 6\right\}\mathclose{}}$ is [finite](#def-finite-set), with $\mathopen{}\left|{\mathopen{}\left\{2, 4, 6\right\}\mathclose{}}\right|\mathclose{} = 3$.
> - ${\mathopen{}\left\{1, 1, 2\right\}\mathclose{}} = {\mathopen{}\left\{1, 2\right\}\mathclose{}}$, so $\mathopen{}\left|{\mathopen{}\left\{1, 1, 2\right\}\mathclose{}}\right|\mathclose{} = 2$: a repeated listing does not count twice.
> - $\emptyset$ is finite, with $\mathopen{}\left|\emptyset\right|\mathclose{} = 0$.
> - The [non-negative integers](../chapters/sets.llms.md#def-nonnegative-integers) ${\mathbb{Z}_{\geq 0}}= {\mathopen{}\left\{0, 1, 2, \ldots\right\}\mathclose{}}$ are [infinite](#def-infinite-set): for any non-negative integers $a_1, \ldots, a_n$, the non-negative integer $a_1 + \cdots + a_n + 1$ is larger than each of them, so it is missing from ${\mathopen{}\left\{a_1, \ldots, a_n\right\}\mathclose{}}$.

# 2 Sets of sets

> **NOTE:**
>
> *Remark 2* (Sets can be elements of sets). The [elements](../chapters/sets.llms.md#def-element) of a [set](../chapters/sets.llms.md#def-set) can themselves be sets. For example, $S = {\mathopen{}\left\{{\mathopen{}\left\{1, 2\right\}\mathclose{}}, 3, {\mathopen{}\left\{3\right\}\mathclose{}}\right\}\mathclose{}}$ has three elements: the set ${\mathopen{}\left\{1, 2\right\}\mathclose{}}$, the number $3$, and the set ${\mathopen{}\left\{3\right\}\mathclose{}}$. So ${\mathopen{}\left\{1, 2\right\}\mathclose{}} \in S$, but $1 \notin S$, because $1$ is an element of an element of $S$, not an element of $S$. And $3 \ne {\mathopen{}\left\{3\right\}\mathclose{}}$: one is a number, and the other is a set with one element. So $\mathopen{}\left|S\right|\mathclose{} = 3$ ([Definition 2](#def-cardinality)). [Figure 1](#fig-sets-of-sets) shows the three elements side by side.

[![A rectangle labeled S holds its three elements side by side. On the left is an ellipse around the numbers 1 and 2. In the middle is the number 3, with no outline of its own. On the right is a circle around another number 3.](cardinality_files/figure-html/sets-of-sets-plot-1.png)](cardinality_files/figure-html/sets-of-sets-plot-1.png "Figure 1: The set S = {\mathopen{}\left\{{\mathopen{}\left\{1, 2\right\}\mathclose{}}, 3, {\mathopen{}\left\{3\right\}\mathclose{}}\right\}\mathclose{}}, with an outline around each set. The rectangle is S, and each curve is a set inside it. Directly inside the rectangle are the three elements of S: the set {\mathopen{}\left\{1, 2\right\}\mathclose{}}, the number 3, and the set {\mathopen{}\left\{3\right\}\mathclose{}}.")

Figure 1: The [set](../chapters/sets.llms.md#def-set) $S = {\mathopen{}\left\{{\mathopen{}\left\{1, 2\right\}\mathclose{}}, 3, {\mathopen{}\left\{3\right\}\mathclose{}}\right\}\mathclose{}}$, with an outline around each set. The rectangle is $S$, and each curve is a set inside it. Directly inside the rectangle are the three [elements](../chapters/sets.llms.md#def-element) of $S$: the set ${\mathopen{}\left\{1, 2\right\}\mathclose{}}$, the number $3$, and the set ${\mathopen{}\left\{3\right\}\mathclose{}}$.

> **NOTE:**
>
> **Exercise 2 (Counting the items in a folder)** A folder holds one file, `notes`, and two subfolders. If each folder is the [set](../chapters/sets.llms.md#def-set) of the items directly inside it, then the outer folder is $$F = {\mathopen{}\left\{\texttt{notes}, {\mathopen{}\left\{\texttt{lab1}, \texttt{lab2}\right\}\mathclose{}}, {\mathopen{}\left\{\texttt{lab1}, \texttt{lab2}, \texttt{lab3}\right\}\mathclose{}}\right\}\mathclose{}}. \tag{2}$$
>
> What is $\mathopen{}\left|F\right|\mathclose{}$?

> **NOTE:**
>
> *Solution 2*. $\mathopen{}\left|F\right|\mathclose{} = 3$. The [elements](../chapters/sets.llms.md#def-element) of $F$ are `notes` and the two subfolders, and each subfolder counts once, however many files it holds. The file `lab1` is not an element of $F$: it is an element of an element of $F$ ([Remark 2](#rem-sets-of-sets)).

> **NOTE:**
>
> **Exercise 3 (Counting elements)**  
>
> Let $S = {\mathopen{}\left\{3, 5, 3, {\mathopen{}\left\{3, 5\right\}\mathclose{}}\right\}\mathclose{}}$.
>
> What is the [cardinality](#def-cardinality) ${\mathopen{}\left|S\right|\mathclose{}}$?
>
> 1.  $2$
> 2.  $3$
> 3.  $4$
> 4.  $5$

> **NOTE:**
>
> *Solution 3*. (b). The [elements](../chapters/sets.llms.md#def-element) of $S$ are $3$, $5$, and ${\mathopen{}\left\{3, 5\right\}\mathclose{}}$.
>
> - Choice (a) opens the inner [set](../chapters/sets.llms.md#def-set) and counts only $3$ and $5$.
> - Choice (c) counts the repeated $3$ twice.
> - Choice (d) counts every number that is written.

# Definitions on this page

- [Definition 1 (Finite set)](#def-finite-set)
- [Definition 2 (Cardinality)](#def-cardinality)
- [Definition 3 (Infinite set)](#def-infinite-set)

# References

\[1\]

Wikipedia contributors, “Finite set — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Finite_set>

\[2\]

Wikipedia contributors, “Cardinality — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Cardinality>

\[3\]

Wiktionary contributors, “Cardinality — Wiktionary, the free dictionary.” 2026. Available: <https://en.wiktionary.org/wiki/cardinality>

\[4\]

Wikipedia contributors, “Infinite set — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Infinite_set>

Back to top
