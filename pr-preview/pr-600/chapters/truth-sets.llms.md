# Truth Sets

Code

Predicates as sets: and, or, not and implication

Published

Last modified: 2026-12-30 22:20:26 (PST)

> **NOTE:**
>
> The treatment of [truth sets](#def-truth-set) here is adapted from Section 4.5 of [*Discrete Mathematics for Computer Science: An open educational resource*](https://icsatkcc.github.io/DM4CS/dm4cs.html) by L.J. Miller (2019), licensed [CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/). This adaptation is shared under the same license. The definition, [Theorem 1](#thm-truth-sets-connectives), and [Theorem 2](#thm-truth-sets-implication) come from that section. The examples, the exercises, [Corollary 1](#cor-entailment-subset), and the [proofs](../chapters/direct-proof.llms.md#def-proof) are new.

> **NOTE:**
>
> After this chapter, you can:
>
> - find the [truth set](#def-truth-set) of a [predicate](../chapters/propositional-logic.llms.md#def-predicate);
> - write the truth set of an “[and](../chapters/propositional-logic.llms.md#def-and)”, “[or](../chapters/propositional-logic.llms.md#def-or)”, or “[not](../chapters/propositional-logic.llms.md#def-not)” of predicates as an [intersection](../chapters/set-operations.llms.md#def-intersection), a [union](../chapters/set-operations.llms.md#def-union), or a [complement](../chapters/set-operations.llms.md#def-complement);
> - use truth sets to check whether one predicate [implies](../chapters/propositional-logic.llms.md#def-implies) or [entails](../chapters/rules-of-inference.llms.md#def-logical-entailment) another.

# 1 Truth sets of predicates

> **NOTE:**
>
> **Definition 1 (Truth set)**  
>
> Let $P(x)$ be a [predicate](../chapters/propositional-logic.llms.md#def-predicate) whose [domain](../chapters/predicates-quantifiers.llms.md#def-domain-of-discourse) is a [set](../chapters/sets.llms.md#def-set) $S$. The **truth set** of $P(x)$ is the set of [elements](../chapters/sets.llms.md#def-element) of $S$ that make $P(x)$ true [\[1\]](#ref-wikipedia_truth_set). In [set-builder notation](../chapters/sets.llms.md#def-set-builder), it is ${{\mathopen{}\left\{x \in S : P(x)\right\}\mathclose{}}}$.

> **NOTE:**
>
> **Example 1 (Truth sets of two predicates about die rolls)**  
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
> **Exercise 1 (Compound predicates about die rolls)**  
>
> Let $S = {\mathopen{}\left\{1, 2, 3, 4, 5, 6\right\}\mathclose{}}$ be the possible rolls of a die, and let $E = {\mathopen{}\left\{2, 4, 6\right\}\mathclose{}}$ and $L = {\mathopen{}\left\{1, 2, 3\right\}\mathclose{}}$ be the [truth sets](#def-truth-set) of “$x$ is even” and “$x$ is at most $3$”, as in [Example 1](#exm-truth-set). Three compound [predicates](../chapters/propositional-logic.llms.md#def-predicate) about a roll $x$ are:
>
> - “$x$ is even [and](../chapters/propositional-logic.llms.md#def-and) at most $3$”;
> - “$x$ is even [or](../chapters/propositional-logic.llms.md#def-or) at most $3$”;
> - “$x$ is [not](../chapters/propositional-logic.llms.md#def-not) at most $3$”.
>
> Express each truth set in terms of $E$, $L$, and $S$, using an [intersection](../chapters/set-operations.llms.md#def-intersection), a [union](../chapters/set-operations.llms.md#def-union), or a [complement](../chapters/set-operations.llms.md#def-complement).

> **NOTE:**
>
> *Solution 1*. Checking each roll from $1$ to $6$ gives these [truth sets](#def-truth-set):
>
> - $2$ is the only roll that is even and at most $3$, so the truth set of “$x$ is even and at most $3$” is ${\mathopen{}\left\{2\right\}\mathclose{}}$, the [intersection](../chapters/set-operations.llms.md#def-intersection) $E \cap L$;
> - every roll but $5$ is even or at most $3$, so the truth set of “$x$ is even or at most $3$” is ${\mathopen{}\left\{1, 2, 3, 4, 6\right\}\mathclose{}}$, the [union](../chapters/set-operations.llms.md#def-union) $E \cup L$;
> - the rolls that are not at most $3$ are $4$, $5$, and $6$, so the truth set of “$x$ is not at most $3$” is ${\mathopen{}\left\{4, 5, 6\right\}\mathclose{}}$, the [complement](../chapters/set-operations.llms.md#def-complement) $S \setminus L$ of $L$ in $S$.

> **NOTE:**
>
> **Theorem 1 (The truth sets of and, or, and not are the intersection, union, and complement)** Let $P(x)$ and $Q(x)$ be [predicates](../chapters/propositional-logic.llms.md#def-predicate) whose [domain](../chapters/predicates-quantifiers.llms.md#def-domain-of-discourse) is a [set](../chapters/sets.llms.md#def-set) $S$, and let $A = {{\mathopen{}\left\{x \in S : P(x)\right\}\mathclose{}}}$ and $B = {{\mathopen{}\left\{x \in S : Q(x)\right\}\mathclose{}}}$ be their [truth sets](#def-truth-set). Then [and](../chapters/propositional-logic.llms.md#def-and) gives the [intersection](../chapters/set-operations.llms.md#def-intersection) of the truth sets, [or](../chapters/propositional-logic.llms.md#def-or) gives their [union](../chapters/set-operations.llms.md#def-union), and [not](../chapters/propositional-logic.llms.md#def-not) gives the [complement](../chapters/set-operations.llms.md#def-complement) in $S$:
>
> $$\begin{aligned}
> {{\mathopen{}\left\{x \in S : P(x) \land Q(x)\right\}\mathclose{}}} &= A \cap B \\
> {{\mathopen{}\left\{x \in S : P(x) \lor Q(x)\right\}\mathclose{}}} &= A \cup B \\
> {{\mathopen{}\left\{x \in S : \neg P(x)\right\}\mathclose{}}} &= S \setminus A
> \end{aligned}
> \tag{1}$$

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
> \tag{2}$$
>
> The second line follows the same steps, with “or” in place of “and” and [union](../chapters/set-operations.llms.md#def-union) in place of [intersection](../chapters/set-operations.llms.md#def-intersection).

> **NOTE:**
>
> *Proof* (continued). For the third line:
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
> \tag{3}$$

> **NOTE:**
>
> **Example 2 (Truth sets about the names of the seasons)**  
>
> Let $S = {\mathopen{}\left\{\text{winter}, \text{spring}, \text{summer}, \text{fall}\right\}\mathclose{}}$. The [truth set](#def-truth-set) of “$x$ starts with s” is $A = {\mathopen{}\left\{\text{spring}, \text{summer}\right\}\mathclose{}}$, and that of “$x$ contains an i” is $B = {\mathopen{}\left\{\text{winter}, \text{spring}\right\}\mathclose{}}$. [Set operations give the truth sets of compound predicates](#thm-truth-sets-connectives). Here, the seasons that make
>
> - both true are $A \cap B = {\mathopen{}\left\{\text{spring}\right\}\mathclose{}}$;
> - at least one true are $A \cup B = {\mathopen{}\left\{\text{winter}, \text{spring}, \text{summer}\right\}\mathclose{}}$;
> - the first one false are $S \setminus A = {\mathopen{}\left\{\text{winter}, \text{fall}\right\}\mathclose{}}$.

# 2 Truth sets and implication

> **NOTE:**
>
> **Exercise 2 (Small rolls are at most four)**  
>
> Let $S = {\mathopen{}\left\{1, 2, 3, 4, 5, 6\right\}\mathclose{}}$ be the possible rolls of a die.
>
> Judging from the [truth sets](#def-truth-set) of $x \le 2$ and of $x \le 4$, is $\forall x \in S, ((x \le 2) \Rightarrow (x \le 4))$ true?

> **NOTE:**
>
> *Solution 2*. The [truth sets](#def-truth-set) of $x \le 2$ and $x \le 4$ are ${\mathopen{}\left\{1, 2\right\}\mathclose{}}$ and ${\mathopen{}\left\{1, 2, 3, 4\right\}\mathclose{}}$.
>
> Yes, $\forall x \in S, ((x \le 2) \Rightarrow (x \le 4))$ is true. For one roll, $(x \le 2) \Rightarrow (x \le 4)$ is false only if the roll makes $x \le 2$ true and $x \le 4$ false, that is, only if the roll is an [element](../chapters/sets.llms.md#def-element) of the first truth set that is not in the second. No roll is, since ${\mathopen{}\left\{1, 2\right\}\mathclose{}}$ is a [subset](../chapters/subsets.llms.md#def-subset) of ${\mathopen{}\left\{1, 2, 3, 4\right\}\mathclose{}}$.

> **NOTE:**
>
> **Theorem 2 (A predicate implies another exactly when its truth set is a subset of the other’s)** Let $P(x)$ and $Q(x)$ be [predicates](../chapters/propositional-logic.llms.md#def-predicate) whose [domain](../chapters/predicates-quantifiers.llms.md#def-domain-of-discourse) is a [set](../chapters/sets.llms.md#def-set) $S$, and let $A = {{\mathopen{}\left\{x \in S : P(x)\right\}\mathclose{}}}$ and $B = {{\mathopen{}\left\{x \in S : Q(x)\right\}\mathclose{}}}$ be their [truth sets](#def-truth-set). Then $\forall x \in S, (P(x) \Rightarrow Q(x))$ is true [if and only if](../chapters/propositional-logic.llms.md#def-necessary-sufficient) $A$ is a [subset](../chapters/subsets.llms.md#def-subset) of $B$:
>
> $$\mathopen{}\left(\forall x \in S, (P(x) \Rightarrow Q(x))\right)\mathclose{}
> \iff
> A \subseteq B
> \tag{4}$$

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
> \tag{5}$$

> **NOTE:**
>
> **Exercise 3 (Truth sets of three predicates on the positive integers)**  
>
> The [domain](../chapters/predicates-quantifiers.llms.md#def-domain-of-discourse) of these three [predicates](../chapters/propositional-logic.llms.md#def-predicate) is the [set](../chapters/sets.llms.md#def-set) ${\mathbb{Z}_{> 0}}$ of [positive integers](../chapters/sets.llms.md#def-positive-integer):
>
> - $P(n)$: $n$ is [prime](../chapters/contrapositive-contradiction.llms.md#def-prime) and $n < 20$;
> - $Q(n)$: $n$ is a [power](https://morrison-lab.github.io/mds/algebra-basics.html#def-power) of $2$;
> - $R(n)$: $n$ [divides](../chapters/divisibility.llms.md#def-divides) $16$.
>
> What are the [elements](../chapters/sets.llms.md#def-element) of the [truth set](#def-truth-set) of each one?

> **NOTE:**
>
> *Solution 3*. The [truth sets](#def-truth-set) are:
>
> - for $P(n)$, the [primes](../chapters/contrapositive-contradiction.llms.md#def-prime) below $20$: ${\mathopen{}\left\{2, 3, 5, 7, 11, 13, 17, 19\right\}\mathclose{}}$;
> - for $Q(n)$, the powers of $2$: ${\mathopen{}\left\{1, 2, 4, 8, 16, 32, \ldots\right\}\mathclose{}}$;
> - for $R(n)$, the positive divisors of $16 = 2^4$: ${\mathopen{}\left\{1, 2, 4, 8, 16\right\}\mathclose{}}$.

> **NOTE:**
>
> **Exercise 4 (An implication between two of three predicates)**  
>
> Using [Theorem 2](#thm-truth-sets-implication), which of the three [predicates](../chapters/propositional-logic.llms.md#def-predicate) in [Exercise 3](#exr-truth-sets-divisors) [implies](../chapters/propositional-logic.llms.md#def-implies) one of the other two for every $n \in {\mathbb{Z}_{> 0}}$?

> **NOTE:**
>
> *Solution 4*. $R(n)$ [implies](../chapters/propositional-logic.llms.md#def-implies) $Q(n)$ for every $n \in {\mathbb{Z}_{> 0}}$. Every positive divisor of $16 = 2^4$ is $2^k$ for some [integer](../chapters/sets.llms.md#def-integers) $k$ from $0$ to $4$, so the [truth set](#def-truth-set) of $R(n)$ is a [subset](../chapters/subsets.llms.md#def-subset) of the truth set of $Q(n)$, and [Theorem 2](#thm-truth-sets-implication) gives the [implication](../chapters/propositional-logic.llms.md#def-implies).
>
> No other truth set is a subset of another, so no other implication between two of these [predicates](../chapters/propositional-logic.llms.md#def-predicate) holds for every $n \in {\mathbb{Z}_{> 0}}$.

> **NOTE:**
>
> **Exercise 5 (Counterexamples to five implications)**  
>
> There are six [implications](../chapters/propositional-logic.llms.md#def-implies) from one of the three [predicates](../chapters/propositional-logic.llms.md#def-predicate) in [Exercise 3](#exr-truth-sets-divisors) to another, such as “$P(n)$ [implies](../chapters/propositional-logic.llms.md#def-implies) $Q(n)$”. Five of them are false for some $n \in {\mathbb{Z}_{> 0}}$.
>
> Give a [counterexample](../chapters/predicates-quantifiers.llms.md#def-counterexample) to each of those five.

> **NOTE:**
>
> *Solution 5*. A [counterexample](../chapters/predicates-quantifiers.llms.md#def-counterexample) makes the first [predicate](../chapters/propositional-logic.llms.md#def-predicate) of an [implication](../chapters/propositional-logic.llms.md#def-implies) true and the second false, so it is in the [truth set](#def-truth-set) of the first but not of the second. Three numbers are enough:
>
> - $3$ is a counterexample to “$P(n)$ [implies](../chapters/propositional-logic.llms.md#def-implies) $Q(n)$” and to “$P(n)$ implies $R(n)$”;
> - $1$, which is not [prime](../chapters/contrapositive-contradiction.llms.md#def-prime), is a counterexample to “$Q(n)$ implies $P(n)$” and to “$R(n)$ implies $P(n)$”;
> - $32$ is a counterexample to “$Q(n)$ implies $R(n)$”.

> **NOTE:**
>
> **Exercise 6 (An entailment question about two truth sets)**  
>
> Let the [domain](../chapters/predicates-quantifiers.llms.md#def-domain-of-discourse) be the [integers](../chapters/sets.llms.md#def-integers). The [truth set](#def-truth-set) of “$x$ is a multiple of $2$” is not a [subset](../chapters/subsets.llms.md#def-subset) of the truth set of “$x$ is a multiple of $6$”, because $4$ is in the first truth set but not in the second.
>
> What does the number $4$ show about whether “$x$ is a multiple of $2$” [entails](../chapters/rules-of-inference.llms.md#def-logical-entailment) “$x$ is a multiple of $6$”?

> **NOTE:**
>
> *Solution 6*. The number $4$ shows that “$x$ is a multiple of $2$” does not [entail](../chapters/rules-of-inference.llms.md#def-logical-entailment) “$x$ is a multiple of $6$”, because $x = 4$ makes the first [predicate](../chapters/propositional-logic.llms.md#def-predicate) true and the second one false. So the same number shows two things: the [truth set](#def-truth-set) of “$x$ is a multiple of $2$” is not a [subset](../chapters/subsets.llms.md#def-subset) of the truth set of “$x$ is a multiple of $6$”, and the first predicate does not entail the second.

> **NOTE:**
>
> **Corollary 1 (Entailment is a subset relation between truth sets)** Let $P(x)$ and $Q(x)$ be [predicates](../chapters/propositional-logic.llms.md#def-predicate) whose [domain](../chapters/predicates-quantifiers.llms.md#def-domain-of-discourse) is a [set](../chapters/sets.llms.md#def-set) $S$. Then $P(x)$ [logically entails](../chapters/rules-of-inference.llms.md#def-logical-entailment) $Q(x)$ [if and only if](../chapters/propositional-logic.llms.md#def-necessary-sufficient) the [truth set](#def-truth-set) of $P(x)$ is a [subset](../chapters/subsets.llms.md#def-subset) of the truth set of $Q(x)$ [\[2\]](#ref-wikipedia_logical_consequence):
>
> $${{\mathopen{}\left\{x \in S : P(x)\right\}\mathclose{}}} \subseteq {{\mathopen{}\left\{x \in S : Q(x)\right\}\mathclose{}}}.
> \tag{6}$$

> **NOTE:**
>
> *Proof*. By [Theorem: Entailment is implication with no exception](../chapters/rules-of-inference.llms.md#thm-entailment-implication), $P(x)$ [entails](../chapters/rules-of-inference.llms.md#def-logical-entailment) $Q(x)$ exactly when $\forall x \in S, \mathopen{}\left(P(x) \Rightarrow Q(x)\right)\mathclose{}$ is true. By [Theorem 2](#thm-truth-sets-implication), that is true exactly when [Equation 6](#eq-entailment-subset) holds.

> **NOTE:**
>
> **Example 3 (Entailment between inequalities)** Let the [domain](../chapters/predicates-quantifiers.llms.md#def-domain-of-discourse) be the [real numbers](../chapters/sets.llms.md#def-real-numbers). The [truth set](#def-truth-set) of “$x < 0$” is the [unbounded interval](../chapters/subsets.llms.md#def-unbounded-interval) $(-\infty, 0)$, and the truth set of “$x < 3$” is $(-\infty, 3)$. So [Corollary 1](#cor-entailment-subset) turns each question about [entailment](../chapters/rules-of-inference.llms.md#def-logical-entailment) into a question about two [intervals](../chapters/subsets.llms.md#def-interval):
>
> - “$x < 0$” [entails](../chapters/rules-of-inference.llms.md#def-logical-entailment) “$x < 3$”, because $(-\infty, 0) \subseteq (-\infty, 3)$.
> - “$x < 3$” does not entail “$x < 0$”, because $(-\infty, 3) \not\subseteq (-\infty, 0)$: the number $1$ is in $(-\infty, 3)$ but not in $(-\infty, 0)$.
>
> [Figure 1](#fig-entailment-subset) draws both intervals.

Show code

``` downlit
ray_labels <- c("x < 0", "x < 3")
rays <- tibble::tibble(
  label = factor(ray_labels, levels = rev(ray_labels)),
  start = c(0, 3)
)
arrow_size <- grid::unit(0.1, "inches")
ray_arrow <- grid::arrow(length = arrow_size)

ggplot2::ggplot(rays) +
  ggplot2::geom_vline(
    xintercept = 1,
    linetype = "dashed",
    colour = "#D55E00"
  ) +
  ggplot2::geom_segment(
    ggplot2::aes(x = start, xend = -3, y = label, yend = label),
    linewidth = 1,
    colour = "#0072B2",
    arrow = ray_arrow
  ) +
  ggplot2::geom_point(
    ggplot2::aes(x = start, y = label),
    shape = 21,
    size = 3.5,
    stroke = 1,
    fill = "white"
  ) +
  ggplot2::scale_x_continuous(
    breaks = -3:4, # check-unexplained-choices: allow
    limits = c(-3, 4)
  ) +
  ggplot2::labs(x = "Value of x", y = NULL) +
  ggplot2::theme_minimal(base_size = 13)
```

[![Two horizontal rays above one number line, each starting at a hollow dot and pointing left. The top ray starts at 0 and the bottom ray starts at 3. All of the top ray lies directly above the bottom ray. A dashed vertical line at 1 crosses the bottom ray and passes to the right of the top ray.](truth-sets_files/figure-html/entailment-subset-plot-1.png)](truth-sets_files/figure-html/entailment-subset-plot-1.png "Figure 1: The truth set of each inequality in Example 3. A hollow dot marks an endpoint the interval leaves out, and an arrow marks an interval that continues without end. Every point of the top ray lies above a point of the bottom ray. The dashed line at 1 crosses the bottom ray and misses the top one.")

Figure 1: The [truth set](#def-truth-set) of each [inequality](../chapters/divisibility.llms.md#def-inequality) in [Example 3](#exm-entailment-subset). A hollow dot marks an [endpoint](../chapters/subsets.llms.md#def-interval) the [interval](../chapters/subsets.llms.md#def-interval) leaves out, and an arrow marks an interval that continues without end. Every point of the top ray lies above a point of the bottom ray. The dashed line at $1$ crosses the bottom ray and misses the top one.

# Definitions on this page

- [Definition 1 (Truth set)](#def-truth-set)

# References

\[1\]

Wikipedia contributors, “Solution set — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Truth_set>

\[2\]

Wikipedia contributors, “Logical consequence — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Logical_consequence>

Back to top
