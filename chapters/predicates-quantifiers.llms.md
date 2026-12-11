# Predicates and Quantifiers

Code

For all, there exists, and the order they come in

Published

Last modified: 2026-12-11 00:28:06 (PST)

> **NOTE:**
>
> Adapted from Kameron Decker Harris’s Fall 2026 lecture notes “Logic 2” and “Logic 3”, which are typed transcriptions of Scott Wehrwein’s Spring 2025 handwritten lecture notes. The convention that a conditional about a variable means “for all” comes from those notes; the exercises are new.

> **NOTE:**
>
> **Exercise 1 (Four passing tests)** A function `is_leap(y)` returns true exactly when the year $y$ is [divisible](../chapters/direct-proof.llms.md#def-divides) by 4. It gives the right answer for 2000, 2020, 2023 and 2024. In the [Gregorian calendar](https://en.wikipedia.org/wiki/Gregorian_calendar), a year is a [leap year](https://en.wikipedia.org/wiki/Leap_year) when it is divisible by 4, except that a year divisible by 100 is a leap year only when it is also divisible by 400. Find a year for which `is_leap` gives the wrong answer.

> **NOTE:**
>
> *Solution 1*. The year 1900 is divisible by 4, so `is_leap(1900)` returns true. But 1900 is divisible by 100 and not by 400, so 1900 was not a leap year.
>
> The four passing tests show that `is_leap` is right for some years. The one year 1900 shows that it is not right for every year. “Right for some years” and “right for every year” are different claims, and a [test suite](https://en.wikipedia.org/wiki/Test_suite) can only check the first. [Lotus 1-2-3](https://en.wikipedia.org/wiki/Lotus_1-2-3) made the same mistake about 1900. [Microsoft Excel](https://en.wikipedia.org/wiki/Microsoft_Excel) kept the mistake, so that its dates would match those of Lotus 1-2-3 ([Microsoft 2026](#ref-microsoft_excel_1900_leap_year)). [Predicates](../chapters/propositional-logic.llms.md#def-predicate) and [quantifiers](#def-quantifier) are the notation for writing “for some” and “for every” precisely (see the [Quantifiers](#sec-quantifiers) section below).

# 1 Predicates

> **NOTE:**
>
> **Exercise 2 (Plug in a value)** Let $L(s)$ be the sentence “the string $s$ has more than 3 characters”.
>
> 1.  Is $L(s)$ true or false?
> 2.  What are the truth values of $L(\texttt{"cat"})$, $L(\texttt{"logic"})$ and $L(\texttt{""})$?

> **NOTE:**
>
> *Solution 2*.
>
> 1.  Neither: $L(s)$ has no truth value until we know which string $s$ is. It is a predicate ([Definition: Predicate](../chapters/propositional-logic.llms.md#def-predicate)), not a proposition ([Definition: Proposition, statement](../chapters/propositional-logic.llms.md#def-proposition)).
>
> 2.  Each value of $s$ turns $L(s)$ into a proposition:
>
>     - $L(\texttt{"cat"})$ is false, since `"cat"` has 3 characters.
>     - $L(\texttt{"logic"})$ is true, since `"logic"` has 5 characters.
>     - $L(\texttt{""})$ is false, since the empty string has 0 characters.

> **NOTE:**
>
> **Definition 1 (Domain of discourse, universe of discourse)** The **[domain of discourse](https://en.wiktionary.org/wiki/domain_of_discourse)** (or **[universe of discourse](https://en.wiktionary.org/wiki/universe_of_discourse)**) of a [predicate](../chapters/propositional-logic.llms.md#def-predicate) $P(x)$ is the [set](../chapters/sets.llms.md#def-set) of values its variable $x$ may take. A predicate in several variables has a domain of discourse for each variable.

> **NOTE:**
>
> **Example 1 (The domain changes the truth value)**  
>
> Let $P(x)$ be the [predicate](../chapters/propositional-logic.llms.md#def-predicate) “$x^2 = 2$”. If its [domain of discourse](#def-domain-of-discourse) is the [real numbers](../chapters/sets.llms.md#def-real-numbers), then $P(x)$ is true for $x = \sqrt{2}$. If its domain of discourse is the [integers](../chapters/direct-proof.llms.md#def-integers), then $P(x)$ is false for every $x$, since the [squares](https://morrison-lab.github.io/mds/algebra-basics.html#def-square) of the [integers](../chapters/direct-proof.llms.md#def-integers) are $0, 1, 4, 9, \ldots$, and none of them is $2$.

> **NOTE:**
>
> *Remark 1* (Predicates with more than one variable). A predicate can have more than one variable: “$x < y$” is a predicate $P(x, y)$ in the two variables $x$ and $y$. Its [domain](#def-domain-of-discourse) is a set of pairs, such as the pairs $(x, y)$ of real numbers.

> **NOTE:**
>
> *Remark 2* (Predicates in Racket). A Racket function that returns `#t` or `#f` is also called a predicate, and by convention its name ends in `?`, as in [`even?`](https://docs.racket-lang.org/reference/number-types.html#%28def._%28%28quote._~23~25kernel%29._even~3f%29%29 "even? in the Racket documentation") and [`string?`](https://docs.racket-lang.org/reference/strings.html#%28def._%28%28quote._~23~25kernel%29._string~3f%29%29 "string? in the Racket documentation"). The predicate $L(s)$ from [Exercise 2](#exr-predicate-values) is
>
> ``` racket
> (define (long? s)
>   (> (string-length s) 3))
> ```
>
> and it is true of `"logic"`:
>
> ``` racket
> (long? "logic")
> ; #t
> ```

# 2 Quantifiers

> **NOTE:**
>
> **Exercise 3 (All or some)** Let $S = \{2, 3, 5, 7\}$. Which of these four sentences are true?
>
> 1.  Every element of $S$ is prime.
> 2.  Every element of $S$ is odd.
> 3.  Some element of $S$ is even.
> 4.  Some element of $S$ is greater than 10.

> **NOTE:**
>
> *Solution 3*.
>
> 1.  True: $2$, $3$, $5$ and $7$ are all prime.
> 2.  False: $2$ is not odd. One element that fails is enough.
> 3.  True: $2$ is even. One element that works is enough.
> 4.  False: none of $2$, $3$, $5$ and $7$ is greater than $10$.

> **NOTE:**
>
> **Definition 2 (Quantifier)** A **[quantifier](https://en.wiktionary.org/wiki/quantifier)** ([Wikipedia contributors 2026c](#ref-wikipedia_quantifier_logic)) turns a predicate $P(x)$ ([Definition: Predicate](../chapters/propositional-logic.llms.md#def-predicate)) about the elements $x$ of a set $S$ into a proposition ([Definition: Proposition, statement](../chapters/propositional-logic.llms.md#def-proposition)). There are two, each defined next: the universal quantifier and the existential quantifier.

> **NOTE:**
>
> **Definition 3 (Universal quantifier)** The **[universal quantifier](https://en.wiktionary.org/wiki/universal_quantifier)** ([Wikipedia contributors 2026d](#ref-wikipedia_universal_quantification)) “for all” is a quantifier ([Definition 2](#def-quantifier)): $\forall x \in S, P(x)$ (“for every $x$ in $S$, $P(x)$”) is true when $P(x)$ is true for every element $x$ of $S$, and false otherwise.

> **NOTE:**
>
> **Definition 4 (Existential quantifier)** The **[existential quantifier](https://en.wiktionary.org/wiki/existential_quantifier)** ([Wikipedia contributors 2026b](#ref-wikipedia_existential_quantification)) “there exists” is a quantifier ([Definition 2](#def-quantifier)): $\exists x \in S, P(x)$ (“there is an $x$ in $S$ such that $P(x)$”) is true when $P(x)$ is true for at least one element $x$ of $S$, and false otherwise.

> **NOTE:**
>
> **Example 2 (A universally quantified proposition)** Let $P(x)$ be the predicate “$x$ is [even](../chapters/direct-proof.llms.md#def-even-odd)”.
>
> - “$\forall x \in \mathopen{}\left\{2, 4, 6\right\}\mathclose{}, P(x)$” is true, because $2$, $4$, and $6$ are all even.
> - “$\forall x \in \mathopen{}\left\{2, 3, 4\right\}\mathclose{}, P(x)$” is false, because $P(3)$ is false.

> **NOTE:**
>
> **Example 3 (An existentially quantified proposition)** Let $P(x)$ be the predicate “$x$ is [even](../chapters/direct-proof.llms.md#def-even-odd)”.
>
> - “$\exists x \in \mathopen{}\left\{1, 2, 3\right\}\mathclose{}, P(x)$” is true, because $P(2)$ is true.
> - “$\exists x \in \mathopen{}\left\{1, 3, 5\right\}\mathclose{}, P(x)$” is false, because none of $1$, $3$, and $5$ is even.

> **NOTE:**
>
> **Example 4 (Quantified propositions)** Let $P(x)$ be the predicate “$x > 2$”, for [integers](../chapters/direct-proof.llms.md#def-integers) $x$.
>
> - “$\exists x \in \mathopen{}\left\{1, 2, 3\right\}\mathclose{}, P(x)$” is true, because $P(3)$ is true.
> - “$\forall x \in \mathopen{}\left\{1, 2, 3\right\}\mathclose{}, P(x)$” is false, because $P(1)$ is false.
> - “$\forall x \in \mathopen{}\left\{3, 4, 5\right\}\mathclose{}, P(x)$” is true, because $3 > 2$, $4 > 2$, and $5 > 2$ are all true.

> **NOTE:**
>
> *Remark 3* (Reading and writing quantifiers). English has many phrasings of each quantifier:
>
> - $\forall$: “for all”, “for every”, “for each”, “for any”, “every”, “all”.
> - $\exists$: “there exists”, “there is”, “for some”, “some”, “at least one”.
>
> Books also differ in punctuation: $\forall x \in S, P(x)$ is also written $\forall x \in S : P(x)$, $(\forall x \in S)\, P(x)$, or $\forall x \in S .\, P(x)$. When the domain is clear, it is often left out, as in $\forall x, P(x)$.

> **NOTE:**
>
> *Remark 4* (Quantifiers in Racket). On a finite list, Racket computes the two quantifiers with [`andmap`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Fmap..rkt%29._andmap%29%29 "andmap in the Racket documentation") and [`ormap`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Fmap..rkt%29._ormap%29%29 "ormap in the Racket documentation"). Here they give the answers to parts 2 and 3 of [Exercise 3](#exr-finite-quantifiers):
>
> ``` racket
> (andmap odd? (list 2 3 5 7))
> ; #f
> (ormap even? (list 2 3 5 7))
> ; #t
> ```

> **NOTE:**
>
> **Exercise 4 (Nothing to check)** Let $\emptyset$ be the empty set, the set with no elements. What are the truth values of $\forall x \in \emptyset, x > 5$ and $\exists x \in \emptyset, x > 5$?
>
> > **TIP:**
> >
> > What would make each one false?

> **NOTE:**
>
> *Solution 4*. $\forall x \in \emptyset, x > 5$ is true. It would be false only if some element of $\emptyset$ were not greater than $5$, and $\emptyset$ has no elements.
>
> $\exists x \in \emptyset, x > 5$ is false, since $\emptyset$ has no element at all, let alone one greater than $5$.
>
> Racket agrees: [`(andmap positive? '())`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Fmap..rkt%29._andmap%29%29 "andmap in the Racket documentation") returns `#t`, and [`(ormap positive? '())`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Fmap..rkt%29._ormap%29%29 "ormap in the Racket documentation") returns `#f`.

> **NOTE:**
>
> **Definition 5 (Vacuous truth)** A statement of the form “every element of $A$ has property $P$” is **vacuously true** ([Wikipedia contributors 2026e](#ref-wikipedia_vacuous_truth)) when $A$ is the [empty set](../chapters/sets.llms.md#def-empty-set): $A$ has no elements, so no element of $A$ fails to have property $P$.

# 3 Counterexamples

> **NOTE:**
>
> **Exercise 5 (A pattern that breaks)** Consider the claim “for every integer $n \ge 0$, $n^2 + n + 41$ is prime”.
>
> 1.  Check the claim for $n = 0, 1, 2, 3$.
> 2.  Find an integer $n \ge 0$ for which the claim fails.
>
> > **TIP:**
> >
> > Look for an $n$ that makes every term of $n^2 + n + 41$ a multiple of $41$.

> **NOTE:**
>
> *Solution 5*.
>
> 1.  The values are $41$, $43$, $47$ and $53$, which are all prime.
> 2.  Take $n = 41$: $41^2 + 41 + 41 = 41 \cdot (41 + 1 + 1) = 41 \cdot 43$, which is not prime. The value $n = 40$ also fails: $40^2 + 40 + 41 = 1681 = 41^2$.
>
> The claim held for every value we checked in part 1, and it is still false: checking some cases cannot prove a universal claim.

> **NOTE:**
>
> **Definition 6 (Counterexample)** A **[counterexample](https://en.wiktionary.org/wiki/counterexample)** ([Wikipedia contributors 2026a](#ref-wikipedia_counterexample)) to a proposition of the form “for every $x$ in $A$, $P(x)$”, where $P(x)$ is a predicate ([Definition: Predicate](../chapters/propositional-logic.llms.md#def-predicate)), is an element $x$ of $A$ for which $P(x)$ is false. A single counterexample shows that the proposition is false.

> **NOTE:**
>
> **Example 5 (A counterexample)** The proposition “for every integer $n$, $n + n > n$” is false. The integer $n = 0$ is a counterexample: $0 + 0 = 0$, and $0 > 0$ is false. The proposition is true for some integers, such as $n = 3$, since $3 + 3 = 6 > 3$, but one counterexample is enough to make it false.

> **NOTE:**
>
> *Remark 5* (One example, or every element). Settling a quantified proposition takes one element in two cases, and every element of the domain in the other two:
>
> - To show that $\exists x \in S, P(x)$ is true, it is enough to find one $x$ in $S$ with $P(x)$ true.
> - To show that $\forall x \in S, P(x)$ is false, it is enough to find one $x$ in $S$ with $P(x)$ false.
> - To show that $\forall x \in S, P(x)$ is true, show $P(x)$ for every $x$ in $S$.
> - To show that $\exists x \in S, P(x)$ is false, show that $P(x)$ is false for every $x$ in $S$.
>
> When $S$ is infinite, the last two need a proof rather than a check of each element.

# 4 Quantified conditionals

> **NOTE:**
>
> **Exercise 6 (A hidden “for all”)** Consider the sentence “if a string has more than 3 characters, then it is not empty”. Let $L(s)$ be “$s$ has more than 3 characters” and $N(s)$ be “$s$ is not empty”, for strings $s$.
>
> 1.  Write the sentence in symbols, with its quantifier.
> 2.  Is it true?
> 3.  Is its converse ([Definition: Converse](../chapters/propositional-logic.llms.md#def-converse)) true?

> **NOTE:**
>
> *Solution 6*.
>
> 1.  The sentence is about every string, so it is $\forall s, (L(s) \Rightarrow N(s))$.
> 2.  True: a string with more than 3 characters has at least 1 character, so it is not empty.
> 3.  The converse is $\forall s, (N(s) \Rightarrow L(s))$: “if a string is not empty, then it has more than 3 characters”. It is false. The string `"ab"` is a counterexample: it is not empty, but it has only 2 characters.

> **NOTE:**
>
> *Remark 6* (A conditional about a variable means “for all”). By convention, a conditional whose parts are predicates, such as “if $x > 3$, then $x > 1$”, means the universal statement $\forall x, (x > 3 \Rightarrow x > 1)$, even though no quantifier is written. Mathematical statements leave out “for all” in this way all the time, so put it back before deciding whether the statement is true.

# 5 Nested quantifiers

> **NOTE:**
>
> **Exercise 7 (Who takes what)** Three students take courses as follows.
>
> | Student | Courses  |
> |---------|----------|
> | Ana     | 201, 241 |
> | Ben     | 241      |
> | Cy      | 201, 247 |
>
> Let $E(s, c)$ be “student $s$ takes course $c$”, where $s$ ranges over the students and $c$ over the courses 201, 241 and 247. Which of these are true?
>
> 1.  $\forall s, \exists c, E(s, c)$
> 2.  $\exists c, \forall s, E(s, c)$
> 3.  $\forall c, \exists s, E(s, c)$
> 4.  $\exists s, \forall c, E(s, c)$

> **NOTE:**
>
> *Solution 7*.
>
> 1.  True: “every student takes some course”. Ana takes 201, Ben takes 241, and Cy takes 201.
> 2.  False: “some course is taken by every student”. Ben does not take 201, Cy does not take 241, and Ana does not take 247.
> 3.  True: “every course has some student”. Ana takes 201 and 241, and Cy takes 247.
> 4.  False: “some student takes every course”. Ana does not take 247, Ben does not take 201, and Cy does not take 241.
>
> Parts 1 and 2 use the same quantifiers and the same predicate in a different order, and they have different truth values.

> **NOTE:**
>
> *Remark 7* (Order of quantifiers). Read nested quantifiers from left to right. In $\forall s, \exists c, E(s, c)$, the course $c$ is chosen after the student $s$, so it may depend on $s$. In $\exists c, \forall s, E(s, c)$, one course $c$ must work for every student.
>
> Swapping two quantifiers of the same kind does not change the meaning: $\forall x, \forall y, P(x, y)$ means the same as $\forall y, \forall x, P(x, y)$, and likewise for $\exists$. Swapping a $\forall$ and an $\exists$ can change it, as parts 1 and 2 of [Exercise 7](#exr-enrollment) show.

> **NOTE:**
>
> **Exercise 8 (English to symbols)** Write each sentence in symbols, and say whether it is true.
>
> 1.  Some integer $n$ satisfies $n^2 = 2n + 3$.
> 2.  No integer is both positive and negative.
> 3.  Every list of integers has a largest element.

> **NOTE:**
>
> *Solution 8*.
>
> 1.  $\exists n \in \mathbb{Z}, n^2 = 2n + 3$. True: $3^2 = 9 = 2 \cdot 3 + 3$.
> 2.  $\forall n \in \mathbb{Z}, \neg (n > 0 \land n < 0)$. True: an integer greater than $0$ is not less than $0$.
> 3.  Let $\mathcal{L}$ be the set of lists of integers. The sentence says that each list $\ell$ has an element $m$ that is at least as large as every element $x$ of $\ell$: $$\forall \ell \in \mathcal{L},\
>     \exists m \in \ell,\
>     \forall x \in \ell,\
>     x \le m.$$ Here “$m \in \ell$” means “$m$ is an element of the list $\ell$”. False: the empty list has no elements, so it has no largest element. The sentence is true for every nonempty list.

# 6 Sentences about a small world

> **NOTE:**
>
> **Exercise 9 (Tokens on a shelf)** Five tokens sit on a shelf, one in each of five numbered slots:
>
> | Token | Slot | Shape    | Color |
> |-------|------|----------|-------|
> | $a$   | 1    | circle   | red   |
> | $b$   | 2    | square   | blue  |
> | $c$   | 3    | triangle | red   |
> | $d$   | 4    | circle   | blue  |
> | $e$   | 5    | square   | red   |
>
> [![A shelf with five tokens in a row, labeled a to e above and slot 1 to slot 5 below. Token a is a red circle, b a blue square, c a red triangle, d a blue circle and e a red square. The color of each token is also written under its slot number.](../images/token-world.png)](../images/token-world.png "Figure 1: The shelf of tokens.")
>
> Figure 1: The shelf of tokens.
>
> The variables range over these five tokens. $\text{Circle}(x)$, $\text{Square}(x)$ and $\text{Triangle}(x)$ say what shape $x$ has. $\text{Red}(x)$ and $\text{Blue}(x)$ say what color $x$ is. $\text{Before}(x, y)$ says that $x$ sits in a lower-numbered slot than $y$. Consider these five sentences:
>
> - $S_1$: $\forall x, (\text{Circle}(x) \Rightarrow \text{Red}(x))$
> - $S_2$: $\exists x, (\text{Square}(x) \land \text{Red}(x))$
> - $S_3$: $\exists x, (\text{Triangle}(x) \land \text{Blue}(x))$
> - $S_4$: $\exists x, \forall y, ((x = y) \lor \text{Before}(x, y))$
> - $S_5$: $\forall x, (\text{Blue}(x) \Rightarrow \exists y, (\text{Red}(y) \land \text{Before}(y, x)))$
>
> Which of them are true on this shelf?

> **NOTE:**
>
> *Solution 9*.
>
> $S_2$, $S_4$ and $S_5$ are true; $S_1$ and $S_3$ are false.
>
> - $S_1$ says “every circle is red”. It is false: token $d$ is a blue circle, so $d$ is a counterexample.
> - $S_2$ says “some square is red”. It is true: token $e$ is a red square.
> - $S_3$ says “some triangle is blue”. It is false: the only triangle is $c$, and $c$ is red.
> - $S_4$ says “some token comes before every other token”. It is true: token $a$ sits in slot 1, so $a$ comes before $b$, $c$, $d$ and $e$.
> - $S_5$ says “every blue token has a red token somewhere before it”. It is true: the blue tokens are $b$ and $d$, and the red token $a$ comes before both of them.
>
> To show that a “for all” sentence is false, one counterexample is enough. To show that a “there exists” sentence is false, we check every token, as we did for $S_3$.

> **NOTE:**
>
> **Exercise 10 (Change one token)** Change the shape or the color of exactly one token on the shelf of [Exercise 9](#exr-token-world) so that all five sentences $S_1$ to $S_5$ are true.

> **NOTE:**
>
> *Solution 10*.
>
> Make $d$ a triangle, and keep it blue. No other single change works.
>
> $S_1$ is false only because of $d$, a blue circle, so the change must be to $d$: either $d$ becomes red, or $d$ stops being a circle. $S_3$ needs a blue triangle. If $d$ becomes red, the shelf has no blue triangle, because $c$ is the only triangle and $c$ is red. If $d$ becomes a square, the shelf still has no triangle but $c$. So the only change that works is to make $d$ a blue triangle.
>
> That change keeps $S_2$, $S_4$ and $S_5$ true: $e$ is still a red square, $a$ still sits in slot 1, and $d$ is still blue, with the red token $a$ before it.

> **NOTE:**
>
> **Exercise 11 (Build a shelf)** Using the shapes, colors and predicates of [Exercise 9](#exr-token-world), describe a shelf of three tokens on which $(\exists x, \text{Circle}(x)) \land (\exists x, \text{Red}(x))$ is true but $\exists x, (\text{Circle}(x) \land \text{Red}(x))$ is false.

> **NOTE:**
>
> *Solution 11*.
>
> One answer: a blue circle in slot 1, a red square in slot 2, and a blue triangle in slot 3.
>
> The blue circle makes “some token is a circle” true. The red square makes “some token is red” true. But no token is both a circle and red. Any shelf works that has a circle and a red token but no red circle.
>
> The two parts of the first sentence may have different witnesses. The second sentence needs one token that is both a circle and red.

> **NOTE:**
>
> **Exercise 12 (The other direction)** Is there a shelf on which $\exists x, (\text{Circle}(x) \land \text{Red}(x))$ is true but $(\exists x, \text{Circle}(x)) \land (\exists x, \text{Red}(x))$ is false?

> **NOTE:**
>
> *Solution 12*.
>
> No. Suppose some token is a red circle. That token is a circle, so “some token is a circle” is true. It is also red, so “some token is red” is true.
>
> So on every shelf, “some token is a red circle” implies “some token is a circle and some token is red”. [Exercise 11](#exr-token-world-build) shows a shelf where the implication in the other direction fails.

> **NOTE:**
>
> *Remark 8* (Further reading).
>
> - Barker-Plummer, Barwise and Etchemendy’s [*Language, Proof and Logic*](https://www.gradegrinder.net/Products/lpl-index.html) (2nd edition, CSLI Publications) introduces quantifiers in Part II, with multiple quantifiers in Chapter 11. Its Tarski’s World program has students judge sentences in a world of blocks, as [Exercise 9](#exr-token-world) does with tokens on a shelf. The book is not free. Its software and Grade Grinder need a paid registration for each student, so it is optional reading.
> - [*forall x: Calgary*](https://forallx.openlogicproject.org/), by Thomas-Bolduc and Zach of the Open Logic Project, is a free textbook that covers first-order logic and its quantifiers.

# Definitions on this page

- [Definition 1 (Domain of discourse, universe of discourse)](#def-domain-of-discourse)
- [Definition 2 (Quantifier)](#def-quantifier)
- [Definition 3 (Universal quantifier)](#def-universal-quantifier)
- [Definition 4 (Existential quantifier)](#def-existential-quantifier)
- [Definition 5 (Vacuous truth)](#def-vacuous-truth)
- [Definition 6 (Counterexample)](#def-counterexample)

# References

Microsoft. 2026. *Excel Incorrectly Assumes That the Year 1900 Is a Leap Year*. Microsoft Learn. <https://learn.microsoft.com/en-us/troubleshoot/microsoft-365-apps/excel/wrongly-assumes-1900-is-leap-year>.

Wikipedia contributors. 2026a. *Counterexample — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Counterexample>.

Wikipedia contributors. 2026b. *Existential Quantification — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Existential_quantification>.

Wikipedia contributors. 2026c. *Quantifier (Logic) — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Quantifier_(logic)>.

Wikipedia contributors. 2026d. *Universal Quantification — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Universal_quantification>.

Wikipedia contributors. 2026e. *Vacuous Truth — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Vacuous_truth>.

Back to top
