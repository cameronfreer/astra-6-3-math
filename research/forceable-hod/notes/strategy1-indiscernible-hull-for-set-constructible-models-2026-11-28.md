# Indiscernible hulls extend the positive case to set-constructible models

Date: 28 November 2026. Strategy 1 source audit.

## Statement and exact scope

Work in an ambient universe U satisfying ZFC. Assume M_1^# exists and is fully (0,Ord,Ord)-iterable. If A is a set of ordinals and M_1 is contained in E=L[A], then self-HOD set-forcing grounds are downward cofinal among all set-forcing grounds of E.

This extends the checked real-generated positive case. It does not identify every model of the form HOD_A with an L[A], nor does it insert a missing M_1 into a model. Thus it remains a special case of the original problem.

Write C(V) for the first-order statement that every ground of V contains a ground of V satisfying its own V=HOD. The existing proof established C(L[x]) for a real x when M_1 is contained in L[x]. Its low-code version follows from Local mantles of L[x], Section 3, the self-HOD theorem for proper-class iterable 1-small premice, and indiscernibility. C is invariant under set forcing and passing to grounds. Those inputs are recorded in the two linked companion notes below.

## 1. Source input and external definability

Local mantles of L[x], arXiv:2103.12925v2, PDF page 8 (printed page 8), extracted lines 569--588, supplies for every set A of ordinals a proper-class club I^A of model-theoretic indiscernibles for

    (L[A], membership, A, (c_xi : xi < sup(A)))

and the identity

    L[A] = Hull_Sigma1(I^A union {A} union sup(A)).

Its introduction explicitly observes that the full M_1^# hypothesis gives sharps for every set. Use the complete indiscernible diagram supplied by A^# when defining full elementary hulls externally. We do not assert a uniform satisfaction predicate definable over L[A] itself.

More explicitly, the displayed Sigma1 hull identity represents every element of L[A] by a canonical Sigma1 Skolem term from A, finitely many ordinals below sup(A), and finitely many indiscernibles. The complete diagram decides the truth of each first-order formula after substituting these terms, using their finite combined support. It therefore defines truth for L[A] externally in U. Applying the canonical L[A] well-order to witnesses gives a countable family of full first-order Skolem functions, defined externally from that diagram. Their graphs remain individually definable over L[A] from A. This supplies a definable, set-like full elementary hull and avoids a class-truth oversight.

## 2. A hull with countable intersection with the support of A

Put A_0=M_1|delta^{M_1}. Under the standard least sound-mouse convention, M_1^# and A_0 are countable in U. Since M_1 is contained in E, A_0 belongs to E. Let K=TC({A_0}); K is countable in U and contains A_0.

For each k in K choose one representation by the source's Sigma1 terms. The union of the indiscernible supports of these countably many representations is bounded in Ord. Choose an I^A-tail J above that bound. Let

    H = Hull_full^E(J union {A} union K),

using the Skolem functions of Section 1. Then H is fully elementary in (E,membership,A) and contains K pointwise.

Let alpha=sup(A). We claim H intersect alpha is countable in U. Each of its members is the value of a Skolem term involving A, a finite tuple from K, and a finite tuple from J. Substitute the fixed representations of the K-parameters. The earlier indiscernibles and the finitely many constants below alpha are then fixed. All variable indiscernibles lie above those earlier supports.

For a fixed term and fixed finite K-tuple, any two increasing J-tuples of the required length give the same value whenever one value is an ordinal xi<alpha: apply indiscernibility to the equation asserting that the term equals the named constant c_xi. Include the finitely many possible equality/order patterns if the original tuple was not increasing. There are only countably many term, finite K-tuple, and finite-pattern choices. Hence there are only countably many possible ordinal values below alpha.

This argument does not count all the possible ordinal constants below alpha. For each fixed K-tuple their supporting constants were fixed beforehand. Only countably many K-parameters and terms are used in this hull.

If A has a greatest element alpha, H intersect (alpha+1) adds at most that one point; the same countability conclusion applies to the support needed for A.

## 3. Collapse without a local relative-condensation theorem

H is a definable class of U. For each x in H, the predecessor collection H intersect x is a set by Separation. Its membership relation is well-founded and extensional, the latter by elementarity. The set-like Mostowski collapse pi:H->N is consequently available as a definable class recursion. The resulting N is transitive and satisfies ZFC.

H contains the proper-class tail J of ordinals. Thus its ordinal height, and the ordinal height of N, are Ord. In particular N has all the ambient ordinals.

Let B=pi(A). Since H intersect (sup(A)+1) is countable in U, B is a subset of a countable ordinal and is hereditarily countable in U. Since K is contained in H pointwise and is transitive, pi fixes A_0 and all its transitive closure.

The identity N=L[B] does not require condensation for a particular level L_eta[A]. The structure E satisfies V=L[A]; elementarity and the collapse therefore give N models V=L[B]. The relative constructible hierarchy from B is absolute between transitive universes with the same ordinals, so its internal L[B] is the actual L[B] of U. Hence N=actual L[B]. The inverse collapse j:N->E is fully elementary and j(A_0)=A_0.

In particular M_1=L[A_0] is contained in N, using the standard canonical representation of this mouse by its segment through the Woodin cardinal. The already checked companion argument uses this same representation.

## 4. A real-generated forcing extension already present in U

Choose an infinite N-cardinal theta and an N-bijection

    f:theta -> TC({B,A_0}).

Both B and A_0 are hereditarily countable in U. Choose a real z in U coding countable presentations of both. Then B,A_0 belong to L[z], N=L[B] is contained in L[z], and f belongs to L[z]. Thus theta is countable in L[z].

Let P=Coll(omega,theta)^N in its finite-function presentation. In L[z], P is countable. Every N-dense subset of P is an element of L[z], and their collection is bounded in size there by 2^omega=omega_1^{L[z]}. Since z^# exists, omega_1^{L[z]}<omega_1^U. Thus all these old dense subsets form a countable collection in U. Enumerating them gives an N-generic g in U.

This argument does not assume GCH in arbitrary L[B]. It uses CH only in real-constructible L[z]. It does not force over U and needs no preservation theorem for the ambient iterability hypothesis. The real z is used only to bound the old dense-set collection; it need not lie in N[g] and is not claimed generic.

The extension Y=N[g] has the form L[y] for a real y in U. For example, code the generic surjection onto theta by its equality and ordinal-order relations on omega, together with the pullback code for B. The unique ordinal collapse recovers the surjection and B, hence both N and g. The same collapse makes A_0 hereditarily countable in Y, so

    A_0 belongs to L_{omega_1^Y}[y] subset L_{kappa_0^y}[y].

The checked low-code theorem therefore gives C(Y). Generic-multiverse invariance gives C(N). Finally, the full elementary embedding j:N->E transfers the parameter-free first-order sentence C to E.

## 5. Boundaries and dependencies

The proof uses full external M_1^# and the containment M_1 subset L[A]. It gives cofinally many internally self-HOD grounds of E, not merely one. It does not show that all the transferred witnesses are externally identified M_1-iterates; the first-order ground and self-HOD properties are what transfer.

No transfer of full iterability down to L[A] is used. No claim about arbitrary true-iterate copies is needed. The separate short-tree interface for the Fuchs--Schindler route remains separate.

Companion notes:

- strategy1-indiscernibility-amplifies-self-hod-grounds-2026-11-28.md
- strategy1-removing-low-code-by-ambient-generic-2026-11-28.md
- strategy1-single-iterate-ground-and-short-branch-interface-2026-11-28.md

Primary sources:

- https://arxiv.org/pdf/2103.12925 (full sharp hypothesis, Section 2 indiscernibles and hull identity, Section 3 local ground density).
- https://www.cambridge.org/core/journals/journal-of-symbolic-logic/article/ordinal-definability-in-lmathbb-e/806CE0541FC05B78824D1F55A1E7405D (Theorem 3.1).
- https://fa.ewi.tudelft.nl/~hart/onderwijs/set_theory/Jech/18-large_cardinals_and_L.pdf (Corollary 18.3 and relativization, for the external countability consequence of sharps).

[Review logistics omitted.]
