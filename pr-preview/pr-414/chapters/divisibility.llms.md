# Divisibility

Code

Even and odd integers, divisibility and congruence

Published

Last modified: 2026-12-19 10:30:59 (PST)

> **NOTE:**
>
> Adapted from Kameron Decker Harris’s Fall 2026 lecture notes “Logic 4, Proofs Intro, Direct Proof”, which are typed transcriptions of Scott Wehrwein’s Spring 2025 handwritten lecture notes. The definition of “[divides](#def-divides)” and the observation that a definition’s “if” means “[if and only if](../chapters/propositional-logic.llms.md#def-iff)” come from those notes. The divisibility form of congruence modulo $n$, and the point that congruence is not the mod operator, come from the same authors’ “Contrapositive Proof” lecture notes. The exercises are new.

> **NOTE:**
>
> After this chapter, you can:
>
> - check from the definition whether an [integer](#def-integers) is [even or odd](#def-even-odd);
> - check from the definition whether one integer [divides](#def-divides) another;
> - find the quotient and the [remainder](#def-remainder) of one integer divided by another, using the [quotient-remainder theorem](#thm-quotient-remainder);
> - check whether two integers are [congruent modulo](#def-congruence) a [positive integer](#def-positive-integer), by [checking whether it divides their difference](#thm-congruence-divides).

# 1 Even and odd

> **NOTE:**
>
> **Exercise 1 (Two times something, plus maybe one)** Write each of $14$, $15$, $-7$ and $0$ as $2k$ or as $2k + 1$, for an integer $k$.

> **NOTE:**
>
> *Solution 1*.
>
> - $14 = 2 \cdot 7$.
> - $15 = 2 \cdot 7 + 1$.
> - $-7 = 2 \cdot (-4) + 1$.
> - $0 = 2 \cdot 0$.

> **NOTE:**
>
> **Definition 1 (Integers)** The **[integers](https://en.wiktionary.org/wiki/integers)** ([Wikipedia contributors 2026b](#ref-wikipedia_integer)) are the whole numbers, together with their negatives and $0$:
>
> $$\mathbb{Z} \stackrel{\text{def}}{=}\mathopen{}\left\{\ldots, -3, -2, -1, 0, 1, 2, 3, \ldots\right\}\mathclose{}$$
>
> An **integer** is an element of $\mathbb{Z}$.

> **NOTE:**
>
> **Definition 2 (Positive integers)** The integers ([Definition 1](#def-integers)) greater than $0$ are the **[positive integers](https://en.wikipedia.org/wiki/Positive_integers)**.

> **NOTE:**
>
> **Definition 3 (Negative integers)** The integers ([Definition 1](#def-integers)) less than $0$ are the **[negative integers](https://en.wikipedia.org/wiki/Negative_integers)**.

> **NOTE:**
>
> **Example 1 (Integers and non-integers)**  
>
> - $-7$, $0$, and $12$ are integers.
> - $\frac{1}{2}$ and $-2.5$ are not integers.
> - $\frac{6}{3}$ is an integer, because $\frac{6}{3} = 2$.

> **NOTE:**
>
> **Definition 4 (Inequality)** An **[inequality](https://en.wiktionary.org/wiki/inequality)** is a proposition ([Definition: Proposition, statement](../chapters/propositional-logic.llms.md#def-proposition)) or a predicate ([Definition: Predicate](../chapters/propositional-logic.llms.md#def-predicate)) that compares two expressions $a$ and $b$ whose values are [real numbers](../chapters/sets.llms.md#def-real-numbers), in one of the forms:
>
> - $a < b$ (“$a$ is less than $b$”);
> - $a \le b$ (“$a$ is less than or equal to $b$”);
> - $a > b$ (“$a$ is greater than $b$”);
> - $a \ge b$ (“$a$ is greater than or equal to $b$”).

> **NOTE:**
>
> **Example 2 (Inequalities)**  
>
> - “$3 < 5$” is an inequality, and it is true.
> - “$5 \le 3$” is an inequality, and it is false.
> - “$x \ge 2$” is an inequality and a predicate: it is true when $x = 2$ and false when $x = 1$.
> - “$x = 2$” is not an inequality: it is an equality.

> **NOTE:**
>
> **Definition 5 (Even integer)** An integer ([Definition 1](#def-integers)) $n$ is **even** ([Wikipedia contributors 2026d](#ref-wikipedia_parity_mathematics)) if $n = 2k$ for some integer $k$.

> **NOTE:**
>
> **Definition 6 (Odd integer)** An integer ([Definition 1](#def-integers)) $n$ is **odd** ([Wikipedia contributors 2026d](#ref-wikipedia_parity_mathematics)) if $n = 2k + 1$ for some integer $k$.

> **NOTE:**
>
> **Example 3 (Even and odd integers)**  
>
> - $6$ is even, because $6 = 2 \cdot 3$.
> - $0$ is even, because $0 = 2 \cdot 0$.
> - $-3$ is odd, because $-3 = 2 \cdot(-2) + 1$.
> - $7$ is odd, because $7 = 2 \cdot 3 + 1$.
> - $2.5$ is neither even nor odd, because it is not an integer.

> **NOTE:**
>
> *Remark 1* (Facts about integers used in proofs). These notes use two facts about the [integers](#def-integers) in their [proofs](../chapters/direct-proof.llms.md#def-proof):
>
> - the sum, difference and product of two integers are integers, which the notes use without proof;
> - every integer is [even](#def-even-odd) or [odd](#def-odd), and none is both, which [Theorem: Every integer is even or odd, and none is both](../chapters/induction.llms.md#thm-even-or-odd), later in these notes, proves by [induction](../chapters/induction.llms.md#def-proof-by-induction).

> **NOTE:**
>
> *Remark 2* (A definition’s “if” means “if and only if”). [Definition 5](#def-even-odd) says that $n$ is even “if” $n = 2k$ for some integer $k$, but it means “if and only if” ([Definition: If and only if](../chapters/propositional-logic.llms.md#def-iff)): an integer is even exactly when it can be written as $2k$. So a proof can use a definition in both directions: to show that $n$ is even, write $n$ as $2k$; and from “$n$ is even”, conclude that $n = 2k$ for some integer $k$.

# 2 Divides

> **NOTE:**
>
> **Definition 7 (Divides)** Let $a$ and $b$ each be an [integer](#def-integers). We say that $a$ **[divides](https://en.wiktionary.org/wiki/divides)** $b$, written $a \mid b$, if $b = a c$ for some integer $c$. When $a$ does not divide $b$, we write $a \nmid b$.

> **NOTE:**
>
> **Example 4 (Divisors and non-divisors)**  
>
> - $3$ [divides](#def-divides) $12$, $3 \mid 12$, because $12 = 3 \cdot 4$ and $4$ is an [integer](#def-integers).
> - $-2 \mid 6$, because $6 = (-2) \cdot (-3)$.
> - $3 \nmid 13$: $3 c$ increases with $c$, $3 \cdot 4 = 12$ and $3 \cdot 5 = 15$, and there is no integer between $4$ and $5$, so no integer $c$ gives $3 c = 13$.
> - Every integer $a$ [divides](#def-divides) $0$, because $0 = a \cdot 0$.
> - $0$ [divides](#def-divides) only $0$, because $0 \cdot c = 0$ for every integer $c$.

> **NOTE:**
>
> *Remark 3* (Divisibility in Racket). For a nonzero integer `a`, Racket’s [`(remainder b a)`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._remainder%29%29 "remainder in the Racket documentation") returns `0` exactly when $a \mid b$ ([Definition 7](#def-divides)), so [`(zero? (remainder b a))`](https://docs.racket-lang.org/reference/number-types.html#%28def._%28%28quote._~23~25kernel%29._zero~3f%29%29 "zero? in the Racket documentation") tests divisibility. [`(zero? (remainder 12 3))`](https://docs.racket-lang.org/reference/number-types.html#%28def._%28%28quote._~23~25kernel%29._zero~3f%29%29 "zero? in the Racket documentation") returns `#t` and [`(zero? (remainder 13 3))`](https://docs.racket-lang.org/reference/number-types.html#%28def._%28%28quote._~23~25kernel%29._zero~3f%29%29 "zero? in the Racket documentation") returns `#f`, as in [Example 4](#exm-divides). [`(remainder 12 0)`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._remainder%29%29 "remainder in the Racket documentation") raises an error, so a Racket test of $a \mid b$ has to handle $a = 0$ on its own.

> **NOTE:**
>
> **Exercise 2 (Differences divisible by five)** For each integer $a$ in the list $23$, $38$, $50$, $-7$, compute $a - 8$, and decide whether $5 \mid (a - 8)$ ([Definition 7](#def-divides)).

> **NOTE:**
>
> *Solution 2*.
>
> - $23 - 8 = 15 = 5 \cdot 3$, so $5 \mid (23 - 8)$.
> - $38 - 8 = 30 = 5 \cdot 6$, so $5 \mid (38 - 8)$.
> - $50 - 8 = 42$. Since $5 \cdot 8 = 40 < 42 < 45 = 5 \cdot 9$, no integer $c$ has $5c = 42$, so $5 \nmid (50 - 8)$.
> - $-7 - 8 = -15 = 5 \cdot(-3)$, so $5 \mid (-7 - 8)$.

# 3 Congruence

> **NOTE:**
>
> **Theorem 1 (Each integer is** $a = q n + r$ for exactly one pair of integers $q$ and $r$ with $r$ from $0$ to $n - 1$) Let $a$ be an [integer](#def-integers), and let $n$ be a [positive integer](#def-positive-integer). Then there is exactly one pair of integers $q$ and $r$ with
>
> $$a = q n + r
> \quad \text{and} \quad
> r \in {\mathopen{}\left\{0, 1, \ldots, n - 1\right\}\mathclose{}}
> \tag{1}$$
>
> ([Wikipedia contributors 2026a](#ref-wikipedia_euclidean_division)).

> **NOTE:**
>
> **Definition 8 (Remainder,** ${a \bmod n}$) Let $a$ be an [integer](#def-integers), and let $n$ be a [positive integer](#def-positive-integer). The **remainder of** $a$ modulo $n$, written ${a \bmod n}$ ([Wikipedia contributors 2026a](#ref-wikipedia_euclidean_division)), is the one integer $r \in {\mathopen{}\left\{0, 1, \ldots, n - 1\right\}\mathclose{}}$ with $a = q n + r$ for some integer $q$, which exists and is unique by [Theorem 1](#thm-quotient-remainder). That integer $q$ is called the quotient of $a$ divided by $n$.

> **NOTE:**
>
> **Example 5 (Remainders modulo** $5$)  
>
> - $17 = 3 \cdot 5 + 2$ and $2 \in {\mathopen{}\left\{0, 1, \ldots, 4\right\}\mathclose{}}$, so ${17 \bmod 5} = 2$ ([remainder](#def-remainder)).
> - $-7 = (-2) \cdot 5 + 3$ and $3 \in {\mathopen{}\left\{0, 1, \ldots, 4\right\}\mathclose{}}$, so ${-7 \bmod 5} = 3$. Writing $-7 = (-1) \cdot 5 + (-2)$ does not give the remainder, because $-2 < 0$.

> **NOTE:**
>
> **Definition 9 (Congruence modulo** $n$) Let $a$ and $b$ be [integers](#def-integers), and let $n$ be a [positive integer](#def-positive-integer). We say that $a$ is **congruent to** $b$ modulo $n$, written $a \equiv b \pmod{n}$, if $a$ and $b$ have the same [remainder](#def-remainder) modulo $n$, that is, if ${a \bmod n} = {b \bmod n}$ ([Wikipedia contributors 2026c](#ref-wikipedia_modular_arithmetic)). When $a$ is not congruent to $b$ modulo $n$, we write $a \not\equiv b \pmod{n}$.

> **NOTE:**
>
> **Example 6 (Clock arithmetic)**  
>
> - $17$ is [congruent to](#def-congruence) $5$ modulo $12$, $17 \equiv 5 \pmod{12}$, because $17 = 1 \cdot 12 + 5$ and $5 = 0 \cdot 12 + 5$, so ${17 \bmod 12} = 5 = {5 \bmod 12}$ ([remainder](#def-remainder)). On a 12-hour clock, hour 17 is 5 o’clock.
> - $17 \not\equiv 4 \pmod{12}$, because ${17 \bmod 12} = 5$ and ${4 \bmod 12} = 4$.

> **NOTE:**
>
> **Theorem 2 (Two integers are congruent modulo** $n$ exactly when $n \mid (a - b)$) Let $a$ and $b$ be [integers](#def-integers), and let $n$ be a [positive integer](#def-positive-integer). Then $a$ is [congruent](#def-congruence) to $b$ modulo $n$ exactly when $n$ [divides](#def-divides) $a - b$ ([Wikipedia contributors 2026c](#ref-wikipedia_modular_arithmetic)):
>
> $$\mathopen{}\left(a \equiv b \pmod{n}\right)\mathclose{}
> \iff
> \mathopen{}\left(n \mid (a - b)\right)\mathclose{}.
> \tag{2}$$

> **NOTE:**
>
> *Proof*. By [Theorem 1](#thm-quotient-remainder), $a = q n + r$ and $b = q' n + r'$ for some integers $q$ and $q'$, where $r = {a \bmod n}$ and $r' = {b \bmod n}$ ([Definition 8](#def-remainder)), so $r$ and $r'$ are both in ${\mathopen{}\left\{0, 1, \ldots, n - 1\right\}\mathclose{}}$.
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
> Since $q - q'$ is an integer ([Remark 1](#rem-integer-closure)), $n \mid (a - b)$ ([Definition 7](#def-divides)).
>
> Suppose instead that $n \mid (a - b)$, so $a - b = k n$ for some integer $k$ ([Definition 7](#def-divides)). Then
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
> Since $q - k$ is an integer and $r \in {\mathopen{}\left\{0, 1, \ldots, n - 1\right\}\mathclose{}}$, the pair $q - k$ and $r$ satisfies [Equation 1](#eq-quotient-remainder) for $b$. That pair is unique by [Theorem 1](#thm-quotient-remainder), so $r' = r$, and $a \equiv b \pmod{n}$.

> **NOTE:**
>
> **Example 7 (Congruences to** $8$ modulo $5$) By [Solution 2](#sol-minus-eight) and [Theorem 2](#thm-congruence-divides), $23$, $38$ and $-7$ are [congruent](#def-congruence) to $8$ modulo $5$, $23 \equiv 8 \pmod{5}$, $38 \equiv 8 \pmod{5}$ and $-7 \equiv 8 \pmod{5}$, but $50 \not\equiv 8 \pmod{5}$.

> **NOTE:**
>
> *Remark 4* (Two meanings of $\equiv$, and the mod operator). The symbol $\equiv$ also means [logical equivalence](../chapters/equivalence-negation.llms.md#def-logically-equivalent). The “$(\operatorname{mod} n)$” after it says which meaning is in use: $23 \equiv 8 \pmod{5}$ is a statement about two integers, and $P \equiv Q$ is a statement about two propositions.
>
> [Congruence](#def-congruence) compares two [remainders](#def-remainder), and the mod operator of a programming language computes one remainder, so congruence and the mod operator differ. In Racket, [`(modulo 23 5)`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._modulo%29%29 "modulo in the Racket documentation") is the number $3$, which is ${23 \bmod 5}$, while $23 \equiv 8 \pmod{5}$ is a [proposition](../chapters/propositional-logic.llms.md#def-proposition), which is true or false.

# Definitions on this page

- [Definition 1 (Integers)](#def-integers)
- [Definition 2 (Positive integers)](#def-positive-integer)
- [Definition 3 (Negative integers)](#def-negative-integer)
- [Definition 4 (Inequality)](#def-inequality)
- [Definition 5 (Even integer)](#def-even-odd)
- [Definition 6 (Odd integer)](#def-odd)
- [Definition 7 (Divides)](#def-divides)
- [Definition 8 (Remainder,](#def-remainder) ${a \bmod n}$)
- [Definition 9 (Congruence modulo](#def-congruence) $n$)

# References

Wikipedia contributors. 2026a. *Euclidean Division — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Euclidean_division>.

Wikipedia contributors. 2026b. *Integer — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Integer>.

Wikipedia contributors. 2026c. *Modular Arithmetic — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Modular_arithmetic>.

Wikipedia contributors. 2026d. *Parity (Mathematics) — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Parity_(mathematics)>.

Back to top
