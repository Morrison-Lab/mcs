# Growth Rates

Code

Published

Last modified: 2026-12-04 15:34:58 (PST)

> **NOTE:**
>
> *Remark*. The running time of an [algorithm](expressions-algorithms.llms.md#def-algorithm) is a [function](functions.llms.md#def-function) of the size $n$ of its [input](functions.llms.md#def-argument). To compare running times, we ignore fixed factors and small inputs. This page defines the notation for that comparison.

# 1 Upper bounds

> **NOTE:**
>
> **Definition 1 (Big-O)** Let $f$ and $g$ be [functions](functions.llms.md#def-function) from the [positive integers](chapters/direct-proof.llms.md#def-positive-integer) to the [real numbers](chapters/sets.llms.md#def-real-numbers). Then $f(n)$ is **big-O** of $g(n)$ ([Wikipedia contributors 2026a](#ref-wikipedia_big_o_notation)), written $f(n) = O(g(n))$, when there exist a [real number](number-systems.llms.md#def-real-numbers) $c > 0$ and a [positive integer](chapters/direct-proof.llms.md#def-positive-integer) $N$ such that, for every integer $n \ge N$, $$|f(n)| \le c \, |g(n)|.$$ In words, from some point $N$ on, the [absolute value](https://morrison-lab.github.io/mds/algebra-basics.html#def-absolute-value) of $f(n)$ is at most a fixed multiple $c$ of the absolute value of $g(n)$. The “there exist” is an [existential quantifier](proof-writing.llms.md#def-existential-quantifier), and the “for every” is a [universal quantifier](proof-writing.llms.md#def-universal-quantifier).

> **NOTE:**
>
> **Definition 2 (Witnesses)** A [real number](chapters/sets.llms.md#def-real-numbers) $c > 0$ and a [positive integer](chapters/direct-proof.llms.md#def-positive-integer) $N$ for which the inequality in [Definition 1](#def-big-o) holds for every integer $n \ge N$ are a pair of **witnesses** for $f(n) = O(g(n))$. Some books write $n_0$ for $N$.

> **NOTE:**
>
> **Example 1 (The function** $3n + 5$ is big-O of $n$)  
>
> Let $f(n) = 3n + 5$ and $g(n) = n$. To show $f(n) = O(g(n))$ by [Definition 1](#def-big-o), choose the witnesses ([Definition 2](#def-witness)) $c = 4$ and $N = 5$. For every [natural number](number-systems.llms.md#def-natural-numbers) $n \ge 5$,
>
> $$\begin{aligned}
> |f(n)|
> &= 3n + 5
> && \text{(} 3n + 5 > 0 \text{)}
> \\
> &\le 3n + n
> && \text{(} 5 \le n \text{, since } n \ge 5 \text{)}
> \\
> &= 4n
> && \text{(} 3n + n = 4n \text{)}
> \\
> &= 4 \, |g(n)|,
> && \text{(} n = |n| \text{, since } n \ge 0 \text{)}
> \end{aligned}$$
>
> which is the [inequality](proof-writing.llms.md#def-inequality) in [Definition 1](#def-big-o) with $c = 4$. Hence $3n + 5 = O(n)$.

# 2 Lower bounds

> **NOTE:**
>
> **Definition 3 (Big-Omega)** Let $f$ and $g$ be [functions](functions.llms.md#def-function) from the [positive integers](chapters/direct-proof.llms.md#def-positive-integer) to the [real numbers](chapters/sets.llms.md#def-real-numbers). Then $f(n)$ is **big-Omega** of $g(n)$ ([Wikipedia contributors 2026a](#ref-wikipedia_big_o_notation)), written $f(n) = \Omega(g(n))$, when there exist a [real number](number-systems.llms.md#def-real-numbers) $c > 0$ and a [positive integer](chapters/direct-proof.llms.md#def-positive-integer) $N$ such that, for every integer $n \ge N$, $$|f(n)| \ge c \, |g(n)|.$$ In words, from some point $N$ on, the [absolute value](https://morrison-lab.github.io/mds/algebra-basics.html#def-absolute-value) of $f(n)$ is at least a fixed positive multiple $c$ of the absolute value of $g(n)$. As for big-O, such $c$ and $N$ are a pair of witnesses ([Definition 2](#def-witness)) for $f(n) = \Omega(g(n))$. Dividing by $c$ shows that $f(n) = \Omega(g(n))$ exactly when $g(n) = O(f(n))$ in the sense of [Definition 1](#def-big-o).

> **NOTE:**
>
> **Example 2 (The function** $3n + 5$ is big-Omega of $n$)  
>
> Let $f(n) = 3n + 5$ and $g(n) = n$. To show $f(n) = \Omega(g(n))$ by [Definition 3](#def-big-omega), choose the witnesses ([Definition 2](#def-witness)) $c = 3$ and $N = 1$. For every [natural number](number-systems.llms.md#def-natural-numbers) $n \ge 1$,
>
> $$\begin{aligned}
> |f(n)|
> &= 3n + 5
> && \text{(} 3n + 5 > 0 \text{)}
> \\
> &\ge 3n
> && \text{(} 5 \ge 0 \text{)}
> \\
> &= 3 \, |g(n)|,
> && \text{(} n = |n| \text{, since } n \ge 0 \text{)}
> \end{aligned}$$
>
> which is the [inequality](proof-writing.llms.md#def-inequality) in [Definition 3](#def-big-omega) with $c = 3$. Hence $3n + 5 = \Omega(n)$.

# 3 Matching bounds

> **NOTE:**
>
> **Definition 4 (Big-Theta)** Let $f$ and $g$ be [functions](functions.llms.md#def-function) from the [positive integers](chapters/direct-proof.llms.md#def-positive-integer) to the [real numbers](chapters/sets.llms.md#def-real-numbers). Then $f(n)$ is **big-Theta** of $g(n)$ ([Wikipedia contributors 2026a](#ref-wikipedia_big_o_notation)), written $f(n) = \Theta(g(n))$, when both $f(n) = O(g(n))$ ([big-O](#def-big-o)) and $f(n) = \Omega(g(n))$ ([big-Omega](#def-big-omega)). In words, $f(n)$ and $g(n)$ are within fixed multiples of each other, from some point on.

> **NOTE:**
>
> **Example 3 (The function** $3n + 5$ is big-Theta of $n$) Let $f(n) = 3n + 5$ and $g(n) = n$. By [Example 1](#exm-big-o), $f(n) = O(n)$, and by [Example 2](#exm-big-omega), $f(n) = \Omega(n)$. Therefore $f(n) = \Theta(n)$ by [Definition 4](#def-big-theta).

# 4 Proving and checking bounds

> **NOTE:**
>
> *Remark 1* (Proving a bound with witnesses). To prove $f(n) = O(g(n))$ ([Definition 1](#def-big-o)), name a pair of witnesses ([Definition 2](#def-witness)) $c$ and $N$, then verify that $\mathopen{}\left|f(n)\right|\mathclose{} \le c \mathopen{}\left|g(n)\right|\mathclose{}$ for every integer $n \ge N$. [Example 1](#exm-big-o) does this. A proof of $f(n) = \Omega(g(n))$ ([Definition 3](#def-big-omega)) works the same way, with the inequality reversed. [Example 2](#exm-big-omega) does this. To disprove $f(n) = O(g(n))$, show that no pair of witnesses works: for every $c > 0$ and every $N$, find an integer $n \ge N$ with $\mathopen{}\left|f(n)\right|\mathclose{} > c \mathopen{}\left|g(n)\right|\mathclose{}$. The [Recurrence Relations and Growth Rates](chapters/recurrences-growth.llms.md) chapter, a separate page, works one such disproof and explains why it cannot fix $c$ and $N$ in advance ([Remark: How to disprove a big-O bound](chapters/recurrences-growth.llms.md#rem-disprove-big-o)).

> **NOTE:**
>
> **Theorem 1 (Limit test: a finite limit of** $\mathopen{}\left|f(n)\right|\mathclose{} / \mathopen{}\left|g(n)\right|\mathclose{}$ makes $f(n) = O(g(n))$) Let $f$ and $g$ be [functions](chapters/functional-programming.llms.md#def-function) from the [positive integers](chapters/direct-proof.llms.md#def-positive-integer) to the [real numbers](chapters/sets.llms.md#def-real-numbers), with $g(n)$ nonzero ($g(n) \ne 0$) for every $n$ from some point on, and let $r(n) = \mathopen{}\left|f(n)\right|\mathclose{} / \mathopen{}\left|g(n)\right|\mathclose{}$ for those $n$. Write $r(n) \to L$ when $L$ is the [limit](https://morrison-lab.github.io/mds/algebra-polynomials.html#def-sequence-limit) of $r(n)$ as $n \to \infty$. If the ratio $r(n)$ has a finite limit, then $f(n)$ is big-O of $g(n)$ ([Definition 1](#def-big-o)):
>
> $$\mathopen{}\left(r(n) \to L \text{ for a real number } L\right)\mathclose{}
> \implies
> f(n) = O(g(n)).
> \tag{1}$$
>
> More precisely:
>
> 1.  If $r(n) \to L$ for a real number $L$, then $f(n) = O(g(n))$, as in [Equation 1](#eq-limit-test).
> 2.  If $r(n) \to L$ for a real number $L > 0$, then $f(n) = \Theta(g(n))$ ([Definition 4](#def-big-theta)).
> 3.  If $r(n) \to 0$, then $f(n) = \Omega(g(n))$ ([Definition 3](#def-big-omega)) is false.
> 4.  If $r(n) \to \infty$, meaning that for every real number $M$ there is an $N$ with $r(n) > M$ for every $n \ge N$, then $f(n) = O(g(n))$ is false.

> **NOTE:**
>
> *Proof*. Let $N_0$ be a positive integer with $g(n) \ne 0$ for every $n \ge N_0$. In each part below, a larger $N$ still has the property it was chosen for, so we take every $N$ to be at least $N_0$.
>
> 1.  Take $\varepsilon = 1$ in the definition of the limit. It gives an $N$ with $r(n) \in {B_{1}\mathopen{}\left(L\right)\mathclose{}}$ for every $n \ge N$, where ${B_{1}\mathopen{}\left(L\right)\mathclose{}}$ is the open ball ([Definition: Open ball](https://morrison-lab.github.io/mds/vector-calculus-hessian.html#def-ball)) of radius $1$ around $L$. Then $r(n) < L + 1$, so $\mathopen{}\left|f(n)\right|\mathclose{} \le (L + 1) \mathopen{}\left|g(n)\right|\mathclose{}$ for every $n \ge N$. Since $r(n) \ge 0$, also $L \ge 0$, so $L + 1 > 0$. Hence $c = L + 1$ and $N$ are witnesses ([Definition 2](#def-witness)) for $f(n) = O(g(n))$.
> 2.  Part 1 gives $f(n) = O(g(n))$. Taking $\varepsilon = L / 2$ gives an $N$ with $r(n) \in {B_{L / 2}\mathopen{}\left(L\right)\mathclose{}}$ for every $n \ge N$. Then $r(n) > L / 2$, so $\mathopen{}\left|f(n)\right|\mathclose{} \ge (L / 2) \mathopen{}\left|g(n)\right|\mathclose{}$ for every $n \ge N$. Hence $c = L / 2$ and $N$ are witnesses for $f(n) = \Omega(g(n))$. Both bounds hold, so $f(n) = \Theta(g(n))$.
> 3.  Suppose $c > 0$ and $N$ were witnesses for $f(n) = \Omega(g(n))$, so that $r(n) \ge c$ for every $n \ge N$. Taking $\varepsilon = c$ in the definition of the limit gives an $N'$ with $r(n) < c$ for every $n \ge N'$. An $n$ at least both $N$ and $N'$ has $r(n) \ge c$ and $r(n) < c$, which is impossible.
> 4.  Suppose $c > 0$ and $N$ were witnesses for $f(n) = O(g(n))$, so that $r(n) \le c$ for every $n \ge N$. Taking $M = c$ gives an $N'$ with $r(n) > c$ for every $n \ge N'$. An $n$ at least both $N$ and $N'$ has $r(n) \le c$ and $r(n) > c$, which is impossible.

> **NOTE:**
>
> *Remark 2* (Limits are a shortcut, not a replacement). [Theorem 1](#thm-limit-test) turns a limit into witnesses ([Definition 2](#def-witness)). When the limit is easy to find, it saves choosing $c$ and $N$ by hand. It says nothing when the limit does not exist, and a bound can still hold then. For $f(n) = \mathopen{}\left(2 + (-1)^n\right)\mathclose{} n$ and $g(n) = n$, the ratio $\mathopen{}\left|f(n)\right|\mathclose{} / \mathopen{}\left|g(n)\right|\mathclose{}$ alternates between $1$ and $3$, so it has no limit. Yet $c = 3$, $N = 1$ are witnesses for $f(n) = O(n)$, and $c = 1$, $N = 1$ are witnesses for $f(n) = \Omega(n)$, so $f(n) = \Theta(n)$ ([Definition 4](#def-big-theta)). In such cases, the witness method ([Remark 1](#rem-witness-method)) settles the bound.

> **NOTE:**
>
> **Theorem 2 (L’Hôpital’s rule: if** $F'(x) / G'(x) \to L$, then $F(x) / G(x) \to L$) Let $F$ and $G$ be [functions](chapters/functional-programming.llms.md#def-function) of a real variable $x$ that tend to infinity ($F(x) \to \infty$ and $G(x) \to \infty$) as $x \to \infty$. Suppose both are [differentiable](https://morrison-lab.github.io/mds/calculus-derivatives.html#def-differentiable) from some point on, with $G'(x)$ nonzero ($G'(x) \ne 0$) there, and suppose $F'(x) / G'(x) \to L$ as $x \to \infty$ for a real number $L$. Then the ratio $F(x) / G(x)$ has the same limit ([Wikipedia contributors 2026b](#ref-wikipedia_lhopitals_rule)):
>
> $$\frac{F'(x)}{G'(x)} \to L
> \implies
> \frac{F(x)}{G(x)} \to L.
> \tag{2}$$
>
> In particular, the values at the positive integers have that limit too: $F(n) / G(n) \to L$ as $n \to \infty$.

> **NOTE:**
>
> *Proof*. The proof uses the mean value theorem from calculus, so this page omits it. Wikipedia contributors ([2026b](#ref-wikipedia_lhopitals_rule)) gives one.

> **NOTE:**
>
> **Example 4 (Comparing** $\ln n$ with $n$ by a limit)  
>
> To find the limit in [Theorem 1](#thm-limit-test), we can replace $n$ with a real variable $x$ and use [Theorem 2](#thm-lhopital). Let $f(n) = \ln n$ and $g(n) = n$, with $F(x) = \ln x$ and $G(x) = x$ for $x \ge 1$. Both $F(x)$ and $G(x)$ tend to $\infty$ as $x \to \infty$. Their derivatives give
>
> $$\begin{aligned}
> \frac{F'(x)}{G'(x)}
> &= \frac{1 / x}{1}
> && \text{(the derivatives of } \ln x \text{ and } x \text{)}
> \\
> &= \frac{1}{x},
> && \text{(dividing by } 1 \text{)}
> \end{aligned}
> \tag{3}$$
>
> which tends to $0$ as $x \to \infty$. By [Theorem 2](#thm-lhopital), $\ln n / n \to 0$. Then part 1 of [Theorem 1](#thm-limit-test) gives $\ln n = O(n)$, and part 3 shows that $\ln n = \Omega(n)$ is false.

# Definitions on this page

- [Definition 1 (Big-O)](#def-big-o)
- [Definition 2 (Witnesses)](#def-witness)
- [Definition 3 (Big-Omega)](#def-big-omega)
- [Definition 4 (Big-Theta)](#def-big-theta)

# References

Wikipedia contributors. 2026a. *Big O Notation — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Big_O_notation>.

Wikipedia contributors. 2026b. *L’Hôpital’s Rule — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/L%27H%C3%B4pital%27s_rule>.

Back to top
