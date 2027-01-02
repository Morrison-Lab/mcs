# Cardinality

Code

Finite, countable and uncountable sets

Published

Last modified: 2027-01-01 21:54:38 (PST)

> **NOTE:**
>
> Adapted from Kameron Decker Harris’s Fall 2026 lecture notes “Sets 0” to “Sets 3”, which are typed transcriptions of Scott Wehrwein’s Spring 2025 handwritten lecture notes. These come from those notes:
>
> - cardinality, and the pattern of the example of a set whose elements are sets;
> - [countably infinite sets](#def-countably-infinite), and the diagonal argument that the [real numbers](../chapters/sets.llms.md#def-real-numbers) are not [countable](#def-countable-set).
>
> The exercises are new.

> **NOTE:**
>
> After this chapter, you can:
>
> - find the [cardinality](#def-cardinality) of a [finite set](#def-finite-set), including a set whose elements are sets;
> - tell a [countably infinite set](#def-countably-infinite) from one that is not, such as the [real numbers](../chapters/sets.llms.md#def-real-numbers).

# 1 Finite and infinite sets

> **NOTE:**
>
> **Exercise 1 (Letters in a word)** How many different letters does the word MISSISSIPPI use?

> **NOTE:**
>
> *Solution 1*. Four: M, I, S and P. The set of its letters is ${\mathopen{}\left\{\text{M}, \text{I}, \text{S}, \text{P}\right\}\mathclose{}}$, and listing a letter again, as the word does, does not add an element ([Example: Rosters of vowels and clock hours](../chapters/sets.llms.md#exm-roster-notation)).

> **NOTE:**
>
> **Definition 1 (Finite set)** A set $A$ is **finite** [\[1\]](#ref-wikipedia_finite_set) if it is empty, or if, for some [positive integer](../chapters/sets.llms.md#def-positive-integer) $n$, its elements can be listed as a finite sequence ([Definition: Finite sequence](../chapters/functions.llms.md#def-finite-sequence)) $a_1, \ldots, a_n$ in which each element of $A$ appears exactly once.

> **NOTE:**
>
> **Definition 2 (Cardinality)** The **cardinality** of a [finite set](#def-finite-set) $A$, written $\mathopen{}\left|A\right|\mathclose{}$, is its number of [elements](../chapters/sets.llms.md#def-element): the number of entries in a [finite sequence](../chapters/functions.llms.md#def-finite-sequence) in which each element of $A$ appears exactly once [\[2\]](#ref-wikipedia_cardinality), [\[3\]](#ref-wiktionary_cardinality). The [empty set](../chapters/sets.llms.md#def-empty-set) has cardinality $\mathopen{}\left|\emptyset\right|\mathclose{} = 0$.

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
> - ${\mathopen{}\left\{2, 4, 6\right\}\mathclose{}}$ is finite, with $\mathopen{}\left|{\mathopen{}\left\{2, 4, 6\right\}\mathclose{}}\right|\mathclose{} = 3$.
> - ${\mathopen{}\left\{1, 1, 2\right\}\mathclose{}} = {\mathopen{}\left\{1, 2\right\}\mathclose{}}$, so $\mathopen{}\left|{\mathopen{}\left\{1, 1, 2\right\}\mathclose{}}\right|\mathclose{} = 2$: a repeated listing does not count twice.
> - $\emptyset$ is finite, with $\mathopen{}\left|\emptyset\right|\mathclose{} = 0$.
> - The [non-negative integers](../chapters/sets.llms.md#def-nonnegative-integers) ${\mathbb{Z}_{\geq 0}}= {\mathopen{}\left\{0, 1, 2, \ldots\right\}\mathclose{}}$ are infinite: for any $n$, a [list](../chapters/recursion.llms.md#def-list) $a_1, \ldots, a_n$ of non-negative integers misses the non-negative integer $a_1 + \cdots + a_n + 1$, which is larger than every number in the list.

> **NOTE:**
>
> *Remark 2* (Sets can be elements of sets). The elements of a set can themselves be sets. For example, $S = {\mathopen{}\left\{{\mathopen{}\left\{1, 2\right\}\mathclose{}}, 3, {\mathopen{}\left\{3\right\}\mathclose{}}\right\}\mathclose{}}$ has three elements: the set ${\mathopen{}\left\{1, 2\right\}\mathclose{}}$, the number $3$, and the set ${\mathopen{}\left\{3\right\}\mathclose{}}$. So ${\mathopen{}\left\{1, 2\right\}\mathclose{}} \in S$, but $1 \notin S$, because $1$ is an element of an element of $S$, not an element of $S$. And $3 \ne {\mathopen{}\left\{3\right\}\mathclose{}}$: one is a number, and the other is a set with one element. So $\mathopen{}\left|S\right|\mathclose{} = 3$ ([Definition 2](#def-cardinality)).

> **NOTE:**
>
> **Exercise 2 (Counting the items in a folder)** A folder holds one file, `notes`, and two subfolders. If each folder is the [set](../chapters/sets.llms.md#def-set) of the items directly inside it, then the outer folder is $$F = {\mathopen{}\left\{\texttt{notes}, {\mathopen{}\left\{\texttt{lab1}, \texttt{lab2}\right\}\mathclose{}}, {\mathopen{}\left\{\texttt{lab1}, \texttt{lab2}, \texttt{lab3}\right\}\mathclose{}}\right\}\mathclose{}}. \tag{1}$$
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

# 2 Countable sets

> **NOTE:**
>
> **Definition 4 (Countable set)** A set is **countable** [\[5\]](#ref-wikipedia_countable_set) if it is finite ([Definition 1](#def-finite-set)), or if its elements can be listed as a sequence ([Definition: Sequence](../chapters/functions.llms.md#def-sequence)) $a_1, a_2, a_3, \ldots$ in which every element appears.

> **NOTE:**
>
> Luvreet Sangha uses Hilbert’s hotel to compare sizes of infinite sets in [2.5.1 Hilbert’s Infinite Hotel and Sizes of Infinite Sets](https://www.youtube.com/watch?v=FOgQa-xcMYc) (9 min) [\[6\]](#ref-sangha2024discrete).
>
> Luvreet Sangha defines countable and uncountable sets in [2.5.3 Countable and Uncountable Sets](https://www.youtube.com/watch?v=HG7Um61DHXI) (8 min) [\[6\]](#ref-sangha2024discrete).
>
> Luvreet Sangha proves that the rational numbers are countable in [2.5.4 Prove Rationals are Countable](https://www.youtube.com/watch?v=LJtIpewHhos) (6 min) [\[6\]](#ref-sangha2024discrete).

> **NOTE:**
>
> **Definition 5 (Countably infinite set)** A set is **countably infinite** if it is [countable](#def-countable-set) and not finite.

> **NOTE:**
>
> **Example 2 (Countable and uncountable sets)**  
>
> - ${\mathopen{}\left\{1, 2, 3, 4, 5, 6\right\}\mathclose{}}$ is countable, because it is finite.
> - The [non-negative integers](../chapters/sets.llms.md#def-nonnegative-integers) ${\mathopen{}\left\{0, 1, 2, \ldots\right\}\mathclose{}}$ are countably infinite: the sequence $0, 1, 2, \ldots$ lists them.
> - The [integers](../chapters/sets.llms.md#def-integers) are countably infinite too: the sequence $0, 1, -1, 2, -2, 3, -3, \ldots$ lists every one of them.

> **NOTE:**
>
> **Exercise 4 (Listing every odd integer)** Consider the [sequence](../chapters/functions.llms.md#def-sequence) $1, 3, 5, 7, \ldots$ of positive [odd integers](../chapters/sets.llms.md#def-odd). It never reaches $-1$, so some odd integer is missing from it.
>
> Find a sequence of odd integers in which every odd integer appears.

> **NOTE:**
>
> *Solution 4*. $1, -1, 3, -3, 5, -5, \ldots$ is one such [sequence](../chapters/functions.llms.md#def-sequence). It alternates between a positive [odd integer](../chapters/sets.llms.md#def-odd) and its negative, so each odd integer has a place in it: $7$ is the seventh term, and $-7$ is the eighth.
>
> So the [set](../chapters/sets.llms.md#def-set) of odd integers is [countable](#def-countable-set). It is not [finite](#def-finite-set), so it is [countably infinite](#def-countably-infinite). A sequence that starts with all the positive odd integers does not work, because it never gets to a negative one.

> **NOTE:**
>
> *Remark 3* (Numbers with only one decimal expansion). These notes use one more fact about the real numbers without proving it. A real number has two decimal expansions only if one of them ends in repeating $9$s and the other in repeating $0$s, as $0.999\ldots$ and $1.000\ldots$ do ([Remark: A working definition](../chapters/sets.llms.md#rem-real-numbers-working-definition)). So a number whose decimal places are all $4$s and $5$s, such as $0.545454\ldots$, has only one decimal expansion.

# 3 Uncountable sets

> **NOTE:**
>
> **Exercise 5 (A real number missing from a list)** Someone claims that the [sequence](../chapters/functions.llms.md#def-sequence) $r_1, r_2, r_3, \ldots$ contains every [real number](../chapters/sets.llms.md#def-real-numbers). It starts
>
> $$\begin{aligned}
> r_1 &= 0.250\ldots \\
> r_2 &= 1.753\ldots \\
> r_3 &= 0.334\ldots
> \end{aligned}
> \tag{2}$$
>
> Find a rule that builds, from any such sequence, a real number that is not in it.

> **NOTE:**
>
> *Solution 5*. Write each $r_n$ as a decimal expansion, choosing one if it has two. Build a number between $0$ and $1$ whose $n$th decimal place is
>
> - $5$, if that of $r_n$ is not $5$;
> - $4$, if that of $r_n$ is $5$.
>
> For the [sequence](../chapters/functions.llms.md#def-sequence) in [Equation 2](#eq-missing-real), the new number starts $0.545$. This [real number](../chapters/sets.llms.md#def-real-numbers) has only one decimal expansion ([Remark 3](#rem-unique-expansion)), which differs from the expansion of each $r_n$ in the $n$th decimal place. So the new number is not in the sequence.

> **NOTE:**
>
> **Theorem 1 (The real numbers are not countable)** The set of real numbers $\mathbb{R}$ ([Definition: Real numbers](../chapters/sets.llms.md#def-real-numbers)) is not countable ([Definition 4](#def-countable-set)) [\[7\]](#ref-wikipedia_cantors_diagonal_argument).

> **NOTE:**
>
> *Proof*. Suppose, for contradiction ([Definition: Proof by contradiction](../chapters/contrapositive-contradiction.llms.md#def-proof-by-contradiction)), that $\mathbb{R}$ is countable. If $\mathbb{R}$ were [finite](#def-finite-set), a [list](../chapters/recursion.llms.md#def-list) of its [elements](../chapters/sets.llms.md#def-element) would include every [non-negative integer](../chapters/sets.llms.md#def-nonnegative-integers), but no finite list does ([Example 1](#exm-finite-set)). So the elements of $\mathbb{R}$ can be listed as a sequence $r_1, r_2, r_3, \ldots$ in which every real number appears. Write each $r_n$ as a decimal expansion, choosing one if $r_n$ has two.

> **NOTE:**
>
> *Proof* (continued). Let $d$ be the number between $0$ and $1$ whose $n$th decimal place is
>
> - $5$, if the $n$th decimal place of $r_n$ is not $5$;
> - $4$, if the $n$th decimal place of $r_n$ is $5$.
>
> Then $d$ is a real number, so $d = r_m$ for some $m$. The decimal places of $d$ are all $4$s and $5$s, so $d$ has only one decimal expansion ([Remark 3](#rem-unique-expansion)), and the expansion chosen for $r_m$ must be that one. But the two expansions differ in the $m$th decimal place, by the choice of $d$. That is a contradiction, so $\mathbb{R}$ is not countable.

> **NOTE:**
>
> Luvreet Sangha proves that the real numbers are uncountable by diagonalization in [2.5.5 Prove Reals are Uncountable with Cantor Diagonalization Argument](https://www.youtube.com/watch?v=XA3s-p7OkhA) (8 min) [\[6\]](#ref-sangha2024discrete).

> **NOTE:**
>
> **Example 3 (The diagonal digits of a list)** To see the proof of [Theorem 1](#thm-reals-uncountable) at work, suppose a list of [real numbers](../chapters/sets.llms.md#def-real-numbers) starts
>
> $$\begin{aligned}
> r_1 &= 0.\mathbf{7}071\ldots \\
> r_2 &= 3.1\mathbf{4}15\ldots \\
> r_3 &= -2.71\mathbf{8}2\ldots \\
> r_4 &= 0.555\mathbf{5}\ldots
> \end{aligned}
> \tag{3}$$
>
> The bold digits run down a diagonal: the $n$th one is the $n$th decimal place of $r_n$. They are $7$, $4$, $8$, and $5$.

> **NOTE:**
>
> **Example 4 (The diagonal number for a list)** In the proof of [Theorem 1](#thm-reals-uncountable), the $n$th decimal place of $d$ is $5$, unless that of $r_n$ is $5$, and then it is $4$. For the numbers in [Example 3](#exm-diagonal-digits), $d$ is $0.5554\ldots$ ([Figure 1](#fig-diagonal-number)).
>
> | Decimal place  |   1   |   2   |   3   |   4   | $\cdots$ |
> |:---------------|:-----:|:-----:|:-----:|:-----:|:--------:|
> | Diagonal digit | **7** | **4** | **8** | **5** | $\cdots$ |
> | Digit of $d$   |   5   |   5   |   5   |   4   | $\cdots$ |
>
> Figure 1: The number $d$ differs from each $r_n$ in the $n$th decimal place.
>
> Since $d$ has only one decimal expansion ([Remark 3](#rem-unique-expansion)), it is not on the list, whatever numbers come after $r_4$.

> **NOTE:**
>
> **Theorem 2 (The unit interval is not countable)** The [interval](../chapters/subsets.llms.md#def-interval) $[0, 1]$ is not [countable](#def-countable-set).

> **NOTE:**
>
> *Proof*. The proof of [Theorem 1](#thm-reals-uncountable) works with $[0, 1]$ in place of $\mathbb{R}$. The interval $[0, 1]$ is not finite, since it contains the number $\frac{1}{n}$ for every positive integer $n$. The number $d$ that the proof builds has decimal places that are all $4$s and $5$s, so it has only one decimal expansion ([Remark 3](#rem-unique-expansion)), and $d \in [0.4, 0.6] \subseteq [0, 1]$. So no sequence of the numbers in $[0, 1]$ lists all of them.

> **NOTE:**
>
> *Remark 4* (Cantor’s diagonal argument). The proofs of [Theorem 1](#thm-reals-uncountable) and [Theorem 2](#thm-interval-uncountable) are Cantor’s diagonal argument [\[7\]](#ref-wikipedia_cantors_diagonal_argument). Given a list of numbers, each proof builds a number $d$ that differs from the $n$th number of the list in its $n$th decimal place, as the bold digits in [Example 4](#exm-reals-uncountable) show.

# Definitions on this page

- [Definition 1 (Finite set)](#def-finite-set)
- [Definition 2 (Cardinality)](#def-cardinality)
- [Definition 3 (Infinite set)](#def-infinite-set)
- [Definition 4 (Countable set)](#def-countable-set)
- [Definition 5 (Countably infinite set)](#def-countably-infinite)

# References

\[1\]

Wikipedia contributors, “Finite set — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Finite_set>

\[2\]

Wikipedia contributors, “Cardinality — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Cardinality>

\[3\]

Wiktionary contributors, “Cardinality — Wiktionary, the free dictionary.” 2026. Available: <https://en.wiktionary.org/wiki/cardinality>

\[4\]

Wikipedia contributors, “Infinite set — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Infinite_set>

\[5\]

Wikipedia contributors, “Countable set — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Countable_set>

\[6\]

L. Sangha, “Discrete math (full course), math 51, santa clara university.” YouTube playlist, 2024. Available: <https://www.youtube.com/playlist?list=PLShth7hrtLHOsT1pv0cvxP00rq1m6vETw>

\[7\]

Wikipedia contributors, “Cantor’s diagonal argument — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Cantor%27s_diagonal_argument>

Back to top
