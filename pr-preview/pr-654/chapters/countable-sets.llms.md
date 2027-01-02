# Countable and Uncountable Sets

Code

Which infinite sets a sequence can list

Published

Last modified: 2027-01-01 23:35:36 (PST)

> **NOTE:**
>
> Adapted from Kameron Decker Harris’s Fall 2026 lecture notes “Sets 0” to “Sets 3”, which are typed transcriptions of Scott Wehrwein’s Spring 2025 handwritten lecture notes. [Countably infinite sets](#def-countably-infinite) come from those notes, and so does the diagonal argument that the [real numbers](../chapters/sets.llms.md#def-real-numbers) are not [countable](#def-countable-set). The exercises are new.

> **NOTE:**
>
> After this chapter, you can:
>
> - show that a [set](../chapters/sets.llms.md#def-set) is [countable](#def-countable-set) by listing its [elements](../chapters/sets.llms.md#def-element) as a [sequence](../chapters/functions.llms.md#def-sequence);
> - tell a [countably infinite set](#def-countably-infinite) from one that is not, such as the [real numbers](../chapters/sets.llms.md#def-real-numbers).

# 1 Countable sets

> **NOTE:**
>
> **Definition 1 (Countable set)** A set is **countable** [\[1\]](#ref-wikipedia_countable_set) if it is finite ([Definition: Finite set](../chapters/cardinality.llms.md#def-finite-set)), or if its elements can be listed as a sequence ([Definition: Sequence](../chapters/functions.llms.md#def-sequence)) $a_1, a_2, a_3, \ldots$ in which every element appears.

> **NOTE:**
>
> Luvreet Sangha uses Hilbert’s hotel to compare sizes of infinite sets in [2.5.1 Hilbert’s Infinite Hotel and Sizes of Infinite Sets](https://www.youtube.com/watch?v=FOgQa-xcMYc) (9 min) [\[2\]](#ref-sangha2024discrete).
>
> Luvreet Sangha defines countable and uncountable sets in [2.5.3 Countable and Uncountable Sets](https://www.youtube.com/watch?v=HG7Um61DHXI) (8 min) [\[2\]](#ref-sangha2024discrete).
>
> Luvreet Sangha proves that the rational numbers are countable in [2.5.4 Prove Rationals are Countable](https://www.youtube.com/watch?v=LJtIpewHhos) (6 min) [\[2\]](#ref-sangha2024discrete).

> **NOTE:**
>
> **Definition 2 (Countably infinite set)** A set is **countably infinite** if it is [countable](#def-countable-set) and not finite.

> **NOTE:**
>
> **Example 1 (Countable and uncountable sets)**  
>
> - ${\mathopen{}\left\{1, 2, 3, 4, 5, 6\right\}\mathclose{}}$ is countable, because it is finite.
> - The [non-negative integers](../chapters/sets.llms.md#def-nonnegative-integers) ${\mathopen{}\left\{0, 1, 2, \ldots\right\}\mathclose{}}$ are countably infinite: the sequence $0, 1, 2, \ldots$ lists them.
> - The [integers](../chapters/sets.llms.md#def-integers) are countably infinite too: the sequence $0, 1, -1, 2, -2, 3, -3, \ldots$ lists every one of them.

> **NOTE:**
>
> **Exercise 1 (Listing every odd integer)** Consider the [sequence](../chapters/functions.llms.md#def-sequence) $1, 3, 5, 7, \ldots$ of positive [odd integers](../chapters/sets.llms.md#def-odd). It never reaches $-1$, so some odd integer is missing from it.
>
> Find a sequence of odd integers in which every odd integer appears.

> **NOTE:**
>
> *Solution 1*. $1, -1, 3, -3, 5, -5, \ldots$ is one such [sequence](../chapters/functions.llms.md#def-sequence). It alternates between a positive [odd integer](../chapters/sets.llms.md#def-odd) and its negative, so each odd integer has a place in it: $7$ is the seventh term, and $-7$ is the eighth.
>
> So the [set](../chapters/sets.llms.md#def-set) of odd integers is [countable](#def-countable-set). It is not [finite](../chapters/cardinality.llms.md#def-finite-set), so it is [countably infinite](#def-countably-infinite). A sequence that starts with all the positive odd integers does not work, because it never gets to a negative one.

> **NOTE:**
>
> *Remark 1* (Numbers with only one decimal expansion). These notes use one more fact about the real numbers without proving it. A real number has two decimal expansions only if one of them ends in repeating $9$s and the other in repeating $0$s, as $0.999\ldots$ and $1.000\ldots$ do ([Remark: A working definition](../chapters/sets.llms.md#rem-real-numbers-working-definition)). So a number whose decimal places are all $4$s and $5$s, such as $0.545454\ldots$, has only one decimal expansion.

# 2 Uncountable sets

> **NOTE:**
>
> **Exercise 2 (A real number missing from a list)** Someone claims that the [sequence](../chapters/functions.llms.md#def-sequence) $r_1, r_2, r_3, \ldots$ contains every [real number](../chapters/sets.llms.md#def-real-numbers). It starts
>
> $$\begin{aligned}
> r_1 &= 0.250\ldots \\
> r_2 &= 1.753\ldots \\
> r_3 &= 0.334\ldots
> \end{aligned}
> \tag{1}$$
>
> Find a rule that builds, from any such sequence, a real number that is not in it.

> **NOTE:**
>
> *Solution 2*. Write each $r_n$ as a decimal expansion, choosing one if it has two. Build a number between $0$ and $1$ whose $n$th decimal place is
>
> - $5$, if that of $r_n$ is not $5$;
> - $4$, if that of $r_n$ is $5$.
>
> For the [sequence](../chapters/functions.llms.md#def-sequence) in [Equation 1](#eq-missing-real), the new number starts $0.545$. This [real number](../chapters/sets.llms.md#def-real-numbers) has only one decimal expansion ([Remark 1](#rem-unique-expansion)), which differs from the expansion of each $r_n$ in the $n$th decimal place. So the new number is not in the sequence.

> **NOTE:**
>
> **Theorem 1 (The real numbers are not countable)** The set of real numbers $\mathbb{R}$ ([Definition: Real numbers](../chapters/sets.llms.md#def-real-numbers)) is not countable ([Definition 1](#def-countable-set)) [\[3\]](#ref-wikipedia_cantors_diagonal_argument).

> **NOTE:**
>
> *Proof*. Suppose, for contradiction ([Definition: Proof by contradiction](../chapters/contrapositive-contradiction.llms.md#def-proof-by-contradiction)), that $\mathbb{R}$ is [countable](#def-countable-set). If $\mathbb{R}$ were [finite](../chapters/cardinality.llms.md#def-finite-set), its [elements](../chapters/sets.llms.md#def-element) could be listed as $a_1, \ldots, a_n$. That listing would include every [non-negative integer](../chapters/sets.llms.md#def-nonnegative-integers), but no such listing does ([Example: Finite and infinite sets](../chapters/cardinality.llms.md#exm-finite-set)). So the elements of $\mathbb{R}$ can be listed as a [sequence](../chapters/functions.llms.md#def-sequence) $r_1, r_2, r_3, \ldots$ in which every [real number](../chapters/sets.llms.md#def-real-numbers) appears. Write each $r_n$ as a decimal expansion, choosing one if $r_n$ has two.

> **NOTE:**
>
> *Proof* (continued). Let $d$ be the number between $0$ and $1$ whose $n$th decimal place is
>
> - $5$, if the $n$th decimal place of $r_n$ is not $5$;
> - $4$, if the $n$th decimal place of $r_n$ is $5$.
>
> Then $d$ is a real number, so $d = r_m$ for some $m$. The decimal places of $d$ are all $4$s and $5$s, so $d$ has only one decimal expansion ([Remark 1](#rem-unique-expansion)), and the expansion chosen for $r_m$ must be that one. But the two expansions differ in the $m$th decimal place, by the choice of $d$. That is a contradiction, so $\mathbb{R}$ is not countable.

> **NOTE:**
>
> Luvreet Sangha proves that the real numbers are uncountable by diagonalization in [2.5.5 Prove Reals are Uncountable with Cantor Diagonalization Argument](https://www.youtube.com/watch?v=XA3s-p7OkhA) (8 min) [\[2\]](#ref-sangha2024discrete).

> **NOTE:**
>
> **Example 2 (The diagonal digits of a list)** To see the proof of [Theorem 1](#thm-reals-uncountable) at work, suppose a list of [real numbers](../chapters/sets.llms.md#def-real-numbers) starts
>
> $$\begin{aligned}
> r_1 &= 0.\mathbf{7}071\ldots \\
> r_2 &= 3.1\mathbf{4}15\ldots \\
> r_3 &= -2.71\mathbf{8}2\ldots \\
> r_4 &= 0.555\mathbf{5}\ldots
> \end{aligned}
> \tag{2}$$
>
> The bold digits run down a diagonal: the $n$th one is the $n$th decimal place of $r_n$. They are $7$, $4$, $8$, and $5$.

> **NOTE:**
>
> **Example 3 (The diagonal number for a list)** In the proof of [Theorem 1](#thm-reals-uncountable), the $n$th decimal place of $d$ is $5$, unless that of $r_n$ is $5$, and then it is $4$. For the numbers in [Example 2](#exm-diagonal-digits), $d$ is $0.5554\ldots$ ([Figure 1](#fig-diagonal-number)).
>
> | Decimal place  |   1   |   2   |   3   |   4   | $\cdots$ |
> |:---------------|:-----:|:-----:|:-----:|:-----:|:--------:|
> | Diagonal digit | **7** | **4** | **8** | **5** | $\cdots$ |
> | Digit of $d$   |   5   |   5   |   5   |   4   | $\cdots$ |
>
> Figure 1: The number $d$ differs from each $r_n$ in the $n$th decimal place.
>
> Since $d$ has only one decimal expansion ([Remark 1](#rem-unique-expansion)), it is not on the list, whatever numbers come after $r_4$.

> **NOTE:**
>
> **Theorem 2 (The unit interval is not countable)** The [interval](../chapters/subsets.llms.md#def-interval) $[0, 1]$ is not [countable](#def-countable-set).

> **NOTE:**
>
> *Proof*. The proof of [Theorem 1](#thm-reals-uncountable) works with $[0, 1]$ in place of $\mathbb{R}$. The interval $[0, 1]$ is not finite, since it contains the number $\frac{1}{n}$ for every positive integer $n$. The number $d$ that the proof builds has decimal places that are all $4$s and $5$s, so it has only one decimal expansion ([Remark 1](#rem-unique-expansion)), and $d \in [0.4, 0.6] \subseteq [0, 1]$. So no sequence of the numbers in $[0, 1]$ lists all of them.

> **NOTE:**
>
> *Remark 2* (Cantor’s diagonal argument). The proofs of [Theorem 1](#thm-reals-uncountable) and [Theorem 2](#thm-interval-uncountable) are Cantor’s diagonal argument [\[3\]](#ref-wikipedia_cantors_diagonal_argument). Given a list of numbers, each proof builds a number $d$ that differs from the $n$th number of the list in its $n$th decimal place, as the bold digits in [Example 3](#exm-reals-uncountable) show.

# Definitions on this page

- [Definition 1 (Countable set)](#def-countable-set)
- [Definition 2 (Countably infinite set)](#def-countably-infinite)

# References

\[1\]

Wikipedia contributors, “Countable set — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Countable_set>

\[2\]

L. Sangha, “Discrete math (full course), math 51, santa clara university.” YouTube playlist, 2024. Available: <https://www.youtube.com/playlist?list=PLShth7hrtLHOsT1pv0cvxP00rq1m6vETw>

\[3\]

Wikipedia contributors, “Cantor’s diagonal argument — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Cantor%27s_diagonal_argument>

Back to top
