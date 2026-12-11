# Sets

Code

Elements, subsets, products and operations

Published

Last modified: 2026-12-10 19:44:18 (PST)

> **NOTE:**
>
> Adapted from Kameron Decker Harris’s Fall 2026 lecture notes “Sets 0” to “Sets 3”, which are typed transcriptions of Scott Wehrwein’s Spring 2025 handwritten lecture notes. These come from those notes:
>
> - roster notation, and that order and repetition do not matter in a set;
> - the table of sets of numbers;
> - set-builder notation with a test and with an expression;
> - cardinality, and the pattern of the example of a set whose elements are sets;
> - countably infinite sets, and the diagonal argument that the real numbers are not countable;
> - subsets, strict subsets and power sets;
> - tuples and Cartesian products, including products of three sets;
> - union, intersection, difference, complement and the universal set (with its example of the even integers), with their other notations;
> - Venn diagrams.
>
> The exercises are new.

> **NOTE:**
>
> **Exercise 1 (Keywords in two languages)** A code editor [highlights](https://en.wikipedia.org/wiki/Syntax_highlighting) the [keywords](https://en.wikipedia.org/wiki/Reserved_word) of [Python](https://en.wikipedia.org/wiki/Python_(programming_language)) and of [C](https://en.wikipedia.org/wiki/C_(programming_language)). These are the keywords each language uses for branches and loops:
>
> - [Python](https://docs.python.org/3/reference/lexical_analysis.html#keywords): [`if`](https://docs.racket-lang.org/reference/if.html#%28form._%28%28quote._~23~25kernel%29._if%29%29 "if in the Racket documentation"), `elif`, [`else`](https://docs.racket-lang.org/reference/if.html#%28form._%28%28lib._racket%2Fprivate%2Fletstx-scheme..rkt%29._else%29%29 "else in the Racket documentation"), [`for`](https://docs.racket-lang.org/reference/for.html#%28form._%28%28lib._racket%2Fprivate%2Fbase..rkt%29._for%29%29 "for in the Racket documentation"), `while`, `break`, `continue`, `return`;
> - [C](https://www.open-std.org/jtc1/sc22/wg14/www/docs/n1570.pdf) (section 6.4.1 of the C11 standard draft): [`if`](https://docs.racket-lang.org/reference/if.html#%28form._%28%28quote._~23~25kernel%29._if%29%29 "if in the Racket documentation"), [`else`](https://docs.racket-lang.org/reference/if.html#%28form._%28%28lib._racket%2Fprivate%2Fletstx-scheme..rkt%29._else%29%29 "else in the Racket documentation"), `switch`, [`case`](https://docs.racket-lang.org/reference/case.html#%28form._%28%28lib._racket%2Fprivate%2Fmore-scheme..rkt%29._case%29%29 "case in the Racket documentation"), `default`, [`for`](https://docs.racket-lang.org/reference/for.html#%28form._%28%28lib._racket%2Fprivate%2Fbase..rkt%29._for%29%29 "for in the Racket documentation"), `while`, [`do`](https://docs.racket-lang.org/reference/for.html#%28form._%28%28lib._racket%2Fprivate%2Fmore-scheme..rkt%29._do%29%29 "do in the Racket documentation"), `break`, `continue`, `return`, `goto`.
>
> Which of these words are keywords in both languages?

> **NOTE:**
>
> *Solution 1*. Seven words are keywords in both languages: [`if`](https://docs.racket-lang.org/reference/if.html#%28form._%28%28quote._~23~25kernel%29._if%29%29 "if in the Racket documentation"), [`else`](https://docs.racket-lang.org/reference/if.html#%28form._%28%28lib._racket%2Fprivate%2Fletstx-scheme..rkt%29._else%29%29 "else in the Racket documentation"), [`for`](https://docs.racket-lang.org/reference/for.html#%28form._%28%28lib._racket%2Fprivate%2Fbase..rkt%29._for%29%29 "for in the Racket documentation"), `while`, `break`, `continue` and `return`.
>
> The answer does not depend on the order in which the words are listed. A word listed twice would still count once. A collection where only membership matters, and not order or repetition, is a [set](#def-set), defined in the [Sets and their elements](#sec-sets) section below. The question asked for the words that belong to both sets, their [intersection](#def-intersection). Other questions about the editor ask for other combinations, such as the words in either list (the [union](#def-union)), or the words in the Python list but not in the C list (the [difference](#def-set-difference)). The [Set operations](#sec-set-operations) section below defines all three.

# 1 Sets and their elements

> **NOTE:**
>
> **Exercise 2 (Days that begin with T)** Let $W$ be the set of days of the week whose English names begin with the letter T. List the elements of $W$.

> **NOTE:**
>
> *Solution 2*. $W = {\mathopen{}\left\{\text{Tuesday}, \text{Thursday}\right\}\mathclose{}}$.

> **NOTE:**
>
> **Definition 1 (Set)** A **[set](https://en.wikipedia.org/wiki/Set_(mathematics))** is a collection of distinct objects, called its elements. We write $a \in A$ when $a$ is an element of the set $A$, and $a \notin A$ when it is not. Two sets are equal when they have exactly the same elements.

> **NOTE:**
>
> *Remark 1* (Naive and formal set theory). [Definition 1](#def-set) is the informal (“naive”) notion of a set, which is all these notes need. Formal set theory states axioms for sets instead ([Wikipedia contributors 2026u](#ref-wikipedia_set_mathematics)). For example, the last sentence of [Definition 1](#def-set), that two sets are equal when they have exactly the same elements, is one of those axioms, the *axiom of extensionality*.

> **NOTE:**
>
> **Example 1 (Sets of die rolls)** The possible results of rolling a six-sided die form the set ${\mathopen{}\left\{1, 2, 3, 4, 5, 6\right\}\mathclose{}}$, with $3 \in {\mathopen{}\left\{1, 2, 3, 4, 5, 6\right\}\mathclose{}}$ and $7 \notin {\mathopen{}\left\{1, 2, 3, 4, 5, 6\right\}\mathclose{}}$. The sets ${\mathopen{}\left\{1, 2, 3\right\}\mathclose{}}$ and ${\mathopen{}\left\{3, 2, 1\right\}\mathclose{}}$ are equal, because they have the same elements; the order in which the elements are listed does not matter.

> **NOTE:**
>
> **Definition 2 (Roster notation)** Writing a [set](#def-set) by listing its elements between braces, as in ${\mathopen{}\left\{1, 2, 3\right\}\mathclose{}}$, is called **[roster notation](https://en.wikipedia.org/wiki/Roster_notation)** ([Wikipedia contributors 2026u](#ref-wikipedia_set_mathematics)). An ellipsis, “$\ldots$”, can stand for elements that follow a clear pattern, as in ${\mathopen{}\left\{10, 20, 30, \ldots, 90\right\}\mathclose{}}$.

> **NOTE:**
>
> **Example 2 (Rosters of vowels and odd integers)**  
>
> In [roster notation](#def-roster-notation), the vowels of English are ${\mathopen{}\left\{a, e, i, o, u\right\}\mathclose{}}$, and the [odd integers](../chapters/direct-proof.llms.md#def-odd) from $1$ to $99$ are ${\mathopen{}\left\{1, 3, 5, \ldots, 99\right\}\mathclose{}}$, where the ellipsis stands for the odd integers from $7$ to $97$. Listing an element twice does not add an element, and the order of the list does not matter: ${\mathopen{}\left\{a, a, e\right\}\mathclose{}}$, ${\mathopen{}\left\{e, a\right\}\mathclose{}}$ and ${\mathopen{}\left\{a, e\right\}\mathclose{}}$ are the same [set](#def-set), since they have the same elements.

> **NOTE:**
>
> **Definition 3 (Natural numbers)** The **[natural numbers](https://en.wiktionary.org/wiki/natural_numbers)** are $0$ and the [positive integers](../chapters/direct-proof.llms.md#def-positive-integer), as the international standard on mathematical signs and symbols defines them ([International Organization for Standardization 2019](#ref-iso80000_2_2019); [Wikipedia contributors 2026q](#ref-wikipedia_natural_number)):
>
> $$\mathbb{N}\stackrel{\text{def}}{=}\mathopen{}\left\{0, 1, 2, 3, \ldots\right\}\mathclose{} \tag{1}$$

> **NOTE:**
>
> **Definition 4 (Non-negative integers)** The **[non-negative integers](https://en.wikipedia.org/wiki/Non-negative_integers)** are the [integers](../chapters/direct-proof.llms.md#def-integers) greater than or equal to $0$: $0, 1, 2, 3, \ldots$

> **NOTE:**
>
> **Example 3 (Natural numbers in a data analysis)**  
>
> - A count outcome, such as the number of hospital visits in a year, can be $0$, so the set of values it can take is $\mathbb{N}$.
> - Observation indices start at $1$, so we write $i \in \mathopen{}\left\{1, \ldots, n\right\}\mathclose{}$ with $n \in \mathbb{N}$. A data set with $n = 0$ observations has no indices.

> **NOTE:**
>
> **Exercise 3 (Which numbers are natural?)** List the elements of the set $\mathopen{}\left\{n \in \mathbb{N}: n < 3\right\}\mathclose{}$. Is your answer the same in every textbook?

> **NOTE:**
>
> *Solution 3*. The answer depends on whether the source counts $0$ as a natural number:
>
> - if $\mathbb{N}$ starts at $0$, the set is $\mathopen{}\left\{0, 1, 2\right\}\mathclose{}$;
> - if $\mathbb{N}$ starts at $1$, the set is $\mathopen{}\left\{1, 2\right\}\mathclose{}$.
>
> Both conventions are in common use, so the answer is not the same in every textbook. These notes follow ISO 80000-2 in [defining the natural numbers](#def-natural-numbers), so here the set is $\mathopen{}\left\{0, 1, 2\right\}\mathclose{}$.

> **NOTE:**
>
> These notes follow ISO 80000-2, which includes $0$ in $\mathbb{N}$, as the earlier standard ISO 31-11 (1978) did. Other sources may define $\mathbb{N}$ differently, so check each source’s definition before reading its formulas:
>
> - Many sources start $\mathbb{N}$ at $1$ instead.
> - To remove the ambiguity, some sources write $\mathbb{N}_1$ or $\mathbb{Z}^+$ for $\mathopen{}\left\{1, 2, 3, \ldots\right\}\mathclose{}$, and $\mathbb{N}_0$ or $\mathbb{Z}^{0+}$ for $\mathopen{}\left\{0, 1, 2, \ldots\right\}\mathclose{}$.
> - The words vary too. “Positive integers” ($\mathopen{}\left\{1, 2, 3, \ldots\right\}\mathclose{}$) and “non-negative integers” ($\mathopen{}\left\{0, 1, 2, \ldots\right\}\mathclose{}$) are unambiguous. “Whole numbers” usually includes $0$, but can also mean all of the integers, negative ones included. “Counting numbers” usually starts at $1$, but some sources include $0$.
> - Some older texts write $J$ for the natural numbers.
>
> When a statement needs its numbers to start at $1$, these notes say “[positive integer](../chapters/direct-proof.llms.md#def-positive-integer)” instead of “natural number”.
>
> Source: [Wikipedia, “Natural number”, “Terminology and notation” and “Zero as natural number”](https://en.wikipedia.org/w/index.php?title=Natural_number&oldid=1388446538), which cites ISO 80000-2:2019 and the textbooks using each notation.

> **NOTE:**
>
> **Definition 5 (Real numbers)** A **real number** ([Wikipedia contributors 2026t](#ref-wikipedia_real_number)) is a number that can be written as a decimal expansion: an integer part, followed by a decimal point and a finite or infinite list of decimal places after it. Equivalently, the real numbers are the points on the number line. The set of real numbers is written $\mathbb{R}$.

> **NOTE:**
>
> *Remark 2* (A working definition). [Definition 5](#def-real-numbers) is a working definition, not a construction: it does not say what an infinite decimal expansion is, or how to add or multiply two of them. Rudin ([1976](#ref-rudin1976principles), Appendix to Chapter 1) constructs the real numbers rigorously. Some real numbers have two decimal expansions: for example, $0.999\ldots$ and $1.000\ldots$ are the same real number, $1$.

> **NOTE:**
>
> **Example 4 (Real numbers)**  
>
> - $3$, $-0.5$, and $\frac{1}{3} = 0.333\ldots$ are real numbers.
> - $\pi = 3.14159\ldots$ is a real number.
> - Every rational number ([Definition: Rational numbers](../chapters/contrapositive-contradiction.llms.md#def-rational-numbers)) is a real number, so $\mathbb{N}\subseteq \mathbb{Z} \subseteq \mathbb{Q} \subseteq \mathbb{R}$.

> **NOTE:**
>
> **Definition 6 (Reciprocal (multiplicative inverse))** The **reciprocal** (also called the **multiplicative inverse**) ([Wikipedia contributors 2026p](#ref-wikipedia_multiplicative_inverse)) of a nonzero [real number](#def-real-numbers) $x$ is the real number $\frac{1}{x}$ whose product with $x$ is $1$:
>
> $$x \cdot \frac{1}{x} = 1$$

> **NOTE:**
>
> **Example 5 (Reciprocals)**  
>
> - The [reciprocal](#def-reciprocal) of $5$ is $\frac{1}{5} = 0.2$, because $5 \cdot 0.2 = 1$.
> - The reciprocal of $0.25$ is $4$, because $0.25 \cdot 4 = 1$.
> - The reciprocal of the fraction $\frac{2}{3}$ is $\frac{3}{2}$, because $\frac{2}{3} \cdot \frac{3}{2} = 1$.
> - $0$ has no reciprocal, because $0 \cdot y = 0$ for every real number $y$.

> **NOTE:**
>
> *Remark 3* (Sets of numbers). These notes use these sets of numbers:
>
> | Symbol | Name | Elements |
> |:--:|:---|:---|
> | $\mathbb{N}$ | [natural numbers](#def-natural-numbers) | $0, 1, 2, \ldots$ |
> | $\mathbb{Z}$ | [integers](../chapters/direct-proof.llms.md#def-integers) | $\ldots, -2, -1, 0, 1, 2, \ldots$ |
> | $\mathbb{Q}$ | [rational numbers](../chapters/contrapositive-contradiction.llms.md#def-rational-numbers) | fractions $\frac{a}{b}$ of integers with $b \ne 0$ |
> | $\mathbb{R}$ | [real numbers](#def-real-numbers) | decimal expansions |

# 2 Set-builder notation

> **NOTE:**
>
> **Exercise 4 (Natural numbers with small cubes)** List the natural numbers ([Definition 3](#def-natural-numbers)) $n$ with $n^3 < 100$.

> **NOTE:**
>
> *Solution 4*. $0$, $1$, $2$, $3$ and $4$, whose cubes are $0$, $1$, $8$, $27$ and $64$. Every other natural number $n$ has $n \ge 5$, so $n^3 \ge 125$, which is not less than $100$.

> **NOTE:**
>
> **Definition 7 (Set-builder notation)** For a set $A$ and a statement $P(x)$ about an element $x$, **[set-builder notation](https://en.wiktionary.org/wiki/set-builder_notation)** ([Wikipedia contributors 2026v](#ref-wikipedia_set_builder_notation)) ${\mathopen{}\left\{x \in A : P(x)\right\}\mathclose{}}$ denotes the set of elements $x$ of $A$ for which $P(x)$ is true.

> **NOTE:**
>
> **Example 6 (Even die rolls in set-builder notation)** ${\mathopen{}\left\{x \in {\mathopen{}\left\{1, 2, 3, 4, 5, 6\right\}\mathclose{}} : x \text{ is even}\right\}\mathclose{}} = {\mathopen{}\left\{2, 4, 6\right\}\mathclose{}}$ is the set of [even](../chapters/direct-proof.llms.md#def-even-odd) rolls, and ${\mathopen{}\left\{x \in \mathbb{R}: x > 0\right\}\mathclose{}}$ is the set of positive [real numbers](#def-real-numbers).

> **NOTE:**
>
> **Definition 8 (Empty set)** The **[empty set](https://en.wiktionary.org/wiki/empty_set)** ([Wikipedia contributors 2026g](#ref-wikipedia_empty_set)), denoted $\emptyset$, is the set that has no elements.

> **NOTE:**
>
> *Remark 4* (Other notation for the empty set). Other sources write ${\mathopen{}\left\{\right\}\mathclose{}}$ for $\emptyset$ ([Wikipedia contributors 2026g](#ref-wikipedia_empty_set)). Some sources call it the **null set**, but in measure theory a “null set” usually means a set of [measure zero](https://morrison-lab.github.io/mds/measures-measure-spaces.html#def-measure-zero), which need not be empty. For example, the interval $[0, 0] = {\mathopen{}\left\{0\right\}\mathclose{}}$ has length $0 - 0 = 0$, so it is a null set in that sense, but it is not empty, because $0 \in {\mathopen{}\left\{0\right\}\mathclose{}}$.

> **NOTE:**
>
> **Example 7 (Impossible die rolls)** No roll of a six-sided die is greater than 6, so ${\mathopen{}\left\{x \in {\mathopen{}\left\{1, 2, 3, 4, 5, 6\right\}\mathclose{}} : x > 6\right\}\mathclose{}} = \emptyset$.

> **NOTE:**
>
> **Example 8 (Every impossible die roll is even)** The set of die rolls greater than 6 is $\emptyset$ ([Example 7](#exm-empty-set)). So “every die roll greater than 6 is even” is vacuously true, and so is “every die roll greater than 6 is odd”: there is no such roll to fail either statement.

> **NOTE:**
>
> **Theorem 1 (There is only one empty set)** If $E_1$ and $E_2$ are sets with no elements, then $E_1 = E_2$.

> **NOTE:**
>
> *Proof*. Neither set has any elements, so every element of $E_1$ is an element of $E_2$ and vice versa, [vacuously](../chapters/predicates-quantifiers.llms.md#def-vacuous-truth). Sets with the same elements are equal ([Definition 1](#def-set)).

> **NOTE:**
>
> **Definition 9 (Set-builder notation with an expression)** For a [set](#def-set) $A$ and a rule $f(x)$ that gives an object for each element $x$ of $A$, the notation ${\mathopen{}\left\{f(x) : x \in A\right\}\mathclose{}}$ stands for the set of the objects $f(x)$ for $x \in A$ ([Wikipedia contributors 2026v](#ref-wikipedia_set_builder_notation)). That is, an object $y$ is an element of ${\mathopen{}\left\{f(x) : x \in A\right\}\mathclose{}}$ when $y = f(x)$ for some $x \in A$.

> **NOTE:**
>
> **Example 9 (Squaring die rolls)**  
>
> Squaring each possible roll of a six-sided die gives the [set](#def-set)
>
> $${\mathopen{}\left\{x^2 : x \in {\mathopen{}\left\{1, 2, 3, 4, 5, 6\right\}\mathclose{}}\right\}\mathclose{}} = {\mathopen{}\left\{1, 4, 9, 16, 25, 36\right\}\mathclose{}},$$
>
> written in [set-builder notation with an expression](#def-set-builder-expression). Two choices of $x$ can give the same $x^2$, and that object is then one element of the set: ${\mathopen{}\left\{x^2 : x \in {\mathopen{}\left\{-2, -1, 0, 1, 2\right\}\mathclose{}}\right\}\mathclose{}} = {\mathopen{}\left\{0, 1, 4\right\}\mathclose{}}$, since $(-2)^2 = 2^2$ and $(-1)^2 = 1^2$.

> **NOTE:**
>
> **Example 10 (Two ways to build a set)**  
>
> - The numbers of [Exercise 4](#exr-small-cubes) form the set ${\mathopen{}\left\{n \in \mathbb{N}: n^3 < 100\right\}\mathclose{}} = {\mathopen{}\left\{0, 1, 2, 3, 4\right\}\mathclose{}}$, written in [set-builder notation](#def-set-builder).
> - Their cubes form the set ${\mathopen{}\left\{n^3 : n \in {\mathopen{}\left\{0, 1, 2, 3, 4\right\}\mathclose{}}\right\}\mathclose{}} = {\mathopen{}\left\{0, 1, 8, 27, 64\right\}\mathclose{}}$, written in [set-builder notation with an expression](#def-set-builder-expression).
> - ${\mathopen{}\left\{2^k : k \in \mathbb{N}\right\}\mathclose{}} = {\mathopen{}\left\{1, 2, 4, 8, \ldots\right\}\mathclose{}}$, the powers of $2$.

# 3 Cardinality

> **NOTE:**
>
> **Exercise 5 (Letters in a word)** How many different letters does the word MISSISSIPPI use?

> **NOTE:**
>
> *Solution 5*. Four: M, I, S and P. The set of its letters is ${\mathopen{}\left\{\text{M}, \text{I}, \text{S}, \text{P}\right\}\mathclose{}}$, and listing a letter again, as the word does, does not add an element ([Example 2](#exm-roster-notation)).

> **NOTE:**
>
> **Definition 10 (Finite set)** A set $A$ is **finite** ([Wikipedia contributors 2026j](#ref-wikipedia_finite_set)) if it is empty, or if, for some natural number $n$, its elements can be listed as a finite sequence ([Definition: Finite sequence](../chapters/induction.llms.md#def-finite-sequence)) $a_1, \ldots, a_n$ in which each element of $A$ appears exactly once.

> **NOTE:**
>
> **Definition 11 (Cardinality)** For a finite set $A$ ([Definition 10](#def-finite-set)), the number $n$ in such a list is the **[cardinality](https://en.wiktionary.org/wiki/cardinality)** ([Wikipedia contributors 2026b](#ref-wikipedia_cardinality)) of $A$, its number of elements, written $\mathopen{}\left|A\right|\mathclose{}$; the empty set has cardinality $\mathopen{}\left|\emptyset\right|\mathclose{} = 0$.

> **NOTE:**
>
> *Remark 5* (Two meanings of $\mathopen{}\left|\cdot\right|\mathclose{}$). Applied to a set, the bars $\mathopen{}\left|A\right|\mathclose{}$ mean the cardinality of $A$. Applied to a number, $\mathopen{}\left|x\right|\mathclose{}$ means its [absolute value](https://morrison-lab.github.io/mds/algebra-basics.html#def-absolute-value), or its [modulus](https://morrison-lab.github.io/mds/algebra-complex.html#def-complex-modulus) when $x$ is complex. For example, $\mathopen{}\left|{\mathopen{}\left\{-3\right\}\mathclose{}}\right|\mathclose{} = 1$, but $\mathopen{}\left|-3\right|\mathclose{} = 3$.

> **NOTE:**
>
> **Definition 12 (Infinite set)** A set that is not finite ([Definition 10](#def-finite-set)) is **infinite** ([Wikipedia contributors 2026m](#ref-wikipedia_infinite_set)).

> **NOTE:**
>
> **Example 11 (Finite and infinite sets)**  
>
> - ${\mathopen{}\left\{2, 4, 6\right\}\mathclose{}}$ is finite, with $\mathopen{}\left|{\mathopen{}\left\{2, 4, 6\right\}\mathclose{}}\right|\mathclose{} = 3$.
> - ${\mathopen{}\left\{1, 1, 2\right\}\mathclose{}} = {\mathopen{}\left\{1, 2\right\}\mathclose{}}$, so $\mathopen{}\left|{\mathopen{}\left\{1, 1, 2\right\}\mathclose{}}\right|\mathclose{} = 2$: a repeated listing does not count twice.
> - $\emptyset$ is finite, with $\mathopen{}\left|\emptyset\right|\mathclose{} = 0$.
> - The natural numbers $\mathbb{N}= {\mathopen{}\left\{0, 1, 2, \ldots\right\}\mathclose{}}$ are infinite: for any $n$, a list $a_1, \ldots, a_n$ of natural numbers misses the natural number $a_1 + \cdots + a_n + 1$, which is larger than every number in the list.

> **NOTE:**
>
> *Remark 6* (Sets can be elements of sets). The elements of a set can themselves be sets. For example, $S = {\mathopen{}\left\{{\mathopen{}\left\{1, 2\right\}\mathclose{}}, 3, {\mathopen{}\left\{3\right\}\mathclose{}}\right\}\mathclose{}}$ has three elements: the set ${\mathopen{}\left\{1, 2\right\}\mathclose{}}$, the number $3$, and the set ${\mathopen{}\left\{3\right\}\mathclose{}}$. So ${\mathopen{}\left\{1, 2\right\}\mathclose{}} \in S$, but $1 \notin S$, because $1$ is an element of an element of $S$, not an element of $S$. And $3 \ne {\mathopen{}\left\{3\right\}\mathclose{}}$: one is a number, and the other is a set with one element. So $\mathopen{}\left|S\right|\mathclose{} = 3$ ([Definition 11](#def-cardinality)).

> **NOTE:**
>
> **Definition 13 (Countable set)** A set is **countable** ([Wikipedia contributors 2026e](#ref-wikipedia_countable_set)) if it is finite ([Definition 10](#def-finite-set)), or if its elements can be listed as a sequence ([Definition: Sequence](../chapters/induction.llms.md#def-sequence)) $a_1, a_2, a_3, \ldots$ in which every element appears.

> **NOTE:**
>
> **Definition 14 (Countably infinite set)** A set is **countably infinite** if it is [countable](#def-countable-set) and not finite.

> **NOTE:**
>
> **Example 12 (Countable and uncountable sets)**  
>
> - ${\mathopen{}\left\{1, 2, 3, 4, 5, 6\right\}\mathclose{}}$ is countable, because it is finite.
> - The [non-negative integers](#def-nonnegative-integers) ${\mathopen{}\left\{0, 1, 2, \ldots\right\}\mathclose{}}$ are countably infinite: the sequence $0, 1, 2, \ldots$ lists them.
> - The [integers](../chapters/direct-proof.llms.md#def-integers) are countably infinite too: the sequence $0, 1, -1, 2, -2, 3, -3, \ldots$ lists every one of them.

> **NOTE:**
>
> *Remark 7* (Numbers with only one decimal expansion). These notes use one more fact about the real numbers without proving it. A real number has two decimal expansions only if one of them ends in repeating $9$s and the other in repeating $0$s, as $0.999\ldots$ and $1.000\ldots$ do ([Remark 2](#rem-real-numbers-working-definition)). So a number whose decimal places are all $4$s and $5$s, such as $0.545454\ldots$, has only one decimal expansion.

> **NOTE:**
>
> **Theorem 2 (The real numbers are not countable)** The set of real numbers $\mathbb{R}$ ([Definition 5](#def-real-numbers)) is not countable ([Definition 13](#def-countable-set)) ([Wikipedia contributors 2026a](#ref-wikipedia_cantors_diagonal_argument)).

> **NOTE:**
>
> *Proof*. Suppose, for contradiction ([Definition: Proof by contradiction](../chapters/contrapositive-contradiction.llms.md#def-proof-by-contradiction)), that $\mathbb{R}$ is countable. $\mathbb{R}$ is not finite, because it contains the natural numbers, and a list of every real number would include a list of every natural number, which cannot be finite ([Example 11](#exm-finite-set)). So the elements of $\mathbb{R}$ can be listed as a sequence $r_1, r_2, r_3, \ldots$ in which every real number appears. Write each $r_n$ as a decimal expansion, choosing one if $r_n$ has two. Let $d$ be the number between $0$ and $1$ whose $n$th decimal place is
>
> - $5$, if the $n$th decimal place of $r_n$ is not $5$;
> - $4$, if the $n$th decimal place of $r_n$ is $5$.
>
> Then $d$ is a real number, so $d = r_m$ for some $m$. The decimal places of $d$ are all $4$s and $5$s, so $d$ has only one decimal expansion ([Remark 7](#rem-unique-expansion)), and the expansion chosen for $r_m$ must be that one. But the two expansions differ in the $m$th decimal place, by the choice of $d$. That is a contradiction, so $\mathbb{R}$ is not countable.

> **NOTE:**
>
> **Example 13 (The diagonal number for a list)** Suppose a list of real numbers starts
>
> $$\begin{aligned}
> r_1 &= 0.\mathbf{7}071\ldots \\
> r_2 &= 3.1\mathbf{4}15\ldots \\
> r_3 &= -2.71\mathbf{8}2\ldots \\
> r_4 &= 0.555\mathbf{5}\ldots
> \end{aligned}$$
>
> The bold digits are the $n$th decimal places of the $r_n$: $7$, $4$, $8$ and $5$. The proof of [Theorem 2](#thm-reals-uncountable) builds $d = 0.5554\ldots$, which differs from $r_1$ in the first decimal place, from $r_2$ in the second, from $r_3$ in the third, and from $r_4$ in the fourth. However the list continues, $d$ is not on it.

# 4 Subsets and power sets

> **NOTE:**
>
> **Exercise 6 (An element that is also a subset)** Let $B = {\mathopen{}\left\{1, {\mathopen{}\left\{1\right\}\mathclose{}}\right\}\mathclose{}}$. A set $A$ is a subset of $B$ when every element of $A$ is an element of $B$. Find a set that is both an element of $B$ and a subset of $B$.

> **NOTE:**
>
> *Solution 6*. The set ${\mathopen{}\left\{1\right\}\mathclose{}}$ works. It is listed in $B$, so it is an element of $B$. And $1$, the one element of ${\mathopen{}\left\{1\right\}\mathclose{}}$, is also listed in $B$, so every element of ${\mathopen{}\left\{1\right\}\mathclose{}}$ is an element of $B$.

> **NOTE:**
>
> **Definition 15 (Subset)** A set $A$ is a **[subset](https://en.wiktionary.org/wiki/subset)** ([Wikipedia contributors 2026w](#ref-wikipedia_subset)) of a set $B$, written $A \subseteq B$, if every element of $A$ is an element of $B$.

> **NOTE:**
>
> **Example 14 (Even die rolls)** The even die rolls form a subset of the possible rolls: ${\mathopen{}\left\{2, 4, 6\right\}\mathclose{}} \subseteq {\mathopen{}\left\{1, 2, 3, 4, 5, 6\right\}\mathclose{}}$, because each of $2$, $4$, and $6$ is a possible roll. The set ${\mathopen{}\left\{2, 4, 7\right\}\mathclose{}}$ is not a subset of ${\mathopen{}\left\{1, 2, 3, 4, 5, 6\right\}\mathclose{}}$, because $7$ is not a possible roll.

> **NOTE:**
>
> **Definition 16 (Strict subset, proper subset)** A [set](#def-set) $A$ is a **[strict subset](https://en.wikipedia.org/wiki/Strict_subset)** (also called a **[proper subset](https://en.wiktionary.org/wiki/proper_subset)**) of a set $B$, written $A \subsetneq B$, if $A$ is a [subset](#def-subset) of $B$ and $A \neq B$.

> **NOTE:**
>
> *Remark 8* (The symbol $\subset$). Sources disagree about the symbol $\subset$: some use it for “subset” ($\subseteq$), and others for “strict subset” ($\subsetneq$) ([Wikipedia contributors 2026w](#ref-wikipedia_subset)). For example, ${\mathopen{}\left\{1, 2\right\}\mathclose{}} \subset {\mathopen{}\left\{1, 2\right\}\mathclose{}}$ is true in the first reading, because ${\mathopen{}\left\{1, 2\right\}\mathclose{}} \subseteq {\mathopen{}\left\{1, 2\right\}\mathclose{}}$, and false in the second, because the two sets are equal. These notes avoid $\subset$ and write $\subseteq$ or $\subsetneq$.

> **NOTE:**
>
> **Example 15 (Strict subsets)**  
>
> - ${\mathopen{}\left\{2, 4, 6\right\}\mathclose{}} \subsetneq {\mathopen{}\left\{1, 2, 3, 4, 5, 6\right\}\mathclose{}}$, because ${\mathopen{}\left\{2, 4, 6\right\}\mathclose{}} \subseteq {\mathopen{}\left\{1, 2, 3, 4, 5, 6\right\}\mathclose{}}$ ([Example 14](#exm-subset)), and $1$ is in the second set but not the first.
> - $\mathbb{N}\subsetneq \mathbb{Z}$, because every natural number is an integer, and $-1$ is an integer that is not a natural number.
> - $\mathbb{Z} \subseteq \mathbb{Z}$, because every integer is an integer, but $\mathbb{Z}$ is not a strict subset of itself.

> **NOTE:**
>
> **Definition 17 (Superset)** A set $B$ is a **[superset](https://en.wiktionary.org/wiki/superset)** of a set $A$, written $B \supseteq A$, if every element of $A$ is an element of $B$.

> **NOTE:**
>
> *Remark 9* (Superset and subset). $B \supseteq A$ means the same thing as $A \subseteq B$ ([subset](#def-subset)). For example, ${\mathopen{}\left\{1, 2, 3\right\}\mathclose{}} \supseteq {\mathopen{}\left\{1, 3\right\}\mathclose{}}$, and ${\mathopen{}\left\{1, 3\right\}\mathclose{}} \subseteq {\mathopen{}\left\{1, 2, 3\right\}\mathclose{}}$. But ${\mathopen{}\left\{1, 3\right\}\mathclose{}}$ is not a superset of ${\mathopen{}\left\{1, 2\right\}\mathclose{}}$, because $2 \in {\mathopen{}\left\{1, 2\right\}\mathclose{}}$ and $2 \notin {\mathopen{}\left\{1, 3\right\}\mathclose{}}$.

> **NOTE:**
>
> **Definition 18 (Strict superset)** A set $B$ is a **[strict superset](https://en.wikipedia.org/wiki/Strict_superset)** of a set $A$, written $B \supsetneq A$, if $B$ is a [superset](#def-superset) of $A$ and $B \neq A$.

> **NOTE:**
>
> *Remark 10* (Strict superset and strict subset). $B \supsetneq A$ means the same thing as $A \subsetneq B$ ([strict subset](#def-strict-subset)). For example, ${\mathopen{}\left\{1, 2, 3\right\}\mathclose{}} \supsetneq {\mathopen{}\left\{1, 3\right\}\mathclose{}}$, because ${\mathopen{}\left\{1, 2, 3\right\}\mathclose{}}$ contains $2$ and ${\mathopen{}\left\{1, 3\right\}\mathclose{}}$ does not.

> **NOTE:**
>
> **Example 16 (Strict subsets and supersets of die rolls)** For the even rolls $A = {\mathopen{}\left\{2, 4, 6\right\}\mathclose{}}$ and the possible rolls $B = {\mathopen{}\left\{1, 2, 3, 4, 5, 6\right\}\mathclose{}}$:
>
> - $A \subsetneq B$, because $A \subseteq B$ ([Example 14](#exm-subset)) and $1 \in B$ but $1 \notin A$, so $A \neq B$;
> - $B \supseteq A$ and $B \supsetneq A$, for the same reasons;
> - $B \subseteq B$, but $B$ is not a strict subset of itself, because $B = B$; likewise $B \supseteq B$, but $B$ is not a strict superset of itself, because $B = B$.

> **NOTE:**
>
> **Definition 19 (Lower bound and upper bound)** For a [subset](#def-subset) $S \subseteq \mathbb{R}$ of the [real numbers](#def-real-numbers), a [real number](#def-real-numbers) $a$ is a **lower bound** of $S$ if $a \le x$ for every $x \in S$, and a real number $b$ is an **upper bound** of $S$ if $x \le b$ for every $x \in S$; each is a **bound** of $S$.

> **NOTE:**
>
> **Definition 20 (Interval)** An **[interval](https://en.wiktionary.org/wiki/interval)** ([Wikipedia contributors 2026o](#ref-wikipedia_interval_mathematics)) is a [subset](#def-subset) of the [real numbers](#def-real-numbers) that consists of all real numbers between two bounds $a \le b$ ([Definition 19](#def-bound)), possibly including one or both bounds, or of all real numbers on one side of a single bound, or all of $\mathbb{R}$. The bounds $a$ and $b$ that define the interval are its **endpoints**.

> **NOTE:**
>
> **Definition 21 (Closed interval)** For [real numbers](#def-real-numbers) $a \le b$, the **[closed interval](https://en.wiktionary.org/wiki/closed_interval)** is the interval ([Definition 20](#def-interval)) $[a, b] \stackrel{\text{def}}{=}{\mathopen{}\left\{x \in \mathbb{R}: a \le x \le b\right\}\mathclose{}}$ that includes both bounds ([Definition 19](#def-bound)).

> **NOTE:**
>
> **Definition 22 (Open interval)** For [real numbers](#def-real-numbers) $a \le b$, the **[open interval](https://en.wiktionary.org/wiki/open_interval)** is the interval ([Definition 20](#def-interval)) $(a, b) \stackrel{\text{def}}{=}{\mathopen{}\left\{x \in \mathbb{R}: a < x < b\right\}\mathclose{}}$ that includes neither bound ([Definition 19](#def-bound)).

> **NOTE:**
>
> **Definition 23 (Half-open intervals)** For [real numbers](#def-real-numbers) $a \le b$, the **[half-open intervals](https://en.wiktionary.org/wiki/half-open_intervals)** are the intervals ([Definition 20](#def-interval)) $[a, b) \stackrel{\text{def}}{=}{\mathopen{}\left\{x \in \mathbb{R}: a \le x < b\right\}\mathclose{}}$ and $(a, b] \stackrel{\text{def}}{=}{\mathopen{}\left\{x \in \mathbb{R}: a < x \le b\right\}\mathclose{}}$ that include one bound ([Definition 19](#def-bound)) and not the other.

> **NOTE:**
>
> **Definition 24 (Unbounded intervals)** For [real numbers](#def-real-numbers) $a$ and $b$, the **[unbounded](https://en.wiktionary.org/wiki/unbounded) [intervals](https://en.wiktionary.org/wiki/intervals)** are the intervals ([Definition 20](#def-interval)) with at most one bound ([Definition 19](#def-bound)):
>
> - $[a, \infty) \stackrel{\text{def}}{=}{\mathopen{}\left\{x \in \mathbb{R}: x \ge a\right\}\mathclose{}}$ and $(a, \infty) \stackrel{\text{def}}{=}{\mathopen{}\left\{x \in \mathbb{R}: x > a\right\}\mathclose{}}$;
> - $(-\infty, b] \stackrel{\text{def}}{=}{\mathopen{}\left\{x \in \mathbb{R}: x \le b\right\}\mathclose{}}$ and $(-\infty, b) \stackrel{\text{def}}{=}{\mathopen{}\left\{x \in \mathbb{R}: x < b\right\}\mathclose{}}$;
> - $(-\infty, \infty) \stackrel{\text{def}}{=}\mathbb{R}$.

> **NOTE:**
>
> *Remark 11* (Brackets and parentheses in interval notation). In the notation for an [interval](#def-interval), a bracket marks an [endpoint](#def-interval) that belongs to the interval, while a parenthesis marks an endpoint that is excluded. The symbols $\infty$, $-\infty$ denote no [real number](#def-real-numbers), so they always get a parenthesis.

> **NOTE:**
>
> **Example 17 (Which numbers are in an interval)**  
>
> - $1 \in [1, 2]$, but $1 \notin (1, 2)$.
> - $2 \in (1, 2]$, but $2 \notin [1, 2)$.
> - $1.5$ is in all four of $[1, 2]$, $(1, 2)$, $[1, 2)$, and $(1, 2]$.
> - $[0, \infty)$ is the set of non-negative real numbers: $0 \in [0, \infty)$ and $1000 \in [0, \infty)$, but $-0.1 \notin [0, \infty)$.

> **NOTE:**
>
> **Definition 25 (Extended non-negative real numbers)** The **[extended](https://en.wiktionary.org/wiki/extended) [non-negative real numbers](https://en.wikipedia.org/wiki/Non-negative_real_numbers)**, written $[0, \infty]$, are the non-negative real numbers together with an extra element $\infty$ that is greater than every real number:
>
> $$[0, \infty] \stackrel{\text{def}}{=}[0, \infty) \cup {\mathopen{}\left\{\infty\right\}\mathclose{}}$$
>
> Addition extends to $[0, \infty]$ by setting
>
> $$\begin{aligned}
> x + \infty &= \infty + x \\
> &= \infty
> \end{aligned}$$
>
> for every $x \in [0, \infty]$.

> **NOTE:**
>
> *Remark 12* (Arithmetic with $\infty$). $\infty$ is not a real number, so some real-number arithmetic does not extend to it: $\infty - \infty$ is left undefined, and $\infty + 1 = \infty + 2$ does not imply $1 = 2$. Measure theory uses $[0, \infty]$ because the size of a set, such as the length of the whole real line, can be infinite ([Wikipedia contributors 2026h](#ref-wikipedia_extended_real_number_line)).

> **NOTE:**
>
> **Example 18 (Adding with** $\infty$) In $[0, \infty]$, $2 + 3 = 5$ as usual, while $2 + \infty = \infty$ and $\infty + \infty = \infty$.

> **NOTE:**
>
> **Theorem 3 (The unit interval is not countable)** The interval $[0, 1]$ is not [countable](#def-countable-set).

> **NOTE:**
>
> *Proof*. The proof of [Theorem 2](#thm-reals-uncountable) works with $[0, 1]$ in place of $\mathbb{R}$. The interval $[0, 1]$ is not finite, since it contains the number $\frac{1}{n}$ for every positive integer $n$. The number $d$ that the proof builds has decimal places that are all $4$s and $5$s, so it has only one decimal expansion ([Remark 7](#rem-unique-expansion)), and $d \in [0.4, 0.6] \subseteq [0, 1]$. So no sequence of the numbers in $[0, 1]$ lists all of them.

> **NOTE:**
>
> *Remark 13* (Cantor’s diagonal argument). The proofs of [Theorem 2](#thm-reals-uncountable) and [Theorem 3](#thm-interval-uncountable) are Cantor’s diagonal argument ([Wikipedia contributors 2026a](#ref-wikipedia_cantors_diagonal_argument)). Given a list of numbers, each proof builds a number $d$ that differs from the $n$th number of the list in its $n$th decimal place, as the bold digits in [Example 13](#exm-reals-uncountable) show.

> **NOTE:**
>
> **Theorem 4 (The empty set is a subset of every set)** For every set $A$, $\emptyset \subseteq A$.

> **NOTE:**
>
> *Proof*. By [Definition 15](#def-subset), $\emptyset \subseteq A$ fails only if some element of $\emptyset$ is not in $A$. The [empty set](#def-empty-set) has no elements, so no such element exists.

> **NOTE:**
>
> **Theorem 5 (Every set is a subset of itself)** For every set $A$, $A \subseteq A$.

> **NOTE:**
>
> *Proof*. Every element of $A$ is an element of $A$, which is [Definition 15](#def-subset) with $B = A$.

> **NOTE:**
>
> **Definition 26 (Power set)** The **[power set](https://en.wiktionary.org/wiki/power_set)** ([Wikipedia contributors 2026s](#ref-wikipedia_power_set)) of a [set](#def-set) $A$, written ${\mathcal{P}\mathopen{}\left(A\right)\mathclose{}}$, is the set of all [subsets](#def-subset) of $A$:
>
> $${\mathcal{P}\mathopen{}\left(A\right)\mathclose{}} \stackrel{\text{def}}{=}{\mathopen{}\left\{S : S \subseteq A\right\}\mathclose{}}$$

> **NOTE:**
>
> **Example 19 (The power set of a two-element set)**  
>
> The [power set](#def-power-set) of ${\mathopen{}\left\{0, 1\right\}\mathclose{}}$ has four elements:
>
> $${\mathcal{P}\mathopen{}\left({\mathopen{}\left\{0, 1\right\}\mathclose{}}\right)\mathclose{}} = {\mathopen{}\left\{\emptyset, {\mathopen{}\left\{0\right\}\mathclose{}}, {\mathopen{}\left\{1\right\}\mathclose{}}, {\mathopen{}\left\{0, 1\right\}\mathclose{}}\right\}\mathclose{}}$$
>
> It contains the [empty set](#def-empty-set), since the empty set is a [subset](#def-subset) of every [set](#def-set) by [Theorem 4](#thm-empty-subset), and it contains ${\mathopen{}\left\{0, 1\right\}\mathclose{}}$ itself, by [Theorem 5](#thm-subset-reflexive). Its elements are [sets](#def-set): ${\mathopen{}\left\{0\right\}\mathclose{}} \in {\mathcal{P}\mathopen{}\left({\mathopen{}\left\{0, 1\right\}\mathclose{}}\right)\mathclose{}}$, but $0 \notin {\mathcal{P}\mathopen{}\left({\mathopen{}\left\{0, 1\right\}\mathclose{}}\right)\mathclose{}}$.

> **NOTE:**
>
> **Definition 27 (Collection of sets, family of sets)** A **[collection of sets](https://en.wikipedia.org/wiki/Collection_of_sets)** (also called a **[family of sets](https://en.wikipedia.org/wiki/Family_of_sets)**) ([Wikipedia contributors 2026i](#ref-wikipedia_family_of_sets)) is a set whose elements are themselves sets.

> **NOTE:**
>
> **Example 20 (The collection of all subsets of a two-element set)**  
>
> The subsets of ${\mathopen{}\left\{1, 2\right\}\mathclose{}}$ are $\emptyset$, ${\mathopen{}\left\{1\right\}\mathclose{}}$, ${\mathopen{}\left\{2\right\}\mathclose{}}$, and ${\mathopen{}\left\{1, 2\right\}\mathclose{}}$ ([Theorem 4](#thm-empty-subset) and [Theorem 5](#thm-subset-reflexive) give the first and the last), so the collection of all subsets of ${\mathopen{}\left\{1, 2\right\}\mathclose{}}$, its [power set](#def-power-set), is
>
> $${\mathcal{P}\mathopen{}\left({\mathopen{}\left\{1, 2\right\}\mathclose{}}\right)\mathclose{}} = {\mathopen{}\left\{\emptyset, {\mathopen{}\left\{1\right\}\mathclose{}}, {\mathopen{}\left\{2\right\}\mathclose{}}, {\mathopen{}\left\{1, 2\right\}\mathclose{}}\right\}\mathclose{}} \tag{2}$$
>
> It has four elements, each of them a set.

> **NOTE:**
>
> **Exercise 7 (Is the collection containing the empty set equal to the empty set?)** The [collection](#def-collection) ${\mathopen{}\left\{\emptyset\right\}\mathclose{}}$, written in [roster notation](#def-roster-notation), lists one element, the [empty set](#def-empty-set) $\emptyset$. Collections whose elements include $\emptyset$ come up often, since every [power set](#def-power-set) contains $\emptyset$.
>
> Is ${\mathopen{}\left\{\emptyset\right\}\mathclose{}}$ equal to $\emptyset$?
>
> > **TIP:**
> >
> > Compare the elements of the two sets, using the rule for when two [sets](#def-set) are equal.

> **NOTE:**
>
> *Solution 7*. No: ${\mathopen{}\left\{\emptyset\right\}\mathclose{}}$ is not equal to $\emptyset$. The [collection](#def-collection) ${\mathopen{}\left\{\emptyset\right\}\mathclose{}}$ has one element, the [empty set](#def-empty-set). The empty set has no elements. The two [sets](#def-set) do not have the same elements, so they are not equal.

> **NOTE:**
>
> **Proposition 1 (The collection containing the empty set is not the empty set)** The [collection](#def-collection) whose only element is the [empty set](#def-empty-set) is not the empty set:
>
> $${\mathopen{}\left\{\emptyset\right\}\mathclose{}} \neq \emptyset \tag{3}$$

> **NOTE:**
>
> *Proof*. The set ${\mathopen{}\left\{\emptyset\right\}\mathclose{}}$ lists $\emptyset$ in [roster notation](#def-roster-notation), so $\emptyset \in {\mathopen{}\left\{\emptyset\right\}\mathclose{}}$. The empty set has no elements ([Definition 8](#def-empty-set)), so $\emptyset \notin \emptyset$. So ${\mathopen{}\left\{\emptyset\right\}\mathclose{}}$ has an element that $\emptyset$ does not have. Two sets are equal only when they have the same elements ([Definition 1](#def-set)), so ${\mathopen{}\left\{\emptyset\right\}\mathclose{}} \neq \emptyset$.

> **NOTE:**
>
> **Example 21 (The power set of the empty set)**  
>
> The [empty set](#def-empty-set) is a [subset](#def-subset) of itself, by [Theorem 4](#thm-empty-subset). It has no other subset, because every other [set](#def-set) has an element, and that element is not in $\emptyset$. So the [power set](#def-power-set) of $\emptyset$ is
>
> $${\mathcal{P}\mathopen{}\left(\emptyset\right)\mathclose{}} = {\mathopen{}\left\{\emptyset\right\}\mathclose{}} \tag{4}$$
>
> By [Proposition 1](#prp-empty-set-singleton), ${\mathcal{P}\mathopen{}\left(\emptyset\right)\mathclose{}} \neq \emptyset$: the empty set has no elements, but its power set has one.

> **NOTE:**
>
> **Definition 28 (Label)** A **[label](https://en.wiktionary.org/wiki/label)** is a name or symbol attached to an object, so that we can refer to the object and tell it apart from other objects.

> **NOTE:**
>
> **Example 22 (Labels)** The numbers $1, 2, 3$ can label three students in a class list. Then “student 2” refers to one particular student. The letters $A$ and $B$ can label two sets.

> **NOTE:**
>
> **Definition 29 (Index set)** An **[index set](https://en.wikipedia.org/wiki/Index_set)** ([Wikipedia contributors 2026k](#ref-wikipedia_index_set)) is a set whose elements are used as [labels](#def-label) for objects. Each element of the index set is called an index.

> **NOTE:**
>
> **Example 23 (Index sets)** The set $\{1, \ldots, n\}$ labels the entries of a vector with $n$ entries. The set of nonnegative real numbers can label moments in time.

> **NOTE:**
>
> **Definition 30 (Indexed family)** An **[indexed family](https://en.wikipedia.org/wiki/Indexed_family)** ([Wikipedia contributors 2026l](#ref-wikipedia_indexed_family)) is a collection of objects, one for each element of a given [index set](#def-index-set). The object for the index $i$ is written $a_i$.

> **NOTE:**
>
> **Example 24 (Indexed families)** The entries $x_1, \ldots, x_n$ of a vector are an indexed family of numbers, with index set $\{1, \ldots, n\}$. The functions $f_\theta$, one for each parameter value $\theta$ in a parameter set, are an indexed family of functions.

# 5 Ordered pairs and Cartesian products

> **NOTE:**
>
> **Exercise 8 (Sandwich orders)** A sandwich shop makes sandwiches on rye or wheat bread, with a filling of ham, cheese or tomato. List every choice of one bread and one filling, writing each choice as (bread, filling).

> **NOTE:**
>
> *Solution 8*. (rye, ham), (rye, cheese), (rye, tomato), (wheat, ham), (wheat, cheese) and (wheat, tomato).

> **NOTE:**
>
> **Definition 31 (Ordered pair)** An **[ordered pair](https://en.wiktionary.org/wiki/ordered_pair)** ([Wikipedia contributors 2026r](#ref-wikipedia_ordered_pair)) $(a, b)$ is a pair of objects listed in order, with $a$ first and $b$ second; two ordered pairs are equal, $(a, b) = (c, d)$, when $a = c$ and $b = d$.

> **NOTE:**
>
> **Definition 32 (Tuple)** For a [natural number](#def-natural-numbers) $n$, an $n$-tuple ([Wikipedia contributors 2026x](#ref-wikipedia_tuple)) $(a_1, a_2, \ldots, a_n)$ is a list of $n$ objects in order. Two $n$-tuples are equal when their entries are equal in each position.

> **NOTE:**
>
> **Example 25 (Tuples are not sets)**  
>
> - $(1, 2) \ne (2, 1)$, because their first entries differ, but ${\mathopen{}\left\{1, 2\right\}\mathclose{}} = {\mathopen{}\left\{2, 1\right\}\mathclose{}}$, because order does not matter in a set ([Definition 1](#def-set)).
> - $(4, 4, 1)$ is a $3$-tuple whose first two entries are equal, but ${\mathopen{}\left\{4, 4, 1\right\}\mathclose{}} = {\mathopen{}\left\{1, 4\right\}\mathclose{}}$ has two elements.

> **NOTE:**
>
> **Example 26 (Dates as tuples)**  
>
> A calendar date can be written as a $3$-[tuple](#def-tuple) (year, month, day), such as $(2027, 1, 4)$ for 4 January 2027. The $3$-tuples $(2027, 1, 4)$ and $(2027, 4, 1)$ are not the same, because their second entries differ, and they name different days. An [ordered pair](#def-ordered-pair) is a $2$-tuple.

> **NOTE:**
>
> **Definition 33 (Cartesian product)** The **[Cartesian product](https://en.wiktionary.org/wiki/cartesian_product)** ([Wikipedia contributors 2026c](#ref-wikipedia_cartesian_product)) of sets $A$ and $B$, written $A \times B$, is the set of ordered pairs whose first entry is in $A$ and whose second entry is in $B$:
>
> $$A \times B \stackrel{\text{def}}{=}{\mathopen{}\left\{(a, b) : a \in A \text{ and } b \in B\right\}\mathclose{}}$$

> **NOTE:**
>
> **Definition 34 (Cartesian product of several sets)** For a [natural number](#def-natural-numbers) $n$ and [sets](#def-set) $A_1, A_2, \ldots, A_n$, the **Cartesian product** ([Wikipedia contributors 2026c](#ref-wikipedia_cartesian_product)) $A_1 \times A_2 \times \cdots \times A_n$ is the [set](#def-set) of $n$-[tuples](#def-tuple) whose $i$th entry is in $A_i$ for each $i$:
>
> $$A_1 \times \cdots \times A_n \stackrel{\text{def}}{=}{\mathopen{}\left\{(a_1, \ldots, a_n) : a_i \in A_i \text{ for each } i\right\}\mathclose{}}$$

> **NOTE:**
>
> **Example 27 (Cartesian products)**  
>
> - The choices in [Exercise 8](#exr-menu) are the Cartesian product ${\mathopen{}\left\{\text{rye}, \text{wheat}\right\}\mathclose{}} \times {\mathopen{}\left\{\text{ham}, \text{cheese}, \text{tomato}\right\}\mathclose{}}$ ([Definition 33](#def-cartesian-product)).
> - ${\mathopen{}\left\{\text{ham}, \text{cheese}, \text{tomato}\right\}\mathclose{}} \times {\mathopen{}\left\{\text{rye}, \text{wheat}\right\}\mathclose{}}$ is a different set: it holds $(\text{ham}, \text{rye})$, which is not $(\text{rye}, \text{ham})$ ([Example 25](#exm-tuple-not-set)).
> - $\mathbb{R}\times \mathbb{R}$ is the set of points $(x, y)$ in the plane.
> - Adding a choice of drink gives $3$-tuples ([Definition 34](#def-cartesian-product-many)), such as $(\text{rye}, \text{ham}, \text{tea}) \in {\mathopen{}\left\{\text{rye}, \text{wheat}\right\}\mathclose{}} \times {\mathopen{}\left\{\text{ham}, \text{cheese}, \text{tomato}\right\}\mathclose{}} \times {\mathopen{}\left\{\text{tea}, \text{juice}\right\}\mathclose{}}$.

> **NOTE:**
>
> **Example 28 (Cartesian products)**  
>
> - ${\mathopen{}\left\{1, 2\right\}\mathclose{}} \times {\mathopen{}\left\{5, 6\right\}\mathclose{}} = {\mathopen{}\left\{(1, 5), (1, 6), (2, 5), (2, 6)\right\}\mathclose{}}$. The pair $(5, 1)$ is not in it, because its first entry, $5$, is not in ${\mathopen{}\left\{1, 2\right\}\mathclose{}}$; so $(1, 5) \ne (5, 1)$.
> - The results of rolling a die twice form ${\mathopen{}\left\{1, \ldots, 6\right\}\mathclose{}} \times {\mathopen{}\left\{1, \ldots, 6\right\}\mathclose{}}$, which has $6 \cdot 6 = 36$ elements, such as $(3, 5)$: a 3 on the first roll and a 5 on the second.
> - $[0, 2] \times [0, 3]$ is the set of points $(x, y)$ in the plane with $0 \le x \le 2$ and $0 \le y \le 3$: a rectangle of width $2$ and height $3$.

> **NOTE:**
>
> **Example 29 (Three coin flips)**  
>
> Let $C = {\mathopen{}\left\{H, T\right\}\mathclose{}}$ be the faces of a coin. The ways three flips can come out form the [Cartesian product](#def-cartesian-product-many) $C \times C \times C$, whose elements are the eight $3$-[tuples](#def-tuple)
>
> $$(H, H, H), (H, H, T), (H, T, H), (H, T, T), (T, H, H), (T, H, T), (T, T, H), (T, T, T).$$
>
> For example, $(H, T, T)$ is heads on the first flip and tails on the second and third.

# 6 Set operations

> **NOTE:**
>
> **Exercise 9 (Two sets from their overlap)** Find sets $A$ and $B$ whose common elements are exactly $2$ and $3$, and whose elements together are exactly $1$, $2$, $3$ and $4$.

> **NOTE:**
>
> *Solution 9*. $A = {\mathopen{}\left\{1, 2, 3\right\}\mathclose{}}$ and $B = {\mathopen{}\left\{2, 3, 4\right\}\mathclose{}}$ work: the elements in both are $2$ and $3$, and the elements in one or the other are $1$, $2$, $3$ and $4$. So do $A = {\mathopen{}\left\{1, 2, 3, 4\right\}\mathclose{}}$ and $B = {\mathopen{}\left\{2, 3\right\}\mathclose{}}$.

> **NOTE:**
>
> **Definition 35 (Union)** The **[union](https://en.wiktionary.org/wiki/union)** ([Wikipedia contributors 2026y](#ref-wikipedia_union_set_theory)) of sets $A$ and $B$, written $A \cup B$, is the set of elements that are in $A$, in $B$, or in both:
>
> $$A \cup B \stackrel{\text{def}}{=}{\mathopen{}\left\{x : x \in A \text{ or } x \in B\right\}\mathclose{}}$$

> **NOTE:**
>
> **Definition 36 (Union of a family of sets)** Let $I$ be a set of indices, such as $\mathopen{}\left\{1, \ldots, n\right\}\mathclose{}$ or $\mathopen{}\left\{1, 2, 3, \ldots\right\}\mathclose{}$, and let $A_i$ be a set for each $i \in I$. The **union** of the sets $A_i$, written $\bigcup_{i \in I} A_i$, is the set of elements that are in at least one $A_i$. For $I = \mathopen{}\left\{1, \ldots, n\right\}\mathclose{}$, it is also written $\bigcup_{i=1}^{n} A_i$ or $A_1 \cup \cdots \cup A_n$, and for $I = \mathopen{}\left\{1, 2, 3, \ldots\right\}\mathclose{}$, it is written $\bigcup_{i=1}^{\infty} A_i$.

> **NOTE:**
>
> **Definition 37 (Intersection)** The **[intersection](https://en.wiktionary.org/wiki/intersection)** ([Wikipedia contributors 2026n](#ref-wikipedia_intersection_set_theory)) of sets $A$ and $B$, written $A \cap B$, is the set of elements that are in both $A$ and $B$:
>
> $$A \cap B \stackrel{\text{def}}{=}{\mathopen{}\left\{x : x \in A \text{ and } x \in B\right\}\mathclose{}}$$

> **NOTE:**
>
> **Definition 38 (Intersection of a family of sets)** Let $I$ be a nonempty set of indices, such as $\mathopen{}\left\{1, \ldots, n\right\}\mathclose{}$ or $\mathopen{}\left\{1, 2, 3, \ldots\right\}\mathclose{}$, and let $A_i$ be a set for each $i \in I$. The **intersection** of the sets $A_i$, written $\bigcap_{i \in I} A_i$, is the set of elements that are in every $A_i$. For $I = \mathopen{}\left\{1, \ldots, n\right\}\mathclose{}$, it is also written $\bigcap_{i=1}^{n} A_i$ or $A_1 \cap \cdots \cap A_n$, and for $I = \mathopen{}\left\{1, 2, 3, \ldots\right\}\mathclose{}$, it is written $\bigcap_{i=1}^{\infty} A_i$.

> **NOTE:**
>
> **Definition 39 (Set difference)** The **[set difference](https://en.wiktionary.org/wiki/set_difference)** ([Wikipedia contributors 2026d](#ref-wikipedia_complement_set_theory)) of sets $A$ and $B$, written $A \setminus B$, is the set of elements of $A$ that are not in $B$:
>
> $$A \setminus B \stackrel{\text{def}}{=}{\mathopen{}\left\{x \in A : x \notin B\right\}\mathclose{}}$$

> **NOTE:**
>
> *Remark 14* (Other notation for the set difference). Some sources write $A - B$ for $A \setminus B$ ([Wikipedia contributors 2026d](#ref-wikipedia_complement_set_theory)).

> **NOTE:**
>
> **Example 30 (Combining sets of die rolls)** Let $A = {\mathopen{}\left\{2, 4, 6\right\}\mathclose{}}$ (the even rolls) and $B = {\mathopen{}\left\{1, 2, 3\right\}\mathclose{}}$ (the rolls of at most 3). Then:
>
> - $A \cup B = {\mathopen{}\left\{1, 2, 3, 4, 6\right\}\mathclose{}}$, the rolls that are even or at most 3;
> - $A \cap B = {\mathopen{}\left\{2\right\}\mathclose{}}$, the only roll that is both;
> - $A \setminus B = {\mathopen{}\left\{4, 6\right\}\mathclose{}}$, the even rolls greater than 3;
> - ${\mathopen{}\left\{2, 4, 6\right\}\mathclose{}} \cap {\mathopen{}\left\{1, 3, 5\right\}\mathclose{}} = \emptyset$: no roll is both even and odd.

> **NOTE:**
>
> **Example 31 (Unions and intersections of many sets)**  
>
> - $$\begin{aligned}
>   \bigcup_{i=1}^{3} {\mathopen{}\left\{i, i + 1\right\}\mathclose{}} &= {\mathopen{}\left\{1, 2\right\}\mathclose{}} \cup {\mathopen{}\left\{2, 3\right\}\mathclose{}} \cup {\mathopen{}\left\{3, 4\right\}\mathclose{}} \\
>   &= {\mathopen{}\left\{1, 2, 3, 4\right\}\mathclose{}}.
>   \end{aligned}$$
>
> - $\bigcup_{i=0}^{\infty} {\mathopen{}\left\{i\right\}\mathclose{}} = \mathbb{N}$: each natural number $n$ is in the set ${\mathopen{}\left\{n\right\}\mathclose{}}$, and each set ${\mathopen{}\left\{i\right\}\mathclose{}}$ contains only the natural number $i$.
>
> - $\bigcap_{i=1}^{\infty} [0, 1/i] = {\mathopen{}\left\{0\right\}\mathclose{}}$: $0$ is in every interval $[0, 1/i]$; a number $x > 0$ is not in $[0, 1/i]$ once $i > 1/x$; and a number $x < 0$ is in none of them.

> **NOTE:**
>
> **Definition 40 (Complement)** Let $A$ be a [subset](#def-subset) of a set $S$. The **[complement](https://en.wiktionary.org/wiki/complement)** ([Wikipedia contributors 2026d](#ref-wikipedia_complement_set_theory)) of $A$ in $S$ is the set difference ([Definition 39](#def-set-difference)) $S \setminus A$: the elements of $S$ that are not in $A$. When the set $S$ is clear from context, the complement of $A$ is written $A^c$:
>
> $$A^c \stackrel{\text{def}}{=}S \setminus A = {\mathopen{}\left\{x \in S : x \notin A\right\}\mathclose{}}$$

> **NOTE:**
>
> *Remark 15* (The universal set, and other notation for the complement). The set $S$ in [Definition 40](#def-complement) is sometimes called the *universal set*. Which universal set to use depends on the context: for a set of even integers it might be $\mathbb{Z}$, and for a set of letters it might be the 26 letters of the alphabet. Some sources write $\overline{A}$ for $A^c$ ([Wikipedia contributors 2026d](#ref-wikipedia_complement_set_theory)).

> **NOTE:**
>
> **Example 32 (Complements of sets of die rolls)** Let $S = {\mathopen{}\left\{1, 2, 3, 4, 5, 6\right\}\mathclose{}}$ be the possible rolls of a die.
>
> - The complement of the even rolls $A = {\mathopen{}\left\{2, 4, 6\right\}\mathclose{}}$ is $A^c = {\mathopen{}\left\{1, 3, 5\right\}\mathclose{}}$, the odd rolls.
> - The complement of $S$ itself is $S^c = \emptyset$, and the complement of $\emptyset$ is $\emptyset^c = S$.
>
> The complement depends on $S$: in $S = {\mathopen{}\left\{1, 2, 3, 4, 5, 6\right\}\mathclose{}}$, the complement of ${\mathopen{}\left\{2, 4, 6\right\}\mathclose{}}$ is ${\mathopen{}\left\{1, 3, 5\right\}\mathclose{}}$, but in $S = {\mathopen{}\left\{2, 4, 6, 8\right\}\mathclose{}}$, it is ${\mathopen{}\left\{8\right\}\mathclose{}}$.

> **NOTE:**
>
> **Definition 41 (Venn diagram)**  
>
> A **[Venn diagram](https://en.wiktionary.org/wiki/Venn_diagram)** draws sets as overlapping circles inside a rectangle ([Wikipedia contributors 2026z](#ref-wikipedia_venn_diagram)), which stands for the set $S$ that the sets are subsets of, as in [Definition 40](#def-complement). Each region of the picture stands for the elements that are in some of the sets and not in the others.

> **NOTE:**
>
> **Example 33 (Letters of two words)** Let $L$ be the set of letters in the word LOGIC, and $M$ the set of letters in the word MAGIC, inside the set $S$ of the 26 letters of the alphabet. [Figure 1](#fig-venn-letters) draws them.
>
> [![A Venn diagram: inside a rectangle labelled S, circle L holds L and O, circle M holds M and A, and their shaded overlap holds G, I and C.](../images/venn-letters.png)](../images/venn-letters.png "Figure 1: The letters of LOGIC (L) and of MAGIC (M), with L \cap M shaded.")
>
> Figure 1: The letters of LOGIC ($L$) and of MAGIC ($M$), with $L \cap M$ shaded.
>
> - The shaded region, inside both circles, is $L \cap M = {\mathopen{}\left\{\text{G}, \text{I}, \text{C}\right\}\mathclose{}}$.
> - The part of circle $L$ outside circle $M$ is $L \setminus M = {\mathopen{}\left\{\text{L}, \text{O}\right\}\mathclose{}}$.
> - Everything inside either circle is $L \cup M = {\mathopen{}\left\{\text{L}, \text{O}, \text{G}, \text{I}, \text{C}, \text{M}, \text{A}\right\}\mathclose{}}$.
> - Everything in the rectangle outside circle $L$ is $L^c$, the 21 letters not in LOGIC.

> **NOTE:**
>
> **Definition 42 (Disjoint sets)** Two [sets](#def-set) $A$ and $B$ are **disjoint** if their [intersection](#def-intersection) is the [empty set](#def-empty-set):
>
> $$A \cap B = \emptyset$$

> **NOTE:**
>
> **Example 34 (Two disjoint sets of die rolls)** For the die rolls $D = {\mathopen{}\left\{1, 2, 3, 4, 5, 6\right\}\mathclose{}}$ ([sets of die rolls](#exm-set)), the sets ${\mathopen{}\left\{1, 2\right\}\mathclose{}}$ and ${\mathopen{}\left\{5, 6\right\}\mathclose{}}$ are disjoint: no roll is in both. The sets ${\mathopen{}\left\{2, 4, 6\right\}\mathclose{}}$ and ${\mathopen{}\left\{1, 2\right\}\mathclose{}}$ are not, because $2$ is in both.

> **NOTE:**
>
> **Definition 43 (Pairwise disjoint sets, mutually disjoint sets)** Some [sets](#def-set) $A_1, A_2, \ldots$ (a list that may end or go on without end) are **pairwise disjoint** ([Wikipedia contributors 2026f](#ref-wikipedia_disjoint_sets)) (also called **mutually disjoint**) when every two of them are [disjoint](#def-disjoint-sets):
>
> $$A_i \cap A_j = \emptyset \quad \text{for all } i \neq j$$

> **NOTE:**
>
> **Example 35 (Low, middle and high die rolls)** For the die rolls $D = {\mathopen{}\left\{1, 2, 3, 4, 5, 6\right\}\mathclose{}}$ ([sets of die rolls](#exm-set)), the sets ${\mathopen{}\left\{1, 2\right\}\mathclose{}}$, ${\mathopen{}\left\{3, 4\right\}\mathclose{}}$ and ${\mathopen{}\left\{5, 6\right\}\mathclose{}}$ are [pairwise disjoint](#def-pairwise-disjoint): no roll is in more than one of them. The sets ${\mathopen{}\left\{1, 2\right\}\mathclose{}}$, ${\mathopen{}\left\{3, 4\right\}\mathclose{}}$ and ${\mathopen{}\left\{2, 5\right\}\mathclose{}}$ are not, because $2$ is in both the first and the third.

# 7 Counting subsets

> **NOTE:**
>
> **Exercise 10 (Frozen yogurt toppings)** A frozen yogurt shop has five toppings: sprinkles, fudge, granola, berries and nuts. A customer picks two toppings and may pick the same topping twice. The order does not matter: sprinkles then fudge is the same choice as fudge then sprinkles. Counting such choices is a first step toward counting the subsets of a set.
>
> > **TIP:**
> >
> > Write each choice as a [set](#def-set) in [roster notation](#def-roster-notation), such as ${\mathopen{}\left\{\text{sprinkles}, \text{fudge}\right\}\mathclose{}}$. Listing an element twice does not add an element ([Example 2](#exm-roster-notation)). An [ordered pair](#def-ordered-pair) of toppings keeps the order of the picks.
>
> Compute the number of different choices.

> **NOTE:**
>
> *Solution 10*. There are $15$ choices.
>
> Each choice is a set of one or two toppings, so count the choices of two different toppings and the choices of one topping separately.
>
> - **Two different toppings.** There are $5$ choices for the first topping and $4$ for the second, so there are $5 \cdot 4 = 20$ [ordered pairs](#def-ordered-pair) of different toppings. The sets ${\mathopen{}\left\{\text{sprinkles}, \text{fudge}\right\}\mathclose{}}$ and ${\mathopen{}\left\{\text{fudge}, \text{sprinkles}\right\}\mathclose{}}$ are equal, so each choice comes from exactly two ordered pairs. That leaves $20 / 2 = 10$ choices.
> - **The same topping twice.** The choice is a set with one element, such as ${\mathopen{}\left\{\text{nuts}\right\}\mathclose{}}$, and there are $5$ of these.
>
> In all, there are $10 + 5 = 15$ choices.

> **NOTE:**
>
> **Definition 44 (Binomial coefficient)** For a [finite set](#def-finite-set) $A$ with $n$ elements and a nonnegative integer $k$, the **[binomial coefficient](https://en.wiktionary.org/wiki/binomial_coefficient)** ${\binom{n}{k}}$, read “$n$ choose $k$”, is the number of [subsets](#def-subset) of $A$ that have exactly $k$ elements:
>
> $${\binom{n}{k}} \stackrel{\text{def}}{=}{\mathopen{}\left|{\mathopen{}\left\{S : S \subseteq A \text{ and } {\mathopen{}\left|S\right|\mathclose{}} = k\right\}\mathclose{}}\right|\mathclose{}}$$

> **NOTE:**
>
> **Example 36 (Subsets of** ${\mathopen{}\left\{a, b, c\right\}\mathclose{}}$ by size)  
>
> The [set](#def-set) ${\mathopen{}\left\{a, b, c\right\}\mathclose{}}$ has $3$ elements. Its subsets with exactly $2$ elements are ${\mathopen{}\left\{a, b\right\}\mathclose{}}$, ${\mathopen{}\left\{a, c\right\}\mathclose{}}$ and ${\mathopen{}\left\{b, c\right\}\mathclose{}}$, so ${\binom{3}{2}} = 3$. Its only subset with $0$ elements is the [empty set](#def-empty-set), so ${\binom{3}{0}} = 1$, and its only subset with $3$ elements is ${\mathopen{}\left\{a, b, c\right\}\mathclose{}}$ itself, so ${\binom{3}{3}} = 1$.

> **NOTE:**
>
> **Example 37 (Ordered pairs are not subsets)**  
>
> The [set](#def-set) ${\mathopen{}\left\{a, b, c\right\}\mathclose{}}$ has $6$ [ordered pairs](#def-ordered-pair) of different elements: $(a, b)$, $(b, a)$, $(a, c)$, $(c, a)$, $(b, c)$ and $(c, b)$. That count is not ${\binom{3}{2}}$, because $(a, b)$ and $(b, a)$ are different pairs but give the same [subset](#def-subset) ${\mathopen{}\left\{a, b\right\}\mathclose{}}$. The [binomial coefficient](#def-binomial-coefficient) ${\binom{3}{2}} = 3$ counts subsets, which ignore order ([Example 36](#exm-binomial-coefficient)).

> **NOTE:**
>
> **Theorem 6 (Choosing two elements)** For every integer $n \ge 0$, the [binomial coefficient](#def-binomial-coefficient) ${\binom{n}{2}}$ is half of $n$ times $n - 1$:
>
> $${\binom{n}{2}} = \frac{n(n - 1)}{2}$$

> **NOTE:**
>
> *Proof*. Let $A$ be a [finite set](#def-finite-set) with $n$ elements. Count the [ordered pairs](#def-ordered-pair) $(a, b)$ with $a \in A$, $b \in A$ and $a \neq b$. There are $n$ choices for $a$, and for each of them there are $n - 1$ choices for $b$, so there are $n(n - 1)$ such pairs.
>
> The [set](#def-set) ${\mathopen{}\left\{a, b\right\}\mathclose{}}$ is a [subset](#def-subset) of $A$ with $2$ elements, and it equals ${\mathopen{}\left\{b, a\right\}\mathclose{}}$. So each $2$-element subset of $A$ comes from exactly two of these ordered pairs, namely $(a, b)$ and $(b, a)$. Hence $n(n - 1) = 2 {\binom{n}{2}}$, and dividing both sides by $2$ gives the claim.

> **NOTE:**
>
> **Example 38 (Pairs from three and from five elements)**  
>
> By [Theorem 6](#thm-binomial-two), ${\binom{3}{2}} = \frac{3 \cdot 2}{2} = 3$, which matches the three subsets listed in [Example 36](#exm-binomial-coefficient). Likewise ${\binom{5}{2}} = \frac{5 \cdot 4}{2} = 10$, the number of ways to pick two different toppings from five in [Solution 10](#sol-toppings).

> **NOTE:**
>
> **Exercise 11 (Choosing two elements with repeats allowed)** Let $S$ be a set with $N$ elements. Choose two elements of $S$, where the same element may be chosen twice and the order does not matter. The five-topping choices of [Exercise 10](#exr-toppings) are the case $N = 5$, and the same count arises whenever two items are drawn from $N$ kinds with repeats allowed.
>
> > **TIP:**
> >
> > Split the choices by whether the two elements differ, as in [Solution 10](#sol-toppings), and count the first kind with the [binomial coefficient](#def-binomial-coefficient) and [Theorem 6](#thm-binomial-two).
>
> Compute the number of different choices as a formula in $N$.

> **NOTE:**
>
> *Solution 11*. There are $\frac{N(N + 1)}{2}$ choices, which is ${\binom{N + 1}{2}}$.
>
> As in [Solution 10](#sol-toppings), each choice is a set ${\mathopen{}\left\{a, b\right\}\mathclose{}}$ with $a, b \in S$, and the set has one of two forms.
>
> - **Two different elements.** These are the $2$-element subsets of $S$, and there are ${\binom{N}{2}} = \frac{N(N - 1)}{2}$ of them by [Theorem 6](#thm-binomial-two).
> - **The same element twice.** These are the sets ${\mathopen{}\left\{a\right\}\mathclose{}}$ with $a \in S$, and there are $N$ of them.
>
> Adding the two counts, one operation per line:
>
> $$\begin{aligned}
> \frac{N(N - 1)}{2} + N
> &= \frac{N(N - 1)}{2} + \frac{2N}{2}
> && \text{writing } N = \tfrac{2N}{2} \\
> &= \frac{N(N - 1) + 2N}{2}
> && \text{adding fractions with the same denominator} \\
> &= \frac{N^2 - N + 2N}{2}
> && \text{distributing } N \\
> &= \frac{N^2 + N}{2}
> && \text{combining } -N + 2N \\
> &= \frac{N(N + 1)}{2}
> && \text{factoring out } N \\
> &= {\binom{N + 1}{2}}
> && \text{taking } n = N + 1 \text{ in the theorem}
> \end{aligned}$$
>
> The last line applies [Theorem 6](#thm-binomial-two) with $n = N + 1$. For the five toppings, $N = 5$ gives $\frac{5 \cdot 6}{2} = 15$ choices, as in [Solution 10](#sol-toppings).

> **NOTE:**
>
> *Remark 16* (Further reading). These books and articles treat sets and the logic behind them in more depth.
>
> - Devlin ([1993](#ref-devlin1993joy)) is an undergraduate introduction to axiomatic set theory. It covers the axioms of set theory, ordinals, and cardinals, which go well beyond the countable sets and functions in these notes.
> - Halmos ([1974](#ref-halmos1974naive)) is a short, informal treatment of the same axioms, covering relations, functions, families of sets, and cardinal numbers.
> - Enderton ([2001](#ref-enderton2001logic)) is a standard introduction to mathematical logic. Its first chapter collects the facts about sets, relations, and functions that the later chapters use.
> - Barker-Plummer et al. ([2011](#ref-barkerplummer2011language)) teaches propositional and first-order logic, the language behind statements such as “for every set $A$ there exists…”.
>
> For optional practice proving facts about subsets, unions, intersections and complements, the [Set Theory Game](../chapters/set-proofs.llms.md#rem-set-theory-game) checks each proof in Lean.
>
> Courses at Western Washington University:
>
> - [CSCI 301, Formal Languages and Functional Programming](https://catalog.wwu.edu/preview_course_nopop.php?catoid=23&coid=165288) covers sets, trees, functions, and relations, then regular and context-free languages and their machines, with programming in a functional language.

# Definitions on this page

- [Definition 1 (Set)](#def-set)
- [Definition 2 (Roster notation)](#def-roster-notation)
- [Definition 3 (Natural numbers)](#def-natural-numbers)
- [Definition 4 (Non-negative integers)](#def-nonnegative-integers)
- [Definition 5 (Real numbers)](#def-real-numbers)
- [Definition 6 (Reciprocal (multiplicative inverse))](#def-reciprocal)
- [Definition 7 (Set-builder notation)](#def-set-builder)
- [Definition 8 (Empty set)](#def-empty-set)
- [Definition 9 (Set-builder notation with an expression)](#def-set-builder-expression)
- [Definition 10 (Finite set)](#def-finite-set)
- [Definition 11 (Cardinality)](#def-cardinality)
- [Definition 12 (Infinite set)](#def-infinite-set)
- [Definition 13 (Countable set)](#def-countable-set)
- [Definition 14 (Countably infinite set)](#def-countably-infinite)
- [Definition 15 (Subset)](#def-subset)
- [Definition 16 (Strict subset, proper subset)](#def-strict-subset)
- [Definition 17 (Superset)](#def-superset)
- [Definition 18 (Strict superset)](#def-strict-superset)
- [Definition 19 (Lower bound and upper bound)](#def-bound)
- [Definition 20 (Interval)](#def-interval)
- [Definition 21 (Closed interval)](#def-closed-interval)
- [Definition 22 (Open interval)](#def-open-interval)
- [Definition 23 (Half-open intervals)](#def-half-open-interval)
- [Definition 24 (Unbounded intervals)](#def-unbounded-interval)
- [Definition 25 (Extended non-negative real numbers)](#def-extended-nonneg-reals)
- [Definition 26 (Power set)](#def-power-set)
- [Definition 27 (Collection of sets, family of sets)](#def-collection)
- [Definition 28 (Label)](#def-label)
- [Definition 29 (Index set)](#def-index-set)
- [Definition 30 (Indexed family)](#def-indexed-family)
- [Definition 31 (Ordered pair)](#def-ordered-pair)
- [Definition 32 (Tuple)](#def-tuple)
- [Definition 33 (Cartesian product)](#def-cartesian-product)
- [Definition 34 (Cartesian product of several sets)](#def-cartesian-product-many)
- [Definition 35 (Union)](#def-union)
- [Definition 36 (Union of a family of sets)](#def-indexed-union)
- [Definition 37 (Intersection)](#def-intersection)
- [Definition 38 (Intersection of a family of sets)](#def-indexed-intersection)
- [Definition 39 (Set difference)](#def-set-difference)
- [Definition 40 (Complement)](#def-complement)
- [Definition 41 (Venn diagram)](#def-venn-diagram)
- [Definition 42 (Disjoint sets)](#def-disjoint-sets)
- [Definition 43 (Pairwise disjoint sets, mutually disjoint sets)](#def-pairwise-disjoint)
- [Definition 44 (Binomial coefficient)](#def-binomial-coefficient)

# References

Barker-Plummer, Dave, Jon Barwise, and John Etchemendy. 2011. *Language, Proof and Logic*. 2nd ed. CSLI Publications. <https://www.amazon.com/dp/1575866323>.

Devlin, Keith. 1993. *The Joy of Sets: Fundamentals of Contemporary Set Theory*. 2nd ed. Undergraduate Texts in Mathematics. Springer. <https://doi.org/10.1007/978-1-4612-0903-4>.

Enderton, Herbert B. 2001. *A Mathematical Introduction to Logic*. 2nd ed. Academic Press. <https://doi.org/10.1016/C2009-0-22107-6>.

Halmos, Paul R. 1974. *Naive Set Theory*. Undergraduate Texts in Mathematics. Springer. <https://doi.org/10.1007/978-1-4757-1645-0>.

International Organization for Standardization. 2019. *ISO 80000-2:2019, Quantities and Units — Part 2: Mathematics*. <https://www.iso.org/standard/64973.html>.

Rudin, Walter. 1976. *Principles of Mathematical Analysis*. 3rd ed. International Series in Pure and Applied Mathematics. McGraw-Hill.

Wikipedia contributors. 2026a. *Cantor’s Diagonal Argument — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Cantor%27s_diagonal_argument>.

Wikipedia contributors. 2026b. *Cardinality — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Cardinality>.

Wikipedia contributors. 2026c. *Cartesian Product — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Cartesian_product>.

Wikipedia contributors. 2026d. *Complement (Set Theory) — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Complement_(set_theory)>.

Wikipedia contributors. 2026e. *Countable Set — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Countable_set>.

Wikipedia contributors. 2026f. *Disjoint Sets — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Disjoint_sets>.

Wikipedia contributors. 2026g. *Empty Set — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Empty_set>.

Wikipedia contributors. 2026h. *Extended Real Number Line — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Extended_real_number_line>.

Wikipedia contributors. 2026i. *Family of Sets — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Family_of_sets>.

Wikipedia contributors. 2026j. *Finite Set — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Finite_set>.

Wikipedia contributors. 2026k. *Index Set — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Index_set>.

Wikipedia contributors. 2026l. *Indexed Family — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Indexed_family>.

Wikipedia contributors. 2026m. *Infinite Set — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Infinite_set>.

Wikipedia contributors. 2026n. *Intersection (Set Theory) — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Intersection_(set_theory)>.

Wikipedia contributors. 2026o. *Interval (Mathematics) — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Interval_(mathematics)>.

Wikipedia contributors. 2026p. *Multiplicative Inverse — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Multiplicative_inverse>.

Wikipedia contributors. 2026q. *Natural Number — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Natural_number>.

Wikipedia contributors. 2026r. *Ordered Pair — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Ordered_pair>.

Wikipedia contributors. 2026s. *Power Set — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Power_set>.

Wikipedia contributors. 2026t. *Real Number — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Real_number>.

Wikipedia contributors. 2026u. *Set (Mathematics) — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Set_(mathematics)>.

Wikipedia contributors. 2026v. *Set-Builder Notation — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Set-builder_notation>.

Wikipedia contributors. 2026w. *Subset — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Subset>.

Wikipedia contributors. 2026x. *Tuple — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Tuple>.

Wikipedia contributors. 2026y. *Union (Set Theory) — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Union_(set_theory)>.

Wikipedia contributors. 2026z. *Venn Diagram — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Venn_diagram>.

Back to top
