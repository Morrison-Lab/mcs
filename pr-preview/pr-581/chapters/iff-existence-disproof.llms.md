# Proving Non-Conditional Statements

Code

If and only if, existence, and disproof

Published

Last modified: 2026-12-29 19:40:30 (PST)

> **NOTE:**
>
> Adapted from Kameron Decker Harris’s Fall 2026 lecture notes “Proving Non-Conditional Statements, Disproof”, which are typed transcriptions of Scott Wehrwein’s Spring 2025 handwritten lecture notes. These come from those notes:
>
> - the outline of an “if and only if” proof;
> - the outline of an existence proof that names an element;
> - proving that several propositions are equivalent with a cycle of conditionals;
> - the constructive example of half of a positive number;
> - the non-constructive example of an irrational power of an irrational number;
> - disproving a proposition by proving its negation.
>
> The sections follow the order of those notes: [if and only if](#sec-iff-proofs), then [existence](#sec-existence-proofs), then [disproof](#sec-disproof).
>
> The exercises are new.

> **NOTE:**
>
> After this chapter, you can:
>
> - prove an [if and only if](../chapters/propositional-logic.llms.md#def-iff) [statement](../chapters/propositional-logic.llms.md#def-proposition) by [proving each direction](#thm-biconditional-split);
> - prove that several statements are equivalent with a [cycle of conditionals](#thm-equivalent-cycle);
> - prove that something exists with a [constructive proof](#def-constructive-proof) or a [nonconstructive proof](#def-nonconstructive-proof);
> - [disprove](#def-disproof) a universal statement with a [counterexample](../chapters/predicates-quantifiers.llms.md#def-counterexample).

> **NOTE:**
>
> **Exercise 1 (One wrong quotient)** In 1994, [Thomas Nicely](https://en.wikipedia.org/wiki/Thomas_Nicely) found that early [Intel](https://en.wikipedia.org/wiki/Intel) [Pentium](https://en.wikipedia.org/wiki/Pentium_(original)) processors gave $1.333739068902037589$ as the value of $4195835 / 3145727$, while the correct value begins $1.333820449136241002$ [\[1\]](#ref-wikipedia_pentium_fdiv_bug). Consider the claim “for every pair of numbers $a$ and $b$ with $b \ne 0$, the Pentium computes $a / b$ correctly”. What does this one pair of numbers show about the claim?

> **NOTE:**
>
> *Solution 1*. The pair shows that the claim is false. The claim says that something holds for every pair, so a single pair for which it fails is enough to disprove it, however many other pairs the processor divides correctly. Intel recalled the faulty processors in December 1994.
>
> To disprove a claim, prove its [negation](../chapters/propositional-logic.llms.md#def-not). The negation of “for every pair, the division is correct” is “there is a pair for which the division is wrong” ([negating quantified propositions](../chapters/equivalence-negation.llms.md#thm-negate-quantifiers)). Naming the pair $4195835$ and $3145727$ proves that negation. The pair is a [counterexample](../chapters/predicates-quantifiers.llms.md#def-counterexample). The [Disproof](#sec-disproof) section below works this way.

# 1 Proving if and only if

> **NOTE:**
>
> **Exercise 2 (A sum of squares equal to zero)** Let $x$ and $y$ be real numbers. Prove: $x^2 + y^2 = 0$ if and only if $x = 0$ and $y = 0$ ([Definition: If and only if, iff](../chapters/propositional-logic.llms.md#def-iff)).
>
> Hint: prove the two directions one at a time.

> **NOTE:**
>
> *Solution 2*. **If** $x = 0$ and $y = 0$, then $x^2 + y^2 = 0$. Suppose $x = 0$ and $y = 0$. Then $x^2 + y^2 = 0^2 + 0^2 = 0$.
>
> **If** $x^2 + y^2 = 0$, then $x = 0$ and $y = 0$. Suppose $x^2 + y^2 = 0$. A square of a real number is never negative, so $y^2 \ge 0$, and
>
> $$\begin{aligned}
> x^2
> &= -y^2
> && \text{(subtract } y^2 \text{ from both sides of } x^2 + y^2 = 0 \text{)}
> \\&\le 0.
> && \text{(} y^2 \ge 0 \text{)}
> \end{aligned}$$
>
> Also $x^2 \ge 0$, so $x^2 = 0$, and so $x = 0$. The same steps with $x$ and $y$ swapped give $y = 0$.

> **NOTE:**
>
> **Theorem 1 (A biconditional is two conditionals)** For [propositions](../chapters/propositional-logic.llms.md#def-proposition) $P$ and $Q$,
>
> $$(P \Leftrightarrow Q) \equiv \mathopen{}\left((P \Rightarrow Q) \land (Q \Rightarrow P)\right)\mathclose{}.$$

> **NOTE:**
>
> *Proof*. By the definitions of [if and only if](../chapters/propositional-logic.llms.md#def-iff), [implies](../chapters/propositional-logic.llms.md#def-implies) and [and](../chapters/propositional-logic.llms.md#def-and), the [truth table](../chapters/propositional-logic.llms.md#def-truth-table) is:
>
> | $P$ | $Q$ | $P \Rightarrow Q$ | $Q \Rightarrow P$ | $(P \Rightarrow Q) \land (Q \Rightarrow P)$ | $P \Leftrightarrow Q$ |
> |:--:|:--:|:--:|:--:|:--:|:--:|
> | T | T | T | T | T | T |
> | T | F | F | T | F | F |
> | F | T | T | F | F | F |
> | F | F | T | T | T | T |
>
> The last two columns match in every row, so the two [propositions](../chapters/propositional-logic.llms.md#def-proposition) are [logically equivalent](../chapters/equivalence-negation.llms.md#def-logically-equivalent).

> **NOTE:**
>
> Luvreet Sangha proves if-and-only-if statements in two directions in [1.8.3 Proving If and Only If Statements](https://www.youtube.com/watch?v=ox09AqNYXMY) (12 min) [\[2\]](#ref-sangha2024discrete).

> **NOTE:**
>
> **Example 1 (Proving an “if and only if” in two parts)**  
>
> Let $n$ be an [integer](../chapters/divisibility.llms.md#def-integers). By [a biconditional is two conditionals](#thm-biconditional-split), to prove “$n$ is [even](../chapters/divisibility.llms.md#def-even-odd) [if and only if](../chapters/propositional-logic.llms.md#def-iff) $n + 2$ is even”, it is enough to prove both conditionals:
>
> - If $n$ is even, then $n = 2m$ for some integer $m$, so $n + 2 = 2m + 2 = 2(m + 1)$, which is even, since $m + 1$ is an integer.
> - If $n + 2$ is even, then $n + 2 = 2m$ for some integer $m$, so $n = 2m - 2 = 2(m - 1)$, which is even, since $m - 1$ is an integer.

> **NOTE:**
>
> *Remark 1* (The shape of an “if and only if” proof). A proof of “$P$ if and only if $Q$” has two parts:
>
> > ($\Rightarrow$) Suppose $P$.\
> > $\vdots$\
> > Therefore $Q$.\
> > \
> > ($\Leftarrow$) Suppose $Q$.\
> > $\vdots$\
> > Therefore $P$.
>
> Each part is a proof of a conditional, so each can be a direct proof ([Definition: Direct proof](../chapters/direct-proof.llms.md#def-direct-proof)), a proof by contrapositive ([Definition: Proof by contrapositive](../chapters/contrapositive-contradiction.llms.md#def-proof-by-contrapositive)), or a proof by contradiction ([Definition: Proof by contradiction](../chapters/contrapositive-contradiction.llms.md#def-proof-by-contradiction)), and the two parts need not use the same method.

> **NOTE:**
>
> **Theorem 2 (A cycle of conditionals)** Let $P_1, P_2, \ldots, P_k$ be [propositions](../chapters/propositional-logic.llms.md#def-proposition). If $P_1 \Rightarrow P_2$, $P_2 \Rightarrow P_3$, $\ldots$, $P_{k-1} \Rightarrow P_k$ and $P_k \Rightarrow P_1$ are all true, then $P_1, \ldots, P_k$ all have the same truth value.

> **NOTE:**
>
> *Proof*. There are two cases.
>
> - None of $P_1, \ldots, P_k$ is true. Then all of them are false, so they all have the same truth value.
> - Some $P_i$ is true. By the definition of [implies](../chapters/propositional-logic.llms.md#def-implies), for any $P$ and $Q$, if $P \Rightarrow Q$ and $P$ are both true, then $Q$ is true. So $P_i \Rightarrow P_{i+1}$ makes $P_{i+1}$ true, then $P_{i+1} \Rightarrow P_{i+2}$ makes $P_{i+2}$ true, and so on around the cycle, with $P_k \Rightarrow P_1$ carrying the truth of $P_k$ back to $P_1$. After at most $k - 1$ steps, every [proposition](../chapters/propositional-logic.llms.md#def-proposition) in the list is true.

> **NOTE:**
>
> Luvreet Sangha proves that several statements are equivalent with a cycle of implications in [1.8.4 Proving The Following are Equivalent](https://www.youtube.com/watch?v=I_brNqa98bM) (17 min) [\[2\]](#ref-sangha2024discrete).

> **NOTE:**
>
> **Example 2 (Three ways to say “odd”)** Let $n$ be an integer, and consider
>
> - $P_1$: $n$ is odd;
> - $P_2$: $n + 1$ is even;
> - $P_3$: $n - 1$ is even.
>
> By [Theorem 2](#thm-equivalent-cycle), three conditionals show that all three have the same truth value.
>
> - $P_1 \Rightarrow P_2$: if $n = 2k + 1$ ([Definition: Odd integer](../chapters/divisibility.llms.md#def-odd)), then $n + 1 = 2k + 2 = 2(k + 1)$.
> - $P_2 \Rightarrow P_3$: if $n + 1 = 2m$, then $n - 1 = 2m - 2 = 2(m - 1)$.
> - $P_3 \Rightarrow P_1$: if $n - 1 = 2j$, then $n = 2j + 1$.
>
> In each step the new multiplier, $k + 1$, $m - 1$ or $j$, is an integer ([Remark: Facts about integers used in proofs](../chapters/divisibility.llms.md#rem-integer-closure)). Proving all six conditionals between pairs would have taken twice as many steps.

> **NOTE:**
>
> **Example 3 (Three equivalent statements)**  
>
> Let $n$ be an [integer](../chapters/divisibility.llms.md#def-integers), and let:
>
> - $P_1$ be “$n$ is [even](../chapters/divisibility.llms.md#def-even-odd)”;
> - $P_2$ be “$n + 1$ is [odd](../chapters/divisibility.llms.md#def-odd)”;
> - $P_3$ be “$n + 2$ is even”.
>
> If $n = 2m$, then $n + 1 = 2m + 1$, so $P_1 \Rightarrow P_2$. If $n + 1 = 2m + 1$, then $n + 2 = 2(m + 1)$, so $P_2 \Rightarrow P_3$. If $n + 2 = 2m$, then $n = 2(m - 1)$, so $P_3 \Rightarrow P_1$. By [a cycle of conditionals](#thm-equivalent-cycle), the three [propositions](../chapters/propositional-logic.llms.md#def-proposition) are all true or all false. Three conditionals were enough, where checking each pair both ways would take six.

# 2 Proving existence

> **NOTE:**
>
> **Exercise 3 (A solution in integers)** Show that there are integers $x$ and $y$ with $5x + 3y = 1$.

> **NOTE:**
>
> *Solution 3*. Take $x = 2$ and $y = -3$. Then $5x + 3y = 5 \cdot 2 + 3 \cdot(-3) = 10 - 9 = 1$. So integers with $5x + 3y = 1$ exist ([Definition: Existential quantifier](../chapters/predicates-quantifiers.llms.md#def-existential-quantifier)). Other pairs work too, such as $x = -1$ and $y = 2$.

> **NOTE:**
>
> **Definition 1 (Constructive proof)** A **[constructive proof](https://en.wikipedia.org/wiki/Constructive_proof)** [\[3\]](#ref-wikipedia_constructive_proof) of a [proposition](../chapters/propositional-logic.llms.md#def-proposition) $\exists x \in S,\ P(x)$ with an [existential quantifier](../chapters/predicates-quantifiers.llms.md#def-existential-quantifier) is a [proof](../chapters/direct-proof.llms.md#def-proof) that names a particular [element](../chapters/sets.llms.md#def-element) of $S$ and shows that $P$ is true of it.

> **NOTE:**
>
> *Remark 2* (Several existential quantifiers). A [proposition](../chapters/propositional-logic.llms.md#def-proposition) can open with several [existential quantifiers](../chapters/predicates-quantifiers.llms.md#def-existential-quantifier). A [constructive proof](#def-constructive-proof) of it names one element for each [quantifier](../chapters/predicates-quantifiers.llms.md#def-quantifier). For example, a constructive proof of “there are integers $m$ and $n$ with $m + n = 1$” names one value of $m$ and one of $n$.

> **NOTE:**
>
> **Example 4 (Half of a positive number)** Claim: for every positive real number $x$, there is a positive real number $y$ with $y < x$.
>
> Let $x$ be a positive real number. We give a constructive proof of “there is a positive real number $y$ with $y < x$” for this $x$: take $y = \frac{x}{2}$. Then $y > 0$, because $x > 0$, and
>
> $$\begin{aligned}
> x - y
> &= x - \frac{x}{2}
> && \text{(substitute } y = \tfrac{x}{2} \text{)}
> \\&= \frac{x}{2}
> && \text{(arithmetic)}
> \\&> 0,
> && \text{(} x > 0 \text{)}
> \end{aligned}$$
>
> so $y < x$. The element named, $\frac{x}{2}$, depends on $x$, which a “for every $x$, there is a $y$” statement allows.
>
> The solution to [Exercise 3](#exr-five-three) is also a constructive proof: it names the integers $2$ and $-3$.

> **NOTE:**
>
> **Example 5 (A constructive proof)** Claim: there are [integers](../chapters/divisibility.llms.md#def-integers) $m$ and $n$ with $m + n = 1$.
>
> Proof: take $m = 0$ and $n = 1$. Then $m + n = 0 + 1 = 1$.
>
> This [proof](../chapters/direct-proof.llms.md#def-proof) is a [constructive proof](#def-constructive-proof), since it names an [integer](../chapters/divisibility.llms.md#def-integers) for each of the two [existential quantifiers](../chapters/predicates-quantifiers.llms.md#def-existential-quantifier).

> **NOTE:**
>
> **Definition 2 (Non-constructive proof)** A **[non-constructive proof](https://en.wikipedia.org/wiki/Non-constructive_proof)** [\[3\]](#ref-wikipedia_constructive_proof) of a [proposition](../chapters/propositional-logic.llms.md#def-proposition) $\exists x \in S,\ P(x)$ is a [proof](../chapters/direct-proof.llms.md#def-proof) that shows it is true without naming any [element](../chapters/sets.llms.md#def-element) $x$ of $S$ for which $P(x)$ is true. So it is a proof that is not a [constructive proof](#def-constructive-proof).

> **NOTE:**
>
> **Example 6 (An irrational power of an irrational number)** Claim: there are irrational numbers $x$ and $y$ ([Definition: Irrational numbers](../chapters/contrapositive-contradiction.llms.md#def-irrational-numbers)) for which $x^y$ is rational ([Definition: Rational numbers](../chapters/contrapositive-contradiction.llms.md#def-rational-numbers)).
>
> The number $\sqrt{2}$ is irrational ([Theorem:](../chapters/contrapositive-contradiction.llms.md#thm-sqrt-two) $\sqrt{2}$ is irrational). Consider $\sqrt{2}^{\sqrt{2}}$, and take two cases ([Definition: Proof by cases, proof by exhaustion](../chapters/direct-proof.llms.md#def-proof-by-cases)).
>
> **Case 1:** $\sqrt{2}^{\sqrt{2}}$ is rational. Then $x = \sqrt{2}$ and $y = \sqrt{2}$ work.
>
> **Case 2:** $\sqrt{2}^{\sqrt{2}}$ is irrational. Then take $x = \sqrt{2}^{\sqrt{2}}$ and $y = \sqrt{2}$, both irrational, and
>
> $$\begin{aligned}
> x^y
> &= \mathopen{}\left(\sqrt{2}^{\sqrt{2}}\right)\mathclose{}^{\sqrt{2}}
> && \text{(substitute } x \text{ and } y \text{)}
> \\&= \sqrt{2}^{\sqrt{2} \cdot\sqrt{2}}
> && \text{(a power of a power multiplies the exponents)}
> \\&= \sqrt{2}^{2}
> && \text{(} \sqrt{2} \cdot\sqrt{2} = 2 \text{)}
> \\&= 2,
> \end{aligned}$$
>
> which is rational, since $2 = \frac{2}{1}$.
>
> Every number is rational or irrational, so one of the cases holds, and the claim is true. The proof does not say which case holds, so it does not name a pair $x, y$ that works.

> **NOTE:**
>
> **Example 7 (A non-constructive proof)** Claim: among any three [integers](../chapters/divisibility.llms.md#def-integers), there are two that are both [even](../chapters/divisibility.llms.md#def-even-odd) or both [odd](../chapters/divisibility.llms.md#def-odd).
>
> Proof: each [integer](../chapters/divisibility.llms.md#def-integers) is even or odd. If at most one of the three integers were even, and at most one were odd, there would be at most two integers in all. So at least two of the three are even, or at least two are odd.
>
> This [proof](../chapters/direct-proof.llms.md#def-proof) is a [non-constructive proof](#def-nonconstructive-proof), since it does not say which two of the integers share their parity.

# 3 Disproof

> **NOTE:**
>
> **Exercise 4 (Prove or disprove)** Prove or disprove: for every real number $x$, if $x^2 > 1$, then $x > 1$.

> **NOTE:**
>
> *Solution 4*. The proposition is false. Take $x = -2$. Then $x^2 = 4 > 1$, but $x > 1$ is false. So $x = -2$ makes “if $x^2 > 1$, then $x > 1$” false ([Definition: Implies](../chapters/propositional-logic.llms.md#def-implies)), and so it is a counterexample ([Definition: Counterexample](../chapters/predicates-quantifiers.llms.md#def-counterexample)) to the proposition.

> **NOTE:**
>
> **Definition 3 (Disproof)** A **[disproof](https://en.wiktionary.org/wiki/disproof)** of a [proposition](../chapters/propositional-logic.llms.md#def-proposition) $P$ is a [proof](../chapters/direct-proof.llms.md#def-proof) of its [negation](../chapters/propositional-logic.llms.md#def-not), $\neg P$.

> **NOTE:**
>
> **Example 8 (No integer squares to two)** Claim to disprove: there is an integer $n$ with $n^2 = 2$.
>
> By [Theorem: De Morgan’s law for an existential quantifier](../chapters/equivalence-negation.llms.md#thm-negate-existential), its negation is “for every integer $n$, $n^2 \ne 2$”. We prove the negation by cases ([Definition: Proof by cases, proof by exhaustion](../chapters/direct-proof.llms.md#def-proof-by-cases)). Let $n$ be an integer.
>
> - If $n$ is $-1$, $0$ or $1$, then $n^2$ is $1$, $0$ or $1$, which is not $2$.
> - Otherwise $n \le -2$ or $n \ge 2$, so $\mathopen{}\left|n\right|\mathclose{} \ge 2$, and $n^2 = \mathopen{}\left|n\right|\mathclose{}^2 \ge 2^2 = 4$, so $n^2 \ne 2$.

[Figure 1](#fig-integer-squares) shows the two cases of [Example 8](#exm-no-integer-root-two) for the [integers](../chapters/divisibility.llms.md#def-integers) from $-3$ to $3$.

Show code

``` downlit
values <- data.frame(n = -3:3)
values$square <- values$n^2
values$side <- ifelse(values$square < 2, "Below 2", "Above 2")

ggplot2::ggplot(
  values,
  ggplot2::aes(x = n, y = square, fill = side, label = square)
) +
  ggplot2::geom_col(width = 0.6) +
  ggplot2::geom_hline(yintercept = 2, linetype = "dashed") +
  ggplot2::geom_text(vjust = -0.4, size = 3) +
  ggplot2::scale_fill_manual(
    values = c("Below 2" = "#56B4E9", "Above 2" = "#E69F00")
  ) +
  ggplot2::scale_x_continuous(
    breaks = values$n # check-unexplained-choices: allow
  ) +
  ggplot2::scale_y_continuous(
    expand = ggplot2::expansion(mult = c(0, 0.15))
  ) +
  ggplot2::labs(x = "Integer, n", y = "Square of n", fill = NULL) +
  ggplot2::theme_minimal(base_size = 10)
```

[![A bar chart of n squared for each integer n from -3 to 3: 9, 4, 1, 0, 1, 4 and 9. A dashed horizontal line marks the value 2. No bar ends on the line: the bars for -1, 0 and 1 end below it, and the bars for -3, -2, 2 and 3 end at 4 or above.](iff-existence-disproof_files/figure-html/integer-squares-plot-1.png)](iff-existence-disproof_files/figure-html/integer-squares-plot-1.png "Figure 1: The squares of the integers from -3 to 3, with a dashed line at 2. Every square is below 2 or at least 4.")

Figure 1: The squares of the [integers](../chapters/divisibility.llms.md#def-integers) from $-3$ to $3$, with a dashed line at $2$. Every square is below $2$ or at least $4$.

> **NOTE:**
>
> **Example 9 (A disproof)** Claim: every [prime](../chapters/contrapositive-contradiction.llms.md#def-prime) is [odd](../chapters/divisibility.llms.md#def-odd).
>
> [Disproof](#def-disproof): the [integer](../chapters/divisibility.llms.md#def-integers) $2$ is prime, and $2$ is not odd, since $2 = 2k + 1$ would need $k = 1/2$, which is not an integer. So there is a prime that is not odd, which is the [negation](../chapters/propositional-logic.llms.md#def-not) of the claim.
>
> This disproof gives a [counterexample](../chapters/predicates-quantifiers.llms.md#def-counterexample), $2$.

> **NOTE:**
>
> **Exercise 5 (An equation with a solution)** Prove or disprove: there are integers $m$ and $n$ with $6m + 4n = 2$.

> **NOTE:**
>
> *Solution 5*. The proposition is true. Take $m = 1$ and $n = -1$. Then $6m + 4n = 6 - 4 = 2$.

> **NOTE:**
>
> **Exercise 6 (An equation without a solution)** Prove or disprove: there are integers $m$ and $n$ with $6m + 4n = 3$.

> **NOTE:**
>
> *Solution 6*. The proposition is false. Applying [Theorem: De Morgan’s law for an existential quantifier](../chapters/equivalence-negation.llms.md#thm-negate-existential) to each of its two quantifiers in turn, its negation is “for all integers $m$ and $n$, $6m + 4n \ne 3$”, and we prove that. Let $m$ and $n$ be integers. Then $6m + 4n = 2(3m + 2n)$, and $3m + 2n$ is an integer ([Remark: Facts about integers used in proofs](../chapters/divisibility.llms.md#rem-integer-closure)), so $6m + 4n$ is even ([Definition: Even integer](../chapters/divisibility.llms.md#def-even-odd)). But $3 = 2 \cdot 1 + 1$ is odd ([Definition: Odd integer](../chapters/divisibility.llms.md#def-odd)), and no integer is both even and odd ([Remark: Facts about integers used in proofs](../chapters/divisibility.llms.md#rem-integer-closure)), so $6m + 4n \ne 3$.

> **NOTE:**
>
> - Richard Hammack’s [*Book of Proof*](https://richardhammack.github.io/BookOfProof/) covers [if-and-only-if](../chapters/propositional-logic.llms.md#def-iff) [proofs](../chapters/direct-proof.llms.md#def-proof) and existence proofs in Chapter 7. Its Section 7.4 compares constructive and non-constructive existence proofs. The book covers [disproof](#def-disproof) by [counterexample](../chapters/predicates-quantifiers.llms.md#def-counterexample) and by [contradiction](../chapters/contrapositive-contradiction.llms.md#def-proof-by-contradiction) in Chapter 9.

# Definitions on this page

- [Definition 1 (Constructive proof)](#def-constructive-proof)
- [Definition 2 (Non-constructive proof)](#def-nonconstructive-proof)
- [Definition 3 (Disproof)](#def-disproof)

# References

\[1\]

Wikipedia contributors, “Pentium FDIV bug — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Pentium_FDIV_bug>

\[2\]

L. Sangha, “Discrete math (full course), math 51, santa clara university.” YouTube playlist, 2024. Available: <https://www.youtube.com/playlist?list=PLShth7hrtLHOsT1pv0cvxP00rq1m6vETw>

\[3\]

Wikipedia contributors, “Constructive proof — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Constructive_proof>

Back to top
