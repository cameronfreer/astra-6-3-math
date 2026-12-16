# Family-prefix capture and the diagonal obstruction

Date: 2026-11-27. This note continues the infinitary indexing test. It uses the independently checked fresh-predicate condensation lemma from strategy5-finite-fresh-witness-condensation-obstruction-2026-11-27.md. The small-forcing family argument is proved directly below. The Hamkins-Yao statements cited in Section 6 were freshly read in the primary manuscript.

## 1. Whole bounded families are enough for a small ground

Suppose V=W[G], where the TOTAL forcing from W to V has a dense presentation P in W of size at most delta. Let F be a function with ordinal domain kappa, with cf^V(kappa)>delta. If

    F restricted to alpha belongs to W for every alpha<kappa,

then F belongs to W.

The values of F may be arbitrary sets. No ordinal coding of its range is required. Fix a P-name tau for F. For every alpha<kappa choose p_alpha in G which decides tau restricted to alpha to the actual W-set F restricted to alpha. One condition p makes such decisions unboundedly often, because there are at most delta conditions and cf^V(kappa)>delta.

In W use the forcing relation to define the set of alpha at which p decides this prefix, together with the unique decided values. The set is unbounded, the values are coherent, and their union is a W-function. Since p belongs to G, that union is F.

For a limit kappa, the assumption already implies that every individual value F(i) belongs to W. Listing both conditions separately adds no strength.

## 2. The first missing prefix has small cofinality

Assume instead only that every value F(i) belongs to W, and that F itself does not. Let alpha<=kappa be the least ordinal for which F restricted to alpha is not in W.

This alpha is nonzero. It cannot be a successor: append the old value F(beta) to the old prefix F restricted to beta. It also cannot have cofinality greater than delta in V, by Section 1 applied to this first missing prefix. Finally alpha cannot equal kappa because cf^V(kappa)>delta. Therefore

    alpha<kappa is a limit and cf^V(alpha)<=delta.

This gives the exact bounded obstruction to recovering a high-cofinality family from its individual values. Raising the final index cardinal does not eliminate missing information at earlier small-cofinality limits.

The cofinality bound is sharp. Ordinary Cohen forcing adds a new omega-indexed sequence of old bits, all of whose finite prefixes are old. More generally, under the usual cardinal arithmetic, Add(kappa,1) has density kappa and adds a fresh kappa-sequence.

## 3. A countertest at arbitrarily high final index

Over L take independent generics a for Cohen forcing and h for Add(lambda,1)^L. Fix a regular uncountable kappa in the resulting V=L[a,h], with lambda also regular there. Put W=L[h]. This is a countable-forcing ground of V.

For n<omega put F(n)=h if a(n)=0 and F(n)=lambda\h if a(n)=1. For omega<=i<kappa put F(i)=h.

Every value belongs to W. Every finite prefix belongs to W, since it is a finite tuple of h and its complement. But F restricted to omega does not belong to W: together with h it recovers a. Thus the first missing prefix is exactly omega, although the final domain kappa has arbitrarily large regular cofinality.

Every row is a fresh Add(lambda,1)^L-generic, up to complementation, so rowwise high freshness does not repair the missing family prefix. The final model has V=HOD(p) for a set p coding (a,h), so the countertest does not rely on failure of set-forceability.

## 4. Three different prefix conditions

Let K=L[z], where z is a set of ordinals bounded below the regular heights under discussion. For a family of ordinal subsets there are three different conditions:

1. Every row's bounded ordinal prefixes belong to K.
2. Every whole initial family F restricted to alpha belongs to a candidate ground W.
3. Every bounded diagonal block of the matrix belongs to K.

Condition 1 can place each sufficiently high row in a small ground. Condition 2 places the entire family there by Section 1 when its index cofinality exceeds the total forcing density. Neither implication from condition 1 to condition 2 nor its replacement by a vague diagonal argument is valid. Section 3 is an explicit counterexample.

Condition 3 has a different consequence, given next: when it produces a fresh K-code at a preserved regular height, it rules out a new lower-rank decoder by condensation.

## 5. A diagonal fresh code cannot recover a new small parameter

Suppose lambda is regular uncountable in V, z subset theta<lambda, and F is a family indexed by lambda whose values are subsets of lambda. Assume that for every gamma<lambda the set

    D_gamma = {(i,xi): i<gamma, xi<gamma, and xi belongs to F(i)}

belongs to K=L[z]. Choose a bijection b:lambda times lambda -> lambda in L. For every beta<lambda the inverse image of beta is bounded in both coordinates below some gamma<lambda. This follows from regularity of lambda in L and the size of beta. Define

    A = {b(i,xi): xi belongs to F(i)}.

Then A intersect beta is computed from D_gamma, b and beta, and therefore belongs to K. Also K[F]=L[z,A], since the fixed pairing decodes the complete matrix. Regularity of lambda in V implies its regularity in this inner model.

Apply the fresh-predicate condensation lemma relative to z. Every hereditarily smaller-than-lambda set in L[z,F] belongs to K. In particular no non-K real, or new bounded set of ordinals below lambda, can be reconstructed from this family.

The same reasoning applies if a shorter indexed family is padded by empty rows, or if an alternative diagonal coding genuinely gives a fresh K-subset of a higher regular cardinal. If that higher cardinal exceeds the hereditary size of the entire family, even the entire family must already belong to K. Thus a higher regular code cannot both remain fresh over K and carry a new lower-rank indexing parameter.

A proposal can avoid this particular condensation argument only by dropping its actual hypothesis. For example, bounded diagonal blocks may lie in each relevant W without lying in K, or the members may have sizes which prevent the stated low-rank coding. These are separate construction obligations. They do not follow from rowwise freshness. In particular, a whole horizontal prefix which is new over K and hereditarily smaller than a proposed higher encoding cardinal cannot be recovered from a finite fresh K-packet at that cardinal.

## 6. The exact Hamkins-Yao constraints

Hamkins and Yao explicitly leave the original problem open as Question 20 of [The Contingent HOD Dichotomy](https://arxiv.org/pdf/2611.19573), printed page 25. Their Theorem 16, printed pages 22-23, proves that the mantle equals the generic HOD in the prong where self-HOD is set-forceable. These statements were checked directly in the manuscript on 27 November 2026.

Consequently, in the intended forceable model, recovering one fixed indexed family F in EVERY ground puts F in the mantle and hence in generic HOD. This is stronger than recovering its individual members. If F, together with parameters already in HOD, reconstructs a global parameter p with V=HOD(p), then p is in HOD and V is self-HOD.

If F reconstructs only an old fixed core M, the previously checked fixed-core obstruction still applies. Capture gives M contained in every ground, hence in HOD of every ground. If even one actual ground D has HOD of D contained in M, equality makes M a ground. Then HOD of M is another ground, forcing M to be internally self-HOD. The family-prefix theorem does not bypass this step.

Thus the local answer is positive: genuine old whole prefixes of sufficiently high cofinality determine the family in a small ground. The proposed global application remains unproved. It must supply those whole-prefix facts without a fresh-code condensation contradiction and must avoid collapsing to one uniformly captured nonself core with an exact HOD upper bound. Neither requirement is established by increasing the height of the index alone.
