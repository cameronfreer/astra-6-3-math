# Independent referee report

**Forceable \(V=\mathrm{HOD}\) and the order of grounds**  
Submitted December 2026 preprint, 45 pages. Report dated 12 December 2026.

## Verdict

**I did not find a fatal flaw.** I tried to break the construction at the first cut, at a cut containing unboundedly many lower cuts, and at a limit of a run whose preparation supports extend beyond its selected tops. The two most plausible failures were an infinite set of unavoidable exceptional strings in Lemma 6.1 and a possible need in Lemma 7.1 for one condition below a list of lower prefixes with no common lower bound in the filter. The first is ruled out by the two different exception tests. For the second, the proof uses separate witnesses to comparison, which suffice.

I recommend revision before acceptance. The most consequential clarification concerns the data decided by the lower forcing in Lemma 4.3 and at the new cut in Lemma 7.1. I give the needed argument below. I also recommend stating explicitly which conclusions of Lemma 6.1 are required on *every* admissible tuple. I found no counterexample to either lemma in the form needed for the main proof. This report is a mathematical review, with the most intensive scrutiny concentrated on Sections 3–7. It is not a formal verification.

I read the complete submitted TeX source and checked the rendered development on pp. 21–28. All line references below are to that source, SHA-256 `b72ebb1e08678952745f972e492b32bdff03d64164de6c70a18211c63f09fd88`. I used no earlier project notes or reports.

## 1. The main proof obligation

At a cut \(i\), a program must produce a legal history on every admissible tuple through the earlier restrictions of the new condition (lines 1100–1126 and 1166–1189). Such a tuple need not arise from a full generic extending that condition. In particular the readings chosen by forcing can give wrong answers there. There are two distinct obligations.

1. For every tested tuple, the history must end-extend the old one, align exactly at its last level, satisfy all four history rules, and restore the earlier frame wherever exact restoration is required.
2. In the residual extension the condition must force the intended actual rectangle below the request, with every intended designation present. On unrelated tuples a proposal is allowed to fail.

This is how I read lines 1716–1749, 1959–1995 and 2066–2082. The wording of Lemma 6.1(iii) should include “the new condition forces that” explicitly. A selected checkpoint is a condition with a designated top and a *name* for its actual rectangle. Treating a top designation as unconditional on all tuples would make the assertion stronger than the construction proves. I found no later use of this stronger assertion.

The separation of obligations is important because it removes an apparent circle. To prove legality, it would be invalid to take a generic through a condition whose legality is still in doubt. The provisional choices can instead be evaluated using lower data, and the universal checks and ordinary rule complete the proof of legality before any appeal to such a generic.

## 2. The preparation and the varying lower prefix

### What has to be decided

Lines 1262–1325 carry most of the quantifier burden. At lines 1315–1324 the text says to decide \(q_j\) and lie below its \(k\)-prefix. **Deciding a bare condition does not in general decide its auxiliary control bound.** The support and the controlled interval play different roles. The same long condition can be used with different bounds. A witness for the stronger comparison on a particular interval must work on every admissible tuple whose lower generic contains that witness.

I would make the following small addition. In the last step decide \(q_j\) *together with its control bound and any checkpoint type needed for that comparison*. In the truncated calculation decide the corresponding flag as well as the restriction. Take the decision below \(r\) and the selected \(k\)-prefix. Such decisions exist in the actual \(G_k\) by the set forcing theorem, the membership forced by \(r\), and finite directedness. The mixed names at lines 1282–1287 already provide for a flag. No larger program is needed. If “deciding the entire \(q_j\)” includes the auxiliary data by convention, make that convention explicit.

There is a related minor mismatch. Lemma 3.5 assumes increasing intervals of control (lines 930–939). Lemma 4.3 says each cut is eventually controlled but then takes intersections starting at the *first* controlled occurrence (lines 1267–1270, 1292–1295). If control could lapse, an intervening uncontrolled terminal tree need not lie between two controlled trees by inclusion.

For a concrete test take \(k=0\), \(n=1\), \(\xi=\omega\), fixed support through \(\omega\), and trivial successor entries. Control the first cut \(\omega\) at every stage except stage \(1\). At stage \(j\) append height \(j+1\) above the historical height-zero level and the preceding levels. On inputs extending the one-bit string \(1\), restrict the full tree at coordinate \(1\) to the bit \(0\) at every controlled stage and to \(1\) at the uncontrolled stage. Leave all other coordinates full, use the anchor for all other inputs, and make no designations. The height-one zero test distinguishes precisely the indicated inputs. The historical order permits all these moves since the change is bounded. The controlled stages descend exactly, but intersecting *every* intervening tree would leave only the empty node at the changed coordinate.

The example defeats the first-occurrence recipe under the weaker reading. The claimed bound still exists. Either require increasing control intervals or take the intersection over a permanently controlled tail at each cut. The earlier histories are included by end extension. For a pair of cuts one can discard initial terms until both are permanently controlled. All the runs I checked in Sections 6 and 7 have increasing controlled intervals.

### Why no common lower bound in \(G_k\) is needed

Here is the verification I would insert to avoid a stronger, generally invalid, inference. Choose \(r\in G_k\) forcing that the named list has the stated properties, including existence in the lower generic of each pairwise witness. At a test through the new restrictions at \(i\), let \(H\) denote the tuple's \(k\)-filter. It contains \(r\), so it selects a list and contains, separately for each pair, a witness to that pair's comparison. The witnesses refer to ground tests on **all** admissible tuples. Thus, assuming membership through the earlier indices, the very tuple under consideration satisfies the relevant end-extension and restoration comparisons for its chosen list. This gives the descending trees used in the intersection.

To pass from \(i\) to \(i+1\), fix a list index and take the dense decisions below \(r\) described above. On each such decision the mixed entry compares with the specified ground restriction on all tuples in that test. The bounded membership argument of lines 1239–1251 therefore puts that restriction into any applicable \(\mathbb S_i\)-generic. One can apply this conclusion to each index separately. A common member of the filter below the infinitely many decisions is never inferred. This explains why the argument works even before admissibility of the actual generic at the top cut is available.

For the countable auxiliary run in Section 6, also require \(r\le (B_0)_{\le n}\) and force that the first term is the fixed \(B_0\). Then the comparison with \(B_0\) holds for every tested tuple through the new restrictions, giving literal extension of that first term. The remaining comparisons may be separative. A generic containing the final condition contains each earlier condition by the density argument of lines 1240–1244. This is exactly the distinction needed at lines 1844–1855 and 2067–2073.

### Tests of the preliminary lemmas

* In pure restoration (lines 870–926) the least cutoff cannot be an internal limit. At a purported limit cutoff, inclusion at the cutoff makes the two old inputs comparable. Alignment and temporal descent at that lower cut then give a smaller cutoff. At a successor cutoff the failure at its predecessor persists under truncation. This calculation survives a change of the lower prefix.
* The freezing procedure in Lemma 5.1 (lines 1592–1645) needs option (ii) of pure restoration. Mere descent on the moving tail would allow earlier coordinates to be disrupted cofinally often. Option (ii) keeps the through-\(k\) part of every continuing higher label unchanged. At a limit, each fixed coordinate \(a\) therefore needs only the steps up to its freezing, fewer than \(\kappa_a\), including the finite case. At a frozen internal cut its decided input and earlier label have stabilized together. For the shooting entry at \(b+2\), the number of steps before freezing is less than \(\kappa_{b+1}\), the closure actually available there.
* The simultaneous reading argument does not require reading an entire \(\kappa_i\)-sized tree at \(i\). A retained tree and certificate at \(j\) are read at the following cut, strictly above \(j\). The readings at \(i\) itself are bounded strings, ordinals and a bit. The small-code argument at lines 1373–1417 and 1648–1685 is sufficient for these requests. In the class case one can package a bounded collection of requests as one set-valued request before strengthening for a witness name. This avoids an implicit appeal to a global maximum principle for class forcing.

## 3. Lemma 6.1, including adversarial tuples

### Getting a locally expressible proposal

At an endpoint \(d\), the prior public witness is decided by the requested stem. Any path \(y_d\) in the requested tree passes through it. Once the current history is raised past the witness, temporal descent gives (12) on a final interval. A smaller remaining endpoint is a strictly smaller ordinal, so this procedure stops after finitely many pieces. The gaps outside the pieces consist of finite strings of noncuts and their cut endpoints (lines 1763–1811).

For an interior cut \(i\), raising the next height past the previous stem length is essential. The stem lengths then interleave with the heights and have supremum \(\lambda_i\). Each later stem splits in each earlier tree by inclusion. Closure of splitting nodes in each tree gives *both* successors of \(s_i\) in their literal intersection. At an endpoint the same inference uses the recorded splitting heights on \(y_d\). The countable length is less than every active cardinal because the start is a positive successor (lines 1813–1877).

I tried to make the program at an interior \(i\) require the upper endpoint \(d\) as a constant or a tree at \(i\) as an input. Equation (13) blocks this attack. On the actual tuple its own old label supplies the part of the current piece below \(i\). The lower designated strings give the restrictions, and the previous completed piece is supplied by the program at its earlier top cut together with retained boundary data. On any other tuple this calculation is merely a candidate subjected to the tests. The finite list of lower boundaries, a flag for being an endpoint, and the restoration flag suffice at \(i\). The ordinal \(a\) itself is needed for the cutoff only when \(a<i\). This respects the hereditary size bound in lines 1931–1957.

### The collision test

This is the part I regarded as most likely to fail. Fix a tested tuple at \(\beta\) and an ordinary input there. Write \(P\) for its preceding terminal label. Even if every candidate reading were unreliable, the following argument only uses accepted lower tests, the old alignment of \(P\), and the zero anchor.

Suppose three collisions \(i_0<i_1<j\) occur in one piece of the retained interval. If the new designation at \(j\) is available in \(P_j\), the old stem of \(P_j\) decides its restriction to the old height. By (4), \(P\upharpoonright j\) is **exactly** the lower old label tested in (iii) when the designation at \(j\) was accepted. That test gives an ordinary available node at all but at most one earlier cut of this piece. The two earlier collisions contradict it.

Otherwise a node at the new height exists by perfectness and can only be the zero node. The old prefix is then the old anchor. At every earlier cut \(i\) in the piece its tree is full above \(0^{\lambda_i}\). If the new height is at least \(\lambda_i+2\), there are at least four continuations, and at most two are exceptional. At height \(\lambda_i+1\) a collision requires precisely the designation \(0^{\lambda_i}{}^\frown 1\). Of two such earlier cuts the later could not have passed test (ii). This argument still works if the proposal at \(j\) failed and there is no designation there. When both exceptional choices are available one may use the first argument.

Consequently there are at most two collisions per piece. Finiteness of the decomposition now gives a last collision whenever there is any. An “at most one exception” conclusion about the actual requested rectangle alone would have been insufficient. The universal acceptance tests at lines 1966–1985 supply the missing uniformity.

### Truncation and separation

At a retained ordinary cut above the last collision, truncation preserves the old cutoff by the predecessor calculation, or preserves the common cutoff \(a+1\) at a new cut. The retained lower cuts in the new case are themselves above the old top. The same last collision remains in the truncated interval. Node choices must be deterministic in the stated local data, including the priority between exceptional strings. Thus the lower ordinary rule repeats exactly the choices in the higher label. At the last collision itself the construction uses the new lower label directly. In the restoration case inclusion \(P_j\subseteq D_j\) identifies the old input there, so its earlier part is restored by the accepted comparison or the zero anchor. A splice at a successor respects the predecessor certificate by stem extension, and at a cut there is no adjacent predecessor (lines 2022–2055).

A hit and a nonzero miss with identical prior outcomes have the same \(P\). On a final interval the miss uses second restrictions at all noncuts. By test (iii) this separates it from the proposed hit at unboundedly many positions. No untested input bits enter the ordinary rule. This proves the history requirements independently of any actual success.

On the actual tuple, a zero \(s_j\) at a later interior cut forces each earlier interior tree in that piece to be the full zero restriction at every auxiliary checkpoint. Thus at most one interior zero can require the single-step exception in (14). The two-step choice leaves the continuation \(11\) available in the other zero cases. At a nonzero split the other successor is ordinary. These facts validate the exception tests. Equation (13), the retained data, and inclusion below the request validate the first test in increasing order of cuts. This discharges the second obligation only after the first one is complete.

## 4. Lemma 7.1 and the fixed-quotient objection

The top \(b_j\) of a selected response can fall short of its support \(d_j\). At a limit of the run the useful assertion is

\[
 b_j\le d_j<b_{j+1}<b_* \quad(j<\xi),\qquad
 b_*=\sup_{j<\xi} b_j=\sup_{j<\xi}d_j.
\]

I would include this entire assertion among those forced by \(r\) at lines 2143–2146. Knowing only that the earlier tops are smaller would leave open whether an earlier unregulated support already had an entry at \(b_*\). The actual runs have the stronger property by lines 2107–2110, so one can force it with a single \(r\) by the ordinary set forcing theorem for the lower forcing. Include the control bounds and types discussed in Section 2 of this report.

Each fixed internal cut is eventually controlled. In the actual rectangles a coordinate formerly at the top initially has the empty certificate. Every later certificate lies on the history determined by the next stems. At an internal cut the actual prefix is precisely the terminal label restricted to the active interval once that cut is controlled. Dropping earlier terms of a decreasing intersection gives the same literal trees, so the aligned identities persist at the limit. Unregulated appearances before first control are accounted for by end extension of the histories.

At \(b_*\) the alternative height-one label can be a program because every earlier selected top is strictly lower. A mixture needs at most \(\kappa_n\) alternatives per stage and fewer than \(\kappa_n\) stages. Each bounded restriction has hereditary size at most \(\theta_{b_*}\). Even when these sizes are cofinal in \(\theta_{b_*}\), the union has size at most \(\theta_{b_*}\). On arbitrary tested tuples the program must check the reconstructed rectangle for alignment and legality and fall back to the anchor at \(1\) on failure. This fallback suffices because the cut is new. On the actual tuple, separative comparisons retain all the earlier decisions, so the reconstructed rectangle passes. At no point is a new height-one entry inserted into an already committed history.

The obstruction in Appendix C (lines 3612–3645) is genuine for a fixed quotient. It does not contradict this construction. The latter may choose a new preparation entry at \(b_*\). Two plays can require incompatible entries there. The argument transfers the existence of a common extension for a given short list of dense requirements by forcing density. It does not transfer a rule for playing against all opponents after the preparation is fixed.

## 5. Other checks and limits of the verdict

* In Section 2 I checked the prescribed limit split, the separation of fronts and the transfer of disjointness (lines 555–575, 603–653, 679–695). The path test in (2) is important. Two old closed sets with no common old path need not be treated as absolutely disjoint in arbitrary outer models. A common condition would itself have an old path, which supplies the required contradiction.
* In Appendix A, lines 3315–3321 should say that for **each fixed input** and bounded output segment, a bounded portion of that input suffices. Regularity gives this pointwise statement. At an uncountable cardinal a level of the decision tree may have \(\kappa\) nodes, so regularity alone does not bound all their queried indices uniformly. The discrepancy argument at lines 3392–3397 uses only the pointwise statement.
* The stopping argument in Section 8 avoids a final lower bound at length \(\kappa_m\). A proposed common prefix in \(R(y)\) has a bounded certificate along \(y\), so one later stage exposes the contradiction (lines 2308–2324). The run is chosen inside \(K_m\), as required for applying its chain condition.
* In Section 9 the trivial intersection of the tail algebras alone would not establish intersection of the corresponding models. Lines 2830–2852 also pull the short sequence of name indices into the lower model and take a Boolean limsup. That is the additional step needed. The subsequent path reconstruction uses only suffix membership and the old first-nonzero positions (lines 2868–2913).
* I checked the question against [Hamkins and Yao, Question 20, p. 25](https://arxiv.org/pdf/2611.19573#page=25) and the uniform enumeration against [Fuchs, Hamkins and Reitz, Theorem 12, p. 5](https://arxiv.org/pdf/1107.4776#page=5). The proposed result addresses the stated consistency question. Neither reference supplies the new construction.

The relative-consistency argument at lines 3093–3206 is schematic. I checked its dependency order, including that the rectangle forcing theorem is not used to prove its own stopping lemma. I have not formalized the finite-fragment bookkeeping. For publication I would prioritize the explicit lower-prefix and control assertions above. They clarify exactly where a proof on actual generics would be too weak and why the present construction can meet the stronger requirement.
