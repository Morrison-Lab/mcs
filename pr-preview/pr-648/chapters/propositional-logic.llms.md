# Propositional Logic

Code

- [Show All Code](javascript:void(0))

- [Hide All Code](javascript:void(0))

- 

  ------------------------------------------------------------------------

- [View Source](javascript:void(0))

Propositions, connectives, and conditionals

Published

Last modified: 2027-01-01 09:46:43 (PST)

> **NOTE:**
>
> Adapted from Kameron Decker Harris’s Fall 2026 lecture notes “Logic 1” and “Logic 2”, which are typed transcriptions of Scott Wehrwein’s Spring 2025 handwritten lecture notes. The examples of propositions, the truth tables to decode, the list of English phrasings of a conditional, and the “only if” example come from those notes. The sections follow the order of those notes, from the connectives to [conditionals](#def-implication), and then [biconditionals](#def-biconditional). The other exercises are new.

> **NOTE:**
>
> After this chapter, you can:
>
> - decide whether a sentence is a [proposition](#def-proposition);
> - find the [truth value](#def-truth-value) of a compound proposition built with [not](#def-not), [and](#def-and), and [or](#def-or);
> - build a [truth table](#def-truth-table) for a compound proposition;
> - state when a [conditional](#def-implication) is true, and form its [converse](#def-converse);
> - rewrite “only if”, “[sufficient](#def-sufficient-condition)”, and “[necessary](#def-necessary-condition)” phrasings as conditionals;
> - find the truth value of a [biconditional](#def-biconditional).

> **NOTE:**
>
> **Exercise 1 (Who gets in?)** A [web app](https://en.wikipedia.org/wiki/Web_application) decides who may edit a page with this line of [Python](https://en.wikipedia.org/wiki/Python_(programming_language)):
>
> ``` python
> if is_admin or is_owner and not is_locked:
>     allow_edit()
> ```
>
> Python’s [order of operations](https://en.wikipedia.org/wiki/Order_of_operations) evaluates `not` first, then `and`, then `or` [\[1\]](#ref-python_operator_precedence). A user is an administrator but not the page’s owner, and the user’s account is locked. Does this user get to edit the page?

> **NOTE:**
>
> *Solution 1*. Yes. For this user, `is_admin` is true, `is_owner` is false, and `is_locked` is true. Python groups the condition as `is_admin or (is_owner and (not is_locked))`. The part in parentheses is false, because `is_owner` is false. But `is_admin` is true, so the whole condition is true, and the locked administrator may edit.

> **NOTE:**
>
> *Remark 1* (The same pieces, grouped differently). A programmer who meant “an administrator or the owner, as long as the account is not locked” needed `(is_admin or is_owner) and not is_locked`, which is false for the user in [Exercise 1](#exr-python-access). That code and the exercise’s line of Python are built from the same three true-or-false pieces, or [propositions](#def-proposition). They differ only in how the pieces are grouped. [Propositional logic](#def-propositional-logic) names those pieces and the ways of combining them (see the [Logical connectives](#sec-connectives) section below). It computes the [truth value](#def-truth-value) of a combination from the truth values of its pieces, as a [truth table](#def-truth-table) lists them.

# 1 Propositions

> **NOTE:**
>
> **Exercise 2 (True, false, or neither?)** Which of these sentences and expressions are definitely true or definitely false?
>
> - Add 5 to both sides.
> - $42$
> - $42$ is an integer.
> - Adding 5 to both sides of $x - 5 = 37$ gives $x = 42$.

> **NOTE:**
>
> *Solution 2*.
>
> - “Add 5 to both sides” is an instruction, so it is neither true nor false.
> - “$42$” is a number, not a sentence, so it is neither true nor false.
> - “$42$ is an [integer](../chapters/sets.llms.md#def-integers)” is true.
> - “Adding 5 to both sides of $x - 5 = 37$ gives $x = 42$” is true.
>
> The last two sentences have a definite [truth value](#def-truth-value), so they are [propositions](#def-proposition).

> **NOTE:**
>
> **Exercise 3 (Four more sentences)** Which of these sentences are definitely true or definitely false?
>
> - What is the solution of $2x = 84$?
> - The solution of $2x = 84$ is $41$.
> - $42$ is not a number.
> - $x$ is a multiple of $8$.

> **NOTE:**
>
> *Solution 3*.
>
> - “What is the solution of $2x = 84$?” is a question, so it is neither true nor false.
> - “The solution of $2x = 84$ is $41$” is false, since the solution is $42$. A false sentence still has a definite [truth value](#def-truth-value), so it is a [proposition](#def-proposition).
> - “$42$ is not a number” is false, so it is a proposition too.
> - “$x$ is a multiple of $8$” is neither until we know $x$: it is true when $x = 16$ and false when $x = 3$. A sentence whose truth value depends on $x$ is a [predicate](#def-predicate).

> **NOTE:**
>
> **Definition 1 (Declarative sentence)**  
>
> A **declarative sentence** is a sentence that asserts that something is the case, rather than asking a question, giving a command, or making an exclamation [\[2\]](#ref-wiktionary_declarative), [\[3\]](#ref-wiktionary_sentence), [\[4\]](#ref-wikipedia_sentence_function).

> **NOTE:**
>
> **Example 1 (Declarative and nondeclarative sentences)**  
>
> - “$91 = 7 \cdot 13$” is a [declarative sentence](#def-declarative-sentence).
> - “$2 + 2 = 5$” is a declarative sentence too, although what it asserts is false.
> - “Does $7 \cdot 13$ equal $91$?” is a nondeclarative sentence: it asks a question.
> - “Multiply $7$ by $13$.” is a nondeclarative sentence: it gives a command.

> **NOTE:**
>
> **Definition 2 (Proposition, statement)** A **[proposition](https://en.wiktionary.org/wiki/proposition)**, or **[statement](https://en.wiktionary.org/wiki/statement)**, is a [declarative sentence](#def-declarative-sentence) that is either true or false [\[5\]](#ref-wikipedia_proposition).

> **NOTE:**
>
> **Definition 3 (Truth value)**  
>
> A **truth value** is one of the two values *true* and *false*. The truth value of a [proposition](#def-proposition) is the one of these two values that says whether the proposition is true or false [\[6\]](#ref-wiktionary_truth_value), [\[7\]](#ref-wikipedia_truth_value).

> **NOTE:**
>
> **Example 2 (Two propositions and their truth values)**  
>
> The [proposition](#def-proposition) “$42$ is an [integer](../chapters/sets.llms.md#def-integers)” has [truth value](#def-truth-value) *true*. The proposition “$42$ is not a number” has truth value *false*.

> **NOTE:**
>
> Trefor Bazett introduces statements that are either true or false in [Intro to Logical Statements](https://www.youtube.com/watch?v=q2eyZZK-OIk) (6 min) [\[8\]](#ref-bazettdiscrete).
>
> Luvreet Sangha defines a proposition in [1.1.1 Propositions](https://www.youtube.com/watch?v=rkfKyw-fBLY) (6 min) [\[9\]](#ref-sangha2024discrete).

> **NOTE:**
>
> **Example 3 (Propositions and a predicate)**  
>
> - “$2 + 3 = 5$” is a proposition, and it is true.
> - “$7$ is [even](../chapters/sets.llms.md#def-even-odd)” is a proposition, and it is false.
> - “$x > 2$” is a [predicate](#def-predicate), not a proposition on its own: it is true when $x = 3$ and false when $x = 1$, so it has no truth value until $x$ is given a value.

> **NOTE:**
>
> **Definition 4 (Predicate, open sentence, propositional function)**  
>
> A **predicate**, also called an **open sentence** or a **propositional function**, is a [declarative sentence](#def-declarative-sentence) $P(x)$ about a variable $x$ that becomes a [proposition](#def-proposition) whenever a value is substituted for $x$ [\[10\]](#ref-wiktionary_predicate), [\[11\]](#ref-wikipedia_predicate_mathematical_logic), [\[12\]](#ref-wikipedia_open_formula), [\[13\]](#ref-wiktionary_propositional_function), [\[14\]](#ref-wikipedia_propositional_function), [\[15, Sec. 2.1\]](#ref-hammack2018book).

> **NOTE:**
>
> **Example 4 (A predicate)** Let $P(x)$ be the predicate “$x > 2$”, for real numbers $x$.
>
> - $P(3)$ is the proposition “$3 > 2$”, which is true.
> - $P(1)$ is the proposition “$1 > 2$”, which is false.

> **NOTE:**
>
> **Example 5 (Halve it, or triple it and add 1)** Start with a positive integer $n$. If $n$ is even, replace it with $n / 2$; if $n$ is odd, replace it with $3n + 1$. Repeat. Starting from $n = 6$ gives $6, 3, 10, 5, 16, 8, 4, 2, 1$. The graph plots each value against its step number.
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

> **NOTE:**
>
> **Example 6 (A proposition whose truth value nobody knows)**  
>
> The *Collatz [conjecture](../chapters/direct-proof.llms.md#def-conjecture)* [\[16\]](#ref-wikipedia_collatz_conjecture) is the sentence “starting from any [positive integer](../chapters/sets.llms.md#def-positive-integer), the process of [Example 5](#exm-collatz-process) reaches 1 after [finitely many](../chapters/cardinality.llms.md#def-finite-set) steps”. It is a [proposition](#def-proposition), because it is either true or false, but nobody has yet proved which. A proposition needs a definite [truth value](#def-truth-value), not a known one.

# 2 Logical connectives

> **NOTE:**
>
> **Exercise 4 (Reading the symbol** $\land$) For every combination of [truth values](#def-truth-value) (T for true, F for false) of [propositions](#def-proposition) $P$ and $Q$, a table shows the truth value of $P \land Q$.
>
> | $P$ | $Q$ | $P \land Q$ |
> |:---:|:---:|:-----------:|
> |  T  |  T  |      T      |
> |  T  |  F  |      F      |
> |  F  |  T  |      F      |
> |  F  |  F  |      F      |
>
> Describe in words when $P \land Q$ is true.

> **NOTE:**
>
> *Solution 4*. $P \land Q$ is true only in the first row, where $P$ and $Q$ are both true. It reads “$P$ and $Q$”.

> **NOTE:**
>
> **Exercise 5 (Reading the symbol** $\lor$) A second table shows the [truth value](#def-truth-value) of another [proposition](#def-proposition) built from $P$ and $Q$.
>
> | $P$ | $Q$ | $P \lor Q$ |
> |:---:|:---:|:----------:|
> |  T  |  T  |     T      |
> |  T  |  F  |     T      |
> |  F  |  T  |     T      |
> |  F  |  F  |     F      |
>
> Describe in words when $P \lor Q$ is true.

> **NOTE:**
>
> *Solution 5*. $P \lor Q$ is false only in the last row, where $P$ and $Q$ are both false, so it is true when at least one of them is true. It reads “$P$ or $Q$”. It is true in the first row too, where both are true.

> **NOTE:**
>
> **Exercise 6 (Reading the symbol** $\neg$) A third table shows the [truth value](#def-truth-value) of a [proposition](#def-proposition) built from $P$ alone.
>
> | $P$ | $\neg P$ |
> |:---:|:--------:|
> |  T  |    F     |
> |  F  |    T     |
>
> Describe in words when $\neg P$ is true.

> **NOTE:**
>
> *Solution 6*. $\neg P$ is true when $P$ is false, and false when $P$ is true: it has the opposite [truth value](#def-truth-value) to $P$. It reads “not $P$”.

> **NOTE:**
>
> **Definition 5 (Logical connective)**  
>
> A **logical connective** is an [operation](../chapters/functions.llms.md#def-operation) on [propositions](#def-proposition): it takes one or two propositions $P$ and $Q$ and gives a new proposition, whose [truth value](#def-truth-value) depends only on the truth values of $P$ and $Q$ [\[17\]](#ref-wiktionary_logical_connective), [\[18\]](#ref-wikipedia_logical_connective). These notes use five, each defined next: not, and, or, implies, and if and only if.

> **NOTE:**
>
> **Definition 6 (Not)**  
>
> **Not** is the [logical connective](#def-logical-connective) that builds from a [proposition](#def-proposition) $P$ the proposition $\neg P$ (“not $P$”), which is true when $P$ is false, and false when $P$ is true [\[19\]](#ref-wiktionary_not), [\[20\]](#ref-wikipedia_negation). Some textbooks use $\sim P$ instead.

> **NOTE:**
>
> **Example 7 (Negating a true and a false proposition)** Let $P$ be “$5 > 3$”, which is true, and let $Q$ be “$2 > 3$”, which is false.
>
> - $\neg P$, “it is not true that $5 > 3$”, is false, because $P$ is true.
> - $\neg Q$, “it is not true that $2 > 3$”, is true, because $Q$ is false.

> **NOTE:**
>
> **Definition 7 (And)**  
>
> **And** is the [logical connective](#def-logical-connective) that builds from [propositions](#def-proposition) $P$ and $Q$ the proposition $P \land Q$ (“$P$ and $Q$”), which is true when $P$ and $Q$ are both true, and false otherwise [\[21\]](#ref-wikipedia_logical_conjunction).

> **NOTE:**
>
> **Example 8 (Two propositions joined by “and”)** Let $P$ be “$3 < 5$”, which is true, let $Q$ be “$5 < 4$”, which is false, and let $R$ be “$5 < 7$”, which is true.
>
> - $P \land R$ is true, because $P$ and $R$ are both true.
> - $P \land Q$ is false, because $Q$ is false.

> **NOTE:**
>
> **Definition 8 (Or)**  
>
> **Or** is the [logical connective](#def-logical-connective) that builds from [propositions](#def-proposition) $P$ and $Q$ the proposition $P \lor Q$ (“$P$ or $Q$”), which is true when at least one of $P$ and $Q$ is true, and false when both are false [\[22\]](#ref-wikipedia_logical_disjunction).

> **NOTE:**
>
> **Example 9 (Two propositions joined by “or”)** Let $P$ be “$3 < 2$”, which is false, let $Q$ be “$5 < 7$”, which is true, and let $R$ be “$5 < 4$”, which is false.
>
> - $P \lor Q$ is true, because $Q$ is true.
> - $P \lor R$ is false, because $P$ and $R$ are both false.

> **NOTE:**
>
> *Remark 2* (Connectives in programming languages). Programming languages spell the [connectives](#def-logical-connective) “not”, “and”, and “or” as words or symbols: Racket writes `(not p)`, `(and p q)`, and `(or p q)`, and Java and C write `!p`, `p && q`, and `p || q`.

> **NOTE:**
>
> *Remark 3* (The inclusive “or”). In everyday English, “soup or salad” often means one but not both. The logical [“or”](#def-or) always allows both, as the first row of the table for $P \lor Q$ in [Exercise 5](#exr-decode-or) shows.

> **NOTE:**
>
> **Example 10 (Truth values of connectives)** Let $P$ be “$2 + 3 = 5$”, which is true, and let $Q$ be “$7$ is [even](../chapters/sets.llms.md#def-even-odd)”, which is false.
>
> - $\neg Q$, “$7$ is not even”, is true, because $Q$ is false.
> - $P \land Q$ is false, because $Q$ is false.
> - $P \lor Q$ is true, because $P$ is true.
> - $P \Rightarrow Q$ is false, because $P$ is true and $Q$ is false.
> - $Q \Rightarrow P$ is true, because $Q$ is false.
> - $P \Leftrightarrow Q$ is false, because $P$ and $Q$ have different truth values.

> **NOTE:**
>
> Trefor Bazett builds the truth tables of not, and, and or in [Intro to Truth Tables](https://www.youtube.com/watch?v=7mulE-zramc) (6 min) [\[8\]](#ref-bazettdiscrete).
>
> Luvreet Sangha defines negation, conjunction and disjunction in [1.1.2 Negation, Conjunction, Disjunction](https://www.youtube.com/watch?v=1yl4roytEFs) (11 min) [\[9\]](#ref-sangha2024discrete).

> **NOTE:**
>
> **Definition 9 (Propositional logic)**  
>
> **Propositional logic** is the study of [propositions](#def-proposition) built from basic propositions $P, Q, R, \ldots$ using only the [logical connectives](#def-logical-connective). It studies how the [truth value](#def-truth-value) of such a proposition depends on the truth values of the basic propositions, not on what the basic propositions say [\[23\]](#ref-wiktionary_propositional_logic), [\[24\]](#ref-wikipedia_propositional_calculus).

> **NOTE:**
>
> **Example 11 (An access rule, and a statement about every integer)**  
>
> Let $A$ be “the user is an administrator”, $O$ be “the user is the owner”, and $L$ be “the account is locked”. If $A$ and $L$ are true and $O$ is false, then the corrected access rule from [Remark 1](#rem-python-grouping), $(A \lor O) \land \neg L$, is false. Put any other three [propositions](#def-proposition) with the same [truth values](#def-truth-value) in place of $A$, $O$, and $L$, and the rule is still false.
>
> In contrast, “$n^2 \ge 0$ for every [integer](../chapters/sets.llms.md#def-integers) $n$” is not built from simpler propositions with [connectives](#def-logical-connective). [Propositional logic](#def-propositional-logic) treats it as one basic proposition.

## 2.1 Evaluating compound propositions

> **NOTE:**
>
> **Exercise 7 (Evaluate a compound proposition)** Suppose $P$ is true, $Q$ is false, and $R$ is false. Is $(\neg P \lor Q) \land \neg R$ true or false?

> **NOTE:**
>
> *Solution 7*. Substitute the truth values, then evaluate from the innermost parentheses outward:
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
> **Exercise 8 (Evaluate another compound proposition)** With the same truth values as [Exercise 7](#exr-evaluate-or-and) ($P$ true, $Q$ false, $R$ false), is $\neg (P \land Q) \lor R$ true or false?

> **NOTE:**
>
> *Solution 8*. $$\begin{aligned}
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
> **Exercise 9 (How many cases?)** [Exercise 8](#exr-evaluate-not-and) found the truth value of $\neg (P \land Q) \lor R$ for one choice of truth values of $P$, $Q$ and $R$. How many different choices are there?

> **NOTE:**
>
> *Solution 9*. Each of $P$, $Q$ and $R$ is either true or false, independently of the other two, so there are $2 \times 2 \times 2 = 2^3 = 8$ choices. With $n$ propositions there are $2^n$.

> **NOTE:**
>
> **Definition 10 (Truth table)**  
>
> A **truth table** for a [proposition](#def-proposition) built from [propositions](#def-proposition) $P_1, \ldots, P_n$ with [logical connectives](#def-logical-connective) is a table that has one row for each of the $2^n$ combinations of [truth values](#def-truth-value) of $P_1, \ldots, P_n$, and gives the truth value of the proposition in each row [\[25\]](#ref-wiktionary_truth_table), [\[26\]](#ref-wikipedia_truth_table).

> **NOTE:**
>
> **Example 12 (A truth table for** $P \Rightarrow Q$) The [proposition](#def-proposition) $P \Rightarrow Q$ is built from two [propositions](#def-proposition), so its [truth table](#def-truth-table) has $2^2 = 4$ rows. By the definition of [implies](#def-implies), $P \Rightarrow Q$ is false only in the row where $P$ is true and $Q$ is false:
>
> | $P$ | $Q$ | $P \Rightarrow Q$ |
> |:---:|:---:|:-----------------:|
> |  T  |  T  |         T         |
> |  T  |  F  |         F         |
> |  F  |  T  |         T         |
> |  F  |  F  |         T         |

> **NOTE:**
>
> **Exercise 10 (Counting true rows)**  
>
> The [truth table](#def-truth-table) of $(P \lor Q) \land R$ has $8$ rows.
>
> In how many of them is $(P \lor Q) \land R$ true?
>
> 1.  $2$
> 2.  $3$
> 3.  $6$
> 4.  $7$

> **NOTE:**
>
> *Solution 10*. (b). $R$ must be true, and $P \lor Q$ must be true. $P \lor Q$ is true in $3$ of the $4$ rows where $R$ is true: all but the one where $P$ and $Q$ are both false.
>
> - Choice (a) misses the row where $P$ and $Q$ are both true, as if “or” meant “exactly one”.
> - Choice (c) counts the rows where $P \lor Q$ is true and ignores $R$.
> - Choice (d) counts the rows where at least one of $P$, $Q$, and $R$ is true.

> **NOTE:**
>
> **Exercise 11 (A truth table with three propositions)** Make a truth table ([Definition 10](#def-truth-table)) for $\neg (P \land Q) \lor R$.
>
> > **TIP:**
> >
> > Add columns for the pieces, $P \land Q$ and $\neg (P \land Q)$, before the last column.

> **NOTE:**
>
> *Solution 11*.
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

> **NOTE:**
>
> *Remark 4* (The one false row). The [proposition](#def-proposition) of [Exercise 11](#exr-truth-table-not-and) is false in only one row of its table: $P$ and $Q$ true, and $R$ false. The fourth row of the table, with $P$ true and the other two false, is the case in [Exercise 8](#exr-evaluate-not-and).

# 3 Conditionals

Many claims in math begin with “if”. Before we define that form, we ask when an everyday “if” sentence turns out to be false.

> **NOTE:**
>
> **Exercise 12 (Four cards and a rule)** Each of these four cards has a letter on one side and a number on the other. You see one side of each:
>
> > **E**   **K**   **4**   **7**
>
> Someone claims that these cards follow a rule:
>
> > If a card has a vowel on one side, then it has an [even](../chapters/sets.llms.md#def-even-odd) number on the other side.
>
> You want to find out whether the claim is true by turning over as few cards as you can. You must choose the cards before you turn any of them over.
>
> Which cards must you turn over?

> **NOTE:**
>
> *Solution 12*. Turn over E and $7$. Only a card with a vowel and an [odd](../chapters/sets.llms.md#def-even-odd) number breaks the rule. E is a vowel, so the number behind it could be odd. $7$ is odd, so the letter behind it could be a vowel.
>
> The card that shows K cannot break the rule, because K is not a vowel. The card that shows $4$ cannot break it either, because $4$ is even: the rule does not say that a card with an even number has a vowel. Choosing E and $4$ is a common mistake, which reads the rule as if it also said that every card with an even number has a vowel.
>
> Peter Wason wrote this kind of puzzle in 1966, and fewer than 1 in 10 of the people in his study solved it [\[27\]](#ref-wikipedia_wason_selection_task).

> **NOTE:**
>
> **Exercise 13 (When is a promise broken?)** A parent tells a child, “If you clean your room, then you get dessert.” In which of these four situations did the parent break the promise?
>
> | Room cleaned? | Dessert? |
> |:-------------:|:--------:|
> |      yes      |   yes    |
> |      yes      |    no    |
> |      no       |   yes    |
> |      no       |    no    |

> **NOTE:**
>
> *Solution 13*. Only in the second row: the child cleaned the room and got no dessert.
>
> When the room was not cleaned, the promise says nothing about dessert, so the parent kept it whether or not dessert came.
>
> Writing $P$ for “you clean your room” and $Q$ for “you get dessert”, the promise “if $P$, then $Q$” is false only when $P$ is true and $Q$ is false.

Only one of the four situations breaks the promise. We now make that the rule for every “if, then” sentence.

> **NOTE:**
>
> **Definition 11 (Implies)**  
>
> **Implies** is the [logical connective](#def-logical-connective) that builds from [propositions](#def-proposition) $P$ and $Q$ the proposition $P \Rightarrow Q$ (“if $P$, then $Q$”, or “$P$ implies $Q$”), which is false when $P$ is true and $Q$ is false, and true otherwise [\[28\]](#ref-wiktionary_implies), [\[29\]](#ref-wikipedia_material_conditional). Many textbooks use $P \rightarrow Q$ instead.

[“Implies”](#def-implies) names the [connective](#def-logical-connective). We also need a name for the whole sentence that it builds.

> **NOTE:**
>
> **Definition 12 (Implication, conditional)**  
>
> An **implication**, also called a **conditional**, is a [proposition](#def-proposition) of the form $P \Rightarrow Q$, where $P$ and $Q$ are propositions or [predicates](#def-predicate) [\[30\]](#ref-wiktionary_implication), [\[31\]](#ref-wiktionary_conditional). The [logical connective](#def-logical-connective) [“implies”](#def-implies) builds it from them.

> **NOTE:**
>
> Trefor Bazett explains when an if-then statement is true in [Conditional Statements: if p then q](https://www.youtube.com/watch?v=F3544ZyO-eU) (7 min) [\[8\]](#ref-bazettdiscrete).
>
> Trefor Bazett explains why a conditional with a false hypothesis is true in [Vacuously True Statements](https://www.youtube.com/watch?v=AQ0f4rsbsrQ) (2 min) [\[8\]](#ref-bazettdiscrete).
>
> Luvreet Sangha defines the conditional and the biconditional in [1.1.3 Conditional and Biconditional](https://www.youtube.com/watch?v=1NeFXnIHBC4) (11 min) [\[9\]](#ref-sangha2024discrete).

An [implication](#def-implication) has two parts. They play different roles, so each one gets a name.

> **NOTE:**
>
> **Definition 13 (Premise of an implication, hypothesis, antecedent)**  
>
> The **premise** of an [implication](#def-implication) $P \Rightarrow Q$, also called the **hypothesis** or the **antecedent**, is the [proposition](#def-proposition) or [predicate](#def-predicate) $P$ [\[32\]](#ref-wiktionary_hypothesis), [\[33\]](#ref-wiktionary_antecedent), [\[34\]](#ref-wikipedia_antecedent_logic), [\[35\]](#ref-wikipedia_hypothesis).

> **NOTE:**
>
> **Definition 14 (Conclusion of an implication, consequent)**  
>
> The **conclusion** of an [implication](#def-implication) $P \Rightarrow Q$, also called the **consequent**, is the [proposition](#def-proposition) or [predicate](#def-predicate) $Q$ [\[36\]](#ref-wiktionary_consequent), [\[37\]](#ref-wikipedia_consequent).

With both parts named, we can find the truth value of an “if, then” sentence by checking one part at a time.

> **NOTE:**
>
> **Example 13 (Implications with a true and a false premise)**  
>
> By the definition of [implies](#def-implies), the truth value of each [implication](#def-implication) depends only on whether its [premise](#def-implication-premise) and its [conclusion](#def-implication-conclusion) are true:
>
> - $(3 > 2) \Rightarrow (3 > 1)$ is true: the premise $3 > 2$ is true and the conclusion $3 > 1$ is true.
> - $(3 > 2) \Rightarrow (3 > 4)$ is false: the premise $3 > 2$ is true, but the conclusion $3 > 4$ is false.
> - $(3 > 4) \Rightarrow (3 > 5)$ is true: the premise $3 > 4$ is false, so the implication is true whatever the conclusion.

What does the definition of [implies](#def-implies) say when the [premise](#def-implication-premise) is false? [Exercise 14](#exr-false-premise) and [Exercise 15](#exr-false-premise-true-conclusion) practice that case.

> **NOTE:**
>
> **Exercise 14 (A false premise)** Is this proposition true or false?
>
> > If $7$ is even, then $7$ is divisible by $4$.

> **NOTE:**
>
> *Solution 14*. The proposition is true. The premise “$7$ is even” is false, so the [implication](#def-implication) is true whatever its conclusion says. Here the conclusion, “$7$ is divisible by $4$”, is false too, and that does not matter.

> **NOTE:**
>
> **Exercise 15 (A false premise with a true conclusion)** Is this proposition true or false?
>
> > If $7$ is even, then $7$ is odd.

> **NOTE:**
>
> *Solution 15*. The proposition is true. The premise “$7$ is even” is false, so the [implication](#def-implication) is true whatever its conclusion says. Here the conclusion, “$7$ is odd”, is true, and that does not matter either: the answer is the same as in [Exercise 14](#exr-false-premise), whose conclusion is false.

[Exercise 14](#exr-false-premise) and [Exercise 15](#exr-false-premise-true-conclusion) have the same false [premise](#def-implication-premise), and that settles both answers. It is [vacuous truth](../chapters/sets.llms.md#def-vacuous-truth) again, now for one [implication](#def-implication).

> **NOTE:**
>
> **Definition 15 (Vacuously true implication)**  
>
> An [implication](#def-implication) is **vacuously true** when its [premise](#def-implication-premise) is false [\[38\]](#ref-wiktionary_vacuous_truth), [\[39\]](#ref-wikipedia_vacuous_truth).

> **NOTE:**
>
> **Example 14 (Two vacuously true implications about 7)**  
>
> The [implications](#def-implication) in [Exercise 14](#exr-false-premise) and [Exercise 15](#exr-false-premise-true-conclusion) are both [vacuously true](#def-vacuously-true-implication), because their shared [premise](#def-implication-premise), “$7$ is even”, is false. “If $7$ is less than $8$, then $7$ is less than $9$” is true but not vacuously true, because its premise is true.

> **NOTE:**
>
> *Remark 5* (Reading an implication). A [vacuously true implication](#def-vacuously-true-implication) can sound strange. Three habits help:
>
> - Apply the definition ([Definition 11](#def-implies)) rather than intuition about the sentence.
> - Read $P \Rightarrow Q$ as a promise, as in [Exercise 13](#exr-broken-promise).
> - Look at the cases where $P$ is true; they are the only cases where $P \Rightarrow Q$ can be false.

So far, both parts of each [implication](#def-implication) were [propositions](#def-proposition). In math, the parts often contain a variable, so we need to say when such an implication is true.

> **NOTE:**
>
> **Definition 16 (Implication between predicates)**  
>
> For [predicates](#def-predicate) $P(x)$ and $Q(x)$ about a variable $x$, the **implication between predicates** $P(x) \Rightarrow Q(x)$ is the [proposition](#def-proposition) that is false when at least one value of $x$ makes $P(x)$ true and $Q(x)$ false, and true otherwise [\[15, Sec. 2.8\]](#ref-hammack2018book). When a [quantifier](../chapters/predicates-quantifiers.llms.md#def-quantifier) is written in front, as in $\exists x, (P(x) \Rightarrow Q(x))$, the quantifier says which values of $x$ count, and $P(x) \Rightarrow Q(x)$ has the truth value that [“implies”](#def-implies) gives it at each one.

> **NOTE:**
>
> **Example 15 (Implications about a variable)**  
>
> Let $x$ be a [real number](../chapters/sets.llms.md#def-real-numbers). Each item is an [implication between predicates](#def-implication-predicates) about $x$:
>
> - $(x > 2) \Rightarrow (x > 1)$ is true: every number greater than $2$ is also greater than $1$, so no value of $x$ makes the [premise](#def-implication-premise) true and the [conclusion](#def-implication-conclusion) false.
> - $(x > 4) \Rightarrow (x > 5)$ is false: at $x = 4.5$, the premise $4.5 > 4$ is true, but the conclusion $4.5 > 5$ is false.

## 3.1 The converse

> **NOTE:**
>
> **Exercise 16 (Reverse an implication)** For all real numbers $x$ and $y$, “if $x = y$, then $x^2 = y^2$” is true. Is “if $x^2 = y^2$, then $x = y$” also true for all real numbers $x$ and $y$?

> **NOTE:**
>
> *Solution 16*. No. Take $x = 1$ and $y = -1$. Then $x^2 = 1 = y^2$, so the premise is true, but $x \ne y$, so the conclusion is false.
>
> Swapping the premise and the conclusion of a true implication can give a false one.

> **NOTE:**
>
> **Definition 17 (Converse)** The **[converse](https://en.wiktionary.org/wiki/converse)** [\[40\]](#ref-wikipedia_converse_logic) of the [proposition](#def-proposition) [“if](#def-implies) $P$, then $Q$” is the proposition “if $Q$, then $P$”.

> **NOTE:**
>
> Trefor Bazett forms the converse and the inverse of a conditional in [The converse and inverse of a conditional statement](https://www.youtube.com/watch?v=BNhp6LXncI0) (5 min) [\[8\]](#ref-bazettdiscrete).

> **NOTE:**
>
> **Example 16 (Every multiple of** $4$ is even)  
>
> For an [integer](../chapters/sets.llms.md#def-integers) $n$, call $n$ a multiple of $4$ if $n = 4k$ for some integer $k$. “If $n$ is a multiple of $4$, then $n$ is even” is true:
>
> $$\begin{aligned}
> n &= 4k \\
> &= 2 \cdot(2k).
> \end{aligned}
> \tag{1}$$
>
> Since $2k$ is an integer, $n$ is even.

> **NOTE:**
>
> **Example 17 (A true proposition with a false converse)**  
>
> For an [integer](../chapters/sets.llms.md#def-integers) $n$, “if $n$ is a multiple of $4$, then $n$ is even” is true, as [Example 16](#exm-multiple-of-four) shows. Its [converse](#def-converse), “if $n$ is even, then $n$ is a multiple of $4$”, is false. The integer $n = 2$ is a [counterexample](../chapters/predicates-quantifiers.llms.md#def-counterexample): $2$ is even, but $2 = 4k$ only for $k = \frac{1}{2}$, which is not an integer.
>
> So a [proposition](#def-proposition) can be true while its converse is false.

## 3.2 Conditionals in English

> **NOTE:**
>
> **Exercise 17 (“Only if”)** Rewrite “I go to class only if I am healthy” in the form “if $P$, then $Q$”.

> **NOTE:**
>
> *Solution 17*. “If I go to class, then I am healthy.”
>
> The sentence says that going to class requires being healthy, so whenever I go to class, I am healthy. It does not say “if I am healthy, then I go to class”; that is its converse ([Definition 17](#def-converse)), and a healthy person may still skip class.
>
> In general, “$P$ only if $Q$” means $P \Rightarrow Q$.

> **NOTE:**
>
> **Exercise 18 (The laser cutter)**  
>
> A workshop has this rule:
>
> > You may use the laser cutter only if you have passed the safety course.
>
> Let $L$ be “you may use the laser cutter” and let $S$ be “you have passed the safety course”.
>
> Which says the same as the rule?
>
> 1.  $S \Rightarrow L$
> 2.  $\neg L \Rightarrow \neg S$
> 3.  $L \Rightarrow S$
> 4.  $L \land S$

> **NOTE:**
>
> *Solution 18*. (c). The rule is broken only when someone may use the cutter and has not passed the course, which is the one case where $L \Rightarrow S$ is false.
>
> - Choice (a) is the [converse](#def-converse). It promises the cutter to everyone who passes, and the rule does not: the workshop may ask for more, such as a fee.
> - Choice (b) makes that same promise in other words: it is false only when someone has passed the course and may not use the cutter.
> - Choice (d) says that you have passed and may use the cutter, but the rule holds for people who have done neither.

> **NOTE:**
>
> *Remark 6* (English phrasings of $P \Rightarrow Q$). Each of these sentences means $P \Rightarrow Q$:
>
> - If $P$, then $Q$.
> - $Q$ if $P$.
> - $Q$ whenever $P$.
> - $Q$, provided that $P$.
> - Whenever $P$, then also $Q$.

> **NOTE:**
>
> *Remark 7* (More English phrasings of $P \Rightarrow Q$). Each of these sentences also means $P \Rightarrow Q$:
>
> - $P$ is a [sufficient condition](#def-sufficient-condition) for $Q$.
> - For $Q$, it is [sufficient](#def-sufficient-condition) that $P$.
> - $Q$ is a [necessary condition](#def-necessary-condition) for $P$.
> - For $P$, it is [necessary](#def-necessary-condition) that $Q$.
> - $P$ only if $Q$.

> **NOTE:**
>
> *Remark 8* (“If” says more in English than $\Rightarrow$ says). In everyday English, “if $P$, then $Q$” suggests that $P$ is a reason for $Q$ [\[41, Sec. 2.4\]](#ref-fleck2013building). The [connective](#def-logical-connective) [“implies”](#def-implies) makes no such claim: only the truth values of $P$ and $Q$ matter. So an [implication](#def-implication) can be true, because its [premise](#def-implication-premise) is false or its [conclusion](#def-implication-conclusion) is true, and still sound wrong in English. Partly because of such cases, recent work in formal semantics and the philosophy of language generally does not use $\Rightarrow$ to explain the English “if” [\[29\]](#ref-wikipedia_material_conditional). In these notes, “if $P$, then $Q$” always means $P \Rightarrow Q$.

> **NOTE:**
>
> **Definition 18 (Paradox of material implication)**  
>
> A **paradox of material implication** is a true [implication](#def-implication) that seems false when it is translated into English with “if” [\[42\]](#ref-wikipedia_paradoxes_material_implication).

> **NOTE:**
>
> **Example 18 (True implications that sound false in English)**  
>
> Both of these sentences are [paradoxes of material implication](#def-paradox-material-implication). English speakers usually reject them [\[29\]](#ref-wikipedia_material_conditional), but each is true as an [implication](#def-implication):
>
> - “If 8 is [odd](../chapters/sets.llms.md#def-odd), then 3 is [prime](../chapters/divisibility.llms.md#def-prime)” is [vacuously true](#def-vacuously-true-implication) because its [premise](#def-implication-premise) is false.
> - “If I have a penny in my pocket, then Paris is in France” is true because its [conclusion](#def-implication-conclusion) is true, whether or not I have a penny.

> **NOTE:**
>
> *Remark 9* (A rule is not broken while its premise is false). The definition of [“implies”](#def-implies) suits rules, such as “if the alarm rings, then the door unlocks”. A system that is built to follow this rule still follows it while the alarm is silent. So the [implication](#def-implication) should count as true when its [premise](#def-implication-premise) is false [\[43, Sec. 3.1.2\]](#ref-lehman2015mathematics).

> **NOTE:**
>
> **Definition 19 (Sufficient condition)** When the [proposition](#def-proposition) [“if](#def-implies) $P$, then $Q$” is true, $P$ is a **[sufficient condition](https://en.wiktionary.org/wiki/sufficient_condition)** [\[44\]](#ref-wikipedia_necessity_and_sufficiency) for $Q$.

> **NOTE:**
>
> **Example 19 (A sufficient condition)** For a real number $x$, “if $x > 5$, then $x > 2$” is true, because a number greater than $5$ is greater than $2$. So $x > 5$ is a sufficient condition for $x > 2$: knowing that $x = 6$ satisfies $x > 5$ is enough to conclude that $6 > 2$.

> **NOTE:**
>
> **Definition 20 (Necessary condition)** When the [proposition](#def-proposition) [“if](#def-implies) $P$, then $Q$” is true, $Q$ is a **[necessary condition](https://en.wiktionary.org/wiki/necessary_condition)** [\[44\]](#ref-wikipedia_necessity_and_sufficiency) for $P$.

> **NOTE:**
>
> **Example 20 (A necessary condition)** For an integer $n$, “if $n$ is a multiple of $6$, then $n$ is a multiple of $3$” is true, because $6k = 3 \cdot(2k)$ for every integer $k$. So being a multiple of $3$ is a necessary condition for being a multiple of $6$: $12 = 6 \cdot 2$ is a multiple of $6$, and it is also a multiple of $3$, since $12 = 3 \cdot 4$.

# 4 Biconditionals

> **NOTE:**
>
> **Exercise 19 (Split “if and only if”)** “$P$ if and only if $Q$” combines “$P$ if $Q$” and “$P$ only if $Q$”. Write each of the two halves as an implication.

> **NOTE:**
>
> *Solution 19*.
>
> - “$P$ if $Q$” is $Q \Rightarrow P$ ([Remark 6](#rem-conditional-phrasings)).
> - “$P$ only if $Q$” is $P \Rightarrow Q$ ([Solution 17](#sol-only-if)).
>
> So “$P$ if and only if $Q$” says that $P \Rightarrow Q$ and $Q \Rightarrow P$ are both true.

> **NOTE:**
>
> **Definition 21 (If and only if, iff)**  
>
> **If and only if**, also called **iff**, is the [logical connective](#def-logical-connective) that builds from [propositions](#def-proposition) $P$ and $Q$ the proposition $P \Leftrightarrow Q$ (“$P$ if and only if $Q$”), which is true when $P$ and $Q$ have the same truth value, and false otherwise [\[45\]](#ref-wiktionary_if_and_only_if), [\[46\]](#ref-wiktionary_iff), [\[47\]](#ref-wikipedia_logical_biconditional). Many textbooks use $P \leftrightarrow Q$ instead.

> **NOTE:**
>
> **Definition 22 (Biconditional)**  
>
> A **biconditional** is a [proposition](#def-proposition) of the form $P \Leftrightarrow Q$, where $P$ and $Q$ are propositions [\[48\]](#ref-wiktionary_biconditional). The [logical connective](#def-logical-connective) [“if and only if”](#def-iff) builds it from them.

> **NOTE:**
>
> Trefor Bazett explains if and only if in [Biconditional Statements](https://www.youtube.com/watch?v=oHijygNdx_8) (3 min) [\[8\]](#ref-bazettdiscrete).

> **NOTE:**
>
> **Example 21 (“If and only if” with equal and different truth values)**  
>
> By the definition of [if and only if](#def-iff), the truth value of each [biconditional](#def-biconditional) depends only on whether its two sides have the same truth value:
>
> - $(4 > 2) \Leftrightarrow (4 > 3)$ is true: both sides are true.
> - $(4 > 3) \Leftrightarrow (4 > 5)$ is false: $4 > 3$ is true, but $4 > 5$ is false.
> - $(4 > 5) \Leftrightarrow (4 > 6)$ is true: both sides are false.

> **NOTE:**
>
> **Definition 23 (Necessary and sufficient condition)** When both “if $P$, then $Q$” and its converse ([Definition 17](#def-converse)) are true, $P$ is a **[necessary and sufficient condition](https://en.wikipedia.org/wiki/Necessary_and_sufficient_condition)** [\[44\]](#ref-wikipedia_necessity_and_sufficiency) for $Q$ ([Definition 19](#def-sufficient-condition), [Definition 20](#def-necessary-condition)), written “$P$ if and only if $Q$”.

> **NOTE:**
>
> Trefor Bazett translates necessary and sufficient into conditionals in [Necessary and Sufficient Conditions](https://www.youtube.com/watch?v=KCMGWRoPuMY) (8 min) [\[8\]](#ref-bazettdiscrete).

> **NOTE:**
>
> **Example 22 (Necessary but not sufficient)**  
>
> By [Example 16](#exm-multiple-of-four), “if $n$ is a multiple of $4$, then $n$ is even” is true, so:
>
> - being a multiple of $4$ is a [sufficient condition](#def-sufficient-condition) for $n$ to be even;
> - being even is a [necessary condition](#def-necessary-condition) for $n$ to be a multiple of $4$.
>
> Being even is not a sufficient condition for being a multiple of $4$: $n = 2$ is even, but not a multiple of $4$.

> **NOTE:**
>
> **Exercise 20 (Check a biconditional)** Replacing $n$ by $6$, by $4$, and by $5$ in “$n$ is [even](../chapters/sets.llms.md#def-even-odd) [if and only if](#def-iff) $n$ is [divisible](../chapters/divisibility.llms.md#def-divides) by $3$” gives three [biconditionals](#def-biconditional) with no variable.
>
> Which of the three biconditionals are true?

> **NOTE:**
>
> *Solution 20*.
>
> | $n$ | $n$ is even | $n$ is divisible by $3$ | biconditional |
> |:---:|:-----------:|:-----------------------:|:-------------:|
> | $6$ |      T      |            T            |       T       |
> | $4$ |      T      |            F            |       F       |
> | $5$ |      F      |            F            |       T       |
>
> By [Definition 21](#def-iff), the biconditional is true exactly when its two sides have the same truth value. When $n = 5$, both sides are false, so the biconditional is true.

> **NOTE:**
>
> **Definition 24 (Biconditional between predicates)**  
>
> For [predicates](#def-predicate) $P(x)$ and $Q(x)$ about a variable $x$, the **biconditional between predicates** $P(x) \Leftrightarrow Q(x)$ is the [proposition](#def-proposition) that is false when at least one value of $x$ gives $P(x)$ and $Q(x)$ different truth values, and true otherwise [\[15, Secs. 2.4, 2.8\]](#ref-hammack2018book).

> **NOTE:**
>
> **Example 23 (Biconditionals about a variable)**  
>
> Let $x$ be a [real number](../chapters/sets.llms.md#def-real-numbers). Each item is a [biconditional between predicates](#def-biconditional-predicates) about $x$:
>
> - $(x > 2) \Leftrightarrow (x - 2 > 0)$ is true: subtracting $2$ from both sides turns the left side into the right side, and adding $2$ turns it back, so no value of $x$ gives the two sides different truth values.
> - $(x > 1) \Leftrightarrow (x > 2)$ is false: at $x = 1.5$, the left side $1.5 > 1$ is true, but the right side $1.5 > 2$ is false. The two sides agree at $x = 4$, but one exception is enough.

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
> - Michael Genesereth’s [*Introduction to Logic*](https://www.coursera.org/learn/logic-introduction), an online course from Stanford on Coursera, covers [propositional logic](#def-propositional-logic) and then relational logic. Its [introductory video](https://www.youtube.com/watch?v=vk4xLZv1V2w) describes what the course covers.
> - Miller’s [*Discrete Mathematics for Computer Science*](https://icsatkcc.github.io/DM4CS/dm4cs.html), a free book that remixes Levasseur and Doerr’s [*Applied Discrete Structures*](https://discretemath.org/) with other open texts, covers [propositions](#def-proposition), [truth tables](https://icsatkcc.github.io/DM4CS/section4_2-truth-tables.html), equivalence, and the [laws of logic](https://icsatkcc.github.io/DM4CS/section4_4-logic-laws.html) in Sections 4.1 to 4.4.

> **NOTE:**
>
> - **After this:** [CSCI 405](https://web4u.banner.wwu.edu/pls/wwis/bwckctlg.p_disp_course_detail?cat_term_in=202710&subj_code_in=CSCI&crse_numb_in=405), [CSCI 402](https://web4u.banner.wwu.edu/pls/wwis/bwckctlg.p_disp_course_detail?cat_term_in=202710&subj_code_in=CSCI&crse_numb_in=402)
>
> Each link opens the course's catalog entry. The topic-by-topic links are on [Where CSCI 201 Fits](https://morrison-lab.github.io/csci201/chapters/course-connections.html).

What builds on this page in CSCI 201: arrows lead from this page's topics, in bold, to later topics. A solid arrow joins two CSCI 201 topics in the order the notes teach them. A dashed arrow is an inferred link: the later topic uses the earlier one, but no syllabus or catalog description links them. See the [full topic map](https://morrison-lab.github.io/csci201/chapters/topic-map.html).

``` mermaid
%% generated by tools/course_connections.py from data/course-connections.yml; do not edit
flowchart TB
  t_logic["propositional logic"]
  t_predicates["predicates and quantifiers"]
  t_proof_direct["direct proofs"]
  t_proof_contrapositive["contrapositive proofs"]
  t_proof_contradiction["proofs by contradiction"]
  t_set_proofs["proofs with sets"]
  t_logic --> t_predicates
  t_logic -.-> t_proof_direct
  t_logic -.-> t_proof_contrapositive
  t_logic -.-> t_proof_contradiction
  t_logic -.-> t_set_proofs
  style t_logic fill:#DCEAF9,stroke:#1565C0,stroke-width:4px,font-weight:bold
  style t_predicates fill:#DCEAF9,stroke:#1565C0,stroke-width:2px
  style t_proof_direct fill:#DCEAF9,stroke:#1565C0,stroke-width:2px
  style t_proof_contrapositive fill:#DCEAF9,stroke:#1565C0,stroke-width:2px
  style t_proof_contradiction fill:#DCEAF9,stroke:#1565C0,stroke-width:2px
  style t_set_proofs fill:#DCEAF9,stroke:#1565C0,stroke-width:2px
  click t_predicates "https://morrison-lab.github.io/mcs/chapters/predicates-quantifiers.html" "Open the notes" _blank
  click t_proof_direct "https://morrison-lab.github.io/mcs/chapters/direct-proof.html" "Open the notes" _blank
  click t_proof_contrapositive "https://morrison-lab.github.io/mcs/chapters/contrapositive-contradiction.html" "Open the notes" _blank
  click t_proof_contradiction "https://morrison-lab.github.io/mcs/chapters/contrapositive-contradiction.html" "Open the notes" _blank
  click t_set_proofs "https://morrison-lab.github.io/mcs/chapters/set-proofs.html" "Open the notes" _blank
```

# Definitions on this page

- [Definition 1 (Declarative sentence)](#def-declarative-sentence)
- [Definition 2 (Proposition, statement)](#def-proposition)
- [Definition 3 (Truth value)](#def-truth-value)
- [Definition 4 (Predicate, open sentence, propositional function)](#def-predicate)
- [Definition 5 (Logical connective)](#def-logical-connective)
- [Definition 6 (Not)](#def-not)
- [Definition 7 (And)](#def-and)
- [Definition 8 (Or)](#def-or)
- [Definition 9 (Propositional logic)](#def-propositional-logic)
- [Definition 10 (Truth table)](#def-truth-table)
- [Definition 11 (Implies)](#def-implies)
- [Definition 12 (Implication, conditional)](#def-implication)
- [Definition 13 (Premise of an implication, hypothesis, antecedent)](#def-implication-premise)
- [Definition 14 (Conclusion of an implication, consequent)](#def-implication-conclusion)
- [Definition 15 (Vacuously true implication)](#def-vacuously-true-implication)
- [Definition 16 (Implication between predicates)](#def-implication-predicates)
- [Definition 17 (Converse)](#def-converse)
- [Definition 18 (Paradox of material implication)](#def-paradox-material-implication)
- [Definition 19 (Sufficient condition)](#def-sufficient-condition)
- [Definition 20 (Necessary condition)](#def-necessary-condition)
- [Definition 21 (If and only if, iff)](#def-iff)
- [Definition 22 (Biconditional)](#def-biconditional)
- [Definition 23 (Necessary and sufficient condition)](#def-necessary-sufficient)
- [Definition 24 (Biconditional between predicates)](#def-biconditional-predicates)

# References

\[1\]

Python Software Foundation, “The Python language reference, section 6.17: Operator precedence.” 2026. Available: <https://docs.python.org/3/reference/expressions.html#operator-precedence>

\[2\]

Wiktionary contributors, “Declarative — Wiktionary, the free dictionary.” 2026. Available: <https://en.wiktionary.org/wiki/declarative>

\[3\]

Wiktionary contributors, “Sentence — Wiktionary, the free dictionary.” 2026. Available: <https://en.wiktionary.org/wiki/sentence>

\[4\]

Wikipedia contributors, “Sentence function — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Sentence_function>

\[5\]

Wikipedia contributors, “Proposition — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Proposition>

\[6\]

Wiktionary contributors, “Truth value — Wiktionary, the free dictionary.” 2026. Available: <https://en.wiktionary.org/wiki/truth_value>

\[7\]

Wikipedia contributors, “Truth value — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Truth_value>

\[8\]

T. Bazett, “Discrete math (full course: Sets, logic, proofs, probability, graph theory, etc).” YouTube playlist. Available: <https://www.youtube.com/playlist?list=PLHXZ9OQGMqxersk8fUxiUMSIx0DBqsKZS>

\[9\]

L. Sangha, “Discrete math (full course), math 51, santa clara university.” YouTube playlist, 2024. Available: <https://www.youtube.com/playlist?list=PLShth7hrtLHOsT1pv0cvxP00rq1m6vETw>

\[10\]

Wiktionary contributors, “Predicate — Wiktionary, the free dictionary.” 2026. Available: <https://en.wiktionary.org/wiki/predicate>

\[11\]

Wikipedia contributors, “Predicate (mathematical logic) — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Predicate_(mathematical_logic)>

\[12\]

Wikipedia contributors, “Open formula — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Open_formula>

\[13\]

Wiktionary contributors, “Propositional function — Wiktionary, the free dictionary.” 2026. Available: <https://en.wiktionary.org/wiki/propositional_function>

\[14\]

Wikipedia contributors, “Propositional function — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Propositional_function>

\[15\]

R. Hammack, *Book of proof*, 3rd ed. Richmond, Virginia: Richard Hammack, 2018. Available: <https://richardhammack.github.io/BookOfProof/>

\[16\]

Wikipedia contributors, “Collatz conjecture — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Collatz_conjecture>

\[17\]

Wiktionary contributors, “Logical connective — Wiktionary, the free dictionary.” 2026. Available: <https://en.wiktionary.org/wiki/logical_connective>

\[18\]

Wikipedia contributors, “Logical connective — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Logical_connective>

\[19\]

Wiktionary contributors, “Not — Wiktionary, the free dictionary.” 2026. Available: <https://en.wiktionary.org/wiki/not>

\[20\]

Wikipedia contributors, “Negation — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Negation>

\[21\]

Wikipedia contributors, “Logical conjunction — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Logical_conjunction>

\[22\]

Wikipedia contributors, “Logical disjunction — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Logical_disjunction>

\[23\]

Wiktionary contributors, “Propositional logic — Wiktionary, the free dictionary.” 2026. Available: <https://en.wiktionary.org/wiki/propositional_logic>

\[24\]

Wikipedia contributors, “Propositional calculus — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Propositional_calculus>

\[25\]

Wiktionary contributors, “Truth table — Wiktionary, the free dictionary.” 2026. Available: <https://en.wiktionary.org/wiki/truth_table>

\[26\]

Wikipedia contributors, “Truth table — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Truth_table>

\[27\]

Wikipedia contributors, “Wason selection task — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Wason_selection_task>

\[28\]

Wiktionary contributors, “Implies — Wiktionary, the free dictionary.” 2026. Available: <https://en.wiktionary.org/wiki/implies>

\[29\]

Wikipedia contributors, “Material conditional — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Material_conditional>

\[30\]

Wiktionary contributors, “Implication — Wiktionary, the free dictionary.” 2026. Available: <https://en.wiktionary.org/wiki/implication>

\[31\]

Wiktionary contributors, “Conditional — Wiktionary, the free dictionary.” 2026. Available: <https://en.wiktionary.org/wiki/conditional>

\[32\]

Wiktionary contributors, “Hypothesis — Wiktionary, the free dictionary.” 2026. Available: <https://en.wiktionary.org/wiki/hypothesis>

\[33\]

Wiktionary contributors, “Antecedent — Wiktionary, the free dictionary.” 2026. Available: <https://en.wiktionary.org/wiki/antecedent>

\[34\]

Wikipedia contributors, “Antecedent (logic) — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Antecedent_(logic)>

\[35\]

Wikipedia contributors, “Hypothesis — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Hypothesis>

\[36\]

Wiktionary contributors, “Consequent — Wiktionary, the free dictionary.” 2026. Available: <https://en.wiktionary.org/wiki/consequent>

\[37\]

Wikipedia contributors, “Consequent — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Consequent>

\[38\]

Wiktionary contributors, “Vacuous truth — Wiktionary, the free dictionary.” 2026. Available: <https://en.wiktionary.org/wiki/vacuous_truth>

\[39\]

Wikipedia contributors, “Vacuous truth — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Vacuous_truth>

\[40\]

Wikipedia contributors, “Converse (logic) — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Converse_(logic)>

\[41\]

M. M. Fleck, “Building blocks for theoretical computer science.” 2013. Available: <https://mfleck.cs.illinois.edu/building-blocks/index-sp2020.html>

\[42\]

Wikipedia contributors, “Paradoxes of material implication — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Paradoxes_of_material_implication>

\[43\]

E. Lehman, F. T. Leighton, and A. R. Meyer, “Mathematics for computer science.” 2015. Available: <https://ocw.mit.edu/courses/6-042j-mathematics-for-computer-science-spring-2015/>

\[44\]

Wikipedia contributors, “Necessity and sufficiency — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Necessity_and_sufficiency>

\[45\]

Wiktionary contributors, “If and only if — Wiktionary, the free dictionary.” 2026. Available: <https://en.wiktionary.org/wiki/if_and_only_if>

\[46\]

Wiktionary contributors, “Iff — Wiktionary, the free dictionary.” 2026. Available: <https://en.wiktionary.org/wiki/iff>

\[47\]

Wikipedia contributors, “Logical biconditional — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Logical_biconditional>

\[48\]

Wiktionary contributors, “Biconditional — Wiktionary, the free dictionary.” 2026. Available: <https://en.wiktionary.org/wiki/biconditional>

Back to top
