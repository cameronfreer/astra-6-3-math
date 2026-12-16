# Audit of the chronological smoothing step on a bounded finite diagram

Use the temporal alphabet \(S(\lambda)\) with \(\lambda\) any fixed nonzero limit ordinal and the conventions of [paired heights](agent-model-paired-heights.md). Also use \(\bar S(\lambda)\) for the full dyadic alphabet. All statements are in choice models. The lemma is about smoothing, conditional on the existence of a coherent system at earlier vertices and on the indicated rough extension step.

## 1. Independent laws and left multiplication

Suppose one has a system r of unary probability charges on the vertices of a finite-height diagram, coherent on old bounded scalar Lipschitz readings. Let \(V(r)\) use independent successive draws in reverse slot order at each vertex, the rightmost slot drawn first. Assume each r is supported at every cofinal minimum tail and every small mesh bound. Where the additional finite-part and grid marks of paired heights are in force, require these marks on each r as well.

For any bounded single test on ordered tuples, projections to slots erase the unused integrations and give the appropriate lower-arity readings. The supports are ordered since each newly drawn slot lies above every name of the finitely many preceding actual slots. Finite-part order across a tuple follows by the same argument if the least finite part escapes. The bounded-differences variance estimate is
\[
                     V_{V(r)}F\le\sum_i M_i^2
\]
on fields of weighted oscillations \(M_i\), by the successive conditional variance identity. For old Lipschitz tests one may compute the independent iterates on the full product. At each actual history the next conditional function is Lipschitz with the remaining coordinate bounds, and the old and new versions agree by backward induction.

Take a second coherent projective law Y of class \(\mathcal C\), tight on all bounded Lipschitz Hilbert fields at a specified vertex. Let
\[
                        U=Y\star V(r).
\]
Then U is tight at that vertex, even if r there is rough. Conditional on the actual Y input x, apply the independent variance estimate with weights restricted to each occupied level of x. This costs at most
\[
            \sum_i \|w_i\|_\infty\,M_i\,\operatorname{mesh}(x_i)
\]
and its outer reading is zero. The conditional weak mean is a bounded Lipschitz Hilbert function of x by coupling on the ordered union of level names. Apply Y tightness to it. Thus the unary marginal u of U is tight, and its independent powers \(V(u)\) are admissible whenever just a family of independent powers is needed.

If Y has constant readings under all actual substitutions, so does U. The suffix converts a bounded Lipschitz scalar test into another bounded Lipschitz scalar test. In particular it is **not** necessary that \(V(r)\) have constant readings.

## 2. Observations on an ancestry arrow

Suppose Y and r satisfy uniform panel transfer along every old arrow. Here panel transfer for an old field requires the new charge to give zero to its supremum-norm discrepancy from the old weak reading on each prescribed compact observation panel. Assume the panels avoid all old null sets and their construction works for the countable lists of Borel codes used at that arrow. The individual lower tests and conditional tests are bounded Lipschitz, with pointwise uniform bounds in the observation parameter.

Then \(V(r)\), U and u each have panel transfer. For the first, at a tuple of actual earlier draws compute the old continuation by the weak reading of the remaining factors. Use limsup conditional expectations on one fixed generating sequence of finite partitions, as in [paired heights](agent-model-paired-heights.md) §5. The cell estimates give the pointwise Lipschitz bound on the resulting Borel versions. At the given history the original and revised versions agree off an old null set, avoided everywhere on the panels. The discrepancy of a new actual outcome is bounded by the sum over steps of the discrepancies between the old conditional function applied to the actual draw and its old conditional weak reading. Each summand has zero new expectation of its panel supremum by transfer at r, at that actual history. The same argument for U uses first the old conditional readings through \(V(r)\), then transfer at Y. The argument is pointwise in the finite actual history, even if the possible histories form an uncountable set. One does not intersect an uncountable sequence of measure-one events in the new world. Each discarded Borel null code separately belongs to the old world.

On an already treated arrow the *new* source for these assertions is the product U at the lower vertex. One should not assert that left multiplication preserves the earlier scalar readings of r unless there is an independent reason. When chronological smoothing is used recursively, the entire currently treated subdiagram is multiplied, including the lower vertices outside the target's upper cone. This keeps agreement by the product calculation.

## 3. The chronological list survives smoothing

At one designated vertex let \(w^j\), \(j\ge1\), be a chronological list of shapes, each with the standard depth-j boundaries. Suppose its reading through a forward serial continuation R has the following property. Whenever the unit interval is tiled by standard dyadic cells in increasing time order, labelled by weakly decreasing positive indices j with each cell depth at most its label, the word using \(w^j\) at its original times on each such cell has reading at least d for a fixed scalar test f. When indices change at a common boundary give the two pieces disjoint ordered names. Identical indices may retain their common level list. Only a finite tiling is used.

Assume r at this vertex concentrates on the terms of this list with some legal ordered names and on all tails of the list. In particular each draw can be required to carry an index above every fixed bound. The construction can require strict decrease of indices in time whenever using independent r draws.

Then for every actual unary input z,
\[
                      b_{V(u)\star R}(z)_f\ \ge d.             \tag{1}
\]
The same conclusion holds for \(U\star R\). To verify (1), draw the rightmost u slot first. It is produced from one Y word y followed by independent r draws at its names, beginning with its rightmost name. Intersect its relevant time interval in z with the y-level intervals. Each intersection is a dyadic-endpoint interval. Conditional on z and y, only finitely many cells are needed to refine it into standard dyadic cells, with a fixed finite maximum depth. The newly drawn r indices can all be required above this depth, and above every previously used index from the right. On every such piece the output uses the original times in the chosen list word. Continue to the next u slot. Its Y draw is made only now, so the already realized r indices and every height in the right-hand slots are finite data at this stage. Its independent r draws exceed them. Repeated cells made while tiling one piece share its list index. The resulting whole word therefore has a legal tiling on a set of full iterated reading. For \(U\star R\) all Y draws are made jointly at the outset and the rest of the same verification uses one reverse list of independent r draws.

The proof does not interchange any two iterated integrations. In particular it is unnecessary that later r indices be bounded in terms of the grid of earlier Y words. Each is required to exceed only a fixed depth and fixed indices already known at its own choice. The argument still works if r is replaced by the unary marginal of another such smoothing finitely many times. More directly, preserve the property that r produces legal tilings with their minimum index above every fixed bound. In a further smoothing require that minimum index to exceed the depth of the new intersections and all earlier indices. The overlay of the two standard dyadic tilings has cell depth the larger of the two depths. Thus the chronological property is an induction invariant.

The same reasoning preserves any required finite-part marks. The levels used in a refinement are restrictions of the actual r levels to the occupied Y intervals. Cofinality and the finite-part minimum pass to all finitely many draws. For the depth mark, the least finite part of each r replacement exceeds the depth of the actual Y grid, and each r interval already has its own depth bound. Intersections again use the larger depth.

## 4. Application to a finite induction

Assume for diagrams strictly shorter than a given bound one already has a coherent vector Y of everywhere tight projective laws on the chosen alphabet. After constructing a rough unary r through one such shorter subdiagram, including any designated chronological list there, use §§1–3 to replace the whole current vector by u before extending farther. This supplies tightness at all current vertices for a fresh panel extension. If successive levels are added one at a time, repeat the smoothing on the enlarged shorter diagram before the next level. At the final level no new source needs to be tight, and \(V(r)\) is a legitimate multiplier by §1.

This step assumes the rough components can be chosen with the required panel and scalar agreements. It does not establish that assumption for an arbitrary binary join or provide a limit construction over diagrams of unbounded depth.

## 5. Fixed histogram proviso

On the integer alphabet write the scalar histogram of P as
\[
             m_P(g)=P_1\big(y\mapsto\int_0^1 g(y(t))\,dt\big).
\]
For any projective laws A,P one has \(m_{A\star P}=m_P\). For each actual outer word the conditional reading sums the integrals over its finitely many level intervals. Every P slot has the identical marginal, so by finite linearity these sum to the displayed reading. There is no exchange with an infinite ordinary integral.

If a semigroup \(\mathcal C_0\) requires prescribed histogram values at earlier components, an auxiliary chronological multiplier V need not itself meet these values. Suppose V satisfies the other requirements, R has the required histograms and \(R\star e=R\) for the chosen idempotent in the minimal left ideal. Then \(V\star R\in\mathcal C_0\) by rightmost retention and
\[
        V\star R=(V\star R)\star e\in\mathcal C_0\star e .
\]
Thus the usual spectrum comparison still applies. No scalar requirements from the entire current world are needed on the chronological list to enforce the already prescribed histograms.

For the restricted chart comparison of [panel charts](agent-profiles-panel-chart.md), the fresh panel step is needed only on the designated ordinary arrow. At later vertices a previously recorded sup fee is a bounded Lipschitz test from the vertex where the panel was chosen. Its zero reading passes by scalar agreement alone. Nothing in this audit asserts that arbitrary binary joins admit two simultaneous fresh parent-panel extensions.
