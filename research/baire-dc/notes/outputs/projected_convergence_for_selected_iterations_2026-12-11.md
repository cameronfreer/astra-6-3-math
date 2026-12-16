# Projected convergence over a countable selection

11 December 2026. This strengthens the chain condition argument in [Full covering stages and sweet amalgamation](full_covering_stages_and_sweet_amalgamation_2026-12-11.md). The new feature is that an incoming side can itself have arbitrarily many full covering stages. The base on that side must be contained in a countable closed selection.

Use the two kinds of steps, the closure convention, raw conditions and diagrams from §§2–3 of that note. Denote full and selected completions at cutoff \(i\) by \(B_i,K_i\), respectively. Fix a countable closed selection \(X\) belonging to the countable elementary submodel \(N\) used to take approximants. Then \(X\subset N\). Require agreement on membership in \(X\) at each fixed position of each node eventually. These extra finite tests are available by elementarity. Use \(\pi_i:B_i\to K_i\) for the upper projection.

**Theorem.** At the root and at each corresponding node of eventually common cutoff \(\delta\in N\), for every fixed raw \(t\in B_\delta\) the target \(r\) and its approximants \(r_n\) satisfy
\[
 \pi_\delta(r\wedge t)\ \le\
 \bigvee_m\bigwedge_{n\ge m}\pi_\delta(r_n\wedge t). \tag{1}
\]
The assertion also holds for arbitrary fixed Boolean \(t\), by taking joins on the left. It passes to any further complete factor of the selected algebra by taking upper projections. All sequences here belong to the original ground.

## The projection at a retained tree step

First work at such a step \(i\), in the extension \(M=W[G_{K_i}]\). Write \(R=B_i/G_{K_i}\). The full successor relative to \(K_i\) is \(R*\mathrm{UM}_{\rm full}\), and the selected step is \(\mathrm{UM}^M\). Consider a normalized demand
\[
       (a,(l,\dot T))
\]
where \(a\in R\) is positive and forces the side tree to have a specified frozen front \(F\) at \(l\). We allow a demand with \(a=0\) by interpreting it as zero. Let \(D\) be the compact set of pruned trees all of whose individual finite truncations are possible for \(\dot T\) below \(a\). Work in the Cantor space of tree codes. The nonempty pruned tree condition with fixed front is closed, and a truncation declared impossible excludes a clopen set. The members of \(D\) need not all be nowhere dense.

For a selected condition \(u=(m,K)\) with \(m\ge l\) and matching front at \(l\),
\[
  u\le \pi_{\mathrm{UM}^M}(a,(l,\dot T))
  \quad\Longleftrightarrow\quad
  (\exists T\in D)\ T\subseteq K. \tag{2}
\]
On the left use the Boolean value of \(u\). If it holds, \((b,K)\) meets the demand for every \(b\ge m\). Thus for every \(b\) a possible truncation through \(b\) lies inside \(K\). The tree of possible truncations inside \(K\) is finitely branching and has nodes at every height. A branch gives the desired \(T\). Conversely every strengthening of \(u\) has a side containing \(K\). At its frozen height choose a refinement of \(a\) realizing the witness truncation. The finite compatibility test then suffices. This proves (2). Below the projection one can always refine to height at least \(l\), and the front must match there.

Here is a continuity consequence in \(M\). Let \((a_n,(l,\dot T_n))\) be demands with the same frozen front on their positive parts. Assume every possible target truncation is also possible below \(a_n\) for all sufficiently large \(n\), with the cutoff allowed to depend on the truncation. Then the target projection lies below the Boolean liminf of the approximating projections.

In fact, given \(u=(m,K)\) as in (2) below the target projection, take \(T\subseteq K\) witnessing (2). Choose truncation depths \(b_n\ge l\) tending to infinity on a tail so that \(T\restriction b_n\) is possible for the \(n\)-th demand. For large \(n\), choose a **nowhere dense** \(T_n\in D_n\) realizing this truncation in \(M\). Such a tree exists in a further extension by a refinement of \(a_n\), since the actual tree there belongs to the closed set coded by \(D_n\). Existence is analytic in the ground codes and reflects to \(M\). This is the same well-founded-tree absoluteness used at the selected embedding.

Discard finitely many terms to ensure \(b_n\ge m\). The union of \(K\) and the trees \(T_n\) is pruned, agrees with \(K\) through \(m\), and its body is exactly the union of their bodies. Indeed a branch obtained from unboundedly many different indices lies in \([T]\subseteq[K]\) by convergence of the truncations. This is a closed meager set, hence nowhere dense. With height \(m\) it gives a strengthening of \(u\) below every late projection by (2). Density proves the continuity assertion. The simultaneous choice of trees and the union are made in the selected predecessor model.

## Proof of the theorem

Induct on the cutoff. For clarity one can add children for restrictions to **every initial piece of the listed finite domain**, with all the original entry data and children. When a smaller cutoff lies strictly between entries, the same initial piece can be read at that cutoff. Equivalently use the induction below on the last relevant entry of the current finite lists, retaining their already recorded descendants. Each new cutoff actually used is a fixed ordinal in \(N\). No diagram is needed for \(t\).

The relevant positions consist of all selected positions of either \(r\) or \(t\), together with
\(\operatorname{dom}(r)\cap\operatorname{dom}(t)\cap N\).
For large \(n\) these are exactly the selected positions of either \(r_n\) or \(t\) together with their common positions. Ignore higher unselected positions by projecting onto the selected algebra. More precisely, an upper bound for the target projection is obtained by dropping all entries above the last relevant position, by stability of old projections. For each approximant the resulting bound is an equality. Every selected test below the shorter projection has a prefix compatible with the joint shorter condition, and its selected tail can be pasted with the two disjoint unselected tails. The same reasoning if there are no relevant positions gives projection one for each sufficiently late approximant. This also deals with limits.

Let \(i\) be the last relevant position. The induction hypothesis at \(i\) is available for the restriction of \(r\), or for the deciding children there. In the case of a restriction cut point specified by \(t\) alone, \(i\in X\subseteq N\), and comparison of each domain entry with \(i\) is a finite test in \(N\). Include these tests for all members of \(X\) in the diagonal list. For a joint position \(i\in N\) literal agreement already fixes the restriction.

* At an unselected fixed attachment the prefix meet must be intersected with the guard \(b=\pi_H(s\wedge v)\), transported to \(B_i\). The corresponding \(b_n\) satisfy \(b\le\liminf b_n\) by sweetness. Cover the target prefix meet with \(b\) by raw refinements \(u\) below the fixed test prefix and below all \(b_n\) on a tail. For each such \(u\), induction gives (1) at \(i\) for the restricted approximants against \(u\). Take the join of these bounds, using that a compatible label meet can be appended and no later selected entry is needed.
* At a retained fixed attachment the labels themselves have Boolean images in \(K_{i+1}\), since the root is in \(K_i\). With a missing entry read as one, the projection of the joint condition is the projection of the prefix meet intersected with both labels there. Indeed the old prefix projection is stable, and upper projection commutes with intersection by a selected element. Apply induction and the sweet Boolean tail bound to the changing label. Liminf respects finite meets.
* At an unselected covering position cover the compatible prefix part by raw \(u\) deciding the fixed tree through the maximum height and refining a target deciding child at that depth, with compatible answers. Each such child is compared against this fixed \(u\) by induction. Its corresponding approximants give the same finite answer eventually. As in the first case, take the join to obtain the bound for the whole target projection.
* At a retained covering position, let \(l\) be the larger height, using only the present entry if one is absent. On the prefix part forcing compatibility the joint side is the union, with height \(l\). Split this demand by the finitely many possible frozen fronts. For each depth \(b\ge l\), and each joint truncation through \(b\) with the specified front, let \(d\in B_i\) be the Boolean value of the prefix meet, compatibility and that answer. Define \(d_n\) likewise. Then \(\pi_i(d)\le\liminf\pi_i(d_n)\). To see it, refine the target prefix part by the target deciding antichain for \(b\) and raw tests \(u\) deciding the fixed side through \(b\) under its prefix. Apply induction to the deciding child against \(u\). If only the fixed side is present apply induction to the restricted condition against those tests directly. Take the join over the refinements.

  Thus, in \(W[G_{K_i}]\), each possible target truncation is possible for all sufficiently late approximants. Possibility here is exactly membership of \(\pi_i(d)\) in the selected generic. Apply the continuity consequence of (2) in that extension. Factoring the projections by \(K_i\) gives the same inequality in \(K_{i+1}\). Indeed a condition of the selected quotient lies below the quotient projection precisely when all its refinements are compatible with the factored full demand. Equivalently compute upper projection by excluding the largest selected element disjoint from the demand and use the forcing theorem over \(K_i\). The ground indexed countable joins and meets in the inequality factor to their corresponding quotient values. Take the finite join over fronts.

This proves (1). The proof only used countability of \(X\) to keep all the selected positions stationary in the approximation and to include the extra finite comparison tests. For an uncountable \(X\), independent moving Cohen coordinates already refute the very same conclusion with \(X\) the entire forcing.

## Application to a larger incoming forcing

Suppose a chronological finite-support construction uses full UM and fixed attachments whose incoming algebras \(S\) are themselves iterations as in the preceding theorem. The edge \(H\) on the incoming side is contained in a specified countable closed selection of that iteration. Its embedding into the old side is arbitrary. The entire construction is ccc.

In the proof of Lemma 2 of the companion note use raw labels from each incoming iteration, recording also its diagram and the specified selection. At each fixed outer attachment shared in \(N\), apply (1) inside that incoming iteration and then project to \(H\). This supplies the identical tail estimate for the compatibility guard used in Lemma 2. All diagrams combined are countable and the finite matching tests are imposed simultaneously. The proof also works when different fixed attachments use different incoming iterations. In particular arbitrary countably completely generated edges on the incoming side qualify by capture. This proves ccc of the actual amalgam in this case, without identifying it with an iteration that moves a retained UM step to the beginning.

The application allows a large history on the incoming side. For an arbitrary earlier parameter algebra \(A\) and a relative Cohen mark, the entire edge \(A\otimes\mathbb C\) can still have uncountably many moving coordinates on that side. No conclusion for those edges follows just by applying (1).
