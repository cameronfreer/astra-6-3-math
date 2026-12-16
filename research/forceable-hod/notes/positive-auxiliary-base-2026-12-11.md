# When an auxiliary base is visible in all grounds

The issues here are whether every set ground contains the auxiliary base and whether its guessing principles can still be used by the next coder. The lemmas below separate these questions from the construction of a coherent system through arbitrarily many limits. They do not assert that such a system exists.

## 1. A persistent coding test

Suppose \(L\subseteq K\subseteq V\) are transitive ZFC universes with the same ordinals. Suppose for unboundedly many regular \(\lambda\) there is a family of stationary-set tests \(S_{\lambda,i}\subseteq\lambda\), indexed by \(i<\lambda\), given in \(L\) uniformly from ordinals. Assume the following.

* For each \(a\subseteq\beta\) in \(K\), there are arbitrarily large such \(\lambda>\beta\) for which \(a\) is coded by the stationarity of the first \(\beta\) tests in \(K\), according to a fixed convention.
* Those tests have the same stationarity status in \(V\) as in \(K\), and the corresponding \(\lambda\)'s remain regular in \(V\).

Then \(K\subseteq\mathrm{HOD}^W\) for every set ground \(W\) of \(V\), including \(V\) itself. Indeed choose \(\lambda\) above the size, in \(W\), of a presentation of \(V\) over \(W\). It is regular in \(W\), and that presentation is \(\lambda\)-cc there. Stationarity of old subsets of \(\lambda\) is preserved by the chain condition, and any old witnessing club stays club. Thus the tests are equivalent in \(W,V,K\). Since \(L\) is absolute, \(a\) is OD in \(W\) from the indexing ordinals. The usual coding of sets by well-founded relations gives the assertion for arbitrary elements of \(K\). This argument needs neither a uniform way for \(W\) to select the correct \(\lambda\) nor an internal definition of the entire class \(K\) there.

For example, suppose a proposed construction has for these \(\lambda\) the intermediate models

\[
 K\subseteq X_{\lambda^+}\subseteq X_\lambda\subseteq V.
\]

It suffices that \(X_{\lambda^+}\) agrees with \(K\) on \(\mathcal P(\lambda)\), that \(X_\lambda\) is obtained from \(X_{\lambda^+}\) by \(<\lambda\)-closed forcing, and that \(V\) is obtained from \(X_\lambda\) by \(\lambda\)-cc forcing. Here the \(\lambda\)'s are regular uncountable throughout. To check the middle step, given a name for a club, construct in the ground a descending sequence of conditions of length \(\lambda\) and a strictly increasing sequence of ordinals forced into the club by the corresponding conditions. At limit stages choose lower bounds and include the preceding supremum, which is forced into the club by closedness. This ground club of potential points meets each old stationary set, proving preservation.

This isolates a necessary caveat about a negative example. If \(K\) is itself a set ground, the test gives \(K=\mathrm{HOD}^K\). Such an example must show there is no set forcing from \(K\) to \(V\), for example via fresh subsets of unbounded regular cardinals.

## 2. A relative version of the degree argument

When \(K\) is arbitrary, an unqualified expression \(L[K,x]\) using a proper-class predicate need not be a first-order interpreted class of an intermediate model. One way to avoid this is to ask for the following concrete condition for each coding step \(X\) over its proposed next model \(Y\).

For every ordinal set \(u\in X\setminus Y\) and every \(b\in X\), some set of ordinals \(a\in K\) satisfies \(b\in L[a,u]\).

This implies that every ZFC inner model \(W\) containing \(K\), with \(W\subseteq X\) and \(W\nsubseteq Y\), equals \(X\). Choose an ordinal code in \(W\) of an element outside \(Y\), giving a suitable \(u\), then use \(L[a,u]\subseteq W\). At an exact limit of such a chain the same argument works at the first step where \(W\) ceases to be contained in the next model. No class predicate for \(K\) inside \(W\) is used.

There is a useful way to check the displayed condition. Assume \(X\) is constructible from a single ordinal set \(x\) and an amenable class \(A\) of ordinals, with every bounded initial segment of \(A\) in \(K\). Then each \(b\in X\) belongs to \(L[x,A\cap\gamma]\) for a sufficiently large \(\gamma\), by the level recursion. If in addition \(x\in L[a_0,u]\) for some ordinal set \(a_0\in K\), combine \(a_0\) and \(A\cap\gamma\) in one old ordinal code. This is the requisite assertion. It is important to verify constructibility from the stated predicates and the decoder, or to give another argument for individual \(b\)'s.

## 3. Preserving a fixed diamond through a single closed step

Let \(\lambda\) be regular uncountable, \(S\subseteq\lambda\) stationary, and suppose \(K\) has a diamond sequence \(\langle D_\alpha:\alpha\in S\rangle\) on \(S\). Suppose \(Y\supseteq K\) agrees on \(\mathcal P(\lambda)\) and preserves regularity of \(\lambda\). Then this same sequence remains a diamond sequence after any \(<\lambda\)-closed forcing over \(Y\).

Indeed the sequence still guesses all subsets in \(Y\), including the club test, by agreement. For names \(\dot Z\subseteq\lambda\) and \(\dot C\) club and a starting condition in \(Y\), build a descending sequence of length \(\lambda\), taking lower bounds at all proper limits, deciding membership of each ordinal in \(\dot Z\), and forcing increasingly large ordinals into \(\dot C\). At club many limit indices \(\alpha\) the earlier club points are cofinal in \(\alpha\). Apply the old diamond sequence to the set of answers in \(Y\) on this club. At a correct guess a lower bound forces \(\alpha\in\dot C\) and \(D_\alpha=\dot Z\cap\alpha\). This proves the claim.

In particular, if the upper input to the coder at \(\kappa\) is produced by the \(<\kappa^+\)-closed coder at \(\lambda=\kappa^+\), and earlier higher coordinates preserve all \(\lambda\)-subsets over \(K\), the guessing in the lower coder can use \(K\)'s diamond on \(E^{\lambda}_\kappa\). This avoids importing a condensation theorem for an arbitrary \(K\). If the next step at \(\lambda\) is itself a nonclosed assembled limit, the argument must be checked anew.

## 4. Local GCH-compatible stationary markers

Here is a single-stage implementation. Suppose \(\eta\) is uncountable regular, \(\lambda=\eta^+\), \(\eta^{<\eta}=\eta\), and \(2^\eta=\lambda\). Take a family of pairwise disjoint stationary subsets of \(E^\lambda_\eta\) indexed by \(\lambda\), together with one reserved stationary subset disjoint from the family. These can be chosen in \(L\) by stationary splitting if the preparation so far preserves the stationary sets concerned.

For a chosen bit string let \(S\) be the union of the pieces to be made nonstationary. Force with closed bounded subsets of \(\lambda\setminus S\), ordered by end extension. The poset has size at most \(\lambda\) since \(\lambda^\eta=\lambda\). It is \(<\eta\)-closed by adding the supremum, which in a genuinely increasing sequence of length below \(\eta\) cannot belong to \(S\). Its generic union is a club disjoint from \(S\).

For completeness this forcing is \(<\lambda\)-distributive and preserves each unselected stationary piece \(T\). Given a starting condition, at most \(\eta\) dense open sets and a name for a club, choose an elementary hull \(N\) of size \(\eta\), containing the data and \(\eta+1\) pointwise, closed under sequences shorter than \(\eta\), with \(N\cap\lambda=\delta\in T\). Such hulls are obtained by a continuous chain of elementary submodels of size \(\eta\) with each successor closed under short sequences, using \(\eta^{<\eta}=\eta\), and taking an intersection height in \(T\) at a limit of cofinality \(\eta\).

Inside \(N\) in the sense of individually chosen conditions, descend through \(\eta\) steps, meeting the dense sets, raising the maxima cofinally in \(\delta\), and forcing points of the club name cofinal in \(\delta\). At proper limits the previous sequence is in \(N\), and the stated closure suffices. At the end append \(\delta\) to the union, legal since \(\delta\in T\). This gives a lower bound meeting all dense sets and forcing \(\delta\) into the club. The reserved stationary piece suffices for the distributivity proof. The chain condition from size and this distributivity preserve all cardinals, and GCH is preserved if it held initially, by counting names at \(\lambda\) and above.

If a fresh diamond sequence on the reserved piece is required, append the forcing of initial segments of such a sequence, ordered by extension, allowing arbitrary guesses at each index. It has size \(\lambda\) and is \(<\lambda\)-closed. To meet a proposed subset and club, make the same length-\(\lambda\) run as in §3, increasing the lengths of the conditions at each step. At a closure point \(\delta\) of the run in the reserved stationary set, the union of the preceding conditions has length \(\delta\). Assign exactly the decided subset of \(\delta\) at its still-free \(\delta\)-th index, forcing a correct guess in the club. This preserves the stationary tests by §1.

These local facts do not justify appending an arbitrary preparation to an already built system. An iteration can introduce new clubs, arrays, perfect trees or test histories at singular limits. One must still show that the trace arrays are built in the final auxiliary universe or that they remain adequate after all later changes.

## 5. An alternative using unique branches

There is a second way to make \(K\) visible in every ground. It uses the finite-power chain condition in the [regular binary coder](negative-regular-binary-coder-2026-12-11.md). Again these are conditional preservation and single-stage facts.

Let \(\eta\) be uncountable regular, \(\lambda=\eta^+\), and assume \(\eta^{<\eta}=\eta\), \(2^\eta=\lambda\). Use a normal \(\eta\)-complete \(\eta\)-free \(\lambda\)-Souslin tree \(T\) in \(L\). For the existence and the relevant definition see [Brodsky and Rinot, Definition 1.3 and the proof of Corollary 1.11](https://doi.org/10.1017/fms.2016.34). A product of fewer than \(\eta\) cones with distinct roots at one level is \(\lambda\)-cc in \(L\), since the restriction to equal heights is dense. There is a level with at least \(\eta\) nodes. To see this construct \(\eta\) incompatible side nodes along a route using splitting and closure at proper limits, then extend them to one common higher level.

In an intermediate universe \(K_0\) obtained by a forcing of \(L\)-size strictly below \(\eta\), let \(a\subseteq\beta<\eta\). Fix constructible pairs of distinct nodes at a common level, disjoint across \(\xi<\beta\). For each \(\xi\) choose the node indicated by \(a(\xi)\) and force with the product of the chosen cones. If \(a\notin L\), the index list is new, so one must check the chain condition for the selected product. This check is automatic if the initial forcing adds no sequences of length \(\beta\), but that would also put \(a\) in \(L\). The following implementation removes this problem for arbitrary \(a\).

In \(L\) use all \(2\beta\) slots, ordered as the product of both cones for every pair. Denote this **old product** by \(P\), and its generic by \(J\). In a common extension by the small forcing and \(P\), retain only the branches selected by \(a\). The full product is generic over \(K_0\) and still has the \(\lambda\)-chain condition there, by smallness. Each selected branch is new, and no new branch through the old tree appears in the full extension other than the listed branches. Indeed any potential additional branch deviates from each listed one below some common level. After strengthening to decide sufficiently many nodes at that level, the chosen product is a product of disjoint cones. Its product with the extra cone has the \(\lambda\)-chain condition in \(L\). This prevents a new branch through the extra cone by the side-node antichain argument in [§1 of the collapse example](collapse-ground-limit-density-2026-12-11.md). The simultaneous strengthening is available when forcing first with \(P\) in \(L\), since the number of coordinates is below \(\eta\) and this old product is \(<\eta\)-closed. Forcing afterward with the small poset adds no new cofinal branch.

No unselected branch belongs to \(K_0\) together with the selected branches. Fix an unselected slot. All the selected branches and their indexing data belong to the intermediate model using the old product with just that one slot deleted and the small forcing. The omitted slot is generic over this model for its separate old cone, which is atomless. Thus it is absent from the selected model as well. The intermediate model theorem gives a set forcing over \(K_0\) for retaining the selected data, without identifying this forcing with a newly computed product. This implementation needs preservation checks at any later auxiliary stages.

Suppose the branch pattern has survived to \(K\) and the final coding tower has the following properties at \(\lambda\).

* \(X_{\lambda^+}\) and \(K\) agree on subsets of \(\lambda\), including the arithmetic above. In particular \(2^{<\eta}=\eta\).
* \(X_{\lambda^+}\to X_\lambda\) uses \(<\lambda\)-closed forcing.
* \(X_\lambda\to X_\eta\) uses forcing whose square is \(\lambda\)-cc.
* \(X_\eta\to V\) has a presentation of size less than \(\lambda\).

Then \(V\) has exactly the same cofinal branches through \(T\) as \(K\). For the closed step a name for a new branch would give a binary splitting system of conditions of height \(\eta\) with successors forcing different branch nodes. There are at most \(\eta\) nodes at all proper stages together. Bound their splitting heights below a common \(\alpha<\lambda\). Each of \(2^\eta=\lambda\) many paths admits a lower bound deciding the node at \(\alpha\), giving too many distinct nodes on that level. For the square chain condition step, two independent copies of a forced-new branch necessarily differ by mutual genericity. Their first disagreement must be bounded below \(\lambda\) by the chain condition. But one can strengthen a single condition to decide the node at that bound, then use that same condition in both coordinates, a contradiction. The last step is small, hence adds no cofinal branch by the repeated-deciding-condition argument.

If every ordinal set of \(K\) is recorded at unboundedly many such intervals, any ground \(W\) of \(V\) sees the same pattern at sufficiently high intervals. A forcing of size \(<\lambda\) over \(W\) cannot add a fresh branch through a tree of height \(\lambda\) in \(W\). The old pairs are ordinal definable in \(W\) when chosen canonically in \(L\). Existence of a branch in their respective cones recovers each recorded ordinal set, proving \(K\subseteq\mathrm{HOD}^W\).
