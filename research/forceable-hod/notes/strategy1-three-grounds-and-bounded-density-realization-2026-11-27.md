# Three grounds and bounded-density realization

27 November 2026. They use the fixed-algebra, reflected-bounding, and quotient-powers notes in this directory. The original all-ground implication remains unresolved.

## 1. Exact interval for the KL real extension

Let M=L[a] be the stated KL extension, C the finite-flip invariant complete algebra, H its projected generic, and W=L[H]. The reviewed inputs are:
- W/L is nontrivial and countably distributive;
- W is self-HOD and the C-extension is minimal;
- M/W is a ccc quotient Q, and Q squared is ccc in W;
- M/L is real-minimal.

The quotient ccc-square argument is independent of the false ccc-square assertion for the original P over L. In M the old Q is covered by countably many centered sets gamma-inverse[G], because each finite-flip orbit is predense. Thus each finite power Q^n is ccc in M, and hence in W, since Q preserves W's omega_1.

For any ordinal set x in M outside W, Q squared ccc gives a countable I in W with x intersect I outside W. To see this, choose a name for x and a condition forcing it new. Pairs forcing opposite values of some membership bit are dense below the product of that condition with itself. Choose a countable maximal antichain of such pairs, and let I collect their distinguishing ordinals. If some stronger condition fixed x intersect I to an old value, its square would be compatible with one antichain pair, contradicting the two opposite decisions. Real minimality then shows M=W[x].

Now let N be any transitive ZFC intermediate model between L and M. If N has a new real, real minimality gives N=M. Otherwise take x subset Ord in N. Every countable I in W has an enumeration in L, by full countable distributivity of W/L. The code for x intersect I under that enumeration is a real in N, hence belongs to L. Thus x intersect I belongs to L, contradicting the preceding paragraph if x were outside W. Therefore every ordinal set of N belongs to W. Choice in N codes arbitrary sets by ordinal relations; their absolute transitive collapses place all of N in W. Minimality of W/L now gives N=L or W.

Consequently the entire interval is
[L,M]={L,W,M}.
By the intermediate-model theorem these are exactly the grounds of M, with the trivial ground included. Both L and W are self-HOD; M is not.

## 2. Intersections with arbitrary transitive ZF inner models

Let D be a transitive inner model of ZF with the same ordinals in any common outer universe containing M. No ZF assumption about D intersect M is needed. Then
D intersect M is L, W, or M.

If the intersection has a set outside L, choose a rank-minimal such set y. Its elements are all in L, so y is a subset of some V_rho^L. A fixed L-bijection from an ordinal onto V_rho^L codes y by an ordinal set x belonging to both D and M, using Separation alone in D. The code is outside L. Hence L[x] is W or M, and in either case W is contained in D.

If the intersection now has a set outside W, repeat using a rank-minimal such y and a bijection in W onto V_rho^W. Since W is already contained in D, the code lies in both models. It is outside W, so L[x]=M. Thus M is contained in D. The three alternatives follow.

This constrains a crossing ground's intersection with M, not the crossing ground itself.

## 3. Corrected high-input interval

Let lambda be regular and larger than omega_1^L. Let h be old Add^L(lambda,1)-generic mutually generic with a, and put
V=L[h,a], C_old=L[h].

The interval between C_old and V is exactly
{L[h], W[h], V}.
Indeed the old Boolean algebra B=RO(P)^L has size omega_1 in L. The forcing adding h adds no subsets of B, hence no new complete subalgebras. The intermediate-model theorem over L[h] therefore uses a complete subalgebra A already in L. The corresponding model is L[h,G intersect A], and L[G intersect A] is exactly L, W, or M by Section 1.

The analogous rank-minimal coding argument shows that for every transitive ZF D containing L[h],
D intersect V belongs to {L[h], W[h], V}.

This supersedes every earlier two-value intersection claim based on ordinal minimality of the KL extension over L. In particular, L[h,a]/L[h] is NOT ordinal-minimal: W[h] is a proper intermediate model.

## 4. Exact small grounds before the final coder

Suppose V is a set-forcing extension of D by forcing of density less than lambda. Every proper prefix h restricted to alpha belongs to L and hence to D. Since lambda is regular in V, one of fewer than lambda many forcing conditions decides cofinally many prefixes. The union of the values decided by that one condition defines h in D. Thus L[h] is contained in D.

Section 3 now gives exactly three such grounds:
L[h], W[h], and V.
All occur at density less than lambda: old P and the appropriate quotient have dense sets of size at most omega_1, and V is the trivial case.

All three fail V=HOD. In each, h is new over L, W, or M respectively, and old Add^L(lambda,1) remains weakly homogeneous over that base. Its ground bit-flip automorphisms witness this in every outer model. Thus h is not OD in the corresponding extension.

For the final cardinal-preserving coder U over V, the same freshness argument gives L[h] contained in any less-than-lambda ground D, but only the three possibilities for D intersect V follow. One must not identify D itself with that intersection.

If such a D is not contained in V, choose an ordinal-coded X in D outside V. The original final coder's ordinal minimality over V gives U=V[X]. Since V=L[h,a] and h belongs to D, this yields U=D[a]. This part of the earlier crossing-ground reduction survives.

## 5. General bounded-density realization theorem

The preceding phenomenon does not depend on KL forcing. Let M=L[G] be any set-forcing extension by a complete Boolean algebra B in L. Choose a regular lambda>|B|^L, and let h be old Add^L(lambda,1)-generic over M. Then
N maps to N[h]
is an order isomorphism from all transitive ZFC intermediate models in [L,M] onto the grounds of M[h] of forcing density less than lambda.

Regularity of lambda is preserved: B has size less than lambda, and the old closed forcing is less-than-lambda-distributive over the small forcing extension by the usual Easton lemma. Freshness puts h in every small ground. Since L[h] adds no subsets of B, the intermediate complete subalgebra over L[h] is in L. This proves surjectivity. Every N[h] is a small ground via the dense image of the old B in the quotient.

For order reflection, factor B over N. The quotient generic producing M and h are mutually generic over N. Therefore
M intersect N[h]=N.
Intersecting an inclusion N0[h] subset N1[h] with M gives N0 subset N1.

Every N[h] is nonself-HOD, because h is new over N and old Add is weakly homogeneous there. On the other hand M[h]=L[A] for a set of ordinals A, so the usual separate self-encoding set-forcing theorem makes V=HOD set-forceable. This last invocation is not part of the interval-isomorphism proof.

There is a matching upward small-density obstruction. A forcing of density mu<lambda in M[h] can be replaced by a poset coded on mu. Since h adds no less-than-lambda sequences over M, that code belongs to M. Reordering the resulting product leaves h Add-generic over M[H]. Weak homogeneity then makes h non-OD in the final extension. Thus no forcing of density less than lambda can make M[h] self-HOD.

The theorem gives arbitrarily high density thresholds below which neither self-HOD grounds nor self-HOD forcing extensions exist. It does not refute the original unrestricted implication, because L is still a self-HOD set ground.
