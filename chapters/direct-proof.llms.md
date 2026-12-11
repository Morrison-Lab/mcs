# Inference and Direct Proof

Code

What follows from what, and how to write it down

Published

Last modified: 2026-12-11 00:28:06 (PST)

> **NOTE:**
>
> Adapted from Kameron Decker Harris’s Fall 2026 lecture notes “Logic 4, Proofs Intro, Direct Proof”, which are typed transcriptions of Scott Wehrwein’s Spring 2025 handwritten lecture notes. The rules of inference, the definition of “divides”, the observation that a definition’s “if” means “if and only if”, the template for a direct proof, and the ideas of proof by cases and “without loss of generality” come from those notes. The divisibility form of congruence modulo $n$, and the point that congruence is not the mod operator, come from the same authors’ “Contrapositive Proof” lecture notes. The exercises are new.

> **NOTE:**
>
> **Exercise 1 (A safer middle index)** The [binary search](https://en.wikipedia.org/wiki/Binary_search_algorithm) in [Java](https://en.wikipedia.org/wiki/Java_(programming_language))’s standard library, [`Arrays.binarySearch`](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/util/Arrays.html#binarySearch(int%5B%5D,int)), used to compute the middle of a range with `mid = (low + high) / 2`. When `low` and `high` are both large, the sum `low + high` is larger than the largest [`int`](https://docs.oracle.com/javase/tutorial/java/nutsandbolts/datatypes.html), $2^{31} - 1$. The sum then [wraps around](https://en.wikipedia.org/wiki/Integer_overflow) to a negative number, and the search fails with an error ([Bloch 2006](#ref-bloch2006binarysearch)). The fix computes `mid = low + (high - low) / 2`. Here [`/`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._%2F%29%29 "/ in the Racket documentation") divides and [rounds the result down](../chapters/loop-invariants.llms.md#def-floor) to an [integer](#def-integers). Let `low` and `high` be [non-negative integers](../chapters/sets.llms.md#def-nonnegative-integers) with $\text{low} \le \text{high}$. Is `mid` always in the [interval](../chapters/sets.llms.md#def-closed-interval) $[\text{low}, \text{high}]$?

> **NOTE:**
>
> *Solution 1*. Yes. Let $d = \text{high} - \text{low}$, so $d \ge 0$. Dividing $d$ by 2 and rounding down gives an integer $h$ with $h \in [0, d]$. Adding `low` to $h$ and to each end of that interval gives $\text{low} + h \in [\text{low}, \text{low} + d]$. Here $\text{low} + h$ is `mid`, and $\text{low} + d$ is `high`. So $\text{mid} \in [\text{low}, \text{high}]$.
>
> No test could check every pair of integers, but the argument covers all of them at once. It starts from what is assumed: `low` and `high` are non-negative integers, and $\text{low} \le \text{high}$. Each step follows from the one before it, until the argument reaches the claim. An argument of that shape is a [direct proof](#def-direct-proof), defined in the [Direct proof](#sec-direct-proof) section below.

# 1 Rules of inference

> **NOTE:**
>
> **Exercise 2 (Which conclusions are safe?)** Let $P$ be “the tests pass”, $Q$ be “the build is deployed” and $R$ be “the build is rolled back”. Each argument below lists some propositions, then “so”, then one more proposition. For each argument, decide whether the proposition after “so” must be true whenever all of the propositions before it are true.
>
> 1.  $P \Rightarrow Q$ and $P$, so $Q$.
> 2.  $P \Rightarrow Q$ and $Q$, so $P$.
> 3.  $P \Rightarrow Q$ and $\neg Q$, so $\neg P$.
> 4.  $P \lor R$ and $\neg R$, so $P$.

> **NOTE:**
>
> *Solution 2*.
>
> 1.  Yes. $P \Rightarrow Q$ is false when $P$ is true and $Q$ is false ([Definition: Implies](../chapters/propositional-logic.llms.md#def-implies)), so if $P \Rightarrow Q$ and $P$ are both true, $Q$ is true.
> 2.  No. If the tests fail but someone deploys the build by hand, $P$ is false and $Q$ is true. Then $P \Rightarrow Q$ and $Q$ are both true, and $P$ is false.
> 3.  Yes. $\neg Q$ is true, so $Q$ is false ([Definition: Not](../chapters/propositional-logic.llms.md#def-not)). If $P$ were true, $P \Rightarrow Q$ would be false, so $P$ is false and $\neg P$ is true.
> 4.  Yes. $\neg R$ is true, so $R$ is false ([Definition: Not](../chapters/propositional-logic.llms.md#def-not)). $P \lor R$ is true only if $P$ or $R$ is true ([Definition: Or](../chapters/propositional-logic.llms.md#def-or)), so $P$ is true.

> **NOTE:**
>
> **Definition 1 (Logical argument)** A **[logical argument](https://en.wikipedia.org/wiki/Logical_argument)** is a list of [propositions](../chapters/propositional-logic.llms.md#def-proposition) $P_1, \ldots, P_n$ together with one more [proposition](../chapters/propositional-logic.llms.md#def-proposition) $Q$. We write it as $P_1, \ldots, P_n \therefore Q$, with $Q$ last; the symbol $\therefore$ reads “so” or “therefore”.

> **NOTE:**
>
> **Example 1 (A logical argument)**  
>
> Let $P_1$, $P_2$ and $Q$ be these [propositions](../chapters/propositional-logic.llms.md#def-proposition):
>
> - $P_1$: “if $n$ is [even](#def-even-odd), then $n^2$ is even”;
> - $P_2$: “$n$ is even”;
> - $Q$: “$n^2$ is even”.
>
> Then $P_1, P_2 \therefore Q$ is a [logical argument](#def-logical-argument). In words, it reads: “If $n$ is even, then $n^2$ is even. $n$ is even. So $n^2$ is even.”

> **NOTE:**
>
> **Definition 2 (Premise)** The **premises** of a [logical argument](#def-logical-argument) $P_1, \ldots, P_n \therefore Q$ are the [propositions](../chapters/propositional-logic.llms.md#def-proposition) $P_1, \ldots, P_n$.

> **NOTE:**
>
> **Example 2 (The premises of an argument)**  
>
> The [premises](#def-premise) of the [logical argument](#def-logical-argument) $P_1, P_2 \therefore Q$ of [Example 1](#exm-logical-argument) are $P_1$, “if $n$ is [even](#def-even-odd), then $n^2$ is even”, and $P_2$, “$n$ is even”.

> **NOTE:**
>
> **Definition 3 (Conclusion)** The **[conclusion](https://en.wiktionary.org/wiki/conclusion)** of a [logical argument](#def-logical-argument) $P_1, \ldots, P_n \therefore Q$ is the [proposition](../chapters/propositional-logic.llms.md#def-proposition) $Q$.

> **NOTE:**
>
> **Example 3 (The conclusion of an argument)**  
>
> The [conclusion](#def-conclusion) of the [logical argument](#def-logical-argument) $P_1, P_2 \therefore Q$ of [Example 1](#exm-logical-argument) is $Q$, “$n^2$ is [even](#def-even-odd)”.

> **NOTE:**
>
> *Remark 1* (The conclusion need not come last in English). Only the symbolic form $P_1, \ldots, P_n \therefore Q$ puts the [conclusion](#def-conclusion) last. English often states the conclusion first and the [premises](#def-premise) after “because”. For example, the [logical argument](#def-logical-argument) $P_1, P_2 \therefore Q$ of [Example 1](#exm-logical-argument) can be written “$n^2$ is [even](#def-even-odd), because if $n$ is even, then $n^2$ is even, and $n$ is even.”

> **NOTE:**
>
> *Remark 2* (Two uses of “premise” and “conclusion”). The premise and conclusion of a conditional $P \Rightarrow Q$ ([Remark: Names for the parts, and other notation](../chapters/propositional-logic.llms.md#rem-implies-terms)) are its parts $P$ and $Q$. The premises and conclusion of an [argument](#def-logical-argument) are whole propositions: in argument 1 of [Exercise 2](#exr-valid-arguments), the premises are $P \Rightarrow Q$ and $P$, and the conclusion is $Q$.

> **NOTE:**
>
> **Definition 4 (Logical entailment, logical consequence, deductive consequence)** Propositions or predicates $P_1, \ldots, P_n$ ([Definition: Proposition, statement](../chapters/propositional-logic.llms.md#def-proposition), [Definition: Predicate](../chapters/propositional-logic.llms.md#def-predicate)) **logically entail** ([Wikipedia contributors 2026h](#ref-wikipedia_logical_consequence)) a proposition or predicate $Q$ when every choice of values for their variables that makes all of $P_1, \ldots, P_n$ true also makes $Q$ true. Then $Q$ is a **[logical consequence](https://en.wikipedia.org/wiki/Logical_consequence)**, or **[deductive](https://en.wiktionary.org/wiki/deductive) [consequence](https://en.wiktionary.org/wiki/consequence)**, of $P_1, \ldots, P_n$.

> **NOTE:**
>
> **Example 4 (Entailment in the deployment arguments)** In [Exercise 2](#exr-valid-arguments), the premises of [arguments](#def-logical-argument) 1, 3 and 4 logically entail their conclusions ([Definition 4](#def-logical-entailment)). The premises of argument 2 do not: the values $P$ false and $Q$ true make both premises true and the conclusion false.

> **NOTE:**
>
> **Example 5 (Entailment, and its failure)** Let $x$ be an [integer](#def-integers).
>
> - “$x = 2$” entails “$x^2 = 4$”: the only value that makes “$x = 2$” true is $x = 2$, and $2^2 = 4$.
> - “$x > 3$” and “$x < 5$” together entail “$x = 4$”: $4$ is the only integer greater than $3$ and less than $5$.
> - “$x^2 = 4$” does not entail “$x = 2$”: the value $x = -2$ makes “$x^2 = 4$” true, since $(-2)^2 = 4$, but makes “$x = 2$” false.

> **NOTE:**
>
> *Remark 3* (Symbols for entailment). We can use any of:
>
> - $\therefore$ (`\therefore` in LaTeX),
> - $\Rightarrow$ (`\Rightarrow`),
> - $\models$ (`\models`)
>
> to denote [logical entailment](#def-logical-entailment). $\Rightarrow$ also writes the connective [“implies”](../chapters/propositional-logic.llms.md#def-implies); $P$ entails $Q$ exactly when $P \Rightarrow Q$ is true for every choice of values for the variables in $P$ and $Q$.
>
> Let’s save $\rightarrow$ (`\rightarrow`) for [convergence](https://morrison-lab.github.io/mds/algebra-polynomials.html#def-convergent-sequence) results.

> **NOTE:**
>
> **Definition 5 (Rule of inference)** A **[rule of inference](https://en.wikipedia.org/wiki/Rule_of_inference)** is a pattern of [logical argument](#def-logical-argument), written with [propositions](../chapters/propositional-logic.llms.md#def-proposition) $P, Q, \ldots$ as placeholders, whose [premises](#def-premise) [logically entail](#def-logical-entailment) its [conclusion](#def-conclusion) whatever propositions are put in place of $P, Q, \ldots$. It is written with its premises above a line and its conclusion below:
>
> $$\frac{P_1, \ldots, P_n}{Q}.$$

> **NOTE:**
>
> **Example 6 (Modus ponens)** Argument 1 of [Exercise 2](#exr-valid-arguments) follows the pattern $$\frac{P \Rightarrow Q, \quad P}{Q},$$ called modus ponens. It is a rule of inference ([Definition 5](#def-rule-of-inference)): by [Solution 2](#sol-valid-arguments), its premises entail its conclusion for any propositions $P$ and $Q$, not only for tests and builds.

> **NOTE:**
>
> **Example 7 (A pattern that is not a rule of inference)**  
>
> The pattern
>
> $$\frac{P \Rightarrow Q, \quad Q}{P}$$
>
> is not a [rule of inference](#def-rule-of-inference). In the row of the [truth table](../chapters/propositional-logic.llms.md#def-truth-table) where $P$ is false and $Q$ is true, both [premises](#def-premise) are true, by the definition of [implies](../chapters/propositional-logic.llms.md#def-implies), but the [conclusion](#def-conclusion) $P$ is false. For example, “if $n = 2$, then $n$ is [even](#def-even-odd)” and “$n$ is even” are both true for $n = 4$, but “$n = 2$” is false.

> **NOTE:**
>
> **Theorem 1 (Common rules of inference)** For propositions $P$ and $Q$, each of the following is a rule of inference ([Definition 5](#def-rule-of-inference)):
>
> 1.  modus ponens: $$\frac{P \Rightarrow Q, \quad P}{Q}$$
> 2.  modus tollens: $$\frac{P \Rightarrow Q, \quad \neg Q}{\neg P}$$
> 3.  disjunctive syllogism: $$\frac{P \lor Q, \quad \neg P}{Q}$$
> 4.  simplification: $$\frac{P \land Q}{P}$$
> 5.  conjunction: $$\frac{P, \quad Q}{P \land Q}$$
> 6.  addition: $$\frac{P}{P \lor Q}$$

> **NOTE:**
>
> *Proof*. For each rule, suppose every premise is true, and show that the conclusion is true.
>
> 1.  $P \Rightarrow Q$ is false when $P$ is true and $Q$ is false ([Definition: Implies](../chapters/propositional-logic.llms.md#def-implies)). $P$ is true and $P \Rightarrow Q$ is true, so $Q$ is not false.
> 2.  $\neg Q$ is true, so $Q$ is false ([Definition: Not](../chapters/propositional-logic.llms.md#def-not)). If $P$ were true, $P \Rightarrow Q$ would be false, so $P$ is false and $\neg P$ is true.
> 3.  $\neg P$ is true, so $P$ is false. $P \lor Q$ is true only if $P$ or $Q$ is true ([Definition: Or](../chapters/propositional-logic.llms.md#def-or)), so $Q$ is true.
> 4.  $P \land Q$ is true only if both $P$ and $Q$ are true ([Definition: And](../chapters/propositional-logic.llms.md#def-and)), so $P$ is true.
> 5.  $P$ and $Q$ are both true, so $P \land Q$ is true ([Definition: And](../chapters/propositional-logic.llms.md#def-and)).
> 6.  $P$ is true, so $P \lor Q$ is true ([Definition: Or](../chapters/propositional-logic.llms.md#def-or)).

> **NOTE:**
>
> **Example 8 (Modus tollens on a slow page)** “If the cache is warm, then the page loads in under a second” and “the page did not load in under a second” together give “the cache is not warm”, by modus tollens ([Theorem 1](#thm-inference-rules)).

> **NOTE:**
>
> **Theorem 2 (Modus ponens)** For [propositions](../chapters/propositional-logic.llms.md#def-proposition) $P$ and $Q$, this is a [rule of inference](#def-rule-of-inference):
>
> $$\frac{P \Rightarrow Q, \quad P}{Q}$$

> **NOTE:**
>
> *Proof*. By the definition of [implies](../chapters/propositional-logic.llms.md#def-implies), $P \Rightarrow Q$ is false only when $P$ is true and $Q$ is false. Both [premises](#def-premise) are true, so $P$ is true and $P \Rightarrow Q$ is true. So $Q$ is not false, and the [conclusion](#def-conclusion) $Q$ is true.

> **NOTE:**
>
> **Theorem 3 (Modus tollens)** For [propositions](../chapters/propositional-logic.llms.md#def-proposition) $P$ and $Q$, this is a [rule of inference](#def-rule-of-inference):
>
> $$\frac{P \Rightarrow Q, \quad \neg Q}{\neg P}$$

> **NOTE:**
>
> *Proof*. Suppose both [premises](#def-premise) are true. By the definition of [not](../chapters/propositional-logic.llms.md#def-not), $Q$ is false. By the definition of [implies](../chapters/propositional-logic.llms.md#def-implies), a true $P \Rightarrow Q$ with a false $Q$ needs a false $P$. So $P$ is false, and the [conclusion](#def-conclusion) $\neg P$ is true.

> **NOTE:**
>
> **Theorem 4 (Disjunctive syllogism)** For [propositions](../chapters/propositional-logic.llms.md#def-proposition) $P$ and $Q$, this is a [rule of inference](#def-rule-of-inference):
>
> $$\frac{P \lor Q, \quad \neg P}{Q}$$

> **NOTE:**
>
> *Proof*. Suppose both [premises](#def-premise) are true. By the definition of [not](../chapters/propositional-logic.llms.md#def-not), $P$ is false. By the definition of [or](../chapters/propositional-logic.llms.md#def-or), $P \lor Q$ is true only if $P$ is true or $Q$ is true. So the [conclusion](#def-conclusion) $Q$ is true.

> **NOTE:**
>
> **Theorem 5 (Addition)** For [propositions](../chapters/propositional-logic.llms.md#def-proposition) $P$ and $Q$, this is a [rule of inference](#def-rule-of-inference):
>
> $$\frac{P}{P \lor Q}$$

> **NOTE:**
>
> *Proof*. Suppose the [premise](#def-premise) is true. By the definition of [or](../chapters/propositional-logic.llms.md#def-or), $P \lor Q$ is true when $P$ is true. So the [conclusion](#def-conclusion) $P \lor Q$ is true.

> **NOTE:**
>
> **Theorem 6 (Simplification)** For [propositions](../chapters/propositional-logic.llms.md#def-proposition) $P$ and $Q$, this is a [rule of inference](#def-rule-of-inference):
>
> $$\frac{P \land Q}{P}$$

> **NOTE:**
>
> *Proof*. Suppose the [premise](#def-premise) is true. By the definition of [and](../chapters/propositional-logic.llms.md#def-and), $P \land Q$ is true only if $P$ and $Q$ are both true. So the [conclusion](#def-conclusion) $P$ is true.

> **NOTE:**
>
> **Theorem 7 (Conjunction)** For [propositions](../chapters/propositional-logic.llms.md#def-proposition) $P$ and $Q$, this is a [rule of inference](#def-rule-of-inference):
>
> $$\frac{P, \quad Q}{P \land Q}$$

> **NOTE:**
>
> *Proof*. Suppose both [premises](#def-premise) are true. By the definition of [and](../chapters/propositional-logic.llms.md#def-and), $P \land Q$ is true when $P$ and $Q$ are both true. So the [conclusion](#def-conclusion) $P \land Q$ is true.

> **NOTE:**
>
> **Example 9 (Chaining rules of inference)**  
>
> Suppose these three [premises](#def-premise) are true:
>
> - “if it rains, then the game is cancelled”;
> - “if the game is cancelled, then we go to the museum”;
> - “we do not go to the museum”.
>
> By [modus tollens](#thm-modus-tollens) on the second and third premises, “the game is not cancelled” is true. By modus tollens again, on the first [premise](#def-premise) and the fact derived from them, “it does not rain” is true. So the [conclusion](#def-conclusion) “it does not rain” follows from the premises.

> **NOTE:**
>
> *Remark 4* (Two arguments that are not rules of inference). Argument 2 of [Exercise 2](#exr-valid-arguments), $$\frac{P \Rightarrow Q, \quad Q}{P},$$ is called affirming the consequent, since it concludes $P$ from the consequent $Q$ of $P \Rightarrow Q$ ([Remark: Names for the parts, and other notation](../chapters/propositional-logic.llms.md#rem-implies-terms)). It is not a rule of inference ([Definition 5](#def-rule-of-inference)): $P$ false and $Q$ true make its premises true and its conclusion false.
>
> Denying the antecedent, $$\frac{P \Rightarrow Q, \quad \neg P}{\neg Q},$$ fails for the same values of $P$ and $Q$. Both read like modus ponens or modus tollens ([Theorem 1](#thm-inference-rules)), which is why they are common mistakes.

# 2 Even, odd, divisible and congruent

> **NOTE:**
>
> **Exercise 3 (Two times something, plus maybe one)** Write each of $14$, $15$, $-7$ and $0$ as $2k$ or as $2k + 1$, for an integer $k$.

> **NOTE:**
>
> *Solution 3*.
>
> - $14 = 2 \cdot 7$.
> - $15 = 2 \cdot 7 + 1$.
> - $-7 = 2 \cdot (-4) + 1$.
> - $0 = 2 \cdot 0$.

> **NOTE:**
>
> **Definition 6 (Integers)** The **[integers](https://en.wiktionary.org/wiki/integers)** ([Wikipedia contributors 2026f](#ref-wikipedia_integer)) are the whole numbers, together with their negatives and $0$:
>
> $$\mathbb{Z} \stackrel{\text{def}}{=}\mathopen{}\left\{\ldots, -3, -2, -1, 0, 1, 2, 3, \ldots\right\}\mathclose{}$$
>
> An **integer** is an element of $\mathbb{Z}$.

> **NOTE:**
>
> **Definition 7 (Positive integers)** The integers ([Definition 6](#def-integers)) greater than $0$ are the **[positive integers](https://en.wikipedia.org/wiki/Positive_integers)**.

> **NOTE:**
>
> **Definition 8 (Negative integers)** The integers ([Definition 6](#def-integers)) less than $0$ are the **[negative integers](https://en.wikipedia.org/wiki/Negative_integers)**.

> **NOTE:**
>
> **Example 10 (Integers and non-integers)**  
>
> - $-7$, $0$, and $12$ are integers.
> - $\frac{1}{2}$ and $-2.5$ are not integers.
> - $\frac{6}{3}$ is an integer, because $\frac{6}{3} = 2$.

> **NOTE:**
>
> **Definition 9 (Inequality)** An **[inequality](https://en.wiktionary.org/wiki/inequality)** is a proposition ([Definition: Proposition, statement](../chapters/propositional-logic.llms.md#def-proposition)) or a predicate ([Definition: Predicate](../chapters/propositional-logic.llms.md#def-predicate)) that compares two expressions $a$ and $b$ whose values are [real numbers](../chapters/sets.llms.md#def-real-numbers), in one of the forms:
>
> - $a < b$ (“$a$ is less than $b$”);
> - $a \le b$ (“$a$ is less than or equal to $b$”);
> - $a > b$ (“$a$ is greater than $b$”);
> - $a \ge b$ (“$a$ is greater than or equal to $b$”).

> **NOTE:**
>
> **Example 11 (Inequalities)**  
>
> - “$3 < 5$” is an inequality, and it is true.
> - “$5 \le 3$” is an inequality, and it is false.
> - “$x \ge 2$” is an inequality and a predicate: it is true when $x = 2$ and false when $x = 1$.
> - “$x = 2$” is not an inequality: it is an equality.

> **NOTE:**
>
> **Definition 10 (Even integer)** An integer ([Definition 6](#def-integers)) $n$ is **even** ([Wikipedia contributors 2026k](#ref-wikipedia_parity_mathematics)) if $n = 2k$ for some integer $k$.

> **NOTE:**
>
> **Definition 11 (Odd integer)** An integer ([Definition 6](#def-integers)) $n$ is **odd** ([Wikipedia contributors 2026k](#ref-wikipedia_parity_mathematics)) if $n = 2k + 1$ for some integer $k$.

> **NOTE:**
>
> **Example 12 (Even and odd integers)**  
>
> - $6$ is even, because $6 = 2 \cdot 3$.
> - $0$ is even, because $0 = 2 \cdot 0$.
> - $-3$ is odd, because $-3 = 2 \cdot(-2) + 1$.
> - $7$ is odd, because $7 = 2 \cdot 3 + 1$.
> - $2.5$ is neither even nor odd, because it is not an integer.

> **NOTE:**
>
> *Remark 5* (Facts about integers used without proof). These notes use two facts about the integers ([Definition 6](#def-integers)) without proving them:
>
> - the sum, difference and product of two integers are integers;
> - every integer is even or odd ([Definition 10](#def-even-odd), [Definition 11](#def-odd)), and none is both.

> **NOTE:**
>
> *Remark 6* (A definition’s “if” means “if and only if”). [Definition 10](#def-even-odd) says that $n$ is even “if” $n = 2k$ for some integer $k$, but it means “if and only if” ([Definition: If and only if](../chapters/propositional-logic.llms.md#def-iff)): an integer is even exactly when it can be written as $2k$. So a proof can use a definition in both directions: to show that $n$ is even, write $n$ as $2k$; and from “$n$ is even”, conclude that $n = 2k$ for some integer $k$.

> **NOTE:**
>
> **Definition 12 (Divides)** Let $a$ and $b$ each be an [integer](#def-integers). We say that $a$ **[divides](https://en.wiktionary.org/wiki/divides)** $b$, written $a \mid b$, if $b = a c$ for some integer $c$. When $a$ does not divide $b$, we write $a \nmid b$.

> **NOTE:**
>
> **Example 13 (Divisors and non-divisors)**  
>
> - $3$ [divides](#def-divides) $12$, $3 \mid 12$, because $12 = 3 \cdot 4$ and $4$ is an [integer](#def-integers).
> - $-2 \mid 6$, because $6 = (-2) \cdot (-3)$.
> - $3 \nmid 13$: $3 c$ increases with $c$, $3 \cdot 4 = 12$ and $3 \cdot 5 = 15$, and there is no integer between $4$ and $5$, so no integer $c$ gives $3 c = 13$.
> - Every integer $a$ [divides](#def-divides) $0$, because $0 = a \cdot 0$.
> - $0$ [divides](#def-divides) only $0$, because $0 \cdot c = 0$ for every integer $c$.

> **NOTE:**
>
> *Remark 7* (Divisibility in Racket). For a nonzero integer `a`, Racket’s [`(remainder b a)`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._remainder%29%29 "remainder in the Racket documentation") returns `0` exactly when $a \mid b$ ([Definition 12](#def-divides)), so [`(zero? (remainder b a))`](https://docs.racket-lang.org/reference/number-types.html#%28def._%28%28quote._~23~25kernel%29._zero~3f%29%29 "zero? in the Racket documentation") tests divisibility. [`(zero? (remainder 12 3))`](https://docs.racket-lang.org/reference/number-types.html#%28def._%28%28quote._~23~25kernel%29._zero~3f%29%29 "zero? in the Racket documentation") returns `#t` and [`(zero? (remainder 13 3))`](https://docs.racket-lang.org/reference/number-types.html#%28def._%28%28quote._~23~25kernel%29._zero~3f%29%29 "zero? in the Racket documentation") returns `#f`, as in [Example 13](#exm-divides). [`(remainder 12 0)`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._remainder%29%29 "remainder in the Racket documentation") raises an error, so a Racket test of $a \mid b$ has to handle $a = 0$ on its own.

> **NOTE:**
>
> **Exercise 4 (Differences divisible by five)** For each integer $a$ in the list $23$, $38$, $50$, $-7$, compute $a - 8$, and decide whether $5 \mid (a - 8)$ ([Definition 12](#def-divides)).

> **NOTE:**
>
> *Solution 4*.
>
> - $23 - 8 = 15 = 5 \cdot 3$, so $5 \mid (23 - 8)$.
> - $38 - 8 = 30 = 5 \cdot 6$, so $5 \mid (38 - 8)$.
> - $50 - 8 = 42$. Since $5 \cdot 8 = 40 < 42 < 45 = 5 \cdot 9$, no integer $c$ has $5c = 42$, so $5 \nmid (50 - 8)$.
> - $-7 - 8 = -15 = 5 \cdot(-3)$, so $5 \mid (-7 - 8)$.

> **NOTE:**
>
> **Theorem 8 (Each integer is** $a = q n + r$ for exactly one pair of integers $q$ and $r \in {\mathopen{}\left\{0, \ldots, n - 1\right\}\mathclose{}}$) Let $a$ be an [integer](#def-integers), and let $n$ be a [positive integer](#def-positive-integer). Then there is exactly one pair of integers $q$ and $r$ with
>
> $$a = q n + r
> \quad \text{and} \quad
> r \in {\mathopen{}\left\{0, 1, \ldots, n - 1\right\}\mathclose{}}
> \tag{1}$$
>
> ([Wikipedia contributors 2026c](#ref-wikipedia_euclidean_division)).

> **NOTE:**
>
> **Definition 13 (Remainder,** $a \bmod n$) Let $a$ be an [integer](#def-integers), and let $n$ be a [positive integer](#def-positive-integer). The **remainder of** $a$ modulo $n$, written $a \bmod n$ ([Wikipedia contributors 2026c](#ref-wikipedia_euclidean_division)), is the one integer $r \in {\mathopen{}\left\{0, 1, \ldots, n - 1\right\}\mathclose{}}$ with $a = q n + r$ for some integer $q$, which exists and is unique by [Theorem 8](#thm-quotient-remainder). That integer $q$ is called the quotient of $a$ divided by $n$.

> **NOTE:**
>
> **Example 14 (Remainders modulo** $5$)  
>
> - $17 = 3 \cdot 5 + 2$ and $2 \in {\mathopen{}\left\{0, 1, \ldots, 4\right\}\mathclose{}}$, so $17 \bmod 5 = 2$ ([remainder](#def-remainder)).
> - $-7 = (-2) \cdot 5 + 3$ and $3 \in {\mathopen{}\left\{0, 1, \ldots, 4\right\}\mathclose{}}$, so $-7 \bmod 5 = 3$. Writing $-7 = (-1) \cdot 5 + (-2)$ does not give the remainder, because $-2 < 0$.

> **NOTE:**
>
> **Definition 14 (Congruence modulo** $n$) Let $a$ and $b$ be [integers](#def-integers), and let $n$ be a [positive integer](#def-positive-integer). We say that $a$ is **congruent to** $b$ modulo $n$, written $a \equiv b \pmod{n}$, if $a$ and $b$ have the same [remainder](#def-remainder) modulo $n$, that is, if $a \bmod n = b \bmod n$ ([Wikipedia contributors 2026j](#ref-wikipedia_modular_arithmetic)). When $a$ is not congruent to $b$ modulo $n$, we write $a \not\equiv b \pmod{n}$.

> **NOTE:**
>
> **Example 15 (Clock arithmetic)**  
>
> - $17$ is [congruent to](#def-congruence) $5$ modulo $12$, $17 \equiv 5 \pmod{12}$, because $17 = 1 \cdot 12 + 5$ and $5 = 0 \cdot 12 + 5$, so $17 \bmod 12 = 5 = 5 \bmod 12$ ([remainder](#def-remainder)). On a 12-hour clock, hour 17 is 5 o’clock.
> - $17 \not\equiv 4 \pmod{12}$, because $17 \bmod 12 = 5$ and $4 \bmod 12 = 4$.

> **NOTE:**
>
> **Theorem 9 (Two integers are congruent modulo** $n$ exactly when $n \mid (a - b)$) Let $a$ and $b$ be [integers](#def-integers), and let $n$ be a [positive integer](#def-positive-integer). Then $a$ is [congruent](#def-congruence) to $b$ modulo $n$ exactly when $n$ [divides](#def-divides) $a - b$ ([Wikipedia contributors 2026j](#ref-wikipedia_modular_arithmetic)):
>
> $$\mathopen{}\left(a \equiv b \pmod{n}\right)\mathclose{}
> \iff
> \mathopen{}\left(n \mid (a - b)\right)\mathclose{}.
> \tag{2}$$

> **NOTE:**
>
> *Proof*. By [Theorem 8](#thm-quotient-remainder), $a = q n + r$ and $b = q' n + r'$ for some integers $q$ and $q'$, where $r = a \bmod n$ and $r' = b \bmod n$ ([Definition 13](#def-remainder)), so $r$ and $r'$ are both in ${\mathopen{}\left\{0, 1, \ldots, n - 1\right\}\mathclose{}}$.
>
> Suppose first that $a \equiv b \pmod{n}$, so $r = r'$ by the [definition of congruence](#def-congruence). Then
>
> $$\begin{aligned}
> a - b
> &= (q n + r) - (q' n + r')
> && \text{(substitute for } a \text{ and } b \text{)}
> \\&= (q - q') n + (r - r')
> && \text{(regroup)}
> \\&= (q - q') n.
> && \text{(} r = r' \text{)}
> \end{aligned}
> \tag{3}$$
>
> Since $q - q'$ is an integer ([Remark 5](#rem-integer-closure)), $n \mid (a - b)$ ([Definition 12](#def-divides)).
>
> Suppose instead that $n \mid (a - b)$, so $a - b = k n$ for some integer $k$ ([Definition 12](#def-divides)). Then
>
> $$\begin{aligned}
> b
> &= a - k n
> && \text{(solve } a - b = k n \text{ for } b \text{)}
> \\&= (q n + r) - k n
> && \text{(substitute for } a \text{)}
> \\&= (q - k) n + r.
> && \text{(regroup)}
> \end{aligned}
> \tag{4}$$
>
> Since $q - k$ is an integer and $r \in {\mathopen{}\left\{0, 1, \ldots, n - 1\right\}\mathclose{}}$, the pair $q - k$ and $r$ satisfies [Equation 1](#eq-quotient-remainder) for $b$. That pair is unique by [Theorem 8](#thm-quotient-remainder), so $r' = r$, and $a \equiv b \pmod{n}$.

> **NOTE:**
>
> **Example 16 (Congruences to** $8$ modulo $5$) By [Solution 4](#sol-minus-eight) and [Theorem 9](#thm-congruence-divides), $23$, $38$ and $-7$ are [congruent](#def-congruence) to $8$ modulo $5$, $23 \equiv 8 \pmod{5}$, $38 \equiv 8 \pmod{5}$ and $-7 \equiv 8 \pmod{5}$, but $50 \not\equiv 8 \pmod{5}$.

> **NOTE:**
>
> *Remark 8* (Two meanings of $\equiv$, and the mod operator). The symbol $\equiv$ also means [logical equivalence](../chapters/equivalence-negation.llms.md#def-logically-equivalent). The “$(\operatorname{mod} n)$” after it says which meaning is in use: $23 \equiv 8 \pmod{5}$ is a statement about two integers, and $P \equiv Q$ is a statement about two propositions.
>
> [Congruence](#def-congruence) compares two [remainders](#def-remainder), and the mod operator of a programming language computes one remainder, so congruence and the mod operator differ. In Racket, [`(modulo 23 5)`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._modulo%29%29 "modulo in the Racket documentation") is the number $3$, which is $23 \bmod 5$, while $23 \equiv 8 \pmod{5}$ is a [proposition](../chapters/propositional-logic.llms.md#def-proposition), which is true or false.

# 3 Direct proof

> **NOTE:**
>
> **Exercise 5 (An odd input)** Show that if $n$ is an odd integer, then $3 n + 5$ is even.
>
> > **TIP:**
> >
> > What does [Definition 11](#def-odd) let you write in place of $n$?

> **NOTE:**
>
> *Solution 5*. Suppose $n$ is an odd integer. By [Definition 11](#def-odd), $n = 2 k + 1$ for some integer $k$. Then $$3 n + 5 = 3 (2 k + 1) + 5 = 6 k + 3 + 5 = 6 k + 8 = 2 (3 k + 4).$$ Since $3 k + 4$ is an integer ([Remark 5](#rem-integer-closure)), $3 n + 5$ is even, by [Definition 10](#def-even-odd).

> **NOTE:**
>
> **Definition 15 (Definition)** A **[definition](https://en.wiktionary.org/wiki/definition)** states what a term means, by giving a condition that an object satisfies exactly when the term applies to it.

> **NOTE:**
>
> *Remark 9* (“If” in a definition means “if and only if”). A definition ([Definition 15](#def-definition)) is usually written with “if”, as in “an integer $n$ is even if $n = 2k$ for some integer $k$” ([Definition 10](#def-even-odd)). In a definition, that “if” is read as “[if and only if](../chapters/propositional-logic.llms.md#def-iff)”: an integer that is not of the form $2k$ is not even.

> **NOTE:**
>
> **Definition 16 (Axiom)** An **[axiom](https://en.wiktionary.org/wiki/axiom)** is a proposition ([Definition: Proposition, statement](../chapters/propositional-logic.llms.md#def-proposition)) that is accepted without proof, as a starting point for proofs.

> **NOTE:**
>
> **Example 17 (Facts about integers as axioms)** These notes treat the facts about integers in [Remark 5](#rem-integer-closure) as axioms ([Definition 16](#def-axiom)). For example, a proof here may use “the sum of two integers is an integer” as a step without proving it. Courses on the foundations of mathematics prove these facts from more basic axioms.

> **NOTE:**
>
> **Definition 17 (Proof)** A **[proof](https://en.wiktionary.org/wiki/proof)** ([Wikipedia contributors 2026i](#ref-wikipedia_mathematical_proof)) of a proposition ([Definition: Proposition, statement](../chapters/propositional-logic.llms.md#def-proposition)) is a finite list of statements that ends with that proposition, in which each statement is
>
> - an assumption,
> - an axiom ([Definition 16](#def-axiom)),
> - a definition ([Definition 15](#def-definition)),
> - a previously proved result, or
> - a consequence of earlier statements in the list, by one rule of logic or algebra.

> **NOTE:**
>
> **Example 18 (A proof, statement by statement)** [Solution 5](#sol-odd-linear) is a proof ([Definition 17](#def-proof)) of “$3 n + 5$ is even” in which “$n$ is an odd integer” is an assumption. Its statements are:
>
> - the assumption: $n$ is an odd integer;
> - a definition: $n = 2 k + 1$ for some integer $k$, by [Definition 11](#def-odd);
> - consequences by algebra: $3 n + 5 = 6 k + 8 = 2 (3 k + 4)$;
> - a definition: $3 n + 5$ is even, by [Definition 10](#def-even-odd), since $3 k + 4$ is an integer.

> **NOTE:**
>
> **Example 19 (The sum of two even integers is even)** Let $a$ and $b$ be even integers ([definition](#def-even-odd)). Then $a = 2j$ and $b = 2k$ for some integers $j$ and $k$, and
>
> $$\begin{aligned}
> a + b
> &= 2j + 2k
> && \text{(substitute } a = 2j \text{ and } b = 2k \text{)}
> \\
> &= 2(j + k)
> && \text{(distributive law)}
> \end{aligned}$$
>
> The second line uses the [distributive law](https://morrison-lab.github.io/mds/algebra-sums.html#def-distributive). Since $j + k$ is an integer, $a + b$ is even ([definition](#def-even-odd)). For example,
>
> $$\begin{aligned}
> 4 + 10 &= 2 \cdot 2 + 2 \cdot 5 \\
> &= 2 \cdot 7 \\
> &= 14.
> \end{aligned}$$

> **NOTE:**
>
> **Definition 18 (Derivation)** A **[derivation](https://en.wiktionary.org/wiki/derivation)** is a proof ([Definition 17](#def-proof)), or a part of one, written as a chain of expressions, one per line, in which each line is joined to the line before it by $=$ or by an inequality sign ([Definition 9](#def-inequality)), and carries an annotation that names the reason that step holds: an assumption, a definition, a previously proved result, or a rule of algebra.

> **NOTE:**
>
> **Example 20 (A derivation with equalities and inequalities)** For every real number $x$:
>
> $$\begin{aligned}
> (x + 1)^2
> &= x^2 + 2x + 1
> && \text{(square of a sum)}
> \\
> &\ge 2x + 1
> && \text{(} x^2 \ge 0 \text{)}
> \\
> &> 2x
> && \text{(} 1 > 0 \text{)}
> \end{aligned}$$
>
> The first step uses the [square of a sum](https://morrison-lab.github.io/mds/algebra-sums.html#thm-square-of-a-sum). The steps are $=$, $\ge$, and $>$, so the derivation shows $(x + 1)^2 > 2x$. For example, with $x = 3$: $(3 + 1)^2 = 16$, and $16 > 6 = 2 \cdot 3$.

> **NOTE:**
>
> **Theorem 10 (What a derivation shows)** Consider a derivation ([Definition 18](#def-derivation)) with expressions $E_0, E_1, \ldots, E_n$, where each line $E_j$ is joined to the line $E_{j-1}$ before it by $=$, $\le$ or $<$.
>
> 1.  If every step is $=$, then $E_0 = E_n$.
> 2.  If every step is $=$ or $\le$, then $E_0 \le E_n$.
> 3.  If every step is $=$, $\le$, or $<$, and at least one step is $<$, then $E_0 < E_n$.
>
> The same holds with $\ge$ and $>$ in place of $\le$ and $<$.

> **NOTE:**
>
> *Proof*. First, a fact about two steps in a row. For numbers $a$, $b$ and $c$, if $a \mathrel{R} b$ and $b \mathrel{S} c$, where $R$ and $S$ are each one of $=$, $\le$ and $<$, then $a \mathrel{T} c$, where $T$ is
>
> - $<$ if $R$ or $S$ is $<$;
> - otherwise $\le$ if $R$ or $S$ is $\le$;
> - otherwise $=$.
>
> This holds in each case:
>
> - If $R$ and $S$ are both $=$, then $a = c$ ([equalities are transitive](https://morrison-lab.github.io/mds/algebra-basics.html#thm-equal-trans)).
> - If exactly one of $R$ and $S$ is $=$, replace $b$ by the equal expression in the other relation ([substitution](https://morrison-lab.github.io/mds/algebra-basics.html#thm-substitution)). This gives the other relation between $a$ and $c$.
> - If neither is $=$, then each of $a \mathrel{R} b$ and $b \mathrel{S} c$ is $\le$ or $<$, and $\le$ means $<$ or $=$ ([strict](https://morrison-lab.github.io/mds/algebra-basics.html#def-strict-inequality) and [non-strict inequalities](https://morrison-lab.github.io/mds/algebra-basics.html#def-non-strict-inequality)). A case with an $=$ is covered by the previous bullet, and the remaining case is $a < b$ and $b < c$, which gives $a < c$ because $<$ is transitive on the real numbers. So two steps that are each $\le$ or $<$ give $<$ if either is $<$, and they give $\le$ otherwise.
>
> Now let $T_j$ be the relation named by the same rule applied to the first $j$ steps of the chain, with $T_0$ being $=$. We show $E_0 \mathrel{T_j} E_j$ by induction on $j$. For $j = 0$, $E_0 = E_0$. If $E_0 \mathrel{T_j} E_j$, then the step from $E_j$ to $E_{j+1}$ and the fact above give $E_0 \mathrel{T_{j+1}} E_{j+1}$. At $j = n$, $T_n$ is $=$ when every step is $=$, which is part 1. It is $\le$ or $=$ when every step is $=$ or $\le$, and $=$ implies $\le$, which is part 2. It is $<$ when some step is $<$, which is part 3.
>
> The argument for $\ge$ and $>$ is the same with the inequalities reversed.

> **NOTE:**
>
> **Example 21 (Checking a derivation line by line)** The derivation in [Example 20](#exm-derivation) has the steps $=$, $\ge$ and $>$, so by [Theorem 10](#thm-derivation-chain) it shows $(x + 1)^2 > 2x$. The code evaluates the four lines of that derivation at several values of $x$, and checks each step and the comparison of the first line with the last.
>
> ``` downlit
> x <- c(-3, -1, 0, 2, 3)
> lines <- data.frame(
>   x = x,
>   line_0 = (x + 1)^2,
>   line_1 = x^2 + 2 * x + 1,
>   line_2 = 2 * x + 1,
>   line_3 = 2 * x
> )
> steps <- with(
>   lines,
>   data.frame(
>     x = x,
>     step_1_equal = line_0 == line_1,
>     step_2_geq = line_1 >= line_2,
>     step_3_greater = line_2 > line_3,
>     first_greater_than_last = line_0 > line_3
>   )
> )
> lines
> ```
>
> ``` downlit
> steps
> ```
>
> At all 5 values of $x$, the three steps hold in 5, 5 and 5 cases, and the first line exceeds the last in 5 cases, as [Theorem 10](#thm-derivation-chain) says. At $x = 0$, for example, the first line is 1 and the last is 0.

> **NOTE:**
>
> **Definition 19 (Result)** A **[result](https://en.wiktionary.org/wiki/result)** is a proposition ([Definition: Proposition, statement](../chapters/propositional-logic.llms.md#def-proposition)) that has a proof ([Definition 17](#def-proof)). These notes label each result by its role: as a theorem, a lemma, or a corollary, each defined next.

> **NOTE:**
>
> **Example 22 (A proposition that is a result, and one that is not)** “$2 + 3 = 5$” is a proposition ([Definition: Proposition, statement](../chapters/propositional-logic.llms.md#def-proposition)) that has a proof, the computation of $2 + 3$, so it is a result. “$7$ is [even](#def-even-odd)” is a proposition that is false, so it has no proof and is not a result.

> **NOTE:**
>
> *Remark 10* (“Proposition” as a kind of result). Some sources also call a result of moderate importance a “proposition”. In these notes, “proposition” always means a sentence that is true or false ([Definition: Proposition, statement](../chapters/propositional-logic.llms.md#def-proposition)), whether or not it has been proved.

> **NOTE:**
>
> **Definition 20 (Theorem)** A **[theorem](https://en.wiktionary.org/wiki/theorem)** ([Wikipedia contributors 2026n](#ref-wikipedia_theorem)) is a result ([Definition 19](#def-result)) of interest in its own right.

> **NOTE:**
>
> **Example 23 (A theorem)** “The sum of two even integers is even” is a result: [Example 19](#exm-proof) proves it. It is of interest in its own right, since it applies whenever two even integers are added, as in $2 + 4 = 6$, so it is a theorem.

> **NOTE:**
>
> **Definition 21 (Lemma)** A **[lemma](https://en.wiktionary.org/wiki/lemma)** ([Wikipedia contributors 2026g](#ref-wikipedia_lemma_mathematics)) is a result ([Definition 19](#def-result)) proved mainly as a step in the proof of another result.

> **NOTE:**
>
> **Example 24 (A lemma in the proof of a larger result)** To show that the sum of four even integers $a$, $b$, $c$, and $d$ is even, write $a + b + c + d = (a + b) + (c + d)$. By the result of [Example 19](#exm-proof), $a + b$ and $c + d$ are even, and applying that result again to these two sums shows that their sum is even. Here that result is proved mainly as a step in the proof of another result, so it serves as a lemma. For example, $2 + 4 + 6 + 8 = (2 + 4) + (6 + 8) = 6 + 14 = 20$, which is even.

> **NOTE:**
>
> **Definition 22 (Corollary)** A **[corollary](https://en.wiktionary.org/wiki/corollary)** ([Wikipedia contributors 2026a](#ref-wikipedia_corollary)) is a result ([Definition 19](#def-result)) that follows from a theorem with little extra work.

> **NOTE:**
>
> **Example 25 (A corollary of a result)** [Example 19](#exm-proof) proves the result “the sum of two even integers is even”. A corollary follows with little extra work: the sum of three even integers $a$, $b$, and $c$ is even, because $a + b + c = (a + b) + c$, $a + b$ is even by that result, and applying the result again to the even integers $a + b$ and $c$ shows that $(a + b) + c$ is even. For example,
>
> $$\begin{aligned}
> 2 + 4 + 6 &= (2 + 4) + 6 \\
> &= 6 + 6 \\
> &= 12,
> \end{aligned}$$
>
> which is even.

> **NOTE:**
>
> *Remark 11* (Results as shortcuts in later proofs). A proof ([Definition 17](#def-proof)) can cite a result that is already proved as one of its steps, instead of repeating that result’s proof. So each result works as a shortcut for later reasoning: [Example 24](#exm-lemma) and [Example 25](#exm-theorem) each use the result proved in [Example 19](#exm-proof) twice, without proving it again. This reuse is why results get names and numbers. It is not what makes a proposition a result; having a proof is ([Definition 19](#def-result)).

> **NOTE:**
>
> *Remark 12* (Definitions are chosen, not proved). A definition ([Definition 15](#def-definition)) fixes what a term means; it does not claim anything about objects that already have that name. So a definition has no proof and cannot be false, and it can only be chosen well or badly. A result ([Definition 19](#def-result)) is a proposition about terms that are already defined, and it needs a proof.

> **NOTE:**
>
> **Definition 23 (Equivalent definitions)** Two definitions ([Definition 15](#def-definition)) of the same term are **[equivalent](https://en.wiktionary.org/wiki/equivalent) [definitions](https://en.wiktionary.org/wiki/definition)** if a result ([Definition 19](#def-result)) shows that they apply to exactly the same objects.

> **NOTE:**
>
> **Example 26 (Two definitions of “implies”)** [Definition: Implies](../chapters/propositional-logic.llms.md#def-implies) defines $P \Rightarrow Q$ as false when $P$ is true and $Q$ is false, and true otherwise. [A conditional without the arrow](../chapters/equivalence-negation.llms.md#cor-conditional-as-or) proves $(P \Rightarrow Q) \equiv (\neg P \lor Q)$, so defining $P \Rightarrow Q$ as $\neg P \lor Q$ would give an equivalent definition ([Definition 23](#def-equivalent-definitions)).

> **NOTE:**
>
> **Example 27 (Two definitions of congruence)** [Definition 14](#def-congruence) defines $a \equiv b \pmod{n}$ by equal remainders: $a \bmod n = b \bmod n$. [Theorem 9](#thm-congruence-divides) proves that this holds exactly when $n \mid (a - b)$, so defining congruence by “$n$ divides $a - b$” would give an equivalent definition ([Definition 23](#def-equivalent-definitions)). These notes define congruence by equal remainders, because “congruent” means “agreeing”, and state the divisibility form as a theorem.

> **NOTE:**
>
> *Remark 13* (Which of several equivalent definitions these notes use). When a term has equivalent definitions ([Definition 23](#def-equivalent-definitions)), these notes take the one closest to the term’s everyday meaning as its definition, and state each of the others as a result. In [Example 26](#exm-equivalent-definitions), [Definition: Implies](../chapters/propositional-logic.llms.md#def-implies) follows the everyday “if $P$, then $Q$”, which fails only when $P$ holds and $Q$ does not, so the form $\neg P \lor Q$ is stated as a corollary instead.

> **NOTE:**
>
> **Definition 24 (Conjecture)** A **[conjecture](https://en.wiktionary.org/wiki/conjecture)** is a proposition ([Definition: Proposition, statement](../chapters/propositional-logic.llms.md#def-proposition)) that has been stated as possibly true but has not been proved or disproved.

> **NOTE:**
>
> **Example 28 (The Collatz conjecture)** The Collatz conjecture of [Example: A proposition whose truth value nobody knows](../chapters/propositional-logic.llms.md#exm-collatz) is a conjecture ([Definition 24](#def-conjecture)): nobody has proved it or found a positive integer that never reaches 1. If someone proves it, it becomes a theorem ([Definition 20](#def-theorem)).

> **NOTE:**
>
> **Definition 25 (Direct proof)** A **[direct proof](https://en.wikipedia.org/wiki/Direct_proof)** ([Wikipedia contributors 2026b](#ref-wikipedia_direct_proof)) of a [proposition](../chapters/propositional-logic.llms.md#def-proposition) $Q$ starts from the assumptions that $Q$ is stated under, if any, and reaches $Q$ through a chain of steps, each of which applies a definition, a previously proved [result](#def-result), or one rule of logic or algebra to the assumptions or to earlier steps. A direct proof never assumes that $Q$ is false; compare [proof by contradiction](../chapters/contrapositive-contradiction.llms.md#def-proof-by-contradiction), which does.

> **NOTE:**
>
> **Example 29 (A direct proof)** [Solution 5](#sol-odd-linear) is a direct proof ([Definition 25](#def-direct-proof)) of “if $n$ is an odd integer, then $3 n + 5$ is even”: it assumes $P$, “$n$ is an odd integer”, and ends with $Q$, “$3 n + 5$ is even”.

> **NOTE:**
>
> **Example 30 (The square of an odd integer is odd)** Claim: if $n$ is an [odd](#def-odd) [integer](#def-integers), then $n^2$ is odd.
>
> Since $n$ is odd, there is an integer $k$ with $n = 2k + 1$. Then
>
> $$\begin{aligned}
> n^2
> &= (2k + 1)^2
> && \text{(substitute } n = 2k + 1 \text{)}
> \\&= (2k)^2 + 2 \cdot 2k \cdot 1 + 1^2
> && \text{(square of a sum)}
> \\&= 4k^2 + 4k + 1
> && \text{(arithmetic)}
> \\&= 2(2k^2 + 2k) + 1
> && \text{(distributive law, read from right to left)}
> \end{aligned}$$
>
> and $2k^2 + 2k$ is an integer, because adding or multiplying [integers](#def-integers) gives an integer. So $n^2 = 2 \cdot(\text{an integer}) + 1$, which is the definition of odd. For example,
>
> $$\begin{aligned}
> n &= 7 \\
> &= 2 \cdot 3 + 1
> \end{aligned}$$
>
> gives
>
> $$\begin{aligned}
> n^2 &= 49 \\
> &= 2 \cdot 24 + 1,
> \end{aligned}$$
>
> and $2 \cdot 3^2 + 2 \cdot 3 = 24$.
>
> The proof above that [the sum of two even integers is even](#exm-proof) is also a [direct proof](#def-direct-proof).

> **NOTE:**
>
> *Remark 14* (The shape of a direct proof). A direct proof ([Definition 25](#def-direct-proof)) of “if $P$, then $Q$” has this shape:
>
> > Suppose $P$.\
> > $\vdots$\
> > Therefore $Q$.
>
> Write the first and last lines first, then fill in the middle, usually by replacing each defined term with its definition ([Remark 6](#rem-definitions-iff)).
>
> A direct proof proves $P \Rightarrow Q$: when $P$ is true, the proof shows that $Q$ is true, and when $P$ is false, $P \Rightarrow Q$ is true anyway ([Definition: Implies](../chapters/propositional-logic.llms.md#def-implies)).
>
> When the statement is about every element of a set, as in “for every odd integer $n$” ([Definition: Universal quantifier](../chapters/predicates-quantifiers.llms.md#def-universal-quantifier)), the proof starts from an arbitrary element: “Suppose $n$ is an odd integer.” Since the proof uses nothing about $n$ except that $n$ is odd, the same steps work for every odd integer.

> **NOTE:**
>
> **Exercise 6 (Divisors of divisors)** Let $a$, $b$ and $c$ be integers. Prove that if $a \mid b$ and $b \mid c$, then $a \mid c$.

> **NOTE:**
>
> *Solution 6*. Suppose $a \mid b$ and $b \mid c$. By [Definition 12](#def-divides), $b = a j$ and $c = b k$ for some integers $j$ and $k$. Then $$c = b k = (a j) k = a (j k).$$ Since $j k$ is an integer ([Remark 5](#rem-integer-closure)), $a \mid c$, by [Definition 12](#def-divides).

# 4 Writing proofs

> **NOTE:**
>
> *Remark 15* (What a proof is for). The goal of a [proof](#def-proof) is not just to convince yourself that a [result](#def-result) is true; it is to convince a *reader*, and to show them *why* it is true. Each principle in this section serves that goal.

## 4.1 Don’t skip steps

Show every step of the [derivation](#def-derivation). Each line should follow from the previous line by a single, identifiable move:

- applying a definition,
- substituting a known [result](#def-result), or
- performing one algebraic operation.

When you skip steps, you force the reader to reconstruct your reasoning, which is exactly the work the proof was supposed to do *for* them. A step that feels “obvious” while you are writing it is often the step a reader gets stuck on. Phrases like “it can be shown that” or “clearly” usually mark a skipped step; show the step instead.

## 4.2 Annotate each step

For each step, note the definition, [theorem](#def-theorem), or algebraic rule that justifies it. A brief annotation to the right of the line is usually enough. Annotations make the proof checkable, and they teach the reader which tool to reach for next time.

## 4.3 Follow the golden rule

In general, follow the golden rule: treat your readers the way you want to be treated as a reader.

When you read someone else’s proof, you want to be able to follow every step without guessing, to know which [result](#def-result) is being used at each line, and to never be left wondering where a quantity came from. Write your own [proofs](#def-proof) to meet that same standard.

# 5 Formal logic

> **NOTE:**
>
> **Definition 26 (Propositional logic)** **[Propositional logic](https://en.wiktionary.org/wiki/propositional_logic)** ([Wikipedia contributors 2026m](#ref-wikipedia_propositional_calculus)) is the study of [logical entailment](#def-logical-entailment) among [propositions](../chapters/propositional-logic.llms.md#def-proposition) built from basic propositions $P, Q, R, \ldots$ using only the [logical connectives](../chapters/propositional-logic.llms.md#def-logical-connective). Whether such propositions entail one another depends only on the truth values of the basic propositions, not on what the basic propositions say.

> **NOTE:**
>
> **Example 31 (**$P$ and $P \Rightarrow Q$ entail $Q$) Suppose $P$ is true and $P \Rightarrow Q$ is true. If $Q$ were false, then $P \Rightarrow Q$ would have a true $P$ and a false $Q$, so $P \Rightarrow Q$ would be false, which contradicts the assumption. So $Q$ is true. This holds whatever $P$ and $Q$ say, so $P$ and $P \Rightarrow Q$ [logically entail](#def-logical-entailment) $Q$.

> **NOTE:**
>
> **Definition 27 (First-order logic)** **[First-order logic](https://en.wiktionary.org/wiki/first-order_logic)** ([Wikipedia contributors 2026d](#ref-wikipedia_first_order_logic)) extends propositional logic ([Definition 26](#def-propositional-logic)) by also allowing:
>
> - variables $x, y, \ldots$ that stand for elements of a [set](../chapters/sets.llms.md#def-set);
> - [predicates](../chapters/propositional-logic.llms.md#def-predicate) of one or more of those variables, such as $P(x)$ or $x < y$;
> - [functions](../chapters/functions.llms.md#def-function) of them, such as $x + y$;
> - equality between them;
> - [quantifiers](../chapters/predicates-quantifiers.llms.md#def-quantifier) $\forall$ and $\exists$ over them.

> **NOTE:**
>
> **Example 32 (From “for all” to one element)** Let $P(x)$ be a [predicate](../chapters/propositional-logic.llms.md#def-predicate) about the elements of a [set](../chapters/sets.llms.md#def-set) $S$, and let $a \in S$. The [propositions](../chapters/propositional-logic.llms.md#def-proposition) $\forall x \in S, P(x)$ and $a \in S$ [logically entail](#def-logical-entailment) $P(a)$: if $P(x)$ is true for every element $x$ of $S$, then it is true for the element $a$. For example, $\forall x \in \mathbb{Z}, x^2 \ge 0$ entails $3^2 \ge 0$. [Propositional logic](#def-propositional-logic) alone cannot express this entailment, because it has no way to refer to the elements of $S$.

> **NOTE:**
>
> *Remark 16* (Why “first order”). The variables of [first-order logic](#def-first-order-logic) stand for elements of a [set](../chapters/sets.llms.md#def-set), a collection of objects that a later chapter defines, so its [quantifiers](../chapters/predicates-quantifiers.llms.md#def-quantifier) range over those elements: $\forall x$ means “for every element $x$”. First-order logic has no variables that stand for [predicates](../chapters/propositional-logic.llms.md#def-predicate), so it cannot say “for every predicate $P$”. The “order” of a logic counts these levels: elements are the first level, and predicates about elements are the second.
>
> - [Second-order logic](https://en.wikipedia.org/wiki/Second-order_logic) adds variables for predicates, and quantifiers over them.
> - [Higher-order logic](https://plato.stanford.edu/entries/logic-higher-order/) adds variables for predicates about predicates, and so on up.
>
> For example, [proof by induction](../chapters/induction.llms.md#def-proof-by-induction), which a later chapter teaches, rests on a statement about every predicate $P$ about the [nonnegative integers](#def-integers): if $P(0)$ is true, and $P(n)$ [implies](../chapters/propositional-logic.llms.md#def-implies) $P(n + 1)$ for every $n \in {\mathbb{Z}_{\geq 0}}$, then $P(n)$ is true for every $n \in {\mathbb{Z}_{\geq 0}}$. That statement quantifies over $P$, so it is a second-order statement. First-order logic can only state it as a schema: one separate axiom for each predicate that a formula can write down.
>
> Proof assistants such as [Lean](https://lean-lang.org) are built on a higher-order logic, so a Lean theorem can quantify over predicates directly.

> **NOTE:**
>
> **Definition 28 (Formal proof)** A **[formal proof](https://en.wikipedia.org/wiki/Formal_proof)** ([Wikipedia contributors 2026e](#ref-wikipedia_formal_proof)) is a [proof](#def-proof) written in propositional logic ([Definition 26](#def-propositional-logic)) or first-order logic ([Definition 27](#def-first-order-logic)) in which each step is an assumption or follows from earlier steps by one rule taken from a fixed list of allowed rules, so that checking the proof needs no understanding of what its [propositions](../chapters/propositional-logic.llms.md#def-proposition) say.

> **NOTE:**
>
> **Example 33 (A three-step formal proof)** Suppose the allowed rules include “from $P$ and $P \Rightarrow Q$, conclude $Q$”. Then this is a [formal proof](#def-formal-proof) of $Q$ from the assumptions $P$ and $P \Rightarrow Q$:
>
> 1.  $P$ (assumption)
> 2.  $P \Rightarrow Q$ (assumption)
> 3.  $Q$ (from steps 1 and 2, by the rule above)

> **NOTE:**
>
> *Remark 17* (Other logics). [Propositional logic](#def-propositional-logic) and [first-order logic](#def-first-order-logic) are not the only logics. Each logic below adds to or changes one of them, and each has uses in computer science. This course does not teach them; the links lead to free introductions.
>
> - [Modal logic](https://plato.stanford.edu/entries/logic-modal/) adds two operators to propositional logic: $\Box p$, read “necessarily $p$”, and $\Diamond p$, read “possibly $p$”. The name comes from the *mode* in which a [proposition](../chapters/propositional-logic.llms.md#def-proposition) is true: necessarily, or only possibly. Temporal, epistemic and dynamic logic are modal logics that read $\Box$ in other ways.
> - [Temporal logic](https://plato.stanford.edu/entries/logic-temporal/) reads its operators as statements about time, such as “$p$ is true from now on” and “$p$ will be true at some point”. [Model checking](https://en.wikipedia.org/wiki/Model_checking) tools state what a program or circuit must do in [linear temporal logic](https://en.wikipedia.org/wiki/Linear_temporal_logic), such as “every request is answered at some point”, and check that statement in every state the system can reach.
> - [Epistemic logic](https://plato.stanford.edu/entries/logic-epistemic/) reads $\Box p$ as “the agent knows $p$”. It is used to reason about what each computer in a network knows about the others.
> - [Dynamic logic](https://plato.stanford.edu/entries/logic-dynamic/) gives one operator to each program $\alpha$: $[\alpha] p$ says that $p$ is true after every run of $\alpha$ that halts. It is used to prove that programs meet their specifications.
> - [Intuitionistic logic](https://plato.stanford.edu/entries/logic-intuitionistic/) is not a modal logic. It drops the law of the excluded middle, the [tautology](../chapters/equivalence-negation.llms.md#def-tautology) $p \lor (\neg p)$, so a proof that some $x$ exists must name or build that $x$. A later chapter calls such a proof a [constructive proof](../chapters/iff-existence-disproof.llms.md#def-constructive-proof). The [Curry–Howard correspondence](https://en.wikipedia.org/wiki/Curry%E2%80%93Howard_correspondence) matches its proofs with programs and its propositions with the types of those programs, which ties it to the [functional programming](https://morrison-lab.github.io/ifp/) part of this course.

# 6 Proof by cases

> **NOTE:**
>
> **Exercise 7 (Even for every integer)** Prove that $n^2 + n$ is even for every integer $n$.
>
> > **TIP:**
> >
> > Every integer is even or odd ([Remark 5](#rem-integer-closure)). Handle the two kinds separately.

> **NOTE:**
>
> *Solution 7*. Let $n$ be an integer. Every integer is even or odd ([Remark 5](#rem-integer-closure)), so one of these cases holds.
>
> **Case 1:** $n$ is even. By [Definition 10](#def-even-odd), $n = 2 k$ for some integer $k$, and $$n^2 + n = (2 k)^2 + 2 k = 4 k^2 + 2 k = 2 (2 k^2 + k).$$
>
> **Case 2:** $n$ is odd. By [Definition 11](#def-odd), $n = 2 k + 1$ for some integer $k$, and $$n^2 + n = (2 k + 1)^2 + (2 k + 1) = (4 k^2 + 4 k + 1) + (2 k + 1) = 4 k^2 + 6 k + 2 = 2 (2 k^2 + 3 k + 1).$$
>
> In each case, $n^2 + n$ is $2$ times an integer ([Remark 5](#rem-integer-closure)), so $n^2 + n$ is even, by [Definition 10](#def-even-odd).

> **NOTE:**
>
> **Definition 29 (Proof by cases, proof by exhaustion)** A **[proof by cases](https://en.wikipedia.org/wiki/Proof_by_cases)** ([Wikipedia contributors 2026l](#ref-wikipedia_proof_by_exhaustion)), also called a **[proof by exhaustion](https://en.wiktionary.org/wiki/proof_by_exhaustion)**, of a [proposition](../chapters/propositional-logic.llms.md#def-proposition) $Q$ lists [propositions](../chapters/propositional-logic.llms.md#def-proposition) $C_1, \ldots, C_k$, the *cases*, shows that at least one of them is true, and proves $C_i \Rightarrow Q$ for each $i$.

> **NOTE:**
>
> **Example 34 (Two cases)** [Solution 7](#sol-consecutive-product) is a proof by cases ([Definition 29](#def-proof-by-cases)): every integer is even or odd ([Remark 5](#rem-integer-closure)), so its two cases cover every integer $n$.

> **NOTE:**
>
> **Example 35 (The square of a real number is nonnegative)** Claim: for every [real number](../chapters/sets.llms.md#def-real-numbers) $x$, $x^2 \ge 0$.
>
> Every real number $x$ satisfies $x \ge 0$ or $x < 0$, so these two cases cover every $x$.
>
> **Case 1:** $x \ge 0$. Then $x^2 = x \cdot x$ is a product of two nonnegative numbers, so $x^2 \ge 0$.
>
> **Case 2:** $x < 0$. Then $-x > 0$, and
>
> $$\begin{aligned}
> x^2
> &= x \cdot x
> && \text{(definition of } x^2 \text{)}
> \\&= (-x) \cdot(-x)
> && \text{(the two minus signs cancel)}
> \end{aligned}$$
>
> is a product of two positive numbers, so $x^2 > 0$, and in particular $x^2 \ge 0$.
>
> The claim holds in both cases, so it holds for every real number $x$.

> **NOTE:**
>
> **Exercise 8 (Larger plus smaller)** For real numbers $x$ and $y$, let $\max(x, y)$ be the larger of $x$ and $y$ and $\min(x, y)$ the smaller (both equal $x$ when $x = y$). Prove that $\max(x, y) + \min(x, y) = x + y$.

> **NOTE:**
>
> *Solution 8*. Let $x$ and $y$ be real numbers. Either $x \le y$ or $y \le x$. Both sides of the equation stay the same when $x$ and $y$ are swapped, so without loss of generality, suppose $x \le y$. Then $\max(x, y) = y$ and $\min(x, y) = x$, so $$\max(x, y) + \min(x, y) = y + x = x + y.$$

> **NOTE:**
>
> *Remark 18* (Without loss of generality). [Solution 8](#sol-max-min) is a proof by cases ([Definition 29](#def-proof-by-cases)) with two cases, $x \le y$ and $y \le x$. The proof of the second case is the proof of the first with the names $x$ and $y$ swapped, which changes neither side of the equation. “Without loss of generality, suppose $x \le y$” says this, and writes out only the first case. Use it only when the other cases really are the same proof with names changed.

> **NOTE:**
>
> *Remark 19* (Further reading).
>
> - Richard Hammack’s [*Book of Proof*](https://richardhammack.github.io/BookOfProof/) covers direct proof in Chapter 4, then proof by contrapositive and by contradiction in Chapters 5 and 6.
> - Stanford’s [CS 103](https://web.stanford.edu/class/cs103/) posts short guides to writing proofs, among them a guide to proofs and a [proofwriting checklist](https://web.stanford.edu/class/archive/cs/cs103/cs103.1272/proofwriting_checklist) of eight items to check in every proof.
> - Barker-Plummer, Barwise and Etchemendy’s [*Language, Proof and Logic*](https://www.gradegrinder.net/Products/lpl-index.html) (2nd edition, CSLI Publications) teaches informal proof beside formal proof, with methods of proof for quantifiers in Chapter 12. It is optional reading, since the book is not free.

> **NOTE:**
>
> *Remark 20* (Further reading on proofs and formal logic).
>
> - Velleman ([2019](#ref-velleman2019prove)) is a structured introduction to proof techniques such as [direct proof](#def-direct-proof), [proof by contradiction](../chapters/contrapositive-contradiction.llms.md#def-proof-by-contradiction), and induction.
> - Daniel Solow’s [*How to Read and Do Proofs*](https://faculty.weatherhead.case.edu/dxs8/htradp.html) (6th ed., Wiley, 2014) teaches how to start a proof you have not seen before: how to choose a technique from the form of the statement, and how to work forward from the hypothesis and backward from the conclusion.
> - Barker-Plummer et al. ([2011](#ref-barkerplummer2011language)) treats proofs as [formal proofs](#def-formal-proof) in [propositional logic](#def-propositional-logic) and [first-order logic](#def-first-order-logic).
>
> Proof assistants, in which a computer checks every step of a [formal proof](#def-formal-proof):
>
> - [Lean](https://lean-lang.org) is a programming language and proof assistant. Its official tutorial, [*Theorem Proving in Lean 4*](https://lean-lang.org/theorem_proving_in_lean4/), teaches how to state and prove theorems in it. Its companion, David Thrane Christiansen’s [*Functional Programming in Lean*](https://lean-lang.org/functional_programming_in_lean/), teaches Lean as a programming language, for readers who already program.
> - [Mathlib](https://leanprover-community.github.io/) is the Lean community’s library of formalized mathematics, from logic and sets to analysis and probability, with [searchable documentation](https://leanprover-community.github.io/mathlib4_docs) and [source code](https://github.com/leanprover-community/mathlib4). The community’s textbook [*Mathematics in Lean*](https://leanprover-community.github.io/mathematics_in_lean/) teaches how to prove theorems with Mathlib.
> - Daniel Velleman’s [*How To Prove It with Lean*](https://djvelleman.github.io/HTPIwL/), free online, works the proofs of Velleman ([2019](#ref-velleman2019prove)) in Lean, from logic and sets to relations, functions, induction and number theory.
> - Jeremy Avigad, Joseph Hua, Robert Lewis and Floris van Doorn’s [*Logic and Proof*](https://leanprover-community.github.io/logic_and_proof/), free online, teaches [propositional logic](#def-propositional-logic), [first-order logic](#def-first-order-logic), sets, relations, functions and induction, first on paper and then in Lean.
> - Heather Macbeth’s [*The Mechanics of Proof*](https://hrmacbeth.github.io/math2001/), free online, teaches proof writing in Lean, from calculations through parity, divisibility, induction, functions, sets and relations.
> - Prabhakar Ragde’s [*Logic and Computation Intertwined*](https://cs.uwaterloo.ca/~plragde/flaneries/LACI/), free online, has the reader build a small proof assistant in [Racket](https://racket-lang.org/), the language of the course labs.
> - Lean is not the only proof assistant. [Isabelle](https://isabelle.in.tum.de) is another, with a simpler type system than Lean’s. In [“Why not just use Lean?”](https://lawrencecpaulson.github.io/2026/04/23/Why_not_Lean.html) (2026), Lawrence Paulson, one of Isabelle’s authors, traces computer-checked mathematics back to the 1960s, decades before Lean, and argues for proofs written for people to read. It is one author’s opinion, written for researchers who choose a proof assistant. Read it for its history, and skip the parts on type theory.
>
> Optional free browser games in which you prove theorems in Lean, with nothing to install, on the same server as the [Natural Number Game](https://adam.math.hhu.de/g/leanprover-community/nng4):
>
> - [Set Theory Game](https://adam.math.hhu.de/g/djvelleman/stg4) by the author of the book Velleman ([2019](#ref-velleman2019prove)) covers the [union](../chapters/sets.llms.md#def-union), [intersection](../chapters/sets.llms.md#def-intersection) and [complement](../chapters/sets.llms.md#def-complement) of [sets](../chapters/sets.llms.md#def-set).
> - [A Lean Intro to Logic](https://adam.math.hhu.de/g/trequetrum/lean4game-logic) teaches constructive logic by introducing and eliminating each [logical connective](../chapters/propositional-logic.llms.md#def-logical-connective), first with terms and then with tactics.
> - [Knights And Knaves Game](https://adam.math.hhu.de/g/jadabouhawili/knightsandknaves-lean4game) poses logic puzzles about people who always tell the truth or always lie, and teaches the basics of Lean while you solve them.
> - [Reintroduction to Proofs](https://adam.math.hhu.de/g/emilyriehl/reintroductiontoproofs) by Emily Riehl is an introduction to proofs in dependent type theory. Its [Verbose Lean edition](https://adam.math.hhu.de/g/emilyriehl/verbosereintroductiontoproofs) has the same levels, with the proofs written in controlled English.
> - [Number Theory Game](https://adam.math.hhu.de/g/k88-b/numbertheorygame) covers divisibility and modular arithmetic, which the notes treat under [divisibility](#def-divides) and [congruence](#def-congruence).
>
> Free course materials on formal logic:
>
> - Thomas Icard’s [Phil 150/250, Mathematical Logic course notes](https://web.stanford.edu/~icard/phil150) (Stanford) review sets, relations and functions, then cover propositional, modal and first-order logic.
> - John Wilcox’s [logic handouts (archived copy)](http://web.archive.org/web/20260919135840/https://www.johnwilcox.org/logic.html) supplement the same Stanford course, with a handout per week on the syntax and semantics of propositional and first-order logic, natural deduction and metalogic.
> - Eric Pacuit’s [Phil 151: First Order Logic](https://cs.stanford.edu/~epacuit/classes/phil151winter09.html) (Stanford, Winter 2009) posts a syllabus, a modal logic study guide and problem sets.
>
> Courses at Western Washington University:
>
> - [PHIL 201, Logic I](https://catalog.wwu.edu/preview_course_nopop.php?catoid=23&coid=166946) builds a symbolic language and a [formal proof](#def-formal-proof) system, and uses them to assess arguments.
> - [PHIL 202, Logic II](https://catalog.wwu.edu/preview_course_nopop.php?catoid=23&coid=164752) extends PHIL 201 to natural deduction with [quantifiers](../chapters/predicates-quantifiers.llms.md#def-quantifier), [predicates](../chapters/propositional-logic.llms.md#def-predicate), relations, and identity.
> - [MATH 302, Introduction to Proofs Via Number Theory](https://catalog.wwu.edu/preview_course_nopop.php?catoid=23&coid=164348) teaches proof writing through the properties of [integers](#def-integers), [prime numbers](../chapters/contrapositive-contradiction.llms.md#def-prime), the Euclidean [algorithm](../chapters/expressions-algorithms.llms.md#def-algorithm), and congruences. Amites Sarkar’s [Winter 2025 syllabus](https://faculty.sarkara.wwu.edu/302%28Winter2025%29syll.pdf) describes a version taught without a textbook, where students invent proofs of theorems on problem sheets and present them in class.
> - [MATH 309, Introduction to Proof in Discrete Mathematics](https://catalog.wwu.edu/preview_course_nopop.php?catoid=23&coid=165293) teaches proof writing through logic, sets, functions, [sequences](../chapters/induction.llms.md#def-sequence), counting, and graph theory. Its [course explorer page](https://morrison-lab.github.io/swc/course/MATH-309.html) lists its past offerings, and Branko Ćurgus’s [Winter 2019 course site](https://faculty.curgus.wwu.edu/Courses/309_201910/309.html) posts its daily topics and exercise lists.

# Definitions on this page

- [Definition 1 (Logical argument)](#def-logical-argument)
- [Definition 2 (Premise)](#def-premise)
- [Definition 3 (Conclusion)](#def-conclusion)
- [Definition 4 (Logical entailment, logical consequence, deductive consequence)](#def-logical-entailment)
- [Definition 5 (Rule of inference)](#def-rule-of-inference)
- [Definition 6 (Integers)](#def-integers)
- [Definition 7 (Positive integers)](#def-positive-integer)
- [Definition 8 (Negative integers)](#def-negative-integer)
- [Definition 9 (Inequality)](#def-inequality)
- [Definition 10 (Even integer)](#def-even-odd)
- [Definition 11 (Odd integer)](#def-odd)
- [Definition 12 (Divides)](#def-divides)
- [Definition 13 (Remainder,](#def-remainder) $a \bmod n$)
- [Definition 14 (Congruence modulo](#def-congruence) $n$)
- [Definition 15 (Definition)](#def-definition)
- [Definition 16 (Axiom)](#def-axiom)
- [Definition 17 (Proof)](#def-proof)
- [Definition 18 (Derivation)](#def-derivation)
- [Definition 19 (Result)](#def-result)
- [Definition 20 (Theorem)](#def-theorem)
- [Definition 21 (Lemma)](#def-lemma)
- [Definition 22 (Corollary)](#def-corollary)
- [Definition 23 (Equivalent definitions)](#def-equivalent-definitions)
- [Definition 24 (Conjecture)](#def-conjecture)
- [Definition 25 (Direct proof)](#def-direct-proof)
- [Definition 26 (Propositional logic)](#def-propositional-logic)
- [Definition 27 (First-order logic)](#def-first-order-logic)
- [Definition 28 (Formal proof)](#def-formal-proof)
- [Definition 29 (Proof by cases, proof by exhaustion)](#def-proof-by-cases)

# References

Barker-Plummer, Dave, Jon Barwise, and John Etchemendy. 2011. *Language, Proof and Logic*. 2nd ed. CSLI Publications. <https://www.amazon.com/dp/1575866323>.

Bloch, Joshua. 2006. *Extra, Extra — Read All about It: Nearly All Binary Searches and Mergesorts Are Broken*. Google Research Blog. <https://research.google/blog/extra-extra-read-all-about-it-nearly-all-binary-searches-and-mergesorts-are-broken/>.

Velleman, Daniel J. 2019. *How to Prove It: A Structured Approach*. 3rd ed. Cambridge University Press. <https://doi.org/10.1017/9781108539890>.

Wikipedia contributors. 2026a. *Corollary — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Corollary>.

Wikipedia contributors. 2026b. *Direct Proof — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Direct_proof>.

Wikipedia contributors. 2026c. *Euclidean Division — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Euclidean_division>.

Wikipedia contributors. 2026d. *First-Order Logic — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/First-order_logic>.

Wikipedia contributors. 2026e. *Formal Proof — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Formal_proof>.

Wikipedia contributors. 2026f. *Integer — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Integer>.

Wikipedia contributors. 2026g. *Lemma (Mathematics) — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Lemma_(mathematics)>.

Wikipedia contributors. 2026h. *Logical Consequence — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Logical_consequence>.

Wikipedia contributors. 2026i. *Mathematical Proof — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Mathematical_proof>.

Wikipedia contributors. 2026j. *Modular Arithmetic — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Modular_arithmetic>.

Wikipedia contributors. 2026k. *Parity (Mathematics) — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Parity_(mathematics)>.

Wikipedia contributors. 2026l. *Proof by Exhaustion — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Proof_by_exhaustion>.

Wikipedia contributors. 2026m. *Propositional Calculus — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Propositional_calculus>.

Wikipedia contributors. 2026n. *Theorem — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Theorem>.

Back to top
