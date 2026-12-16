# The limit and chain condition in the direct amalgamation argument

11 December 2026. Review of [Interchangeable coordinates and automorphisms](../outputs/twin_coordinates_and_causal_automorphisms_2026-12-11.md), §§3–6.

**Finding.** I find no circular use of ccc in the limit argument and no counterexample to the approximation or intermediate extension clauses. Below I give the verification, conditional on the tree construction and its successor extension properties. I use only the given finite tuple and projection description for the tree step. This review does not independently establish the final regularity or inner model conclusions.

## A uniform proof of ccc at a limit

Let \(\lambda>0\) be a limit. Suppose the \(B_\eta\) for \(\eta<\lambda\) are ccc complete subalgebras of \(B_\lambda\) with increasing inclusions. Assume the bounded union is dense at every nonzero limit through \(\lambda\). Put \(\pi_\eta=\pi^{B_\lambda}_{B_\eta}\), including \(\pi_\lambda=\mathrm{id}\). We use the elementary projection rule for \(r\in B_\eta\)
\[
 r\wedge\pi_\eta b>0
 \quad\Longleftrightarrow\quad r\wedge b>0.
\]
Indeed \(r\wedge b=0\) is equivalent to \(b\le\neg r\), hence to \(\pi_\eta b\le\neg r\).

Refine an uncountable antichain to an uncountable antichain \(A\) of bounded elements. Choose a countable \(P\prec H_\chi\) with \(A,\lambda\) and the system in \(P\). Set \(\rho=\sup(P\cap\lambda)\) and take \(p\in A\setminus P\). The set \(P\cap\lambda\) has no last member, so \(\rho\) is a nonzero limit, possibly \(\lambda\). By density at \(\rho\) take
\[
 0<q\in B_\gamma,\qquad \gamma\in P\cap\lambda,\qquad q\le\pi_\rho p.
\]
Here \(q\) need not belong to \(P\). The ccc of \(B_\gamma\) gives a countable \(A_0\subseteq A\) with
\[
 \bigvee_{a\in A_0}\pi_\gamma a=\bigvee_{a\in A}\pi_\gamma a.
\]
For example, take a maximal antichain of positive refinements of the projected family, and one witnessing member of \(A\) for each refinement. By elementarity choose \(A_0\in P\), whence \(A_0\subset P\). Since \(q\le\pi_\rho p\le\pi_\gamma p\), some \(a\in A_0\) has \(q\wedge\pi_\gamma a>0\), and therefore \(q\wedge a>0\). Boundedness of \(a\) and elementarity give a cutoff in \(P\cap\lambda\) containing \(a\). Thus \(0<q\wedge a\in B_\rho\) lies below \(\pi_\rho p\). The projection rule gives \(a\wedge p>0\), a contradiction. This works for every cofinality without a ccc assumption at \(\rho=\lambda\).

The pressing down proof in §6 also works. After stabilization, take the earlier condition intersected with its own refinement. That positive intersection is bounded and lies below each sufficiently late tail join. Pick a later refinement meeting the intersection past a cutoff containing it. Apply the projection rule in the later stage to the intersection with the later refinement.

## What the approximating maps preserve

In a countable language containing the structural data, enumerate all true formula instances with tuples from \(M\). In the first \(n\) instances replace the distinct entries outside \(N\) by variables, using one variable per distinct entry. Retain the remaining parameters in \(N\). If every solution of this finite conjunction has a coordinate in \(M\), the statement that a countable set meets the coordinates of every solution holds in the expanded \(H_\chi\). The set \(M\) itself belongs to \(H_\chi\) by regularity of \(\chi\). A countable witness in \(N\) is then a subset of \(N\), contrary to the original tuple. With no variables the fixed tuple already works. Fill unused entries by any values outside \(M\). No coherence of solutions at different \(n\) is used.

Here evaluation of names in the diagram means **ground operations**, for instance forming the Boolean value of a specified bit decision. Truth at a particular generic is supplied by the induction, never by elementarity. One can include the Boolean evaluation maps for bit decisions, the raw presentation maps, the inclusion maps and the projection maps as structural data. Choose \(\chi\) large enough to contain these ground sets. No formula with \(M\) itself as a parameter is required in the finite conjunction.

## An absolute statement of sequence location

In \(W\) let \(D_\eta\) be all matrices
\[
 d:\omega\times L_\eta(M)\longrightarrow B_\eta
\]
whose rows are pairwise disjoint partitions of \(1\), allowing zero entries. For a pulled back generic \(H\) on \(B_\eta\), a sequence \(s\) of ground members of \(L_\eta(M)\) belongs to \(W[H]\) exactly if
\[
 \exists d\in\check{D_\eta}\ \forall n\in\omega\ \forall t\in\check{L_\eta(M)}
 \quad (s(n)=t\ \longleftrightarrow\ d(n,t)\in H).
\]
Each row is decided by the generic. Conversely take a name for \(s\) and a condition in \(H\) forcing it to be a sequence in the prescribed ground set. Use its Boolean equality values below that condition and assign the identity elsewhere. No size bound on the row supports is needed. The displayed test and the eventual truth test are absolute between the two extensions once their arguments are present, since the data and ranges of quantification are fixed. In particular, choices of vertex sequences or cutoff sequences can be made in the total extension from evaluated ground codes. Their joint list need only belong to that total extension.

For a chart \(k\in\Gamma_\alpha\cap N\) and \(\gamma\le\beta\le\alpha\) in \(N\), let \(u_n=(k^{-1}h_nk)|_{B_\beta}\). Normalization gives \(u_n\in L_\beta(M)\). A chart \(l\in\Gamma_\beta\cap N\) lifts by elementarity to \(\widehat l\in\Gamma_\alpha\cap N\) restricting to \(l\) on \(B_\beta\). Then
\[
 (l^{-1}u_n l)|_{B_\gamma}
 =((k\widehat l)^{-1}h_n(k\widehat l))|_{B_\gamma}.
\]
The successive pullbacks of the generic also give exactly the pullback by the composite. For truth at \(\beta\), apply the comparison at \(\alpha\) to \(k(b)\) and use the fixed chart in the diagram. These identities justify transporting the induction assertion through a chart.

At a full UM successor the sequence of evaluated side trees at a fixed slot belongs to the predecessor extension because the sequence of predecessor actions belongs there. For a moving slot, compatibility of a finite nonempty group \((l_j,T_j)\) requires only
\[
 \left(\bigcup_k T_k\right)\restriction l_j=T_j\restriction l_j
 \quad\text{for every }j,
\]
where truncations include the indicated level. Necessity follows from preservation of each frozen part. For sufficiency use the finite union at height \(\max_j l_j\). Hence the same bit comparisons used for fixed slots transfer compatibility at moving slots.

## The limit extension

Let \(\alpha\in N\) be a nonzero limit and choose \(\beta_j\in N\cap\alpha\) increasing from the prescribed proper cutoff to \(\delta=\sup(N\cap\alpha)\). Choose good sequences \(a^j\) in \(W[G_{\beta_j}]\) extending one another term by term. The previous test permits choosing their list in \(W[G_\alpha]\). At index \(n\) start with \(a^{j(n)}_n\). The ground schedule \(j(n)\le n\) need only enforce finite typing and ordering. Take the largest \(j\le n\) for which the first \(j\) target ranks in \(M\cap[\delta,\alpha)\) have images strictly above \(\beta_j\), below \(\alpha\), in their correct order, and all their first \(j\) demands have correct image types. Use \(0\) when needed. For every fixed \(j\) this test eventually succeeds, so \(j(n)\to\infty\). If there are no target ranks simply use \(j(n)=n\).

Each such rank \(i\) is outside \(N\), so \(i_n=\tau_n(i)\) lies outside \(M\). At this step any ground \(a\in L_{i_n}\) can be extended to realize a given ground demand \(b'\in B_{i_n+1}\) provided
\[
 a(\pi_{B_{i_n}}b')\in G_{i_n}.
\]
First lift \(a\) and use covariance of the projection. The projections of all raw refinements of the lift join to the displayed predecessor value. The predecessor generic therefore contains one such projection. At UM, use fresh copies of the finite slot demands. At a tree step use fresh isomorphic offshoots for the finitely many root branches. Their projected demands and the root entry all belong to the root generic. These moves preserve the preceding action and can be chosen in the ground for each individual finite prescription. The index being outside \(M\) eliminates restrictions on slot or offshoot permutations.

Process the selected image ranks in order. At each one maximize the length of the initial segment up to \(j(n)\) whose true target entries can all be realized by extending the current action. Test truth at the original target. This maximization is local to the rank. Ground extensions fill the intervening gaps and the remaining tail. The resulting \(h_n\) are ground members of \(L_\alpha(M)\).

For each \(\eta\in M\cap(\alpha+1)\) prove by induction that for \(b\in B_\eta\cap M\cap G_\eta\),
\[
 (h_n|_{B_{\tau_n\eta}})(\tau_n b)\in G_{\tau_n\eta}
 \quad\text{eventually}.
\]
For \(\eta<\delta\) use any fixed \(\beta_j>\eta\). The restriction there is eventually \(a^j_n\), and the diagram respects inclusion. At a limit \(\eta\) choose in \(M\) a countable antichain of bounded refinements joining to \(b\). Ccc at that limit is independently available by the first argument above. Some member is true and has a bounding cutoff in \(M\). Transfer the inequality by the diagram.

At \(\eta=i+1\) with \(i\ge\delta\), fix a finite initial segment at \(i\) and let \(A\) be its true entries. Although selected using \(G_{i+1}\), the finite set \(A\) belongs to \(M\) by finite closure. Then \(c=\pi_{B_i}(\bigwedge A)\in M\cap G_i\). Eventually
\[
 \tau_n c=\pi_{B_{i_n}}\left(\bigwedge_{b\in A}\tau_n b\right).
\]
The comparison at \(i\) supplies the required projection test. Once the selected schedule includes this segment, its length is therefore feasible eventually. Subsequent extensions preserve the action at this rank. This proves the induction without any uniform convergence requirement over the growing finite lists.

For \(k\in\Gamma_\alpha\cap N\) choose its preservation threshold in \(N\). For each \(\gamma<\alpha\) in \(N\) take a fixed \(\beta_j\) above both the threshold and \(\gamma\). The chart restriction sequence at \(\gamma\) eventually agrees with that from \(a^j\) and \(k|_{B_{\beta_j}}\in N\), with the same pulled back generic. A finite change by ground members preserves membership in the required extension. At \(\gamma=\alpha\) the two chart presentations give the same total extension.

## Dependency check

At a possible first failure only a tree successor remains. In the countable models chosen for that antichain, the comparison induction at proper cutoffs has the needed ccc facts. At the candidate successor require comparison only for raw tuples. Their fixation uses the predecessor and finite closure. The matrix test uses no ccc. The true indexed tuple can therefore be compared to another antichain member while the former is fixed. This last contradiction does not require any decomposition of an arbitrary Boolean value at the candidate successor.
