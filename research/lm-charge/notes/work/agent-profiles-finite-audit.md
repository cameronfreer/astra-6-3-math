# Audit of finite-height temporal diagrams

This treats the semigroup, the compact-panel argument, and the stabilization of the physical readings in the [finite checkpoint](charge-checkpoint-2026-12-16-finite.md). The forcing of hereditarily symmetric names is a separate step.

## 1. Data and observation codes

Work in a ZFC ground. Fix a set-sized diagram of finite labelled charts, using one representative per unlabelled type, with the indicated embeddings along each occurrence of an ancestor. Repeated occurrences of one type receive the same name under its identification. The height of a binary successor exceeds both predecessor heights. At each nonroot vertex take a final product adding uncountably many Cohen reals over its preliminary model. The model just before that product contains its predecessor models. At a designated immediate successor d of c, first count all c-reals, and before the last Cohen product choose compact subsets \(K_j\subseteq2^\omega\) with conull union, with the following three properties.

1. Each \(K_j\) misses every c-coded Borel null set.
2. Every real Borel function coded in c has a continuous restriction there.
3. Every c-coded sequence of bounded Borel functions converging almost everywhere to zero converges uniformly to zero there.

Take Lusin and Egorov sets for the counted codes with summable losses for each j, and then compact subsets, with total losses tending to zero. Nullity and conullity of Borel codes persist. For the continuity assertion one can keep continuous extensions to the full Cantor space for each restriction. Equality on the compact set with the original code persists by emptiness of a Borel set. This also gives permanence of the compact maxima.

The observation parameters below are fair bits. If a bounded field \(F(x,t)\) has Borel sections in t and a common Lipschitz bound in x, put \(h_F=p_xF(x,\cdot)\) in weak \(L^2\) notation. For any count of arguments, including an uncountable domain of x, use the following convention. Represent each bounded \(L^2\) element by the limsup of its averages over the successive finite partitions into cylinders at depths n. This agrees almost everywhere with the element by martingale convergence. If two such elements have difference bounded almost everywhere by a constant, their versions have that bound everywhere by the cell inequalities. Thus an \(L^\infty\) Lipschitz inequality between the weak readings of pairs of actual inputs becomes a pointwise Lipschitz inequality of the chosen versions. Each fixed-input identity in \(L^2\) is an identity at all points of the K's, because each exception is a c-coded null set. There is no need to form one null set by an uncountable union.

Use the temporal alphabets \(S(\theta)\subseteq\bar S(\theta)\) on any nonzero limit ordinal \(\theta\), with ordered tuples and same-time substitution as in diamond laws (`agent-lifts-diamond-laws.md`). Their actual points are unchanged under forcing. Use the weighted variance class of [universal Hilbert ultrafilter](universal-hilbert-ultrafilter.md) with ordinal cofinality replacing integer escape. One-slot requirements are cofinal minimum, vanishing mesh, and the following two agreements. In the projective case require them at every fixed arity.

* Scalar agreement holds along each arrow for every earlier bounded real Lipschitz field.
* For each designated arrow \(c\to d\) and every earlier uniformly bounded and uniformly pointwise Lipschitz observation F, require
\[
            p_d\big(x\mapsto\max_{t\in K_j}|F(x,t)-h_F(t)|\big)=0
                 \qquad(j\ge1),
       \quad h_F=p_c F .
\]
Take fields on the full step-function products. A scalar test on the ordered set extends by the ordinary real Lipschitz extension formula. In contrast, for the observations on uncountable domains do the conditional calculations on the full products to retain Borel sections.

## 2. One-slot extension

Suppose an assignment through height \(n-1\) is Hilbert-tight there. It has a one-slot extension through n, without any tightness conclusion at the new vertices.

At an ordinary vertex impose all the old scalar tests with positive slack at their respective earlier readings, alongside every tail cutoff. Finite intersection follows from the predecessor ultrafilter. At a designated d allow also every displayed panel test. In c, for any finite list of old observations, scalar tests, and a cutoff, take a sequence of actual words beyond the cutoff whose first-list discrepancies have square-summable \(L^2\) norms. This is possible by Hilbert tightness of the earlier fields \(x\mapsto F(x,\cdot)\). Include the scalar tests as constant sections. Every discrepancy sequence thus chosen has a c-code for the sequence of Borel functions and converges almost everywhere to zero. Hence all the required finite tests can be met by one late word in d. The ultrafilter lemma gives a single lift. Additional upper tail and mesh bounds are included in this argument.

At a binary vertex the two private laws first agree on every bounded Lipschitz test of the common base. For a random join this base means \(M_c[t]\). Indeed take a name in the random algebra for such a test. One may restrict to a positive event in the generic on which fixed rational bounds for the size and Lipschitz constant hold, using zero elsewhere. Each fixed x has an old Borel reading. The preceding cylinder convention makes these readings into one earlier field, with the desired bounds everywhere. For any actual x the particular t preserves its reading since the exception is c-null. At each private occurrence the specified embedding puts t in the designated union of compact sets. Scalar inheritance of the corresponding d maximum gives the value \(h_F(t)\) on both sides.

The ordinary rectangle argument now works over the indicated common base, as in diamond laws §2. In detail, a failed finite intersection of Lip constraints with tolerances and a tail would give private nonnegative Lipschitz discrepancies \(g_i\) of zero reading and a rectangle forcing at least one discrepancy to exceed a fixed positive threshold at each point on the tail. Force numerical bounds for the two Lipschitz constants. Take the coordinatewise infima \(g_i^*\) of possible values in the separate quotients below that rectangle. They are common-base Lipschitz functions. Both have zero reading under both private laws, by the agreement just proved. This gives a common actual point on the tail where both infima are small, contradicting the rectangle by independent refinements. Use the maximum principle for the required name. When a vertex has additional forcing after the product, preserve the readings by an ordinary further extension.

All these steps concern one new height. No future use of a rough assignment as a tight predecessor is asserted.

## 3. Closure of the simultaneous semigroup

Suppose compatible rough one-slot assignments through n exist for each nonzero limit ordinal alphabet, with the two agreements of §1. Form the set of vectors of names for projective ultrafilter laws on \(S(\theta)\) through n, modulo the respective forced equalities, satisfying the variance class conditions and the two agreements at all arities. Name ranks can be bounded for each fixed diagram and alphabet. There is no restriction of the activations in a later tower to ordinals of the original charts.

An independent reverse product \(V(r)\) from a rough one-slot assignment r is a member. Here choose the last slot first and move left, so strict order holds on a full set. To see the agreements, evaluate a field on the full product, integrating later variables backwards. Scalar agreements pass one by one on fixed earlier tuples. For a panel, keep the **old** successive weak continuation means. Each step discrepancy for the old means has zero maximum on the panel under the corresponding new law, by the one-slot condition. The old conditional functions have uniformly pointwise Lipschitz versions by §1, since the bounds in \(L^\infty\) survive weak means by positivity. Add the discrepancies for the finitely many steps. This proves the two agreements for \(V(r)\). Its variance bound is the independent successive-differences estimate.

The class is closed under substitution, including the corresponding two-alphabet calculation with outer alphabet \(S(\omega)\) and final alphabet \(S(\theta)\). Indeed, for real tests the inner conditional mean is Lipschitz on the full outer product by coupling on unions of the ordered lists of distinct labels, separately in each slot. The same argument gives the pairwise \(L^\infty\) inequalities for the old observation means, hence pointwise bounds by §1. For every fixed outer tuple the remaining test uses a finite arity. Its new inner maximum error from that old continuation has reading zero. The maximum error of the old continuation from the old final mean has outer reading zero. The triangle inequality proves the panel clause. The variance calculation uses the weighted integrals on the pieces of each fixed input, with the sum of squares having zero outer reading by diffuseness.

For a coherent tower through all stages below a limit \(\lambda\), use the rough compatible one-slot assignment on \(S(\lambda)\) for independent activation heights in each slot, in reverse order. To reach \(\alpha<\lambda\) descend the actual finite list of distinct heights and then \(\alpha\), inserting one level at each occurrence and applying the existing jumps jointly to all active levels. The calculation is [paired heights](agent-model-paired-heights.md) §3. For the full activation domain, before extracting the list replace heights at most \(\alpha\) by \(\alpha+1\), a contraction. At a shared height order levels by slot, and within slots keep each level's descendants in order. The use of disconnected restrictions of times on the full domain is allowed. Couple two activations on the ordered union of their lists. The outputs agree wherever the two activations agree. Projectivity and the earlier tower identities remove the unused levels and omitted heights in each marginal. For a fixed activation list the same coupling, on the ordered union of the distinct replacement labels per slot, gives Lipschitz continuations at each jump. This supplies all the real and observation arguments required above.

For the weighted variance estimate at fixed activations, each new piece with assigned weight integral m gives at most \(8m^2\) on its first jump. Its descendant contributions at subsequent jumps have zero earlier reading by diffuseness at that first jump. The number of jumps is finite for the fixed tuple. The sum of the first contributions is at most
\[
    8\sum_i \|w_i\|_\infty \left(\int w_i\right)
                                      \operatorname{mesh}(h_i)
\]
for activations \(h_i\), and has zero outer reading. Variation of the activation draws is bounded by the sum of squared slot masses by the coupling. Escape and mesh come from the last jump. Inserting an intermediate cut below every actual starting height leaves the computation unchanged by the earlier tower identities. This is a full restriction at the activation stage for each prescribed cut, proving coherence of the new top. Panel telescoping applies first conditionally on a fixed tuple and then at the activation law. No uniform bound on the length of the list or countability of the alphabet is required.

Thus the [coherent-tower algebra](agent-tags-idempotent-towers.md) applies, giving a minimal left ideal and an idempotent e there. Forward and reverse serial insertion from e are members of the semigroup, by the same calculation with one slot introduced at each step and the idempotent deleting vacant steps. At the first jump of each slot one charges the full slot mass squared, with factor eight, and later contributions from the same slot have zero reading. Both serial laws end in e and belong to the ideal.

## 4. Chronology and smoothing

Use induction on finite height n, making the assertion for **all** nonzero limit ordinal alphabets. The induction conclusion is a simultaneous vector of singleton scalar substitution laws at every arity. Its entries are Hilbert-tight. At height n the previous conclusion and §2 supply the rough assignments on every alphabet needed in §3. At height zero just use arbitrary cofinal diffuse one-slot ultrafilters, since no extension or panel is involved.

Let R be the simultaneous forward serial law of §3. In each vertex the compact unary spectrum of every member of the ideal is the same, by the two left factorizations. Prove singleton successively in order of vertex height. Fix a vertex v of height k. Take a name for a nonempty relatively open basic patch U of its unary spectrum. If needed take the whole space off the condition in question.

First make a rough vector r through k. Below k use R's unary laws. These are already tight by unary constancy, since evaluating scalar projections and squared norms on arbitrarily fine inputs makes the variance bound tend to zero. At height k use §2 except at v. At v choose a chronological list of shapes as in [binary diagrams](agent-profiles-binary-diagrams.md) §3. Impose at the chronological law all required predecessor scalar tests and all required direct panel tests, including arbitrary positive tolerances and minimum-name cutoffs.

Here are the details of simultaneous feasibility. In extending a finite list, the frozen-suffix constraints for the new prefix specify a nonempty open set O of the unary R-spectrum at v. Forward seriality makes each frozen suffix act continuously, and the preceding shape witnesses consistency by retiling at the preceding depth. The previous shape contains that whole grid. Since \(R\star R\) has the same spectrum there is an actual input x with all required grid boundaries and \(b_{R\star R}(x)\in O\). The grid can be required by choosing an input of sufficiently small mesh in a smaller patch and splitting crossing pieces. This is the usual coupling on the unchanged intervals.

In a draw \(w=x[R]\) the new point \(b_R(w)\) belongs to O on a full set. Every earlier scalar test f has its prescribed value in this draw by R's agreement at the arity of x and the earlier unary constancy. At a direct distinguished edge every old observation F can be tested on the old field \((z,t)\mapsto F(x[z],t)\). Its earlier weak center is the same as that for F on the unary law by earlier unary constancy applied to all scalar projections. Its compact fee in the new draw therefore vanishes. This establishes feasibility of a renaming of a next shape meeting any finite set of these requirements, since the grid and cofinal minimum also hold on full sets.

The countable extension order of finite lists is coded by one real in the v-model. Use a fresh Cohen factor over an intermediate model containing this real, all the predecessor data and the compact sets. The dense sets requesting a later shape admitting some renaming meeting each given finite demand are in this intermediate model. The density check is absolute since the witnesses are finite lists with actual ordinal names. The chronological list from that Cohen factor works simultaneously. At the trivial root no such obligations exist and one chooses the list directly. Extend the resulting family of demands to a rough one-slot ultrafilter at v. This is the only step needing a choice of special shapes.

For precision let \(C_b\) be the set of words whose **shapes** admit a tiling by standard dyadic cells using the chronological list. The indicated shape indices must be nonincreasing in time, and at least b and at least their respective cell depths. For equal indices use the same word. Distinct indices receive strictly ordered disjoint ranges of names, with arbitrary order-preserving renaming allowed when considering a shape. The initial rough value at v contains all \(C_b\).

Suppose a compatible one-slot family is available through a height j with \(k\le j<n\). Take a simultaneous singleton law Y on \(S(\omega)\) through j, available by the outer induction. Replace all current one-slot laws by
\[
                            r^+=(Y\star V(r))_1 .
\]
The full calculation in §3 proves both agreements. Every entry is tight, since conditional on an actual outer word y the variance on a Lipschitz Hilbert field of constant L is at most \(8L^2\operatorname{mesh}(y)\), and the conditional weak means are Lipschitz in y. Moreover \(r_v^+\) still contains every \(C_b\). Conditional on y of grid depth D, use the reverse-slot draws. In each slot use a witness whose indices are at least \(\max(b,D)\) and strictly exceed all indices in the preceding fixed draws. These restrictions have full reading at the corresponding steps. Clip each witness to the outer interval assigned to that slot. Refine each used dyadic cell only to the larger of its own depth and D. There is no need to refine older cells to the grid of a subsequently drawn word. The result is a legal tiling. Now apply §2 to extend by rough choices at height \(j+1\).

After these finitely many steps the law \(V(r)\star R\) belongs to the ideal. At v each actual input to \(V(r)\) gives a legal tiled shape by the same clipping argument. Consequently its final spectrum is contained in \(\overline U\), by the chronological property. Equality of spectra forces singleton at v. This proves the height induction within §3. Forward and reverse serial insertion now prove all higher arities as in diamond laws §6. No enlargement of the already chosen diagram is used to make the spectrum comparison. Finally apply the variance bound to arbitrarily fine actual inputs to prove tightness at every arity. This completes the outer induction.

## 5. One physical family

On the integer alphabet start at height zero with any cofinal diffuse one-slot ultrafilter. At each height use the proved singleton family through that height to smooth, then extend by §2. No chronological requirement is needed in this last recursion. For a bounded real function a of an integer define
\[
                      m_r(a)=r_w\int_0^1 a(w(s))\,ds .
\]
For each actual outer y the conditional reading of this test in the smoothing formula equals
\[
          \sum_{I\text{ a level interval of }y}
                  r_w\int_I a(w(s))\,ds = m_r(a).
\]
This uses a finite sum of one-slot marginals. It is exact before averaging y. Thus each already assigned physical mean never changes. The two agreements in the construction imply in particular scalar agreement of these means along every chart arrow, because the displayed word test is bounded Lipschitz. Escape gives zero on finite sets. This provides the claimed names on all finite charts at once. There is no limit assertion for the auxiliary ultrafilters.
