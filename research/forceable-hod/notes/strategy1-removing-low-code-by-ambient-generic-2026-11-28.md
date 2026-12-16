# Removing the low-code restriction without forcing the ambient universe

Date: 28 November 2026. Audit.

## Statement

Assume in an ambient universe U that M_1^# exists and is fully (0,Ord,Ord)-iterable. Let x be a real in U and suppose M_1 is contained in X=L[x]. Then self-HOD set-forcing grounds of X are downward cofinal among all its set-forcing grounds.

The earlier indiscernibility proof established this under the additional condition A=M_1|delta^{M_1} belongs to L_{kappa_0^x}[x]. The argument below removes that additional condition. It does not remove the hypothesis that M_1 is contained in X.

## 1. Existing positive input

Local mantles of L[x], arXiv:2103.12925v2, Section3, pp12--13 of the PDF, explicitly proves that F_c intersect L[x] is dense among the <kappa_0^x grounds under the low-code assumption. Each resulting ground is a genuine M_1-iterate and therefore self-HOD by Ordinal definability in L[E], Theorem3.1. Uniform ground definability expresses this conclusion as one first-order statement S(kappa). Silver x-indiscernibility transfers S(kappa_0^x) to all x-indiscernibles, proving downward cofinality.

The later Section3 argument does not on its face eliminate the initial low-code input: PDF p14, extracted lines1272--1275, explicitly invokes an iterate whose Woodin segment belongs to L_{kappa_0^x}[x]. We therefore use the following separate argument rather than silently dropping that assumption.

## 2. Cofinality is invariant through the set-generic multiverse

Write C(V) for: every set-forcing ground of V contains a set-forcing ground H of V with H satisfying its own V=HOD.

If C(V) and W is a ground of V, then each ground D of W is also a ground of V. Choose H below D by C(V). The intermediate-model theorem shows that H is also a ground of W. Thus C(W).

If C(V) and V[G] is a set-forcing extension, let D be any ground of V[G]. Downward directedness of grounds gives a ground K of V[G] contained in both V and D. The intermediate-model theorem makes K a ground of V. Choose H below K by C(V); composing the forcing extensions makes H a self-HOD ground of V[G] below D. Thus C(V[G]).

This uses ZFC downward directedness and the intermediate-model theorem, not any mouse assumption.

## 3. A collapse generic already in U

Set A=M_1|delta^{M_1}. This is a set of X. Under the standard minimal sound-mouse convention, M_1^# and A are countable in U. Fix an infinite X-cardinal theta and an X-bijection

    f:theta --> TC({A}).

Because A is countable in U, choose a real z in U coding both x and a countable presentation of A. Then X=L[x] is contained in L[z], f belongs to L[z], and TC({A}) is countable there. Consequently theta is countable in L[z]. It follows that

    (theta^+)^X <= omega_1^{L[z]} < omega_1^U.

The first inequality holds because omega_1^{L[z]} is an X-cardinal larger than theta. The second follows from z^#, which exists under the full ambient M_1^# hypothesis. Equivalently, the standard relativized Silver-indiscernible theorem says that omega_1^U is inaccessible in L[z].

Let P=Coll(omega,theta)^X, in the finite-function presentation. X satisfies GCH, so P and the entire set of X-subsets of P have X-cardinalities theta and theta^+, respectively. The displayed inequality therefore makes the collection of all X-dense subsets of P countable in U. Enumerating that collection and applying the elementary descending-condition construction inside U yields an X-generic g that is an element of U.

No forcing extension of U is taken. Thus the original full iterability witness for M_1^# is unchanged, and no preservation theorem is needed.

## 4. The new generator satisfies the low-code hypothesis

Let Y=X[g]. The collapse makes A hereditarily countable in Y. Also Y=L[y] for a real y in U. One explicit y codes x and the comparison relation on omega induced by the generic surjection h:omega-->theta. The quotient by equality, ordered by that comparison relation, has the unique ordinal collapse theta, recovering h and hence g. Therefore this real generates exactly X[g].

Since Y=L[y], relative condensation gives

    HC^Y = L_{omega_1^Y}[y].

Thus A belongs to L_{omega_1^Y}[y], which is contained in L_{kappa_0^y}[y]. The ambient U supplies y^# and still supplies the same fully iterable M_1^#. Apply the earlier low-code theorem to Y. It gives C(Y). By Section2, C(X) follows because X is a ground of Y.

## 5. Exact boundary

The method does not insert a missing M_1 into an arbitrary L[x]. It uses A in X before constructing the collapse. In particular, an ambient real coding A is used only to prove external countability of the OLD dense-set collection; z is not asserted to belong to Y, be X-generic, or be added by the collapse.

This is a special-case consequence of the source local-density theorem. It does not prove the original forceable-HOD implication in arbitrary universes, which need not be real-generated or contain M_1.

Sources:

- https://arxiv.org/pdf/2103.12925 (Section2 on indiscernibles from full M_1^#; Section3 local density)
- https://www.cambridge.org/core/journals/journal-of-symbolic-logic/article/ordinal-definability-in-lmathbb-e/806CE0541FC05B78824D1F55A1E7405D (Theorem3.1)
- https://fa.ewi.tudelft.nl/~hart/onderwijs/set_theory/Jech/18-large_cardinals_and_L.pdf (Corollary18.3 and its relativization)

[Review logistics omitted.]
