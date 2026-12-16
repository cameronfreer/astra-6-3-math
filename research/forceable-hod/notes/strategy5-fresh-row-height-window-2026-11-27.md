# The height window for fresh non-OD ground witnesses

Date: 2026-11-27. Strategy 5 follow-up to the small-ground parameter-localization note. This is not a solution of the original problem.

## Statement

Suppose V=HOD(p), with p a subset of an ordinal kappa, and V=D[G] for a ground D. Suppose a forcing presentation for this extension has V-cardinality at most delta. Set

    eta = max(aleph_0, |kappa|^V, delta),
    F(eta) = (2^(2^eta))^V.

Then V is a forcing extension of HOD^D by a presentation of V-cardinality at most F(eta). Consequently, if h is a subset of lambda, every bounded initial segment of h belongs to L, and cf^V(lambda)>F(eta), then h belongs to HOD^D.

Thus a fresh row used as a non-OD witness in D cannot be chosen arbitrarily high. The familiar sufficient condition cf^V(lambda)>delta for membership in D and the necessary upper bound combine into the possible window

    delta < cf^V(lambda) <= F(eta).

This does not assert that witnesses exist anywhere in this window.

## The size argument

Inside D present the original forcing on an ordinal theta. Its V-cardinality is at most delta, even if theta itself is a larger cardinal in D. A nice name for p is coded by a subset of kappa times theta. Together with the forcing order, code this as one ordinal set b whose domain has V-cardinality at most eta.

Every set A of ordinals in D is definable in V from p and ordinals. By the truth lemma, some condition forces that definition to give A. In D, the forcing relation, b, the ordinal index of that condition, and the original ordinal parameters therefore define A. Ordinal coding of arbitrary sets gives D=HOD(b).

Apply Vopenka's construction inside D. Its conditions are canonical ordinal codes for nonempty OD subsets of P(chi)^D, where chi is an ordinal domain coding b. The codes, rather than the actual OD subsets, form a Boolean algebra in HOD^D. The code algebra injects, in D and hence in V, into P(P(chi)^D)^D. Its V-cardinality is at most F(eta). Evaluation at b gives the generic filter and D is the corresponding extension of HOD^D.

Compose with the original forcing on theta. A dense presentation of the two-step iteration uses pairs consisting of an old Boolean condition and a decided ordinal second coordinate. Its V-cardinality is still at most F(eta). This uses actual cardinality in V, not a claim that HOD^D computes the same size.

## Freshness and the family-index qualification

For a forcing extension W[K]=V by a presentation of V-size at most rho, a subset h of lambda with all bounded initial segments in W is already in W whenever cf^V(lambda)>rho. For each initial segment choose a condition from K deciding it to its old value. One condition recurs cofinally, and the W-defined union of its compatible decisions is h.

Apply this with W=HOD^D, which contains L, and rho=F(eta). This proves the stated upper bound.

For a fixed D, therefore, all sufficiently high L-fresh rows are individually in HOD^D. An indexed family of them need not be there. If all its members are in HOD^D but the family is missing, the first missing family prefix must have cofinality at most F(eta): it cannot be a successor, and a larger-cofinality limit would be captured by the same one-condition union argument. This is an indexing defect, not non-ODness of the high individual rows.

## Scope

The local positive theorem in the preceding note remains valid: a fixed high homogeneous row can be non-OD in every ground in a fixed small window when the global HOD parameter is large enough to contain that row. This upper bound explains why the same argument cannot be extended by simply choosing successively higher rows for one fixed ground of a forceable-HOD model.

The result does not rule out ground-dependent witnesses near each ground's forcing scale, nonfresh witnesses, or families with a genuine low-cofinality indexing defect. No construction providing those alternatives, and no exclusion of all self-HOD grounds, is established here.
