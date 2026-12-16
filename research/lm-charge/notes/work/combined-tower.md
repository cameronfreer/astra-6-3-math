# Independent audit of Sections 4–7

I checked lines 664–1499 of `first.tex` at SHA-256 `f881a42a63cbe9dc6c0e66a9005809a9a75d1b49c8c2c4651b828deb493bc5a4`, including the uses of the criterion at lines 1503–1654 and 1770–1803.

**Verdict.** I found no counterexample or mathematical gap in the tower construction, the idempotent argument, or their use in Sections 7–8. The crucial point is that the tower contracts vacant heights by equality of the *entire conditional laws*. The estimates for old tests and for variance come afterward. The following details reconstruct the steps I found most vulnerable to an order-of-draw or quantifier mistake.

## 1. Clipping, projectivity, and vacant heights

At lines 894–934 and 1153–1184, regard a partial state \(s\) as a finite ordered list of occupied cells \((j,J,k)\), with slot \(j\), interval \(J\), and tag \(k\). Disjoint gaps in a slot are allowed. Write \(T_P(s)\) for the law after substitution by \(P\), interpreting the empty state as a deterministic empty state. The following identities hold on *all subsets* of the output space.

* Restricting to selected slots commutes with \(T_P\). Clipping each occupied parent to one subinterval, possibly empty, also commutes with \(T_P\) when the corresponding descendants are clipped to that same subinterval. Each surviving parent uses a single draw slot. The child intersections agree by associativity of intersection, and unused parents can be deleted by projectivity.
* Drawing \(T_P(s)\) and then \(T_Q\) on the result has law \(T_{P\star Q}(s)\). Fix the first replacement tuple. In a draw of \(Q\) indexed by every cell of those full replacement words, retain exactly the cells meeting their assigned parent intervals. This sublist is known before the draw of \(Q\), and each retained cell has just one occupied piece. Deletion therefore gives the conditional law on the clipped state. No reordering of the two draws is involved.

For fixed activations, project the process onto the surviving slots **before** contracting any heights. With the whole past fixed, each projected transition depends only on the projected past and the fixed schedule. This follows from deletion at a jump and independence at a fresh introduction. Backward induction on the remaining transitions gives the projected law, including dependence between surviving slots. A height with no retained introduction now gives adjacent jumps with law \(T_{R_{\gamma,\xi}\star R_{\xi,\eta}}=T_{R_{\gamma,\eta}}\). An initially empty state stays empty until its first surviving introduction. Repeating this removes every unused height. Only now do we discard the unused activations. This verifies projectivity even when a deleted slot supplied every intermediate height or when tags repeat.

For \(\alpha<\beta\), the same activation draws for both endpoints put all heights above \(\beta\) on a full set. Splitting the final jump at \(\beta\) by the second identity gives \(B_\alpha=B_\beta\star R_{\beta,\alpha}\). No intersection of full sets over all endpoints is required.

## 2. Merging and the variance estimate

Lines 937–954 and 1187–1211 use a common ordered merge. Matched cells have identical slot, interval, and tag. Their relative order is the same in both runs, so unmatched occurrences can be interleaved between consecutive matches. This also works for simultaneous introductions. For two activation schedules, first take the union of the heights. Each marginal is recovered by conditional deletion and the vacant-height calculation above. A common activation cell receives the same fresh word in both runs because the input list is fixed. All descendants of that cell then agree, including endpoints. Replacing all heights \(\le\alpha\) by \(\alpha+1\) preserves every match, even when adjacent tags become equal, since boundaries survive.

If one replacement at parent \(A\) in slot \(j\) changes from \(u\) to \(u'\), the possible final disagreement lies inside \(A\cap\{s:\operatorname{cell}_u(s)\ne\operatorname{cell}_{u'}(s)\}\). The continuation thus has bound \(d_{w_j\mathbf1_A}\) on that variable. Weak means preserve the bound by scalar projection. This justifies the full strength of the weight claim at lines 1112–1120 and 1215–1233.

At fixed activations the number of draws is finite, although the arity of a jump can depend on the history. For an introduced word \(z\) on \(J\), every later descendant \(A\subseteq J\) has length at most \(\operatorname{mesh}(z)\). Their squared weight costs sum to at most
\[
\|w_j\|_\infty\,\operatorname{mesh}(z)\int_J w_j .
\]
This bound already has reading zero at the earlier fresh draw. Every jump cost thus vanishes after expectation over its past. The fresh costs sum to at most \(\sum_j\|w_j\|_\infty M(w_j)\operatorname{mesh}(h_j)\), with activation reading zero. The remaining variance of the activation mean is bounded by \(\sum_j M(w_j)^2\) using the independent activation draws. There is no dependence on a uniform bound for the number of heights.

## 3. Thresholds, versions, and old tests

Lines 742–760, 780–811, 956–1006, and 1236–1266 suffice. Fix one occurrence or edge. The external threshold is \(\max(N_a,N_r)\). After fixing the actual tuple \(h\), the upper extension can take a maximum \(N_h\) over the finitely many jump kernels. Every fresh word and every jump output exceeds that bound in minimum tag on a full set conditional on the preceding history. The latter assertion holds at **every** input list by the kernel axioms. Thus even the first jump gets a sufficiently high list. Neither the lower model nor the activation laws need to know \(N_h\).

For clarity, let \(C_s\) be the lower continuation after \(s\) draws at this fixed \(h\), with \(C_q=F\). Each actual finite history is old. For scalar tests the upper conditional reading of \(C_{s+1}-C_s\) vanishes on the good histories. For fields the corresponding assertion holds for \(\max_K|C_{s+1}-C_s|\). The pointwise versions at each stage follow from the common Lipschitz bounds on the weak sections. Any discrepancy between old versions lies in an old coded null set for that particular history, which \(K\) avoids. Summing the finitely many errors at fixed \(h\) bounds the reading of \(\max_K|F-C_0|\) by zero. This last expression is uniformly bounded by \(2\|F\|_\infty\), so one can now take the activation reading. The merged activation comparison gives the required old field \(C_0(h,\cdot)\). There is no countable-additivity argument for the ultrafilters here.

For the one-top extension (lines 829–888), the distinguished case uses summable squared errors and the old Egorov requirement. At a relative join the shared random real avoids each individual old exceptional set, sufficient even on \(X_\theta\) of uncountable size. In the rectangular argument each side's lower envelope is a common-model Lipschitz test. The inequality between the two envelopes follows by independent strengthening at a single actual word. The two zero readings contradict the lower bound on the common tail.

## 4. Minimal ideal, serial law, and dependence on the criterion

Lines 1277–1311 work without an identity element. If \(\mathcal C d\subsetneq\mathcal C a\), choose \(ba\in\mathcal C d\). Then \(\mathcal C(ba)\subseteq\mathcal C d\), giving a strict successor drop. The tower supplies lower bounds at limits. Each strict drop removes a distinct element. For the injectivity argument the multiplication direction is correct, since \(p_\alpha(x)=p_\beta(x)R_{\beta,\alpha}\). If \(u\ne v\) have \(ua=va\), lift them through the surjection \(p_{\alpha+1}\). The lifted pair lies in \(\ker p_\alpha\setminus\ker p_{\alpha+1}\), giving too many distinct pairs in \(L^2\). Surjectivity gives \(ea=a\), and injectivity then gives \(e^2=e\).

At lines 1323–1401, the same partial-state identities contract a deleted serial introduction by \(e\star e=e\), including when the deleted slot comes last. The prefix of \(x[u]\) has exactly the serial law of the clipped prefix, even when \(a\) cuts a cell. This gives the claimed suffix coordinate formula. Lines 1413–1499 use singleton only at strictly earlier ranks. The simultaneous density argument uses \(R\star R\) to locate a patch and a single \(R\) to meet the finitely many discrepancies. In the tiling induction a proper prefix ends at a depth-\(j\) boundary, and retiling it introduces no new cut in \(w^j\).

There is no cycle at lines 1536–1591 and 1641–1653. At rank \(k\) the other components use high-index limits without assuming singleton there. The finite-height verification at height \(h\) calls the norm conclusion only through \(j<h\). For the full system, lines 1770–1798 then use the established finite-height result.

**Optional editorial changes.** State “Assume (A)” at lines 1130 and 1277 so the lemmas can be read separately. At lines 1169–1176 add the partial-state composition identity and the backward-induction sentence above. At lines 1256–1266 explicitly bound the final conditional error by \(2\|F\|_\infty\) before taking the activation reading. These clarify existing arguments and require no new hypothesis.
