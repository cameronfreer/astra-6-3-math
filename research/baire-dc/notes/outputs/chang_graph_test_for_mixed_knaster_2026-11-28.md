# A single Chang-model formula detects failure of the mixed Knaster property

28 November 2026

Let \(V=M[e]\) be the fixed terminal model in the two-Hechler construction and \(P=B/G_A\) its remaining forcing. Work in \(V\) with its Cohen algebra \(C\). A full-support endpoint is presented by a complete embedding \(j:C\to\operatorname{RO}(P)\). For the common \(C\)-generic \(z\), put \(W=V[z]\) and \(T_j=\operatorname{RO}(P)/j[G_C]\) in \(W\). Each \(T_j\) is ccc. Use the fixed selector embedding \(j_*\) whose quotient is forced to have precaliber \(\omega_1\) under the prepared hypotheses in \(M\). For the graph theorem below it suffices that \(T_{j_*}\) is forced Knaster. [Selector theorem](first_agreement_mixed_quotient_2026-11-27.md)

**Theorem.** For a specified \(j\), the following are equivalent.

1. \(C\) forces that \(T_j\) is Knaster.
2. For every \(V\)-coded array \(S\) of Cohen edge names for a graph on \(\omega_1\), the \(j\)- and \(j_*\)-presentations cannot make opposite decisions about the following formula on conditions with overlapping positive Cohen projections:
   \[
   \varphi(S,z) = \text{“the graph read from \(S\) at \(z\) has an uncountable clique.”}
   \]
   Truth is evaluated in the \(\omega_1\)-Chang model of the corresponding immediate full arm extension.

If (1) fails, the two conditions in (2) can be chosen with **exactly the same nonzero Cohen projection**. The detecting parameter \(S\) can depend on the endpoint. Thus the formula is fixed, while the comparison ranges over all the permitted \(\omega_1\)-sequence parameters.

## The graph test for a ccc forcing

Work temporarily in a ground \(W\) with a ccc forcing \(T\). If \(T\) is Knaster, it cannot add an uncountable clique to a graph \(H\) on \(\omega_1\) having no such clique in \(W\). Otherwise choose distinct \(\xi_\alpha<\omega_1\) and conditions \(p_\alpha\) forcing \(\xi_\alpha\) into the proposed clique, recursively below a condition forcing it uncountable. Such a choice can be made beyond the supremum of the earlier vertices. Knaster yields uncountably many pairwise compatible deciding conditions. Every pair of their vertices is an edge of the ground graph, which gives a ground uncountable clique. A ground uncountable clique persists under ccc forcing.

Conversely, if \(T\) fails Knaster, choose a family of positive \(q_\xi\), \(\xi<\omega_1\), with no uncountable linked subfamily. Define \(H\) in \(W\) by giving distinct \(\xi,\eta\) an edge iff \(q_\xi\) and \(q_\eta\) are compatible. There is no uncountable clique in \(W\). Some \(p\in T\) forces
\[
                       I=\{\xi:q_\xi\in G_T\}
\]
uncountable. Otherwise \(T\) would force \(I\) countable, and ccc would give one ground countable set containing it on the whole forcing. This contradicts \(q_\xi\Vdash\xi\in I\) for each \(\xi\). On the positive cone \(p\), \(I\) is an uncountable clique. This step makes a claim on some positive cone, which is all the comparison needs.

## One code shared by both arms

In \(V\), if (1) fails choose \(c\in C^+\) forcing a witness to failure. Choose \(C\)-names for the witness sequence and its compatibility graph; define the graph arbitrarily off \(c\). Each edge Boolean is represented by a set of finite Cohen conditions forcing that edge. Code the vertex pairs, together with these countable sets, by one \(\omega_1\)-sequence \(S\) of ordinals in \(V\). Equivalently use an \(\omega_1\)-sequence of real codes and include the enumeration of pairs. The sets read from these codes are open; they need not be clopen. On a Cohen generic the edge decoding gives the actual named graph. If coding from the original ground is needed, a nice old-terminal name for this sequence can be recorded by \(\omega_1\) countable antichains of real-coded Hechler conditions, with reconstruction using the fixed parameter \(e\).

Work in the common \(C\)-extension on \(c\). There the graph has no uncountable clique. The selector quotient preserves that assertion. The graph test supplies a positive condition of \(T_j\) forcing a clique. By the maximum principle take a name \(\dot p\) for such a condition below \(c\). Transport \((c,\dot p)\) to the \(j\)-presentation of \(P\). Its upper projection is exactly \(c\), since \(c\) forces \(\dot p\) positive. In the selector presentation the Boolean condition \(j_*(c)\) also projects exactly to \(c\), and forces that there is no clique. These are comparisons of the two arms over the common base. Existence of a ccc amalgam is not presupposed.

In the other direction, if both quotients are Knaster, clique truth is preserved and reflected between \(W\) and each arm. For any \(S\), the Boolean decision in either presentation is therefore the image of the same Cohen Boolean in \(V\). Opposite decisions have disjoint projections. In the \(\omega_1\)-Chang model, the graph and all ambient subsets of \(\omega_1\) are present and countability is correctly computed. The same formula with the same parameters consequently has the same truth as in the ambient arm. This uses closure under \(\omega_1\)-sequences. The axiom \(\mathrm{DC}_{\omega_1}\) in isolation does not give the required capture.

## The corresponding test for precaliber

Use a name for a hereditary family \(H\) of finite vertex sets on \(\omega_1\). Ask whether there is an uncountable \(I\) such that every finite subset of \(I\) belongs to \(H\). A precaliber-\(\omega_1\) forcing preserves absence of such an \(I\): choose distinct vertices forced into a purported new witness, then thin the deciding conditions to an uncountable centered family. Each finite set of the selected vertices lies in the old \(H\). For the converse, start with a family of positive \(q_\xi\) with no uncountable centered subfamily and let \(H\) contain precisely the finite sets whose indexed conditions have a common extension. The same generic-index argument gives a positive cone adding a witness. There are only \(\omega_1\) finite sets to code. Since the prepared selector has precaliber, comparison against it for this single formula and every such parameter is equivalent to precaliber of the specified quotient.

## The smaller test needed for the free fork

In \(W\), \(T_0\times T_1\) is ccc iff forcing with \(T_1\) preserves the absence of uncountable cliques in every **incompatibility graph of an \(\omega_1\)-indexed ground family of \(T_0\)-conditions**. Indeed a clique in any such graph is an antichain of the fixed \(T_0\). Conversely, if \(T_1\) adds an uncountable antichain to \(T_0\) on a cone, ccc covering puts its elements in an \(\omega_1\)-sized family from \(W\). Enumerate that family and use its incompatibility graph. Finally \(T_1\times T_0\) is the iteration with the fixed ground order \(T_0\), giving the equivalence. Unlike the preceding Knaster theorem this test concerns only graphs arising from the other actual quotient. The [pasting reduction](mixed_quotient_squares_and_chang_comparison_2026-11-28.md) permits both sides to be tested as cones of a single quotient.

## Implication for the consistency argument

At this fixed parameter model, requiring agreement on **all** Chang formulas for all ordinal-sequence parameters already includes the graph test and would prove the full arbitrary mixed Knaster theorem. Even restricting the comparison to this one formula does so if all \(S\in V\) of the stated type are allowed. Restricting to real parameters or to edge names given by clopen sets has different quantifiers. These results sharpen the project's [overlapping-decision criterion](../work/november/nonfree_chang_comparison.md).

A clique that has been added persists through an \(\omega_1\)-preserving tail. A Knaster tail preserves the absence of an uncountable clique. For the finite-set version use a precaliber tail, or prove preservation of the particular hereditary family directly. An unrestricted ccc joining can itself add the disputed clique above the selector arm, so this immediate-stage test alone does not settle the final Chang model. **Correction, 1 December.** The two-Hechler residual square is ccc for every specified complete factor, as the November 7 argument shows. Individual Knaster and the two full consistency claims remain open here. [November 7 finite-power proof](../work/arbitrary_base_sweet_amalgamation_and_relative_approximation.md)
