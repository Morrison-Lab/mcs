# Math for Computer Science

Code

Published

Last modified: 2026-12-13 18:36:04 (PST)

# Welcome

This website collects the lecture notes for [CSCI 201](https://catalog.wwu.edu/search_advanced.php?cur_cat_oid=23&search_database=Search&search_db=Search&cpage=1&ecpage=1&ppage=1&spage=1&tpage=1&location=3&filter%5Bkeyword%5D=CSCI%20201), “[Discrete Math](#def-discrete-mathematics) and [Functional Programming](https://morrison-lab.github.io/ifp/chapters/pure-functions.html#def-functional-programming) for Computer Scientists”, as taught in Winter Quarter 2027 at [Western Washington University](https://www.wwu.edu/) by [Douglas Ezra Morrison](https://d-morrison.github.io/).

> **NOTE:**
>
> **Definition 1 (Discrete mathematics)** **[Discrete mathematics](https://en.wiktionary.org/wiki/discrete_mathematics)** is the part of mathematics that studies objects built from [countable sets](chapters/sets.llms.md#def-countable-set), such as the [integers](chapters/direct-proof.llms.md#def-integers), [finite sets](chapters/sets.llms.md#def-finite-set), [propositions](chapters/propositional-logic.llms.md#def-proposition), and [graphs](https://morrison-lab.github.io/dsc/chapters/graphs.html#def-graph-vertices-edges). It contrasts with [calculus](https://en.wikipedia.org/wiki/Calculus), which studies quantities that range over the [real numbers](chapters/sets.llms.md#def-real-numbers), a set that is not countable.

> **NOTE:**
>
> **Example 1 (Discrete and continuous questions)**  
>
> - “Is 91 [prime](chapters/contrapositive-contradiction.llms.md#def-prime)?” is a question of discrete mathematics, because it is about the integers, a countable set. It is not prime: $91 = 7 \cdot 13$.
> - “In how many orders can 3 people stand in line?” is a question of discrete mathematics, because the orders form a finite set.
> - “How fast is a dropped ball falling 2 seconds after it is let go?” is a question of calculus, because it asks for the rate at which the ball’s height changes, and the height changes at every real-number time between 0 and 2, which form a set that is not countable.

The notes adapt [Kameron Decker Harris](https://cs.wwu.edu/harri267)’s Fall 2026 lecture notes for the course; his notes on logic, proofs, sets and induction are typed transcriptions of Scott Wehrwein’s Spring 2025 handwritten lecture notes. Each chapter’s collapsed **Source** note records what it draws on.

General mathematics that several courses share, such as logic, sets and functions, is defined in these chapters. The [mathematics for data science](https://morrison-lab.github.io/mds/) notes link to these chapters for those definitions.

The course’s other topics have notes of their own:

- [*Introduction to Functional Programming*](https://morrison-lab.github.io/ifp/), with examples in Racket and R, including [what a functional style does well and what it does less well](https://morrison-lab.github.io/ifp/chapters/conclusions.html#sec-why-functional-programming);
- [*Discrete Structures for Computing*](https://morrison-lab.github.io/dsc/): relations, graphs, state machines and finite automata, and trees.

The notes are available in multiple formats:

- **HTML Website**: Navigate using the navbar for easy access to all pages
- **RevealJS Slides**: Each chapter can generate a presentation format with `-slides.html` suffix
- **PDF Handouts**: Each chapter can generate a PDF handout with `-handout.pdf` suffix
- **DOCX Documents**: Each chapter can generate a Microsoft Word document with `.docx` extension

> **NOTE:**
>
> - Stanford’s [CS 103, Mathematical Foundations of Computing](https://web.stanford.edu/class/archive/cs/cs103/cs103.1272/) covers much of this course’s material in its first half: logic, [proofs](chapters/direct-proof.llms.md#def-proof), [sets](chapters/sets.llms.md#def-set), [functions](chapters/functions.llms.md#def-function), [graphs](https://morrison-lab.github.io/dsc/chapters/graphs.html#def-graph-vertices-edges), and [induction](chapters/induction.llms.md#def-proof-by-induction). Its second half covers computability and complexity theory.
> - Rohan Sikand’s [notes for CS 103](https://github.com/rosikand/notes#readme), taken as a student in Spring 2021, follow that course’s lectures.

# License

The notes are released under the [Creative Commons Attribution 4.0 International](https://creativecommons.org/licenses/by/4.0/) license (CC BY 4.0), and their code under the MIT License; the `LICENSE.md` file in the [repository](https://github.com/Morrison-Lab/mcs) says which covers what.

# Definitions on this page

- [Definition 1 (Discrete mathematics)](#def-discrete-mathematics)

# References

Back to top
