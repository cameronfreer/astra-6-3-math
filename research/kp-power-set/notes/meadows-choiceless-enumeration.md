# Removing Choice from the counting argument

The following separates two uses of Choice in [the rank construction](meadows-bz-rank-generalization.md). It removes the first and reduces the second to any one fixed finite Kinna–Wagner principle. The general question when all these principles fail remains open in this argument.

## 1. Countable good models of every countable rank require no Choice

Work inside \(W\models Z+\mathrm{KP}\). Take any fixed finite true theory \(A\) as in the rank construction, omitting ordinal Choice. Keep the existence of ordinal ranks and transitive collapse for well-founded set relations, and the existence of order types of well-orders. All three are provable using full Separation and bounded Collection alone. Let \(G(g)\) define the prescribed low truth real, and call a transitive set \(P\) good if \(P\models A\), \(g\in P\), and \(P\models G(g)\).

The construction of a countable good set model containing a specified real \(s\) uses no Choice. Fix the fair schedule, decide a finite list of formulas with named parameters \(g,s\) and numerals, and always take the least *rank* permitting realization when a witness is required. This determines a particular countable structure without selecting actual realizing tuples in the background. In particular it defines a total, single-valued class operation
\[
           s\longmapsto E(s)\in 2^\omega
\]
giving a membership diagram coding a good transitive \(P_s\ni s\). For definiteness use the increasing enumeration of the least representatives of the diagram's equality classes. There are infinitely many representatives because the fixed numeral constants are distinct.

Let \(\nu\) be countable. Fix a well-order \(d\) on a subset of \(\omega\) of type \(\nu\). Recursively assign a real \(b_i\) to each position by
\[
 b_i=E(s_i),\qquad
 s_i=\{\langle j,t\rangle:j<_d i,\ t\in b_j\}.
\]
The recursion is available without any selection principle. All partial solutions with initial-segment domains are coded in a fixed powerset of a countable set, including a marker for each defined row. They form a set by full Separation. They agree on overlaps by considering a least disagreement. Their union is again a partial solution and must be total, since at a first missing row \(E(s_i)\) supplies an extension.

The transitive model coded by \(b_i\) contains \(s_i\). Hence for every \(j<_d i\) it contains \(b_j\), by arithmetical decoding of row \(j\). This needs no internal knowledge of \(d\), since \(j\) is just a natural number. The model can collapse that code, and by uniqueness its result is the original good model coded by \(b_j\). Consequently the good-model rank of the \(i\)-th model is at least the order type of the predecessors of \(i\).

Finally form the real joining all rows and apply \(E\) once more. This gives a countable good \(P\) of rank at least \(\nu\), including when \(\nu=0\). The least realized countable-model rank at least \(\nu\) must equal \(\nu\), by the good-predecessor argument of the rank construction.

There is consequently no need for countable Choice, or for the regularity of the first uncountable ordinal. Each prescribed constructible real can be coded by a countable ordinal as before, using the countability calculation inside \(L^W\). Analytic transfer from \(W\) to \(L^W\) needs only ranks of trees on the natural numbers in \(L^W\). Determinacy is used inside \(L^W\), where Choice is available.

## 2. Enumeration at every fixed finite Kinna–Wagner degree

For a fixed standard integer \(d\), use the formulation of \(\mathrm{KWP}_d\) saying that each set injects into \(d\)-fold iterated subsets of some ordinal. Without Power Set this is expressed by requiring that the values of the injection have that shape, with no set of all potential values required. This is the fixed finite hierarchy discussed in [Karagila, *Approaching a Bristol Model*, §8](https://www.cambridge.org/core/journals/bulletin-of-symbolic-logic/article/approaching-a-bristol-model/44EADBD5CA28740FED3A8AC7C2704AA9).

**Claim.** If \(U\) is quantifier bounded and \(\mathrm{KP}+U+\mathrm{KWP}_d\) is consistent, it has an extension in which a parameter-free formula defines a class surjection from \(\omega\) to the universe.

Use [Glazer–Meadows, *Loose Inductive Set Theories*, Section 4, through the first step of Lemma 45](https://arxiv.org/pdf/2610.41862#page=37). The rank procedure up to that point works without ordinal Choice. For clarity, the ranks of witness tuples are minimized in the lexicographic order on a fixed finite number of ordinals. One minimizes one successive coordinate at a time, using full Set Induction for a least member of a definable class of ordinals and induction on the tuple length. The realizing tuples need not be selected. The membership diagram is formed by a definable class of finite computations. Its rank assignment precludes a definable subclass without a minimal member. The comparison of the two branches uses only their syntactic decisions and rank constraints. In particular the enumeration of the ordinals at the first step of Lemma 45 is available before the use of well-orderability to code an arbitrary transitive closure.

In the resulting model \(M\), write \(a_i\) externally for the element represented by the constant with internal index \(i\). Every element has such a representative. There are parameter-free definitions in \(M\) of the relation \(E(i,j)\) meaning \(a_i\in a_j\), and of \(B_0(i,y)\) meaning that \(a_i\) is an ordinal and \(a_i=y\). The latter uses the fact that an ordinal equals its own rank. Neither requires that the graph \(i\mapsto a_i\) be defined at this point.

Define formulas for fixed standard \(t\) by
\[
\begin{aligned}
 C_0(y)&\iff y\text{ is an ordinal},&
 C_{t+1}(y)&\iff \forall z\in y\, C_t(z),\\
 B_{t+1}(i,y)&\iff
 \big(\forall j\in\omega\,[E(j,i)\to\exists z\in y\,B_t(j,z)]\big)\\
 &\hspace{1.6em}\land
 \big(\forall z\in y\,\exists j\in\omega\,[E(j,i)\land B_t(j,z)]\big).
\end{aligned}
\]
By external induction on \(t\), \(M\models B_t(i,y)\) holds precisely when \(y=a_i\) and \(M\models C_t(y)\). Both directions follow from extensionality and the fact that every element has a constant representative. The argument applies also to a nonstandard \(M\).

For any \(x\in M\), take an injection of \(\operatorname{tc}(\{x\})\) into \(d\)-fold iterated subsets of an ordinal. Use its range \(A\), the transported membership relation \(S\) on \(A\), and the image \(r\) of \(x\). We have \(C_{d+1}(A)\), \(C_d(r)\), and \(C_{d+3}(S)\), since a Kuratowski pair of two \(C_d\) objects is \(C_{d+2}\). All these constructions are available in KP using the given injection. Its inverse is already the collapse of the rooted relation.

On a triple of indices, recover \(A,S,r\) by the corresponding \(B\) formulas. Output the image of \(r\) under the unique transitive collapse when it exists, with \(\varnothing\) as default if any step fails. Uniqueness of collapse uses set induction and extensionality. Coding triples by numbers gives the required class surjection.

For a transitive set model in the game argument, one can equivalently use [the shorter diagram argument](meadows-rank-diagram-lemma.md) through its ordinal-recovery step. Include \(\mathrm{KWP}_d\) in \(A\), and then use this section in place of its final coding step. This gives the non-tightness conclusion of [the rank construction](meadows-bz-rank-generalization.md) assuming compatibility with \(Z+\mathrm{KP}+\mathrm{KWP}_d\). In fact [the first bad game argument](meadows-first-bad-audit.md) and [the constructible cut proof](meadows-constructible-cuts.md) reduce full Separation in this application to bounded Separation, provided Power Set is retained.

## 3. The remaining issue

The formulas \(B_t\) are given separately for each standard finite \(t\). They have increasing syntactic complexity. The diagram \(E\) is only a definable class on the internal natural numbers. A recursion coding all the graphs of the \(B_t\) as sets would require more than bounded Separation and could itself produce the prohibited set enumeration. Consequently this argument alone does not handle arbitrarily large degrees or a theory requiring failure of every fixed finite Kinna–Wagner principle.
