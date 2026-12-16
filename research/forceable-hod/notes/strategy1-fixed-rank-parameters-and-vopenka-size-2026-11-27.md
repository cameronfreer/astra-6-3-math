# Fixed-rank HOD parameters and the size barrier
27 November 2026. Strategy 1. Research note; the original all-ground question remains open.

## 1. Scope

Let M=L[G] be a set extension of L, let B in L present that extension, let lambda be regular above |B|^L, and let h be generic for the old Add^L(lambda,1) over M. Put V=M[h]. The separately reviewed interval-realization theorem says that the grounds of V admitting a forcing presentation of density below lambda are exactly N[h], for L subseteq N subseteq M. All are non-self-HOD. The reviewed upward argument says that no forcing over V of density below lambda can force V=HOD: its order has an old M presentation, so it commutes with the old homogeneous Add forcing.

The present note asks what happens if a parameter b witnessing V=HOD_b has bounded rank. It also records a quantitative Vopenka presentation, which applies after real compression. Neither result proves the original implication.

## 2. No small HOD parameter in the uncompressed barrier model

The reviewed oldness lemma gives no new ordinal sequences of length below lambda from M to V. Consequently H_lambda^V is contained in M. To see the latter, code a transitive closure of size mu<lambda by a well-founded extensional relation on mu, with a distinguished node. The relation is an old ordinal sequence. Its Mostowski collapse is absolute and gives the original set inside M.

For every b in M, homogeneity of the old Add forcing, with b as a check parameter, gives HOD_b^V subseteq M. In particular h is not ordinal definable from b. Thus

    V=HOD_b  implies  b notin H_lambda^V.

For a fixed ordinal rho, the stronger hypothesis |V_rho^M|^M<lambda gives V_rho^V=V_rho^M. Induct on the hierarchy, using that no new subset of an old set of size below lambda is added. Hence no b in V_rho^V can witness V=HOD_b.

This has a precise quantifier scope: with M and rho fixed, choosing lambda above |V_rho^M| rules out such a parameter in this construction. Rank alone, without a bound on the size of the old rank segment, is not a hereditary-size bound. The result does not assert that every model with a low-rank HOD parameter has a self-HOD ground.

## 3. Quantitative Vopenka presentation

Lemma. Suppose V=HOD_b and b belongs to an ordinal-definable set S. Then V is a forcing extension of H=HOD^V by a forcing P in H whose cardinality, computed in V, is at most 2^{|S|}.

Proof. For each nonempty ordinal-definable X subseteq S choose its canonical least ordinal definition code c_X. Use one code per X. These codes form a set P of ordinals, and the order c_X<=c_Y iff X subseteq Y is ordinal definable. Thus both P and its order belong to H. The underlying code assignment is injective into P(S), so |P|^V<=2^{|S|}.

Let G_b={c_X : b in X}. Finite intersections show that this is a filter. If D in H is dense in P, the union U_D of the sets represented in D is an ordinal-definable subset of S: D is ordinal definable, and decoding least definition codes is uniformly definable in V. If U_D were not all of S, its nonempty ordinal-definable complement would be a condition. Density would put a member of D inside that complement, a contradiction. Hence G_b meets D and is H-generic.

Every ordinal set A in V has a definition
    xi in A iff phi(xi,b,delta)
on a fixed ordinal domain theta, with ordinal parameters included in delta. For each xi<theta form the ordinal-definable section
    X_xi={s in S : phi(xi,s,delta)}.
Represent the empty section by a separate zero code. The sequence of section codes is an ordinal-coded, ordinal-definable set, hence belongs to H. Membership of its nonzero entries in G_b recovers A. Thus every ordinal set of V belongs to H[G_b]. Choice coding and well-founded collapse give V=H[G_b].

The size bound is external, computed in V. If lambda is a V-cardinal and |P|^V<lambda, then the H-cardinal of P is also an ordinal below lambda: otherwise an H-injection lambda into P would persist in V. Hence this is also a below-lambda presentation in the sense used by the small-ground argument.

Applications:
* b in V_rho gives the bound 2^{|V_rho|}.
* A real b gives the sharper bound 2^{2^{aleph_0}}, by taking S=2^omega.
* More generally, b subseteq mu gives 2^{2^{|mu|}}.

This is a direct argument. It uses no assertion that H is self-HOD, and no assertion that a small forcing makes V self-HOD.

## 4. The actual retained-cardinal compressed model

Use the separately reviewed original Section 3 setup:
    M=L[a], W=L[H], V=M[h], U=V[r]=L[r],
where U preserves lambda=aleph_(omega+1), satisfies GCH, and the invariant projection H is OD in U. Here W is the reviewed proper self-HOD ground extracted from the old KL forcing.

Because r is a real and U=L[r], U=HOD_r^U. Section 3 supplies a presentation of U over D=HOD^U with forcing size in U at most aleph_2^U, which is below lambda. Every proper initial segment of h belongs to L, while lambda is regular in U. The standard fresh-function argument therefore gives h in D: select, for each initial segment, a condition deciding that segment to its old value; one condition occurs cofinally often because the whole forcing has size below lambda; its ground-definable union recovers h.

Also H is OD in U and is a set of ordinal codes, so H belongs to D. Thus

    W[h] subseteq HOD^U.

The reviewed intersection trichotomy with V consequently sharpens to

    HOD^U intersect V is either W[h] or V.

The alternative L[h] is excluded because W[h] is a proper extension of L[h]. This is an additional normalization of the HOD ground, not an extraction theorem: HOD^U may fail V=HOD internally.

## 5. What is and is not preserved by real compression

The compressed model has a real HOD parameter, unlike the uncompressed barrier model. This does not contradict Section 2: real compression adds new small objects, and the oldness hypothesis used there fails. In particular a small forcing order in U may depend on r and need not belong to M, so the earlier commutation proof of the upward size barrier does not transfer.

The quantitative Vopenka presentation does transfer and gives a small HOD ground. It does not supply a small forcing extension satisfying V=HOD, nor a self-HOD ground. These are different assertions.

The general self-encoding proof in Hamkins--Yao starts at a sufficiently large beth fixed point and iterates coding through larger blocks. It provides no immediate below-aleph_(omega+1) bound in this setup. No such bound is claimed here.

## 6. Sources and status

Primary source: J. D. Hamkins and B. Yao, The contingent HOD dichotomy, arXiv:2611.19573v1 (14 November 2026), https://arxiv.org/html/2611.19573 . Theorem 7 includes forceability, set-parameter HOD, and HOD being a ground; its proof cites Vopenka and gives the self-encoding construction. Question 20 explicitly asks the original unresolved all-ground question.

Sections 2 and 3 are direct deductions written here. Section 4 depends on the previously reviewed original Section 3 preservation/decoder setup, the invariant-projection theorem, and the corrected three-value intersection theorem. The new quantitative consequences are unreviewed.


## 7. Finite HOD iterates: a quantitative consequence

This section is a further direct deduction, submitted for independent review.

Let X be a universe with GCH and X=HOD_r for a real r. Put D_n=HOD^n(X), for finite n. Then X has a forcing presentation over D_n whose underlying forcing set has X-cardinality at most aleph_(2n)^X. The n=0 presentation is trivial; the bound aleph_0 is harmless.

Two ingredients give the induction.

First, suppose X=D[G] and P in D is presented on an infinite ordinal kappa. Replace the name for r by a name which is always a subset of omega and agrees with r below a condition in G. Choose maximal antichains deciding each integer membership. A nice name tau is a subset of omega times P and is coded, together with the order on P, by a subset b of an ordinal of D-cardinality |kappa|^D. Then D=HOD_b^D. Indeed, for every A subseteq theta in D, some formula and ordinal parameters define A from r in X. Some p in G forces this definition. In D, recover A by
    xi in A iff p forces phi(xi,tau,delta).
The order/name parameter b and an ordinal index for p suffice. No claim that b is a real is made.

Second, apply Section 3 inside D, with the OD domain P(kappa)^D. The next forcing, from HOD^D to D, has cardinality in X at most
    2^(2^|kappa|)^X.
This comparison is external: all relevant subsets in D are also subsets in X. The ordinal code set can have large ordinal height, but its X-cardinality is bounded by this expression.

For the induction, choose an ordinal presentation of X/D_n of X-cardinality at most aleph_(2n). The ordinal kappa chosen in D_n has the same X-cardinality as this forcing. The preceding ingredients bound the next factor by aleph_(2n+2), using GCH in X. Compose the two factors. Below a condition in the first generic, the name for the second forcing has its fixed ordinal domain kappa. Conditions with a decided ordinal second coordinate form a dense subset of the iteration, of X-cardinality at most the product of the two underlying cardinalities. This is at most aleph_(2n+2).

Consequently, in the retained U=L[r] model, every D_n is a ground of U with presentation size below lambda=aleph_(omega+1). The fresh-function argument puts h in every D_n. Therefore

    h belongs to the intersection over n<omega of HOD^n(U).

This does not assert that the intersection is a model of ZFC, a ground, self-HOD, or the mantle. In particular, it does not identify the intersection with generic HOD. It gives no further self-HOD-ground extraction.

A corresponding bound without GCH is obtained by iterating the double-power-set cardinal bound, starting from an infinite cardinal large enough to code the initial HOD parameter. The conclusion at lambda requires these finite bounds to stay below lambda; no uniform-in-lambda hypothesis is being imposed.

The uniform presentation of the finite HOD iterates and their intersection is supplied by Hamkins--Yao Theorem 17; no general class satisfaction predicate is assumed here. The general version is in strategy1-parameter-size-bound-for-hod-of-a-ground-2026-11-27.md.

