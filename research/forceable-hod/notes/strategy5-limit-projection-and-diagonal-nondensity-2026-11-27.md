# Limit projections and failure of diagonal reduced-product density

Date: 27 November 2026. Strategy 5. Internal mathematical audit, relative to the diagonal finite-column construction. This is an obstruction to one proposed normal form, not a computation of the limit model's HOD.

## 1. Setup and exact limit projection

In L, let B_n^0 contain B_n^1 contain ... contain B_n^{n+1}=2 be the complete Boolean algebras of column n. Every successive nontrivial quotient is everywhere atomless, as supplied by its dummy Cohen factor. Let B be the completion of the full product of (B_n^0)^+. Let A_k be the complete subalgebra corresponding to the full product of (B_n^k)^+ for n at least k, and let A_infinity be their intersection. Write pi_k and pi_infinity for least-upper projections in B.

For every b in B,

    pi_infinity(b) = join_{k<omega} pi_k(b).

Indeed the projections increase with k; for any m the join equals the join of its tail k>=m, which belongs to A_m. The join is an upper bound of b in every A_m and is below every A_infinity upper bound of b.

Consequently, if p ranges over old full-product rectangles, a_p=pi_infinity(p) is dense in A_infinity. For two such rectangles,

    a_p meets a_q nontrivially iff some pi_k(p) meets pi_k(q) nontrivially.

Finite distributivity over joins gives this, since the two projection sequences increase and their pairwise meets reduce to the diagonal meets. Compatibility on the right is literal coordinatewise compatibility in the kth product.

## 2. Diagonal reduced-product subalgebras

Let f be any old function on omega with 0<=f(n)<=n+1 and f(n) tending to infinity. The reduced product R_f of (B_n^{f(n)})^+ modulo finite disagreement embeds completely in A_infinity. The embedding of a rectangle q is its eventual-tail value in B:

    q* = join_m meet_{n>=m} q_n.

For each fixed k, all sufficiently late coordinates belong to B_n^k, so q* belongs to A_k. The usual full-product-to-reduced-product projection verifies completeness. Finite initial coordinates do not matter.

The following theorem shows that even the union of all these subalgebras is not dense in A_infinity.

## 3. A positive region avoided by every diagonal factor

For each n choose 0<b_n^n<1 in B_n^n. Recursively downwards, for k<n choose b_n^k below b_n^{k+1} such that

    pi_{B_n^{k+1}}(b_n^k)=b_n^{k+1},
    pi_{B_n^{k+1}}(not b_n^k)=1.

To obtain this, split b_n^{k+1} into two disjoint upper conditions both projecting to b_n^{k+1}. The dummy Cohen bit supplies precisely such a split. The complement of the first piece includes both the second piece and the complement of b_n^{k+1}, and therefore projects to 1.

Set p_n=b_n^0 and a=a_p. Then a>0. Iterating projections gives pi_{B_n^k}(p_n)=b_n^k. Moreover, whenever f(n)>k,

    pi_{B_n^{f(n)}}(not b_n^k)=1.

Fix any f as above and any positive rectangle q in R_f. Recursively choose distinct n_k>=k with f(n_k)>k. At coordinate n_k choose a nonzero old condition

    t_{n_k} <= q_{n_k} and not b_{n_k}^k.

This is possible by the preceding projection-to-1 equality. At all other coordinates take any nonzero t_n<=q_n. Thus t is an old full-product condition and t<=q* in B. Since q* belongs to A_infinity, a_t<=q*.

For every k, the coordinate n_k witnesses that pi_k(t) and pi_k(p) are incompatible: the first lies below the complement of b_{n_k}^k and the second below b_{n_k}^k. Section 1 therefore gives

    0<a_t <= q* and not a.

Every positive element of the R_f completion has a positive rectangle below it, so no nonzero element of R_f can lie below a. This holds for every f, with the SAME a. Taking any f and q=1 also shows a<1.

## 4. Scope

The theorem refutes density of the union of all progressively truncated reduced-product algebras. It does not assert that their jointly generated COMPLETE subalgebra is proper: completeness can add new arbitrary meets and joins. It does not refute an abstract Cohen isomorphism for A_infinity, and does not prove rigidity or nonhomogeneity.

The old automorphisms witnessing homogeneity of A_k/A_{k+1} fix A_{k+1} pointwise, hence fix A_infinity pointwise. They therefore cannot by restriction prove HOD confinement in the limit extension. A projection from Cohen forcing, obtained by strategic closure, also does not by itself prove homogeneity of A_infinity.

The exact HOD of L[G intersection A_infinity] remains open in this analysis. All models in the present set-forcing prototype still have L as a self-HOD set ground, so none is a counterexample to the original forceable-HOD/ground implication.
