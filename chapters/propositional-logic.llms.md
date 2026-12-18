# Propositional Logic

Code

- [Show All Code](javascript:void(0))

- [Hide All Code](javascript:void(0))

- 

  ------------------------------------------------------------------------

- [View Source](javascript:void(0))

Propositions, connectives, and conditionals

Published

Last modified: 2026-12-18 15:07:53 (PST)

> **NOTE:**
>
> Adapted from Kameron Decker Harris’s Fall 2026 lecture notes “Logic 1” and “Logic 2”, which are typed transcriptions of Scott Wehrwein’s Spring 2025 handwritten lecture notes. The examples of propositions, the truth tables to decode, the list of English phrasings of a conditional, and the “only if” example come from those notes; the other exercises are new.

> **NOTE:**
>
> After this chapter, you can:
>
> - decide whether a sentence is a [proposition](#def-proposition);
> - find the truth value of a compound proposition built with [not](#def-not), [and](#def-and), and [or](#def-or);
> - build a [truth table](#def-truth-table) for a compound proposition;
> - state when a [conditional](#def-implies) is true, and form its [converse](#def-converse);
> - rewrite “only if”, “[sufficient](#def-sufficient-condition)”, and “[necessary](#def-necessary-condition)” phrasings as conditionals;
> - find the truth value of a [biconditional](#def-iff).

> **NOTE:**
>
> **Exercise 1 (Who gets in?)** A [web app](https://en.wikipedia.org/wiki/Web_application) decides who may edit a page with this line of [Python](https://en.wikipedia.org/wiki/Python_(programming_language)):
>
> ``` python
> if is_admin or is_owner and not is_locked:
>     allow_edit()
> ```
>
> Python’s [order of operations](https://en.wikipedia.org/wiki/Order_of_operations) evaluates [`not`](https://docs.racket-lang.org/reference/booleans.html#%28def._%28%28quote._~23~25kernel%29._not%29%29 "not in the Racket documentation") first, then [`and`](https://docs.racket-lang.org/reference/if.html#%28form._%28%28lib._racket%2Fprivate%2Fletstx-scheme..rkt%29._and%29%29 "and in the Racket documentation"), then [`or`](https://docs.racket-lang.org/reference/if.html#%28form._%28%28lib._racket%2Fprivate%2Fletstx-scheme..rkt%29._or%29%29 "or in the Racket documentation") ([Python Software Foundation 2026](#ref-python_operator_precedence)). A user is an administrator but not the page’s owner, and the user’s account is locked. Does this user get to edit the page?

> **NOTE:**
>
> *Solution 1*. Yes. For this user, `is_admin` is true, `is_owner` is false, and `is_locked` is true. Python groups the condition as `is_admin or (is_owner and (not is_locked))`. The part in parentheses is false, because `is_owner` is false. But `is_admin` is true, so the whole condition is true, and the locked administrator may edit.
>
> A programmer who meant “an administrator or the owner, as long as the account is not locked” needed `(is_admin or is_owner) and not is_locked`, which is false for this user. The two conditions are built from the same three true-or-false pieces, or [propositions](#def-proposition). They differ only in how the pieces are grouped. Propositional logic names those pieces and the ways of combining them (see the [Logical connectives](#sec-connectives) section below). It computes the [truth value](https://en.wikipedia.org/wiki/Truth_value) of a combination from the truth values of its pieces, as a [truth table](#def-truth-table) lists them.

# 1 Propositions

> **NOTE:**
>
> **Exercise 2 (True, false, or neither?)** Which of these sentences and expressions are definitely true or definitely false?
>
> - Add 5 to both sides.
> - $42$
> - $42$ is an integer.
> - Adding 5 to both sides of $x - 5 = 37$ gives $x = 42$.
> - What is the solution of $2x = 84$?
> - The solution of $2x = 84$ is $41$.
> - $42$ is not a number.
> - $x$ is a multiple of $8$.

> **NOTE:**
>
> *Solution 2*.
>
> - “Add 5 to both sides” is an instruction, so it is neither true nor false.
> - “$42$” is a number, not a sentence, so it is neither true nor false.
> - “$42$ is an integer” is true.
> - “Adding 5 to both sides of $x - 5 = 37$ gives $x = 42$” is true.
> - “What is the solution of $2x = 84$?” is a question, so it is neither true nor false.
> - “The solution of $2x = 84$ is $41$” is false, since the solution is $42$. A false sentence still has a definite truth value.
> - “$42$ is not a number” is false.
> - “$x$ is a multiple of $8$” is neither until we know $x$: it is true when $x = 16$ and false when $x = 3$.
>
> The four sentences with a definite truth value are propositions. The last sentence, whose truth value depends on $x$, is a predicate.

> **NOTE:**
>
> **Definition 1 (Proposition, statement)** A **[proposition](https://en.wiktionary.org/wiki/proposition)**, or **[statement](https://en.wiktionary.org/wiki/statement)**, is a declarative sentence that is either true or false ([Wikipedia contributors 2026k](#ref-wikipedia_proposition)).

> **NOTE:**
>
> Trefor Bazett introduces statements that are either true or false in [Intro to Logical Statements](https://www.youtube.com/watch?v=q2eyZZK-OIk) (6 min) ([n.d.](#ref-bazettdiscrete)).
>
> Luvreet Sangha defines a proposition in [1.1.1 Propositions](https://www.youtube.com/watch?v=rkfKyw-fBLY) (6 min) ([2024](#ref-sangha2024discrete)).

> **NOTE:**
>
> **Example 1 (Propositions, and a sentence that is not one)**  
>
> - “$2 + 3 = 5$” is a proposition, and it is true.
> - “$7$ is [even](../chapters/divisibility.llms.md#def-even-odd)” is a proposition, and it is false.
> - “$x > 2$” is not a proposition on its own: it is true when $x = 3$ and false when $x = 1$, so it has no truth value until $x$ is given a value.

> **NOTE:**
>
> **Definition 2 (Predicate)** A **[predicate](https://en.wiktionary.org/wiki/predicate)** ([Wikipedia contributors 2026j](#ref-wikipedia_predicate_mathematical_logic)) $P(x)$ is a declarative sentence about a variable $x$ that becomes a proposition ([Definition 1](#def-proposition)) whenever a value is substituted for $x$.

> **NOTE:**
>
> **Example 2 (A predicate)** Let $P(x)$ be the predicate “$x > 2$”, for real numbers $x$.
>
> - $P(3)$ is the proposition “$3 > 2$”, which is true.
> - $P(1)$ is the proposition “$1 > 2$”, which is false.

> **NOTE:**
>
> *Remark 1* (Other names). Many textbooks call a proposition a *statement*, and call a predicate an *open sentence* or a *propositional function*. These notes say proposition and predicate.

> **NOTE:**
>
> **Example 3 (A proposition whose truth value nobody knows)** Start with a positive integer $n$. If $n$ is even, replace it with $n / 2$; if $n$ is odd, replace it with $3n + 1$. Repeat. Starting from $n = 6$ gives $6, 3, 10, 5, 16, 8, 4, 2, 1$. The graph plots each value against its step number.
>
> Show code
>
> ``` downlit
> collatz_step <- function(n) {
>   if (n %% 2 == 0) n / 2 else 3 * n + 1
> }
>
> # apply the rule until the sequence reaches 1
> current <- 6
> values <- current
> while (current != 1) {
>   current <- collatz_step(current)
>   values <- c(values, current)
> }
>
> steps <- seq_along(values) - 1
> collatz_seq <- tibble::tibble(step = steps, value = values)
>
> collatz_plot <- ggplot2::ggplot(collatz_seq) +
>   ggplot2::aes(x = step, y = value) +
>   ggplot2::geom_line() +
>   ggplot2::geom_point(size = 2) +
>   ggplot2::scale_x_continuous(breaks = steps) +
>   ggplot2::labs(x = "step", y = "value")
>
> collatz_plot
> ```
>
> [![The Collatz sequence starting at 6, plotted as points joined by line segments. The value is 6 at step 0, falls to 3, jumps to 10 and then to 5, rises to a peak of 16 at step 4, and then falls through 8, 4 and 2 to reach 1 at step 8.](propositional-logic_files/figure-html/unnamed-chunk-1-1.png)](propositional-logic_files/figure-html/unnamed-chunk-1-1.png)
>
> The *Collatz conjecture* ([Wikipedia contributors 2026a](#ref-wikipedia_collatz_conjecture)) is the sentence “starting from any positive integer, the process reaches 1 after finitely many steps”. It is a proposition, because it is either true or false, but nobody has yet proved which. A proposition needs a definite truth value, not a known one.

# 2 Logical connectives

> **NOTE:**
>
> **Exercise 3 (What do these symbols mean?)** Each table lists every combination of truth values of propositions $P$ and $Q$ (T for true, F for false), and the truth value of a new proposition built from them. Describe in words when each new proposition is true.
>
> | $P$ | $Q$ | $P \land Q$ |
> |:---:|:---:|:-----------:|
> |  T  |  T  |      T      |
> |  T  |  F  |      F      |
> |  F  |  T  |      F      |
> |  F  |  F  |      F      |
>
> | $P$ | $Q$ | $P \lor Q$ |
> |:---:|:---:|:----------:|
> |  T  |  T  |     T      |
> |  T  |  F  |     T      |
> |  F  |  T  |     T      |
> |  F  |  F  |     F      |
>
> | $P$ | $\neg P$ |
> |:---:|:--------:|
> |  T  |    F     |
> |  F  |    T     |

> **NOTE:**
>
> *Solution 3*.
>
> - $P \land Q$ is true only in the first row, where $P$ and $Q$ are both true. It reads “$P$ and $Q$”.
> - $P \lor Q$ is false only in the last row, where $P$ and $Q$ are both false, so it is true when at least one of them is true. It reads “$P$ or $Q$”. It is true in the first row too, where both are true.
> - $\neg P$ has the opposite truth value to $P$. It reads “not $P$”.

> **NOTE:**
>
> **Definition 3 (Logical connective)** A **[logical connective](https://en.wiktionary.org/wiki/logical_connective)** ([Wikipedia contributors 2026e](#ref-wikipedia_logical_connective)) builds a new proposition ([Definition 1](#def-proposition)) from one or two propositions $P$ and $Q$, with a truth value that depends only on the truth values of $P$ and $Q$. These notes use five, each defined next: not, and, or, implies, and if and only if.

> **NOTE:**
>
> **Definition 4 (Not)** The logical connective ([Definition 3](#def-logical-connective)) **[not](https://en.wiktionary.org/wiki/not)** ([Wikipedia contributors 2026i](#ref-wikipedia_negation)) is written $\neg P$ (“not $P$”); it is true when $P$ is false, and false when $P$ is true.

> **NOTE:**
>
> **Example 4 (Negating a true and a false proposition)** Let $P$ be “$5 > 3$”, which is true, and let $Q$ be “$2 > 3$”, which is false.
>
> - $\neg P$, “it is not true that $5 > 3$”, is false, because $P$ is true.
> - $\neg Q$, “it is not true that $2 > 3$”, is true, because $Q$ is false.

> **NOTE:**
>
> **Definition 5 (And)** The logical connective ([Definition 3](#def-logical-connective)) **and** is written ([Wikipedia contributors 2026d](#ref-wikipedia_logical_conjunction)) $P \land Q$ (“$P$ and $Q$”); it is true when $P$ and $Q$ are both true, and false otherwise.

> **NOTE:**
>
> **Example 5 (Two propositions joined by “and”)** Let $P$ be “$3 < 5$”, which is true, let $Q$ be “$5 < 4$”, which is false, and let $R$ be “$5 < 7$”, which is true.
>
> - $P \land R$ is true, because $P$ and $R$ are both true.
> - $P \land Q$ is false, because $Q$ is false.

> **NOTE:**
>
> **Definition 6 (Or)** The logical connective ([Definition 3](#def-logical-connective)) **or** is written ([Wikipedia contributors 2026f](#ref-wikipedia_logical_disjunction)) $P \lor Q$ (“$P$ or $Q$”); it is true when at least one of $P$ and $Q$ is true, and false when both are false.

> **NOTE:**
>
> **Example 6 (Two propositions joined by “or”)** Let $P$ be “$3 < 2$”, which is false, let $Q$ be “$5 < 7$”, which is true, and let $R$ be “$5 < 4$”, which is false.
>
> - $P \lor Q$ is true, because $Q$ is true.
> - $P \lor R$ is false, because $P$ and $R$ are both false.

> **NOTE:**
>
> *Remark 2* (Notation, and the inclusive “or”). Some textbooks write $\sim P$ for $\neg P$. Programming languages spell the same three connectives as words or symbols: Racket writes [`(not p)`](https://docs.racket-lang.org/reference/booleans.html#%28def._%28%28quote._~23~25kernel%29._not%29%29 "not in the Racket documentation"), [`(and p q)`](https://docs.racket-lang.org/reference/if.html#%28form._%28%28lib._racket%2Fprivate%2Fletstx-scheme..rkt%29._and%29%29 "and in the Racket documentation") and [`(or p q)`](https://docs.racket-lang.org/reference/if.html#%28form._%28%28lib._racket%2Fprivate%2Fletstx-scheme..rkt%29._or%29%29 "or in the Racket documentation"), and Java and C write `!p`, `p && q` and `p || q`.
>
> In everyday English, “soup or salad” often means one but not both. The logical “or” always allows both, as the first row of the table for $P \lor Q$ in [Exercise 3](#exr-decode-connectives) shows.

> **NOTE:**
>
> **Example 7 (Truth values of connectives)** Let $P$ be “$2 + 3 = 5$”, which is true, and let $Q$ be “$7$ is [even](../chapters/divisibility.llms.md#def-even-odd)”, which is false.
>
> - $\neg Q$, “$7$ is not even”, is true, because $Q$ is false.
> - $P \land Q$ is false, because $Q$ is false.
> - $P \lor Q$ is true, because $P$ is true.
> - $P \Rightarrow Q$ is false, because $P$ is true and $Q$ is false.
> - $Q \Rightarrow P$ is true, because $Q$ is false.
> - $P \Leftrightarrow Q$ is false, because $P$ and $Q$ have different truth values.

> **NOTE:**
>
> Trefor Bazett builds the truth tables of not, and, and or in [Intro to Truth Tables](https://www.youtube.com/watch?v=7mulE-zramc) (6 min) ([n.d.](#ref-bazettdiscrete)).
>
> Luvreet Sangha defines negation, conjunction and disjunction in [1.1.2 Negation, Conjunction, Disjunction](https://www.youtube.com/watch?v=1yl4roytEFs) (11 min) ([2024](#ref-sangha2024discrete)).

## 2.1 Evaluating compound propositions

> **NOTE:**
>
> **Exercise 4 (Evaluate a compound proposition)** Suppose $P$ is true, $Q$ is false, and $R$ is false. Is $(\neg P \lor Q) \land \neg R$ true or false?

> **NOTE:**
>
> *Solution 4*. Substitute the truth values, then evaluate from the innermost parentheses outward:
>
> $$\begin{aligned}
> (\neg P \lor Q) \land \neg R
> &= (\neg \mathrm{T} \lor \mathrm{F}) \land \neg \mathrm{F} \\
> &= (\mathrm{F} \lor \mathrm{F}) \land \mathrm{T} \\
> &= \mathrm{F} \land \mathrm{T} \\
> &= \mathrm{F}
> \end{aligned}$$
>
> The proposition is false.

> **NOTE:**
>
> **Exercise 5 (Evaluate another compound proposition)** With the same truth values as [Exercise 4](#exr-evaluate-or-and) ($P$ true, $Q$ false, $R$ false), is $\neg (P \land Q) \lor R$ true or false?

> **NOTE:**
>
> *Solution 5*. $$\begin{aligned}
> \neg (P \land Q) \lor R
> &= \neg (\mathrm{T} \land \mathrm{F}) \lor \mathrm{F} \\
> &= \neg \mathrm{F} \lor \mathrm{F} \\
> &= \mathrm{T} \lor \mathrm{F} \\
> &= \mathrm{T}
> \end{aligned}$$
>
> The proposition is true.

## 2.2 Truth tables

> **NOTE:**
>
> **Exercise 6 (How many cases?)** [Exercise 5](#exr-evaluate-not-and) found the truth value of $\neg (P \land Q) \lor R$ for one choice of truth values of $P$, $Q$ and $R$. How many different choices are there?

> **NOTE:**
>
> *Solution 6*. Each of $P$, $Q$ and $R$ is either true or false, independently of the other two, so there are $2 \times 2 \times 2 = 2^3 = 8$ choices. With $n$ propositions there are $2^n$.

> **NOTE:**
>
> **Definition 7 (Truth table)** A **[truth table](https://en.wiktionary.org/wiki/truth_table)** ([Wikipedia contributors 2026l](#ref-wikipedia_truth_table)) for a [proposition](#def-proposition) built from [propositions](#def-proposition) $P_1, \ldots, P_n$ with [logical connectives](#def-logical-connective) has one row for each of the $2^n$ combinations of truth values of $P_1, \ldots, P_n$, and gives the truth value of the proposition in each row.

> **NOTE:**
>
> **Example 8 (A truth table for** $P \Rightarrow Q$) The [proposition](#def-proposition) $P \Rightarrow Q$ is built from two [propositions](#def-proposition), so its [truth table](#def-truth-table) has $2^2 = 4$ rows. By the definition of [implies](#def-implies), $P \Rightarrow Q$ is false only in the row where $P$ is true and $Q$ is false:
>
> | $P$ | $Q$ | $P \Rightarrow Q$ |
> |:---:|:---:|:-----------------:|
> |  T  |  T  |         T         |
> |  T  |  F  |         F         |
> |  F  |  T  |         T         |
> |  F  |  F  |         T         |

> **NOTE:**
>
> **Exercise 7 (A truth table with three propositions)** Make a truth table ([Definition 7](#def-truth-table)) for $\neg (P \land Q) \lor R$.
>
> > **TIP:**
> >
> > Add columns for the pieces, $P \land Q$ and $\neg (P \land Q)$, before the last column.

> **NOTE:**
>
> *Solution 7*.
>
> | $P$ | $Q$ | $R$ | $P \land Q$ | $\neg (P \land Q)$ | $\neg (P \land Q) \lor R$ |
> |:---:|:---:|:---:|:-----------:|:------------------:|:-------------------------:|
> |  T  |  T  |  T  |      T      |         F          |             T             |
> |  T  |  T  |  F  |      T      |         F          |             F             |
> |  T  |  F  |  T  |      F      |         T          |             T             |
> |  T  |  F  |  F  |      F      |         T          |             T             |
> |  F  |  T  |  T  |      F      |         T          |             T             |
> |  F  |  T  |  F  |      F      |         T          |             T             |
> |  F  |  F  |  T  |      F      |         T          |             T             |
> |  F  |  F  |  F  |      F      |         T          |             T             |
>
> The proposition is false in only one row: $P$ and $Q$ true, and $R$ false. The fourth row is the case in [Exercise 5](#exr-evaluate-not-and).

# 3 Conditionals

> **NOTE:**
>
> **Exercise 8 (When is a promise broken?)** A parent tells a child, “If you clean your room, then you get dessert.” In which of these four situations did the parent break the promise?
>
> | Room cleaned? | Dessert? |
> |:-------------:|:--------:|
> |      yes      |   yes    |
> |      yes      |    no    |
> |      no       |   yes    |
> |      no       |    no    |

> **NOTE:**
>
> *Solution 8*. Only in the second row: the child cleaned the room and got no dessert.
>
> When the room was not cleaned, the promise says nothing about dessert, so the parent kept it whether or not dessert came.
>
> Writing $P$ for “you clean your room” and $Q$ for “you get dessert”, the promise “if $P$, then $Q$” is false only when $P$ is true and $Q$ is false.

> **NOTE:**
>
> **Definition 8 (Implies)** The logical connective ([Definition 3](#def-logical-connective)) **[implies](https://en.wiktionary.org/wiki/implies)** is written ([Wikipedia contributors 2026g](#ref-wikipedia_material_conditional)) $P \Rightarrow Q$ (“if $P$, then $Q$”, or “$P$ implies $Q$”); it is false when $P$ is true and $Q$ is false, and true otherwise.

> **NOTE:**
>
> Trefor Bazett explains when an if-then statement is true in [Conditional Statements: if p then q](https://www.youtube.com/watch?v=F3544ZyO-eU) (7 min) ([n.d.](#ref-bazettdiscrete)).
>
> Trefor Bazett explains why a conditional with a false hypothesis is true in [Vacuously True Statements](https://www.youtube.com/watch?v=AQ0f4rsbsrQ) (2 min) ([n.d.](#ref-bazettdiscrete)).
>
> Luvreet Sangha defines the conditional and the biconditional in [1.1.3 Conditional and Biconditional](https://www.youtube.com/watch?v=1NeFXnIHBC4) (11 min) ([2024](#ref-sangha2024discrete)).

> **NOTE:**
>
> *Remark 3* (Names for the parts, and other notation). In $P \Rightarrow Q$, $P$ is the *premise* (also called the *hypothesis* or *antecedent*) and $Q$ is the *conclusion* (also called the *consequent*). A proposition of this form is also called a *conditional* or an *implication*.
>
> Many textbooks write $P \rightarrow Q$ for $P \Rightarrow Q$.

> **NOTE:**
>
> **Example 9 (Implications with a true and a false premise)** Take $x = 3$.
>
> - $x > 2 \Rightarrow x > 1$ is true: the premise $3 > 2$ is true and the conclusion $3 > 1$ is true.
> - $x > 2 \Rightarrow x > 4$ is false: the premise $3 > 2$ is true, but the conclusion $3 > 4$ is false.
> - $x > 5 \Rightarrow x > 4$ is true: the premise $3 > 5$ is false, so the implication is true whatever the conclusion.

> **NOTE:**
>
> **Exercise 9 (A false premise)** Is this proposition true or false?
>
> > If $7$ is even, then $7$ is divisible by $4$.

> **NOTE:**
>
> *Solution 9*. The proposition is true. The premise “$7$ is even” is false, so the [implication](#def-implies) is true whatever its conclusion says. Here the conclusion, “$7$ is divisible by $4$”, is false too, and that does not matter.

> **NOTE:**
>
> **Exercise 10 (A false premise with a true conclusion)** Is this proposition true or false?
>
> > If $7$ is even, then $7$ is odd.

> **NOTE:**
>
> *Solution 10*. The proposition is true. The premise “$7$ is even” is false, so the [implication](#def-implies) is true whatever its conclusion says. Here the conclusion, “$7$ is odd”, is true, and that does not matter either: the answer is the same as in [Exercise 9](#exr-false-premise), whose conclusion is false.

> **NOTE:**
>
> *Remark 4* (Reading an implication). An implication with a false premise, as in [Exercise 9](#exr-false-premise), is sometimes called *vacuously true*. Three habits help with implications that sound strange:
>
> - Apply the definition ([Definition 8](#def-implies)) rather than intuition about the sentence.
> - Read $P \Rightarrow Q$ as a promise, as in [Exercise 8](#exr-broken-promise).
> - Look at the cases where $P$ is true; they are the only cases where $P \Rightarrow Q$ can be false.

## 3.1 The converse

> **NOTE:**
>
> **Exercise 11 (Reverse an implication)** For all real numbers $x$ and $y$, “if $x = y$, then $x^2 = y^2$” is true. Is “if $x^2 = y^2$, then $x = y$” also true for all real numbers $x$ and $y$?

> **NOTE:**
>
> *Solution 11*. No. Take $x = 1$ and $y = -1$. Then $x^2 = 1 = y^2$, so the premise is true, but $x \ne y$, so the conclusion is false.
>
> Swapping the premise and the conclusion of a true implication can give a false one.

> **NOTE:**
>
> **Definition 9 (Converse)** The **[converse](https://en.wiktionary.org/wiki/converse)** ([Wikipedia contributors 2026b](#ref-wikipedia_converse_logic)) of the proposition “if $P$, then $Q$” is the proposition “if $Q$, then $P$”.

> **NOTE:**
>
> Trefor Bazett forms the converse and the inverse of a conditional in [The converse and inverse of a conditional statement](https://www.youtube.com/watch?v=BNhp6LXncI0) (5 min) ([n.d.](#ref-bazettdiscrete)).

> **NOTE:**
>
> **Example 10 (A true proposition with a false converse)** For an integer $n$, call $n$ a multiple of $4$ if $n = 4k$ for some integer $k$.
>
> - “If $n$ is a multiple of $4$, then $n$ is even” is true:
>
>   $$\begin{aligned}
>   n &= 4k \\
>   &= 2 \cdot(2k),
>   \end{aligned}$$
>
>   and $2k$ is an integer.
>
> - Its converse, “if $n$ is even, then $n$ is a multiple of $4$”, is false. The integer $n = 2$ is a counterexample ([Definition: Counterexample](../chapters/predicates-quantifiers.llms.md#def-counterexample)): $2$ is even, but $2 = 4k$ only for $k = \frac{1}{2}$, which is not an integer.
>
> So a proposition can be true while its converse is false.

## 3.2 Conditionals in English

> **NOTE:**
>
> **Exercise 12 (“Only if”)** Rewrite “I go to class only if I am healthy” in the form “if $P$, then $Q$”.

> **NOTE:**
>
> *Solution 12*. “If I go to class, then I am healthy.”
>
> The sentence says that going to class requires being healthy, so whenever I go to class, I am healthy. It does not say “if I am healthy, then I go to class”; that is its converse ([Definition 9](#def-converse)), and a healthy person may still skip class.
>
> In general, “$P$ only if $Q$” means $P \Rightarrow Q$.

> **NOTE:**
>
> *Remark 5* (English phrasings of $P \Rightarrow Q$). Each of these sentences means $P \Rightarrow Q$:
>
> - If $P$, then $Q$.
> - $Q$ if $P$.
> - $Q$ whenever $P$.
> - $Q$, provided that $P$.
> - Whenever $P$, then also $Q$.
> - $P$ is a sufficient condition for $Q$.
> - For $Q$, it is sufficient that $P$.
> - $Q$ is a necessary condition for $P$.
> - For $P$, it is necessary that $Q$.
> - $P$ only if $Q$.

> **NOTE:**
>
> **Definition 10 (Sufficient condition)** When the proposition “if $P$, then $Q$” is true, $P$ is a **[sufficient condition](https://en.wiktionary.org/wiki/sufficient_condition)** ([Wikipedia contributors 2026h](#ref-wikipedia_necessity_and_sufficiency)) for $Q$.

> **NOTE:**
>
> **Example 11 (A sufficient condition)** For a real number $x$, “if $x > 5$, then $x > 2$” is true, because a number greater than $5$ is greater than $2$. So $x > 5$ is a sufficient condition for $x > 2$: knowing that $x = 6$ satisfies $x > 5$ is enough to conclude that $6 > 2$.

> **NOTE:**
>
> **Definition 11 (Necessary condition)** When the proposition “if $P$, then $Q$” is true, $Q$ is a **[necessary condition](https://en.wiktionary.org/wiki/necessary_condition)** ([Wikipedia contributors 2026h](#ref-wikipedia_necessity_and_sufficiency)) for $P$.

> **NOTE:**
>
> **Example 12 (A necessary condition)** For an integer $n$, “if $n$ is a multiple of $6$, then $n$ is a multiple of $3$” is true, because $6k = 3 \cdot(2k)$ for every integer $k$. So being a multiple of $3$ is a necessary condition for being a multiple of $6$: $12 = 6 \cdot 2$ is a multiple of $6$, and it is also a multiple of $3$, since $12 = 3 \cdot 4$.

# 4 Biconditionals

> **NOTE:**
>
> **Exercise 13 (Split “if and only if”)** “$P$ if and only if $Q$” combines “$P$ if $Q$” and “$P$ only if $Q$”. Write each of the two halves as an implication.

> **NOTE:**
>
> *Solution 13*.
>
> - “$P$ if $Q$” is $Q \Rightarrow P$ ([Remark 5](#rem-conditional-phrasings)).
> - “$P$ only if $Q$” is $P \Rightarrow Q$ ([Solution 12](#sol-only-if)).
>
> So “$P$ if and only if $Q$” says that $P \Rightarrow Q$ and $Q \Rightarrow P$ are both true.

> **NOTE:**
>
> **Definition 12 (If and only if)** The logical connective ([Definition 3](#def-logical-connective)) **[if and only if](https://en.wiktionary.org/wiki/if_and_only_if)** is written ([Wikipedia contributors 2026c](#ref-wikipedia_logical_biconditional)) $P \Leftrightarrow Q$ (“$P$ if and only if $Q$”); it is true when $P$ and $Q$ have the same truth value, and false otherwise.

> **NOTE:**
>
> Trefor Bazett explains if and only if in [Biconditional Statements](https://www.youtube.com/watch?v=oHijygNdx_8) (3 min) ([n.d.](#ref-bazettdiscrete)).

> **NOTE:**
>
> **Example 13 (“If and only if” with equal and different truth values)** Take $x = 4$.
>
> - “$x$ is [even](../chapters/divisibility.llms.md#def-even-odd) $\Leftrightarrow x > 3$” is true: $4$ is even and $4 > 3$, so both sides are true.
> - “$x > 3 \Leftrightarrow x > 5$” is false: $4 > 3$ is true, but $4 > 5$ is false.

> **NOTE:**
>
> *Remark 6* (Other names and notation). “If and only if” is often shortened to “iff”. A proposition of the form $P \Leftrightarrow Q$ is also called a *biconditional*, and many textbooks write $P \leftrightarrow Q$.

> **NOTE:**
>
> **Definition 13 (Necessary and sufficient condition)** When both “if $P$, then $Q$” and its converse ([Definition 9](#def-converse)) are true, $P$ is a **[necessary and sufficient condition](https://en.wikipedia.org/wiki/Necessary_and_sufficient_condition)** ([Wikipedia contributors 2026h](#ref-wikipedia_necessity_and_sufficiency)) for $Q$ ([Definition 10](#def-sufficient-condition), [Definition 11](#def-necessary-condition)), written “$P$ if and only if $Q$”.

> **NOTE:**
>
> Trefor Bazett translates necessary and sufficient into conditionals in [Necessary and Sufficient Conditions](https://www.youtube.com/watch?v=KCMGWRoPuMY) (8 min) ([n.d.](#ref-bazettdiscrete)).

> **NOTE:**
>
> **Example 14 (Necessary but not sufficient)** In [Example 10](#exm-converse), “if $n$ is a multiple of $4$, then $n$ is even” is true, so:
>
> - being a multiple of $4$ is a sufficient condition for $n$ to be even;
> - being even is a necessary condition for $n$ to be a multiple of $4$.
>
> Being even is not a sufficient condition for being a multiple of $4$: $n = 2$ is even, but not a multiple of $4$.

> **NOTE:**
>
> **Exercise 14 (Check a biconditional)** Is “$n$ is even if and only if $n$ is divisible by $3$” true or false when $n = 6$? When $n = 4$? When $n = 5$?

> **NOTE:**
>
> *Solution 14*.
>
> | $n$ | $n$ is even | $n$ is divisible by $3$ | biconditional |
> |:---:|:-----------:|:-----------------------:|:-------------:|
> | $6$ |      T      |            T            |       T       |
> | $4$ |      T      |            F            |       F       |
> | $5$ |      F      |            F            |       T       |
>
> By [Definition 12](#def-iff), the biconditional is true exactly when its two sides have the same truth value. When $n = 5$, both sides are false, so the biconditional is true.

> **NOTE:**
>
> - [*forall x: Calgary*](https://forallx.openlogicproject.org/), by Thomas-Bolduc and Zach of the Open Logic Project, is a free textbook on propositional and first-order logic, with truth tables and natural deduction.
> - [Carnap](https://carnap.io/) is a free website for logic exercises that checks [truth tables](#def-truth-table) and [proofs](../chapters/direct-proof.llms.md#def-proof) as you write them.
> - The Open Logic Project’s [proof checker](https://proofs.openlogicproject.org/) checks natural deduction proofs in the style of *forall x*.

> **NOTE:**
>
> - Richard Hammack’s [*Book of Proof*](https://richardhammack.github.io/BookOfProof/) covers logic in Chapter 2, as a tool for writing proofs.
> - Barker-Plummer, Barwise and Etchemendy’s [*Language, Proof and Logic*](https://www.gradegrinder.net/Products/lpl-index.html) (2nd edition, CSLI Publications) covers the connectives and conditionals in Part I, with programs for building truth tables and checking proofs. The book is not free. Its software needs a paid registration for each student, so it is optional reading.

> **NOTE:**
>
> - Michael Genesereth’s [*Introduction to Logic*](https://www.coursera.org/learn/logic-introduction), an online course from Stanford on Coursera, covers [propositional logic](../chapters/direct-proof.llms.md#def-propositional-logic) and then relational logic. Its [introductory video](https://www.youtube.com/watch?v=vk4xLZv1V2w) describes what the course covers.
> - Miller’s [*Discrete Mathematics for Computer Science*](https://icsatkcc.github.io/DM4CS/dm4cs.html), a free book that remixes Levasseur and Doerr’s [*Applied Discrete Structures*](https://discretemath.org/) with other open texts, covers [propositions](#def-proposition), [truth tables](https://icsatkcc.github.io/DM4CS/section4_2-truth-tables.html), equivalence, and the [laws of logic](https://icsatkcc.github.io/DM4CS/section4_4-logic-laws.html) in Sections 4.1 to 4.4.

> **NOTE:**
>
> - **After this:** [CSCI 405](https://web4u.banner.wwu.edu/pls/wwis/bwckctlg.p_disp_course_detail?cat_term_in=202710&subj_code_in=CSCI&crse_numb_in=405), [CSCI 402](https://web4u.banner.wwu.edu/pls/wwis/bwckctlg.p_disp_course_detail?cat_term_in=202710&subj_code_in=CSCI&crse_numb_in=402)
>
> Each link opens the course's catalog entry. The topic-by-topic links are on [Where CSCI 201 Fits](https://morrison-lab.github.io/csci201/chapters/course-connections.html).

What builds on this page in CSCI 201: arrows lead from this page's topics, in bold, to later topics. See the [full topic map](https://morrison-lab.github.io/csci201/chapters/topic-map.html).

``` mermaid
%% generated by tools/course_connections.py from data/course-connections.yml; do not edit
flowchart TB
  t_logic["propositional logic"]
  t_predicates["predicates and quantifiers"]
  t_proof_direct["direct proofs"]
  t_proof_contrapositive["contrapositive proofs"]
  t_proof_contradiction["proofs by contradiction"]
  t_sets["sets"]
  t_set_proofs["proofs with sets"]
  t_logic --> t_predicates
  t_logic -.-> t_proof_direct
  t_logic -.-> t_proof_contrapositive
  t_logic -.-> t_proof_contradiction
  t_logic -.-> t_sets
  t_logic -.-> t_set_proofs
  style t_logic fill:#DCEAF9,stroke:#1565C0,stroke-width:4px,font-weight:bold
  style t_predicates fill:#DCEAF9,stroke:#1565C0,stroke-width:2px
  style t_proof_direct fill:#DCEAF9,stroke:#1565C0,stroke-width:2px
  style t_proof_contrapositive fill:#DCEAF9,stroke:#1565C0,stroke-width:2px
  style t_proof_contradiction fill:#DCEAF9,stroke:#1565C0,stroke-width:2px
  style t_sets fill:#DCEAF9,stroke:#1565C0,stroke-width:2px
  style t_set_proofs fill:#DCEAF9,stroke:#1565C0,stroke-width:2px
  click t_predicates "https://morrison-lab.github.io/mcs/chapters/predicates-quantifiers.html" "Open the notes" _blank
  click t_proof_direct "https://morrison-lab.github.io/mcs/chapters/direct-proof.html" "Open the notes" _blank
  click t_proof_contrapositive "https://morrison-lab.github.io/mcs/chapters/contrapositive-contradiction.html" "Open the notes" _blank
  click t_proof_contradiction "https://morrison-lab.github.io/mcs/chapters/contrapositive-contradiction.html" "Open the notes" _blank
  click t_sets "https://morrison-lab.github.io/mcs/chapters/sets.html" "Open the notes" _blank
  click t_set_proofs "https://morrison-lab.github.io/mcs/chapters/set-proofs.html" "Open the notes" _blank
```

# Definitions on this page

- [Definition 1 (Proposition, statement)](#def-proposition)
- [Definition 2 (Predicate)](#def-predicate)
- [Definition 3 (Logical connective)](#def-logical-connective)
- [Definition 4 (Not)](#def-not)
- [Definition 5 (And)](#def-and)
- [Definition 6 (Or)](#def-or)
- [Definition 7 (Truth table)](#def-truth-table)
- [Definition 8 (Implies)](#def-implies)
- [Definition 9 (Converse)](#def-converse)
- [Definition 10 (Sufficient condition)](#def-sufficient-condition)
- [Definition 11 (Necessary condition)](#def-necessary-condition)
- [Definition 12 (If and only if)](#def-iff)
- [Definition 13 (Necessary and sufficient condition)](#def-necessary-sufficient)

# References

Bazett, Trefor. n.d. *Discrete Math (Full Course: Sets, Logic, Proofs, Probability, Graph Theory, Etc)*. YouTube playlist. <https://www.youtube.com/playlist?list=PLHXZ9OQGMqxersk8fUxiUMSIx0DBqsKZS>.

Python Software Foundation. 2026. *The Python Language Reference, Section 6.17: Operator Precedence*. <https://docs.python.org/3/reference/expressions.html#operator-precedence>.

Sangha, Luvreet. 2024. *Discrete Math (Full Course), Math 51, Santa Clara University*. YouTube playlist. <https://www.youtube.com/playlist?list=PLShth7hrtLHOsT1pv0cvxP00rq1m6vETw>.

Wikipedia contributors. 2026a. *Collatz Conjecture — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Collatz_conjecture>.

Wikipedia contributors. 2026b. *Converse (Logic) — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Converse_(logic)>.

Wikipedia contributors. 2026c. *Logical Biconditional — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Logical_biconditional>.

Wikipedia contributors. 2026d. *Logical Conjunction — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Logical_conjunction>.

Wikipedia contributors. 2026e. *Logical Connective — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Logical_connective>.

Wikipedia contributors. 2026f. *Logical Disjunction — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Logical_disjunction>.

Wikipedia contributors. 2026g. *Material Conditional — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Material_conditional>.

Wikipedia contributors. 2026h. *Necessity and Sufficiency — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Necessity_and_sufficiency>.

Wikipedia contributors. 2026i. *Negation — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Negation>.

Wikipedia contributors. 2026j. *Predicate (Mathematical Logic) — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Predicate_(mathematical_logic)>.

Wikipedia contributors. 2026k. *Proposition — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Proposition>.

Wikipedia contributors. 2026l. *Truth Table — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/Truth_table>.

Back to top
