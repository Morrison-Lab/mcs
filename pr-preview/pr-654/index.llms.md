# Mathematics for Computational Sciences

Code

Published

Last modified: 2027-01-01 23:35:36 (PST)

# Welcome

This website collects the lecture notes for [CSCI 201](https://catalog.wwu.edu/search_advanced.php?cur_cat_oid=23&search_database=Search&search_db=Search&cpage=1&ecpage=1&ppage=1&spage=1&tpage=1&location=3&filter%5Bkeyword%5D=CSCI%20201), “[Discrete Math](#def-discrete-mathematics) and [Functional Programming](https://morrison-lab.github.io/ifp/chapters/pure-functions.html#def-functional-programming) for [Computer Scientists](#def-computer-science)”, as taught in Winter Quarter 2027 at [Western Washington University](https://www.wwu.edu/) by [Douglas Ezra Morrison](https://d-morrison.github.io/).

> **NOTE:**
>
> **Definition 1 (Discrete mathematics)** **[Discrete mathematics](https://en.wiktionary.org/wiki/discrete_mathematics)** is the part of mathematics that studies objects built from [countable sets](chapters/countable-sets.llms.md#def-countable-set), such as the [integers](chapters/sets.llms.md#def-integers), [finite sets](chapters/cardinality.llms.md#def-finite-set), [propositions](chapters/propositional-logic.llms.md#def-proposition), and [graphs](https://morrison-lab.github.io/dsc/chapters/graphs.html#def-graph-vertices-edges). It contrasts with [calculus](https://en.wikipedia.org/wiki/Calculus), which studies quantities that range over the [real numbers](chapters/sets.llms.md#def-real-numbers), a set that is not countable.

> **NOTE:**
>
> **Example 1 (Discrete and continuous questions)**  
>
> - “Is 91 [prime](chapters/divisibility.llms.md#def-prime)?” is a question of discrete mathematics, because it is about the integers, a countable set. It is not prime: $91 = 7 \cdot 13$.
> - “In how many orders can 3 people stand in line?” is a question of discrete mathematics, because the orders form a finite set.
> - “How fast is a dropped ball falling 2 seconds after it is let go?” is a question of calculus, because it asks for the rate at which the ball’s height changes, and the height changes at every real-number time between 0 and 2, which form a set that is not countable.

> **NOTE:**
>
> **Definition 2 (Computer science)** **[Computer science](https://en.wiktionary.org/wiki/computer_science)** is the study of computers and computation, including:
>
> - how computers are built;
> - the languages used to program them;
> - what they are used for;
> - the mathematical structures that describe computation, such as [algorithms](chapters/expressions-algorithms.llms.md#def-algorithm) and the objects of [discrete mathematics](#def-discrete-mathematics).
>
> A computer scientist is a person who works in computer science.

The notes adapt [Kameron Decker Harris](https://cs.wwu.edu/harri267)’s Fall 2026 lecture notes for the course. His notes on logic, [proofs](chapters/direct-proof.llms.md#def-proof), [sets](chapters/sets.llms.md#def-set), and [induction](chapters/induction.llms.md#def-proof-by-induction) are typed transcriptions of [Scott Wehrwein](https://cs.wwu.edu/wehrwes)’s Spring 2025 handwritten lecture notes. Each chapter’s collapsed **Source** note records what it draws on.

General mathematics that several courses share, such as logic, sets and functions, is defined in these chapters. The [mathematics for data science](https://morrison-lab.github.io/mds/) notes link to these chapters for those definitions.

The course’s other topics have notes of their own:

- [*Introduction to Functional Programming*](https://morrison-lab.github.io/ifp/), with examples in Racket and R, including [what a functional style does well and what it does less well](https://morrison-lab.github.io/ifp/chapters/conclusions.html#sec-why-functional-programming);
- [*Discrete Structures for Computing*](https://morrison-lab.github.io/dsc/): relations, graphs, state machines and finite automata, and trees.

The notes are available in multiple formats:

- **HTML Website**: Navigate using the navbar for easy access to all pages
- **RevealJS Slides**: Each chapter can generate a presentation format with `-slides.html` suffix
- **PDF Handouts**: Each chapter can generate a PDF handout with `-handout.pdf` suffix
- **DOCX Documents**: Each chapter can generate a Microsoft Word document with `.docx` extension

# Further reading

- Lehman et al. [\[1\]](#ref-lehman2015mathematics) is the free textbook of an MIT course that covers much of this site’s material. Its [2018 revision](https://courses.csail.mit.edu/6.042/spring18/mcs.pdf) is released under the CC BY-SA 3.0 license. Its chapters cover [proofs](chapters/direct-proof.llms.md#def-proof), [induction](chapters/induction.llms.md#def-proof-by-induction), [sets](chapters/sets.llms.md#def-set), number theory, counting, and probability.
- [Matthew Eichhorn’s 14 worksheets](https://maeichho.github.io/materials/cs2800/) for Cornell’s Discrete Structures course run from proof techniques to automata. Each one reviews its topic briefly and then gives exercises.

# License

The notes are released under the [Creative Commons Attribution-ShareAlike 4.0 International](https://creativecommons.org/licenses/by-sa/4.0/) license (CC BY-SA 4.0), and their code under the MIT License. The `LICENSE.md` file in the [repository](https://github.com/Morrison-Lab/mcs) says which covers what.

# Definitions on this page

- [Definition 1 (Discrete mathematics)](#def-discrete-mathematics)
- [Definition 2 (Computer science)](#def-computer-science)

# References

\[1\]

E. Lehman, F. T. Leighton, and A. R. Meyer, “Mathematics for computer science.” 2015. Available: <https://ocw.mit.edu/courses/6-042j-mathematics-for-computer-science-spring-2015/>

Back to top
