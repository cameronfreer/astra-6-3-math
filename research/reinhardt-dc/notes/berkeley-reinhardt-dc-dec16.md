# Berkeley cardinals and dependent choice at a Reinhardt cardinal

Private research note, 16 December 2026. The target implication is under investigation. The conditional collapse argument below stands independently of the proposed iteration argument.

## Exact target and baseline

Write ZFR for ZF in the expanded language containing a function symbol \(j\), including Separation and Replacement for formulas using \(j\), with a nontrivial elementary \(j:V\to V\) for the pure membership language. Elementarity is a scheme. One may equivalently require cofinality and bounded elementarity with the appropriate schemes. There is no demand that \(j\) be elementary in its own expanded language. DC means ordinary dependent choice for set-sized serial relations. In a model with the expanded Separation scheme this covers restrictions to sets of relations defined using the embedding. It does not assert class dependent choice.

A sufficient witness for the target consistency statement is an inaccessible height \(\gamma\) and a nontrivial elementary \(j:V_\gamma\to V_\gamma\) in a universe in which \(V_\gamma\) satisfies DC. The class graph need only be present in the surrounding universe. Every bounded restriction and every separation set belongs to the rank, and strong inaccessibility bounds the ranks of images of all sets in \(V_\gamma\) under arbitrary functions into \(V_\gamma\). Here strong inaccessibility includes that no \(V_\rho\), for \(\rho<\gamma\), maps cofinally into \(\gamma\). These properties give the full expanded schemes. They also suffice for the stronger full second-order rank interpretation with all external subsets as classes. A bare elementary self-map on a rank with no closure check would be insufficient.

Bagaria, Koellner and Woodin, [*Large cardinals beyond choice*](https://doi.org/10.1017/bsl.2019.28), Lemma 3.6 and Theorem 3.7, prove that the least Berkeley cardinal \(\delta\) has such a Reinhardt rank \(\gamma<\delta\) with even an \(\omega\)-huge cardinal above the limit of the Reinhardt critical sequence. **Their conclusion does not include DC.** They take \(j:V_\beta\to V_\beta\) at a large height, where its fixed points are cofinal in \(\delta\). Then \(\lambda(j)=\sup_n j^n(\operatorname{crit}j)<\delta\). They select a suitable inaccessible above this limit that is fixed by \(j\). The same proof works with any preassigned lower bound on the critical point below \(\delta\). Thus the issue is imposing DC while retaining an amenable self-embedding.

Schlutzenberg's Question 20 in the [Cheese problem list](https://karagila.org/cheese/problems.pdf#page=2) asks whether DC raises the consistency strength of ZFR itself. That is a stronger comparison question than the one under consideration.

## A local collapse lemma

Let \(e:V_\beta\to V_\beta\) be elementary for sufficiently large \(\beta\), \(\kappa=\operatorname{crit}(e)\), and \(\lambda=\sup_n e^n(\kappa)<\beta\). Represent \(\mathbb P_\kappa=\mathrm{Col}(\omega,{<}V_\kappa)\) by the finite support product of the finite partial function collapses of \(V_\xi\) for \(0<\xi<\kappa\). Each condition is fixed by \(e\). Let \(\dot X,\dot R\) be names in \(V_\lambda\) and suppose \(p\) forces that \(\dot R\) is serial on nonempty \(\dot X\). Then \(p\) forces that there is a branch. Here it suffices to have forcing relations for the fixed bounded statements in a rank above all the objects involved.

Suppose some strengthening \(q\) forces otherwise. Choose \(n\) so large that both names have rank well below \(e^n(\kappa)\). Work in the extension by the product through \(e^n(\kappa)\) below \(q\), writing \(G\) for its restriction to \(\mathbb P_\kappa\). The small extension interprets \(X=\dot X^G\) and \(R=\dot R^G\). In the larger extension the set of all subnames occurring in these two names is wellorderable, since it lies in a collapsed ground rank. Consequently \(X\) is wellorderable, so a recursive choice of least successors yields an infinite \(R\)-branch there. The map
\[
  \sigma^G\longmapsto e^n(\sigma)^{G_{\rm big}}
\]
on these subnames is well defined and preserves membership in the interpreted relation. Indeed any true atomic fact about these names in the small extension is forced by some \(r\in G\), and elementarity sends it to the corresponding forcing statement for the large product with the same \(r\). This argument only uses a bounded restriction of \(e^n\), available as a set in the ground. Hence the large extension contains a branch in the interpreted \(e^n(\dot R)\). But \(e^n(q)=q\) forces that none exists. All uses of generics can be read as forcing statements. In particular, the argument does not presuppose DC for building a generic or choosing a sequence of names.

For any inaccessible \(\gamma\) with \(\kappa<\gamma<\lambda\), all of \(V_\gamma[G]\) therefore satisfies DC. Rank recursion bounds the ranks of the names for the rank segment. A forcing of rank bounded below \(\gamma\) preserves the required strong inaccessibility there. To see this, bound the names for the elements of a given rank by a ground rank, and collect possible ordinal values forced by conditions and these names. The resulting ground set of ordinals below \(\gamma\) is bounded by inaccessibility. This yields the same bound in the extension.

## Sufficient crossing configuration

If there is also an elementary \(k:V_\gamma\to V_\gamma\) with \(\kappa<\operatorname{crit}(k)<\lambda(k)<\gamma<\lambda(e)\), then the preceding lemma gives the full target. Indeed the entire small forcing belongs to \(V_{\operatorname{crit}(k)}\) and the lift is \(\sigma^G\mapsto k(\sigma)^G\). The bounded rank model satisfies the expanded schemes as before. This also applies whenever there is a global supercompact below the Berkeley cardinal, by Woodin's theorem that the corresponding collapse forces DC, or a small singular weakly Löwenheim–Skolem cardinal by Usuba's [Proposition 3.6](https://www.kurims.kyoto-u.ac.jp/~kyodo/kokyuroku/contents/pdf/2164-13.pdf#page=5), using the collapse \(\mathrm{Col}(\omega,V_\nu)\) in the latter case. For Woodin's result see also [Hayut and Karagila](https://arxiv.org/pdf/1805.02533#page=10).

The crossing is an extra hypothesis. The elementary self-map \(e(e\upharpoonright V_\gamma)\) for \(e\)-fixed \(\gamma>\lambda(e)\) has larger critical point but the same critical-sequence limit. That does not yield the displayed inequalities. Similarly the \(\omega\)-huge cardinal in Theorem 3.7 lies above the small embedding's critical-sequence limit. Its collapse fails the pointwise fixedness check needed to lift that embedding. Neither argument yet yields DC at a Reinhardt rank from a bare Berkeley cardinal.

## Sufficient rank hypothesis and a uniform elementary submodel argument

**Theorem.** In ZF, unboundedly many rank-Berkeley cardinals imply the consistency of ZFR + DC, indeed a full second-order rank model after set forcing. Here rank-Berkeley means that for all \(\alpha<\lambda<\beta\) there is a nontrivial elementary self-map of \(V_\beta\) with critical point in \((\alpha,\lambda)\). The proof uses no choice in the ground.

**Uniform bound.** For each \(\alpha\) there is an ordinal \(b(\alpha)>\alpha+\omega\) such that for every \(\beta>\alpha\) and \(x\in V_\beta\) some \(H\prec V_\beta\) contains \(V_\alpha\) pointwise and \(x\) as an element and has transitive collapse of rank below \(b(\alpha)\).

If no bound exists, choose the least rank-Berkeley \(\rho>\alpha+\omega\). Build a strictly increasing sequence \(\langle\beta_i:i<\rho\rangle\) by ordinal recursion. Given the earlier terms put
\[
 d_i=\sup\bigl(\{\alpha+\omega\}\cup\{\beta_h+\omega:h<i\}\bigr).
\]
Choose \(\beta_i\) least above \(\alpha\) carrying an \(x\in V_{\beta_i}\) for which the asserted hull does not exist with collapse rank below \(d_i\). Then \(\beta_i\ge d_i\), since the full \(V_{\beta_i}\) is an eligible hull of rank \(\beta_i\). This recursion selects only ordinals. It never chooses a sequence of the bad parameters.

Take \(\Theta\) sufficiently high to include the sequence, all candidate hulls and collapses and their satisfaction relations, with room to spare. Take it also beyond the least counterexample heights to rank-Berkeleyness for all smaller candidates failing the property, so that the least \(\rho\) is computed correctly there. Let \(e:V_\Theta\to V_\Theta\) have critical point \(c\in(\alpha+\omega,\rho)\). Then \(e(\rho)=\rho\). The recursion gives \(e(\beta_c)=\beta_{e(c)}\) and \(e(d_c)=d_{e(c)}\). Choose a single bad \(x\) at stage \(c\). Its image \(e(x)\) is bad at stage \(e(c)\), yet \(e[V_{\beta_c}]\prec V_{\beta_{e(c)}}\) contains \(V_\alpha\) pointwise and \(e(x)\), and its collapse has rank \(\beta_c<d_{e(c)}\). This is a contradiction.

Take \(b(\alpha)\) least as above. Close an increasing sequence of infinite cardinals \(\langle\nu_n:n<\omega\rangle\) under \(b\), with \(\nu_{n+1}>\sup_{\alpha\le\nu_n}b(\alpha)\). Then \(\nu=\sup_n\nu_n\) is a singular weakly Löwenheim–Skolem cardinal and has the above elementary submodels with collapse rank below \(\nu\) for every \(\alpha<\nu\). This is a direct instance of the elementary submodel method behind Usuba's theorem. A more general route through Vopěnka's principle and LS cardinals is in [de Groot and Wołoszyn, Theorem 4.3 and Corollary 4.4](https://arxiv.org/pdf/2609.06856#page=8).

**The collapse.** For completeness, fix \(\beta>\nu+\omega\) and a finite list of parameters in \(V_\beta\). Let \(\mathcal F\) consist of all elementary submodels of \(V_\beta\) containing these parameters and having transitive collapse of rank below \(\nu\). The family is directed by inclusion. Indeed, take \(X_0,X_1\in\mathcal F\), choose surjections from a single \(V_\alpha\), \(\alpha<\nu\), onto them using their collapses, and take a small elementary submodel of a larger rank containing these functions, \(V_\alpha\) pointwise, \(V_\beta\) and the fixed parameters. Intersecting with \(V_\beta\) gives the desired upper bound. Its transitive collapse has rank below \(\nu\) since it is a transitive part of the larger hull's collapse.

Take a small elementary submodel \(Y\) of a sufficiently high rank containing \(\mathcal F\), \(V_\beta\), \(\langle\nu_n:n<\omega\rangle\) and the parameters. Then \(D=\bigcup(\mathcal F\cap Y)\prec V_\beta\) by directedness and elementarity. For each \(n\) there is an \(X\in\mathcal F\cap Y\) containing \(V_{\nu_n}\) pointwise. This follows by reflecting the existence of such an \(X\) into \(Y\), since \(\nu_n\in Y\). Thus \(V_\nu\subseteq D\). There is a surjection from \(V_\nu\) onto \(D\). Use a code for \(X\in\mathcal F\cap Y\) in the transitive collapse of \(Y\), and a code for a member of \(X\) in the transitive collapse of \(X\). The inverses of the unique collapse maps decode each such pair. No simultaneous choice of enumerations of the \(X\)'s is needed.

Let \(P=\mathrm{Col}(\omega,V_\nu)\), using finite partial functions, so \(P\subseteq V_\nu\). For a condition forcing a serial relation on a nonempty set, include the condition, names, the set \(A\) of possible member names of the domain, and the table of atomic forcing facts about the relation and domain membership on \(A\) among the fixed parameters. These are all sets. In a generic extension containing the condition, the members of the domain named by \(D\cap A\) form a nonempty serial subrelation. Indeed, a witnessing condition in the generic for membership of the first point, or for a successor for an already named point, lies in \(D\). Keeping that condition and any current name fixed, elementarity gives a witnessing name in \(D\cap A\) for the same forcing fact. This uses the truth lemma for the full domain. The subrelation is countable by the collapse, so recursively taking least indices gives a branch. This proves DC in the extension.

**Lifting.** Let \(\eta\) be least rank-Berkeley above \(\nu+\omega\), and let \(\gamma\) be least strongly inaccessible above \(\eta\). The latter exists by taking a higher rank-Berkeley critical point. At a sufficiently high \(V_\Theta\) computing these choices correctly, choose \(k:V_\Theta\to V_\Theta\) with \(\nu+\omega<\operatorname{crit}(k)<\eta\). It fixes \(\eta\) and \(\gamma\). Therefore \(k\upharpoonright V_\gamma\) lifts through \(P\). The DC of the ambient extension implies DC in its inaccessible rank by rank bounds on a branch, and the expanded schemes follow as above.

## Reduction for a single Berkeley cardinal

Let \(\delta\) be least Berkeley. Rank-Berkeley cardinals are unbounded below \(\delta\). For clarity, take \(\beta\) large enough for the fixed-point conclusion of Bagaria–Koellner–Woodin and to capture every failure of rank-Berkeleyness below \(\delta\) by a bounded counterexample height. For any prescribed \(\alpha<\delta\), choose \(e:V_\beta\to V_\beta\) with \(\alpha<\operatorname{crit}(e)<\delta\) and put \(\lambda=\lambda(e)<\delta\). Suppose \(\lambda\) fails rank-Berkeleyness. Let \(a\) be the least bound witnessing failure and \(\xi\) the least counterexample height for \(a\), computed correctly at \(\beta\). Both are definable there from \(\lambda\), hence fixed by \(e\). Since \(a<\lambda\) is fixed it is below the critical point of \(e\). Now \(e\upharpoonright V_\xi\) contradicts the witness. Thus \(\lambda\) is rank-Berkeley.

Consequently the target follows if \(V_\delta\models\mathrm{ZF}\). Indeed the unbounded rank-Berkeley witnesses restrict correctly to this universe, so the preceding theorem applies there. In particular the target follows if \(\delta\) is regular in HOD, even if singular in \(V\). To check Replacement, for any formula and \(\xi<\delta\) collect the ranks of all unique outputs in \(V_\delta\) as the finite tuple of inputs ranges over \(V_\xi\). The resulting set of ordinals is OD from \(\delta,\xi\) and hence belongs to HOD. Its order type is less than \(\delta\) since some strongly inaccessible cardinal lies strictly between \(\xi+\omega\) and \(\delta\), and a map from \(V_\xi\) onto a longer ordinal would contradict its inaccessibility. By HOD regularity this ordinal set is bounded in \(\delta\), proving the needed rank bound. The other ZF axioms hold by rank closure.

The unresolved issue is that the least Berkeley cardinal need not be the first nontrivial fixed point of the embeddings under consideration. The usual HOD regularity argument applies to those first fixed points, and does not directly apply to \(\delta\). If the reduction fails, there is a cofinal sequence in \(\delta\) of length less than \(\delta\) definable over \(V_\delta\) from ordinal parameters by the preceding uniform rank argument. This is stronger than external singularity.

## Why recording the least hull ranks sharpens the reduction

For \(\alpha<\delta\), \(x\in V_\beta\) and \(\alpha<\beta<\delta\), let \(h_\alpha(\beta,x)\) be the least rank of the transitive collapse of \(H\prec V_\beta\) containing \(x\) and every member of \(V_\alpha\). Let \(S_\alpha\) be the set of the resulting ordinals. Each \(S_\alpha\) is a subset of \(\delta\), possibly unbounded.

**Pointwise invariance.** For any elementary \(e:V_\Theta\to V_\Theta\) with \(\Theta>\delta+\omega\), \(\operatorname{crit}(e)>\alpha\), and \(e(\delta)=\delta\), every member of \(S_\alpha\) is fixed. Indeed, if \(H\) witnesses the minimum, its direct image \(e[H]\) is elementary in \(V_{e(\beta)}\) and has the same transitive collapse. Thus
\[
 e(h_\alpha(\beta,x))=h_\alpha(e(\beta),e(x))\le h_\alpha(\beta,x).
\]
Elementary maps are nondecreasing on ordinals. This argument for direct images also applies to the least Scott rank of an elementary submodel, or the least rank of a \(V_\xi\) that surjects onto a nonempty serial subrelation of a prescribed serial relation.

In particular \(S_\alpha\) omits the entire interval from the critical point to the critical-sequence limit of every such map. Since \(S_\alpha\) is preserved as a set and fixed pointwise, its order type is at most the critical point. This last bound follows by applying \(e\) to the increasing enumeration at the critical point if the order type were larger. Even when no bound for the supremum has been proved, there is thus a bound for the order type. In the absence of the desired rank model the possible obstruction consists of short cofinal lists of ranks separated by large gaps. Taking the minimum rank in place of the ambient height is helpful only if one can bound these lists or show that they cannot jump across all of the indicated intervals.

**Exact closure criterion.** If some singular cardinal \(\nu<\delta\) of cofinality \(\omega\) satisfies \(S_\alpha\subseteq\nu\) for every \(\alpha<\nu\), then the elementary submodel proof works directly for names and tables of rank below \(\delta\) and gives the target. There is no need for Replacement at height \(\delta\). All elementary hulls, their directed families and the auxiliary ranks in that proof are bounded by a fixed finite number of rank steps or by an added \(\omega\) above the individual input rank. Select an inaccessible Reinhardt rank strictly above \(\nu+\omega\) and below \(\delta\), with critical point greater than \(\nu+\omega\), and apply the proof to its names. The countable branch in the ambient extension belongs to the rank by inaccessibility.

**A related obstruction to an absolute collection bound.** Suppose \(\langle\xi_i:i<\theta\rangle\) is cofinal in the least Berkeley cardinal \(\delta\), with \(\theta<\delta\). For each \(i\) let \(A_i\) consist of all minimum-rank transitive witnesses to failure of proto-Berkeleyness of \(\xi_i\), namely structures containing \(\xi_i\) with no nontrivial elementary self-map with critical point below \(\xi_i\). Use here the equivalence of least proto-Berkeley and least Berkeley from Bagaria–Koellner–Woodin. There is no \(\alpha<\delta\) and no function with domain \(V_\alpha\) hitting every \(A_i\). Otherwise choose by Berkeley an elementary map on a sufficiently high rank fixing the function and with critical point strictly between \(\alpha\) and \(\delta\). This is possible by coding the parameter into a transitive structure as in Bagaria–Koellner–Woodin. The map fixes every value of the function. For \(\xi_i\) above its critical point the restriction to a fixed witness in \(A_i\) is impossible. This concerns a family whose total rank is at least \(\delta\). It is not a counterexample to the local closure criterion.

## Iterates and hypotheses on inner models

Schlutzenberg [*Reinhardt cardinals and iterates of V*, Theorem 3.14](https://arxiv.org/pdf/2002.01215#page=10) puts each individual set into a set-generic extension of a transfinite iterate \(N_\tau\). The proof for \(i_{0\tau}[V_\xi]\) uses a language indexed by a rank up to \(\sup i_{0\tau}[\xi]\), already at least \(i_{0\tau}(\kappa)\) when \(\xi>\kappa\). The theorem gives no bound putting this forcing below the image critical point. Even if a branch is constructed in an outer extension, absence of a branch through an arbitrary set-sized tree is not upward absolute in ZF. A genuine smallness or internal wellorderability argument is required. Moving to an inner model satisfying small violations of choice cannot bypass the issue either, by [Goldberg's incompatibility argument](https://mathoverflow.net/questions/435971/compatibility-of-mathsfsvc-and-reinhardtness).

## Smallness relative to an embedding

For this discussion work well below an ambient rank on which the necessary embeddings and their restrictions are sets. Write \(X\in\mathcal S_j\) if \(j(X)=j[X]\). This property is invariant under bijection, and hereditary under surjections from members. It is closed under pairing, powerset and sums indexed by its own members. For powerset, every subset of \(j(X)\) pulls back along \(j\upharpoonright X\) to a subset of \(X\). For the sums, if \(I\in\mathcal S_j\) and all \(X_i\in\mathcal S_j\) then every member of the image sum has first coordinate \(j(i)\) and second coordinate of the form \(j(x)\) with \(x\in X_i\). No simultaneous choices occur. In particular every countable union of finite sets belongs to \(\mathcal S_j\), even when there is no sequence choosing representatives. A set \(X\in\mathcal S_j\) need not be fixed. The collapse \(\mathrm{Col}(\omega,X)\) can nevertheless be used for a lift. Restriction of \(j\) induces an order isomorphism to \(\mathrm{Col}(\omega,j(X))\). A generic and its image thus give exactly the same extension. In a rank argument all these maps are available as bounded ground sets.

Write \(j_0=j\), \(j_{n+1}=j_n(j_n)\), with applications taken using a sufficiently high fixed rank restriction. Then \(\mathcal S_{j_n}\subseteq\mathcal S_{j_{n+1}}\). Indeed, \(j_n(X)\) is small for \(j_{n+1}\) by elementarity when \(X\) is small for \(j_n\), and \(X\cong j_n(X)\) in the ambient universe.

**Finite transfer.** Let \(I\in\mathcal S_j\) and \(\mathcal A=\langle A_i:i\in I\rangle\) be a family of nonempty sets. If it has a hitting set \(H\in\mathcal S_{j_n}\) for some finite \(n\), then it has one in \(\mathcal S_j\). It suffices to prove the one-step case. The set \(j[H]\) is small for \(j_1\) by bijection, and hits the image family because \(j(I)=j[I]\). Pull the existence statement back by elementarity of \(j\) on a rank containing the restricted embedding as parameter. The argument also transfers nonempty pruned subrelations and simultaneous witnesses for arbitrary \(I\)-indexed demands on a set of nodes, since their direct images satisfy the corresponding requirements on the image family.

A related normal fine ultrafilter construction applies when \(X\in\mathcal S_{j_1}\). The seed \(j[X]\) belongs to \(j(\mathcal P(X)\cap\mathcal S_j)\). Thus
\[
  \{A\subseteq\mathcal P(X):j[X]\in j(A)\}
\]
is a countably complete normal fine ultrafilter concentrated on the \(j\)-small subsets of \(X\). Normality follows because if \(j(f)(j[X])\in j[X]\), the value is \(j(x)\) for some \(x\in X\). Again the displayed expression presupposes bounded restrictions in a sufficiently large rank.

**Remaining issue at a countable limit.** If \(X_n\in\mathcal S_{j_n}\), each finite prefix of the family has a \(j\)-small hitting set. It need not be legitimate in ZF to choose these sets simultaneously. If they could be chosen, their union would be \(j\)-small without any need to choose enumerations of them. Choosing only isomorphism types of finite partial subrelations is insufficient. For instance a sequence of pairs with no choice function has compatible finite partial-choice trees abstractly isomorphic to the usual binary trees. A path through their abstract diagrams does not supply the maps back to the given pairs. The pairs themselves are \(j\)-small, so this example only diagnoses a failure of the abstract coding argument.

**Lower bound for a symmetric product approach.** If a new choice function on a ground \(j\)-small index set is read using just a ground \(j\)-small partial order of conditions, its possible values already form a \(j\)-small ground hitting set. For each index and each condition deciding a ground value use that unique value. This is a partial surjection from the product of two \(j\)-small sets onto all possible values. Thus a symmetric product with all such functions read on small ground supports needs a genuine collection principle in the ground.

## Trace sizes, successor ranks and finite unions

One can measure the size of the trace \(H\cap X\) of an elementary submodel rather than the rank of its entire collapse. Say \(X\) admits small traces relative to \(\alpha<\kappa\) if for every sufficiently high ambient rank and every requested finite parameter list, a hull containing the parameters and \(V_\alpha\) pointwise exists with \(H\cap X\) injectable into some \(V_\xi\), \(\xi<\kappa\). Use a limit cardinal \(\kappa\) and put \(X\) itself among the parameters. One may equivalently work at individual designated ranks with arbitrarily high auxiliary ranks for the intersections.

Distinct subsets \(A,B\) of \(X\) in \(H\) are distinguished by a point of \(H\cap X\), by elementarity. Thus \(H\cap\mathcal P(X)\) injects into \(\mathcal P(H\cap X)\) and the property passes through powerset. For \(X,Y\) take \(H_X\prec V_\beta\) with small \(X\)-trace and \(H_Y\) elementary in a higher rank containing \(H_X\) as an element, with small \(Y\)-trace. Include every requested parameter in both. Then \(H_X\cap H_Y\prec V_\beta\). Indeed a witness from \(H_X\) to a fixed formula with parameters in the intersection can be chosen in \(H_Y\cap H_X\) by elementarity of \(H_Y\) applied to satisfaction in \(H_X\). Thus the small-trace property is closed under finite unions. The same argument works for \(j\)-small traces.

This isolates limit ranks. A descending sequence of elementary submodels is not automatically elementary on intersection. For an ordinal-indexed sequence of cutoffs whose traces eventually stabilize pointwise, elementarity would follow by retaining witnesses of least possible rank for each fixed tuple of parameters. There is no choice-free construction of that sequence here.

## The request graph and its deletion ranks

Let \(\mathcal D\) be hereditary under subsets and surjections, contain all finite sets, and be closed under sums indexed by its own members. Let \(\mu\) be the first ordinal outside \(\mathcal D\). Assume one-step collection for \(\mathcal D\). This means that every family of nonempty sets indexed by a member of \(\mathcal D\) admits a hitting set in \(\mathcal D\). For every node \(b\) of a graph let \(I_b\in\mathcal D\) be its set of requests, with nonempty sets \(R(b,i)\) of allowed successors. A solution is a set that meets every request at every node it contains.

Call a node good if it belongs to some \(\mathcal D\)-small solution. Every bad node has at least one request having no good successor. Otherwise use collection on its requests to obtain a small family of solutions, each tagged with an appropriate successor, and adjoin the given node to their union. Restrict attention to bad nodes and to requests having no good successor. There is no nonempty small solution to this restricted system. Otherwise the discarded requests at all its nodes together form a small index set, and one-step collection of solutions witnessing their good successors repairs the putative solution.

On a small set \(C\) of bad nodes define \(C_0=C\), delete nodes with an unmet restricted request at each successor stage, and intersect at limits. The process reaches the empty set before \(\mu\). Otherwise the deletion stages would give a surjection from \(C\) onto \(\mu\). Nevertheless for every bad node \(b\) and every \(\xi<\mu\) there is a small \(C\) such that \(b\in C_\xi\). The proof is by induction. At the successor stage apply one-step collection to the requests at \(b\), with allowed answers consisting of a successor together with a small witness to its previous-stage survival. Take the union of the collected sets and adjoin \(b\). At a limit use collection on the earlier stages and take the union. The approximations are monotone under enlargement of \(C\).

Thus an obstruction under one-step collection has deletion ranks cofinal in exactly \(\mu\). Merely collecting the witnesses for all stages below \(\mu\) using a larger ideal does not guarantee an indefinitely surviving subset. The tree of strictly descending ordinals from \(\mu\) illustrates the issue. Its root survives all stages below \(\mu\) and at stage \(\mu\), yet no successor survives that last stage. This graph can occur as an induced subgraph of a serial one by adding exits at the leaves and omitting them from the selected set.

## Obstacles to the iteration argument

Use the standard linear iterates \((N_\xi,j_\xi)\) and \(i_{\xi,\zeta}\) of an amenable Reinhardt embedding \(k\), as in [Schlutzenberg, §§3.1–3.3](https://arxiv.org/pdf/2002.01215). Put \(\kappa_\xi=\operatorname{crit}(j_\xi)\), \(\lambda=\sup_{n<\omega}\kappa_n\). In particular \(N_{\xi+1}=N_\xi\), \(i_{\xi,\xi+1}=j_\xi\), and \(i_{\xi,\zeta}(\kappa_{\xi+n})=\kappa_{\zeta+n}\) for finite \(n\). These facts apply inside a sufficiently large inaccessible set-sized rank with the embedding as an additional class.

**Small cover descent.** Let \(Y\subseteq X\) in the original universe. Suppose \(A\in N_\tau\) contains \(i_{0,\tau}[Y]\) as a subset, where the inclusion is tested externally. Assume \(N_\tau\) has an injection of \(A\) into \(V_\rho^{N_\tau}\) for some \(\rho<\kappa_{\tau+n}\) and finite \(n\). Then \(Y\) already injects into \(V_\sigma\) for some \(\sigma<\lambda\) in the initial model.

Induct on \(\tau\), allowing every finite \(n\) in the induction hypothesis. At a limit write \(A=i_{\xi,\tau}(A')\) for some \(\xi<\tau\). Elementarity gives the same smallness statement for \(A'\) below \(\kappa_{\xi+n}\). Commutation and membership reflection give \(i_{0,\xi}[Y]\subseteq A'\). At a successor \(\tau=\xi+1\), use
\[
 A'=\{x\in i_{0,\xi}(X):j_\xi(x)\in A\}.
\]
This belongs to \(N_\xi\) by amenability. It contains \(i_{0,\xi}[Y]\) and injects into \(A\) by \(j_\xi\). The same size bound now reads \(\rho<\kappa_{\xi+(n+1)}\) in \(N_\xi=N_{\xi+1}\). At stage zero restrict the injection to \(Y\). A surjection onto \(A\) from a bounded rank is equally sufficient by taking fibers, which only raises the coding rank by one.

For example no such cover can contain \(i_{0,\tau}[\lambda]\). Moreover, if \(Y\) was any pruned subrelation in the initial model and the index sets of all requests are \(k\)-small, the finite transfer argument gives a \(k\)-small solution already in the initial model. Thus replacing the entire direct image by a cover of a direct-image solution of this kind does not evade the original issue. This argument does not decide the existence of an internally small tree with a branch using nonimage nodes or a branch in an external forcing extension.

**Why the full low-rank model cannot be adjoined cheaply.** Suppose \(\tau=\kappa_\tau\) is a limit stage and \(\gamma>\lambda\) is an inaccessible fixed point of \(k\) below \(\tau\). The set \(X=(V_\gamma,k\upharpoonright V_\gamma)\), together with \(\tau\), computes the linear iteration of this set structure through \(\tau\). This restriction agrees with the full iteration at the indicated moving heights. At a successor the application operation agrees on bounded restrictions, and at a limit each member of the image rank has a representation at some earlier rank by elementarity. Equivalently one may use direct limits of the restrictions to ranks strictly below the moving height to avoid treating a class map as a member of its own domain. The computation uses set recursion on well-founded limits, absolute to any transitive model containing \(X\) and the ordinals in question.

In any such model, for each finite \(n>0\) every ordinal below \(\kappa_{\tau+n}=i_{0,\tau}(\kappa_n)\) is represented by some pair \((\xi,\alpha)\) with \(\xi<\tau\) and \(\alpha<\kappa_{\xi+n}<\tau\). Thus \(X\) supplies a surjection from a subset of \(\tau\times\tau\) onto \(\kappa_{\tau+n}\). But \(N_\tau\) regards every \(\kappa_{\tau+n}\) as strongly inaccessible. A forcing over \(N_\tau\) of rank below \(\sup_{n<\omega}\kappa_{\tau+n}\) preserves at least one of these cardinals by the usual rank bound on possible values of ordinal names. Such a forcing cannot put \(X\) in the extension. This rules out even the proposal to collapse \(V_{\tau+\omega}^{N_\tau}\) in place of the bounded Lévy collapse. It does not conflict with Schlutzenberg's unrestricted set-genericity theorem.

There is also an earlier obstruction to bounded forcing. For rank \(P<\tau\), choose a limit \(\sigma<\tau\) of countable cofinality with \(\operatorname{rank}(P)+\omega<\kappa_\sigma\) and \(\sigma<\kappa_\sigma\), when such a stage exists. For example, take an appropriate stage of the form \(\xi+\omega\) after a strict jump of the critical sequence. The models \(N_\sigma,N_\tau\) agree up to \(\kappa_\sigma\), including on all subsets of \(P\), so an \(N_\tau\)-generic for \(P\) is also \(N_\sigma\)-generic. The set \(X\) computes the cofinal critical sequence below \(\kappa_\sigma\), contradicting preservation of its regularity over \(N_\sigma\). The preceding direct-limit argument needs no choice of this additional stage.

**Two commuting embeddings.** Suppose \(f\) fixes \(k\), has critical point \(\tau\), and the earlier iteration maps preserve \(\tau\). For \(y=i_{\xi,\tau}(x)\) with \(\xi<\tau\) and \(x\in V_\tau\), elementarity and commutation give
\[
 f(y)=i_{\xi,f(\tau)}(x)=i_{\tau,f(\tau)}(y).
\]
Every \(y\) of \(N_\tau\)-rank below \(i_{0,\tau}(\tau)\) has such a representation. This explains why the higher map does not independently supply a crossing on the rank of interest.

## Lifting on a nonimage cone

There is a genuine way around the obstruction to regular embeddings for an individual graph. Work first with a family of nonempty sets \(A_i\) indexed by a set \(I\) satisfying \(j(I)=j[I]\). Force over the ground by the full product
\[
  P=\prod_{i\in I}(\mathcal P(A_i)\setminus\{\varnothing\},\subseteq).
\]
Individual singleton decisions are dense, giving choice. Define \(q\in j(P)\) by \(q_{j(i)}=j[A_i]\). The direct image maps \(\pi(p)_{j(i)}=j[p_i]\) give an isomorphism \(P\to j(P)\!\downarrow q\), with inverse by pullback. They satisfy \(\pi(p)\le j(p)\), even though typically \(q\) is not itself an image condition. Thus \(G\) gives a generic \(H\) on \(j(P)\) with \(j[G]\subseteq H\) and \(M[G]=M[H]\). The standard evaluation \(j^*(\dot x_G)=j(\dot x)_H\) lifts \(j\). The isomorphism is a set in the ground as long as all the given objects are bounded below a sufficiently high rank on which \(j\) is amenable. Expanded Separation and Replacement follow in a sufficiently inaccessible rank, or via the forcing theorem with the ground predicate.

For a nonempty serial tree \(T\) of finite plays, take \(P\) to be the nonempty pruned subtrees under inclusion. Here \(q=j[T]\) is pruned, and the same proof works with \(\pi(U)=j[U]\). Restriction to a cone in a given condition through a node of length \(n\) is dense for each \(n\), so the forcing adds a branch. A similar statement holds for request trees where every reached node \(b\) must answer every request \(i\in I_b\), as long as \(j(I_b)=j[I_b]\) at each node. Direct image preserves this condition and restores it under pullback. Each request can be decided individually by retaining one answer and its continuation and discarding the others. This last statement is about plays in the tree with previous history retained, avoiding any requirement of positionality.

In particular any one ground instance of DC is forceable while preserving the embedding, independently of small hitting sets. The simultaneous issue concerns classes of ground instances and the new serial graphs in the extension.

## Coherent diagrams and a uniform bound

Let a diagram consist of a rooted tree \(H\) of finite histories, posets \(P_h\) for its nodes, commuting restriction maps \(u_{kh}:P_k\to P_h\) for extensions, and downward closed subsets \(A_h\subseteq P_h\). Assume the root is nonempty, restrictions send admissible conditions to admissible ones, and for every \(p\in A_h\) there is an immediate successor \(k\) and a \(q\in A_k\) with \(u_{kh}(q)\le p\). The initial row may be restricted below a prescribed condition. This abstraction allows a history of supported names, with \(P_h\) the local forcing on the current accumulated support and \(A_h\) the conditions forcing the edges in the history.

For a high elementary \(e:V_\Theta\to V_\Theta\), suppose the diagram has simultaneous cone isomorphisms
\[
   \pi_h:P_h\longrightarrow e(P_h)\downarrow m_h
\]
such that \(\pi_h(p)\le e(p)\) and \(e(u_{kh})\pi_k=\pi_h u_{kh}\). We require this for every sufficiently high such \(e\) with critical point greater than \(\omega\). This is a first-order condition on the diagram. No requirement is imposed that \(e\) fix its parameters.

A subdiagram is obtained by replacing the \(A_h\) by smaller downward closed \(B_h\) with the same root nonemptiness, restriction and extension requirements. Empty rows are allowed. Measure its size by the least rank of a set bijective with \(\{(h,p):p\in B_h\}\). The least such size among subdiagrams is \(t(D)\). It exists because the whole diagram is eligible.

**Proposition.** If there is a Berkeley cardinal then the \(t(D)\) are bounded by an ordinal independent of the diagram.

**Proof.** Given a witness \(B\), form the image rows \(B'_{e(h)}=\pi_h[B_h]\) and make all remaining rows empty. These are indeed subrows of \(e(A)_{e(h)}\) by downward closure and \(\pi_h(p)\le e(p)\). Every condition stronger than \(\pi_h(p)\) lies in the cone and pulls back, so the image rows are downward closed, including with respect to nonimage original conditions. Restriction and extension follow from commutation. Histories have finite length and hence all predecessors of an image history are images. Thus \(t(e(D))\le t(D)\).

If the sizes were unbounded, fix a Berkeley cardinal \(\delta\) and recursively for \(i<\delta\) put \(d_i=\sup(\{\omega\}\cup\{\beta_\ell+\omega:\ell<i\})\). Let \(\beta_i\) be the least rank bound above \(d_i\) containing a diagram with \(t(D)\ge d_i\) and a threshold witnessing its cone hypothesis. Require \(\beta_i\) also to bound the rank of the whole diagram's set of admissible pairs. The ordinal recursion uses no choices of diagrams. Take a sufficiently high elementary \(e\) fixing the sequence and \(\delta\), with critical point \(c<\delta\). Choose one witness \(D\) at \(c\). The threshold is below the height of \(e\). All assertions about \(t(D)\) and the image minimum are absolute there because the subdiagrams, rank-bounded codes and bijections have bounded rank. Then
\[
 d_{e(c)}=e(d_c)\le t(e(D))\le t(D)<\beta_c<d_{e(c)},
\]
a contradiction. No correctness claim concerning the universal embedding hypothesis inside this high rank is needed. \(\square\)

The bound is an ordinary ordinal, possibly above the least Berkeley cardinal. A sufficiently high finite reflection rank \(\xi\) can be taken above it. Every resulting subdiagram has an isomorphic presentation in \(V_\xi\) as a set of labelled pairs with order, extension, projection and stem relations. Included are the identifiers of reachable histories, obtained as a quotient of the bounded set of pairs. The map from those labels back to actual high names or to original slots need not belong to \(V_\xi\). There is no simultaneous choice of maps for different diagrams. This result concerns the size of the intrinsic presentation only. It does not itself show that an arbitrary high interpretation of a fresh copy gives the actual projected generics required for a symmetric model.

## A small collection of forcing presentations closed under amalgamation and serial diagrams

The Boolean version below includes the naturality required for attaching projections. It replaces the use of arbitrary downward rows in the preceding bound. The collection is a set in the ambient universe. There is no elementary embedding of the whole universe in the construction.

### Objects and arrows

An object consists of a nontrivial complete Boolean algebra \(B\), a set \(C\), and \(F:B\to\mathcal P(C)\) with \(F(x)=\varnothing\) exactly when \(x=0\). In addition the following requirement must hold for every sufficiently high elementary self-map \(e:V_\Theta\to V_\Theta\) with critical point above \(\omega\). There is \(m_B\in e(B)^+\) such that
\[
 e(F)(y)\subseteq e[C]\ \Longleftrightarrow\ y\le m_B.
\]
The map \(\pi_B(x)=e(x)\wedge m_B\) is an isomorphism of \(B\) onto \(e(B)\upharpoonright m_B\), and
\[
 e(F)(\pi_B(x))=e[F(x)].
\]
The element \(m_B\) and this map are unique. The function \(F\) need not be injective, monotone or join preserving. The two-element algebra with a singleton carrier is an object.

An arrow \(f:B\to A\) preserves arbitrary joins, sends positives to positives and has the exact lifting property
\[
 a\le f(b)\quad\Longrightarrow\quad
 (\exists b'\le b)\ f(b')=a.
\]
Require \(e(f)\pi_B=\pi_A f\) for every sufficiently high \(e\) as before. The value \(f(1)\) need not be \(1\). These arrows are closed under composition. The right adjoint \(f^*(a)=\bigvee\{b:f(b)\le a\}\) preserves all meets. It preserves complements, since a positive element disjoint from both \(f^*(a)\) and \(f^*(\neg a)\) would have nonzero image meeting one of \(a,\neg a\), contradicting exact lifting. Thus \(f^*\) is a complete Boolean homomorphism and
\[
 f(b\wedge f^*(a))=f(b)\wedge a.
\]
For the reverse inequality in this identity, lift \(f(b)\wedge a\) exactly below \(b\). The homomorphism \(f^*\) need not be injective. Its kernel is the ideal below \(\neg f(1)\).

If \(0<b\in B\), the restricted algebra \(B\upharpoonright b\) is an object with carrier \(\bigcup_{x\le b}F(x)\) and restricted \(F\). In the image the new master is \(\pi_B(b)\). Indeed every element satisfying the restricted carrier condition is below \(m_B\) and \(e(b)\), and all elements below \(\pi_B(b)\) are images under \(\pi_B\) of elements below \(b\). This proves both implications even for nonmonotone \(F\). The inclusion into \(B\) and the evident restrictions of arrows are arrows, provided the images are contained in the specified target bounds. Transporting all data by bijections preserves the properties, with transported cone maps. For a carrier bijection \(v\), this uses \(e(v)(e(x))=e(v(x))\) on individual labels, not that \(e\) fixes them.

### Passing from a basis to its regular open algebra

Take a separative poset \(P\) with a largest condition and nonempty footprints \(F(p)\subseteq C\). Suppose the footprint test singles out a cone below \(m\in e(P)\), with an isomorphism \(\pi:P\to e(P)\downarrow m\) taking \(p\) to the greatest common strengthening of \(e(p)\) and \(m\), and \(e(F)(\pi(p))=e[F(p)]\). This is required at all sufficiently high ranks as above. Identify basis conditions with their canonical images in \(\operatorname{RO}(P)\). Put
\[
 \widehat F(a)=\bigcup_{p\in P,\ p\le a}F(p).
\]
The footprint test on the completion singles out exactly the Boolean cone below \(m\), since a positive part outside \(m\) contains a basis element. For any \(a\) and \(p\in P\),
\[
 \pi(p)\le e(a)\quad\Longleftrightarrow\quad p\le a.
\]
In the nontrivial direction, if \(p\nleq a\) choose a basis \(r\le p\) disjoint from \(a\). Then \(\pi(r)\) is below \(\pi(p)\) and disjoint from \(e(a)\). Consequently the completion of the cone isomorphism is exactly \(a\mapsto e(a)\wedge m\). The direct image rule for \(\widehat F\) follows by taking the union over the corresponding basis elements. In particular this is an object. This proof uses only the ordinary regular open construction on a set, available in ZF.

Suppose \(u:P\to B^+\) is monotone, and for \(0<x\le u(p)\) there is \(q\le p\) with \(u(q)=x\). Define
\[
 \widehat u(a)=\bigvee\{u(p):p\in P,\ p\le a\}.
\]
It preserves all joins. Otherwise for \(a=\bigvee_i a_i\) take \(p\le a\) with \(u(p)\) meeting the putative missed piece outside \(\bigvee_i\widehat u(a_i)\). Refine \(p\) to project exactly onto that intersection. A further basis refinement lies below one \(a_i\), which is impossible. Exact lifting follows by taking the join of all basis elements below \(a\) with image below a prescribed \(x\le\widehat u(a)\). Every positive part of \(x\) is met by such an image, by exact lifting on the basis. Commutation on the basis implies commutation on the completion because the basis below \(e(a)\wedge m\) is precisely the image under \(\pi\) of the basis below \(a\), and \(\pi_B\) is a complete isomorphism onto a cone. This also applies to principal cones in the basis.

### Amalgamation

Let \(f:B\to A\) and \(g:D\to A\) be arrows. Given \(b\in B^+\), \(d\in D^+\) with \(f(b)\wedge g(d)>0\), strengthen them to \(b_0,d_0\) with equal positive images, using exact lifting twice. Use the basis
\[
 P=\{(x,y):0<x\le b_0,\ 0<y\le d_0,\ f(x)=g(y)\}
\]
under coordinatewise strengthening. Both projections lift exactly, since a stronger condition on one side can be matched on the other. This gives separativity by choosing a separating strengthening on a coordinate witnessing failure of the order. The footprint is the tagged disjoint union of \(F_B(x)\) and \(F_D(y)\). The master is \((\pi_B(b_0),\pi_D(d_0))\). A pair supported on direct-image carriers pulls back coordinatewise to a pair of equal images by commutation and injectivity of \(\pi_A\). The coordinatewise map is the greatest common strengthening with the master. Passing to the regular open algebra gives commuting projection arrows by the preceding argument, and their composites into \(A\) agree by equality on the basis. No simultaneous selection of amalgams is needed.

### Serial diagrams

Let \(H\) be a rooted tree of finite histories, with object \(B_h\) at history \(h\), and commuting arrows \(f_{kh}:B_k\to B_h\) for \(k\) extending \(h\). The identity arrow applies when \(k=h\). Assume every row of successors covers its parent in the Boolean sense
\[
 1_h=\bigvee_{k\text{ immediate over }h} f_{kh}(1_k).
\]
The joint cone requirement holds above a common rank by taking a supremum of the least thresholds for the set of objects and arrows. A condition \(d\) on this diagram is an assignment \(d_h\in B_h\) with nonzero root and
\[
 d_h=\bigvee_{k\text{ immediate over }h} f_{kh}(d_k)
\]
at every history. Use pointwise order. The all-ones assignment is the largest condition.

For \(0<z\le d_h\) define the cut \(d[h:z]\) by putting \(f_{hl}(z)\) at ancestors \(l\) of \(h\), zero at incomparable histories, and \(d_l\wedge f_{lh}^*(z)\) at descendants. The two formulas agree at \(h\). At the ancestors the sole continuing direction gives the row equation. At a descendant use the dual identity above and the composition of the right adjoints to distribute the restriction through the join. This is a condition below \(d\). Every condition below this cut has positive \(h\)-row, since along its path to \(h\) there is only one possible continuation and the root is positive. If \(d\nleq c\), choose \(h\) with \(z=d_h\wedge\neg c_h>0\). The cut \(d[h:z]\) is incompatible with \(c\), proving separativity.

The footprint of \(d\) is the disjoint union of all \(\{h\}\times F_h(d_h)\). At \(e(h)\) put \(m_{B_h}\) and put zero elsewhere in the image diagram. The resulting \(m\) satisfies the row equations by commutation and completeness of the cone maps. Nonimage histories have no image descendants because histories are finite. The footprint test picks out exactly the cone below \(m\). More explicitly, every row of a condition below \(m\) at an image history pulls back uniquely under \(\pi_h\), and every nonimage row is zero. The pulled-back rows satisfy the old equations. Thus
\[
 \pi(d)_{e(h)}=\pi_h(d_h),\qquad \pi(d)_t=0\quad(t\notin e[H])
\]
gives the cone isomorphism. The rowwise calculation also proves it is the greatest common strengthening of \(e(d)\) and \(m\). The footprint rule is literal direct image. Passing to the completion gives an object \(Q\).

On the cone below \(d[h:d_h]\), the projection \(r\mapsto r_h\) is positive and lifts exactly by the cut construction. It commutes with the cone maps, hence gives an arrow from that cone in \(Q\) to \(B_h\upharpoonright d_h\). Here the master of the indicated cone is the image of its bounding condition under \(\pi\). This proof does not require \(e(f)^*\) to preserve any nonimage labels. For \(l\) an ancestor of \(h\), the projection to \(l\) agrees with the projection to \(h\) followed by \(f_{hl}\), because all off-path rows at the ancestors vanish. The assertion passes to completions by preservation of joins.

For each \(n\) the cuts through length \(n\) are dense, since a positive row has a positive successor and only finitely many continuations must be chosen. Cuts through incomparable histories are incompatible. A generic therefore selects a coherent sequence of histories of all finite lengths, along with the projected generics on the selected cones. All projections to earlier histories agree. In particular, no arbitrary descending sequence of conditions is being assumed to belong to some generic filter.

### Uniform size of a serial subdiagram

For a condition \(d\) count the following tagged set
\[
 W(d)=
 \{h:d_h>0\}
 \ \sqcup\ \{(h,p):0<p\le d_h\}
 \ \sqcup\ \{(h,p,z):0<p\le d_h,\ z\in F_h(p)\}.
\]
Let \(t(D)\) be the least ordinal \(\eta\) such that for some condition \(d\), \(W(d)\) is bijective with a member of \(V_\eta\). Including all the smaller \(p\) is important if the original footprints were not monotone. There is an explicit bijection from \(W(d)\) to \(W(\pi(d))\), sending \(h\) to \(e(h)\), \(p\) to \(\pi_h(p)\), and \(z\) to \(e(z)\). Surjectivity uses that every \(p'\le\pi_h(d_h)\) is a cone image. Thus \(t(e(D))\le t(D)\) for every sufficiently high \(e\).

Under a Berkeley cardinal the diagonal proof above bounds all these \(t(D)\) by a single ordinal. More explicitly, if unbounded, recursively let \(\beta_i\) be the least limit ordinal above \(d_i=\sup(\{\omega\}\cup\{\beta_l+\omega:l<i\})\) containing a diagram with \(t(D)\ge d_i\), its common cone threshold, and \(W(1_D)\) in \(V_{\beta_i}\). Fix the ordinal sequence by a high elementary self-map, and choose a single bad diagram at the critical point \(c\). Then
\[
 d_{e(c)}\le t(e(D))\le t(D)<\beta_c<d_{e(c)}.
\]
All size comparisons use only bounded rank witnesses, including their bijections. No sequence of bad diagrams is selected.

Fix a cardinal \(\xi\) above this bound and take all the objects and arrows whose presentations are in \(V_\xi\). Finite rank increases and the regular open constructions preserve this bound. For any serial diagram, even a very large one over this collection, choose a witnessing \(d\). Keep just the histories with \(d_h>0\), restrict \(B_h\) to \(d_h\) and use the restricted arrows \(f_{kh}\). Their values lie below \(d_h\) by the row equations. This is again a serial diagram and its unrestricted top now represents \(d\). Relabel all histories, Boolean elements and carrier points by the single bijection coding \(W(d)\) at low rank. A carrier point shared across several \(p\)'s of the same row can be coded by the set of all its occurrences, a quotient at one additional rank step. Operations, projection graphs, order and the footprints are then relations or subsets on bounded finite products of these labels. This places the whole presentation, including the completed diagram forcing, in \(V_\xi\). Each projection to a chosen actual \(B_h\) from the original collection is an arrow in \(V_\xi\) after composing with its individual label decoding and inclusion. The original high labels need not jointly be in \(V_\xi\). This proves closure in the sense needed for a small forcing site with a branch object.

For a requirement that the root be below a prescribed positive element, first cut the top at the root and apply this argument to that restricted diagram. No conclusion here claims that every single forced extension of a diagram can be reduced by a global choice of generators.

### What remains beyond the site

An application to DC for all sets in a target model needs a semantics or an explicit generic construction in which a relation supported on one object has successors presented on arrows over that object, and the compatible projected generic at a selected history interprets its elements in the same target model. It also needs descent for the cone lift under the permitted changes of supports, the ZF axioms, and the expanded schemes. The site proof gives the bounded branching object and the relevant commuting identities, independently of those additional requirements.
