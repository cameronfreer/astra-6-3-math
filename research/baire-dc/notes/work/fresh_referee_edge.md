# Referee check of the tree successor

**Verdict.** I found no counterexample to the tree step in §5 of the 11 December manuscript. The argument uses the full induction hypothesis at the predecessor, including extension of *every* prescribed good sequence and the model-membership clause (2). Existence of some good sequence at each vertex would be insufficient.

## Shared edges

Let \(e_v,e_w\) denote the vertex embeddings, \(H=B_\beta\otimes\mathbb C\), and \(t=e_vk j_0=e_wl j_1\) the common map. For adjacent vertices in \(N\) all the displayed data are in \(N\). The generic
\[
 F=(k e_\beta^i)^{-1}G_v=(l e_\beta^i)^{-1}G_w
\]
is literally the same filter on \(B_\beta\) at both ends. If \(a_{v,n}\) is good, \(u_n=(k^{-1}a_{v,n}k)|B_\beta\) is good for \(F\) by the chart calculation of §4, and the sequence lies in \(W[F]\). Hence in \(W[l^{-1}G_w]=W[G_w]\) the induction hypothesis at \(i\) extends \(u_n\) term by term to a good \(p_n\) for \(l^{-1}G_w\). Put \(a_{w,n}=lp_nl^{-1}\).

Both conjugated actions are in \(L_i\) by normalization. By predecessor ccc they fix respectively \(j_0(1\times[s])\) and \(j_1(1\times[s])\) for every finite string \(s\). On every rectangle \(b\times[s]\), including arbitrary \(b\) outside \(M\), the two induced edge maps therefore agree with \(u_n\otimes\mathrm{id}\). Completeness and density give equality on \(H\). Even repeated or overlapping ranges at a vertex impose no extra choice there. A single already chosen action determines all outgoing restrictions, and each new vertex has just one parent.

The normalization needed here survives the limit definition of the groups. For a conjugator in \(M\), choose its countable exception set and threshold in \(M\) by elementarity. The exception set is then contained in \(M\). Above the threshold, at a rank outside \(M\) its local tree presentation fixes the root, so the previously verified restriction suffices there. At ranks in \(M\) the restrictions belong to \(M\). This check uses the simultaneous exception bound on all local actions in that presentation.

## Moving branches

Combine all demands on the same departing branch **before** projecting. Otherwise the individual upper projections need not witness compatibility. For each fixed finite target list, eventual diagram preservation gives the same finite paths and meets at its images. The retained \(N\)-vertices are connected and each moving component leaves them by a single edge. Its first vertex and all its descendants in the image are outside \(M\). The latter also follows from connectedness of the \(M\)-subtree. If \(b\) is a combined branch projection at \(v\), then \(b\in M\cap G_v\). Changing only the near endpoint from \(k'\) to \(a_{v,n}k'\) changes the approximating projection to exactly \(a_{v,n}(\tau_n b)\), eventually in \(G_v\).

For the transformed projection \(c\), choose the family of copies \(D_w\) in the ground at all admissible neighbors of that type. Each is below \(e_v(c)\). Any positive finite tuple below \(e_v(c)\), enlarged by the path to \(v\), uses only finitely many outgoing branches. Attach \(D_w\) on a fresh branch. Reduction to \(v\) intersects the old nonzero projection with \(c\), leaving it unchanged. This proves \(e_v(c)=\bigvee_wD_w\) by density. A \(W\)-generic meets one summand whenever it contains the join, even without ccc. The argument still works after any finite exclusions. Distinct attachments at different retained vertices cannot intersect outside the connected \(M\)-subtree. The type transformation is bijective at each attachment, and removal of the \(M\)-vertices and finitely many assignments leaves \(\omega_1^W\) choices per type in \(W\). Thus §3 extends all these finite prescriptions simultaneously.

## Where the choices live

The decision matrices in §4 let the total extension select local witnesses in their respective vertex models. In particular the whole array need not lie in any one vertex model. At each \(n\), only the finite connected exhaustion piece, the finite retained target subtree, and finitely many transports are prescribed. This finite collection of ground data belongs to \(W\), so a completion exists in \(W\). Taking a longest feasible segment handles the absence of a uniform convergence rate.

For each fixed chart \(g\in\Gamma_{i+1}\cap N\), take a presentation in \(N\) sending the root to \(v\) by local map \(r\). For \(\gamma\le i\) in \(N\), the restriction in (2) eventually equals \((r^{-1}a_{v,n}r)|B_\gamma\), with pullback \((r e_\gamma^i)^{-1}G_v\). Its finitely many other entries are ground objects. This proves membership for that chart without a joint bound for all charts. The root itself is prescribed for every \(n\).

**Scope.** This is a local audit of the tree-successor implication and its immediate prerequisites. It assumes the predecessor induction hypotheses and does not certify the independent UM and limit induction steps or the final consistency claims. I used only the supplied manuscript.
