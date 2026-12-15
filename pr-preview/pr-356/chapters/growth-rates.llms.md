# Growth Rates

Code

- [Show All Code](javascript:void(0))

- [Hide All Code](javascript:void(0))

- 

  ------------------------------------------------------------------------

- [View Source](javascript:void(0))

Common growth rates, and counting the steps of loops

Published

Last modified: 2026-12-15 12:46:14 (PST)

> **NOTE:**
>
> Kameron Decker Harris’s Fall 2026 lecture notes and the course calendar choose the topics of this chapter. Those notes name [recurrence relations](../chapters/recurrences-growth.llms.md#def-recurrence-relation) and order of growth as the topics after [recursive algorithms](../chapters/recursion.llms.md#def-recursive-algorithm). Recurrence relations are on the [Recurrence Relations](../chapters/recurrences-growth.llms.md) page, and [big-O notation](../chapters/asymptotic-notation.llms.md#def-big-o) on the [Asymptotic Notation](../chapters/asymptotic-notation.llms.md) page.
>
> Everything on this page is new: the exercises, the examples, the [algorithms](../chapters/expressions-algorithms.llms.md#def-algorithm) `pal_loop`, `table`, and `pairs`, the [theorems](../chapters/direct-proof.llms.md#def-theorem), and their [proofs](../chapters/direct-proof.llms.md#def-proof). The algorithms `pal` and `root` come from earlier chapters of these notes.

# 1 Common growth rates

> **NOTE:**
>
> **Exercise 1 (Seven functions at** $n = 16$) Here $\log_2 n$ is the power to which 2 must be raised to give $n$, so $\log_2 16 = 4$ since $2^4 = 16$, and $n!$ is the product $1 \cdot 2 \cdots n$. Find the values at $n = 16$ of
>
> - $1$,
> - $\log_2 n$,
> - $n$,
> - $n \log_2 n$,
> - $n^2$,
> - $2^n$,
> - $n!$,
>
> and put the values in increasing order.

> **NOTE:**
>
> *Solution 1*.
>
> | $1$ | $\log_2 n$ | $n$ | $n \log_2 n$ | $n^2$ | $2^n$ |      $n!$      |
> |:---:|:----------:|:---:|:------------:|:-----:|:-----:|:--------------:|
> |  1  |     4      | 16  |      64      |  256  | 65536 | 20922789888000 |
>
> The values are already in increasing order. For $n!$, $1 \cdot 2 \cdots 16 = 20922789888000$, about $2 \times 10^{13}$.

> **NOTE:**
>
> **Definition 1 (Logarithm)** Let $b > 1$ be a real number ([Definition: Real numbers](../chapters/sets.llms.md#def-real-numbers)). For every real number $x > 0$, the **[logarithm](https://en.wiktionary.org/wiki/logarithm)** of $x$ to the base $b$ ([Wikipedia contributors 2026b](#ref-wikipedia_logarithm)), written $\log_b x$, is the real number $y$ with $b^y = x$ ([Definition 4 in Exponentials and Logarithms (Math for Data Science)](https://morrison-lab.github.io/mds/algebra-exponentials.html#def-real-power)).

> **NOTE:**
>
> **Example 1 (Some logarithms)** By [Definition 1](#def-logarithm),
>
> - $\log_2 16 = 4$, since $2^4 = 16$;
> - $\log_2 1 = 0$, since $2^0 = 1$;
> - $\log_{10} 1000 = 3$, since $10^3 = 1000$;
> - $\log_2 2^n = n$ for every integer $n$.
>
> The logarithm $\log_2 n$ grows by 1 each time $n$ doubles: $\log_2 (2 n) = \log_2 n + 1$, since $2^{\log_2 n + 1} = 2 \cdot 2^{\log_2 n} = 2 n$.

> **NOTE:**
>
> *Remark 1* (The base of a logarithm is a constant factor). For every real number $x > 0$, let $y = \log_{10} x$ ([Definition 1](#def-logarithm)). Then $x = 10^y = \mathopen{}\left(2^{\log_2 10}\right)\mathclose{}^y = 2^{y \log_2 10}$, so $\log_2 x = \log_2 10 \cdot \log_{10} x$. The factor $\log_2 10$, about 3.32, does not depend on $x$, so $\log_2 n = \Theta(\log_{10} n)$ ([Definition: Big-Theta](../chapters/asymptotic-notation.llms.md#def-big-theta)), with $c = \log_2 10$ and $N = 1$ as witnesses ([Definition: Witnesses](../chapters/asymptotic-notation.llms.md#def-witness)) for both the big-O and the big-Omega bound. For this reason big-O bounds often write $\log n$ without a base.

> **NOTE:**
>
> **Definition 2 (Factorial)** For a [non-negative integer](../chapters/sets.llms.md#def-nonnegative-integers) $n$, the **[factorial](https://en.wiktionary.org/wiki/factorial)** of $n$ ([Wikipedia contributors 2026a](#ref-wikipedia_factorial)), written ${{n}!}$, is $1 \cdot 2 \cdots n$, the [natural numbers](../chapters/sets.llms.md#def-natural-numbers) from 1 to $n$ multiplied together. For $n = 0$ there is nothing to multiply, and ${{0}!} = 1$.

> **NOTE:**
>
> **Example 2 (Factorials)**  
>
> - ${{3}!} = 1 \cdot 2 \cdot 3 = 6$.
> - ${{4}!} = 1 \cdot 2 \cdot 3 \cdot 4 = 24$.
> - ${{5}!} = 1 \cdot 2 \cdot 3 \cdot 4 \cdot 5 = 120$, which is the number of orders in which $5$ different books can stand on a shelf: $5$ choices for the first, then $4$ for the second, and so on.
> - ${{0}!} = 1$, by the [definition of the factorial](#def-factorial).

> **NOTE:**
>
> **Theorem 1 (A chain of growth rates)** For every natural number ([Definition: Natural numbers](../chapters/sets.llms.md#def-natural-numbers)) $n \ge 4$,
>
> $$1 \le \log_2 n < n \le n \log_2 n < n^2 \le 2^n \le n!,$$
>
> where $\log_2$ is the logarithm to the base 2 ([Definition 1](#def-logarithm)) and $n!$ is the factorial ([Definition 2](#def-factorial)).

> **NOTE:**
>
> *Proof*. We use that $2^y < 2^z$ for real numbers $y < z$. Let $n \ge 4$ be a natural number, and let $y = \log_2 n$, so that $2^y = n$.
>
> $1 \le \log_2 n$. If $y < 1$, then $n = 2^y < 2^1 = 2$, which is false.
>
> $\log_2 n < n$. First, $m < 2^m$ for every natural number $m$, by induction ([Definition: Proof by induction](../chapters/induction.llms.md#def-proof-by-induction)).
>
> **Base case.** $1 < 2 = 2^1$.
>
> **Inductive step.** If $k < 2^k$ for an integer $k \ge 1$, then $k + 1 \le 2^k < 2^k + 2^k = 2^{k + 1}$.
>
> So $n < 2^n$. If $y \ge n$, then $n = 2^y \ge 2^n$, which is false.
>
> $n \le n \log_2 n$ and $n \log_2 n < n^2$. Multiply $1 \le \log_2 n < n$ by $n > 0$.
>
> $n^2 \le 2^n$. This is [Example: An induction that starts at 4](../chapters/induction.llms.md#exm-squares-powers), since $n \ge 4$.
>
> $2^n \le n!$. By induction, following [Remark: The shape of a proof by induction](../chapters/induction.llms.md#rem-induction-template) with $n_0 = 4$.
>
> **Base case.** $2^4 = 16 \le 24 = 4!$.
>
> **Inductive step.** If $2^k \le k!$ for an integer $k \ge 4$, then
>
> $$\begin{aligned}
> 2^{k + 1}
> &= 2 \cdot 2^k
> \\&\le 2 \cdot k!
> && \text{(induction hypothesis)}
> \\&< (k + 1) \cdot k!
> && \text{(} 2 < k + 1 \text{)}
> \\&= (k + 1)!.
> \end{aligned}$$

> **NOTE:**
>
> *Remark 2* (The common growth rates).
>
> By [Theorem 1](#thm-growth-chain), each function in the chain
>
> $$1, \quad \log_2 n, \quad n, \quad n \log_2 n, \quad n^2, \quad 2^n, \quad n!$$
>
> is big-O ([Definition: Big-O](../chapters/asymptotic-notation.llms.md#def-big-o)) of the next, with witnesses ([Definition: Witnesses](../chapters/asymptotic-notation.llms.md#def-witness)) $c = 1$ and $N = 4$. In the other direction, none is big-O of the one before it. [Solution](../chapters/asymptotic-notation.llms.md#sol-not-big-o) shows how to prove such a statement for $n \cdot 2^n$ and $2^n$, and the same argument, dividing by $n$ instead of $2^n$, shows that $n^2 = O(n)$ is false. A running time that is $\Theta$ ([Definition: Big-Theta](../chapters/asymptotic-notation.llms.md#def-big-theta)) of one of these functions is called, in order,
>
> - *constant*, for $1$;
> - *logarithmic*, for $\log_2 n$;
> - *linear*, for $n$;
> - $n \log n$, for $n \log_2 n$;
> - *quadratic*, for $n^2$;
> - *exponential*, for $2^n$;
> - *factorial*, for $n!$.
>
> Other powers of $n$ fit between $n$ and $2^n$. For [natural numbers](../chapters/sets.llms.md#def-natural-numbers) $a \le b$, $n^a \le n^b$ for every [positive integer](../chapters/direct-proof.llms.md#def-positive-integer) $n$, so $n^a = O(n^b)$. Every power $n^a$ is also $O(2^n)$, though the witness $N$ grows with $a$: for example, $n^4 \le 2^n$ holds for every $n \ge 16$, where $16^4 = 65536 = 2^{16}$, but not for $n = 15$, since $15^4 = 50625 > 32768 = 2^{15}$. We do not prove the general statement here.

# 2 Counting the steps of loops

> **NOTE:**
>
> **Exercise 2 (Printing a multiplication table)** The algorithm `table`, in the pseudocode of [Remark: How to read the pseudocode in this chapter](../chapters/loop-invariants.llms.md#rem-pseudocode), prints a multiplication table:
>
> ``` text
> procedure table(n)       // n is a natural number
>     for i := 1 to n
>         for j := 1 to n
>             print i * j
> ```
>
> Here `print x` writes the value of `x` as output. How many times does the line `print i * j` run, as a function of $n$?

> **NOTE:**
>
> *Solution 2*. For each value of $i$, the inner loop runs `print i * j` once for each of $j = 1, 2, \ldots, n$, that is, $n$ times. The outer loop makes $n$ passes, one for each of $i = 1, 2, \ldots, n$, so the line runs $n + n + \cdots + n = n \cdot n = n^2$ times, once for each entry of an $n$ by $n$ table. For example, when $n = 4$ it runs $4 \cdot 4 = 16$ times.

> **NOTE:**
>
> *Remark 3* (Counting the steps of loops). To find the running time ([Definition: Running time](../chapters/recurrences-growth.llms.md#def-running-time)) of an algorithm with loops:
>
> - a loop whose body takes the same number $s$ of steps on each of $p$ passes takes $p \cdot s$ steps, so the steps of nested loops multiply, as in [Solution 2](#sol-table-loops);
> - parts of an algorithm that run one after the other take the sum of their steps, and [Theorem: Sums of big-O functions](../chapters/asymptotic-notation.llms.md#thm-sum-rule) turns big-O bounds for the parts into a big-O bound for the sum.
>
> Each test of a loop’s guard ([Definition: Guard of a loop](../chapters/loop-invariants.llms.md#def-loop-guard)) and each line of setup is also a step, but counting them too changes the count by at most a fixed multiple plus a fixed number, which does not change a $\Theta$ bound ([Definition: Big-Theta](../chapters/asymptotic-notation.llms.md#def-big-theta)) on a count that is at least 1.

> **NOTE:**
>
> **Example 3 (A loop, then a nested loop)** The algorithm `pairs` takes an array `A[1..n]` of numbers, where $n \ge 1$:
>
> ``` text
> procedure pairs(A, n)    // A[1..n] is an array of numbers, n >= 1
>     s := 0
>     for i := 1 to n
>         s := s + A[i]
>     t := 0
>     for i := 1 to n
>         for j := 1 to n
>             t := t + A[i] * A[j]
>     return s + t
> ```
>
> Count each run of an assignment inside a loop as one step. The first loop takes $n$ steps, and the nested loops take $n \cdot n = n^2$ steps, as in [Solution 2](#sol-table-loops), so the algorithm takes $f(n) = n + n^2$ steps. Since $n \le n^2$ and $n^2 \le n^2$ for every natural number $n$, both $n = O(n^2)$ and $n^2 = O(n^2)$ ([Definition: Big-O](../chapters/asymptotic-notation.llms.md#def-big-o)) with witnesses ([Definition: Witnesses](../chapters/asymptotic-notation.llms.md#def-witness)) $c = 1$, $N = 1$, so $f(n) = O(n^2)$ by [Theorem: Sums of big-O functions](../chapters/asymptotic-notation.llms.md#thm-sum-rule). Also $f(n) \ge n^2$, so $f(n) = \Omega(n^2)$ ([Definition: Big-Omega](../chapters/asymptotic-notation.llms.md#def-big-omega)) with $c = 1$, $N = 1$. So $f(n) = \Theta(n^2)$ ([Definition: Big-Theta](../chapters/asymptotic-notation.llms.md#def-big-theta)): the nested loops decide the growth, and the first loop does not.

> **NOTE:**
>
> **Example 4 (A loop with the same recurrence as `pal`)** The algorithm `pal_loop` tests whether a string is a palindrome ([Definition: Palindrome](../chapters/recursion.llms.md#def-palindrome)) with a loop instead of recursion:
>
> ``` text
> procedure pal_loop(s)    // s is a string s[1] s[2] ... s[n] of n symbols
>     i := 1
>     j := n
>     while i < j and s[i] = s[j]
>         i := i + 1
>         j := j - 1
>     return i >= j
> ```
>
> The test `s[i] = s[j]` is made only when `i < j` is true. Let $L(n)$ be the largest number of passes through the body on a string of $n$ symbols. When $n \le 1$, the guard is false at once, so $L(0) = L(1) = 0$. When $n \ge 2$, the most passes come when the first and last symbols match; after the first pass, the loop then runs exactly as it would on the string $s[2..n-1]$ of $n - 2$ symbols, with every index one larger. So $L(n) = L(n - 2) + 1$, the same recurrence relation ([Definition: Recurrence relation](../chapters/recurrences-growth.llms.md#def-recurrence-relation)) as for `pal` in [Example: The running time of `pal`](../chapters/recurrences-growth.llms.md#exm-pal-running-time), with initial terms one smaller.
>
> So $L(n) = \mathopen{}\left\lfloor n / 2\right\rfloor\mathclose{}$ ([Definition: Floor](../chapters/loop-invariants.llms.md#def-floor)), by strong induction ([Definition: Proof by strong induction](../chapters/induction.llms.md#def-strong-induction)) as in the proof of [Theorem: A closed form for the running time of `pal`](../chapters/recurrences-growth.llms.md#thm-pal-running-time): if $n \le 1$, then $L(n) = 0 = \mathopen{}\left\lfloor n / 2\right\rfloor\mathclose{}$, and if $n \ge 2$ and the formula holds for $n - 2$, then $L(n) = \mathopen{}\left\lfloor(n - 2) / 2\right\rfloor\mathclose{} + 1 = \mathopen{}\left\lfloor n / 2\right\rfloor\mathclose{} - 1 + 1 = \mathopen{}\left\lfloor n / 2\right\rfloor\mathclose{}$. The guard is tested once more than the body runs, $\mathopen{}\left\lfloor n / 2\right\rfloor\mathclose{} + 1$ times, which is the number of calls of `pal` by [Theorem: A closed form for the running time of `pal`](../chapters/recurrences-growth.llms.md#thm-pal-running-time), and is $O(n)$ by [Example: The running time of `pal` is](../chapters/asymptotic-notation.llms.md#exm-pal-big-o) $O(n)$.

> **NOTE:**
>
> **Example 5 (`root` takes** $\Theta(\sqrt{n})$ steps) The [algorithm](../chapters/expressions-algorithms.llms.md#def-algorithm) `root` of [Exercise: Tracing a square-root loop](../chapters/loop-invariants.llms.md#exr-root-trace) returns $r = \mathopen{}\left\lfloor\sqrt{n}\right\rfloor\mathclose{}$ ([Definition 9 in Equalities, Inequalities and Minimizers (Math for Data Science)](https://morrison-lab.github.io/mds/algebra-basics.html#def-square-root)), the largest [integer](../chapters/direct-proof.llms.md#def-integers) whose square is at most $n$, and its body adds 1 to `r` on each pass, starting from 0. So on [input](../chapters/functions.llms.md#def-argument) $n$ the body runs exactly $\mathopen{}\left\lfloor\sqrt{n}\right\rfloor\mathclose{}$ times. Let $f(n) = \mathopen{}\left\lfloor\sqrt{n}\right\rfloor\mathclose{}$, for [natural numbers](../chapters/sets.llms.md#def-natural-numbers) $n$.
>
> - $f(n) \le \sqrt{n}$, so $f(n) = O(\sqrt{n})$ ([Definition: Big-O](../chapters/asymptotic-notation.llms.md#def-big-o)) with witnesses ([Definition: Witnesses](../chapters/asymptotic-notation.llms.md#def-witness)) $c = 1$, $N = 1$.
> - $f(n) \ge 1$ since $n \ge 1$, and $\sqrt{n} < f(n) + 1 \le 2 f(n)$ by the definition of the floor ([Definition: Floor](../chapters/loop-invariants.llms.md#def-floor)), so $f(n) > \frac{1}{2} \sqrt{n}$, and $f(n) = \Omega(\sqrt{n})$ ([Definition: Big-Omega](../chapters/asymptotic-notation.llms.md#def-big-omega)) with $c = \frac{1}{2}$, $N = 1$.
>
> So $f(n) = \Theta(\sqrt{n})$ ([Definition: Big-Theta](../chapters/asymptotic-notation.llms.md#def-big-theta)). The plot shows $f(n)$ between the two bounds for $n$ from 1 to 100.
>
> Show code
>
> ``` downlit
> inputs <- 1:100
> steps <- tibble::tibble(n = inputs, f = floor(sqrt(inputs)))
> bounds <- tibble::tibble(
>   n = rep(inputs, 2),
>   value = c(sqrt(inputs), sqrt(inputs) / 2),
>   bound = rep(c("sqrt(n)", "sqrt(n) / 2"), each = length(inputs))
> )
>
> root_plot <- ggplot2::ggplot() +
>   ggplot2::geom_line(
>     data = bounds,
>     ggplot2::aes(x = n, y = value, linetype = bound)
>   ) +
>   ggplot2::geom_point(data = steps, ggplot2::aes(x = n, y = f), size = 1) +
>   ggplot2::labs(
>     x = "Input, n", y = "Passes of the body", linetype = "Bound"
>   )
>
> root_plot
> ```
>
> [![Points for the floor of the square root of n, for n from 1 to 100, rise in steps from 1 to 10. They stay on or below the curve of the square root of n and above the curve of half the square root of n.](growth-rates_files/figure-html/unnamed-chunk-1-1.png)](growth-rates_files/figure-html/unnamed-chunk-1-1.png)
>
> Since $\sqrt{n} \le n$ for $n \ge 1$, the body of `root` runs no more times than the body of a loop with $n$ passes: on $n = 10^6$, its body runs $1000$ times.

> **NOTE:**
>
> - Oscar Levin’s [*Discrete Mathematics: An Open Introduction*](https://discrete.openmathbooks.org/dmoi4.html) covers rates of growth in Chapter 4.

# Definitions on this page

- [Definition 1 (Logarithm)](#def-logarithm)
- [Definition 2 (Factorial)](#def-factorial)

# References

Wikipedia contributors. 2026a. *Factorial — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Factorial>.

Wikipedia contributors. 2026b. *Logarithm — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Logarithm>.

Back to top
