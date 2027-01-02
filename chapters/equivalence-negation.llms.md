# Logical Equivalence and Negation

Code

- [Show All Code](javascript:void(0))

- [Hide All Code](javascript:void(0))

- 

  ------------------------------------------------------------------------

- [View Source](javascript:void(0))

When two propositions say the same thing, and how to say the opposite

Published

Last modified: 2027-01-02 01:15:37 (PST)

> **NOTE:**
>
> Adapted from Kameron Decker Harris’s Fall 2026 lecture notes “Logic 3”, which are typed transcriptions of Scott Wehrwein’s Spring 2025 handwritten lecture notes. The [truth table](../chapters/propositional-logic.llms.md#def-truth-table) for the distributive law of “and” over “or” comes from those notes. The sections follow the order of those notes: [logical equivalence](#def-logically-equivalent) comes before [negation](../chapters/propositional-logic.llms.md#def-not). The [summary of logical equivalences](#sec-logical-equivalences-summary) and the exercises are new.
>
> The section on [NAND](#def-nand) is adapted from Subsection 4.3.4 of [*Discrete Mathematics for Computer Science: An open educational resource*](https://icsatkcc.github.io/DM4CS/dm4cs.html) by L.J. Miller (2019), licensed [CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/). This adaptation is shared under the same license. The definition and [Theorem 9](#thm-nand-universal) come from that subsection. Everything else in the section, the exercises included, is new.

> **NOTE:**
>
> After this chapter, you can:
>
> - show that two [propositions](../chapters/propositional-logic.llms.md#def-proposition) are [logically equivalent](#def-logically-equivalent) with a [truth table](../chapters/propositional-logic.llms.md#def-truth-table);
> - decide whether a proposition is a [tautology](#def-tautology) or a [contradiction](#def-contradiction);
> - rewrite a proposition with [De Morgan’s laws](#thm-de-morgan-logic), the [distributive laws](#thm-distributive), and [double negation](#thm-double-negation);
> - negate a [conditional](#thm-negate-conditional), a [“for all”](#thm-negate-quantifiers), or a [“there exists”](#thm-negate-existential);
> - rewrite a proposition with [NAND](#def-nand) alone.

> **NOTE:**
>
> **Exercise 1 (Why did the loop stop?)** This loop [looks for](https://en.wikipedia.org/wiki/Linear_search) the value `t` in an [array](https://en.wikipedia.org/wiki/Array_(data_structure)) `a` of length `n`:
>
> ``` text
> i := 0
> while i < n and a[i] != t
>     i := i + 1
> ```
>
> When the loop stops, what can you say about `i` and `a[i]`?

> **NOTE:**
>
> *Solution 1*. The loop stops when its [guard](../chapters/loop-invariants.llms.md#def-loop-guard) `i < n and a[i] != t` is false. That condition is false when at least one of its two parts is false. So when the loop stops, `i >= n` or `a[i] = t`.
>
> The loop does not tell you which one happened. Code after the loop that reads `a[i]` as the value it found is wrong when `t` is not in the array, because then `i = n`, and `a[n]` is past the end of the array. Writing down the opposite of a condition is [negation](../chapters/propositional-logic.llms.md#def-not) (see the [Negation](#sec-negation) section below). Checking that two ways of writing a condition are true for the same values is [logical equivalence](#def-logically-equivalent) (see the [Logical equivalence](#sec-logical-equivalence) section below).

# 1 Logical equivalence

> **NOTE:**
>
> **Exercise 2 (A rule with a redundant part)** A server grants access to a user who is an administrator, or who is an administrator and is on the office network. Let $P$ be “the user is an administrator” and $Q$ be “the user is on the office network”.
>
> Make a truth table for $P \lor (P \land Q)$. In which rows does it have the same truth value as $P$?

> **NOTE:**
>
> *Solution 2*.
>
> | $P$ | $Q$ | $P \land Q$ | $P \lor (P \land Q)$ |
> |:---:|:---:|:-----------:|:--------------------:|
> |  T  |  T  |      T      |          T           |
> |  T  |  F  |      F      |          T           |
> |  F  |  T  |      F      |          F           |
> |  F  |  F  |      F      |          F           |
>
> The last column matches the $P$ column in every row, so the rule grants access exactly to the administrators, and the part about the office network changes nothing.

> **NOTE:**
>
> **Definition 1 (Logically equivalent)** Two [propositions](../chapters/propositional-logic.llms.md#def-proposition) $A$ and $B$, each built from some or all of the propositions $P_1, \ldots, P_n$ with [logical connectives](../chapters/propositional-logic.llms.md#def-logical-connective), are **[logically equivalent](https://en.wikipedia.org/wiki/Logically_equivalent)** [\[1\]](#ref-wikipedia_logical_equivalence), written $A \equiv B$, when they have the same truth value in every row of a [truth table](../chapters/propositional-logic.llms.md#def-truth-table) on $P_1, \ldots, P_n$.

> **NOTE:**
>
> Trefor Bazett checks two statements for equivalence with a truth table in [Logical Equivalence of Two Statements](https://www.youtube.com/watch?v=U2zPxuj8mnI) (4 min) [\[2\]](#ref-bazettdiscrete).
>
> Luvreet Sangha defines logical equivalence in [1.3.1 Logical Equivalence](https://www.youtube.com/watch?v=8K4WELf9ZeI) (8 min) [\[3\]](#ref-sangha2024discrete).

> **NOTE:**
>
> **Example 1 (**$P \Rightarrow Q$ is logically equivalent to $\neg P \lor Q$)  
>
> Compare the last two columns of the [truth table](../chapters/propositional-logic.llms.md#def-truth-table):
>
> | $P$ | $Q$ | $\neg P$ | $\neg P \lor Q$ | $P \Rightarrow Q$ |
> |:---:|:---:|:--------:|:---------------:|:-----------------:|
> |  T  |  T  |    F     |        T        |         T         |
> |  T  |  F  |    F     |        F        |         F         |
> |  F  |  T  |    T     |        T        |         T         |
> |  F  |  F  |    T     |        T        |         T         |
>
> The last two columns agree in every row, so $(P \Rightarrow Q) \equiv (\neg P \lor Q)$.

> **NOTE:**
>
> **Example 2 (An equivalence)** By [Exercise 2](#exr-absorption), $P \lor (P \land Q)$ is [logically equivalent](#def-logically-equivalent) to $P$: the truth table of $P \lor (P \land Q)$ has the same column as $P$, in a table with columns for both $P$ and $Q$.

> **NOTE:**
>
> *Remark 1* (Notation for logical equivalence). $A \equiv B$, read “$A$ is [logically equivalent](#def-logically-equivalent) to $B$”, is a claim about $A$ and $B$, not a new [proposition](../chapters/propositional-logic.llms.md#def-proposition) built from them with a logical connective ([Definition: Logical connective](../chapters/propositional-logic.llms.md#def-logical-connective)). Some books write $A \Leftrightarrow B$ or $A \iff B$ for it instead, which is easy to confuse with the biconditional ([Definition: If and only if, iff](../chapters/propositional-logic.llms.md#def-iff)); these notes use $\equiv$.

> **NOTE:**
>
> *Remark 2* (Equivalent propositions can be different propositions). Some books write “$A$ is [logically equivalent](#def-logically-equivalent) to $B$” as $A = B$ [\[4, Sec. 2.6\]](#ref-hammack2018book). These notes do not, because an equals sign would say that $A$ and $B$ are the same [proposition](../chapters/propositional-logic.llms.md#def-proposition). $\neg \neg P$ and $P$ have the same [truth value](../chapters/propositional-logic.llms.md#def-truth-value) in every row of a [truth table](../chapters/propositional-logic.llms.md#def-truth-table), but they are different propositions: the first is built from the second with two [negations](../chapters/propositional-logic.llms.md#def-not).

> **NOTE:**
>
> *Remark 3* (A proposition can contain an equals sign). These notes write $\equiv$, not $=$, for [logical equivalence](#def-logically-equivalent), because a [proposition](../chapters/propositional-logic.llms.md#def-proposition) can contain an equals sign. In $((1 + 1 = 2) \land P) \equiv (P \land (1 + 1 = 2))$, the sign $\equiv$ shows where one proposition ends and the other begins. A third equals sign in place of $\equiv$ would look like part of a proposition.

> **NOTE:**
>
> **Exercise 3 (Combine two logical equivalences)** Suppose that two [truth tables](../chapters/propositional-logic.llms.md#def-truth-table) have shown these [logical equivalences](#def-logically-equivalent):
>
> - $\mathopen{}\left(\neg (P \land \neg Q)\right)\mathclose{} \equiv \mathopen{}\left((\neg P) \lor (\neg \neg Q)\right)\mathclose{}$
> - $\mathopen{}\left((\neg P) \lor (\neg \neg Q)\right)\mathclose{} \equiv \mathopen{}\left((\neg P) \lor Q\right)\mathclose{}$
>
> Must $\neg (P \land \neg Q)$ and $(\neg P) \lor Q$ be [logically equivalent](#def-logically-equivalent), or do you need a third truth table?

> **NOTE:**
>
> *Solution 3*. The two [propositions](../chapters/propositional-logic.llms.md#def-proposition) must be [logically equivalent](#def-logically-equivalent), so no third table is needed. In each row, the first proposition has the same truth value as the middle one, and the middle one has the same truth value as the last. So the first and the last have the same truth value in every row.

> **NOTE:**
>
> **Theorem 1 (Logical equivalences can be chained)** If one [proposition](../chapters/propositional-logic.llms.md#def-proposition) is [logically equivalent](#def-logically-equivalent) to a second, and the second is logically equivalent to a third, then the first is logically equivalent to the third:
>
> $$\text{if } A \equiv B \text{ and } B \equiv C, \text{ then } A \equiv C.
> \tag{1}$$

> **NOTE:**
>
> *Proof*. In each row of a [truth table](../chapters/propositional-logic.llms.md#def-truth-table) that covers all three [propositions](../chapters/propositional-logic.llms.md#def-proposition), the first has the same truth value as the second, and the second has the same truth value as the third. So the first and the third have the same truth value in every row, which is the definition of [logically equivalent](#def-logically-equivalent).

> **NOTE:**
>
> **Exercise 4 (Not both)** A continuous integration server runs two test suites. Let $P$ be “the unit tests pass” and $Q$ be “the integration tests pass”.
>
> Is “it is not the case that both suites pass”, $\neg (P \land Q)$, [logically equivalent](#def-logically-equivalent) to “neither suite passes”, $\neg P \land \neg Q$?

> **NOTE:**
>
> *Solution 4*.
>
> | $P$ | $Q$ | $P \land Q$ | $\neg (P \land Q)$ | $\neg P$ | $\neg Q$ | $\neg P \land \neg Q$ |
> |:---:|:---:|:-----------:|:------------------:|:--------:|:--------:|:---------------------:|
> |  T  |  T  |      T      |         F          |    F     |    F     |           F           |
> |  T  |  F  |      F      |         T          |    F     |    T     |           F           |
> |  F  |  T  |      F      |         T          |    T     |    F     |           F           |
> |  F  |  F  |      F      |         T          |    T     |    T     |           T           |
>
> No. The two columns differ in the second and third rows, where exactly one suite passes: then it is true that not both pass, but false that neither passes.

> **NOTE:**
>
> **Definition 2 (Tautology)** A **[tautology](https://en.wiktionary.org/wiki/tautology)** is a [proposition](../chapters/propositional-logic.llms.md#def-proposition) that is true in every row of its [truth table](../chapters/propositional-logic.llms.md#def-truth-table).

> **NOTE:**
>
> **Example 3 (**$P \lor \neg P$ is a tautology)  
>
> By the definitions of [or](../chapters/propositional-logic.llms.md#def-or) and [not](../chapters/propositional-logic.llms.md#def-not), the [truth table](../chapters/propositional-logic.llms.md#def-truth-table) of $P \lor \neg P$ is:
>
> | $P$ | $\neg P$ | $P \lor \neg P$ |
> |:---:|:--------:|:---------------:|
> |  T  |    F     |        T        |
> |  F  |    T     |        T        |
>
> The last column is true in every row, so $P \lor \neg P$ is a [tautology](#def-tautology).

> **NOTE:**
>
> **Definition 3 (Contradiction)** A **[contradiction](https://en.wiktionary.org/wiki/contradiction)** is a [proposition](../chapters/propositional-logic.llms.md#def-proposition) that is false in every row of its [truth table](../chapters/propositional-logic.llms.md#def-truth-table).

> **NOTE:**
>
> Trefor Bazett gives examples of tautologies and contradictions in [Tautologies and Contradictions](https://www.youtube.com/watch?v=Ji2vr-9duPI) (4 min) [\[2\]](#ref-bazettdiscrete).

> **NOTE:**
>
> **Example 4 (**$P \land \neg P$ is a contradiction)  
>
> By the definitions of [and](../chapters/propositional-logic.llms.md#def-and) and [not](../chapters/propositional-logic.llms.md#def-not), the [truth table](../chapters/propositional-logic.llms.md#def-truth-table) of $P \land \neg P$ is:
>
> | $P$ | $\neg P$ | $P \land \neg P$ |
> |:---:|:--------:|:----------------:|
> |  T  |    F     |        F         |
> |  F  |    T     |        F         |
>
> The last column is false in every row, so $P \land \neg P$ is a [contradiction](#def-contradiction).

> **NOTE:**
>
> *Remark 4* (Contradictions in proofs). A proof by contradiction is named for this kind of proposition: it assumes the negation of what it proves, and derives a contradiction ([Definition 3](#def-contradiction)), such as $Q \land \neg Q$.

> **NOTE:**
>
> **Theorem 2 (Equivalence is a tautological biconditional)** For [propositions](../chapters/propositional-logic.llms.md#def-proposition) $A$ and $B$, $A$ and $B$ are [logically equivalent](#def-logically-equivalent) exactly when $A \Leftrightarrow B$ is a [tautology](#def-tautology).

> **NOTE:**
>
> *Proof*. By the definition of [if and only if](../chapters/propositional-logic.llms.md#def-iff), $A \Leftrightarrow B$ is true in a row of the [truth table](../chapters/propositional-logic.llms.md#def-truth-table) exactly when $A$ and $B$ have the same truth value in that row. So $A \Leftrightarrow B$ is true in every row exactly when $A$ and $B$ have the same truth value in every row, which is the definition of $A \equiv B$.

> **NOTE:**
>
> **Example 5 (An equivalence as a tautology)** Since $P \lor (P \land Q) \equiv P$ ([Example 2](#exm-logical-equivalence)), [Theorem 2](#thm-equivalence-iff) says that $(P \lor (P \land Q)) \Leftrightarrow P$ is a tautology.

> **NOTE:**
>
> **Example 6 (A tautological biconditional)**  
>
> $P \Rightarrow Q$ and $\neg P \lor Q$ are [logically equivalent](#def-logically-equivalent). So their [biconditional](../chapters/propositional-logic.llms.md#def-biconditional) is a [tautology](#def-tautology), as [Theorem 2](#thm-equivalence-iff) says: its column in [Table 1](#tbl-equivalence-iff) is always T.
>
> | $P$ | $Q$ | $\neg P \lor Q$ | $P \Rightarrow Q$ | $(P \Rightarrow Q) \Leftrightarrow (\neg P \lor Q)$ |
> |:--:|:--:|:--:|:--:|:--:|
> | T | T | T | T | T |
> | T | F | F | F | T |
> | F | T | T | T | T |
> | F | F | T | T | T |
>
> Table 1: The [truth table](../chapters/propositional-logic.llms.md#def-truth-table) of $(P \Rightarrow Q) \Leftrightarrow (\neg P \lor Q)$.

> **NOTE:**
>
> **Exercise 5 (Does “or” distribute over “and”?)** In arithmetic, multiplication distributes over addition: $a (b + c) = a b + a c$. Use a truth table to decide whether “or” distributes over “and”: is $A \lor (B \land C) \equiv (A \lor B) \land (A \lor C)$?

> **NOTE:**
>
> *Solution 5*. Yes: “or” distributes over “and”. $A \lor (B \land C)$ and $(A \lor B) \land (A \lor C)$ are true where $A$ is true. Where $A$ is false, their columns of the [truth table](../chapters/propositional-logic.llms.md#def-truth-table) agree:
>
> | $A$ | $B$ | $C$ | $B \land C$ | $A \lor (B \land C)$ | $A \lor B$ | $A \lor C$ | $(A \lor B) \land (A \lor C)$ |
> |:--:|:--:|:--:|:--:|:--:|:--:|:--:|:--:|
> | F | T | T | T | T | T | T | T |
> | F | T | F | F | F | T | F | F |
> | F | F | T | F | F | F | T | F |
> | F | F | F | F | F | F | F | F |
>
> Table 2: [Truth table](../chapters/propositional-logic.llms.md#def-truth-table) of $A \lor (B \land C)$ and $(A \lor B) \land (A \lor C)$: the rows where $A$ is false

> **NOTE:**
>
> **Theorem 3 (Distributive laws for propositions)** For [propositions](../chapters/propositional-logic.llms.md#def-proposition) $A$, $B$ and $C$:
>
> $$\begin{aligned}
> A \land (B \lor C) &\equiv (A \land B) \lor (A \land C) \\
> A \lor (B \land C) &\equiv (A \lor B) \land (A \lor C)
> \end{aligned}$$

> **NOTE:**
>
> *Proof*. By the definitions of [and](../chapters/propositional-logic.llms.md#def-and) and [or](../chapters/propositional-logic.llms.md#def-or), the [truth table](../chapters/propositional-logic.llms.md#def-truth-table) for the first law is:
>
> | $A$ | $B$ | $C$ | $A \land (B \lor C)$ | $(A \land B) \lor (A \land C)$ |
> |:---:|:---:|:---:|:--------------------:|:------------------------------:|
> |  T  |  T  |  T  |          T           |               T                |
> |  T  |  T  |  F  |          T           |               T                |
> |  T  |  F  |  T  |          T           |               T                |
> |  T  |  F  |  F  |          F           |               F                |
> |  F  |  T  |  T  |          F           |               F                |
> |  F  |  T  |  F  |          F           |               F                |
> |  F  |  F  |  T  |          F           |               F                |
> |  F  |  F  |  F  |          F           |               F                |
>
> and for the second law:
>
> | $A$ | $B$ | $C$ | $A \lor (B \land C)$ | $(A \lor B) \land (A \lor C)$ |
> |:---:|:---:|:---:|:--------------------:|:-----------------------------:|
> |  T  |  T  |  T  |          T           |               T               |
> |  T  |  T  |  F  |          T           |               T               |
> |  T  |  F  |  T  |          T           |               T               |
> |  T  |  F  |  F  |          T           |               T               |
> |  F  |  T  |  T  |          T           |               T               |
> |  F  |  T  |  F  |          F           |               F               |
> |  F  |  F  |  T  |          F           |               F               |
> |  F  |  F  |  F  |          F           |               F               |
>
> In each table the last two columns match in every row, so each law is a [logical equivalence](#def-logically-equivalent).

> **NOTE:**
>
> **Example 7 (Distributing “and”)** For an integer $x$, “$x$ is even, and $x > 0$ or $x < 0$” is logically equivalent, by law 1 of [Theorem 3](#thm-distributive), to “$x$ is even and $x > 0$, or $x$ is even and $x < 0$”.

> **NOTE:**
>
> *Remark 5* (Addition does not distribute over multiplication). “And” and “or” each distribute over the other, as [Theorem 3](#thm-distributive) says. Arithmetic is different. Multiplication distributes over addition, but addition does not distribute over multiplication: $1 + 2 \cdot 3 = 7$, but $(1 + 2)(1 + 3) = 12$.

> **NOTE:**
>
> *Remark 6* (Checking an equivalence in Racket). A truth table is a loop over every combination of truth values, so a program can check an equivalence. In Racket, [`for*/and`](https://docs.racket-lang.org/reference/for.html#%28form._%28%28lib._racket%2Fprivate%2Fbase..rkt%29._for%2A%2Fand%29%29 "for*/and in the Racket documentation") runs its body for every combination of `p` and `q`, and returns `#f` as soon as the body returns `#f`, and `#t` if it never does:
>
> ``` racket
> (for*/and ([p '(#t #f)]
>            [q '(#t #f)])
>   (equal? (or p (and p q)) p))
> ; #t
> ```
>
> The result agrees with [Exercise 2](#exr-absorption).

> **NOTE:**
>
> *Remark 7* (Racket can show that two propositions are not equivalent).
>
> The loop of [Remark 6](#rem-racket-equivalence) tests whether two [propositions](../chapters/propositional-logic.llms.md#def-proposition) are [logically equivalent](#def-logically-equivalent). With a new body, the loop compares the two propositions of [Exercise 4](#exr-not-and):
>
> ``` racket
> (for*/and ([p '(#t #f)]
>            [q '(#t #f)])
>   (equal? (not (and p q)) (and (not p) (not q))))
> ; #f
> ```
>
> The value `#f` says that they differ in some row, so they are not equivalent.

# 2 Negation

> **NOTE:**
>
> **Exercise 6 (When is the door locked?)** A door opens when the badge is valid, the PIN is correct, and it is a weekday. Let $B$ be “the badge is valid”, $N$ be “the PIN is correct” and $W$ be “it is a weekday”, so the door stays locked when $\neg (B \land N \land W)$ is true.
>
> Describe when the door stays locked with a sentence that puts “not” only in front of $B$, $N$ or $W$, never in front of a compound proposition.

> **NOTE:**
>
> *Solution 6*. The door stays locked when the badge is not valid, the PIN is not correct, or it is not a weekday: $\neg B \lor \neg N \lor \neg W$. $B \land N \land W$ is false exactly when at least one of $B$, $N$ and $W$ is false.

> **NOTE:**
>
> **Theorem 4 (Double negation)** For a [proposition](../chapters/propositional-logic.llms.md#def-proposition) $P$,
>
> $$\neg \neg P \equiv P.$$

> **NOTE:**
>
> *Proof*. By the definition of [not](../chapters/propositional-logic.llms.md#def-not), the [truth table](../chapters/propositional-logic.llms.md#def-truth-table) is:
>
> | $P$ | $\neg P$ | $\neg \neg P$ |
> |:---:|:--------:|:-------------:|
> |  T  |    F     |       T       |
> |  F  |    T     |       F       |
>
> The first and last columns match in both rows, so the two sides are [logically equivalent](#def-logically-equivalent).

> **NOTE:**
>
> **Example 8 (Not unreadable)** “It is not the case that the file is not readable” means “the file is readable” ([Theorem 4](#thm-double-negation)).

> **NOTE:**
>
> **Example 9 (Removing a double negation)**  
>
> Let $P$ be the [proposition](../chapters/propositional-logic.llms.md#def-proposition) “$7$ is [odd](../chapters/sets.llms.md#def-odd)”. Then $\neg \neg P$ is “it is not the case that $7$ is not odd”. By [double negation](#thm-double-negation), $\neg \neg P$ says the same thing as $P$: $7$ is odd.

> **NOTE:**
>
> **Theorem 5 (Replacing a part by an equivalent part)** Let $A$ and $B$ be [logically equivalent](#def-logically-equivalent) [propositions](../chapters/propositional-logic.llms.md#def-proposition). Let $F$ be a [proposition](../chapters/propositional-logic.llms.md#def-proposition) built from $A$ and other propositions with [logical connectives](../chapters/propositional-logic.llms.md#def-logical-connective), and let $F'$ be $F$ with $A$ replaced by $B$. Then $F \equiv F'$.

> **NOTE:**
>
> *Proof*. The truth value of $F$ in a row of its [truth table](../chapters/propositional-logic.llms.md#def-truth-table) is computed from the truth values of its parts in that row, using the truth table of each connective. $F'$ is computed the same way, except that $B$ takes the place of $A$. $A$ and $B$ have the same truth value in every row, so each step of the computation gives the same value for $F'$ as for $F$. So $F$ and $F'$ have the same truth value in every row.

> **NOTE:**
>
> **Example 10 (Replacing a part)** Since $P \lor (P \land Q) \equiv P$ ([Example 2](#exm-logical-equivalence)), [Theorem 5](#thm-substitution-logic) gives $R \land (P \lor (P \land Q)) \equiv R \land P$ and $\neg (P \lor (P \land Q)) \equiv \neg P$.

> **NOTE:**
>
> **Example 11 (Simplifying part of a proposition)**  
>
> By [double negation](#thm-double-negation), $\neg \neg Q \equiv Q$. Take $F$ to be $\neg P \lor \neg \neg Q$, with $A = \neg \neg Q$ and $B = Q$. By [replacing a part by an equivalent part](#thm-substitution-logic),
>
> $$\neg P \lor \neg \neg Q \equiv \neg P \lor Q.$$

> **NOTE:**
>
> **Theorem 6 (De Morgan’s law for a conjunction)** For any [propositions](../chapters/propositional-logic.llms.md#def-proposition) $P$ and $Q$ [\[5\]](#ref-wikipedia_de_morgans_laws):
>
> $$\neg (P \land Q) \equiv \neg P \lor \neg Q$$

> **NOTE:**
>
> *Proof* (De Morgan’s law for a conjunction). Each side of the law is built from $P$ and $Q$, so by [Definition 1](#def-logically-equivalent) it is enough to compare the two sides in each of the four rows of a [truth table](../chapters/propositional-logic.llms.md#def-truth-table):
>
> | $P$ | $Q$ | $\neg (P \land Q)$ | $\neg P \lor \neg Q$ |
> |:---:|:---:|:------------------:|:--------------------:|
> |  T  |  T  |         F          |          F           |
> |  T  |  F  |         T          |          T           |
> |  F  |  T  |         T          |          T           |
> |  F  |  F  |         T          |          T           |
>
> The third and fourth columns agree in every row.

> **NOTE:**
>
> Trefor Bazett proves De Morgan’s laws three ways in [3 Ways to Show a Logical Equivalence](https://www.youtube.com/watch?v=93CxSLi89Ok) (5 min) [\[2\]](#ref-bazettdiscrete).
>
> Luvreet Sangha states De Morgan’s laws in [1.3.3 De Morgan’s Laws](https://www.youtube.com/watch?v=PEueLlvrdFA) (6 min) [\[3\]](#ref-sangha2024discrete).
>
> Luvreet Sangha proves an equivalence from known equivalences in [1.3.4 Showing Equivalence Using a Chain of Common Equivalences](https://www.youtube.com/watch?v=npW06k2xNSw) (13 min) [\[3\]](#ref-sangha2024discrete).

> **NOTE:**
>
> **Example 12 (Not both coordinates positive)** For real numbers $x$ and $y$, by [De Morgan’s law for a conjunction](#thm-de-morgan-logic), “not ($x > 0$ and $y > 0$)” is logically equivalent to “$x \le 0$ or $y \le 0$”.

> **NOTE:**
>
> **Example 13 (Not both positive, as a plot)** [The example about two coordinates](#exm-de-morgan-conjunction) has the sentence “$x \le 0$ or $y \le 0$”, which is true at the shaded points $(x, y)$: every point except those with both coordinates positive.
>
> Show code
>
> ``` downlit
> # the region x <= 0 or y <= 0, as two rectangles:
> # the left half, and the bottom right quarter
> regions <- tibble::tibble(
>   xmin = c(-2, 0),
>   xmax = c(0, 2),
>   ymin = c(-2, -2),
>   ymax = c(2, 0)
> )
>
> region_plot <- ggplot2::ggplot(regions) +
>   ggplot2::geom_rect(
>     ggplot2::aes(xmin = xmin, xmax = xmax, ymin = ymin, ymax = ymax),
>     fill = "steelblue",
>     alpha = 0.4
>   ) +
>   ggplot2::geom_hline(yintercept = 0) +
>   ggplot2::geom_vline(xintercept = 0) +
>   ggplot2::coord_equal() +
>   ggplot2::labs(x = "First coordinate, x", y = "Second coordinate, y")
>
> region_plot
> ```
>
> [![The square from -2 to 2 on both axes, with the axes drawn through the origin. The left half (x at most 0) and the bottom half (y at most 0) are shaded; only the upper right quadrant, where x and y are both positive, is left blank.](equivalence-negation_files/figure-html/unnamed-chunk-3-1.png)](equivalence-negation_files/figure-html/unnamed-chunk-3-1.png)

> **NOTE:**
>
> **Theorem 7 (De Morgan’s law for a disjunction)** For any [propositions](../chapters/propositional-logic.llms.md#def-proposition) $P$ and $Q$ [\[5\]](#ref-wikipedia_de_morgans_laws):
>
> $$\neg (P \lor Q) \equiv \neg P \land \neg Q$$

> **NOTE:**
>
> *Proof* (De Morgan’s law for a disjunction). Each side of the law is built from $P$ and $Q$, so by [Definition 1](#def-logically-equivalent) it is enough to compare the two sides in each of the four rows of a [truth table](../chapters/propositional-logic.llms.md#def-truth-table):
>
> | $P$ | $Q$ | $\neg (P \lor Q)$ | $\neg P \land \neg Q$ |
> |:---:|:---:|:-----------------:|:---------------------:|
> |  T  |  T  |         F         |           F           |
> |  T  |  F  |         F         |           F           |
> |  F  |  T  |         F         |           F           |
> |  F  |  F  |         T         |           T           |
>
> The third and fourth columns agree in every row.

> **NOTE:**
>
> **Example 14 (Neither coordinate positive)** For real numbers $x$ and $y$, by [De Morgan’s law for a disjunction](#thm-de-morgan-disjunction), “not ($x > 0$ or $y > 0$)” is logically equivalent to “$x \le 0$ and $y \le 0$”.

> **NOTE:**
>
> **Exercise 7 (A broken deployment rule)** A team’s rule is “if the tests pass, then the build is deployed”. Let $P$ be “the tests pass” and $Q$ be “the build is deployed”. The rule is broken on the days when $\neg (P \Rightarrow Q)$ is true.
>
> Write $\neg (P \Rightarrow Q)$ without $\Rightarrow$, and in English.

> **NOTE:**
>
> *Solution 7*. The rule is broken on a day when the tests pass and the build is not deployed: $P \land \neg Q$. On a day when the tests fail, the rule is not broken, whether or not the build is deployed.
>
> “If the tests pass, then the build is not deployed”, $P \Rightarrow \neg Q$, is not the negation: on a day when the tests fail, it is true, and so is the rule.

> **NOTE:**
>
> **Theorem 8 (Negating a conditional)** For [propositions](../chapters/propositional-logic.llms.md#def-proposition) $P$ and $Q$,
>
> $$\neg (P \Rightarrow Q) \equiv P \land \neg Q.$$

> **NOTE:**
>
> *Proof*. By the definition of [implies](../chapters/propositional-logic.llms.md#def-implies), $P \Rightarrow Q$ is false exactly when $P$ is true and $Q$ is false. So $\neg (P \Rightarrow Q)$ is true exactly in that row of the [truth table](../chapters/propositional-logic.llms.md#def-truth-table). By the definition of [and](../chapters/propositional-logic.llms.md#def-and), $P \land \neg Q$ is true exactly when $P$ is true and $\neg Q$ is true. That is the same row.

> **NOTE:**
>
> Trefor Bazett negates an if-then statement in [Negating a Conditional Statement](https://www.youtube.com/watch?v=j7qVcc6X8g4) (3 min) [\[2\]](#ref-bazettdiscrete).

> **NOTE:**
>
> **Example 15 (When a search claim fails)** The negation of “if the list is sorted, then binary search finds the key” is “the list is sorted and binary search does not find the key” ([Theorem 8](#thm-negate-conditional)).

> **NOTE:**
>
> **Corollary 1 (A conditional without the arrow)** For [propositions](../chapters/propositional-logic.llms.md#def-proposition) $P$ and $Q$,
>
> $$(P \Rightarrow Q) \equiv (\neg P \lor Q).$$

> **NOTE:**
>
> *Proof* (A conditional without the arrow).
>
> 1.  By [double negation](#thm-double-negation), $P \Rightarrow Q \equiv \neg \neg (P \Rightarrow Q)$.
> 2.  By [negating a conditional](#thm-negate-conditional) and [replacing a part by an equivalent part](#thm-substitution-logic), $\neg \neg (P \Rightarrow Q) \equiv \neg (P \land \neg Q)$.
> 3.  By [De Morgan’s law for a conjunction](#thm-de-morgan-logic), $\neg (P \land \neg Q) \equiv \neg P \lor \neg \neg Q$.
> 4.  By double negation and replacing a part by an equivalent part again, $\neg P \lor \neg \neg Q \equiv \neg P \lor Q$.

> **NOTE:**
>
> **Example 16 (A rule as an “or”)** By [Corollary 1](#cor-conditional-as-or), “if the tests pass, then the build is deployed” is logically equivalent to “the tests fail or the build is deployed”.

# 3 One connective that builds the others

> **NOTE:**
>
> **Definition 4 (NAND)** **NAND**, for “not and”, is the [logical connective](../chapters/propositional-logic.llms.md#def-logical-connective) that builds from [propositions](../chapters/propositional-logic.llms.md#def-proposition) $P$ and $Q$ the proposition $P \uparrow Q$ (read “$P$ NAND $Q$”). It is the [negation](../chapters/propositional-logic.llms.md#def-not) of $P \land Q$:
>
> $$P \uparrow Q \stackrel{\text{def}}{=}\neg (P \land Q)
> \tag{2}$$
>
> It is false when $P$ and $Q$ are both true, and true otherwise [\[6\]](#ref-wiktionary_nand), [\[7\]](#ref-wikipedia_sheffer_stroke).

> **NOTE:**
>
> **Example 17 (The truth table of NAND)**  
>
> By [Equation 2](#eq-nand), the column for $P \uparrow Q$ is the column for $P \land Q$ with each value flipped:
>
> | $P$ | $Q$ | $P \land Q$ | $P \uparrow Q$ |
> |:---:|:---:|:-----------:|:--------------:|
> |  T  |  T  |      T      |       F        |
> |  T  |  F  |      F      |       T        |
> |  F  |  T  |      F      |       T        |
> |  F  |  F  |      F      |       T        |
>
> Table 3: The [truth table](../chapters/propositional-logic.llms.md#def-truth-table) of [NAND](#def-nand) for [propositions](../chapters/propositional-logic.llms.md#def-proposition) $P$ and $Q$. T is true and F is false.

> **NOTE:**
>
> **Example 18 (NAND in a sentence)**  
>
> “The door is locked [NAND](#def-nand) the alarm is on” is false only when the door is locked and the alarm is on. It is true in the other three cases.

> **NOTE:**
>
> **Exercise 8 (Not from NAND alone)**  
>
> Let $P$ be a [proposition](../chapters/propositional-logic.llms.md#def-proposition). Recall from [Equation 2](#eq-nand) that [NAND](#def-nand) gives $P \uparrow Q \stackrel{\text{def}}{=}\neg (P \land Q)$.
>
> Using a [truth table](../chapters/propositional-logic.llms.md#def-truth-table) for $P \uparrow P$, which [logical connective](../chapters/propositional-logic.llms.md#def-logical-connective) that you already know gives the same column?

> **NOTE:**
>
> *Solution 8*. By the [definition of NAND](#def-nand), $P \uparrow P$ is $\neg (P \land P)$:
>
> | $P$ | $P \land P$ | $P \uparrow P$ | $\neg P$ |
> |:---:|:-----------:|:--------------:|:--------:|
> |  T  |      T      |       F        |    F     |
> |  F  |      F      |       T        |    T     |
>
> Table 4: The [truth table](../chapters/propositional-logic.llms.md#def-truth-table) of $P \uparrow P$ beside that of $\neg P$. T is true and F is false.
>
> The columns for $P \uparrow P$ and $\neg P$ agree in both rows, so $P \uparrow P$ is [logically equivalent](#def-logically-equivalent) to [not](../chapters/propositional-logic.llms.md#def-not) $P$.

> **NOTE:**
>
> **Theorem 9 (Not, and, and or can each be written with NAND alone)** For [propositions](../chapters/propositional-logic.llms.md#def-proposition) $P$ and $Q$, [not](../chapters/propositional-logic.llms.md#def-not), [and](../chapters/propositional-logic.llms.md#def-and), and [or](../chapters/propositional-logic.llms.md#def-or) can each be written with [NAND](#def-nand) alone:
>
> $$\begin{aligned}
> \neg P &\equiv P \uparrow P \\
> (P \land Q) &\equiv (P \uparrow Q) \uparrow (P \uparrow Q) \\
> (P \lor Q) &\equiv (P \uparrow P) \uparrow (Q \uparrow Q)
> \end{aligned}
> \tag{3}$$

> **NOTE:**
>
> *Proof* (“Not” written with NAND). $P \land P$ has the [truth value](../chapters/propositional-logic.llms.md#def-truth-value) of $P$ in each row of a [truth table](../chapters/propositional-logic.llms.md#def-truth-table). So $P \land P$ can be replaced by $P$:
>
> $$\begin{aligned}
> P \uparrow P
> &\equiv \neg (P \land P)
> && \text{(NAND)} \\
> &\equiv \neg P
> && \text{(replacing } P \land P \text{)}
> \end{aligned}
> \tag{4}$$

> **NOTE:**
>
> *Proof* (“And” written with NAND). The first step is [Equation 4](#eq-nand-not-proof) with $P \uparrow Q$ in place of $P$:
>
> $$\begin{aligned}
> (P \uparrow Q) \uparrow (P \uparrow Q)
> &\equiv \neg (P \uparrow Q)
> && \text{(not)} \\
> &\equiv \neg \neg (P \land Q)
> && \text{(NAND)} \\
> &\equiv (P \land Q)
> && \text{(double negation)}
> \end{aligned}
> \tag{5}$$

> **NOTE:**
>
> *Proof* (“Or” written with NAND). The first step uses [Equation 4](#eq-nand-not-proof) twice, and the third step uses [Theorem 6](#thm-de-morgan-logic):
>
> $$\begin{aligned}
> (P \uparrow P) \uparrow (Q \uparrow Q)
> &\equiv \neg P \uparrow \neg Q
> && \text{(not, twice)} \\
> &\equiv \neg (\neg P \land \neg Q)
> && \text{(NAND)} \\
> &\equiv ((\neg \neg P) \lor (\neg \neg Q))
> && \text{(De Morgan)} \\
> &\equiv (P \lor Q)
> && \text{(double negation, twice)}
> \end{aligned}
> \tag{6}$$

> **NOTE:**
>
> **Exercise 9 (A conditional from NAND alone)**  
>
> Let $P$ and $Q$ be [propositions](../chapters/propositional-logic.llms.md#def-proposition).
>
> Find a proposition that is [logically equivalent](#def-logically-equivalent) to $P \Rightarrow Q$ and uses no [connective](../chapters/propositional-logic.llms.md#def-logical-connective) but [NAND](#def-nand), with as few $\uparrow$ as you can.

> **NOTE:**
>
> *Solution 9*. Two $\uparrow$ are enough: $(P \Rightarrow Q) \equiv (P \uparrow (Q \uparrow Q))$. Each step gives its reason at its right:
>
> $$\begin{aligned}
> P \Rightarrow Q
> &\equiv \neg \neg (P \Rightarrow Q)
> && \text{(double negation)} \\
> &\equiv \neg (P \land \neg Q)
> && \text{(negating a conditional)} \\
> &\equiv P \uparrow \neg Q
> && \text{(NAND)} \\
> &\equiv P \uparrow (Q \uparrow Q)
> && \text{(not)}
> \end{aligned}
> \tag{7}$$
>
> The last step is the line for not in [Theorem 9](#thm-nand-universal), applied to $Q$.

> **NOTE:**
>
> *Remark 8* (A longer way to write a conditional with NAND). There is more than one way to write $P \Rightarrow Q$ with [NAND](#def-nand) alone. Writing it as $\neg P \lor Q$ and applying [Theorem 9](#thm-nand-universal) line by line gives $((P \uparrow P) \uparrow (P \uparrow P)) \uparrow (Q \uparrow Q)$. This longer [proposition](../chapters/propositional-logic.llms.md#def-proposition) is equivalent to $P \Rightarrow Q$, but it uses five $\uparrow$, and the answer of [Solution 9](#sol-nand-implies) uses two.

# 4 Negating quantified propositions

> **NOTE:**
>
> **Exercise 10 (Not every test passes)** Let $T$ be the set of tests in a test suite, and let $P(t)$ be “test $t$ passes”. The report “every test passes” is $\forall t \in T, P(t)$.
>
> Write the negation of this report in English and in symbols, without putting $\neg$ in front of a quantifier.

> **NOTE:**
>
> *Solution 10*. “Some test fails”: $\exists t \in T, \neg P(t)$. “Every test passes” is false exactly when at least one test does not pass.
>
> “Every test fails”, $\forall t \in T, \neg P(t)$, is not the negation: when some tests pass and some fail, both it and “every test passes” are false.

> **NOTE:**
>
> **Theorem 10 (De Morgan’s law for a universal quantifier)** For a [set](../chapters/sets.llms.md#def-set) $S$ and a [predicate](../chapters/propositional-logic.llms.md#def-predicate) $P(x)$ whose [domain of discourse](../chapters/predicates-quantifiers.llms.md#def-domain-of-discourse) is $S$:
>
> $$\neg (\forall x \in S, P(x)) \equiv \exists x \in S, \neg P(x)$$

> **NOTE:**
>
> *Proof*. By the definition of the [universal quantifier](../chapters/predicates-quantifiers.llms.md#def-universal-quantifier), $\forall x \in S, P(x)$ is false exactly when $P(x)$ is false for at least one $x$ in $S$. By the definition of the [existential quantifier](../chapters/predicates-quantifiers.llms.md#def-existential-quantifier), that is exactly when $\exists x \in S, \neg P(x)$ is true.

> **NOTE:**
>
> Trefor Bazett negates statements with one quantifier in [Negating Universal and Existential Quantifiers](https://www.youtube.com/watch?v=q1rKFGSiZE8) (8 min) [\[2\]](#ref-bazettdiscrete).
>
> Trefor Bazett negates statements with several quantifiers in [Negating Logical Statements with Multiple Quantifiers](https://www.youtube.com/watch?v=jLVKV5LJjaw) (9 min) [\[2\]](#ref-bazettdiscrete).
>
> Luvreet Sangha states De Morgan’s laws for quantifiers in [1.4.6 De Morgan’s Laws for Quantifiers](https://www.youtube.com/watch?v=y6uMq0wToVs) (5 min) [\[3\]](#ref-sangha2024discrete).

> **NOTE:**
>
> **Theorem 11 (De Morgan’s law for an existential quantifier)** For a [set](../chapters/sets.llms.md#def-set) $S$ and a [predicate](../chapters/propositional-logic.llms.md#def-predicate) $P(x)$ whose [domain of discourse](../chapters/predicates-quantifiers.llms.md#def-domain-of-discourse) is $S$:
>
> $$\neg (\exists x \in S, P(x)) \equiv \forall x \in S, \neg P(x)$$

> **NOTE:**
>
> *Proof*. By the definition of the [existential quantifier](../chapters/predicates-quantifiers.llms.md#def-existential-quantifier), $\exists x \in S, P(x)$ is false exactly when $P(x)$ is false for every $x$ in $S$. By the definition of the [universal quantifier](../chapters/predicates-quantifiers.llms.md#def-universal-quantifier), that is exactly when $\forall x \in S, \neg P(x)$ is true.

> **NOTE:**
>
> *Remark 9* (Reading $\equiv$ between quantified propositions). In [Theorem 10](#thm-negate-quantifiers), and in [Theorem 11](#thm-negate-existential), the symbol $\equiv$ means “has the same [truth value](../chapters/propositional-logic.llms.md#def-truth-value) as”, for every [predicate](../chapters/propositional-logic.llms.md#def-predicate) $P(x)$ with [domain of discourse](../chapters/predicates-quantifiers.llms.md#def-domain-of-discourse) $S$. A [truth table](../chapters/propositional-logic.llms.md#def-truth-table), as in [Definition 1](#def-logically-equivalent), cannot show that either law holds. It does not look inside a [quantifier](../chapters/predicates-quantifiers.llms.md#def-quantifier), so it treats $\forall x \in S, P(x)$ and $\exists x \in S, \neg P(x)$ as two separate [propositions](../chapters/propositional-logic.llms.md#def-proposition), with nothing to link their truth values.

> **NOTE:**
>
> *Remark 10* (Truth table rows that never happen). A [truth table](../chapters/propositional-logic.llms.md#def-truth-table) treats $\forall x \in S, P(x)$ and $\exists x \in S, \neg P(x)$ as separate [propositions](../chapters/propositional-logic.llms.md#def-proposition), so one of its rows makes both of them true. In that row, $\neg (\forall x \in S, P(x))$ is false but $\exists x \in S, \neg P(x)$ is true, so the law of [Theorem 10](#thm-negate-quantifiers) fails there. In the same way, the law of [Theorem 11](#thm-negate-existential) fails in a row where $\exists x \in S, P(x)$ and $\forall x \in S, \neg P(x)$ are both true. The meanings of [“for all”](../chapters/predicates-quantifiers.llms.md#def-universal-quantifier) and [“there exists”](../chapters/predicates-quantifiers.llms.md#def-existential-quantifier) show that neither row ever happens.

> **NOTE:**
>
> **Example 19 (No non-negative integer is a square root of 2)** By [Theorem 11](#thm-negate-existential), $\neg (\exists n \in {\mathbb{Z}_{\geq 0}}, n^2 = 2)$ has the same truth value as $\forall n \in {\mathbb{Z}_{\geq 0}}, n^2 \ne 2$.

> **NOTE:**
>
> *Remark 11* (How the two quantifier laws relate). De Morgan’s laws for a [universal quantifier](#thm-negate-quantifiers) and an [existential quantifier](#thm-negate-existential) are one rule seen from each side: negating a [quantifier](../chapters/predicates-quantifiers.llms.md#def-quantifier) swaps $\forall$ and $\exists$ and moves the [negation](../chapters/propositional-logic.llms.md#def-not) onto the [predicate](../chapters/propositional-logic.llms.md#def-predicate). De Morgan’s laws for a [conjunction](#thm-de-morgan-logic) and a [disjunction](#thm-de-morgan-disjunction) of two propositions pair up the same way, and the quantifier laws extend them from two propositions to a whole [set](../chapters/sets.llms.md#def-set) of them.

> **NOTE:**
>
> **Example 20 (Negating “every integer is even”)**  
>
> Let $S$ be the [integers](../chapters/sets.llms.md#def-integers), and let $P(x)$ be “$x$ is [even](../chapters/sets.llms.md#def-even-odd)”. By [De Morgan’s law for a universal quantifier](#thm-negate-quantifiers), $\neg (\forall x \in S, P(x)) \equiv \exists x \in S, \neg P(x)$: the [negation](../chapters/propositional-logic.llms.md#def-not) of “every [integer](../chapters/sets.llms.md#def-integers) is even” is “some integer is not even”. By [De Morgan’s law for an existential quantifier](#thm-negate-existential), $\neg (\exists x \in S, P(x)) \equiv \forall x \in S, \neg P(x)$: the negation of “some integer is even” is “no integer is even”.

> **NOTE:**
>
> *Remark 12* (De Morgan’s laws for quantifiers).
>
> On a finite set $S = \{a, b\}$, $\forall x \in S, P(x)$ has the same truth value as $P(a) \land P(b)$, and $\exists x \in S, P(x)$ has the same truth value as $P(a) \lor P(b)$, so [Theorem 10](#thm-negate-quantifiers) and [Theorem 11](#thm-negate-existential) are De Morgan’s laws for a conjunction and a disjunction ([Theorem 6](#thm-de-morgan-logic), [Theorem 7](#thm-de-morgan-disjunction)) applied to $P(a)$ and $P(b)$.
>
> Racket shows the same pattern on a list: [`(not (andmap even? (list 2 4 5)))`](https://docs.racket-lang.org/reference/booleans.html#%28def._%28%28quote._~23~25kernel%29._not%29%29 "not in the Racket documentation") and [`(ormap odd? (list 2 4 5))`](https://docs.racket-lang.org/reference/pairs.html#%28def._%28%28lib._racket%2Fprivate%2Fmap..rkt%29._ormap%29%29 "ormap in the Racket documentation") both return `#t`.

> **NOTE:**
>
> *Remark 13* (Pushing a negation inward). To negate a [proposition](../chapters/propositional-logic.llms.md#def-proposition) built with $\neg$, $\land$, $\lor$, $\Rightarrow$, and [quantifiers](../chapters/predicates-quantifiers.llms.md#def-quantifier), move the $\neg$ inward one step at a time:
>
> - across a quantifier, swap $\forall$ and $\exists$ ([Theorem 10](#thm-negate-quantifiers), [Theorem 11](#thm-negate-existential));
> - across $\land$ or $\lor$, use De Morgan’s laws ([Theorem 6](#thm-de-morgan-logic), [Theorem 7](#thm-de-morgan-disjunction));
> - across $\Rightarrow$, use [Theorem 8](#thm-negate-conditional);
> - across another $\neg$, use [Theorem 4](#thm-double-negation).

> **NOTE:**
>
> *Remark 14* (Stop pushing a negation inward at the simplest propositions). Repeat the steps of [Remark 13](#rem-negation-procedure) until every $\neg$ sits in front of a [proposition](../chapters/propositional-logic.llms.md#def-proposition) with no [connective](../chapters/propositional-logic.llms.md#def-logical-connective) or [quantifier](../chapters/predicates-quantifiers.llms.md#def-quantifier) inside it. The final proposition is easier to read and to check than the [negation](../chapters/propositional-logic.llms.md#def-not) you started with.

> **NOTE:**
>
> **Exercise 11 (No such file)**  
>
> Every file on a server is either public or private, and either encrypted or unencrypted.
>
> Which is the [negation](../chapters/propositional-logic.llms.md#def-not) of “some file is public and unencrypted”?
>
> 1.  Some file is private or encrypted.
> 2.  Every file is private and encrypted.
> 3.  Every file is private or encrypted.
> 4.  Some file is private and encrypted.

> **NOTE:**
>
> *Solution 11*. (c). The [negation](../chapters/propositional-logic.llms.md#def-not) of “some file is …” is “every file is not …”, and by [De Morgan’s law](#thm-de-morgan-logic) a file is not both public and unencrypted when it is private or encrypted.
>
> - Choice (a) keeps “some”, so it can be true while another file is public and unencrypted.
> - Choice (b) asks too much: a server whose files are all public and encrypted makes the negation true and (b) false.
> - Choice (d) makes both mistakes.

> **NOTE:**
>
> **Exercise 12 (Completing a palindrome)** Let $W$ be the set of words made of the letters a and b, including the empty word, and write $s t$ for word $s$ followed by word $t$. A palindrome is a word that reads the same forwards and backwards, such as abba.
>
> Write the negation of $$\forall s \in W,\ \exists t \in W,\ s t \text{ is a palindrome}$$ without putting $\neg$ in front of a quantifier.

> **NOTE:**
>
> *Solution 12*. First, [negate the “for all”](#thm-negate-quantifiers):
>
> $$\exists s \in W,\ \neg (\exists t \in W,\ s t \text{ is a palindrome}).
> \tag{8}$$
>
> Then [negate the “there exists”](#thm-negate-existential) inside:
>
> $$\exists s \in W,\ \forall t \in W,\ s t \text{ is not a palindrome}.
> \tag{9}$$
>
> In English: some word cannot be made into a palindrome by adding letters at its end.

> **NOTE:**
>
> *Remark 15* (Negating inside a quantifier). The second step of [Solution 12](#sol-palindrome) changes the part of a [proposition](../chapters/propositional-logic.llms.md#def-proposition) after $\exists s \in W$. For each word $s$ in the [set](../chapters/sets.llms.md#def-set) $W$ of [Exercise 12](#exr-palindrome), [Theorem 11](#thm-negate-existential) says that $\neg (\exists t \in W,\ s t \text{ is a palindrome})$ and $\forall t \in W,\ s t \text{ is not a palindrome}$ have the same [truth value](../chapters/propositional-logic.llms.md#def-truth-value). So the $\exists s$ propositions built from them have the same truth value too, by what the [existential quantifier](../chapters/predicates-quantifiers.llms.md#def-existential-quantifier) $\exists$ says.

> **NOTE:**
>
> **Exercise 13 (Which one is true?)** Which is true: $\forall s \in W,\ \exists t \in W,\ s t \text{ is a palindrome}$, from [Exercise 12](#exr-palindrome), or its negation?

> **NOTE:**
>
> *Solution 13*. The original is true, so its negation is false. For any word $s$, let $t$ be $s$ written backwards; then $s t$ reads the same backwards. For example, for $s = \text{aab}$, $t = \text{baa}$ and $s t = \text{aabbaa}$.

> **NOTE:**
>
> - Barker-Plummer, Barwise and Etchemendy’s [*Language, Proof and Logic*](https://www.gradegrinder.net/Products/lpl-index.html) (2nd edition, CSLI Publications) treats equivalence of sentences with connectives in Part I. It treats equivalence and negation of quantified sentences in Part II. The book is not free. Its software needs a paid registration for each student, so it is optional reading.
> - Richard Hammack’s [*Book of Proof*](https://richardhammack.github.io/BookOfProof/) covers logical equivalence and negating quantified statements in Chapter 2.

# 5 Summary of logical equivalences

[Table 5](#tbl-logical-equivalences) and the tables after it collect the [logical equivalences](#def-logically-equivalent) used most often in [proofs](../chapters/direct-proof.llms.md#def-proof), with the names most sources give them [\[1\]](#ref-wikipedia_logical_equivalence). The last column of each table names the [result](../chapters/direct-proof.llms.md#def-result) or exercise on these pages that shows each equivalence. A row with no result there can be checked with a [truth table](../chapters/propositional-logic.llms.md#def-truth-table), as [Definition 1](#def-logically-equivalent) describes and [Exercise 2](#exr-absorption) does for the first absorption law.

| Name | Equivalences | Shown in |
|:---|:---|:---|
| Identity laws | $(P \land T) \equiv P$; $(P \lor F) \equiv P$ | a truth table |
| Domination laws | $(P \lor T) \equiv T$; $(P \land F) \equiv F$ | a truth table |
| Idempotent laws | $(P \land P) \equiv P$; $(P \lor P) \equiv P$ | a truth table |

Table 5: Laws for one [proposition](../chapters/propositional-logic.llms.md#def-proposition) $P$, a [tautology](#def-tautology) $T$, and a [contradiction](#def-contradiction) $F$

| Name | Equivalences | Shown in |
|:---|:---|:---|
| Double [negation](../chapters/propositional-logic.llms.md#def-not) | $\neg \neg P \equiv P$ | [Theorem 4](#thm-double-negation) |
| Negation laws | $(P \lor \neg P) \equiv T$; $(P \land \neg P) \equiv F$ | a [truth table](../chapters/propositional-logic.llms.md#def-truth-table) |
| De Morgan’s laws | $\neg (P \land Q) \equiv (\neg P \lor \neg Q)$; $\neg (P \lor Q) \equiv (\neg P \land \neg Q)$ | [Theorem 6](#thm-de-morgan-logic), [Theorem 7](#thm-de-morgan-disjunction) |

Table 6: Laws with $\neg$, for [propositions](../chapters/propositional-logic.llms.md#def-proposition) $P$ and $Q$, a [tautology](#def-tautology) $T$, and a [contradiction](#def-contradiction) $F$

| Name | Equivalences | Shown in |
|:---|:---|:---|
| Commutative laws | $(P \land Q) \equiv (Q \land P)$; $(P \lor Q) \equiv (Q \lor P)$ | a [truth table](../chapters/propositional-logic.llms.md#def-truth-table) |
| Absorption laws | $(P \lor (P \land Q)) \equiv P$; $(P \land (P \lor Q)) \equiv P$ | [Exercise 2](#exr-absorption) (the first law) |

Table 7: Laws with $\land$ and $\lor$, for two [propositions](../chapters/propositional-logic.llms.md#def-proposition) $P$ and $Q$

| Name | Equivalences | Shown in |
|:---|:---|:---|
| Associative laws | $((P \land Q) \land R) \equiv (P \land (Q \land R))$; $((P \lor Q) \lor R) \equiv (P \lor (Q \lor R))$ | a [truth table](../chapters/propositional-logic.llms.md#def-truth-table) |
| [Distributive laws](#thm-distributive) | $(P \land (Q \lor R)) \equiv ((P \land Q) \lor (P \land R))$; $(P \lor (Q \land R)) \equiv ((P \lor Q) \land (P \lor R))$ | [Theorem 3](#thm-distributive) |

Table 8: Laws with $\land$ and $\lor$, for three [propositions](../chapters/propositional-logic.llms.md#def-proposition) $P$, $Q$, and $R$

| Name | Equivalences | Shown in |
|:---|:---|:---|
| [Conditional](../chapters/propositional-logic.llms.md#def-implication) as a disjunction | $(P \Rightarrow Q) \equiv (\neg P \lor Q)$ | [Corollary 1](#cor-conditional-as-or) |
| Negated conditional | $\neg (P \Rightarrow Q) \equiv (P \land \neg Q)$ | [Theorem 8](#thm-negate-conditional) |

Table 9: Laws that rewrite $\Rightarrow$ with $\neg$, $\lor$, and $\land$, for [propositions](../chapters/propositional-logic.llms.md#def-proposition) $P$ and $Q$

| Name | Equivalences | Shown in |
|:---|:---|:---|
| [Contrapositive](../chapters/contrapositive-contradiction.llms.md#def-contrapositive) | $(P \Rightarrow Q) \equiv (\neg Q \Rightarrow \neg P)$ | [contrapositive theorem](../chapters/contrapositive-contradiction.llms.md#thm-contrapositive) |
| [Biconditional](../chapters/propositional-logic.llms.md#def-biconditional) as two [conditionals](../chapters/propositional-logic.llms.md#def-implication) | $(P \Leftrightarrow Q) \equiv ((P \Rightarrow Q) \land (Q \Rightarrow P))$ | [biconditional theorem](../chapters/iff-existence-disproof.llms.md#thm-biconditional-split) |

Table 10: More laws with $\Rightarrow$ and $\Leftrightarrow$, for [propositions](../chapters/propositional-logic.llms.md#def-proposition) $P$ and $Q$

# Definitions on this page

- [Definition 1 (Logically equivalent)](#def-logically-equivalent)
- [Definition 2 (Tautology)](#def-tautology)
- [Definition 3 (Contradiction)](#def-contradiction)
- [Definition 4 (NAND)](#def-nand)

# References

\[1\]

Wikipedia contributors, “Logical equivalence — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Logical_equivalence>

\[2\]

T. Bazett, “Discrete math (full course: Sets, logic, proofs, probability, graph theory, etc).” YouTube playlist. Available: <https://www.youtube.com/playlist?list=PLHXZ9OQGMqxersk8fUxiUMSIx0DBqsKZS>

\[3\]

L. Sangha, “Discrete math (full course), math 51, santa clara university.” YouTube playlist, 2024. Available: <https://www.youtube.com/playlist?list=PLShth7hrtLHOsT1pv0cvxP00rq1m6vETw>

\[4\]

R. Hammack, *Book of proof*, 3rd ed. Richmond, Virginia: Richard Hammack, 2018. Available: <https://richardhammack.github.io/BookOfProof/>

\[5\]

Wikipedia contributors, “De morgan’s laws — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/De_Morgan%27s_laws>

\[6\]

Wiktionary contributors, “NAND — Wiktionary, the free dictionary.” 2026. Available: <https://en.wiktionary.org/wiki/nand>

\[7\]

Wikipedia contributors, “Sheffer stroke — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Sheffer_stroke>

Back to top
