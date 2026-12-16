# The omega-limit ground of the diagonal finite-column construction

27 November 2026. Strategy 5 proof draft. Depends on the finite-column/product construction in `strategy5-diagonal-finite-columns-and-increasing-hod-defect-2026-11-27.md`; that construction is pending independent integrated review. The Boolean lemmas below are proved here. This does not resolve the original question.

## 1. The limit is a set ground, but is not L

Assume the diagonal construction gives D_k=L[G^k], where the P^k are full products of the kth retained stages of finite columns and HOD(D_k)=D_(k+1). Let B=RO(P^0), and identify each RO(P^k) with its complete image A_k in B. Then

    B=A_0 >= A_1 >= ... ,   A_infinity=intersection_k A_k

is a descending sequence of complete subalgebras in L, with complete intersection. The total forcing has a dense <lambda_0-closed presentation, and lambda_0 is uncountable. In particular B is countably distributive.

The intersection lemma proved in Section 2 gives

    D_infinity=intersection_k D_k=L[G cap A_infinity].

It follows that D_infinity satisfies ZFC, is a SET ground of D_0, and is L[p_infinity]=HOD(p_infinity) for an ordinal code of its set generic. Its intrinsic HOD has not been computed.

Section 3 supplies a nontrivial generic belonging to every D_k, so D_infinity is strictly larger than L. Thus one must not identify the omega-th HOD of the diagonal construction with L merely because each finite column is eventually discarded.

## 2. Countable-distributive intersection lemma

Lemma. Let B be a countably distributive complete Boolean algebra in a ground W satisfying Choice, and let (A_n:n<omega) in W be a decreasing sequence of complete subalgebras with A_0=B. Put A_infinity=intersection_n A_n. If G is B-generic, then

    intersection_n W[G cap A_n]=W[G cap A_infinity].

It suffices to prove the assertion for subsets x of an ordinal theta. For every n choose in the outer extension an A_n-valued nice name tau_n in W for x. All these names are functions from theta into B and belong to the one old set P(theta x B)^W. Use an old well-order of that set to choose ordinal codes for the names. Countable distributivity implies that this sequence of ordinal codes is old. Thus the entire name sequence (tau_n) can be taken in W.

By the truth lemma, choose b in G forcing tau_n=tau_0 for all n. Let

    c_n=pi_{A_n}(b),
    a_(n,xi)=||xi in tau_n||,
    d_(n,xi)=c_n meet a_(n,xi).

Because A_m is contained in A_n for m>=n, the c_n are increasing. The Boolean value (a_(n,xi) iff a_(m,xi)) belongs to A_n and lies above b. The defining minimality of pi_{A_n}(b) therefore gives

    c_n <= (a_(n,xi) iff a_(m,xi)).

Consequently d_(n,xi)<=d_(m,xi). Define d_xi=join_n d_(n,xi). For every fixed n, this join equals its tail join over m>=n; each term of that tail belongs to A_n. Hence d_xi belongs to A_infinity.

Moreover, below b all a_(n,xi) agree and b<=c_n, so

    b meet d_xi = b meet a_(0,xi).

The A_infinity-name with Boolean membership values d_xi is therefore forced by b to equal x. This proves x belongs to W[G cap A_infinity]. The reverse inclusion is immediate.

For arbitrary common sets, use rank induction. Write W*=W[G cap A_infinity]. If x belongs to every W[G cap A_n] and every member of x has already been shown to belong to W*, then x is a subset of V_alpha^{W*} for a sufficiently large ordinal alpha. Choose in W* a wellordering of that SET. Both this wellordering and x belong to every W[G cap A_n], so the corresponding ordinal code for x is common to all those models. The ordinal-subset case places that code in W*, and decoding gives x in W*. One must not instead assume that an arbitrary outer-model wellordering of the transitive closure of x belongs to every intermediate model.

The role of countable distributivity is to put the countable sequence of old names into W. No countable completeness of the generic ultrafilter is assumed.

This is the countable case of the intersection principle attributed to Jech in Reitz--Williams, *Inner mantles and iterated HOD*, Lemma 14. The direct proof here does not use the separate lottery-factorization passage in that paper.

Source: https://juliakw.net/research/pubs/inner-mantles/inner-mantles.pdf

## 3. A common new reduced-product generic

Let C_n=B_n^n be the bottom nontrivial algebra of column n. Arrange the bottom step simply as Add(lambda_n,1), with no unnecessary coding of the empty L parameter. Thus C_n is an atomless Cohen algebra. Every retained stage B_n^k, for k<=n, contains C_n as a complete subalgebra, with commuting projections.

Let R=product_n C_n^+ with full support. Define R/Fin using eventual coordinatewise order:

    p<=*q iff p_n<=q_n for all sufficiently large n.

The identity R->R/Fin is a projection. Given q<=*p, correct the finitely many exceptional coordinates of q to p_n. The corrected q' is literally below p in R and is equivalent to q for the eventual order. Removing finitely many coordinates gives the same quotient forcing.

For each k, the product of column projections gives

    P^k -> product_(n>=k) C_n^+ -> R/Fin.

These projections commute with P^0->P^k. Therefore the generic H for R/Fin induced by the original G is the SAME set in every D_k. In particular H belongs to D_infinity.

R/Fin is atomless: below a condition p, split each nonzero p_n into two disjoint nonzero pieces. The two resulting product conditions are incompatible even modulo finite. Thus an L-generic H for R/Fin cannot belong to L. We conclude

    L is strictly contained in L[H], which is contained in D_infinity.

This identifies a genuine residual submodel, not the whole limit algebra. It does not prove that D_infinity=L[H]. Nor does weak homogeneity of R/Fin compute HOD of the larger D_infinity.

## 4. Location of any residual defect

Put Lambda=sup_n lambda_n. For every ordinal theta<Lambda choose k with theta<lambda_k. Since D_k has no new subsets of theta over L, neither does its submodel D_infinity. Hence

    P(theta)^(D_infinity)=P(theta)^L  for every theta<Lambda.

If D_infinity is not self-HOD, its first non-OD ordinal-subset threshold is therefore at least Lambda. This is a lower bound, not an equality and not a proof of nonselfness.

The construction thus provides an actual set ground at the first limit, retains a new generic there, and moves every possible non-OD ordinal-subset defect beyond all finite dummy scales. It still leaves L as a self-HOD ground of D_0 and of D_infinity. The all-ground problem remains untouched by that last fact.
