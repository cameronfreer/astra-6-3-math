# A simultaneous test for symmetries of initial factors

Assume \(V=\mathrm{HOD}_p\), \(p\subseteq\mu\) for an infinite ordinal \(\mu\). Write \(\nu=(2^{|\mu|})^V\), \(\lambda=(\nu^+)^V\), and \(\mathbb M\) for the mantle. Say a ground \(D\) agrees up to \(\lambda\) if \(V_\lambda^D=V_\lambda^{\mathbb M}\). Such grounds are downward cofinal by [Usuba](https://arxiv.org/abs/1707.05132), as explained in the [presentation lemma](presentation-parameter-and-rigidity-2026-12-11.md).

## One condition for all initial factors

Write \(V=E[G_0]\) via a complete Boolean algebra \(B_0\in E\). Fix a name for \(p\). Choose a single \(b\in G_0\) forcing that the name is a subset of \(\mu\), that \(2^{|\mu|}=\check\nu\) and \(\check\lambda=\check\nu^+\), and that the full generic is uniquely defined from the name by a fixed formula and ordinal parameters. This is possible since the full generic is OD from \(p\) in \(V\). Use \(B=B_0\restriction b\), \(G=G_0\cap B\).

For **every** complete subalgebra \(A\) of \(B\) in \(E\), let \(H=G\cap A\), \(D=E[H]\). Factors chosen before restriction are covered by replacing \(A_0\) with the image \(\{b\wedge x:x\in A_0\}\). Its trace recovers the old trace, and conversely. All automorphisms of ground algebras below are computed in \(E\).

If \(D\) agrees up to \(\lambda\), let \(\Gamma\) consist of the restrictions to \(A\) of automorphisms of \(B\) carrying \(A\) onto itself. With \(C=\mathrm{Fix}_A(\Gamma)\) we have

\[
                        D=E[H\cap C].
\]

There is some \(a\in H\) such that \(C\restriction\pi_C(a)\to A\restriction a\), \(c\mapsto c\wedge a\), is an isomorphism, where \(\pi_C\) is least majorant in \(C\). In particular **no nonidentity automorphism supported inside \(a\) belongs to \(\Gamma\)**. The condition \(b\) precedes the choice of \(A\). The condition \(a\) may depend on \(A\).

## Proof by separating orbits

Every conjugate of \(G\) gives the same extension \(V\). The value of the fixed name for \(p\) determines the conjugate, by the choice of \(b\) and recovery of the original filter by upward closure. Hence the orbit of \(G\) has \(V\)-size at most \(\nu\). The orbit \(\mathcal O=\Gamma.H\) is a set in \(D\), of \(V\)-size at most \(\nu\), by restriction.

Here is the general step for any subgroup \(\Gamma\in E\) of the automorphism group of \(A\) with this orbit bound. Put \(F=H\cap C\). Any subset of an old set given by a \(\Gamma\)-invariant definition from the orbit, old parameters and \(C\)-names belongs to \(E[F]\). Indeed each membership Boolean value is fixed, as the orbit name is invariant up to forced equality and \(C\)-names are fixed pointwise.

Fix an \(E\)-well-order of \(A\). In \(D\), take the set \(S\) of least points of disagreement for all pairs of distinct filters in \(\mathcal O\). This is invariant, so \(S\in E[F]\). Its order type is below \(\lambda\), by the external size bound. The restriction \(H\cap S\), coded in increasing order as a subset of that order type, belongs to \(\mathbb M\) in coded form by rank agreement. Hence \(H\cap S\in E[F]\). Using \(C\)-names for \(S\) and this restriction, take the union of all members of the orbit with that restriction. This subset of \(A\) is invariant and belongs to \(E[F]\). In the actual extension it equals \(H\) by separation. This proves the equality of models.

Choose a \(C\)-name \(\tau\) for \(H\) and \(a\in H\) forcing that the canonical \(A\)-generic equals \(\tau\). For every \(x\in A\),

\[
 a\wedge x=a\wedge\Vert\check x\in\tau\Vert_C .
\]

This proves surjectivity of the claimed map. Injectivity follows from minimality of \(\pi_C(a)\). Any automorphism fixing \(C\) pointwise and preserving \(a\) is therefore the identity below \(a\).

## How many distinct quotients must occur?

Assume further \(E\subseteq\mathrm{HOD}^D\). Suppose \(D\) agrees up to \(\lambda\) and is not self-HOD. Then the full orbit

\[
 \mathcal T=\{\sigma H:\sigma\in\operatorname{Aut}^E(A)\}
\]

has \(V\)-size greater than \(\nu\). Otherwise apply the preceding proof to the full group. The trace on its fixed algebra is OD in \(D\). To see this, \(E\) is definable in \(D\) from an \(E\)-parameter, hence OD. All \(E\)-generics on \(A\) producing \(D\) are conjugate, so their common trace on the fixed algebra is definable in \(D\) from \(E,A\). Genericity and generation can be expressed by old dense sets and old names. For conjugacy use the [cone isomorphism theorem](https://jdh.hamkins.org/common-forcing-extension-via-different-forcing-notions/), shrinking to disjoint cones and swapping them if the filters differ. The trace is hereditarily OD since \(A\in E\subseteq\mathrm{HOD}^D\). Its extension over \(E\) would then be self-HOD.

For \(H'\in\mathcal T\) form in \(D\) the quotient forcing \(Q_{H'}=B/H'\), using the inclusion of \(A\) into \(B\). Each class of \(H'\)'s having isomorphic Boolean completions in \(D\) has **\(D\)-cardinality below \(\lambda\)**. In fact this holds for any family whose quotients each have a nonzero cone isomorphic to the same nonzero complete algebra in \(D\).

To prove it, force over \(D\) with that common algebra. The one generic translates to generics on all those quotients, each producing the very same outer model. Each lifted \(B\)-generic is over \(E\), has its designated trace \(H'\), and gives this outer model since \(E[H']=D\). Thus they are distinct. By the choice of \(b\), the outer model has \(2^{|\mu|}=\nu\), preserves \(\lambda=\nu^+\), and distinguishes all the lifted generics by subsets of \(\mu\). A \(D\)-injection of \(\lambda\) into the family is impossible.

Consequently at least \(\lambda\) distinct isomorphism types of remaining forcings occur in \(V\), counting types **as computed in \(D\)**. Indeed each class has \(V\)-size at most \(\nu\), and the full orbit is larger. This statement does not assert pairwise incompatibility of all the types or that every quotient generates the original \(V\) over \(D\).

## Scope

With \(E\subseteq\mathrm{HOD}^D\), a rigid cone of \(A\) met by \(H\) would make \(D\) self-HOD. On a rigid cone there is a unique generic generating \(D\), by the same conjugacy proof. Thus if \(D\) fails to be self-HOD, the met cone \(a\) above is nonrigid but none of its nontrivial automorphisms extended by the identity lift to automorphisms of \(B\) preserving \(A\). A proof that such a lift must exist in a suitable presentation would suffice. No such theorem for arbitrary iterations is proved here.

The hypothesis \(E\subseteq\mathrm{HOD}^D\) is available by taking a ground sufficiently far below \(D\), since \(\mathrm{HOD}^D\) is a ground by [Hamkins and Yao, Theorem 7](https://arxiv.org/html/2611.19573v1). For the ground parameter and intermediate model facts see [Fuchs, Hamkins and Reitz, Fact 11 and Theorem 12](https://arxiv.org/pdf/1107.4776).
