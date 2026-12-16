# Universal Meager forcing and the remaining preservation problem

10 November 2026. This checkpoint records proofs with two internal checks. The full Judah–Shelah repair remains open. All forcing hypotheses below are evaluated in the explicitly named current model.

Subsequent review strengthened the conditional quotient theorem to require coneFA_omega_1(R) alone. The coordinator replaced the two common-bound applications below by a named uncountable index set selected by the UM generic filter. Both investigators verified this argument. The current repair_status.md and the companion um_quotient_strengthening.md record the stronger version. The calibre calculation remains valid, but its hypothesis-destruction conclusion does not settle availability of the weaker coneFA hypothesis.

## Conventions

Work in a transitive model M of ZFC. A UM condition is (n,T), where T is a nonempty normal nowhere-dense subtree of the binary tree. Stronger conditions enlarge the tree and the integer, preserving the tree through the earlier integer. Perfect trees can be required throughout. For n <= m, conditions (n,T) and (m,S) are compatible exactly when their trees agree through n and T through m is contained in S through m.

Write SC(P) for indexed calibre (omega_1,omega_1). Every omega_1-indexed family of conditions has an uncountable subfamily with one common stronger condition. Indexed families allow repetitions. The forcing order uses smaller conditions for stronger conditions.

For a complete inclusion A <= B, pi_A(b) is the least element of A above b. In particular, a forces b to survive in B/A exactly when a <= pi_A(b).

The canonical inclusion UM^M into R*UM^{M[G_R]} is the inclusion preserving the actual terminal tree. Its completeness follows from the analytic absoluteness argument for old countable maximal UM antichains recorded in the preceding checked_results.md. Completeness is in M.

## Calibre of UM

**Theorem.** SC(UM) holds if and only if add(M) > omega_1, where M in add(M) denotes the meager ideal.

Suppose first that add(M) > omega_1. Thin an indexed family (n_alpha,T_alpha) to one integer n and one tree through n. The union of their bodies is meager. Choose a countable dense sequence x_k outside this union. Let f_alpha(k) be a length at which x_k leaves T_alpha. The inequality add(M) <= b gives an eventual bound for the f_alpha. Thin to one exceptional cutoff and one finite initial vector, obtaining a pointwise bound h on an uncountable subfamily J.

Let S be the node union of T_alpha for alpha in J. It is downward closed and normal. It omits x_k restricted to h(k) for every k. These holes witness nowhere density because the x_k are dense. It has the common tree through n. Thus (n,S) is a common stronger condition. If the original trees are perfect, their union is perfect as well.

Conversely, suppose add(M) = omega_1. Choose meager sets X_beta with nonmeager union and closed nowhere-dense covers F_beta,k of each X_beta. For alpha < omega_1 enumerate all pairs (beta,k) with beta <= alpha as e_alpha(j). Define the compact set

    K_alpha = {0^omega} union union_j (0^j 1 concatenated with F_e_alpha(j)).

It is closed because any accumulation through unbounded section indices converges to 0^omega. It is nowhere dense by the nowhere density of the individual sections. Use perfect nowhere-dense supersets of the F_beta,k if perfect trees are required.

A common UM extension for uncountably many tree(K_alpha) would supply a nowhere-dense tree S containing those K_alpha. Those indices are cofinal in omega_1. Consequently every X_beta is contained in the union of the countably many sections

    {z : 0^j 1 concatenated with z belongs to [S]}.

Each section is closed nowhere dense. This contradicts the choice of the X_beta.

## A conditional quotient theorem

**Theorem.** Suppose R is ccc in M, add(M)^M > omega_1, and coneFA_omega_1(R) holds in M. Here coneFA means that every family of at most omega_1 dense subsets of any nonzero cone of R has a filter meeting all its members. Then

    UM^M forces (R*UM_full)/UM^M has precalibre omega_1.

The conclusion uses the canonical inclusion specified above. The full UM at the numerator is computed in the R-extension.

Suppose a0 forces a sequence of positive quotient elements to have no uncountable centered subfamily. For each alpha choose a_alpha <= a0 deciding a dense original representative q_alpha = (p_alpha,n_alpha,Tdot_alpha) below the named element. Refine p_alpha to decide the finite tree of Tdot_alpha through n_alpha. Apply SC(UM) to obtain a common a* below uncountably many a_alpha. Thin to one n and one finite tree t. Write a* = (m,S), with m >= n.

Since a* forces every selected q_alpha to survive, q_alpha is compatible with a*. The UM compatibility test gives r_alpha <= p_alpha forcing Tdot_alpha through m to be contained in S through m. Also S through n equals t.

Extend each partial tree name outside p_alpha by a fixed valid tree. In RO(R), the decreasing tail joins

    v_beta = join {r_alpha : alpha selected and alpha >= beta}

stabilize at a positive b*. Otherwise their strict decreases yield an uncountable antichain. Every tail has a nonzero member, so the stabilized value is positive. The sets

    D_beta = {r <= b* : r <= r_alpha for some selected alpha >= beta}

are dense below b*. Apply coneFA to these sets and to the dense sets deciding every tree bit, choosing concrete omitted extensions for every node, and choosing splitting witnesses if perfect trees are used. There are at most omega_1 dense requirements.

The resulting ground filter H evaluates each tree name to an actual normal nowhere-dense tree T_alpha^H. Directedness preserves its finite tree laws. The explicit omitted-extension witnesses establish nowhere density. For unboundedly many alpha the filter contains r_alpha, and hence p_alpha, and T_alpha^H through m is contained in S through m.

For these alpha, (m,S union T_alpha^H) is a UM condition below a*. Apply SC(UM) again. Obtain an uncountable J and u below all these conditions.

Fix a finite F contained in J and any v = (l,V) <= u. The filter H contains a condition r below all p_alpha for alpha in F and deciding their tree bits through l according to T_alpha^H. Thus r forces every Tdot_alpha through l to be contained in V through l. The condition

    (r, (l, V union union_{alpha in F} Tdot_alpha))

is a common extension of v and all q_alpha for alpha in F. The finite union is nowhere dense and has the required frozen tree. Therefore every v <= u is compatible with the Boolean meet of these q_alpha. Equivalently,

    u <= pi_UM(meet_{alpha in F} q_alpha).

The same u works for every finite F. It forces the original named sequence restricted to J to be centered, a contradiction.

If R is countably dense, add(M) > omega_1 implies the required coneFA by the Baire category characterization of cov(M). Atomic components are immediate. Thus the theorem covers countably dense R under add(M) > omega_1 alone.

## Why this hypothesis cannot simply be iterated

The following elementary closure facts hold for SC.

1. Complete subalgebras inherit SC. Project a common bound to the subalgebra.
2. Complete quotients inherit forced SC. For a name for an indexed quotient family, choose original representatives and base conditions forcing membership. Apply SC to their nonzero meets. The base projection of the common bound forces a common quotient bound for the selected ground uncountable set.
3. Two-step iterations preserve SC when the first forcing forces SC of the second. First find a common first-coordinate condition for an uncountable family. Below it choose a name for an uncountable subset with a common second-coordinate bound. There are uncountably many indices with possible membership. Choose conditions deciding their membership and apply SC of the first forcing again.
4. SC is invariant under forcing equivalence and passes to nonzero cones.

**Lemma.** If a ccc forcing P has SC and adds a Hechler-generic real over M, then P forces b = omega_1.

Suppose p forces b > omega_1. Hechler forcing has SC exactly when b > omega_1. Therefore P restricted to p, followed by full Hechler forcing, has SC by fact 3.

The Hechler-generic name determines a complete Hechler factor on a nonzero support. Restrict that support further to the projection of p. The resulting Hechler cone, followed by full Hechler forcing over its own extension, embeds completely into P restricted to p followed by full Hechler forcing. This second-stage embedding uses the preservation of old countable Hechler maximal antichains in outer models, which follows from their analytic definition.

The embedded two-step forcing consequently has SC. By fact 2 its Hechler cone forces that the second full Hechler forcing has SC. But a Hechler extension has b = omega_1, so its full Hechler forcing fails SC. This is a contradiction. The theorem about b in a Hechler extension applies to every nonzero cone and to ordinary Hechler forcing. See Theorem 2.5 and the ordinary-forcing discussion at the end of Section 1 of [Brendle, Judah and Shelah](https://arxiv.org/pdf/math/9211202).

**Lemma.** If d dominates the reals of M and c is Cohen in omega^omega over a model containing M and d, then d+c is Hechler generic over M.

Let D be an old maximal Hechler antichain and t a finite Cohen stem. Put s = d restricted to length(t) + t. Old D remains predense in the full Hechler forcing of the larger model. Find (u,f) in D compatible with (s,d), and choose a common extension (v,g). Extend v beyond a cutoff where d >= f. On its newly specified coordinates v >= d, so t' = v-d is a legal Cohen extension of t. Every c extending t' makes d+c extend u and obey f beyond u. The finite part follows from legality of the common extension and the remaining tail from d >= f. The Cohen stems obtaining this property are dense for each old D.

**Theorem.** If P is ccc, has SC, and adds a dominating real, then P forces add(M) = omega_1.

P followed by Cohen has SC by fact 3 and adds a Hechler-generic real by the preceding lemma. It therefore forces b = omega_1. In each P-extension, adding one Cohen real makes the new b equal to the preceding add(M). Consequently add(M) already equals omega_1 in the P-extension. The Cohen identity is proved in [Shani, A note on b and add(B), proof of Corollary 1.9](https://mypage.concordia.ca/mathstat/ashani/Files/b-and-add.pdf), with attribution to Cichon and Pawlikowski.

For completeness, tree UM directly adds a dominating real. For its generic tree T* define h(n) to be the least m > n such that every binary string s of length n has an extension of length m omitted from T*. Given (n0,T) and an old f, choose s0 in T of length n0. For each n > n0 put s_n = s0 concatenated with 0^{n-n0-1}1. These strings are pairwise incompatible. Below s_n adjoin the full finite binary tree through a level k_n >= max(f(n),n+1), and extend its finitely many leaves by fixed infinite branches. The union of these branch sets and the limit branch s0 concatenated with 0^omega is closed countable. Its union with [T] is closed nowhere dense and preserves the tree through n0. The resulting stronger condition forces h(n) > f(n) for every n > n0. For the perfect presentation replace each chosen leaf branch by a perfect nowhere-dense set. The resulting closed countable union is still nowhere dense and perfect.

Combining this fact with the calibre equivalence gives

    add(M)^M > omega_1 implies UM^M forces add(M) = omega_1.

This establishes destruction of the hypothesis used by the conditional quotient theorem. The stronger claim that b itself immediately becomes omega_1 after this exact tree presentation is unnecessary for the argument above.

## Remaining work toward the full repair

The strengthened quotient theorem requires coneFA_omega_1(R) in the current parameter model. A long construction would need to establish its availability at each use or prove a different preservation theorem for the actual remainders. The unconditional Knaster assertion for arbitrary Knaster R remains open here. The separate aligned-subiteration finite-product ccc theorem now supplies an unconditional result for one class of residual products.

Independently, the homogeneity construction must accommodate endpoints over varying parameter bases. The finite-tree theorem and the correct UM subiteration limits address specific parts of that construction. A verified global system realizing every required endpoint and retaining the covering properties has yet to be constructed.
