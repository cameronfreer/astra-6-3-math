# Independent audit of bounded full-parity residual finite powers

17 October 2026. Reviewer: root, independent of the source author.

Source: `work/bounded_full_parity_residual_finite_powers.md`.

Source SHA-256: `D3E123942DF251451BECA6542CE9873C8BF05BDF2EE9E35FEA0DFEB5DEF5232A`.

Verdict: approved. The finite-power theorem, its heterogeneous and independent-product consequences, and the conditional nowhere-Knaster conclusion follow from the specified retained inputs. This is an independent mathematical review within the session, not formal verification or external peer review. The source's historical awaiting-review line is superseded by this audit.

## Actual factors and the published inputs

I read the full source and checked all four retained dependency hashes. They match the pins printed in the source. I also read the retained all-stage factorization, the fixed-topological-sweetness preservation argument, and the nondominating-preextension gap argument.

The specified cutoff-parity factorization applies with initial stage eta, giving the actual complete algebra S_eta and the independent first factor D_eta. The containment J <=_c S_eta follows because earlier cutoff bits are determined by the earlier Hechler reals and b. The remainder after D_eta is the fixed old P_eta followed by full Hechler forcing. It is not the recomputation of P_eta in the Cohen extension.

I checked [Roslanowski and Shelah, *Sweet & sour and other flavours of ccc forcing notions*](https://shelah.logic.at/files/95909/672.pdf), printed page 641. Theorem 4.1.5(2) permits arbitrary common complete embeddings for topologically sweet amalgamation. It does not restrict the base to a Cohen algebra. Proposition 4.1.6(2) supplies the full Hechler successor. The retained Cohen-preservation lemma applies to the fixed old poset and its countable basis, so these inputs establish topological sweetness of F_eta in the D_eta extension.

## Finite powers and products

In that extension, L_eta = J/G_D_eta is the actual complete factor of F_eta. Repeated canonical self-amalgamation over L_eta is therefore topologically sweet and ccc. The common-base factorization is L_eta followed by the finite product of its fixed quotient. Restoring D_eta gives exactly J forcing ccc of (S_eta/G_J)^m. No claim that an old complete algebra remains complete after forcing is needed.

For finitely many different eta_i, choose their maximum. Each smaller quotient embeds completely into that one bounded quotient, and the finite product of these embeddings is complete. Its ccc finite power gives the heterogeneous conclusion.

For the asserted independent finite-support product, the Delta-system argument is valid for an arbitrary set of coordinates. An uncountable family has an uncountable subfamily with one finite support root. The finite root product is ccc, so two root restrictions are compatible, also if some restrictions repeat. Off-root supports are disjoint, and their conditions combine. This product has independent copies as coordinates. It supplies no representation of the increasing union B/G_J.

## The conditional negative conclusion

Under d^M = omega1, the retained gap theorem makes the old-M terminal gap a gap in the J extension. For eta > delta, S_eta contains d_delta and hence its increasing majorant a. The strict gap-filling inequalities hold in the full B extension by terminal domination. Their parameters and witness already belong to the complete S_eta extension; the inequalities are arithmetic and transfer to that intermediate model. Thus every positive quotient cone fills this same old gap. Knaster gap preservation gives nowhere Knasterness.

The negative assertion excludes eta = delta, for which S_delta = J. It uses the old-M gap and the stated dominating-number hypothesis. The positive finite-power assertion has no such hypothesis.

## Limits of the conclusions

The source keeps the necessary distinction between complete generation and forcing density at countable limits. Neither bounded ccc finite powers nor the independent-product corollary proves ccc finite powers of B/G_J. The proof also does not handle two distinct long terminal quotients over a correlated mixed Cohen core. The arbitrary single-Cohen Knaster quotient and the full consistency repair remain unresolved.
