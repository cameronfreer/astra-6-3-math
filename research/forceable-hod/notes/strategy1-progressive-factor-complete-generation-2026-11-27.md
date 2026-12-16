# Progressive reduced factors completely generate the limit algebra

Date: 27 November 2026. Strategy 1. This complements, rather than contradicts, strategy 5's counterexample to density of their union.

## Setting

Work in L with the old finite column algebras C_n^j, 0<=j<=n+1, decreasing as complete subalgebras with C_n^(n+1) trivial. Let B_k be the complete algebra of the full product of kth column stages n>=k, embedded in B_0 by the canonical complete embeddings. Let A=intersection_k B_k. Write pi_k:B_0->B_k and pi_A:B_0->A for least-upper Boolean projections.

Use the dense full-product rectangles p=(p_n), where each p_n is positive in C_n^0. The kth projection is the rectangle of coordinate projections pi_(n,k)(p_n), n>=k. Compatibility of two such projected rectangles is exactly coordinatewise compatibility. These are properties of the actual old full products, not additional homogeneity assumptions.

For every old function f:omega->omega with f(n)<=n and f(n) tending to infinity, let R_f be the complete algebra of the reduced product (product_n (C_n^(f(n)))^+)/Fin. Its canonical embedding into B_0 has image inside every B_k, hence inside A. In this note identify R_f with that image.

If q=(q_n) is a reduced-product rectangle, its image is the Boolean eventual-tail value

    q* = join_m meet_(n>=m) q_n.

Each q_n here denotes its coordinate Boolean value in B_0. This image is nonzero, since it bounds the positive full rectangle q. The canonical complete projection from each sufficiently low full product supplies the complete embedding of R_f.

## The formula

For a full rectangle p, define

    a(p) = pi_A(p),
    a_f(p) = join_m meet_(n>=m) pi_(n,f(n))(p_n).

Then

    a(p) = meet_(f in F) a_f(p),

where F is the old set of all progressive functions just described.

First, pi_A(b)=join_k pi_k(b) for every b in B_0. The projections increase, and their join equals every tail join, hence belongs to each B_k. It is the least common-algebra upper bound.

For a fixed k and f, eventually f(n)>=k. At those coordinates, pi_(n,k)(p_n)<=pi_(n,f(n))(p_n). Therefore pi_k(p)<=a_f(p), giving a(p)<=a_f(p).

For the reverse, suppose a nonzero b in A is below all a_f(p) and is disjoint from a(p). Choose a full rectangle t<=b in B_0. Then pi_A(t)<=b. For each k, pi_k(t) and pi_k(p) are disjoint, since both lie below their respective disjoint A-projections. Coordinatewise compatibility of the full product supplies an n>=k where the two kth coordinate projections are incompatible.

Recursively choose integers k_i,n_i with k_i>n_(i-1), n_i>=k_i, and

    pi_(n_i,k_i)(t_(n_i)) meet pi_(n_i,k_i)(p_(n_i)) = 0.

Choose an old progressive f with f(n_i)<=k_i for every i. For example a sufficiently slowly increasing step function taking the value i at n_i works, after fixing finitely many initial values. Since lower-level projections retain at least as much information, the same incompatibility holds at level f(n_i). In particular t_(n_i) is disjoint from pi_(n_i,f(n_i))(p_(n_i)).

The n_i are unbounded, so t is disjoint from each tail meet defining a_f(p), and hence from a_f(p) itself. This contradicts t<=b<=a_f(p), proving the formula.

## Complete generation and generic recovery

The set of a(p), for full rectangles p, is dense in A. Every a_f(p) belongs to R_f. The displayed meet formula therefore proves that the smallest complete subalgebra of A containing all R_f is A.

If H is A-generic over L and H_f=H intersect R_f, the uniformly indexed family (H_f:f in F) determines H. For each old p, generic completeness for the old family (a_f(p):f in F) gives

    a(p) in H iff for every f in F, a_f(p) in H_f.

The membership of H on the dense set {a(p)} determines the full generic filter. Thus

    L[H] = L[(H_f:f in F)].

This is a statement about the entire indexed family. It does not say that H belongs to one factor extension or to the union of those extensions, nor that the individual filters or their family are OD.

## Relation to the nondensity counterexample

Strategy 5 constructs a positive a in A such that no positive condition from any R_f lies below a. The formula above uses an old infinite meet over all f, so it is consistent with that counterexample. In L, F has size omega_1, but the factor generics are large new sets; the small size of the indexing set does not make the family old or give an ordinal code of size omega_1.

No weak homogeneity, Cohen equivalence, or self-HOD conclusion for L[H] has been obtained from this complete-generation statement.
