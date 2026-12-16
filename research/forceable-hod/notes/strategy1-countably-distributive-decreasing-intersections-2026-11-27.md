# Countably distributive forcing and decreasing intermediate intersections

Date: 27 November 2026. This is a new claim, separate from the earlier conditional Section 3 arguments.

## 1. Statement

Let E be a transitive model of ZFC with a definable global wellorder (the intended application is E=L). In E let B be a complete Boolean algebra and let (B_n:n<omega) be a decreasing sequence of complete subalgebras of B, with B_0=B. Let G be B-generic over E. Assume E[G] adds no countable sequences of ordinals over E. Put A=intersection_n B_n, a complete subalgebra of B computed in E.

Then

    intersection_n E[G intersect B_n] = E[G intersect A].

Consequently the intersection satisfies ZFC and is an actual intermediate set-forcing ground of E[G]. No self-HOD conclusion is asserted.

## 2. The projection identity

Write pi_n(b) for the least element of B_n above b. Since B_n decrease, pi_n(b) increase. The element

    d(b) = join_n pi_n(b)

belongs to every B_m: it is also the join of the tail n>=m, all of whose terms belong to B_m, and B_m is a complete subalgebra. Thus d(b) belongs to A. Every a in A above b bounds every pi_n(b), so d(b) is exactly pi_A(b).

This identity is for a decreasing sequence; it is not a statement that intersections of arbitrary intermediate extensions always commute with intersections of their algebras.

## 3. Simultaneous localization of the names

Let x be a set of ordinals in every E[G intersect B_n], and fix an ordinal gamma with x subset gamma. In E[G], use the E-global wellorder to choose, for each n, a B_n-name tau_n for a subset of gamma whose interpretation is x. Names may be replaced by Boolean nice names. Choose p_n in G forcing that tau_n, viewed as a B-name, equals tau_0.

The choices can be coded by a countable sequence of ordinals using E's global wellorder. The no-new-countable-ordinal-sequences hypothesis implies that the entire sequences of names and Boolean conditions belong to E.

Let p=meet_n p_n. Since (p_n) is an E-sequence and every p_n belongs to the E-generic filter G, p belongs to G. Explicitly, if its complement were in G, genericity for the old join of the complements would put some complement of p_n in G. Thus p is nonzero and simultaneously forces all the name equalities.

This is the essential place where countable distributivity is used. Without it, the sequence of separate representations need not be old, and the meet argument is unavailable.

## 4. A common-algebra name for x

For xi<gamma put b_xi=||xi in tau_0||_B, and c_(n,xi)=||xi in tau_n||_(B_n), embedded in B. We have

    p meet b_xi = p meet c_(n,xi).

Consequently pi_n(p meet b_xi)<=c_(n,xi) and pi_n(p meet not b_xi)<=not c_(n,xi). The two projected elements are disjoint for each n. Their monotonicity implies that any first-family term is disjoint from any second-family term, by comparing both with a common later index.

Therefore the two elements of A

    d_xi = join_n pi_n(p meet b_xi),
    e_xi = join_n pi_n(p meet not b_xi)

are disjoint. Since p meet b_xi<=d_xi and p meet not b_xi<=e_xi, it follows that p meet d_xi=p meet b_xi. As p belongs to G, b_xi belongs to G exactly when d_xi belongs to G intersect A.

The old function xi maps to d_xi is an A-name for x. Hence every shared ordinal set belongs to E[G intersect A].

## 5. From ordinal sets to arbitrary sets

The reverse model inclusion is immediate. For the other direction let N=E[G intersect A]. Suppose some shared set lies outside N and take one of least rank. All its members belong to N. The model N has a definable global wellorder from its generic and the fixed E-definition. An initial segment of that wellorder contains the members of the shared set. The resulting ordinal code belongs to every intermediate model, since each contains the same N and its generic and computes the same bounded enumeration. Section 4 puts the code in N, so decoding puts the original set in N, a contradiction.

One can instead state the theorem only for E=L, when this common coding is simply the canonical wellorder of L[G intersect A]. The intended application needs only that instance.

## 6. Application to the omega-column prototype

Assume the separately audited finite-column construction, with D_k=L[G_k] and HOD(D_k)=D_(k+1). Work inside D_1, whose presentation over L is <lambda_1-closed and lambda_1 is uncountable. The old complete projections yield a decreasing L-sequence of complete subalgebras B_k of the completion presenting D_1, for k>=1. Thus

    D_omega = intersection_k D_k = L[G_1 intersect intersection_(k>=1) B_k].

The omega intersection is an actual ZFC set ground. This does not identify its complete algebra with the simpler reduced-product factor below, and does not determine HOD(D_omega).

## 7. A nontrivial common reduced-product factor

Let C_n be the old complete algebra of the bottom dummy Cohen forcing in column n. Every retained stage of column n projects to C_n. Let Q be the positive reduced-product forcing (product_n C_n^+)/Fin, ordered by eventual coordinatewise refinement.

The map from the full product to Q is a complete projection: if [r]<=[p], change the finitely many bad coordinates of r to the corresponding coordinates of p. The resulting representative is coordinatewise below p and has the same Q-class. Omitting finitely many columns does not change Q. Thus all the column-stage products project coherently to Q, giving one Q-generic H_* over L that belongs to every D_k.

Q is atomless: split each positive coordinate into two disjoint positive pieces. It is countably closed: for a decreasing sequence of classes choose representatives p^j and increasing N_j such that p^j_n<=p^i_n for all i<=j and n>=N_j; diagonalize q_n=p^{j(n)}_n with j(n) tending to infinity and N_{j(n)}<=n. It is weakly homogeneous, by applying a coordinatewise sequence of old Cohen-algebra automorphisms making any two given conditions compatible.

Hence L[H_*] is a nontrivial no-new-reals extension of L inside D_omega, with HOD(L[H_*])=L. In particular D_omega is not L. Its possible self-HOD status is not decided by this subextension.

## 8. Scope and relation to the original problem

The construction still has L as a self-HOD ground. The result concerns the omega-limit behavior of a specified finite-HOD tower, not a counterexample to the original all-ground implication. Lambda_k is the least ordinal supporting a non-OD subset in D_k; it must not be identified with the least rank of a global HOD parameter. All the displayed models are intermediate extensions for one set forcing and have global HOD parameters with a common set-sized rank bound.
