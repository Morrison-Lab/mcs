# Proofs with Sets

Code

Membership, subsets and set equality

Published

Last modified: 2026-12-10 23:55:13 (PST)

> **NOTE:**
>
> Adapted from Kameron Decker Harris’s Fall 2026 lecture notes “Proofs Involving Sets”, which are typed transcriptions of Scott Wehrwein’s Spring 2025 handwritten lecture notes. These come from those notes:
>
> - what to show to prove that an element is in a set given in set-builder notation;
> - the direct and contrapositive outlines of a subset proof;
> - proving set equality by proving that each set is a subset of the other;
> - the theorem that a nonempty factor cancels from both sides of an equation between Cartesian products, with the proof of its first half.
>
> Everything else is new: the exercises, the other examples and theorems, the second half of that proof, the membership test for a set built with an expression, and the section on disproving a claim about sets.

> **NOTE:**
>
> **Exercise 1 (Filter in either order)** A [data pipeline](https://en.wikipedia.org/wiki/Pipeline_(software)) takes the [list](../chapters/recursion.llms.md#def-list) of [integers](../chapters/direct-proof.llms.md#def-integers) $3, 8, 12, 15, 20, 27, 30$ and keeps only some of them. One version first keeps the numbers greater than 10, and then keeps the [odd](../chapters/direct-proof.llms.md#def-odd) numbers among those (each step is a [filter](https://en.wikipedia.org/wiki/Filter_(higher-order_function))). Another version first keeps the odd numbers, and then keeps the numbers greater than 10 among those. Do the two versions keep the same numbers?

> **NOTE:**
>
> *Solution 1*. Yes. The first version keeps $12, 15, 20, 27, 30$, and then $15, 27$. The second version keeps $3, 15, 27$, and then $15, 27$. Both keep $15$ and $27$.
>
> A programmer who wants to run the faster filter first needs more than one list: the two versions should agree on every list. Each version keeps the numbers that are greater than 10 and odd. So the claim is that two [sets](../chapters/sets.llms.md#def-set) described in different ways are equal. A proof of set equality shows that every element of each set is an element of the other (see the [Proving set equality](#sec-set-equality) section below).

# 1 Proving membership

> **NOTE:**
>
> **Exercise 2 (In or out)** Let $T = {\mathopen{}\left\{3k + 2 : k \in \mathbb{Z}\right\}\mathclose{}}$ ([Definition: Set-builder notation with an expression](../chapters/sets.llms.md#def-set-builder-expression)). Prove that $17 \in T$ and that $19 \notin T$.

> **NOTE:**
>
> *Solution 2*. $17 \in T$. An element of $T$ is a number of the form $3k + 2$ with $k$ an integer. Take $k = 5$, which is an integer. Then $3k + 2 = 3 \cdot 5 + 2 = 17$, so $17 \in T$.
>
> $19 \notin T$. Suppose, for contradiction, that $19 \in T$ ([Definition: Proof by contradiction](../chapters/contrapositive-contradiction.llms.md#def-proof-by-contradiction)). Then $19 = 3k + 2$ for some integer $k$. Subtracting 2 from both sides gives $3k = 17$, so $k = 17/3$. But $17/3$ is not an integer, since $3 \cdot 5 = 15 < 17 < 18 = 3 \cdot 6$. This contradicts that $k$ is an integer, so $19 \notin T$.

> **NOTE:**
>
> *Remark 1* (What to show for membership). To prove that $a$ is an element of a set, show that $a$ passes the set’s test:
>
> - for $S = {\mathopen{}\left\{x \in A : P(x)\right\}\mathclose{}}$ ([Definition: Set-builder notation](../chapters/sets.llms.md#def-set-builder)), show that $a \in A$ and that $P(a)$ is true;
> - for $S = {\mathopen{}\left\{x : P(x)\right\}\mathclose{}}$, the same notation with no set $A$ named, show that $P(a)$ is true;
> - for $S = {\mathopen{}\left\{f(k) : k \in A\right\}\mathclose{}}$ ([Definition: Set-builder notation with an expression](../chapters/sets.llms.md#def-set-builder-expression)), find some $k \in A$ with $f(k) = a$.
>
> The last case is an existence proof, so it usually names the $k$ ([Definition: Constructive proof](../chapters/iff-existence-disproof.llms.md#def-constructive-proof)). To prove that $a \notin S$, prove the negation of the test, often by contradiction, as in [Solution 2](#sol-three-k-plus-two).

> **NOTE:**
>
> **Example 1 (A root of a polynomial)** Let $S = {\mathopen{}\left\{x \in \mathbb{R}: 2x^2 - x = 0\right\}\mathclose{}}$. Then $\frac{1}{2} \in S$.
>
> The set has the form ${\mathopen{}\left\{x \in A : P(x)\right\}\mathclose{}}$, so there are two things to show ([Remark 1](#rem-membership)). First, $\frac{1}{2}$ is a real number. Second,
>
> $$\begin{aligned}
> 2 \mathopen{}\left(\frac{1}{2}\right)\mathclose{}^2 - \frac{1}{2}
> &= 2 \cdot \frac{1}{4} - \frac{1}{2}
> \\&= \frac{1}{2} - \frac{1}{2}
> \\&= 0.
> \end{aligned}$$

# 2 Proving a subset

> **NOTE:**
>
> **Exercise 3 (A disk inside a square)** Let $D = {\mathopen{}\left\{(x, y) \in \mathbb{R}\times \mathbb{R}: x^2 + y^2 \le 1\right\}\mathclose{}}$, the points of the plane at distance at most 1 from the origin. Prove that $D \subseteq [-1, 1] \times [-1, 1]$, where $[-1, 1] = {\mathopen{}\left\{x \in \mathbb{R}: -1 \le x \le 1\right\}\mathclose{}}$ ([Definition: Subset](../chapters/sets.llms.md#def-subset), [Definition: Cartesian product](../chapters/sets.llms.md#def-cartesian-product), [Definition: Closed interval](../chapters/sets.llms.md#def-closed-interval)).

> **NOTE:**
>
> *Solution 3*. Let $(a, b) \in D$, so $a$ and $b$ are real numbers with $a^2 + b^2 \le 1$. Then
>
> $$\begin{aligned}
> a^2
> &\le a^2 + b^2
> && \text{(} b^2 \ge 0 \text{)}
> \\&\le 1.
> && \text{(} (a, b) \in D \text{)}
> \end{aligned}$$
>
> If $a > 1$, then $a^2 = a \cdot a > 1 \cdot 1 = 1$, and if $a < -1$, then $a^2 = (-a)^2 > 1$. Neither is possible, so $-1 \le a \le 1$, that is, $a \in [-1, 1]$. The same steps with $a$ and $b$ swapped give $b \in [-1, 1]$. So $(a, b) \in [-1, 1] \times [-1, 1]$. Every element of $D$ is in $[-1, 1] \times [-1, 1]$, so $D \subseteq [-1, 1] \times [-1, 1]$.

> **NOTE:**
>
> *Remark 2* (The shape of a subset proof). By [Definition: Subset](../chapters/sets.llms.md#def-subset), $A \subseteq B$ means the conditional “if $a \in A$, then $a \in B$” is true for every $a$. So a proof of $A \subseteq B$ is a proof of that conditional, either directly ([Definition: Direct proof](../chapters/direct-proof.llms.md#def-direct-proof)):
>
> > Suppose $a \in A$.\
> > $\vdots$\
> > Therefore $a \in B$.\
> > So $A \subseteq B$.
>
> or by contrapositive ([Definition: Proof by contrapositive](../chapters/contrapositive-contradiction.llms.md#def-proof-by-contrapositive)):
>
> > Suppose $a \notin B$.\
> > $\vdots$\
> > Therefore $a \notin A$.\
> > So $A \subseteq B$.
>
> The element $a$ is arbitrary: the proof may use only that $a \in A$ (or that $a \notin B$), nothing else about it.

> **NOTE:**
>
> **Example 2 (A subset proof by contrapositive)** Claim: ${\mathopen{}\left\{(x, y) \in \mathbb{R}\times \mathbb{R}: x + y > 2\right\}\mathclose{}} \subseteq {\mathopen{}\left\{(x, y) \in \mathbb{R}\times \mathbb{R}: x > 1 \text{ or } y > 1\right\}\mathclose{}}$. If two numbers add up to more than 2, at least one of them is more than 1.
>
> We use the contrapositive outline of [Remark 2](#rem-subset-template). Suppose $p \notin {\mathopen{}\left\{(x, y) \in \mathbb{R}\times \mathbb{R}: x > 1 \text{ or } y > 1\right\}\mathclose{}}$. If $p$ is not a pair of real numbers, then $p$ is not in the left-hand set either, since every element of that set is a pair of real numbers. Otherwise $p = (a, b)$ with $a$ and $b$ real, and “$a > 1$ or $b > 1$” is false. By [Theorem: De Morgan’s law for a disjunction](../chapters/equivalence-negation.llms.md#thm-de-morgan-disjunction), $a > 1$ is false and $b > 1$ is false, that is, $a \le 1$ and $b \le 1$, so $a + b \le 1 + 1 = 2$. So $p \notin {\mathopen{}\left\{(x, y) \in \mathbb{R}\times \mathbb{R}: x + y > 2\right\}\mathclose{}}$. So the left-hand set is a subset of the right-hand set.
>
> The contrapositive turns the conclusion “$x > 1$ or $y > 1$”, which does not say which number is large, into the hypothesis “$a \le 1$ and $b \le 1$”, which says something about both.

> **NOTE:**
>
> **Theorem 1 (Subsets of subsets)** Let $A$, $B$ and $C$ be sets. If $A \subseteq B$ and $B \subseteq C$, then $A \subseteq C$.

> **NOTE:**
>
> *Proof*. Suppose $A \subseteq B$ and $B \subseteq C$, and let $a \in A$. Since $A \subseteq B$, $a \in B$ ([Definition: Subset](../chapters/sets.llms.md#def-subset)). Since $B \subseteq C$, $a \in C$. So every element of $A$ is in $C$, and $A \subseteq C$.

> **NOTE:**
>
> **Example 3 (A chain of subsets)** Let $D$ be the disk of [Exercise 3](#exr-disk-square), and let $H = {\mathopen{}\left\{(x, y) \in \mathbb{R}\times \mathbb{R}: x + y \le 2\right\}\mathclose{}}$. [Solution 3](#sol-disk-square) shows that $D \subseteq [-1, 1] \times [-1, 1]$. Every point $(x, y)$ of $[-1, 1] \times [-1, 1]$ has $x \le 1$ and $y \le 1$, so $x + y \le 2$, and so $[-1, 1] \times [-1, 1] \subseteq H$. By [Theorem 1](#thm-subset-transitive), $D \subseteq H$.

# 3 Proving set equality

> **NOTE:**
>
> **Exercise 4 (Absorbing an intersection)** Let $A$ and $B$ be sets. Prove that $A \cup (A \cap B) = A$ ([Definition: Union](../chapters/sets.llms.md#def-union), [Definition: Intersection](../chapters/sets.llms.md#def-intersection)).
>
> Hint: prove that each side is a subset of the other.

> **NOTE:**
>
> *Solution 4*. $A \cup (A \cap B) \subseteq A$. Let $x \in A \cup (A \cap B)$. Then $x \in A$ or $x \in A \cap B$. In the first case, $x \in A$. In the second case, $x \in A$ and $x \in B$, so again $x \in A$. Either way, $x \in A$ ([Definition: Proof by cases, proof by exhaustion](../chapters/direct-proof.llms.md#def-proof-by-cases)).
>
> $A \subseteq A \cup (A \cap B)$. Let $x \in A$. Then “$x \in A$ or $x \in A \cap B$” is true, since its first part is true ([Definition: Or](../chapters/propositional-logic.llms.md#def-or)), so $x \in A \cup (A \cap B)$.
>
> Each side is a subset of the other, so an element is in one side exactly when it is in the other, and the two sets are equal ([Definition: Set](../chapters/sets.llms.md#def-set)).

> **NOTE:**
>
> **Theorem 2 (Equal sets are subsets of each other)** Let $A$ and $B$ be sets. Then $A = B$ if and only if $A \subseteq B$ and $B \subseteq A$.

> **NOTE:**
>
> *Proof*. By [Definition: Set](../chapters/sets.llms.md#def-set), $A = B$ means that every $x$ has $x \in A \Leftrightarrow x \in B$. By [Theorem: A biconditional is two conditionals](../chapters/iff-existence-disproof.llms.md#thm-biconditional-split), that biconditional is the same as “$x \in A \Rightarrow x \in B$, and $x \in B \Rightarrow x \in A$”. A conjunction is true for every $x$ exactly when each of its two parts is true for every $x$. The first conditional, for every $x$, is $A \subseteq B$ ([Definition: Subset](../chapters/sets.llms.md#def-subset)), and the second, for every $x$, is $B \subseteq A$.

> **NOTE:**
>
> *Remark 3* (The shape of a set equality proof). By [Theorem 2](#thm-double-inclusion), a proof of $A = B$ has two parts, each a subset proof ([Remark 2](#rem-subset-template)):
>
> > ($\subseteq$) Suppose $a \in A$.\
> > $\vdots$\
> > Therefore $a \in B$.\
> > \
> > ($\supseteq$) Suppose $a \in B$.\
> > $\vdots$\
> > Therefore $a \in A$.\
> > \
> > So $A = B$.
>
> This is the “if and only if” outline of [Remark: The shape of an “if and only if” proof](../chapters/iff-existence-disproof.llms.md#rem-iff-template), applied to $a \in A$ and $a \in B$.

> **NOTE:**
>
> **Example 4 (Two kinds of odd number)** Claim: ${\mathopen{}\left\{4k + 1 : k \in \mathbb{Z}\right\}\mathclose{}} \cup {\mathopen{}\left\{4k + 3 : k \in \mathbb{Z}\right\}\mathclose{}} = {\mathopen{}\left\{2m + 1 : m \in \mathbb{Z}\right\}\mathclose{}}$.
>
> ($\subseteq$) Let $x$ be in the left-hand side. If $x = 4k + 1$ for some integer $k$, then $x = 2(2k) + 1$. If $x = 4k + 3$ for some integer $k$, then $x = 2(2k + 1) + 1$. Both $2k$ and $2k + 1$ are integers ([Remark: Facts about integers used without proof](../chapters/direct-proof.llms.md#rem-integer-closure)), so either way $x$ is in the right-hand side.
>
> ($\supseteq$) Let $x = 2m + 1$ for some integer $m$. The integer $m$ is even or odd ([Remark: Facts about integers used without proof](../chapters/direct-proof.llms.md#rem-integer-closure)).
>
> - If $m$ is even, then $m = 2j$ for some integer $j$ ([Definition: Even integer](../chapters/direct-proof.llms.md#def-even-odd)), so $x = 2(2j) + 1 = 4j + 1$, and $x \in {\mathopen{}\left\{4k + 1 : k \in \mathbb{Z}\right\}\mathclose{}}$.
> - If $m$ is odd, then $m = 2j + 1$ for some integer $j$ ([Definition: Odd integer](../chapters/direct-proof.llms.md#def-odd)), so $x = 2(2j + 1) + 1 = 4j + 3$, and $x \in {\mathopen{}\left\{4k + 3 : k \in \mathbb{Z}\right\}\mathclose{}}$.
>
> Either way, $x$ is in the left-hand side. So the two sets are equal ([Theorem 2](#thm-double-inclusion)).

> **NOTE:**
>
> **Theorem 3 (A subset is its own intersection)** Let $A$ and $B$ be sets. Then $A \subseteq B$ if and only if $A \cap B = A$.

> **NOTE:**
>
> *Proof*. ($\Rightarrow$) Suppose $A \subseteq B$. We show $A \cap B = A$ with [Theorem 2](#thm-double-inclusion). If $x \in A \cap B$, then $x \in A$ ([Definition: Intersection](../chapters/sets.llms.md#def-intersection)). If $x \in A$, then $x \in B$, since $A \subseteq B$, so $x \in A \cap B$.
>
> ($\Leftarrow$) Suppose $A \cap B = A$, and let $x \in A$. Then $x \in A \cap B$, since the two sets are equal, so $x \in B$. So $A \subseteq B$.

> **NOTE:**
>
> **Example 5 (Intersecting with a larger set)** Let $B = {\mathopen{}\left\{1, 2, 3, 4\right\}\mathclose{}}$.
>
> - ${\mathopen{}\left\{2, 4\right\}\mathclose{}} \subseteq B$, and ${\mathopen{}\left\{2, 4\right\}\mathclose{}} \cap B = {\mathopen{}\left\{2, 4\right\}\mathclose{}}$, as [Theorem 3](#thm-subset-intersection) says.
> - ${\mathopen{}\left\{2, 5\right\}\mathclose{}} \not\subseteq B$, since $5 \notin B$, and ${\mathopen{}\left\{2, 5\right\}\mathclose{}} \cap B = {\mathopen{}\left\{2\right\}\mathclose{}}$, which is not ${\mathopen{}\left\{2, 5\right\}\mathclose{}}$.

> **NOTE:**
>
> **Theorem 4 (De Morgan’s law for a union)** Let $S$ be a set, let $I$ be a nonempty set of indices, and let $A_i$ be a [subset](../chapters/sets.llms.md#def-subset) of $S$ for each $i \in I$. Then the complement of a union is the intersection of the complements ([Wikipedia contributors 2026](#ref-wikipedia_de_morgans_laws)):
>
> $$S \setminus \bigcup_{i \in I} A_i = \bigcap_{i \in I} (S \setminus A_i)$$
>
> With the complement notation of [Definition: Complement](../chapters/sets.llms.md#def-complement), this reads $\mathopen{}\left(\bigcup_{i \in I} A_i\right)\mathclose{}^c = \bigcap_{i \in I} A_i^c$.

> **NOTE:**
>
> *Proof*. Two sets are equal when they have the same elements ([Definition: Set](../chapters/sets.llms.md#def-set)), so it is enough to show that an element $x$ is in the left-hand side [if and only if](../chapters/propositional-logic.llms.md#def-necessary-sufficient) ($\iff$) it is in the right-hand side. Each step applies the definition named at its right: set difference ([Definition: Set difference](../chapters/sets.llms.md#def-set-difference)), union ([Definition: Union](../chapters/sets.llms.md#def-union)) or intersection ([Definition: Intersection](../chapters/sets.llms.md#def-intersection)).
>
> $$\begin{aligned}
> x \in S \setminus \bigcup_{i \in I} A_i
> &\iff x \in S \text{ and } x \notin \bigcup_{i \in I} A_i
> && \text{(set difference)} \\
> &\iff x \in S \text{ and } x \notin A_i \text{ for every } i \in I
> && \text{(union)} \\
> &\iff x \in S \setminus A_i \text{ for every } i \in I
> && \text{(set difference)} \\
> &\iff x \in \bigcap_{i \in I} (S \setminus A_i)
> && \text{(intersection)}
> \end{aligned}$$

> **NOTE:**
>
> **Example 6 (De Morgan’s law for a union of die rolls)**  
>
> In $S = {\mathopen{}\left\{1, 2, 3, 4, 5, 6\right\}\mathclose{}}$, let $A = {\mathopen{}\left\{2, 4, 6\right\}\mathclose{}}$ and $B = {\mathopen{}\left\{1, 2, 3\right\}\mathclose{}}$, as in [Example: Combining sets of die rolls](../chapters/sets.llms.md#exm-set-operations), so $A^c = {\mathopen{}\left\{1, 3, 5\right\}\mathclose{}}$ and $B^c = {\mathopen{}\left\{4, 5, 6\right\}\mathclose{}}$. Then
>
> $$\begin{aligned}
> (A \cup B)^c &= {\mathopen{}\left\{1, 2, 3, 4, 6\right\}\mathclose{}}^c \\
> &= {\mathopen{}\left\{5\right\}\mathclose{}},
> \end{aligned}$$
>
> and
>
> $$\begin{aligned}
> A^c \cap B^c &= {\mathopen{}\left\{1, 3, 5\right\}\mathclose{}} \cap {\mathopen{}\left\{4, 5, 6\right\}\mathclose{}} \\
> &= {\mathopen{}\left\{5\right\}\mathclose{}},
> \end{aligned}$$
>
> as [De Morgan’s law for a union](#thm-de-morgan) says.

> **NOTE:**
>
> **Theorem 5 (De Morgan’s law for an intersection)** Let $S$ be a set, let $I$ be a nonempty set of indices, and let $A_i$ be a [subset](../chapters/sets.llms.md#def-subset) of $S$ for each $i \in I$. Then the complement of an intersection is the union of the complements ([Wikipedia contributors 2026](#ref-wikipedia_de_morgans_laws)):
>
> $$S \setminus \bigcap_{i \in I} A_i = \bigcup_{i \in I} (S \setminus A_i)$$
>
> With the complement notation of [Definition: Complement](../chapters/sets.llms.md#def-complement), this reads $\mathopen{}\left(\bigcap_{i \in I} A_i\right)\mathclose{}^c = \bigcup_{i \in I} A_i^c$.

> **NOTE:**
>
> *Proof*. As in the proof of [De Morgan’s law for a union](#thm-de-morgan), it is enough to show that an element $x$ is in the left-hand side [if and only if](../chapters/propositional-logic.llms.md#def-necessary-sufficient) ($\iff$) it is in the right-hand side. Each step applies the definition named at its right: set difference ([Definition: Set difference](../chapters/sets.llms.md#def-set-difference)), intersection ([Definition: Intersection](../chapters/sets.llms.md#def-intersection)) or union ([Definition: Union](../chapters/sets.llms.md#def-union)).
>
> $$\begin{aligned}
> x \in S \setminus \bigcap_{i \in I} A_i
> &\iff x \in S \text{ and } x \notin \bigcap_{i \in I} A_i
> && \text{(set difference)} \\
> &\iff x \in S \text{ and } x \notin A_i \text{ for some } i \in I
> && \text{(intersection)} \\
> &\iff x \in S \setminus A_i \text{ for some } i \in I
> && \text{(set difference)} \\
> &\iff x \in \bigcup_{i \in I} (S \setminus A_i)
> && \text{(union)}
> \end{aligned}$$

> **NOTE:**
>
> **Example 7 (De Morgan’s law for an intersection of die rolls)**  
>
> With $S$, $A$ and $B$ as in [Example 6](#exm-de-morgan),
>
> $$\begin{aligned}
> (A \cap B)^c &= {\mathopen{}\left\{2\right\}\mathclose{}}^c \\
> &= {\mathopen{}\left\{1, 3, 4, 5, 6\right\}\mathclose{}},
> \end{aligned}$$
>
> and
>
> $$\begin{aligned}
> A^c \cup B^c &= {\mathopen{}\left\{1, 3, 5\right\}\mathclose{}} \cup {\mathopen{}\left\{4, 5, 6\right\}\mathclose{}} \\
> &= {\mathopen{}\left\{1, 3, 4, 5, 6\right\}\mathclose{}},
> \end{aligned}$$
>
> as [De Morgan’s law for an intersection](#thm-de-morgan-intersection) says.

> **NOTE:**
>
> **Theorem 6 (Canceling a factor of a Cartesian product)** Let $A$, $B$ and $C$ be sets with $C \ne \emptyset$. If $A \times C = B \times C$, then $A = B$ ([Definition: Cartesian product](../chapters/sets.llms.md#def-cartesian-product)).

> **NOTE:**
>
> *Proof*. Suppose $A \times C = B \times C$. Since $C \ne \emptyset$, there is some $c \in C$ ([Definition: Empty set](../chapters/sets.llms.md#def-empty-set)).
>
> ($\subseteq$) Let $a \in A$. Then $(a, c) \in A \times C$. Since $A \times C = B \times C$, also $(a, c) \in B \times C$, so $(a, c) = (b, c')$ for some $b \in B$ and $c' \in C$ ([Definition: Cartesian product](../chapters/sets.llms.md#def-cartesian-product)). Two ordered pairs are equal only when their first entries are equal ([Definition: Ordered pair](../chapters/sets.llms.md#def-ordered-pair)), so $a = b$, and $a \in B$.
>
> ($\supseteq$) Let $b \in B$. Then $(b, c) \in B \times C = A \times C$, so $b \in A$, by the same steps with $A$ and $B$ swapped.
>
> So $A = B$ ([Theorem 2](#thm-double-inclusion)).

> **NOTE:**
>
> **Example 8 (Why** $C$ must not be empty) The condition $C \ne \emptyset$ in [Theorem 6](#thm-cartesian-cancel) is needed. Let $A = {\mathopen{}\left\{1\right\}\mathclose{}}$, $B = {\mathopen{}\left\{2\right\}\mathclose{}}$ and $C = \emptyset$. A pair in $A \times C$ would need a second entry in $C$, and $C$ has none, so $A \times C = \emptyset$, and likewise $B \times C = \emptyset$. So $A \times C = B \times C$, but $A \ne B$.
>
> The proof uses the condition in its first step, to find an element $c \in C$.

# 4 Disproving a claim about sets

> **NOTE:**
>
> **Exercise 5 (Regrouping differences)** Show that the claim “for all sets $A$, $B$ and $C$, ${A \setminus \mathopen{}\left({B \setminus C}\right)\mathclose{}} = {\mathopen{}\left({A \setminus B}\right)\mathclose{} \setminus C}$” is false ([Definition: Set difference](../chapters/sets.llms.md#def-set-difference)).

> **NOTE:**
>
> *Solution 5*. A counterexample ([Definition: Counterexample](../chapters/predicates-quantifiers.llms.md#def-counterexample)) is one choice of $A$, $B$ and $C$ for which the two sides differ. Let $A = B = C = {\mathopen{}\left\{1\right\}\mathclose{}}$. Then
>
> $$\begin{aligned}
> {A \setminus \mathopen{}\left({B \setminus C}\right)\mathclose{}}
> &= {{\mathopen{}\left\{1\right\}\mathclose{}} \setminus \mathopen{}\left({{\mathopen{}\left\{1\right\}\mathclose{}} \setminus {\mathopen{}\left\{1\right\}\mathclose{}}}\right)\mathclose{}}
> \\&= {{\mathopen{}\left\{1\right\}\mathclose{}} \setminus \emptyset}
> \\&= {\mathopen{}\left\{1\right\}\mathclose{}},
> \end{aligned}$$
>
> while
>
> $$\begin{aligned}
> {\mathopen{}\left({A \setminus B}\right)\mathclose{} \setminus C}
> &= {\mathopen{}\left({{\mathopen{}\left\{1\right\}\mathclose{}} \setminus {\mathopen{}\left\{1\right\}\mathclose{}}}\right)\mathclose{} \setminus {\mathopen{}\left\{1\right\}\mathclose{}}}
> \\&= {\emptyset \setminus {\mathopen{}\left\{1\right\}\mathclose{}}}
> \\&= \emptyset.
> \end{aligned}$$
>
> The two sides differ, so the claim is false.

> **NOTE:**
>
> *Remark 4* (Disproving a claim about all sets). A claim of the form “for all sets $A$, $B$, …, some equation holds” is disproved by one choice of sets for which it fails ([Definition: Disproof](../chapters/iff-existence-disproof.llms.md#def-disproof)). Small sets, such as $\emptyset$ and ${\mathopen{}\left\{1\right\}\mathclose{}}$, are a good place to look. A Venn diagram ([Definition: Venn diagram](../chapters/sets.llms.md#def-venn-diagram)) can suggest where to look: shade each side, find a region shaded on one side only, and put an element in that region.

> **NOTE:**
>
> **Example 9 (A union does not cancel)** Claim to disprove: for all sets $A$, $B$ and $C$, if $A \cup B = A \cup C$, then $B = C$.
>
> Let $A = {\mathopen{}\left\{1\right\}\mathclose{}}$, $B = {\mathopen{}\left\{1\right\}\mathclose{}}$ and $C = \emptyset$. Then $A \cup B = {\mathopen{}\left\{1\right\}\mathclose{}}$ and $A \cup C = {\mathopen{}\left\{1\right\}\mathclose{}}$, so $A \cup B = A \cup C$, but $B \ne C$. So the claim is false.

> **NOTE:**
>
> *Remark 5* (Optional practice: the Set Theory Game). The [Set Theory Game](https://adam.math.hhu.de/g/djvelleman/stg4) is a free browser game in which you prove facts about sets in [Lean](https://lean-lang.org/), a programming language that checks proofs. Like the Natural Number Game, you play it without installing anything, and it saves your progress only in your browser. It is optional practice, not an assignment.
>
> Each of its worlds matches part of these notes:
>
> - Subset World proves that [every set is a subset of itself](../chapters/sets.llms.md#thm-subset-reflexive) and that [a subset of a subset is a subset](#thm-subset-transitive), using the definition of a [subset](../chapters/sets.llms.md#def-subset).
> - Complement World works with [complements](../chapters/sets.llms.md#def-complement), taken in a fixed universal set, and proves that $A \subseteq B$ if and only if $B^c \subseteq A^c$.
> - Intersection World and Union World prove facts about [intersections](../chapters/sets.llms.md#def-intersection) and [unions](../chapters/sets.llms.md#def-union), such as $A \cap B = B \cap A$, each equality by [showing that each side is a subset of the other](#thm-double-inclusion).
> - Combination World proves [De Morgan’s law for a union](#thm-de-morgan), [De Morgan’s law for an intersection](#thm-de-morgan-intersection), and the distributive laws for $\cap$ and $\cup$.
> - Family Intersection World, Family Union World and Family Combination World take the [intersection](../chapters/sets.llms.md#def-indexed-intersection) and the [union](../chapters/sets.llms.md#def-indexed-union) of a [family of sets](../chapters/sets.llms.md#def-collection). The game takes them over the sets in a family $F$ rather than over an index set $I$; the result is the same set when $F = {\mathopen{}\left\{A_i : i \in I\right\}\mathclose{}}$.

# References

Wikipedia contributors. 2026. *De Morgan’s Laws — Wikipedia, the Free Encyclopedia*. <https://en.wikipedia.org/wiki/De_Morgan%27s_laws>.

Back to top
