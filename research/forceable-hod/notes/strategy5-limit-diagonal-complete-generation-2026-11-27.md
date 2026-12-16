# Complete generation of the limit by diagonal reduced factors

Date: 27 November 2026. Relative to the reviewed finite-column setup. This complements, and does not retract, the diagonal nondensity result.

## 1. Notation

Use B_n^k, B, A_k, A_infinity and pi_k from the companion limit-projection note. For an old full-product rectangle p, put a_p=pi_infinity(p)=join_k pi_k(p). These elements form a dense subset of A_infinity.

For an old f with 0<=f(n)<=n+1 and f(n) tending to infinity, let R_f be the embedded mod-Fin product of (B_n^{f(n)})^+. Put

    a_(p,f) = join_m meet_{n>=m} pi_{B_n^{f(n)}}(p_n).

This is the Boolean value of the corresponding reduced-product rectangle. The R_f's are directed as subalgebras: R_f and R_g are both contained in R_min(f,g).

## 2. Exact projection to one reduced factor

The least R_f upper projection of a_p is exactly a_(p,f).

First, a_p<=a_(p,f). For any fixed k, eventually f(n)>=k, and the f(n)-projection is then weaker than the k-projection. Thus each pi_k(p) lies below the eventual-tail value.

Conversely let q be an R_f rectangle compatible with a_(p,f). After discarding finitely many coordinates, q_n is compatible with pi_{B_n^{f(n)}}(p_n). For every k this implies compatibility with pi_{B_n^k}(p_n): if k>=f(n), use containment; if k<f(n), use the defining compatibility property of complete projection, since q_n belongs to B_n^{f(n)}. Take k past the discarded coordinates. The kth product rectangle pi_k(p) is then compatible with the eventual-tail value q*. Hence a_p is compatible with q*. Density of reduced rectangles proves the projection claim.

## 3. Exact meet representation for dense special elements

For every old full rectangle p,

    a_p = meet_{f tending to infinity} a_(p,f).

Only the reverse inequality remains. Let 0<c<=not a_p in A_infinity. Choose an old full rectangle t with 0<a_t<=c. The limit compatibility test implies that pi_k(t) is incompatible with pi_k(p) for every k. Consequently, for every k there exists n>=k such that their kth coordinate projections at n are incompatible.

Recursively choose k_i and n_i so that k_i>n_(i-1), n_i>=k_i, and the kth projections conflict at n_i. Choose an old step function f tending to infinity with f(n_i)<=k_i and f(n)<=n+1. At each selected coordinate n_i the finer f(n_i)-projections still conflict. Thus t is incompatible with EVERY tail rectangle occurring in a_(p,f), because every tail contains one of the n_i. So t meets a_(p,f) trivially. As a_(p,f) belongs to A_infinity, a_t also meets it trivially.

This refutes any positive c below the proposed meet and disjoint from a_p, proving equality.

The restriction to the dense special elements a_p is essential. The companion nondensity example provides 0<a<1 with pi_{R_f}(not a)=1 for EVERY f. Thus an identity b=meet_f pi_{R_f}(b) for arbitrary b in A_infinity would be false.

## 4. Complete generation and generic recovery

Section 3 implies that the smallest COMPLETE subalgebra containing every R_f is A_infinity: it contains every dense a_p. This does not imply that their ordinary union is order-dense, as the companion result shows.

If H is an A_infinity-generic filter over L, then its uniformly indexed family of traces H_f=H intersection R_f determines H. For each fixed old p, genericity and the old meet representation give

    a_p belongs to H iff every a_(p,f) belongs to H_f.

For the nontrivial direction, well-order the old set of f's and use the old maximal antichain consisting of the total meet together with the successive first-failure pieces. A generic meeting all factors cannot meet a failure piece, so meets the total meet. This uses genericity for an old antichain, not arbitrary completeness of an ultrafilter. The dense a_p membership pattern determines H.

Consequently the entire indexed family of reduced-factor generics generates the limit extension. A single factor, or a fixed finite-depth family, has not been shown sufficient. Nor have these traces been shown ordinal-definable in the limit.

## 5. What this does not settle

We have an exact projective presentation and a generic-recovery statement. We still lack a nontrivial coherent automorphism of this system, an independent proof of HOD confinement, or a proof that the limit is self-HOD. The finite-step homogeneity automorphisms fix A_infinity pointwise. Strategic closure and the resulting Cohen projection do not alone resolve its intrinsic HOD.

The entire construction is a set-forcing extension of L, which remains a self-HOD set ground. None of these limit calculations supplies a counterexample to the original problem.

## 6. Every single diagonal factor has an atomless residual quotient

The quotient A_infinity/R_f is everywhere atomless for every old f tending to infinity.

Fix a dense special condition a_p. Ignore the finitely many coordinates with f(n)=0. At coordinate n put q_n=pi_{B_n^{f(n)-1}}(p_n). In the one-step quotient B_n^{f(n)-1}/B_n^{f(n)}, split q_n into two disjoint pieces q_n^0,q_n^1 with identical lower projection pi_{B_n^{f(n)}}(p_n). This is possible because each one-step quotient has its atomless dummy Cohen factor. Set t_n^i=p_n meet q_n^i. The complete-projection module law gives pi_{B_n^{f(n)-1}}(t_n^i)=q_n^i.

For each fixed k, sufficiently large n satisfy f(n)>k. At those coordinates, the kth projections of t_n^0 and t_n^1 lie under the disjoint q_n^0 and q_n^1. Thus pi_k(t^0) and pi_k(t^1) are incompatible for every k, and the limit compatibility test makes a_(t^0) and a_(t^1) disjoint.

Both lie below a_p. By Section 2, their R_f projections are both exactly a_(p,f). Therefore both survive every quotient filter through that lower value, proving atomlessness below a_p. Density of the a_p proves the assertion everywhere. In particular the actual limit extension strictly exceeds every single diagonal reduced-factor extension.

## 7. A concrete failure of preserving countable meets by projection

Let p be a full rectangle with 0<a_p<1, and let p^j constrain only its first j columns, leaving all later columns equal to 1. Then pi_infinity(p^j)=1 for every j, since all finitely many constrained columns disappear after a sufficiently large truncation. But meet_j p^j=p in the full product completion, and pi_infinity(p)=a_p<1.

Thus a descending sequence of concrete old lifts may acquire a strictly smaller limit projection than the meet of all projected moves. This illustrates the precise defect in upgrading an ordinary projected winning strategy to a strategy allowing the opponent to choose the limit move: the opponent may choose the missing part of that meet. It does not prove that no other strong strategy exists.
