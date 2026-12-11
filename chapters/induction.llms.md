# Mathematical Induction

Code

Ordinary and strong induction

Published

Last modified: 2026-12-11 00:28:06 (PST)

> **NOTE:**
>
> Adapted from Kameron Decker Harris’s Fall 2026 lecture notes “Induction” and “More Induction!”, which are typed transcriptions of Scott Wehrwein’s Spring 2025 handwritten lecture notes. These come from those notes:
>
> - the names of the parts of a proof by induction: base case, induction hypothesis and inductive step;
> - the comparison of ordinary and strong induction;
> - the chocolate bar example of strong induction, with its proof;
> - the false claim that all horses are the same color, and where an induction proof of it fails.
>
> These are new:
>
> - the exercises and the other examples;
> - the fundamental theorem of arithmetic and its proof;
> - the text of the false proof.

> **NOTE:**
>
> **Exercise 1 (Testing every combination of flags)** A [command-line](https://en.wikipedia.org/wiki/Command-line_interface) program has $n$ on-or-off [options](https://en.wikipedia.org/wiki/Command-line_argument_parsing). To test it on every combination of settings, you need one test for each way of turning each option on or off. How many tests do you need when $n = 1$, $n = 2$ and $n = 3$?

> **NOTE:**
>
> *Solution 1*. You need 2, 4 and 8 tests. With one option, it is on or off. Each combination of $n + 1$ options is a combination of the first $n$ options, together with the last option on or off. So adding an option doubles the count: $2 \cdot 2 = 4$, then $2 \cdot 4 = 8$.
>
> The same doubling step goes from any $n$ to $n + 1$. That suggests that $n$ options have $2^n$ combinations for every positive integer $n$. Checking more values of $n$ cannot show that for every $n$. A program with 64 options has $2^{64}$ combinations, more than anyone could list. A [proof by induction](#def-proof-by-induction) turns the doubling step, together with the case $n = 1$, into a proof for every $n$ (see the [Proof by induction](#sec-induction) section below).

# 1 Proof by induction

> **NOTE:**
>
> **Exercise 2 (Adding unit fractions of neighbors)** Consider the claim that for every [positive integer](../chapters/direct-proof.llms.md#def-positive-integer) $n$,
>
> $$\frac{1}{1 \cdot 2} + \frac{1}{2 \cdot 3} + \cdots + \frac{1}{n(n + 1)} = \frac{n}{n + 1}.$$
>
> Check the claim for $n = 1$, $n = 2$ and $n = 3$.

> **NOTE:**
>
> *Solution 2*. For $n = 1$, the left side is $\frac{1}{2}$ and the right side is $\frac{1}{2}$. For $n = 2$, the left side is $\frac{1}{2} + \frac{1}{6} = \frac{2}{3}$ and the right side is $\frac{2}{3}$. For $n = 3$, the left side is $\frac{2}{3} + \frac{1}{12} = \frac{3}{4}$ and the right side is $\frac{3}{4}$.

> **NOTE:**
>
> **Exercise 3 (From one positive integer to the next)** Continuing from [Exercise 2](#exr-unit-fractions), suppose the claim holds for some [positive integer](../chapters/direct-proof.llms.md#def-positive-integer) $k$. Add the next term, $\frac{1}{(k + 1)(k + 2)}$, to both sides, and show that the claim then holds for $k + 1$.

> **NOTE:**
>
> *Solution 3*. Suppose $\frac{1}{1 \cdot 2} + \cdots + \frac{1}{k(k + 1)} = \frac{k}{k + 1}$. Then
>
> $$\begin{aligned}
> & \frac{1}{1 \cdot 2} + \cdots + \frac{1}{k(k + 1)} + \frac{1}{(k + 1)(k + 2)}
> \\&= \frac{k}{k + 1} + \frac{1}{(k + 1)(k + 2)}
> && \text{(the supposition)}
> \\&= \frac{k(k + 2) + 1}{(k + 1)(k + 2)}
> && \text{(common denominator)}
> \\&= \frac{k^2 + 2k + 1}{(k + 1)(k + 2)}
> \\&= \frac{(k + 1)^2}{(k + 1)(k + 2)}
> && \text{(} k^2 + 2k + 1 = (k + 1)^2 \text{)}
> \\&= \frac{k + 1}{k + 2},
> && \text{(cancel } k + 1 \text{)}
> \end{aligned}$$
>
> which is the claim for $k + 1$.
>
> [Solution 2](#sol-unit-fractions) shows the claim for $n = 1$, and this step carries it from each positive integer to the next, so it holds for $n = 2, 3, 4, \ldots$ in turn.

> **NOTE:**
>
> **Definition 1 (Proof by induction)** Let $n_0$ be an [integer](../chapters/direct-proof.llms.md#def-integers), and let $P(n)$ be a [predicate](../chapters/propositional-logic.llms.md#def-predicate) about the integers $n \ge n_0$. A **[proof by induction](https://en.wikipedia.org/wiki/Proof_by_induction)** ([Wikipedia contributors 2026c](#ref-wikipedia_mathematical_induction)) on $n$ shows that $P(n)$ holds for every integer $n \ge n_0$ by showing two things:
>
> 1.  **Base case:** $P(n_0)$ holds.
> 2.  **Inductive step:** for every integer $n > n_0$, if $P(n - 1)$ holds, then $P(n)$ holds.
>
> In the inductive step, the assumption that $P(n - 1)$ holds is called the **induction hypothesis**.

> **NOTE:**
>
> *Remark 1* (Why the two steps suffice). The base case gives $P(n_0)$. The inductive step with $n = n_0 + 1$ then gives $P(n_0 + 1)$, with $n = n_0 + 2$ it gives $P(n_0 + 2)$, and so on: each integer $n \ge n_0$ is reached after $n - n_0$ uses of the inductive step.
>
> When $P(n)$ is needed only for $n_0 \le n \le r$, it is enough to show the inductive step for $n_0 < n \le r$; the same chain then stops at $P(r)$.

> **NOTE:**
>
> **Example 1 (Sum of the first** $n$ positive integers) For every [positive integer](../chapters/direct-proof.llms.md#def-positive-integer) $n$,
>
> $$\sum_{i=1}^ni = \frac{n(n+1)}{2}.$$
>
> For example, with $n = 3$, $1 + 2 + 3 = 6$ and $\frac{3 \cdot 4}{2} = 6$. To prove the equation for every $n$, let $P(n)$ be the equation and use [Definition 1](#def-proof-by-induction) with $n_0 = 1$.
>
> **Base case,** $n = 1$. The sum has one term:
>
> $$\begin{aligned}
> \sum_{i=1}^{1} i
> &= 1
> && \text{(definition of a sum)}
> \end{aligned}$$
>
> and the right side is
>
> $$\begin{aligned}
> \frac{1\,(1+1)}{2}
> &= \frac{1 \cdot 2}{2}
> && \text{(} 1 + 1 = 2 \text{)}
> \\
> &= \frac{2}{2}
> && \text{(} 1 \cdot 2 = 2 \text{)}
> \\
> &= 1.
> && \text{(} \tfrac{2}{2} = 1 \text{)}
> \end{aligned}$$
>
> So $P(1)$ holds.
>
> **Inductive step.** Let $n \ge 2$, and suppose $P(n - 1)$ holds:
>
> $$\sum_{i=1}^{n-1} i = \frac{(n-1)\,\mathopen{}\left((n-1)+1\right)\mathclose{}}{2}.$$
>
> Then
>
> $$\begin{aligned}
> \sum_{i=1}^ni
> &= 1 + 2 + \cdots + (n-1) + n
> && \text{(definition of a sum)}
> \\
> &= \mathopen{}\left(1 + 2 + \cdots + (n-1)\right)\mathclose{} + n
> && \text{(associative law)}
> \\
> &= \sum_{i=1}^{n-1} i + n
> && \text{(definition of a sum)}
> \\
> &= \frac{(n-1)\,\mathopen{}\left((n-1)+1\right)\mathclose{}}{2} + n
> && \text{(induction hypothesis)}
> \\
> &= \frac{(n-1)\,n}{2} + n
> && \text{(} (n-1) + 1 = n \text{)}
> \\
> &= \frac{(n-1)\,n}{2} + \frac{2n}{2}
> && \text{(} n = \tfrac{2n}{2} \text{)}
> \\
> &= \frac{(n-1)\,n + 2n}{2}
> && \text{(common denominator)}
> \\
> &= \frac{\mathopen{}\left((n-1) + 2\right)\mathclose{}\,n}{2}
> && \text{(distributive law)}
> \\
> &= \frac{(n+1)\,n}{2}
> && \text{(} (n-1) + 2 = n + 1 \text{)}
> \\
> &= \frac{n(n+1)}{2},
> && \text{(commutative law)}
> \end{aligned}$$
>
> which is $P(n)$. By [Definition 1](#def-proof-by-induction), the equation holds for every positive integer $n$.

> **NOTE:**
>
> *Remark 2* (Stepping from $k$ to $k + 1$). [Definition 1](#def-proof-by-induction) states the inductive step as “if $P(n - 1)$, then $P(n)$, for every $n > n_0$”. Many sources, and [Solution 3](#sol-unit-fractions-step), state it as “if $P(k)$, then $P(k + 1)$, for every $k \ge n_0$”. The two say the same thing, with $k = n - 1$, and the rest of this chapter uses the second form.
>
> Writing the goal $P(k + 1)$ correctly is a common place to go wrong: replace *every* $n$ in $P(n)$ with $k + 1$, including in the last term of a sum and on the other side of the equation.

> **NOTE:**
>
> *Remark 3* (The shape of a proof by induction). A proof by induction that $P(n)$ holds for every integer $n \ge n_0$ has two parts:
>
> > **Base case.** Show $P(n_0)$.\
> > \
> > **Inductive step.** Let $k \ge n_0$ be an integer, and suppose $P(k)$.\
> > $\vdots$\
> > Therefore $P(k + 1)$.\
> > \
> > So $P(n)$ holds for every integer $n \ge n_0$, by induction.
>
> Write out the induction hypothesis $P(k)$ and the goal $P(k + 1)$ before starting the step, and mark the line where the step uses the hypothesis.

> **NOTE:**
>
> **Example 2 (A sum of products of neighbors)** Claim: for every [positive integer](../chapters/direct-proof.llms.md#def-positive-integer) $n$,
>
> $$1 \cdot 2 + 2 \cdot 3 + \cdots + n(n + 1) = \frac{n(n + 1)(n + 2)}{3}.$$
>
> Let $P(n)$ be this equation, and follow [Remark 3](#rem-induction-template) with $n_0 = 1$.
>
> **Base case.** For $n = 1$, the left side is $1 \cdot 2 = 2$ and the right side is $\frac{1 \cdot 2 \cdot 3}{3} = 2$.
>
> **Inductive step.** Let $k \ge 1$, and suppose $P(k)$:
>
> $$1 \cdot 2 + \cdots + k(k + 1) = \frac{k(k + 1)(k + 2)}{3}.$$
>
> The goal $P(k + 1)$ is
>
> $$1 \cdot 2 + \cdots + k(k + 1) + (k + 1)(k + 2) = \frac{(k + 1)(k + 2)(k + 3)}{3}.$$
>
> Starting from its left side,
>
> $$\begin{aligned}
> & 1 \cdot 2 + \cdots + k(k + 1) + (k + 1)(k + 2)
> \\&= \frac{k(k + 1)(k + 2)}{3} + (k + 1)(k + 2)
> && \text{(induction hypothesis)}
> \\&= \frac{k(k + 1)(k + 2) + 3(k + 1)(k + 2)}{3}
> && \text{(common denominator)}
> \\&= \frac{(k + 1)(k + 2)(k + 3)}{3}.
> && \text{(factor out } (k + 1)(k + 2) \text{)}
> \end{aligned}$$
>
> So $P(k + 1)$ holds, and by induction $P(n)$ holds for every positive integer $n$.

> **NOTE:**
>
> *Remark 4* (Induction in the Natural Number Game). The [Natural Number Game](https://adam.math.hhu.de/g/leanprover-community/nng4) is a free browser game in which you prove facts about ${\mathbb{Z}_{\geq 0}}$ in [Lean](https://lean-lang.org/), a programming language that checks proofs. You play it without installing anything.
>
> - Tutorial World teaches you to rewrite an equation with a definition or with an equation you already have.
> - Addition World proves facts such as $0 + n = n$ by induction. Its `induction` tactic splits a goal into a base case and an inductive step, the two parts of a [proof by induction](#def-proof-by-induction).
>
> Lean writes the set ${\mathopen{}\left\{0, 1, 2, \ldots\right\}\mathclose{}}$ as `ℕ`. These notes denote that set by ${\mathbb{Z}_{\geq 0}}$, since some books leave 0 out of the natural numbers. The game’s `ℕ` includes 0, so it is exactly ${\mathbb{Z}_{\geq 0}}$.
>
> The game saves your progress only in your browser, so clearing the browser’s site data erases it. Its menu can download your progress as a file and load it again.

# 2 Starting at another integer

> **NOTE:**
>
> **Exercise 4 (When does** $2^n$ catch up with $n^2$?) Compare $n^2$ with $2^n$ for $n = 1, 2, \ldots, 6$. Find the smallest natural number $n_0$ such that $n^2 \le 2^n$ holds for $n_0$ and for every $n$ you checked after it.

> **NOTE:**
>
> *Solution 4*.
>
> |  $n$  |  1  |  2  |  3  |  4  |  5  |  6  |
> |:-----:|:---:|:---:|:---:|:---:|:---:|:---:|
> | $n^2$ |  1  |  4  |  9  | 16  | 25  | 36  |
> | $2^n$ |  2  |  4  |  8  | 16  | 32  | 64  |
>
> The inequality holds for $n = 1$ and $n = 2$, fails for $n = 3$, and holds for $n = 4, 5, 6$. So $n_0 = 4$.

> **NOTE:**
>
> **Example 3 (An induction that starts at 4)** Claim: $n^2 \le 2^n$ for every integer ([Definition: Integers](../chapters/direct-proof.llms.md#def-integers)) $n \ge 4$.
>
> Let $P(n)$ be the inequality $n^2 \le 2^n$ ([Definition: Inequality](../chapters/direct-proof.llms.md#def-inequality)), and follow [Remark 3](#rem-induction-template) with $n_0 = 4$. [Solution 4](#sol-squares-powers) shows that $n_0 = 1$ would not work, since $P(3)$ is false.
>
> **Base case.** $4^2 = 16 \le 16 = 2^4$.
>
> **Inductive step.** Let $k \ge 4$, and suppose $k^2 \le 2^k$. The goal is $(k + 1)^2 \le 2^{k + 1}$. Since $k \ge 4$, we have $k^2 \ge 4k = 2k + 2k \ge 2k + 8 > 2k + 1$. So
>
> $$\begin{aligned}
> (k + 1)^2
> &= k^2 + 2k + 1
> \\&< k^2 + k^2
> && \text{(} 2k + 1 < k^2 \text{)}
> \\&= 2k^2
> \\&\le 2 \cdot 2^k
> && \text{(induction hypothesis)}
> \\&= 2^{k + 1}.
> \end{aligned}$$
>
> So $P(k + 1)$ holds, and by induction $n^2 \le 2^n$ for every integer $n \ge 4$. The inductive step works for every $k \ge 3$, since $2k + 1 < k^2$ already holds at $k = 3$. The induction starts at 4 because of the base case: $P(3)$ is false.

# 3 Strong induction

> **NOTE:**
>
> **Exercise 5 (Breaking a chocolate bar)** A chocolate bar is a row of $n$ squares. One break splits one piece into two pieces along a line between squares. How many breaks does it take to split a bar of 1, 2, 3 or 4 squares into single squares? Does the answer depend on where you break first?

> **NOTE:**
>
> *Solution 5*. A bar of 1 square takes 0 breaks, 2 squares take 1, 3 squares take 2, and 4 squares take 3. For 4 squares, breaking first in the middle gives two pieces of 2 squares, which take 1 break each, for $1 + 1 + 1 = 3$ breaks; breaking first at one end gives pieces of 1 and 3 squares, which take 0 and 2 breaks, for $1 + 0 + 2 = 3$ breaks. For these bars, the answer does not depend on where you break first.

> **NOTE:**
>
> **Definition 2 (Proof by strong induction)** Let $n_0$ be an [integer](../chapters/direct-proof.llms.md#def-integers), and let $P(n)$ be a [predicate](../chapters/propositional-logic.llms.md#def-predicate) about the [integers](../chapters/direct-proof.llms.md#def-integers) $n \ge n_0$. A **[proof](https://en.wiktionary.org/wiki/proof) by [strong induction](https://en.wikipedia.org/wiki/Strong_induction)** ([Wikipedia contributors 2026c](#ref-wikipedia_mathematical_induction)) on $n$ shows that $P(n)$ holds for every integer $n \ge n_0$ by showing one thing: for every integer $n \ge n_0$, if $P(k)$ holds for every integer $k$ with $n_0 \le k < n$, then $P(n)$ holds.
>
> The assumption that $P(k)$ holds for every integer $k$ with $n_0 \le k < n$ is the **strong induction hypothesis**.
>
> For $n = n_0$ no integer $k$ satisfies $n_0 \le k < n$, so the strong induction hypothesis is [vacuously true](../chapters/predicates-quantifiers.llms.md#def-vacuous-truth), and the proof for $n = n_0$ is a [base case](#def-proof-by-induction). When the proof for $n$ needs particular earlier cases that do not exist for the first few $n$, those few cases are shown separately as further [base cases](#def-proof-by-induction).

> **NOTE:**
>
> **Theorem 1 (Breaking a chocolate bar takes one break fewer than its squares)** For every [positive integer](../chapters/direct-proof.llms.md#def-positive-integer) $n$, however a bar of chocolate, a row of $n$ squares, is split into single squares, the number $m$ of breaks it takes is
>
> $$m = n - 1.
> \tag{1}$$

> **NOTE:**
>
> *Proof*. We use strong induction ([Definition 2](#def-strong-induction)). Let $P(n)$ be the claim for a bar of $n$ squares, let $n$ be a positive integer, and suppose $P(k)$ holds for every positive integer $k < n$.
>
> If $n = 1$, the bar is already a single square, so it takes $0 = n - 1$ breaks.
>
> If $n \ge 2$, the first break splits the bar into two pieces of $a$ and $b$ squares, with $a + b = n$, $a \ge 1$ and $b \ge 1$, so $a < n$ and $b < n$. Each later break splits a single piece, so it falls inside one of these two pieces, and the later breaks are the breaks of the $a$-square piece together with the breaks of the $b$-square piece. By the strong induction hypothesis, the piece of $a$ squares takes $a - 1$ breaks and the piece of $b$ squares takes $b - 1$ breaks. So the whole bar takes
>
> $$\begin{aligned}
> 1 + (a - 1) + (b - 1)
> &= a + b - 1
> \\&= n - 1
> \end{aligned}$$
>
> breaks.

> **NOTE:**
>
> *Remark 5* (Why the proof needs strong induction). The proof of [Theorem 1](#thm-chocolate) uses $P(a)$ and $P(b)$, where $a$ and $b$ can be any sizes smaller than $n$, not only $n - 1$. Ordinary induction gives only $P(n - 1)$ in the step. Strong induction gives $P(k)$ for every $k < n$, which is what the proof needs.

> **NOTE:**
>
> **Exercise 6 (Splitting 360 two ways)** Start once from $360 = 8 \cdot 45$ and once from $360 = 12 \cdot 30$. Each time, split every factor that is not [prime](../chapters/contrapositive-contradiction.llms.md#def-prime) into a product of two smaller factors above $1$, and repeat until every factor is prime. Compare the lists of primes that the two starts give.

> **NOTE:**
>
> *Solution 6*. From $360 = 8 \cdot 45$: $8 = 2 \cdot 4 = 2 \cdot 2 \cdot 2$ and $45 = 5 \cdot 9 = 5 \cdot 3 \cdot 3$, so
>
> $$360 = 2 \cdot 2 \cdot 2 \cdot 5 \cdot 3 \cdot 3.
> \tag{2}$$
>
> From $360 = 12 \cdot 30$: $12 = 2 \cdot 6 = 2 \cdot 2 \cdot 3$ and $30 = 2 \cdot 15 = 2 \cdot 3 \cdot 5$, so
>
> $$360 = 2 \cdot 2 \cdot 3 \cdot 2 \cdot 3 \cdot 5.
> \tag{3}$$
>
> Sorted from smallest to largest, both lists are $2, 2, 2, 3, 3, 5$: three $2$s, two $3$s and one $5$. Each split gives factors smaller than the number split, so the splitting has to stop. Different starts gave the same primes, the same number of times each.

> **NOTE:**
>
> **Definition 3 (Prime factorization)** Let $n \ge 2$ be an [integer](../chapters/direct-proof.llms.md#def-integers). A **[prime factorization](https://en.wiktionary.org/wiki/prime_factorization)** of $n$ is a list $p_1, p_2, \ldots, p_k$ of one or more [primes](../chapters/contrapositive-contradiction.llms.md#def-prime), sorted so that $p_1 \le p_2 \le \cdots \le p_k$, whose product is $n$:
>
> $$n = p_1 p_2 \cdots p_k.
> \tag{4}$$
>
> A prime $n$ has the prime factorization $n$, a list of one prime. In [Solution 6](#sol-factor-360), both starts give the prime factorization $2, 2, 2, 3, 3, 5$ of $360$.

> **NOTE:**
>
> **Theorem 2 (Fundamental theorem of arithmetic: every integer above one has exactly one prime factorization)** Every [integer](../chapters/direct-proof.llms.md#def-integers) $n \ge 2$ has a [prime factorization](#def-prime-factorization), and only one ([Wikipedia contributors 2026b](#ref-wikipedia_fundamental_theorem_of_arithmetic)): there are [primes](../chapters/contrapositive-contradiction.llms.md#def-prime) $p_1 \le p_2 \le \cdots \le p_k$ with
>
> $$n = p_1 p_2 \cdots p_k,
> \tag{5}$$
>
> and if also $n = q_1 q_2 \cdots q_l$ for primes $q_1 \le q_2 \le \cdots \le q_l$, then $l = k$ and $q_i = p_i$ for every $i$.

> **NOTE:**
>
> *Proof*. *Existence.* We use [strong induction](#def-strong-induction) on $n$, starting at $n_0 = 2$. Let $P(n)$ be the claim that $n$ has a prime factorization, let $n \ge 2$ be an integer, and suppose $P(k)$ holds for every integer $k \in {\mathopen{}\left\{2, \ldots, n - 1\right\}\mathclose{}}$.
>
> If $n$ is prime, the list $n$ of one prime is a prime factorization of $n$.
>
> If $n$ is not prime, then by [Definition: Prime number](../chapters/contrapositive-contradiction.llms.md#def-prime) some positive integer $a$ other than $1$ and $n$ divides $n$: $n = a b$ for some integer $b$. Since $n > 0$ and $a > 0$, $b > 0$, so $b \ge 1$ and $n = a b \ge a$. Since $a \ne 1$, $a \ge 2$. Since $a \ne n$, $a < n$. Then $b = n / a > 1$, because $a < n$, and $b = n / a \le n / 2 < n$, because $a \ge 2$. So $a$ and $b$ are each in ${\mathopen{}\left\{2, \ldots, n - 1\right\}\mathclose{}}$. By the strong induction hypothesis, $a$ and $b$ each have a prime factorization. Put the two lists together and sort them. The result is a list of primes whose product is $a b = n$, a prime factorization of $n$.
>
> *Uniqueness.* Call two prime factorizations different when they are not the same sorted list. Suppose, for contradiction, that some integer $n \ge 2$ has two different prime factorizations. By [Remark: Smallest elements](../chapters/contrapositive-contradiction.llms.md#rem-well-ordering) there is a smallest such $n$. Let $p_1, \ldots, p_k$ and $q_1, \ldots, q_l$ be two different prime factorizations of that smallest $n$.
>
> First, no prime is on both lists. Suppose a prime $p$ were on both. Removing one copy of $p$ from each list would leave two different lists, each with product $n / p$. A list of one or more primes has product at least $2$. So if either remaining list were empty, then $n / p = 1$, the other remaining list would be empty too, and the original lists would both be the single prime $p$. So $n / p \ge 2$, and $n / p$ would be an integer smaller than $n$ with two different prime factorizations.
>
> Second, $k \ge 2$ and $l \ge 2$. Suppose $k = 1$. Then $n = p_1$ is prime. The prime $q_1$ is a positive divisor of $n$ other than $1$, so $q_1 = n$ by [Definition: Prime number](../chapters/contrapositive-contradiction.llms.md#def-prime). Then $q_1 = p_1$ is a prime on both lists. The same argument with the lists swapped gives $l \ge 2$.
>
> So $p_1 \ne q_1$. If $p_1 > q_1$, swap the names of the two lists, so that $p_1 < q_1$. Let $Q = q_2 \cdots q_l$. It is a product of $l - 1 \ge 1$ primes, so $Q \ge 2$. Let
>
> $$m = n - p_1 Q.
> \tag{6}$$
>
> Then
>
> $$\begin{aligned}
> m
> &= q_1 Q - p_1 Q
> && \text{(} n = q_1 Q \text{)}
> \\&= (q_1 - p_1) Q.
> && \text{(distributive law)}
> \end{aligned}
> \tag{7}$$
>
> Since $q_1 - p_1 \ge 1$ and $Q \ge 2$, $m \ge 2$. Since $p_1 Q > 0$, $m < n$. Also
>
> $$\begin{aligned}
> m
> &= p_1 p_2 \cdots p_k - p_1 Q
> && \text{(} n = p_1 p_2 \cdots p_k \text{)}
> \\&= p_1 r,
> && \text{(distributive law)}
> \end{aligned}
> \tag{8}$$
>
> where $r = p_2 \cdots p_k - Q$. The number $r$ is an integer ([Remark: Facts about integers used without proof](../chapters/direct-proof.llms.md#rem-integer-closure)), and $r = m / p_1 > 0$.
>
> Now we build two prime factorizations of $m$. Each is sorted after its parts are put together. The first is $p_1$ together with a prime factorization of $r$ when $r \ge 2$, which exists by the existence part, or $p_1$ alone when $r = 1$. It has $p_1$ on it. The second is $q_2, \ldots, q_l$ together with a prime factorization of $q_1 - p_1$ when $q_1 - p_1 \ge 2$, or $q_2, \ldots, q_l$ alone when $q_1 - p_1 = 1$. None of $q_2, \ldots, q_l$ is $p_1$, since no prime is on both of the original lists. Suppose $p_1$ were on the prime factorization of $q_1 - p_1$. Then $q_1 - p_1 = p_1 t$ for some integer $t$, so $q_1 = p_1 (t + 1)$, and $p_1 \mid q_1$. Since $q_1$ is prime and $p_1 \ge 2$, that would make $p_1 = q_1$, which is false. So $p_1$ is not on the second prime factorization of $m$, and the two prime factorizations of $m$ are different.
>
> So $m$ is an integer in ${\mathopen{}\left\{2, \ldots, n - 1\right\}\mathclose{}}$ with two different prime factorizations. That contradicts the choice of $n$ as the smallest such integer. So every integer $n \ge 2$ has only one prime factorization.

> **NOTE:**
>
> **Example 4 (Using uniqueness of prime factorizations)** Since $84 = 4 \cdot 21 = 2 \cdot 2 \cdot 3 \cdot 7$, the prime factorization of $84$ is $2, 2, 3, 7$. By [Theorem 2](#thm-fundamental-arithmetic), that is its only prime factorization. So every way of writing $84$ as a product of primes uses two $2$s, one $3$ and one $7$. For example, $84 = 12 \cdot 7 = 2 \cdot 6 \cdot 7 = 2 \cdot 2 \cdot 3 \cdot 7$ ends at the same list, and no product of primes that includes $5$ equals $84$.

> **NOTE:**
>
> **Definition 4 (Sequence)** A **[sequence](https://en.wiktionary.org/wiki/sequence)** in a set $S$ ([Wikipedia contributors 2026e](#ref-wikipedia_sequence)) is a [function](../chapters/functions.llms.md#def-function) $a : \mathopen{}\left\{1, 2, 3, \ldots\right\}\mathclose{} \to S$ from the [positive integers](../chapters/direct-proof.llms.md#def-positive-integer) to $S$. Its value $a(n)$ is written $a_n$, and the sequence is written $(a_n)$ or $a_1, a_2, a_3, \ldots$.

> **NOTE:**
>
> **Definition 5 (Term of a sequence)** The value $a_n$ of a sequence $(a_n)$ ([Definition 4](#def-sequence)) is called its $n$th **term**.

> **NOTE:**
>
> **Example 5 (Sequences)**  
>
> - $a_n = \frac{1}{n}$ is the sequence $1, \frac{1}{2}, \frac{1}{3}, \frac{1}{4}, \ldots$; its third term is $a_3 = \frac{1}{3}$.
> - $b_n = (-1)^n$ is the sequence $-1, 1, -1, 1, \ldots$: a sequence can repeat values.
> - The die rolls $4, 1, 4$ form a finite sequence of length $3$, with $a_1 = 4$, $a_2 = 1$, and $a_3 = 4$. As a set, ${\mathopen{}\left\{4, 1, 4\right\}\mathclose{}} = {\mathopen{}\left\{1, 4\right\}\mathclose{}}$, but as a sequence, the order and the repeats matter.

Show code

``` downlit
n <- 1:10
sequence_labels <- c("a_n = 1/n", "b_n = (-1)^n")
sequences <- data.frame(
  n = rep(n, 2),
  sequence = factor(
    rep(sequence_labels, each = length(n)),
    levels = sequence_labels
  ),
  term = c(1 / n, (-1)^n)
)

sequences_plot <- ggplot2::ggplot(sequences) +
  ggplot2::aes(x = n, y = term) +
  ggplot2::geom_point(size = 2.5, colour = "#0072B2") +
  ggplot2::facet_wrap(~sequence, scales = "free_y") +
  ggplot2::scale_x_continuous(breaks = n) +
  ggplot2::labs(x = "Index, n", y = "Term value") +
  ggplot2::theme_minimal()

if (knitr::is_html_output()) {
  htmltools::div(
    role = "img",
    `aria-label` = fig_alt,
    plotly::ggplotly(sequences_plot)
  )
} else {
  sequences_plot
}
```

Figure 1: The first ten [terms](#def-sequence-term) of the [sequences](#def-sequence) $a_n = 1/n$ and $b_n = (-1)^n$ of [Example 5](#exm-sequence), plotted against $n$. The terms of $b_n$ take only two [values](../chapters/functions.llms.md#def-value).

> **NOTE:**
>
> **Definition 6 (Finite sequence)** Let $S$ be a set. A **[finite sequence](https://en.wikipedia.org/wiki/Finite_sequence)** of length $n$ is a function from ${\mathopen{}\left\{1, \ldots, n\right\}\mathclose{}}$ to $S$, written $a_1, \ldots, a_n$.

> **NOTE:**
>
> **Definition 7 (Recursively defined sequence)** Let $n_0$ be an [integer](../chapters/direct-proof.llms.md#def-integers) and $m$ a positive integer. A [sequence](#def-sequence) $a_{n_0}, a_{n_0 + 1}, \ldots$ is **recursively defined** ([Wikipedia contributors 2026d](#ref-wikipedia_recurrence_relation)) by two things:
>
> 1.  **Initial [terms](#def-sequence-term):** specific [values](../chapters/functions.llms.md#def-value) for $a_{n_0}, \ldots, a_{n_0 + m - 1}$.
> 2.  **Recurrence:** a rule that gives $a_n$ from the $m$ entries $a_{n-1}, \ldots, a_{n-m}$ just before it, for every integer $n \ge n_0 + m$.
>
> The initial terms and the recurrence together fix every [term](#def-sequence-term): the first $m$ entries are given, and each later entry follows from the $m$ entries before it.

> **NOTE:**
>
> **Example 6 (Powers of 3)** The [sequence](#def-sequence) $a_0, a_1, \ldots$ with initial [term](#def-sequence-term) $a_0 = 1$ and recurrence $a_n = 3 a_{n-1}$ for $n \ge 1$ has $m = 1$, and its [terms](#def-sequence-term) are $1, 3, 9, 27, \ldots$ A [proof by induction](#def-proof-by-induction) shows $a_n = 3^n$ for every [integer](../chapters/direct-proof.llms.md#def-integers) $n \ge 0$, using the recurrence in the inductive step: if $a_{n-1} = 3^{n-1}$, then $a_n = 3 \cdot 3^{n-1} = 3^n$.

> **NOTE:**
>
> **Definition 8 (Fibonacci sequence)** The **[Fibonacci sequence](https://en.wiktionary.org/wiki/Fibonacci_sequence)** $F_1, F_2, \ldots$ ([Wikipedia contributors 2026a](#ref-wikipedia_fibonacci_sequence)) is the [recursively defined sequence](#def-recursive-sequence) with $m = 2$, initial [terms](#def-sequence-term) $F_1 = 1$ and $F_2 = 1$, and recurrence $F_n = F_{n-1} + F_{n-2}$ for every [integer](../chapters/direct-proof.llms.md#def-integers) $n \ge 3$.

> **NOTE:**
>
> **Example 7 (The first Fibonacci numbers)** $F_3 = F_2 + F_1 = 1 + 1 = 2$, $F_4 = F_3 + F_2 = 2 + 1 = 3$, $F_5 = F_4 + F_3 = 3 + 2 = 5$, and $F_6 = F_5 + F_4 = 5 + 3 = 8$. So the [sequence](#def-sequence) begins $1, 1, 2, 3, 5, 8, \ldots$

> **NOTE:**
>
> **Example 8 (Every term of the Fibonacci sequence is less than a power of 2)** Let $F_1, F_2, \ldots$ be the [Fibonacci sequence](#def-fibonacci-sequence). To prove $F_n < 2^n$ for every [positive integer](../chapters/direct-proof.llms.md#def-positive-integer) $n$, let $P(n)$ be the [inequality](../chapters/direct-proof.llms.md#def-inequality) $F_n < 2^n$ and use [Definition 2](#def-strong-induction) with $n_0 = 1$.
>
> **[Base cases](#def-proof-by-induction),** $n = 1$ and $n = 2$. The step below uses the two entries $F_{n-1}$ and $F_{n-2}$ before $F_n$, which do not exist for $n = 1$ and $n = 2$, so these two cases are shown directly:
>
> $$\begin{aligned}
> F_1 &= 1 < 2 = 2^1
> && \text{(} 1 < 2 \text{)}
> \\
> F_2 &= 1 < 4 = 2^2.
> && \text{(} 1 < 4 \text{)}
> \end{aligned}$$
>
> **Step of the [strong induction](#def-strong-induction),** $n \ge 3$. Let $n \ge 3$, and suppose $P(k)$ holds for every [integer](../chapters/direct-proof.llms.md#def-integers) $k$ with $1 \le k < n$. Then $k = n - 1$ and $k = n - 2$ both satisfy $1 \le k < n$, so $F_{n-1} < 2^{n-1}$ and $F_{n-2} < 2^{n-2}$. Therefore
>
> $$\begin{aligned}
> F_n
> &= F_{n-1} + F_{n-2}
> && \text{(definition of } F_n \text{, since } n \ge 3 \text{)}
> \\
> &< 2^{n-1} + 2^{n-2}
> && \text{(strong induction hypothesis, twice)}
> \\
> &< 2^{n-1} + 2^{n-1}
> && \text{(} 2^{n-2} < 2^{n-1} \text{)}
> \\
> &= 2 \cdot 2^{n-1}
> && \text{(} a + a = 2a \text{)}
> \\
> &= 2^n,
> && \text{(} 2 \cdot 2^{n-1} = 2^n \text{)}
> \end{aligned}$$
>
> which is $P(n)$. By [Definition 2](#def-strong-induction), $F_n < 2^n$ for every positive integer $n$.

# 4 A proof by induction that fails

> **NOTE:**
>
> **Example 9 (A proof by induction that fails)** Claim (false): in every group of $n \ge 1$ horses, all the horses are the same color.
>
> “Proof”:
>
> - **Base case.** A group of 1 horse has only one color.
> - **Inductive step.** Suppose every group of $k$ horses is all one color, and take a group of $k + 1$ horses. Leaving out the first horse leaves $k$ horses, which are all one color, and leaving out the last horse leaves $k$ horses, which are all one color. The horses in the middle are in both groups, so the two colors are the same, and all $k + 1$ horses are one color.
>
> The inductive step fails for $k = 1$: a group of 2 horses splits into two groups of 1 horse with no horse in both, so nothing links the two colors. So $P(1)$ does not imply $P(2)$, and the chain of implications breaks at its first link. An inductive step has to work for *every* $k \ge n_0$, including the smallest.

> **NOTE:**
>
> *Remark 6* (Further reading).
>
> - Richard Hammack’s [*Book of Proof*](https://richardhammack.github.io/BookOfProof/) covers induction, including strong induction, in Chapter 10.
> - Oscar Levin’s [*Discrete Mathematics: An Open Introduction*](https://discrete.openmathbooks.org/dmoi4.html) covers induction and strong induction in Chapter 4, beside sequences and recurrences.
> - Velleman ([2019](#ref-velleman2019prove)) is a structured introduction to proof techniques, including [proof by induction](#def-proof-by-induction).
> - James Aspnes’s [*Notes on Discrete Mathematics*](http://www.cs.yale.edu/homes/aspnes/classes/202/notes.pdf), for Yale’s CPSC 202, cover induction and recursion together in Chapter 5.
> - Stanford’s CS 103 posts an [induction proofwriting checklist](https://web.stanford.edu/class/archive/cs/cs103/cs103.1272/induction_checklist) of what to check in a proof by induction.
> - Barker-Plummer, Barwise and Etchemendy’s [*Language, Proof and Logic*](https://www.gradegrinder.net/Products/lpl-index.html) (2nd edition, CSLI Publications) covers inductive definitions and induction in Chapter 16. It is optional reading, since the book is not free.

# Definitions on this page

- [Definition 1 (Proof by induction)](#def-proof-by-induction)
- [Definition 2 (Proof by strong induction)](#def-strong-induction)
- [Definition 3 (Prime factorization)](#def-prime-factorization)
- [Definition 4 (Sequence)](#def-sequence)
- [Definition 5 (Term of a sequence)](#def-sequence-term)
- [Definition 6 (Finite sequence)](#def-finite-sequence)
- [Definition 7 (Recursively defined sequence)](#def-recursive-sequence)
- [Definition 8 (Fibonacci sequence)](#def-fibonacci-sequence)

# References

Velleman, Daniel J. 2019. *How to Prove It: A Structured Approach*. 3rd ed. Cambridge University Press. <https://doi.org/10.1017/9781108539890>.

Wikipedia contributors. 2026a. *Fibonacci Sequence — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Fibonacci_sequence>.

Wikipedia contributors. 2026b. *Fundamental Theorem of Arithmetic — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Fundamental_theorem_of_arithmetic>.

Wikipedia contributors. 2026c. *Mathematical Induction — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Mathematical_induction>.

Wikipedia contributors. 2026d. *Recurrence Relation — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Recurrence_relation>.

Wikipedia contributors. 2026e. *Sequence — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Sequence>.

Back to top
