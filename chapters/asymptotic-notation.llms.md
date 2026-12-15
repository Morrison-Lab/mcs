# Asymptotic Notation

Code

Big-O, big-Omega, big-Theta and little-o notation, and how to disprove a bound

Published

Last modified: 2026-12-15 13:01:02 (PST)

> **NOTE:**
>
> Kameron Decker Harris’s Fall 2026 lecture notes and the course calendar choose the topics of this chapter. Those notes name [recurrence relations](../chapters/recurrences-growth.llms.md#def-recurrence-relation) and order of growth as the topics after [recursive algorithms](../chapters/recursion.llms.md#def-recursive-algorithm). Recurrence relations are on the [Recurrence Relations](../chapters/recurrences-growth.llms.md) page, and common growth rates on the [Growth Rates](../chapters/growth-rates.llms.md) page.
>
> Everything on this page is new: the exercises, the examples, the [theorems](../chapters/direct-proof.llms.md#def-theorem), and their [proofs](../chapters/direct-proof.llms.md#def-proof). The [algorithm](../chapters/expressions-algorithms.llms.md#def-algorithm) `pal` comes from an earlier chapter of these notes.

# 1 Big-O and its relatives

> **NOTE:**
>
> **Exercise 1 (Which running time is better?)** One algorithm takes $100 n$ steps on an input of size $n$, and another takes $n^2$ steps. Compare $100 n$ with $n^2$ for $n = 10, 50, 100, 200, 1000$. Which algorithm takes fewer steps on small inputs, and which on large ones?

> **NOTE:**
>
> *Solution 1*.
>
> |   $n$   |  10  |  50  |  100  |  200  |  1000   |
> |:-------:|:----:|:----:|:-----:|:-----:|:-------:|
> | $100 n$ | 1000 | 5000 | 10000 | 20000 | 100000  |
> |  $n^2$  | 100  | 2500 | 10000 | 40000 | 1000000 |
>
> The second algorithm takes fewer steps when $n < 100$, and the two take the same number at $n = 100$. For every $n > 100$, $n^2 = n \cdot n > 100 n$, so the first algorithm takes fewer steps, and the ratio $n^2 / (100 n) = n / 100$ grows without bound. The factor 100 decides which is better on small inputs; the powers $n$ and $n^2$ decide which is better on large ones.

> **NOTE:**
>
> **Definition 1 (Big-O)** Let $f$ and $g$ be [functions](../chapters/functions.llms.md#def-function) from the [positive integers](../chapters/direct-proof.llms.md#def-positive-integer) to the [real numbers](../chapters/sets.llms.md#def-real-numbers). Then $f(n)$ is **[big-O](https://en.wikipedia.org/wiki/Big-O)** of $g(n)$ ([Wikipedia contributors 2026a](#ref-wikipedia_big_o_notation); [Arora and Barak 2009, sec. 0.3](#ref-arora2009computational)), written $f(n) = O(g(n))$, when there exist a [real number](../chapters/sets.llms.md#def-real-numbers) $c > 0$ and a [positive integer](../chapters/direct-proof.llms.md#def-positive-integer) $N$ such that, for every integer $n \ge N$, $$|f(n)| \le c \, |g(n)|.$$ In words, from some point $N$ on, the [absolute value](https://morrison-lab.github.io/mds/algebra-basics.html#def-absolute-value) of $f(n)$ is at most a fixed multiple $c$ of the absolute value of $g(n)$. The “there exist” is an [existential quantifier](../chapters/predicates-quantifiers.llms.md#def-existential-quantifier), and the “for every” is a [universal quantifier](../chapters/predicates-quantifiers.llms.md#def-universal-quantifier).

> **NOTE:**
>
> MIT’s 6.042J bounds sums and introduces asymptotic notation in [Lecture 13: Sums and Asymptotics](https://www.youtube.com/watch?v=X9eErxRjQEI) (84 min) ([Leighton and van Dijk 2010](#ref-leighton2010mcs)).

> **NOTE:**
>
> **Definition 2 (Witnesses)** A [real number](../chapters/sets.llms.md#def-real-numbers) $c > 0$ and a [positive integer](../chapters/direct-proof.llms.md#def-positive-integer) $N$ for which the inequality in [Definition 1](#def-big-o) holds for every integer $n \ge N$ are a pair of **[witnesses](https://en.wiktionary.org/wiki/witnesses)** for $f(n) = O(g(n))$. Some books write $n_0$ for $N$.

> **NOTE:**
>
> **Example 1 (The running time of `pal` is** $O(n)$) By [Example: The running time of `pal`](../chapters/recurrences-growth.llms.md#exm-pal-running-time), `pal` takes $T(n) = \mathopen{}\left\lfloor n / 2\right\rfloor\mathclose{} + 1$ steps on a string of $n$ symbols. For every natural number $n \ge 2$,
>
> $$\begin{aligned}
> \mathopen{}\left|T(n)\right|\mathclose{}
> &= \mathopen{}\left\lfloor n / 2\right\rfloor\mathclose{} + 1
> && \text{(} T(n) > 0 \text{)}
> \\&\le n / 2 + 1
> && \text{(definition of the floor)}
> \\&\le n / 2 + n / 2
> && \text{(} 1 \le n / 2 \text{, since } n \ge 2 \text{)}
> \\&= n,
> \end{aligned}$$
>
> so $c = 1$ and $N = 2$ are witnesses ([Definition 2](#def-witness)) for $T(n) = O(n)$ ([Definition 1](#def-big-o)). At $n = 1$, also $T(1) = 1 \le 1$, so $c = 1$ and $N = 1$ are witnesses too. Witnesses are not unique: any larger $c$ or $N$ works as well.

> **NOTE:**
>
> **Example 2 (Finding witnesses for** $2 n^3 + 40 = O(n^3)$) To prove $2 n^3 + 40 = O(n^3)$ ([Definition 1](#def-big-o)), we look for witnesses ([Definition 2](#def-witness)) $c$ and $N$. Since $2 n^3 + 40 > 2 n^3$, the term $2 n^3$ needs $c > 2$. With $c = 3$, the inequality $2 n^3 + 40 \le 3 n^3$ is the same as $40 \le n^3$, which holds when $n \ge 4$, since $4^3 = 64$, but not when $n = 3$, since $3^3 = 27$. So for every natural number $n \ge 4$,
>
> $$\begin{aligned}
> \mathopen{}\left|2 n^3 + 40\right|\mathclose{}
> &= 2 n^3 + 40
> && \text{(} 2 n^3 + 40 > 0 \text{)}
> \\&\le 2 n^3 + n^3
> && \text{(} 40 \le 64 \le n^3 \text{, since } n \ge 4 \text{)}
> \\&= 3 \mathopen{}\left|n^3\right|\mathclose{},
> \end{aligned}$$
>
> and $c = 3$, $N = 4$ are witnesses. A larger $c$ allows a smaller $N$: since $40 \le 40 n^3$ for every $n \ge 1$, the pair $c = 42$, $N = 1$ also works.

> **NOTE:**
>
> **Example 3 (The function** $3n + 5$ is big-O of $n$)  
>
> Let $f(n) = 3n + 5$ and $g(n) = n$. To show $f(n) = O(g(n))$ by [Definition 1](#def-big-o), choose the witnesses ([Definition 2](#def-witness)) $c = 4$ and $N = 5$. For every [natural number](../chapters/sets.llms.md#def-natural-numbers) $n \ge 5$,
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
> which is the [inequality](../chapters/direct-proof.llms.md#def-inequality) in [Definition 1](#def-big-o) with $c = 4$. Hence $3n + 5 = O(n)$.

> **NOTE:**
>
> *Remark 1* (The equals sign in big-O notation is one-way). $O(g(n))$ stands for the set of functions that are big-O of $g(n)$ ([Definition 1](#def-big-o)), and $f(n) = O(g(n))$ says that $f$ belongs to that set. Cormen et al. ([2009, sec. 3.1](#ref-cormen2009introduction)) write $f(n) = O(g(n))$ to mean that $f(n)$ is a member of the set $O(g(n))$. So $n = O(n^2)$ is true. But $n^2 = O(n)$ is false, and the statement cannot be read from right to left.

> **NOTE:**
>
> **Definition 3 (Big-Omega)** Let $f$ and $g$ be [functions](../chapters/functions.llms.md#def-function) from the [positive integers](../chapters/direct-proof.llms.md#def-positive-integer) to the [real numbers](../chapters/sets.llms.md#def-real-numbers). Then $f(n)$ is **[big-Omega](https://en.wikipedia.org/wiki/Big_O_notation#Family_of_Bachmann%E2%80%93Landau_notations)** of $g(n)$ ([Wikipedia contributors 2026a](#ref-wikipedia_big_o_notation)), written $f(n) = \Omega(g(n))$, when there exist a [real number](../chapters/sets.llms.md#def-real-numbers) $c > 0$ and a [positive integer](../chapters/direct-proof.llms.md#def-positive-integer) $N$ such that, for every integer $n \ge N$, $$|f(n)| \ge c \, |g(n)|.$$ In words, from some point $N$ on, the [absolute value](https://morrison-lab.github.io/mds/algebra-basics.html#def-absolute-value) of $f(n)$ is at least a fixed positive multiple $c$ of the absolute value of $g(n)$. As for big-O, such $c$ and $N$ are a pair of witnesses ([Definition 2](#def-witness)) for $f(n) = \Omega(g(n))$. Dividing by $c$ shows that $f(n) = \Omega(g(n))$ exactly when $g(n) = O(f(n))$ in the sense of [Definition 1](#def-big-o).

> **NOTE:**
>
> **Example 4 (**$2 n^3 + 40 = \Omega(n^3)$) For every natural number $n \ge 1$,
>
> $$\begin{aligned}
> \mathopen{}\left|2 n^3 + 40\right|\mathclose{}
> &= 2 n^3 + 40
> && \text{(} 2 n^3 + 40 > 0 \text{)}
> \\&\ge 2 n^3
> && \text{(} 40 \ge 0 \text{)}
> \\&= 2 \mathopen{}\left|n^3\right|\mathclose{},
> \end{aligned}$$
>
> so $c = 2$ and $N = 1$ are witnesses ([Definition 2](#def-witness)) for $2 n^3 + 40 = \Omega(n^3)$ ([Definition 3](#def-big-omega)).

> **NOTE:**
>
> **Example 5 (The function** $3n + 5$ is big-Omega of $n$)  
>
> Let $f(n) = 3n + 5$ and $g(n) = n$. To show $f(n) = \Omega(g(n))$ by [Definition 3](#def-big-omega), choose the witnesses ([Definition 2](#def-witness)) $c = 3$ and $N = 1$. For every [natural number](../chapters/sets.llms.md#def-natural-numbers) $n \ge 1$,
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
> which is the [inequality](../chapters/direct-proof.llms.md#def-inequality) in [Definition 3](#def-big-omega) with $c = 3$. Hence $3n + 5 = \Omega(n)$.

> **NOTE:**
>
> **Definition 4 (Big-Theta)** Let $f$ and $g$ be [functions](../chapters/functions.llms.md#def-function) from the [positive integers](../chapters/direct-proof.llms.md#def-positive-integer) to the [real numbers](../chapters/sets.llms.md#def-real-numbers). Then $f(n)$ is **[big-Theta](https://en.wikipedia.org/wiki/Big-Theta)** of $g(n)$ ([Wikipedia contributors 2026a](#ref-wikipedia_big_o_notation)), written $f(n) = \Theta(g(n))$, when both $f(n) = O(g(n))$ ([big-O](#def-big-o)) and $f(n) = \Omega(g(n))$ ([big-Omega](#def-big-omega)). In words, $f(n)$ and $g(n)$ are within fixed multiples of each other, from some point on.

> **NOTE:**
>
> **Example 6 (**$2 n^3 + 40 = \Theta(n^3)$) By [Example 2](#exm-cubic-big-o), $2 n^3 + 40 = O(n^3)$, and by [Example 4](#exm-cubic-big-omega), $2 n^3 + 40 = \Omega(n^3)$. So $2 n^3 + 40 = \Theta(n^3)$ by [Definition 4](#def-big-theta). The constant 40 and the factor 2 do not change how fast $2 n^3 + 40$ grows.

> **NOTE:**
>
> **Example 7 (The function** $3n + 5$ is big-Theta of $n$) Let $f(n) = 3n + 5$ and $g(n) = n$. By [Example 3](#exm-big-o), $f(n) = O(n)$, and by [Example 5](#exm-big-omega), $f(n) = \Omega(n)$. Therefore $f(n) = \Theta(n)$ by [Definition 4](#def-big-theta).

> **NOTE:**
>
> **Definition 5 (Little-o (dominates))** Let $f$ and $g$ be [functions](../chapters/functions.llms.md#def-function) from the [positive integers](../chapters/direct-proof.llms.md#def-positive-integer) to the [real numbers](../chapters/sets.llms.md#def-real-numbers). Then $f(n)$ is **little-o** of $g(n)$ ([Arora and Barak 2009, sec. 0.3](#ref-arora2009computational)), written $f(n) = o(g(n))$, when, for every [real number](../chapters/sets.llms.md#def-real-numbers) $\varepsilon> 0$, there exists a [positive integer](../chapters/direct-proof.llms.md#def-positive-integer) $N$ such that, for every integer $n \ge N$, $$|f(n)| \le \varepsilon\, |g(n)|.
> \tag{1}$$ In words, from some point on, the [absolute value](https://morrison-lab.github.io/mds/algebra-basics.html#def-absolute-value) of $f(n)$ is at most any fixed fraction $\varepsilon$ of the absolute value of $g(n)$, however small. When $f(n) = o(g(n))$, we also say that $g(n)$ **dominates** $f(n)$.

> **NOTE:**
>
> **Example 8 (A cubic dominates a quadratic)**  
>
> Let $f(n) = n^2$ and $g(n) = n^3$, and let $\varepsilon> 0$. Choose a [positive integer](../chapters/direct-proof.llms.md#def-positive-integer) $N \ge 1 / \varepsilon$. For every integer $n \ge N$,
>
> $$\begin{aligned}
> |f(n)|
> &= n^2
> && \text{(} n^2 \ge 0 \text{)}
> \\
> &= \frac{1}{n} \, n^3
> && \text{(} n \ne 0 \text{)}
> \\
> &\le \frac{1}{N} \, n^3
> && \text{(} n \ge N \text{)}
> \\
> &\le \varepsilon\, n^3
> && \text{(} N \ge 1 / \varepsilon\text{)}
> \\
> &= \varepsilon\, |g(n)|.
> && \text{(} n^3 \ge 0 \text{)}
> \end{aligned}
> \tag{2}$$
>
> So for every $\varepsilon> 0$ there is such an $N$, and $n^2 = o(n^3)$ by [Definition 5](#def-little-o): $n^3$ dominates $n^2$.

> **NOTE:**
>
> **Theorem 1 (Sums of big-O functions)** Let $f$, $g$ and $h$ be [functions](../chapters/functions.llms.md#def-function) from the [positive integers](../chapters/direct-proof.llms.md#def-positive-integer) to the [real numbers](../chapters/sets.llms.md#def-real-numbers). If $f(n)$ and $g(n)$ are both [big-O](#def-big-o) of $h(n)$, then so is their sum:
>
> $$f(n) + g(n) = O(h(n)).
> \tag{3}$$

> **NOTE:**
>
> *Proof*. Let $c_1$, $N_1$ be witnesses ([Definition 2](#def-witness)) for $f(n) = O(h(n))$, and $c_2$, $N_2$ witnesses for $g(n) = O(h(n))$. Let $N$ be the larger of $N_1$ and $N_2$. The triangle inequality ([Wikipedia contributors 2026c](#ref-wikipedia_triangle_inequality)) says that $\mathopen{}\left|x + y\right|\mathclose{} \le \mathopen{}\left|x\right|\mathclose{} + \mathopen{}\left|y\right|\mathclose{}$ for all real numbers $x$ and $y$. For every natural number $n \ge N$, both $n \ge N_1$ and $n \ge N_2$ hold, so
>
> $$\begin{aligned}
> \mathopen{}\left|f(n) + g(n)\right|\mathclose{}
> &\le \mathopen{}\left|f(n)\right|\mathclose{} + \mathopen{}\left|g(n)\right|\mathclose{}
> && \text{(triangle inequality)}
> \\&\le c_1 \mathopen{}\left|h(n)\right|\mathclose{} + c_2 \mathopen{}\left|h(n)\right|\mathclose{}
> && \text{(} n \ge N_1 \text{ and } n \ge N_2 \text{)}
> \\&= (c_1 + c_2) \mathopen{}\left|h(n)\right|\mathclose{}.
> \end{aligned}$$
>
> So $c_1 + c_2$ and $N$ are witnesses for $f(n) + g(n) = O(h(n))$.

# 2 Disproving a bound

> **NOTE:**
>
> **Exercise 2 (Is** $n \cdot 2^n$ big-O of $2^n$?) By [Theorem: A closed form for](../chapters/recurrences-growth.llms.md#thm-double-plus-power-closed) $b_n = 2 b_{n-1} + 2^n$, the sequence of [Example: The sequence](../chapters/recurrences-growth.llms.md#exm-double-plus-power-sequence) $b_n$, defined recursively has $b_n = n \cdot 2^n$. Show that $n \cdot 2^n = O(2^n)$ ([Definition 1](#def-big-o)) is false.

> **NOTE:**
>
> *Solution 2*. We use proof by contradiction ([Definition: Proof by contradiction](../chapters/contrapositive-contradiction.llms.md#def-proof-by-contradiction)). Suppose $n \cdot 2^n = O(2^n)$, with witnesses ([Definition 2](#def-witness)) $c > 0$ and $N$. Then $n \cdot 2^n \le c \cdot 2^n$ for every natural number $n \ge N$, and dividing by $2^n > 0$ gives $n \le c$ for every natural number $n \ge N$.
>
> Let $n = N + \mathopen{}\left\lfloor c\right\rfloor\mathclose{} + 1$, where $\mathopen{}\left\lfloor c\right\rfloor\mathclose{}$ is the floor ([Definition: Floor](../chapters/loop-invariants.llms.md#def-floor)) of $c$. Then $n$ is a natural number with $n \ge N$, so $n \le c$. But $\mathopen{}\left\lfloor c\right\rfloor\mathclose{} + 1 > c$ by the definition of the floor, and $N \ge 1$, so $n > c$. This is a contradiction, so $n \cdot 2^n = O(2^n)$ is false.

> **NOTE:**
>
> *Remark 2* (How to disprove a big-O bound). The statement $f(n) = O(g(n))$ ([Definition 1](#def-big-o)) says that there exist $c > 0$ and $N$ such that every $n \ge N$ has $\mathopen{}\left|f(n)\right|\mathclose{} \le c \mathopen{}\left|g(n)\right|\mathclose{}$. Its negation says that for every $c > 0$ and every $N$, some natural number $n \ge N$ has $\mathopen{}\left|f(n)\right|\mathclose{} > c \mathopen{}\left|g(n)\right|\mathclose{}$, by the rules for negating the existential ([Definition: Existential quantifier](../chapters/predicates-quantifiers.llms.md#def-existential-quantifier)) and universal ([Definition: Universal quantifier](../chapters/predicates-quantifiers.llms.md#def-universal-quantifier)) quantifiers. So a disproof cannot pick $c$ and $N$: like [Solution 2](#sol-not-big-o), it takes any $c$ and $N$ and finds such an $n$, which depends on $c$ and $N$. Checking that the inequality fails for a few chosen $c$ and $N$ is not a disproof.

> **NOTE:**
>
> *Remark 3* (Proving a bound with witnesses). To prove $f(n) = O(g(n))$ ([Definition 1](#def-big-o)), name a pair of witnesses ([Definition 2](#def-witness)) $c$ and $N$, then verify that $\mathopen{}\left|f(n)\right|\mathclose{} \le c \mathopen{}\left|g(n)\right|\mathclose{}$ for every integer $n \ge N$. [Example 3](#exm-big-o) does this. A proof of $f(n) = \Omega(g(n))$ ([Definition 3](#def-big-omega)) works the same way, with the inequality reversed. [Example 5](#exm-big-omega) does this. To disprove $f(n) = O(g(n))$, show that no pair of witnesses works: for every $c > 0$ and every $N$, find an integer $n \ge N$ with $\mathopen{}\left|f(n)\right|\mathclose{} > c \mathopen{}\left|g(n)\right|\mathclose{}$. The solution to [Exercise 2](#exr-not-big-o) works one such disproof, and [Remark 2](#rem-disprove-big-o) explains why it cannot fix $c$ and $N$ in advance.

> **NOTE:**
>
> **Theorem 2 (Limit test: a finite limit of** $\mathopen{}\left|f(n)\right|\mathclose{} / \mathopen{}\left|g(n)\right|\mathclose{}$ makes $f(n) = O(g(n))$) Let $f$ and $g$ be [functions](../chapters/functions.llms.md#def-function) from the [positive integers](../chapters/direct-proof.llms.md#def-positive-integer) to the [real numbers](../chapters/sets.llms.md#def-real-numbers), with $g(n)$ nonzero ($g(n) \ne 0$) for every $n$ from some point on, and let $r(n) = \mathopen{}\left|f(n)\right|\mathclose{} / \mathopen{}\left|g(n)\right|\mathclose{}$ for those $n$. Write $r(n) \to L$ when $L$ is the [limit](https://morrison-lab.github.io/mds/algebra-polynomials.html#def-sequence-limit) of $r(n)$ as $n \to \infty$. If the ratio $r(n)$ has a finite limit, then $f(n)$ is big-O of $g(n)$ ([Definition 1](#def-big-o)):
>
> $$\mathopen{}\left(r(n) \to L \text{ for a real number } L\right)\mathclose{}
> \implies
> f(n) = O(g(n)).
> \tag{4}$$
>
> More precisely:
>
> 1.  If $r(n) \to L$ for a real number $L$, then $f(n) = O(g(n))$, as in [Equation 4](#eq-limit-test).
> 2.  If $r(n) \to L$ for a real number $L > 0$, then $f(n) = \Theta(g(n))$ ([Definition 4](#def-big-theta)).
> 3.  If $r(n) \to 0$, then $f(n) = \Omega(g(n))$ ([Definition 3](#def-big-omega)) is false.
> 4.  If $r(n) \to \infty$, meaning that for every real number $M$ there is an $N$ with $r(n) > M$ for every $n \ge N$, then $f(n) = O(g(n))$ is false.

> **NOTE:**
>
> *Proof*. Let $N_0$ be a positive integer with $g(n) \ne 0$ for every $n \ge N_0$. In each part below, a larger $N$ still has the property it was chosen for, so we take every $N$ to be at least $N_0$.
>
> 1.  Take $\varepsilon = 1$ in the definition of the limit. It gives an $N$ with $r(n) \in {B_{1}\mathopen{}\left(L\right)\mathclose{}}$ for every $n \ge N$, where ${B_{1}\mathopen{}\left(L\right)\mathclose{}}$ is the open ball ([Definition 1 in Second Partial Derivatives and the Hessian (Vector Calculus and Optimization for Data Science)](https://morrison-lab.github.io/vcods/vector-calculus-hessian.html#def-ball)) of radius $1$ around $L$. Then $r(n) < L + 1$, so $\mathopen{}\left|f(n)\right|\mathclose{} \le (L + 1) \mathopen{}\left|g(n)\right|\mathclose{}$ for every $n \ge N$. Since $r(n) \ge 0$, also $L \ge 0$, so $L + 1 > 0$. Hence $c = L + 1$ and $N$ are witnesses ([Definition 2](#def-witness)) for $f(n) = O(g(n))$.
> 2.  Part 1 gives $f(n) = O(g(n))$. Taking $\varepsilon = L / 2$ gives an $N$ with $r(n) \in {B_{L / 2}\mathopen{}\left(L\right)\mathclose{}}$ for every $n \ge N$. Then $r(n) > L / 2$, so $\mathopen{}\left|f(n)\right|\mathclose{} \ge (L / 2) \mathopen{}\left|g(n)\right|\mathclose{}$ for every $n \ge N$. Hence $c = L / 2$ and $N$ are witnesses for $f(n) = \Omega(g(n))$. Both bounds hold, so $f(n) = \Theta(g(n))$.
> 3.  Suppose $c > 0$ and $N$ were witnesses for $f(n) = \Omega(g(n))$, so that $r(n) \ge c$ for every $n \ge N$. Taking $\varepsilon = c$ in the definition of the limit gives an $N'$ with $r(n) < c$ for every $n \ge N'$. An $n$ at least both $N$ and $N'$ has $r(n) \ge c$ and $r(n) < c$, which is impossible.
> 4.  Suppose $c > 0$ and $N$ were witnesses for $f(n) = O(g(n))$, so that $r(n) \le c$ for every $n \ge N$. Taking $M = c$ gives an $N'$ with $r(n) > c$ for every $n \ge N'$. An $n$ at least both $N$ and $N'$ has $r(n) \le c$ and $r(n) > c$, which is impossible.

> **NOTE:**
>
> *Remark 4* (Limits are a shortcut, not a replacement). [Theorem 2](#thm-limit-test) turns a limit into witnesses ([Definition 2](#def-witness)). When the limit is easy to find, it saves choosing $c$ and $N$ by hand. It says nothing when the limit does not exist, and a bound can still hold then. For $f(n) = \mathopen{}\left(2 + (-1)^n\right)\mathclose{} n$ and $g(n) = n$, the ratio $\mathopen{}\left|f(n)\right|\mathclose{} / \mathopen{}\left|g(n)\right|\mathclose{}$ alternates between $1$ and $3$, so it has no limit. Yet $c = 3$, $N = 1$ are witnesses for $f(n) = O(n)$, and $c = 1$, $N = 1$ are witnesses for $f(n) = \Omega(n)$, so $f(n) = \Theta(n)$ ([Definition 4](#def-big-theta)). In such cases, the witness method ([Remark 3](#rem-witness-method)) settles the bound.

> **NOTE:**
>
> **Theorem 3 (L’Hôpital’s rule: if** $F'(x) / G'(x) \to L$, then $F(x) / G(x) \to L$) Let $F$ and $G$ be [functions](../chapters/functions.llms.md#def-function) of a real variable $x$ that tend to infinity ($F(x) \to \infty$ and $G(x) \to \infty$) as $x \to \infty$. Suppose both are [differentiable](https://morrison-lab.github.io/mds/calculus-derivatives.html#def-differentiable) from some point on, with $G'(x)$ nonzero ($G'(x) \ne 0$) there, and suppose $F'(x) / G'(x) \to L$ as $x \to \infty$ for a real number $L$. Then the ratio $F(x) / G(x)$ has the same limit ([Wikipedia contributors 2026b](#ref-wikipedia_lhopitals_rule)):
>
> $$\frac{F'(x)}{G'(x)} \to L
> \implies
> \frac{F(x)}{G(x)} \to L.
> \tag{5}$$
>
> In particular, the values at the positive integers have that limit too: $F(n) / G(n) \to L$ as $n \to \infty$.

> **NOTE:**
>
> *Proof*. The proof uses the mean value theorem from calculus, so these notes omit it. Wikipedia contributors ([2026b](#ref-wikipedia_lhopitals_rule)) gives one.

> **NOTE:**
>
> **Example 9 (Comparing** $\ln n$ with $n$ by a limit)  
>
> To find the limit in [Theorem 2](#thm-limit-test), we can replace $n$ with a real variable $x$ and use [Theorem 3](#thm-lhopital). Let $f(n) = \ln n$ and $g(n) = n$, with $F(x) = \ln x$ and $G(x) = x$ for $x \ge 1$. Both $F(x)$ and $G(x)$ tend to $\infty$ as $x \to \infty$. Their derivatives give
>
> $$\begin{aligned}
> \frac{F'(x)}{G'(x)}
> &= \frac{1 / x}{1}
> && \text{(the derivatives of } \ln x \text{ and } x \text{)}
> \\
> &= \frac{1}{x},
> && \text{(dividing by } 1 \text{)}
> \end{aligned}
> \tag{6}$$
>
> which tends to $0$ as $x \to \infty$. By [Theorem 3](#thm-lhopital), $\ln n / n \to 0$. Then part 1 of [Theorem 2](#thm-limit-test) gives $\ln n = O(n)$, and part 3 shows that $\ln n = \Omega(n)$ is false.

> **NOTE:**
>
> - James Aspnes’s [*Notes on Discrete Mathematics*](http://www.cs.yale.edu/homes/aspnes/classes/202/notes.pdf), for Yale’s CPSC 202, cover sums in Chapter 6 and asymptotic notation, including big-O, in Chapter 7.

> **NOTE:**
>
> - The [Algorithmic Computability and Complexity](https://morrison-lab.github.io/acc/) notes use big-O notation to define [P and NP](https://morrison-lab.github.io/acc/p-and-np.html), the classes of problems that an algorithm can solve, or check a solution to, in polynomial time. Its [Reductions](https://morrison-lab.github.io/acc/reductions.html) page turns one problem into another, to show that the first is no harder than the second, and its [Kolmogorov complexity](https://morrison-lab.github.io/acc/kolmogorov-complexity.html) page measures the information in a string by the length of the shortest program that prints it.

# Definitions on this page

- [Definition 1 (Big-O)](#def-big-o)
- [Definition 2 (Witnesses)](#def-witness)
- [Definition 3 (Big-Omega)](#def-big-omega)
- [Definition 4 (Big-Theta)](#def-big-theta)
- [Definition 5 (Little-o (dominates))](#def-little-o)

# References

Arora, Sanjeev, and Boaz Barak. 2009. *Computational Complexity: A Modern Approach*. Cambridge University Press. <https://doi.org/10.1017/CBO9780511804090>.

Cormen, Thomas H., Charles E. Leiserson, Ronald L. Rivest, and Clifford Stein. 2009. *Introduction to Algorithms*. 3rd ed. MIT Press.

Leighton, Tom, and Marten van Dijk. 2010. *6.042J Mathematics for Computer Science, Fall 2010: Video Lectures*. MIT OpenCourseWare. <https://ocw.mit.edu/courses/6-042j-mathematics-for-computer-science-fall-2010/video_galleries/video-lectures/>.

Wikipedia contributors. 2026a. *Big O Notation — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Big_O_notation>.

Wikipedia contributors. 2026b. *L’Hôpital’s Rule — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/L%27H%C3%B4pital%27s_rule>.

Wikipedia contributors. 2026c. *Triangle Inequality — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Triangle_inequality>.

Back to top
