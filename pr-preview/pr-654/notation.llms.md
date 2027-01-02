# Notation

Code

Published

Last modified: 2027-01-01 23:35:36 (PST)

Mathematical notation is not standardized. This section states the conventions these notes use, and the alternatives you may encounter in other sources.

| symbol | meaning | LaTeX |
|----|----|----|
| $\neg$ | [not](chapters/propositional-logic.llms.md#def-not) | `\neg` |
| $\forall$ | [for all](chapters/predicates-quantifiers.llms.md#def-universal-quantifier) | `\forall` |
| $\exists$ | [there exists](chapters/predicates-quantifiers.llms.md#def-existential-quantifier) | `\exists` |
| $\cup$ | [union](chapters/set-operations.llms.md#def-union), “or” | `\cup` |
| $\cap$ | [intersection](chapters/set-operations.llms.md#def-intersection), “and” | `\cap` |
| $\sum$ | [sum](https://morrison-lab.github.io/mds/algebra-sums.html#sec-summation) | `\sum` |
| $\prod$ | product | `\prod` |
| $\therefore$ | [therefore](chapters/rules-of-inference.llms.md#def-logical-entailment), thus | `\therefore` |
| $\mathopen{}\left\lfloor x\right\rfloor\mathclose{}$ | [floor](chapters/functions.llms.md#def-floor) of $x$: largest [integer](chapters/sets.llms.md#def-integers) less than or equal to $x$ | `\lfloor x \rfloor` |
| ${\mathopen{}\left\lceil x\right\rceil\mathclose{}}$ | ceiling of $x$: smallest [integer](chapters/sets.llms.md#def-integers) greater than or equal to $x$ | `\lceil x \rceil` |
| $\mathbb{1}_{A}(x)$, ${\mathbb{1}\mathopen{}\left(P\right)\mathclose{}}$ | [indicator function](https://morrison-lab.github.io/mds/indicator-functions.html#def-indicator-function): $1$ if condition holds, $0$ otherwise | `\indic{A}(x)`, `\indicp{P}` |

Table 1: Notation used in this book

The symbols that probability and statistics add, such as [expectation](https://morrison-lab.github.io/pds/expectation.html#def-expectation), [conditioning](https://morrison-lab.github.io/pds/probability-basics.html#def-conditional-prob) and [independence](https://morrison-lab.github.io/pds/independence.html#def-indpt), are on the [Notation page of the data science notes](https://morrison-lab.github.io/mds/notation.html).

# 1 Writing math in Quarto

The third column of [Table 1](#tbl-notation-collected) gives the LaTeX command for each symbol. Quarto and R Markdown documents write math in LaTeX syntax: put inline math between single dollar signs, as in `$x^2$`, and displayed equations between double dollar signs, as in `$$x^2$$`. The [equations section of Quarto’s Markdown guide](https://quarto.org/docs/authoring/markdown-basics.html#equations) shows the details. These notes also use shorthand macros, such as `\floor{x}` for $\mathopen{}\left\lfloor x\right\rfloor\mathclose{}$, defined in the `latex-macros` submodule’s `macros.qmd`.

# 2 Subscripts and parentheses

> **NOTE:**
>
> *Remark 1* (Our convention for subscripts and parentheses). Subscripts and parentheses both attach extra information to a symbol, and sources divide the work between them differently. These notes follow two rules of thumb:
>
> - A subscript names which member of an [indexed family](chapters/subsets.llms.md#def-indexed-family) we mean. It holds an index, such as the $i$ in $x_i$, or a parameter that picks one [function](chapters/functions.llms.md#def-function) or distribution out of the family, such as the $\theta$ in $f_\theta$.
> - Parentheses hold the input a function is evaluated at, as in $f(x)$.
>
> Under these rules, $f_\theta(x)$ reads “the member of the family labeled $\theta$, evaluated at $x$”. The [notation choices page](https://morrison-lab.github.io/macros/notation-choices.html#sec-subscripts-parentheses) gives the reason for this split and explains how to read a source that divides the work differently.

The [Notation Across Sources page](https://morrison-lab.github.io/macros/notation-across-sources.html#sec-notation-subscripts) of the macros site tabulates our form of each object beside the other forms you may encounter.

# 3 Further reading

For the logical symbols and [proof](chapters/direct-proof.llms.md#def-proof) conventions used in these notes (whose [definitions](chapters/direct-proof.llms.md#def-definition) are in the [Propositional Logic](chapters/propositional-logic.llms.md) chapter and the [Predicates and Quantifiers](chapters/predicates-quantifiers.llms.md) chapter):

- Velleman [\[1\]](#ref-velleman2019prove) explains how mathematical [statements](chapters/propositional-logic.llms.md#def-proposition) are built from [logical connectives](chapters/propositional-logic.llms.md#def-logical-connective) and [quantifiers](chapters/predicates-quantifiers.llms.md#def-quantifier), and how to read and write them.
- Barker-Plummer et al. [\[2\]](#ref-barkerplummer2011language) covers the same symbols as a formal language, with [propositional logic](chapters/propositional-logic.llms.md#def-propositional-logic) (the logic of [connectives](chapters/propositional-logic.llms.md#def-logical-connective)) and [first-order logic](chapters/predicates-quantifiers.llms.md#def-first-order-logic) (which adds quantifiers).

For [set](chapters/sets.llms.md#def-set) and [function](chapters/functions.llms.md#def-function) notation, see these chapters:

- the [Sets](chapters/sets.llms.md) chapter;
- the [Cardinality](chapters/cardinality.llms.md) chapter;
- the [Subsets](chapters/subsets.llms.md) chapter;
- the [Cartesian Products](chapters/cartesian-products.llms.md) chapter;
- the [Set Operations](chapters/set-operations.llms.md) chapter;
- the [Functions](chapters/functions.llms.md) chapter;
- the [Countable and Uncountable Sets](chapters/countable-sets.llms.md) chapter.

# References

\[1\]

D. J. Velleman, *How to prove it: A structured approach*, 3rd ed. Cambridge University Press, 2019. doi: [10.1017/9781108539890](https://doi.org/10.1017/9781108539890).

\[2\]

D. Barker-Plummer, J. Barwise, and J. Etchemendy, *Language, proof and logic*, 2nd ed. Stanford, CA: CSLI Publications, 2011. Available: <https://www.amazon.com/dp/1575866323>

Back to top
