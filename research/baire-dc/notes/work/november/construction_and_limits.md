# Regular subiterations and a cross-base obstruction for the Baire-property construction

10 November 2026. The branching investigator independently checked the shared-terminal comparison, its extension to aligned subiterations, and the obstruction for all weak-calibre cores stated below. The consistency target remains open.

## Shared subiterations have ccc products of their remainders

Work in ZFC. Fix an ordinal lambda, a set I of selected coordinates, and finitely many finite-support iterations Q_i of length lambda. At a selected coordinate every Q_i uses full Universal Meager forcing computed in its own predecessor extension. At an unselected coordinate allow all the Q_i to use full UM or trivial forcing. The proof works with other unselected iterands when the product of their fixed own-model interpretations is forced ccc by the prefix amalgam constructed below. Let P use full UM at every selected coordinate, computed in its own selected predecessor extension, and use trivial forcing elsewhere. All inclusions retain the selected tree names. The argument works inside a common ccc parameter extension, including one obtained by forcing with an entire earlier iteration stage.

For each stage alpha form the actual complete algebra

\[
D_\alpha=\operatorname{RO}\left(P_\alpha*\prod_i(Q_{i,\alpha}/G_{P_\alpha})^{\rm fixed}\right).
\]

Then the coordinate maps give a chain of complete inclusions D_alpha into D_beta for alpha<=beta. Every D_alpha is ccc, and at each limit delta the union of the earlier tuple presentations is dense in D_delta. In particular P_lambda forces the product of the differently evaluated remainders ccc when they use this common selected generic. No forcing axiom is needed. Identical ambient iterations give ccc of every finite power of the quotient. The usual Delta-system argument then covers finite-support products of any set of factors for which every finite subfamily satisfies these hypotheses.

### Reductions of the selected subiteration

At a selected successor, inclusion of old UM into the full recomputation preserves all maximal antichains belonging to the smaller predecessor model. Each such antichain is countable. Existence of an incompatible full UM condition is analytic in its code and hence absolute. Applying this to the induced generics gives a complete inclusion of the two total iterations over the original ground. At an unselected successor the smaller iteration stays constant. The order and validity of each old UM tree condition agree in the larger predecessor model.

Here is the reduction at a limit delta. Take an ambient finite-support condition q in Q_i,gamma for some gamma<delta. Take its reduction p in P_gamma. For every selected finite-support strengthening p'<=p in P_delta, first combine p' restricted to gamma with q in Q_i,gamma. Append the translated finite tail of p' at its selected coordinates, in increasing order. The old tree names are still valid in the enlarged predecessor and their forced order comparisons persist. This is a common ambient extension of q and p'. Thus the same p stays a reduction at later stages. Incompatibility of selected conditions is preserved because any alleged common extension has finite support and restricts to a common extension at an earlier stage. This induction establishes complete inclusions P_alpha into Q_i,alpha. On complete stages it gives the exact projection identity

\[
\pi_{P_\delta}^{Q_{i,\delta}}(b)=\pi_{P_\gamma}^{Q_{i,\gamma}}(b)\qquad (b\in Q_{i,\gamma}).
\tag{1}
\]

For general Boolean b use density of raw conditions below b and preservation of their joins, or choose a compatible raw prefix below b in the reduction argument. Equation (1) does not assert a complete embedding of the independent amalgam Q_i,gamma *_(P_gamma) P_delta into Q_i,delta.

### Induction for the actual amalgams

At an unselected successor, the shared P_alpha does not change. Above D_alpha the new algebra adds the product of the fixed additional vertex iterands. A fixed own-model UM keeps its countable centered cover, so this product is ccc.

At a selected successor work in M=V[G_(P_alpha)]. Write R_i=Q_i,alpha/P_alpha and W=product_i R_i, which is ccc by induction. The new common coordinate is U=RO(UM^M). The separate successors are B_i=RO(R_i*UM_full), retaining the same U. Let H=RO(W*UM_full). The coordinate inclusions j_i:B_i into H are complete. For b_i in B_i the companion report proves

\[
\pi_U^H\bigl(\bigwedge_i j_i(b_i)\bigr)=\bigwedge_i\pi_U^{B_i}(b_i).
\tag{2}
\]

The finite tests in an old UM condition decide the old trunk and put finitely many initial tree levels inside its frozen front. For normalized vertex conditions below b_i, make each such decision independently in R_i, then take the union of the old test tree and all finitely many named trees in H. Finite distributivity over joins of normalized conditions gives (2) for arbitrary b_i. Consequently a surviving tuple gives a positive condition in H/G_U. Compatibility of two images implies survival of every coordinate meet, by (2) or by completeness of the coordinate maps over U. This proves ccc of the new actual amalgam.

The old W embeds completely in this new amalgam. Rectangles map by the original coordinates. Any maximal rectangle antichain of W stays predense in H. A positive admitted new tuple has a positive H-image by (2). An old rectangle meeting that image is compatible with the original tuple because the corresponding coordinate meets have jointly positive U-projection. This proves predensity for the old maximal antichain. Order, positivity and incompatibility for old rectangles follow from their fixed independent W coordinates. This argument proves D_alpha complete in D_(alpha+1) without asserting regularity of the comparison map from the entire new amalgam to H.

At a limit delta, refine to raw finite ground tuples of positive Q_i,delta conditions admitted by their joint P_delta-projection. If a presentation carries an explicit P_delta guard, incorporate it into one Boolean coordinate before refining. All the finitely many raw conditions have support bounded in a single gamma<delta. Equation (1) gives exact agreement between admission at gamma and admission at delta. Applying it to the finite coordinate meets likewise gives exact agreement for compatibility. The resulting union of the earlier tuple presentations is dense in the intended D_delta. Every maximal antichain of D_beta for beta<delta stays predense, since each test tuple is in a gamma>=beta where that previous inclusion was already complete. This proves the limit embedding in the intended algebra.

The chain starts with ccc, every established ccc successor has a forced ccc quotient by its complete predecessor, and each limit uses the completion of its actual direct union. Equivalently the chain is the finite-support iteration of these quotient names. The finite-support ccc theorem now gives ccc at all limit stages as well. This proves the asserted product theorem.

### Capture by one complete core

In a pure full-UM iteration over an earlier common stage A, any countable family of real names or Boolean values is captured by A followed by one countable selected subiteration. Choose countable antichains giving the target values. For the finitely many UM coordinates of each condition include countable deciding antichains for the tree-code bits and frozen levels. Repeat this closure for the lower-stage conditions in these antichains. The union of supports is countable and its dependencies use only earlier coordinates. Reinterpret all these names inside the selected iteration, using its proved complete embeddings and the indicated deciding antichains. The containing core is a countable full-UM iteration over the entire A and hence has a sweet presentation in that extension. The preceding theorem proves ccc finite powers for the whole remainder over this same generic, including after uncountably long preiterations.

This construction uses selected coordinates in their original order and adds any retained terminal covering step after all its selected predecessors. The explicit finite-tail reduction (1) is why it avoids the nonregular union of terminal envelopes. In the counterexample those envelopes keep one terminal coordinate while successively adding new predecessors *before* it. In the full limit the terminal tree can depend on the diagonal real assembled from those predecessors. No density assertion for that envelope union is used here.

## An obstruction for every sweet core in a changing-base diagram

First, any complete subalgebra F of a Cohen algebra with indexed calibre (omega_1,omega) has countable density. This is a ZFC assertion. Suppose its density is uncountable. Recursively construct increasing countable Cohen support sets J_alpha and b_alpha in F^+. For all finite Cohen conditions p supported in J_alpha, the pi_F(p) form a countable set, so choose a positive b_alpha with none of those projections below it. Enlarge J_(alpha+1) to include a countable support for b_alpha, which exists by ccc. Take unions at countable limit indices.

If a finite Cohen p lies below b_alpha, then its restriction to J_(alpha+1) lies below b_alpha by independence outside that support. Its support must meet J_(alpha+1) minus J_alpha by the choice of b_alpha. These slices are disjoint. A finite p lies below only finitely many b_alpha. Any positive common lower bound in the Boolean completion would have such a p below it. This contradicts the stated calibre and proves countable density.

Now take, over any ZFC ground,

\[
B=\operatorname{RO}\bigl(\operatorname{Add}(\omega,\omega_1)*\mathrm{UM}_{\rm full}*\mathbb C_x\bigr),
\quad E=\langle\operatorname{Add}(\omega,\omega_1),x\rangle^B.
\]

Write r_xi for the old Cohen coordinates, and T for the actual full UM generic tree. E is the Cohen algebra on those coordinates together with one additional coordinate x, because the last Cohen step was independent of the entire preceding model. Over the large pre-cover parameter algebra, E is just a fresh single-Cohen edge.

For every complete S<=B with indexed calibre (omega_1,omega) containing the Boolean values of the tree code T, put F=S intersect E. The coordinate map from the canonical independent amalgam S *_F E to B cannot be a complete embedding.

Indeed F is complete in S and E. Weak calibre passes to F by projecting the common positive lower bound to F. The preceding lemma makes F countably dense. The members of one countable dense subset have countable Cohen supports, so F lies inside a countably supported complete subalgebra E_J of E. Choose xi outside this support. The factor E/F contains the independent r_xi-Cohen coordinate: first split E into E_J times the complementary Cohen product and then divide the first factor by F. In the canonical amalgam, r_xi is therefore Cohen over the entire S-model.

The tree T codes a Borel meager set W(T), the union of the finite-bit translates of [T]. Every r_xi avoids W(T) in the canonical amalgam by Cohen genericity over S. In B, full UM is added after all r_xi. Its persistent cover places every r_xi in W(T), already by covering each singleton code. Both statements are about membership in the same interpreted Borel code. The contradiction rules out the complete embedding with the original coordinates.

Topological sweetness implies the indicated weak calibre. For an uncountable indexed family, take a condensation point in the family using the countable base, choose a sequence of distinct indexed terms converging to it, and apply topological sweetness to obtain a common strengthening of infinitely many terms. Dense refinements handle completions. Thus the obstruction applies to every possible sweet core S containing the code, including cores with arbitrarily many generators. It refutes the proposal to shrink the whole large edge E to E intersect S in an older-base comparison. The particular two-copy amalgam over E is itself ccc: over E its vertex remainders are fixed copies of the sigma-centered UM poset from the Add(omega,omega_1) extension. The failure occurs in the proposed independent core comparison.

## What is required of a long repair

The target is the withdrawn Judah-Shelah assertion Con(ZF) implies Con(ZF + DC_omega1 + every set of reals has the Baire property). The published paper explicitly mentions Amoeba for Category as an alternative covering iterand. Using UM alone was already part of the original proposals. [Judah and Shelah, published paper, p. 441](https://shelah.logic.at/files/94693/446.pdf), [withdrawal record](https://arxiv.org/abs/math/9211213).

One candidate bookkeeping takes a ground with CH and length omega_2. At every limit use the true finite-support direct limit of the preceding iteration quotients. At cofinally many stages append full UM of that predecessor extension. This gives persistent covers of full interpretations for every proper-stage model once all stages are constructed with ccc. Every final name for an omega_1-sequence is then captured at a proper stage, because omega_1 many countable deciding antichains use bounded support below omega_2. The ordinal labels need no enumeration. Under CH, successors with at most omega_1 generators and ccc have at most omega_1 many Boolean elements. The finite normal forms of an omega_1-size tree with such vertices meet the same bound. A relative single-Cohen endpoint and an embedding fixing its given parameter algebra are determined by countably many values in addition to that base. Thus proper-stage tasks over chosen initial-stage bases can be scheduled with omega_2 bookkeeping slots.

An action of any set-sized group Gamma lifts through a full UM successor by name transport. A stable letter for a prescribed endpoint isomorphism can be added by the canonical induced-copy tree for Gamma*<t>, with the old automorphisms acting on the root. Its ccc requires ccc of all its actual finite twisted subtrees. The finite-subtree criterion does not require Gamma countable. At a proper stage there can be omega_1 many tracked automorphisms. At true finite-support limits already compatible actions extend to the union and then its completion.

Two gaps remain in this architecture. The shared-selected-subiteration theorem compares distinct remainders when their selected UM generic is exactly the same at each retained coordinate. A generic for a tree of different sweet cores glued only along arbitrary Cohen factors has distinct selected trees correlated by the specified edge maps. It still requires a joint ccc theorem for those fixed remainders. Separately, a later A_gamma-relative homogeneity step uses the entire edge A_gamma*C. From the perspective of an older A_beta this can have uncountable density. An old automorphism may also move the parameter base and give additional twisted edges. The counterexample above rules out repairing this gap by replacing each large edge with its intersection with a sweet core retaining its terminal tree. Thus the countable subiterations, genuine regular limits, covers, and group construction do not yet produce the required full relative homogeneity for all captured parameters.
