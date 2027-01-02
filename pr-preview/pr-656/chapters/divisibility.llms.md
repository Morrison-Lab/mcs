# Divisibility

Code

Divisibility, congruence and binary representation

Published

Last modified: 2027-01-02 00:40:31 (PST)

> **NOTE:**
>
> Adapted from Kameron Decker Harris’s Fall 2026 lecture notes “Logic 4, [Proofs](../chapters/direct-proof.llms.md#def-proof) Intro, [Direct Proof](../chapters/direct-proof.llms.md#def-direct-proof)”, which are typed transcriptions of Scott Wehrwein’s Spring 2025 handwritten lecture notes. The [definition](../chapters/direct-proof.llms.md#def-definition) of “[divides](#def-divides)” and the observation that a definition’s “if” means “[if and only if](../chapters/propositional-logic.llms.md#def-iff)” come from those notes. The [divisibility](#def-divides) form of [congruence modulo](#def-congruence) $n$, and the point that [congruence](#def-congruence) is not the mod operator, come from the same authors’ “[Contrapositive](../chapters/contrapositive-contradiction.llms.md#def-contrapositive) Proof” lecture notes. The definition and examples of a [prime number](#def-prime) come from their “[Proof by Contradiction](../chapters/contrapositive-contradiction.llms.md#def-proof-by-contradiction)” lecture notes. The exercises are new.

> **NOTE:**
>
> After this chapter, you can:
>
> - check from the [definition](../chapters/direct-proof.llms.md#def-definition) whether one [integer](../chapters/sets.llms.md#def-integers) [divides](#def-divides) another;
> - check from the definition whether an integer is [prime](#def-prime);
> - find the quotient and the [remainder](#def-remainder) of one integer divided by another, using the [quotient-remainder theorem](#thm-quotient-remainder);
> - check whether two integers are [congruent modulo](#def-congruence) a [positive integer](../chapters/sets.llms.md#def-positive-integer), by [checking whether it divides their difference](#thm-congruence-divides).

# 1 Inequalities and facts about integers

> **NOTE:**
>
> **Definition 1 (Inequality)** An **[inequality](https://en.wiktionary.org/wiki/inequality)** is a proposition ([Definition: Proposition, statement](../chapters/propositional-logic.llms.md#def-proposition)) or a predicate ([Definition: Predicate, open sentence, propositional function](../chapters/propositional-logic.llms.md#def-predicate)) that compares two expressions $a$ and $b$ whose values are [real numbers](../chapters/sets.llms.md#def-real-numbers), in one of the forms:
>
> - $a < b$ (“$a$ is less than $b$”);
> - $a \le b$ (“$a$ is less than or equal to $b$”);
> - $a > b$ (“$a$ is greater than $b$”);
> - $a \ge b$ (“$a$ is greater than or equal to $b$”).

> **NOTE:**
>
> **Example 1 (Inequalities)**  
>
> - “$3 < 5$” is an inequality, and it is true.
> - “$5 \le 3$” is an inequality, and it is false.
> - “$x \ge 2$” is an inequality and a predicate: it is true when $x = 2$ and false when $x = 1$.
> - “$x = 2$” is not an inequality: it is an equality.

> **NOTE:**
>
> *Remark 1* (Facts about integers used in proofs). These notes use two facts about the [integers](../chapters/sets.llms.md#def-integers) in their [proofs](../chapters/direct-proof.llms.md#def-proof):
>
> - the sum, difference and product of two integers are integers, which the notes use without proof;
> - every integer is [even](../chapters/sets.llms.md#def-even-odd) or [odd](../chapters/sets.llms.md#def-odd), and none is both, which [Theorem: Every integer is even or odd, and none is both](../chapters/induction.llms.md#thm-even-or-odd), later in these notes, proves by [induction](../chapters/induction.llms.md#def-proof-by-induction).

> **NOTE:**
>
> *Remark 2* (A definition’s “if” means “if and only if”). [Definition: Even integer](../chapters/sets.llms.md#def-even-odd) says that $n$ is even “if” $n = 2k$ for some integer $k$, but it means “if and only if” ([Definition: If and only if, iff](../chapters/propositional-logic.llms.md#def-iff)): an integer is even exactly when it can be written as $2k$. So a proof can use a definition in both directions: to show that $n$ is even, write $n$ as $2k$; and from “$n$ is even”, conclude that $n = 2k$ for some integer $k$.

# 2 Divides

> **NOTE:**
>
> **Definition 2 (Divides)** Let $a$ and $b$ each be an [integer](../chapters/sets.llms.md#def-integers). We say that $a$ **[divides](https://en.wiktionary.org/wiki/divides)** $b$, written $a \mid b$, if $b = a c$ for some integer $c$. When $a$ does not divide $b$, we write $a \nmid b$.

> **NOTE:**
>
> **Example 2 (Divisors and non-divisors)**  
>
> - $3$ [divides](#def-divides) $12$, $3 \mid 12$, because $12 = 3 \cdot 4$ and $4$ is an [integer](../chapters/sets.llms.md#def-integers).
> - $-2 \mid 6$, because $6 = (-2) \cdot (-3)$.
> - $3 \nmid 13$: $3 c$ increases with $c$, $3 \cdot 4 = 12$ and $3 \cdot 5 = 15$, and there is no integer between $4$ and $5$, so no integer $c$ gives $3 c = 13$.
> - Every integer $a$ [divides](#def-divides) $0$, because $0 = a \cdot 0$.
> - $0$ [divides](#def-divides) only $0$, because $0 \cdot c = 0$ for every integer $c$.

> **NOTE:**
>
> TrevTutor [disproves](../chapters/iff-existence-disproof.llms.md#def-disproof) one claim about [divides](#def-divides) with a [counterexample](../chapters/predicates-quantifiers.llms.md#def-counterexample) and proves two others directly in [Divisibility Examples](https://www.youtube.com/watch?v=uBI6ZHyFq_Y) (5 min) [\[1\]](#ref-trevtutordiscrete). A later page defines [disproof](../chapters/iff-existence-disproof.llms.md#def-disproof).

> **NOTE:**
>
> **Exercise 1 (A fact about divisors)**  
>
> Let $a$ and $b$ be [integers](../chapters/sets.llms.md#def-integers) with $a \mid b$.
>
> Which must be true?
>
> 1.  $a \mid 10 b$
> 2.  $b \mid a$
> 3.  $a \mid(b + 1)$
> 4.  $a \le b$

> **NOTE:**
>
> *Solution 1*. (a). Since $a$ [divides](#def-divides) $b$, there is an [integer](../chapters/sets.llms.md#def-integers) $k$ with $b = a k$. Then $10 b = a (10 k)$, so $10 b$ is $a$ times an integer.
>
> One [counterexample](../chapters/predicates-quantifiers.llms.md#def-counterexample) rules out each of the others.
>
> - Choice (b): $2 \mid 4$, but $4 \nmid 2$.
> - Choice (c): $2 \mid 4$, but $2 \nmid 5$.
> - Choice (d): $3 \mid 0$, but $3 > 0$.

> **NOTE:**
>
> *Remark 3* (Divisibility in Racket). For a nonzero integer `a`, Racket’s [`(remainder b a)`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._remainder%29%29 "remainder in the Racket documentation") returns `0` exactly when $a \mid b$ ([Definition 2](#def-divides)), so [`(zero? (remainder b a))`](https://docs.racket-lang.org/reference/number-types.html#%28def._%28%28quote._~23~25kernel%29._zero~3f%29%29 "zero? in the Racket documentation") tests divisibility. [`(zero? (remainder 12 3))`](https://docs.racket-lang.org/reference/number-types.html#%28def._%28%28quote._~23~25kernel%29._zero~3f%29%29 "zero? in the Racket documentation") returns `#t` and [`(zero? (remainder 13 3))`](https://docs.racket-lang.org/reference/number-types.html#%28def._%28%28quote._~23~25kernel%29._zero~3f%29%29 "zero? in the Racket documentation") returns `#f`, as in [Example 2](#exm-divides). [`(remainder 12 0)`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._remainder%29%29 "remainder in the Racket documentation") raises an error, so a Racket test of $a \mid b$ has to handle $a = 0$ on its own.

> **NOTE:**
>
> **Definition 3 (Prime number)** An [integer](../chapters/sets.llms.md#def-integers) $n \ge 2$ is **prime** if no [positive integer](../chapters/sets.llms.md#def-positive-integer) other than $1$ and $n$ [divides](#def-divides) it [\[2\]](#ref-wikipedia_prime_number).

> **NOTE:**
>
> **Example 3 (Primes and non-primes)**  
>
> - $7$ is [prime](#def-prime): none of $2$, $3$, $4$, $5$ and $6$ [divides](#def-divides) $7$, and no [integer](../chapters/sets.llms.md#def-integers) above $7$ does, so its only positive divisors are $1$ and $7$. The primes below $15$ are $2$, $3$, $5$, $7$, $11$ and $13$.
> - $9$ is not prime, because $3$ divides $9$.
> - $1$ is not prime, because the definition requires $n \ge 2$.

> **NOTE:**
>
> **Exercise 2 (Allowing a fraction in the definition of divides)** The definition of [divides](#def-divides) asks for $b = a c$ with $c$ an [integer](../chapters/sets.llms.md#def-integers). Suppose instead that $c$ could be any fraction, so that $3$ would divide $7$ because $7 = 3 \cdot\frac{7}{3}$.
>
> Under that rule, which integers would be [prime](#def-prime)?

> **NOTE:**
>
> *Solution 2*. No [integer](../chapters/sets.llms.md#def-integers) would be [prime](#def-prime).
>
> Every integer $a \ne 0$ would [divide](#def-divides) $7$, because $7 = a \cdot\frac{7}{a}$. Only $0$ would not, because $0 \cdot c = 0 \ne 7$ for every $c$. The same reasoning shows that every nonzero integer would divide every integer. So $2$ would divide every $n \ge 3$, and $3$ would divide $2$: every $n \ge 2$ would have a positive divisor other than $1$ and $n$.
>
> Under that rule, “$a$ divides $b$” would say only that $a \ne 0$ or $b = 0$. Requiring $c$ to be an integer is what gives the definition of divides, and the definition of prime built on it, something to say.

> **NOTE:**
>
> **Exercise 3 (Differences divisible by five)** For each integer $a$ in the list $23$, $38$, $50$, $-7$, compute $a - 8$, and decide whether $5 \mid (a - 8)$ ([Definition 2](#def-divides)).

> **NOTE:**
>
> *Solution 3*.
>
> - $23 - 8 = 15 = 5 \cdot 3$, so $5 \mid (23 - 8)$.
> - $38 - 8 = 30 = 5 \cdot 6$, so $5 \mid (38 - 8)$.
> - $50 - 8 = 42$. Since $5 \cdot 8 = 40 < 42 < 45 = 5 \cdot 9$, no integer $c$ has $5c = 42$, so $5 \nmid (50 - 8)$.
> - $-7 - 8 = -15 = 5 \cdot(-3)$, so $5 \mid (-7 - 8)$.

# 3 Congruence

> **NOTE:**
>
> **Exercise 4 (Cookies left over after filling boxes)** A baker has $53$ cookies and boxes that hold $12$ cookies each. The baker fills each box before starting the next one, and stops when the cookies left cannot fill another box.
>
> How many cookies are left?

> **NOTE:**
>
> *Solution 4*. $5$ cookies are left. Four full boxes hold $4 \cdot 12 = 48$ cookies, and the other $5$ are too few for a fifth box: $$53 = 4 \cdot 12 + 5. \tag{1}$$
>
> [Theorem 1](#thm-quotient-remainder) says that dividing any [integer](../chapters/sets.llms.md#def-integers) by a [positive integer](../chapters/sets.llms.md#def-positive-integer) works this way. It gives one quotient, here the $4$ boxes, and one [remainder](#def-remainder), here the $5$ cookies left.

> **NOTE:**
>
> **Theorem 1 (Each integer is** $a = q n + r$ for exactly one pair of integers $q$ and $r$ with $r$ from $0$ to $n - 1$) Let $a$ be an [integer](../chapters/sets.llms.md#def-integers), and let $n$ be a [positive integer](../chapters/sets.llms.md#def-positive-integer). Then there is exactly one pair of integers $q$ and $r$ with
>
> $$a = q n + r
> \quad \text{and} \quad
> r \in {\mathopen{}\left\{0, 1, \ldots, n - 1\right\}\mathclose{}}
> \tag{2}$$
>
> [\[3\]](#ref-wikipedia_euclidean_division).

> **NOTE:**
>
> **Definition 4 (Remainder,** ${a \bmod n}$) Let $a$ be an [integer](../chapters/sets.llms.md#def-integers), and let $n$ be a [positive integer](../chapters/sets.llms.md#def-positive-integer). The **remainder of** $a$ modulo $n$, written ${a \bmod n}$ [\[3\]](#ref-wikipedia_euclidean_division), is the one integer $r \in {\mathopen{}\left\{0, 1, \ldots, n - 1\right\}\mathclose{}}$ with $a = q n + r$ for some integer $q$, which exists and is unique by [Theorem 1](#thm-quotient-remainder):
>
> $${a \bmod n} \stackrel{\text{def}}{=}r
> \tag{3}$$
>
> That integer $q$ is called the quotient of $a$ divided by $n$.

> **NOTE:**
>
> **Exercise 5 (The remainder of a negative integer)** Find ${-17 \bmod 6}$, the [remainder of](#def-remainder) $-17$ modulo $6$.

> **NOTE:**
>
> *Solution 5*. ${-17 \bmod 6} = 1$, because $-17 = (-3) \cdot 6 + 1$ and $1 \in {\mathopen{}\left\{0, 1, \ldots, 5\right\}\mathclose{}}$.
>
> Writing $-17 = (-2) \cdot 6 + (-5)$ does not give the [remainder](#def-remainder), because $-5 < 0$.

> **NOTE:**
>
> **Example 4 (Remainders modulo** $5$)  
>
> - $17 = 3 \cdot 5 + 2$ and $2 \in {\mathopen{}\left\{0, 1, \ldots, 4\right\}\mathclose{}}$, so ${17 \bmod 5} = 2$ ([remainder](#def-remainder)).
> - $-7 = (-2) \cdot 5 + 3$ and $3 \in {\mathopen{}\left\{0, 1, \ldots, 4\right\}\mathclose{}}$, so ${-7 \bmod 5} = 3$. Writing $-7 = (-1) \cdot 5 + (-2)$ does not give the remainder, because $-2 < 0$.

> **NOTE:**
>
> **Exercise 6 (Dates that fall on the same weekday)** January 5, 2027 is a Tuesday. Weekdays repeat every $7$ days.
>
> Which of the dates January 12, January 20, and January 26 are also Tuesdays?

> **NOTE:**
>
> *Solution 6*. January 12 and January 26. They come $7$ and $21$ days after January 5, and $7$ and $21$ are whole numbers of weeks. January 20 is one day after a Tuesday, January 19, so it is a Wednesday.
>
> Dividing by $7$ gives the same answer. The days $5$, $12$, and $26$ all have [remainder](#def-remainder) $5$ modulo $7$, but $20 = 2 \cdot 7 + 6$ does not. Weekdays repeat every $7$ days, so two dates in one month fall on the same weekday exactly when their day numbers have the same remainder modulo $7$. Two such [integers](../chapters/sets.llms.md#def-integers) are called [congruent modulo](#def-congruence) $7$.

> **NOTE:**
>
> **Definition 5 (Congruence modulo** $n$) Let $a$ and $b$ be [integers](../chapters/sets.llms.md#def-integers), and let $n$ be a [positive integer](../chapters/sets.llms.md#def-positive-integer). We say that $a$ is **congruent to** $b$ modulo $n$, written $a \equiv b \pmod{n}$, if $a$ and $b$ have the same [remainder](#def-remainder) modulo $n$, that is, if ${a \bmod n} = {b \bmod n}$ [\[4\]](#ref-wikipedia_modular_arithmetic). When $a$ is not congruent to $b$ modulo $n$, we write $a \not\equiv b \pmod{n}$.

> **NOTE:**
>
> **Example 5 (Clock arithmetic)**  
>
> - $17$ is [congruent to](#def-congruence) $5$ modulo $12$, $17 \equiv 5 \pmod{12}$, because $17 = 1 \cdot 12 + 5$ and $5 = 0 \cdot 12 + 5$, so ${17 \bmod 12} = 5 = {5 \bmod 12}$ ([remainder](#def-remainder)). On a 12-hour clock, hour 17 is 5 o’clock.
> - $17 \not\equiv 4 \pmod{12}$, because ${17 \bmod 12} = 5$ and ${4 \bmod 12} = 4$.

[Figure 1](#fig-remainders-mod-five) lays out the [integers](../chapters/sets.llms.md#def-integers) by their [remainders](#def-remainder) modulo $5$, so each column holds integers that are [congruent](#def-congruence) to each other.

Show code

``` downlit
n <- 5
integers <- data.frame(value = -10:19)
integers$remainder <- integers$value %% n
integers$quotient <- (integers$value - integers$remainder) / n
integers$highlighted <- integers$value %in% c(17, -7)

ggplot2::ggplot(
  integers,
  ggplot2::aes(x = remainder, y = quotient, label = value)
) +
  ggplot2::geom_tile(
    ggplot2::aes(fill = highlighted),
    colour = "grey40",
    width = 0.95,
    height = 0.9
  ) +
  ggplot2::geom_text(size = 3.5) +
  ggplot2::scale_fill_manual(
    values = c("FALSE" = "white", "TRUE" = "#56B4E9"),
    guide = "none"
  ) +
  ggplot2::labs(x = "remainder modulo 5", y = "quotient") +
  ggplot2::theme_minimal(base_size = 10) +
  ggplot2::theme(panel.grid = ggplot2::element_blank())
```

[![A grid of the integers from -10 to 19 in six rows and five columns. Each row holds five consecutive integers, from -10 to -6 in the bottom row up to 15 to 19 in the top row. The column is the remainder modulo 5, from 0 on the left to 4 on the right, and the row is the quotient, from -2 at the bottom to 3 at the top. The integer 17 sits in the top row, in the column for remainder 2, and -7 sits in the bottom row, in the column for remainder 3; both are highlighted.](divisibility_files/figure-html/remainders-mod-five-plot-1.png)](divisibility_files/figure-html/remainders-mod-five-plot-1.png "Figure 1: Each of the integers from -10 to 19 sits in the row of its quotient on division by 5 and the column of its remainder. The two highlighted integers are the ones in Example 4: 17 has remainder 2, and -7 has remainder 3.")

Figure 1: Each of the [integers](../chapters/sets.llms.md#def-integers) from $-10$ to $19$ sits in the row of its quotient on division by $5$ and the column of its [remainder](#def-remainder). The two highlighted integers are the ones in [Example 4](#exm-remainder): $17$ has remainder $2$, and $-7$ has remainder $3$.

> **NOTE:**
>
> **Theorem 2 (Two integers are congruent modulo** $n$ exactly when $n \mid (a - b)$) Let $a$ and $b$ be [integers](../chapters/sets.llms.md#def-integers), and let $n$ be a [positive integer](../chapters/sets.llms.md#def-positive-integer). Then $a$ is [congruent](#def-congruence) to $b$ modulo $n$ exactly when $n$ [divides](#def-divides) $a - b$ [\[4\]](#ref-wikipedia_modular_arithmetic):
>
> $$\mathopen{}\left(a \equiv b \pmod{n}\right)\mathclose{}
> \iff
> \mathopen{}\left(n \mid (a - b)\right)\mathclose{}.
> \tag{4}$$

> **NOTE:**
>
> *Proof*. By [Theorem 1](#thm-quotient-remainder), $a = q n + r$ and $b = q' n + r'$ for some integers $q$ and $q'$, where $r = {a \bmod n}$ and $r' = {b \bmod n}$ ([Definition 4](#def-remainder)), so $r$ and $r'$ are both in ${\mathopen{}\left\{0, 1, \ldots, n - 1\right\}\mathclose{}}$.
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
> \tag{5}$$
>
> Since $q - q'$ is an integer ([Remark 1](#rem-integer-closure)), $n \mid (a - b)$ ([Definition 2](#def-divides)).
>
> Suppose instead that $n \mid (a - b)$, so $a - b = k n$ for some integer $k$ ([Definition 2](#def-divides)). Then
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
> \tag{6}$$
>
> Since $q - k$ is an integer and $r \in {\mathopen{}\left\{0, 1, \ldots, n - 1\right\}\mathclose{}}$, the pair $q - k$ and $r$ satisfies [Equation 2](#eq-quotient-remainder) for $b$. That pair is unique by [Theorem 1](#thm-quotient-remainder), so $r' = r$, and $a \equiv b \pmod{n}$.

> **NOTE:**
>
> TrevTutor states [congruence](#def-congruence) as [divisibility of a difference](#thm-congruence-divides) and groups the [integers](../chapters/sets.llms.md#def-integers) into classes by their [remainders](#def-remainder) in [Modular Arithmetic](https://www.youtube.com/watch?v=d-n92Ml1iu0) (8 min) [\[1\]](#ref-trevtutordiscrete).

> **NOTE:**
>
> **Example 6 (Congruences to** $8$ modulo $5$) By [Solution 3](#sol-minus-eight) and [Theorem 2](#thm-congruence-divides), $23$, $38$ and $-7$ are [congruent](#def-congruence) to $8$ modulo $5$, $23 \equiv 8 \pmod{5}$, $38 \equiv 8 \pmod{5}$ and $-7 \equiv 8 \pmod{5}$, but $50 \not\equiv 8 \pmod{5}$.

> **NOTE:**
>
> **Exercise 7 (Integers congruent to** $4$ modulo $7$) Consider the [integers](../chapters/sets.llms.md#def-integers) $-3$, $11$, and $30$.
>
> Which of them are [congruent to](#def-congruence) $4$ modulo $7$?

> **NOTE:**
>
> *Solution 7*. $-3$ and $11$ are, but $30$ is not. By [Theorem 2](#thm-congruence-divides), it is enough to subtract $4$ from each [integer](../chapters/sets.llms.md#def-integers) and check whether $7$ [divides](#def-divides) what is left:
>
> - $-3 - 4 = -7 = 7 \cdot(-1)$, so $-3 \equiv 4 \pmod{7}$.
> - $11 - 4 = 7 = 7 \cdot 1$, so $11 \equiv 4 \pmod{7}$.
> - $30 - 4 = 26$. Since $7 \cdot 3 = 21 < 26 < 28 = 7 \cdot 4$, no integer $c$ has $7 c = 26$, so $30 \not\equiv 4 \pmod{7}$.

> **NOTE:**
>
> *Remark 4* (Two meanings of $\equiv$). The symbol $\equiv$ also means [logical equivalence](../chapters/equivalence-negation.llms.md#def-logically-equivalent). The “$(\operatorname{mod} n)$” after it says which meaning is in use: $23 \equiv 8 \pmod{5}$ is a statement about two integers, and $P \equiv Q$ is a statement about two propositions.

> **NOTE:**
>
> *Remark 5* (Congruence is not the mod operator). [Congruence](#def-congruence) compares two [remainders](#def-remainder), and the mod operator of a programming language computes one remainder, so congruence and the mod operator differ. In Racket, [`(modulo 23 5)`](https://docs.racket-lang.org/reference/generic-numbers.html#%28def._%28%28quote._~23~25kernel%29._modulo%29%29 "modulo in the Racket documentation") is the number $3$, which is ${23 \bmod 5}$, while $23 \equiv 8 \pmod{5}$ is a [proposition](../chapters/propositional-logic.llms.md#def-proposition), which is true or false.

# 4 Binary representation

> **NOTE:**
>
> **Exercise 8 (Weighing with powers of two)** A balance comes with four weights of 1, 2, 4, and 8 grams, one of each. Every weight used goes on the same pan.
>
> Which of the weights together weigh exactly 13 grams?

> **NOTE:**
>
> *Solution 8*. Three weights work: 8, 4, and 1 grams, since $8 + 4 + 1 = 13$. Giving each weight a factor,
>
> $$13 = 1 \cdot 8 + 1 \cdot 4 + 0 \cdot 2 + 1 \cdot 1.
> \tag{7}$$
>
> Each factor 1 marks a weight on the pan, and the factor 0 marks the weight left off.

> **NOTE:**
>
> **Definition 6 (Binary representation)**  
>
> A **binary representation** of a [positive integer](../chapters/sets.llms.md#def-positive-integer) $n$ is a choice of digits from $d_k$ down to $d_0$ such that each digit is 1 or 0, the first digit $d_k$ is 1, and [Equation 8](#eq-binary-representation) holds [\[5\]](#ref-wikipedia_binary_number):
>
> $$n = d_k 2^k + \cdots + d_1 2 + d_0.
> \tag{8}$$

> **NOTE:**
>
> **Example 7 (The binary representation of 6)**  
>
> The [binary representation](#def-binary-representation) of 6 is 110, because
>
> $$6 = 1 \cdot 2^2 + 1 \cdot 2 + 0.
> \tag{9}$$

> **NOTE:**
>
> **Definition 7 (Binary digit)**  
>
> A **binary digit** is one of the digits 0 and 1 of a [binary representation](#def-binary-representation), whose digits are placed side by side: $d_k d_{k - 1} \cdots d_1 d_0$ [\[6\]](#ref-wiktionary_binary_digit).

> **NOTE:**
>
> **Example 8 (Finding the binary digits of 6 by division)**  
>
> The [binary digits](#def-binary-digit) of 6 in [Example 7](#exm-binary-six) are the [remainders](#def-remainder) of repeated division by 2, read from the last division to the first:
>
> $$\begin{aligned}
> 6 &= 2 \cdot 3 + 0 && \text{(last digit 0)}
> \\ 3 &= 2 \cdot 1 + 1 && \text{(next digit 1)}
> \\ 1 &= 2 \cdot 0 + 1 && \text{(first digit 1)}
> \end{aligned}
> \tag{10}$$

# Definitions on this page

- [Definition 1 (Inequality)](#def-inequality)
- [Definition 2 (Divides)](#def-divides)
- [Definition 3 (Prime number)](#def-prime)
- [Definition 4 (Remainder,](#def-remainder) ${a \bmod n}$)
- [Definition 5 (Congruence modulo](#def-congruence) $n$)
- [Definition 6 (Binary representation)](#def-binary-representation)
- [Definition 7 (Binary digit)](#def-binary-digit)

# References

\[1\]

TrevTutor, “Discrete math (sets, logic, proofs, relations, counting, number theory, functions).” YouTube playlist. Available: <https://www.youtube.com/playlist?list=PLDDGPdw7e6Ag1EIznZ-m-qXu4XX3A0cIz>

\[2\]

Wikipedia contributors, “Prime number — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Prime_number>

\[3\]

Wikipedia contributors, “Euclidean division — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Euclidean_division>

\[4\]

Wikipedia contributors, “Modular arithmetic — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Modular_arithmetic>

\[5\]

Wikipedia contributors, “Binary number — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Binary_number>

\[6\]

Wiktionary contributors, “Binary digit — Wiktionary, the free dictionary.” 2026. Available: <https://en.wiktionary.org/wiki/binary_digit>

Back to top
