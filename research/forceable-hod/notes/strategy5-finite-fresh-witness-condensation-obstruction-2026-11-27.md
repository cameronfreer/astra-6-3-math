# Finite fresh witnesses cannot reconstruct a lower-rank base

Date: 2026-11-27. The relative-condensation statement was freshly read in J. D. Monk's Set theory following Jech, Lemma 13.63. This is a new obstruction to the proposed finite-packet capture rule, not a solution of the original problem.

## 1. Relative condensation used here

For a limit theta and an elementary substructure of the predicate structure (L_theta[A], membership, A intersect L_theta[A]), its transitive collapse is L_bar_theta[bar_A], where bar_A is the collapsed predicate. This is the precise version needed; the predicate must be retained in taking the elementary substructure. See [Monk, Set theory following Jech, Lemma 13.63](https://euclid.colorado.edu/~monkd/jech.pdf), PDF page 200, printed page 201. The same statement with finitely many predicates follows by tagging those predicates, or by the same proof in the finite expanded language.

## 2. A fresh predicate adds no hereditarily small sets

Suppose A subset lambda, lambda is regular uncountable in K=L[A], and A intersect alpha belongs to L for every alpha<lambda. Then

    H_lambda of K is contained in L.

Fix x in H_lambda of K. Work inside K. Choose a sufficiently large limit theta with x,A,lambda in L_theta[A]. Starting with TC({x}) pointwise and lambda as a parameter, build an increasing omega sequence of elementary substructures of the predicate structure L_theta[A]. After constructing H_n, put every ordinal below sup(H_n intersect lambda)+1 into the next hull.

At each step the hull has size less than lambda. Regularity and uncountability of lambda keep the union H of these omega many hulls of size less than lambda and keep its lambda-cut bounded. The union is elementary. The closure rule ensures

    H intersect lambda = delta

for an ordinal delta<lambda: whenever an ordinal below lambda occurs in a hull, all its predecessors occur in the next one.

The transitive collapse fixes TC({x}) pointwise and hence fixes x. It also fixes every ordinal below delta. Its image of the predicate A intersect H is exactly A intersect delta. Relative condensation therefore puts x in

    L_bar_theta[A intersect delta] subset L[A intersect delta] = L.

This proves the claim. No forcing genericity assumption on A is used. Regularity is required in the joint L-model used for the hull construction, not merely in some unrelated model.

## 3. Bounded auxiliary predicates and peeling

The same proof works with finitely many lower predicates B_i subset eta_i, where each eta_i<lambda. Let

    K=L[B_0,...,B_m,A],   K_0=L[B_0,...,B_m],

assume lambda is regular uncountable in K, and assume every bounded A-prefix belongs to K_0. Include TC({B_0,...,B_m}) pointwise in the initial hull. This costs less than lambda. The collapse fixes each B_i and replaces A by A intersect delta. Thus every x in H_lambda of K belongs to K_0.

Now let A_0,...,A_n be a finite family, with A_i subset lambda_i, every bounded A_i-prefix in L, and every lambda_i regular uncountable in a common outer model V containing the family. Let K=L[A_0,...,A_n]. Then every lambda_i is also regular in K and in the smaller intermediate L-models: any counterexample to cardinality or regularity there would persist to V.

First group all predicates at the same height. A fixed finite interleaving gives one predicate at that height whose bounded prefixes lie in L. Order the distinct heights increasingly. Apply the bounded-auxiliary-predicate argument to the largest height, then to the next largest, until no predicates remain.

For reals this immediately gives

    Reals intersect K = Reals intersect L.

For the full H_min conclusion, let lambda_min be the smallest height and take x in H_lambda_min of K. In K choose a well-founded extensional relation R on an ordinal mu<lambda_min, with a marked point coding x under its Mostowski collapse. Encode the relation and the marked point by a subset of an ordinal below lambda_min. This code remains hereditarily smaller than every height at every peeling step because its domain is an ordinal below lambda_min. Peeling puts the code in L. Well-foundedness and the Mostowski collapse are absolute here, so x belongs to L as well.

If smallness of x was initially measured in V, it is also small in K when x belongs to K. Otherwise K, which has Choice, would have an injection from lambda_min into TC({x}), contradicting that lambda_min is a cardinal in V and x is V-small.

Consequently

    H_lambda_min of K is contained in L,

and the same conclusion holds for K-sets hereditarily smaller than lambda_min as measured in V.

## 4. Consequence for capturing an old base

Suppose M=L[a] for a nonconstructible set of ordinals a subset eta. A finite packet of fresh-L witnesses at preserved regular heights all above eta cannot satisfy

    M subset L[A_0,...,A_n].

That inclusion would put a in the displayed joint L-model. Its hereditary size is below the minimum height, so Section 3 would imply a belongs to L, a contradiction.

This rules out the finite-packet capture criterion for every nontrivial set-generated L[a] base, not only for a real-generated base. The witnesses need not be mutually generic and need not be Cohen generics. Their bounded-prefix property and preserved regular heights already suffice.

The small-ground freshness lemma remains valid: small grounds contain each sufficiently high individual witness. What fails is the proposed reconstruction of a new lower-rank base from finitely many such witnesses.

## 5. Infinite indexing is a genuine extra parameter

Take a product-generic pair (a,h) over L, where a is a Cohen real and h is Add(lambda,1)^L-generic for a regular uncountable lambda. The final V=L[a,h] preserves lambda. Put D=L[h], a countable-forcing ground of V.

For every n<omega define

    h_n = h          if a(n)=0,
    h_n = lambda\h  if a(n)=1.

Every h_n is Add(lambda,1)^L-generic, since complementation is an old automorphism. Every bounded h_n-prefix lies in L. The ground D contains h and EVERY individual h_n, because each h_n is either h or its complement.

But D does not contain the indexed sequence (h_n:n<omega). From that sequence and h one recovers a by the test h_n=h. If the sequence belonged to D, a would belong to D, contrary to product genericity.

The final model still has V=HOD(p) for a set of ordinals p coding (a,h). Thus this is a countertest with preserved high regularity and the required set-forceability. Pointwise membership of the witnesses in a small ground does not bring in their indexing information. The unordered range is only {h,lambda\h} and contains no such information.

This also explains why the infinite family does not contradict Section 3. A code for the whole indexed family has bounded pieces that already reveal a. It is not itself a fresh-L predicate at lambda.

## 6. Scope and next obligation

The finite-packet route to capturing a fixed nonconstructible L[a] core is closed under the hypotheses above. An infinitary proposal must give a ground-absolute way to recover the actual indexing code, not merely prove membership of every family member. If it instead makes that code ordinal-definable in the old core, it must separately check whether it has made the core self-HOD.

The conclusion uses regular heights in the final model. A collapse can remove this hypothesis, which is why the earlier collapse/Cohen countertest does not conflict with the condensation argument. Freshness over a larger already-captured base is a different proposed invariant and requires a new audit.
