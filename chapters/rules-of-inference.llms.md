# Rules of Inference

Code

What follows from what

Published

Last modified: 2027-01-01 12:50:44 (PST)

> **NOTE:**
>
> Adapted from Kameron Decker Harris’s Fall 2026 lecture notes “Logic 4, Proofs Intro, Direct Proof”, which are typed transcriptions of Scott Wehrwein’s Spring 2025 handwritten lecture notes. The [rules of inference](#def-rule-of-inference) come from those notes. The exercises are new.

> **NOTE:**
>
> After this chapter, you can:
>
> - name the [premises](#def-premise) and the [conclusion](#def-conclusion) of a [logical argument](#def-logical-argument);
> - decide with a [truth table](../chapters/propositional-logic.llms.md#def-truth-table) whether the premises [logically entail](#def-logical-entailment) the conclusion;
> - name the [rule of inference](#def-rule-of-inference) that a step of an [argument](#def-logical-argument) uses, such as [modus ponens](#thm-modus-ponens) or [modus tollens](#thm-modus-tollens);
> - spot an argument that [affirms the consequent](#rem-fallacies) or [denies the antecedent](#rem-denying-the-antecedent).

# 1 Valid arguments

> **NOTE:**
>
> **Exercise 1 (Which conclusions are safe?)** Let $P$ be “the tests pass”, $Q$ be “the build is deployed” and $R$ be “the build is rolled back”. An argument below lists some propositions, then “so”, then one more proposition. Decide whether the proposition after “so” must be true whenever all of the propositions before it are true:
>
> > $P \Rightarrow Q$ and $P$, so $Q$.

> **NOTE:**
>
> *Solution 1*. Yes. “$P$ [implies](../chapters/propositional-logic.llms.md#def-implies) $Q$” is false when $P$ is true and $Q$ is false, so if $P \Rightarrow Q$ and $P$ are both true, $Q$ is true.

> **NOTE:**
>
> **Exercise 2 (Concluding the premise)** With $P$ and $Q$ as in [Exercise 1](#exr-valid-arguments), decide whether the proposition after “so” must be true whenever all of the propositions before it are true:
>
> > $P \Rightarrow Q$ and $Q$, so $P$.

> **NOTE:**
>
> *Solution 2*. No. If the tests fail but someone deploys the build by hand, $P$ is false and $Q$ is true. Then $P \Rightarrow Q$ and $Q$ are both true, and $P$ is false.

> **NOTE:**
>
> **Exercise 3 (Concluding from a false conclusion)** With $P$ and $Q$ as in [Exercise 1](#exr-valid-arguments), decide whether the proposition after “so” must be true whenever all of the propositions before it are true:
>
> > $P \Rightarrow Q$ and $\neg Q$, so $\neg P$.

> **NOTE:**
>
> *Solution 3*. Yes. “[Not](../chapters/propositional-logic.llms.md#def-not) $Q$” is true, so $Q$ is false. If $P$ were true, $P \Rightarrow Q$ would be false, so $P$ is false and $\neg P$ is true.

> **NOTE:**
>
> **Exercise 4 (Ruling out one option)** With $P$ and $R$ as in [Exercise 1](#exr-valid-arguments), decide whether the proposition after “so” must be true whenever all of the propositions before it are true:
>
> > $P \lor R$ and $\neg R$, so $P$.

> **NOTE:**
>
> *Solution 4*. Yes. “[Not](../chapters/propositional-logic.llms.md#def-not) $R$” is true, so $R$ is false. “$P$ [or](../chapters/propositional-logic.llms.md#def-or) $R$” is true only if $P$ or $R$ is true, so $P$ is true.

> **NOTE:**
>
> **Definition 1 (Logical argument)** A **[logical argument](https://en.wikipedia.org/wiki/Logical_argument)** is a list of [propositions](../chapters/propositional-logic.llms.md#def-proposition) $P_1, \ldots, P_n$ together with one more [proposition](../chapters/propositional-logic.llms.md#def-proposition) $Q$. We write it as $P_1, \ldots, P_n \therefore Q$, with $Q$ last; the symbol $\therefore$ reads “so” or “therefore”.

> **NOTE:**
>
> **Example 1 (A logical argument)**  
>
> Let $P_1$, $P_2$ and $Q$ be these [propositions](../chapters/propositional-logic.llms.md#def-proposition):
>
> - $P_1$: “if $n$ is [even](../chapters/sets.llms.md#def-even-odd), then $n^2$ is even”;
> - $P_2$: “$n$ is even”;
> - $Q$: “$n^2$ is even”.
>
> Then $P_1, P_2 \therefore Q$ is a [logical argument](#def-logical-argument). In words, it reads: “If $n$ is even, then $n^2$ is even. $n$ is even. So $n^2$ is even.”

> **NOTE:**
>
> **Definition 2 (Premise)** The **premises** of a [logical argument](#def-logical-argument) $P_1, \ldots, P_n \therefore Q$ are the [propositions](../chapters/propositional-logic.llms.md#def-proposition) $P_1, \ldots, P_n$.

> **NOTE:**
>
> **Example 2 (The premises of an argument)**  
>
> The [premises](#def-premise) of the [logical argument](#def-logical-argument) $P_1, P_2 \therefore Q$ of [Example 1](#exm-logical-argument) are $P_1$, “if $n$ is [even](../chapters/sets.llms.md#def-even-odd), then $n^2$ is even”, and $P_2$, “$n$ is even”.

> **NOTE:**
>
> **Definition 3 (Conclusion)** The **[conclusion](https://en.wiktionary.org/wiki/conclusion)** of a [logical argument](#def-logical-argument) $P_1, \ldots, P_n \therefore Q$ is the [proposition](../chapters/propositional-logic.llms.md#def-proposition) $Q$.

> **NOTE:**
>
> **Example 3 (The conclusion of an argument)**  
>
> The [conclusion](#def-conclusion) of the [logical argument](#def-logical-argument) $P_1, P_2 \therefore Q$ of [Example 1](#exm-logical-argument) is $Q$, “$n^2$ is [even](../chapters/sets.llms.md#def-even-odd)”.

> **NOTE:**
>
> *Remark 1* (The conclusion need not come last in English). Only the symbolic form $P_1, \ldots, P_n \therefore Q$ puts the [conclusion](#def-conclusion) last. English often states the conclusion first and the [premises](#def-premise) after “because”. For example, the [logical argument](#def-logical-argument) $P_1, P_2 \therefore Q$ of [Example 1](#exm-logical-argument) can be written “$n^2$ is [even](../chapters/sets.llms.md#def-even-odd), because if $n$ is even, then $n^2$ is even, and $n$ is even.”

> **NOTE:**
>
> **Exercise 5 (The conclusion comes first)**  
>
> > The library is closed today, because today is a holiday and the library closes on every holiday.
>
> Name the [premises](#def-premise) and the [conclusion](#def-conclusion) of this [logical argument](#def-logical-argument).

> **NOTE:**
>
> *Solution 5*. The [premises](#def-premise) come after “because”:
>
> - “today is a holiday”;
> - “the library closes on every holiday”.
>
> The [conclusion](#def-conclusion) is “the library is closed today”, although the sentence starts with it.

> **NOTE:**
>
> *Remark 2* (Two uses of “premise” and “conclusion”). The [premise](../chapters/propositional-logic.llms.md#def-implication-premise) and [conclusion](../chapters/propositional-logic.llms.md#def-implication-conclusion) of a [conditional](../chapters/propositional-logic.llms.md#def-implication) $P \Rightarrow Q$ are its parts $P$ and $Q$. The premises and conclusion of an [argument](#def-logical-argument) are whole propositions: in the argument of [Exercise 1](#exr-valid-arguments), the premises are $P \Rightarrow Q$ and $P$, and the conclusion is $Q$.

> **NOTE:**
>
> **Definition 4 (Logical entailment, logical consequence, deductive consequence)** Propositions or predicates $P_1, \ldots, P_n$ ([Definition: Proposition, statement](../chapters/propositional-logic.llms.md#def-proposition), [Definition: Predicate, open sentence, propositional function](../chapters/propositional-logic.llms.md#def-predicate)) **logically entail** [\[1\]](#ref-wikipedia_logical_consequence) a proposition or predicate $Q$ when every choice of values for their variables that makes all of $P_1, \ldots, P_n$ true also makes $Q$ true. Then $Q$ is a **[logical consequence](https://en.wikipedia.org/wiki/Logical_consequence)**, or **[deductive](https://en.wiktionary.org/wiki/deductive) [consequence](https://en.wiktionary.org/wiki/consequence)**, of $P_1, \ldots, P_n$.

> **NOTE:**
>
> **Example 4 (Entailment in the deployment arguments)**  
>
> In [Exercise 1](#exr-valid-arguments), [Exercise 3](#exr-valid-arguments-contrapositive) and [Exercise 4](#exr-valid-arguments-disjunction), the premises of the [arguments](#def-logical-argument) logically entail their conclusions ([Definition 4](#def-logical-entailment)). The premises of the argument in [Exercise 2](#exr-valid-arguments-converse) do not: the values $P$ false and $Q$ true make both premises true and the conclusion false.

> **NOTE:**
>
> **Example 5 (Entailment, and its failure)** Let $x$ be an [integer](../chapters/sets.llms.md#def-integers).
>
> - “$x = 2$” entails “$x^2 = 4$”: the only value that makes “$x = 2$” true is $x = 2$, and $2^2 = 4$.
> - “$x > 3$” and “$x < 5$” together entail “$x = 4$”: $4$ is the only integer greater than $3$ and less than $5$.
> - “$x^2 = 4$” does not entail “$x = 2$”: the value $x = -2$ makes “$x^2 = 4$” true, since $(-2)^2 = 4$, but makes “$x = 2$” false.

> **NOTE:**
>
> **Exercise 6 (Exceptions to an implication)** “$x > 2$” [logically entails](#def-logical-entailment) “$x > 1$” for a [real number](../chapters/sets.llms.md#def-real-numbers) $x$.
>
> Which real numbers, substituted for $x$, make the [implication](../chapters/propositional-logic.llms.md#def-implication) $(x > 2) \Rightarrow (x > 1)$ false?

> **NOTE:**
>
> *Solution 6*. No number makes the [implication](../chapters/propositional-logic.llms.md#def-implication) false. A number does so only when it makes “$x > 2$” true and “$x > 1$” false, and the [entailment](#def-logical-entailment) says that no number does both.

> **NOTE:**
>
> **Theorem 1 (Entailment is implication with no exception)** For [propositions](../chapters/propositional-logic.llms.md#def-proposition) or [predicates](../chapters/propositional-logic.llms.md#def-predicate) $P$ and $Q$, $P$ [logically entails](#def-logical-entailment) $Q$ exactly when no choice of values for their variables makes the [implication](../chapters/propositional-logic.llms.md#def-implication) $P \Rightarrow Q$ false. In particular, $P(x)$ [entails](#def-logical-entailment) $Q(x)$ exactly when the [implication between predicates](../chapters/propositional-logic.llms.md#def-implication-predicates) $P(x) \Rightarrow Q(x)$ is true. For an [element](../chapters/sets.llms.md#def-element) $x$ of a [set](../chapters/sets.llms.md#def-set) $S$, the condition in symbols is
>
> $$\forall x \in S, \mathopen{}\left(P(x) \Rightarrow Q(x)\right)\mathclose{}. \tag{1}$$

> **NOTE:**
>
> *Proof*. By the definition of [logical entailment](#def-logical-entailment), $P$ [entails](#def-logical-entailment) $Q$ exactly when every choice of values that makes $P$ true also makes $Q$ true. That is, no choice of values makes $P$ true and $Q$ false. By the definition of [“implies”](../chapters/propositional-logic.llms.md#def-implies), $P \Rightarrow Q$ is false exactly when $P$ is true and $Q$ is false. So $P$ entails $Q$ exactly when no choice of values makes $P \Rightarrow Q$ false.

> **NOTE:**
>
> **Example 6 (An entailment that comes from a tautology)**  
>
> Let $P$ and $Q$ be [propositions](../chapters/propositional-logic.llms.md#def-proposition). The [implication](../chapters/propositional-logic.llms.md#def-implication) $(P \land Q) \Rightarrow P$ is true in every row of its [truth table](../chapters/propositional-logic.llms.md#def-truth-table), so the implication is a [tautology](../chapters/equivalence-negation.llms.md#def-tautology). No choice of [truth values](../chapters/propositional-logic.llms.md#def-truth-value) makes the implication false, so $P \land Q$ [entails](#def-logical-entailment) $P$, as [the theorem on entailment as implication](#thm-entailment-implication) says.

> **NOTE:**
>
> **Example 7 (An entailment that does not come from a tautology)**  
>
> “$x > 2$” [entails](#def-logical-entailment) “$x > 1$” ([Example: Implications about a variable](../chapters/propositional-logic.llms.md#exm-implies-variable)), because every number greater than $2$ is greater than $1$.
>
> Let $P$ be “$x > 2$” and $Q$ be “$x > 1$”. The form of the [implication](../chapters/propositional-logic.llms.md#def-implication) $P \Rightarrow Q$ does not guarantee this [entailment](#def-logical-entailment): the [truth table](../chapters/propositional-logic.llms.md#def-truth-table) of $P \Rightarrow Q$ has a false row, where $P$ is true and $Q$ is false, so $P \Rightarrow Q$ is not a [tautology](../chapters/equivalence-negation.llms.md#def-tautology). The meaning of “\>” rules out that row: no value of $x$ makes $P$ true and $Q$ false.

> **NOTE:**
>
> *Remark 3* (Symbols for entailment).
>
> We can use any of:
>
> - $\therefore$ (`\therefore` in LaTeX),
> - $\Rightarrow$ (`\Rightarrow`),
> - $\models$ (`\models`)
>
> to [denote](../chapters/expressions-algorithms.llms.md#def-denotes) [logical entailment](#def-logical-entailment). $\Rightarrow$ also denotes the [connective](../chapters/propositional-logic.llms.md#def-logical-connective) [“implies”](../chapters/propositional-logic.llms.md#def-implies). The two uses agree, by [Theorem 1](#thm-entailment-implication): “$P$ [entails](#def-logical-entailment) $Q$” says that no choice of values makes $P \Rightarrow Q$ false.
>
> Let’s save $\rightarrow$ (`\rightarrow`) for [convergence](https://morrison-lab.github.io/mds/algebra-polynomials.html#def-convergent-sequence) [results](../chapters/direct-proof.llms.md#def-result).

> **NOTE:**
>
> *Remark 4* (Many logic texts separate “implies” from “entails”).
>
> In these notes, “$P(x)$ [entails](#def-logical-entailment) $Q(x)$” and “$P(x) \Rightarrow Q(x)$ is true” are one claim ([Theorem 1](#thm-entailment-implication)).
>
> Logicians often keep the two words apart, because each word names a different kind of claim. The [implication](../chapters/propositional-logic.llms.md#def-implication) $P \Rightarrow Q$ is one [proposition](../chapters/propositional-logic.llms.md#def-proposition), built with a [connective](../chapters/propositional-logic.llms.md#def-logical-connective). “$P$ entails $Q$” is a claim about two propositions, usually stated in a separate language that talks about them [\[2\]](#ref-wikipedia_material_conditional).

> **NOTE:**
>
> *Remark 5* (Many logic texts test entailment under every meaning of the symbols). Logicians also keep [entailment](#def-logical-entailment) apart from [implication](../chapters/propositional-logic.llms.md#def-implication) because of what may vary. In logic, entailment often means that the [conclusion](#def-conclusion) holds in every interpretation of the symbols that makes the [premises](#def-premise) true [\[1\]](#ref-wikipedia_logical_consequence). If an interpretation may also change the meaning of “$>$”, then “$x > 2$” [entails](#def-logical-entailment) “$x > 1$” only after the facts about “$>$” are added as premises. These notes keep the usual meaning of “$>$” and vary only $x$.

> **NOTE:**
>
> **Exercise 7 (Entailment from an “or” and an “if”)** Let $P$ and $Q$ be [propositions](../chapters/propositional-logic.llms.md#def-proposition).
>
> Decide with a [truth table](../chapters/propositional-logic.llms.md#def-truth-table) whether $P \lor Q$ and $P \Rightarrow Q$ together [logically entail](#def-logical-entailment) $Q$.

> **NOTE:**
>
> *Solution 7*. Yes, they entail $Q$. [Table 1](#tbl-entailment-or-implies) has one row for each choice of values. Both [premises](#def-premise) are true only in rows 1 and 3, and $Q$ is true in both of those rows.
>
> | Row | $P$ | $Q$ | $P \lor Q$ | $P \Rightarrow Q$ |
> |:---:|:---:|:---:|:----------:|:-----------------:|
> |  1  |  T  |  T  |     T      |         T         |
> |  2  |  T  |  F  |     T      |         F         |
> |  3  |  F  |  T  |     T      |         T         |
> |  4  |  F  |  F  |     F      |         T         |
>
> Table 1: The [truth table](../chapters/propositional-logic.llms.md#def-truth-table) of $P \lor Q$ and $P \Rightarrow Q$ for [propositions](../chapters/propositional-logic.llms.md#def-proposition) $P$ and $Q$. T is true and F is false.

> **NOTE:**
>
> **Exercise 8 (Soup or salad)** Suppose that both of these [premises](#def-premise) are true, with “or” as [mathematics defines it](../chapters/propositional-logic.llms.md#def-or):
>
> - “Ana ordered soup or salad”;
> - “Ana ordered soup”.
>
> Does it follow [logically](#def-logical-entailment) that she did not order salad?

> **NOTE:**
>
> *Solution 8*. No, she may have ordered salad too. Let $P$ be “Ana ordered soup” and $Q$ be “Ana ordered salad”. The [premises](#def-premise) are $P \lor Q$ and $P$, and the proposed [conclusion](#def-conclusion) is $\neg Q$. If she ordered both, then $P$ and $Q$ are true, so both premises are true and $\neg Q$ is false.
>
> The mathematical [or](../chapters/propositional-logic.llms.md#def-or) allows both.

# 2 Inference rules

> **NOTE:**
>
> **Definition 5 (Argument form)**  
>
> An **argument form** is the pattern of a [logical argument](#def-logical-argument), made of [expressions](../chapters/expressions-algorithms.llms.md#def-expression) $F_1, \ldots, F_n$ together with one more expression $G$, each built from letters, such as $P$ and $Q$, and [logical connectives](../chapters/propositional-logic.llms.md#def-logical-connective) [\[3\]](#ref-wiktionary_argument_form). Its [premises](#def-premise) are $F_1, \ldots, F_n$, and its [conclusion](#def-conclusion) is $G$. We display it with its premises above a line and its conclusion below:
>
> $$\frac{F_1, \ldots, F_n}{G}.
> \tag{2}$$

> **NOTE:**
>
> **Definition 6 (Substitution instance)**  
>
> A **substitution instance** of an [argument form](#def-argument-form) is a [logical argument](#def-logical-argument) made by putting a [proposition](../chapters/propositional-logic.llms.md#def-proposition) in place of each letter, the same proposition everywhere that letter appears [\[4\]](#ref-wikipedia_substitution_logic). We also say that the logical argument has that form.

> **NOTE:**
>
> **Example 8 (The form of an argument)**  
>
> The [logical argument](#def-logical-argument) of [Example 1](#exm-logical-argument) is a [substitution instance](#def-substitution-instance) of the [argument form](#def-argument-form)
>
> $$\frac{P \Rightarrow Q, \quad P}{Q},
> \tag{3}$$
>
> with “$n$ is even” in place of $P$ and “$n^2$ is even” in place of $Q$.

> **NOTE:**
>
> **Definition 7 (Rule of inference)**  
>
> A **rule of inference** is an [argument form](#def-argument-form) for which, in every [substitution instance](#def-substitution-instance), the [premises](#def-premise) [logically entail](#def-logical-entailment) the [conclusion](#def-conclusion) [\[5\]](#ref-wikipedia_rule_of_inference).

> **NOTE:**
>
> **Example 9 (Modus ponens)** The [argument](#def-logical-argument) of [Exercise 1](#exr-valid-arguments) has the [argument form](#def-argument-form) $$\frac{P \Rightarrow Q, \quad P}{Q},$$ called modus ponens. It is a rule of inference ([Definition 7](#def-rule-of-inference)): by [Solution 1](#sol-valid-arguments), its premises entail its conclusion for any propositions $P$ and $Q$, not only for tests and builds.

> **NOTE:**
>
> **Example 10 (A form that is not a rule of inference)**  
>
> The [argument form](#def-argument-form)
>
> $$\frac{P \Rightarrow Q, \quad Q}{P}$$
>
> is not a [rule of inference](#def-rule-of-inference). In the row of the [truth table](../chapters/propositional-logic.llms.md#def-truth-table) where $P$ is false and $Q$ is true, both [premises](#def-premise) are true, by the definition of [implies](../chapters/propositional-logic.llms.md#def-implies), but the [conclusion](#def-conclusion) $P$ is false. For example, “if $n = 2$, then $n$ is [even](../chapters/sets.llms.md#def-even-odd)” and “$n$ is even” are both true for $n = 4$, but “$n = 2$” is false.

> **NOTE:**
>
> **Theorem 2 (Modus ponens)** For [propositions](../chapters/propositional-logic.llms.md#def-proposition) $P$ and $Q$, this is a [rule of inference](#def-rule-of-inference):
>
> $$\frac{P \Rightarrow Q, \quad P}{Q}$$

> **NOTE:**
>
> *Proof*. By [the definition of implies](../chapters/propositional-logic.llms.md#def-implies), $P \Rightarrow Q$ is false when $P$ is true and $Q$ is false. Both [premises](#def-premise) are true, so $P$ is true and $P \Rightarrow Q$ is true. So $Q$ is not false, and the [conclusion](#def-conclusion) $Q$ is true.

[Figure 1](#fig-modus-ponens-table) checks modus ponens row by row, as [logical entailment](#def-logical-entailment) requires.

Show code

``` downlit
rows <- expand.grid(Q = c(TRUE, FALSE), P = c(TRUE, FALSE))
rows$implies <- !rows$P | rows$Q
rows$row <- seq_len(nrow(rows))
rows$premises_true <- rows$P & rows$implies

columns <- c("P", "P => Q", "Q")
cells <- data.frame(
  row = rep(rows$row, times = 3),
  column = factor(rep(columns, each = nrow(rows)), levels = columns),
  value = c(rows$P, rows$implies, rows$Q),
  premises_true = rep(rows$premises_true, times = 3)
)
cells$label <- ifelse(cells$value, "T", "F")

ggplot2::ggplot(
  cells,
  ggplot2::aes(x = column, y = -row, label = label)
) +
  ggplot2::geom_tile(
    ggplot2::aes(fill = premises_true),
    colour = "grey40",
    width = 0.95,
    height = 0.9
  ) +
  ggplot2::geom_text(size = 4) +
  ggplot2::scale_fill_manual(
    values = c("FALSE" = "white", "TRUE" = "#56B4E9"),
    guide = "none"
  ) +
  ggplot2::scale_x_discrete(position = "top") +
  ggplot2::labs(x = NULL, y = NULL) +
  ggplot2::theme_minimal(base_size = 11) +
  ggplot2::theme(
    panel.grid = ggplot2::element_blank(),
    axis.text.y = ggplot2::element_blank()
  )
```

[![A grid with four rows, one for each choice of truth values of P and Q, and three columns: P, P implies Q, and Q. Each cell reads T for true or F for false. Only the row where P and Q are both true has T in both premise columns, P and P implies Q; that row is shaded, and its Q cell reads T.](rules-of-inference_files/figure-html/modus-ponens-table-plot-1.png)](rules-of-inference_files/figure-html/modus-ponens-table-plot-1.png "Figure 1: Each row is one choice of truth values for the propositions of Theorem 2. Only the shaded row makes both premises of modus ponens true. In that row the conclusion Q is true too.")

Figure 1: Each row is one choice of truth values for the [propositions](../chapters/propositional-logic.llms.md#def-proposition) of [Theorem 2](#thm-modus-ponens). Only the shaded row makes both [premises](#def-premise) of modus ponens true. In that row the [conclusion](#def-conclusion) $Q$ is true too.

> **NOTE:**
>
> **Theorem 3 (Modus tollens)** For [propositions](../chapters/propositional-logic.llms.md#def-proposition) $P$ and $Q$, this is a [rule of inference](#def-rule-of-inference):
>
> $$\frac{P \Rightarrow Q, \quad \neg Q}{\neg P}$$

> **NOTE:**
>
> *Proof*. Suppose both [premises](#def-premise) are true. By the definition of [not](../chapters/propositional-logic.llms.md#def-not), $Q$ is false. By the definition of [implies](../chapters/propositional-logic.llms.md#def-implies), a true $P \Rightarrow Q$ with a false $Q$ needs a false $P$. So $P$ is false, and the [conclusion](#def-conclusion) $\neg P$ is true.

> **NOTE:**
>
> **Example 11 (Modus tollens on a slow page)** “If the cache is warm, then the page loads in under a second” and “the page did not load in under a second” together give “the cache is not warm”, by [modus tollens](#thm-modus-tollens).

> **NOTE:**
>
> Trefor Bazett explains modus ponens and modus tollens in [Logical Arguments - Modus Ponens & Modus Tollens](https://www.youtube.com/watch?v=NTSZMdGlo4g) (9 min) [\[6\]](#ref-bazettdiscrete).
>
> Trefor Bazett checks an argument for validity in [Analyzing an argument for validity](https://www.youtube.com/watch?v=ON7yAw6W9VY) (2 min) [\[6\]](#ref-bazettdiscrete).

> **NOTE:**
>
> **Exercise 9 (The log and the commit)**  
>
> Suppose that these three [statements](../chapters/propositional-logic.llms.md#def-proposition) are true. If the code was committed, then the tests passed. If the tests passed, then the log was updated. The log was not updated.
>
> Which must also be true?
>
> 1.  The code was committed, but the tests failed.
> 2.  Nobody can tell whether the code was committed.
> 3.  The tests passed, but the log is broken.
> 4.  The code was not committed.

> **NOTE:**
>
> *Solution 9*. (d). The log was not updated, so the tests did not pass. The tests did not pass, so the code was not committed. Each step is [modus tollens](#thm-modus-tollens).
>
> - Choice (a) contradicts the first [statement](../chapters/propositional-logic.llms.md#def-proposition).
> - Choice (b) stops too early: the three statements do settle whether the code was committed.
> - Choice (c) contradicts the second statement.

> **NOTE:**
>
> **Theorem 4 (Disjunctive syllogism)** For [propositions](../chapters/propositional-logic.llms.md#def-proposition) $P$ and $Q$, this is a [rule of inference](#def-rule-of-inference):
>
> $$\frac{P \lor Q, \quad \neg P}{Q}$$

> **NOTE:**
>
> *Proof*. Suppose both [premises](#def-premise) are true. By the definition of [not](../chapters/propositional-logic.llms.md#def-not), $P$ is false. By the definition of [or](../chapters/propositional-logic.llms.md#def-or), $P \lor Q$ is true only if $P$ is true or $Q$ is true. So the [conclusion](#def-conclusion) $Q$ is true.

> **NOTE:**
>
> **Theorem 5 (Addition)** For [propositions](../chapters/propositional-logic.llms.md#def-proposition) $P$ and $Q$, this is a [rule of inference](#def-rule-of-inference):
>
> $$\frac{P}{P \lor Q}$$

> **NOTE:**
>
> *Proof*. Suppose the [premise](#def-premise) is true. By the definition of [or](../chapters/propositional-logic.llms.md#def-or), $P \lor Q$ is true when $P$ is true. So the [conclusion](#def-conclusion) $P \lor Q$ is true.

> **NOTE:**
>
> **Theorem 6 (Simplification)** For [propositions](../chapters/propositional-logic.llms.md#def-proposition) $P$ and $Q$, this is a [rule of inference](#def-rule-of-inference):
>
> $$\frac{P \land Q}{P}$$

> **NOTE:**
>
> *Proof*. Suppose the [premise](#def-premise) is true. By the definition of [and](../chapters/propositional-logic.llms.md#def-and), $P \land Q$ is true only if $P$ and $Q$ are both true. So the [conclusion](#def-conclusion) $P$ is true.

> **NOTE:**
>
> **Theorem 7 (Conjunction)** For [propositions](../chapters/propositional-logic.llms.md#def-proposition) $P$ and $Q$, this is a [rule of inference](#def-rule-of-inference):
>
> $$\frac{P, \quad Q}{P \land Q}$$

> **NOTE:**
>
> *Proof*. Suppose both [premises](#def-premise) are true. By the definition of [and](../chapters/propositional-logic.llms.md#def-and), $P \land Q$ is true when $P$ and $Q$ are both true. So the [conclusion](#def-conclusion) $P \land Q$ is true.

> **NOTE:**
>
> **Example 12 (Chaining rules of inference)**  
>
> Suppose these three [premises](#def-premise) are true:
>
> - “if it rains, then the game is cancelled”;
> - “if the game is cancelled, then we go to the museum”;
> - “we do not go to the museum”.
>
> By [modus tollens](#thm-modus-tollens) on the second and third premises, “the game is not cancelled” is true. By modus tollens again, on the first [premise](#def-premise) and the fact derived from them, “it does not rain” is true. So the [conclusion](#def-conclusion) “it does not rain” follows from the premises.

[Table 2](#tbl-inference-rules) collects the six rules.

| Rule | [Premises](#def-premise) | [Conclusion](#def-conclusion) |
|:---|:--:|:--:|
| [modus ponens](#thm-modus-ponens) | $P \Rightarrow Q, \quad P$ | $Q$ |
| [modus tollens](#thm-modus-tollens) | $P \Rightarrow Q, \quad \neg Q$ | $\neg P$ |
| [disjunctive syllogism](#thm-disjunctive-syllogism) | $P \lor Q, \quad \neg P$ | $Q$ |
| [addition](#thm-addition-rule) | $P$ | $P \lor Q$ |
| [simplification](#thm-simplification) | $P \land Q$ | $P$ |
| [conjunction](#thm-conjunction-rule) | $P, \quad Q$ | $P \land Q$ |

Table 2: Common [rules of inference](#def-rule-of-inference), for [propositions](../chapters/propositional-logic.llms.md#def-proposition) $P$ and $Q$

> **NOTE:**
>
> **Exercise 10 (Finding Sam)** Suppose these three [premises](#def-premise) are true:
>
> - “the car is gone”;
> - “if the car is gone, then Sam is at the gym or at work”;
> - “Sam is not at the gym”.
>
> An [argument](#def-logical-argument) from these premises takes two steps:
>
> 1.  Sam is at the gym or at work.
> 2.  Sam is at work.
>
> Name the [rule of inference](#def-rule-of-inference) that each step uses.

> **NOTE:**
>
> *Solution 10*.
>
> 1.  [Modus ponens](#thm-modus-ponens), from the first two [premises](#def-premise).
> 2.  [Disjunctive syllogism](#thm-disjunctive-syllogism), from step 1 and the third premise.

> **NOTE:**
>
> *Remark 6* (Affirming the consequent). The [argument form](#def-argument-form) of [Exercise 2](#exr-valid-arguments-converse), $$\frac{P \Rightarrow Q, \quad Q}{P},$$ is called affirming the consequent, since it concludes $P$ from the [consequent](../chapters/propositional-logic.llms.md#def-implication-conclusion) $Q$ of $P \Rightarrow Q$. It is not a rule of inference ([Definition 7](#def-rule-of-inference)): $P$ false and $Q$ true make its premises true and its conclusion false. It reads like [modus ponens](#thm-modus-ponens), which is why it is a common mistake.

> **NOTE:**
>
> *Remark 7* (Denying the antecedent). The [argument form](#def-argument-form) $$\frac{P \Rightarrow Q, \quad \neg P}{\neg Q}
> \tag{4}$$ is called denying the antecedent, since its second [premise](#def-premise) denies the [antecedent](../chapters/propositional-logic.llms.md#def-implication-premise) $P$ of $P \Rightarrow Q$. It is not a [rule of inference](#def-rule-of-inference) either: it fails for the same values of $P$ and $Q$ as [affirming the consequent](#rem-fallacies). It reads like [modus tollens](#thm-modus-tollens), which is why it is a common mistake.

> **NOTE:**
>
> **Exercise 11 (A tennis court is a rectangle)**  
>
> > If a shape is a square, then it is a rectangle. A tennis court is a rectangle. So a tennis court is a square.
>
> Both [premises](#def-premise) are true, and the [conclusion](#def-conclusion) is false.
>
> Name the mistake in this [argument](#def-logical-argument).

> **NOTE:**
>
> *Solution 11*. The [argument](#def-logical-argument) [affirms the consequent](#rem-fallacies). With $P$ as “a tennis court is a square” and $Q$ as “a tennis court is a rectangle”, it goes from $P \Rightarrow Q$ and $Q$ to $P$.

> **NOTE:**
>
> **Exercise 12 (A tennis court is not a square)**  
>
> > If a shape is a square, then it is a rectangle. A tennis court is not a square. So a tennis court is not a rectangle.
>
> Both [premises](#def-premise) are true, and the [conclusion](#def-conclusion) is false.
>
> Name the mistake in this [argument](#def-logical-argument).

> **NOTE:**
>
> *Solution 12*. The [argument](#def-logical-argument) [denies the antecedent](#rem-denying-the-antecedent). With $P$ as “a tennis court is a square” and $Q$ as “a tennis court is a rectangle”, it goes from $P \Rightarrow Q$ and $\neg P$ to $\neg Q$.

# Definitions on this page

- [Definition 1 (Logical argument)](#def-logical-argument)
- [Definition 2 (Premise)](#def-premise)
- [Definition 3 (Conclusion)](#def-conclusion)
- [Definition 4 (Logical entailment, logical consequence, deductive consequence)](#def-logical-entailment)
- [Definition 5 (Argument form)](#def-argument-form)
- [Definition 6 (Substitution instance)](#def-substitution-instance)
- [Definition 7 (Rule of inference)](#def-rule-of-inference)

# References

\[1\]

Wikipedia contributors, “Logical consequence — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Logical_consequence>

\[2\]

Wikipedia contributors, “Material conditional — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Material_conditional>

\[3\]

Wiktionary contributors, “Argument form — Wiktionary, the free dictionary.” 2026. Available: <https://en.wiktionary.org/wiki/argument_form>

\[4\]

Wikipedia contributors, “Substitution (logic) — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Substitution_(logic)>

\[5\]

Wikipedia contributors, “Rule of inference — Wikipedia, the free encyclopedia.” 2026. Available: <https://en.wikipedia.org/wiki/Rule_of_inference>

\[6\]

T. Bazett, “Discrete math (full course: Sets, logic, proofs, probability, graph theory, etc).” YouTube playlist. Available: <https://www.youtube.com/playlist?list=PLHXZ9OQGMqxersk8fUxiUMSIx0DBqsKZS>

Back to top
