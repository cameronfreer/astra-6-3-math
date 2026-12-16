# A mixed Cohen factor with a Knaster quotient beyond the first-model Cohen test

27 November 2026

Let \(a\) be ordinary full Hechler generic over \(M\), let \(e\) be full Hechler generic over \(M[a]\), and let \(B\) be the completion of this two-step forcing. Write \(A\) for the old terminal Hechler algebra, with extension \(M[e]\). Put
\[
K_\star(a)=\prod_{i<\omega}\bigl(2^\omega\setminus[0^{a(i)}1]\bigr).
\]
This is an \(M[a]\)-coded closed nowhere-dense set in the ambient product. A finite cylinder can always be refined by prescribing the missing word on a fresh row.

**Theorem.** In ZFC there is an explicit \(Y\in K_\star(a)\cap M[a,e]\) which is Cohen over \(M[e]\). Every output cylinder has full projection to \(A\). Set \(C=\langle A,Y\rangle\), the generated complete algebra. If \(M\models\mathfrak b>\omega_1\) and \(M\models\operatorname{cov}(\mathcal M)>\omega_1\), then \(C\) forces \(B/G_C\) to have precaliber \(\omega_1\). In particular this gives a Knaster quotient for a mixed factor whose generator fails the first-model Cohen test on every cone.

## The reader

Write \(e=2d+c\) coordinatewise. Even lower bounds and synchronized stems identify a dense suborder with a dense suborder of full Hechler times Cohen in \(M[a]\). Thus \(d\) is full Hechler over \(M[a]\) and the parity bits \(c\) are independently Cohen. By an old Cohen isomorphism read \(c\) as \(x=(v,z)\in(\omega^\omega)^2\). We have \(M[e]=M[d,x]\). Use old disjoint infinite sets \(L_k\) with \(\min L_k\ge k\) and a pairing \(k=\langle i,n\rangle\ge i\).

Let \(j_k\) be the first \(j\in L_k\) such that \(v(j)=a(j)\). Use the label \(\lambda_k=z(j_k)\), with default \(0\) if there is no hit. Every row has a hit when \(x\) is Cohen over \(M[a,d]\). Define \(\operatorname{skip}_m(l)=l\) for \(l<m\), and \(l+1\) otherwise. Put
\[
w(i,0)=\operatorname{skip}_{a(i)}(\lambda_{\langle i,0\rangle}),\qquad
w(i,n+1)=\lambda_{\langle i,n+1\rangle}.
\]
Set \(Y(i)=0^{w(i,0)}1\,0^{w(i,1)}1\cdots\). Then \(Y\in K_\star(a)\) for every input. Gap coding is an old homeomorphism onto the dense \(G_\delta\) of rows with infinitely many ones. It suffices to prove that \((d,x,w)\) is generic for the **old** product \(P=\mathbb H^M\times\mathrm{Cohen}_x\times\mathrm{Cohen}_w\).

## A finite splitting lemma

Hechler conditions can use finite partial stems \(t\) and lower bounds \(f\in\omega^\omega\). Each newly assigned value must meet the previous bound. The ordinary initial-segment presentation is dense. Given a dense open set \(D\), let \(S\) be the least class of finite partial stems containing the ordinary stems of members of \(D\) and closed under the following rule. Include \(u\) if, for a common finite nonempty \(J\) disjoint from its domain, infinitely many members of \(S\) extend \(u\) on exactly \(J\), taking pairwise distinct values at each \(j\in J\).

Every stem belongs to \(S\). Otherwise choose \(t\notin S\). Inductively choose \(h(n)\) so every extension of \(t\) on coordinates below \(n+1\) respecting the bounds so far is outside \(S\). If this fails at a fresh \(n\), there are members of \(S\) respecting the earlier bounds with values at \(n\) tending to infinity. Thin to a fixed domain, then to a sequence constant or injective at each coordinate. The constant part extends \(t\), uses only earlier new coordinates and respects the earlier bounds. It lies outside \(S\) by induction and belongs to \(S\) by the rule, a contradiction. Coordinates in \(t\) require no choice. Density below \((t,h)\) now gives a forbidden ordinary \(D\)-stem.

Rank stems by their ordinal stage of entry. At a positive-rank stem discard the finitely many witnesses violating a given future bound on \(J\), and choose \(2|J|+1\) lower-rank witnesses. Repeat until rank zero. This makes a finite tree by finite branching and ordinal descent. Every terminal node is an ordinary stem of a condition in \(D\). One pointwise maximum incorporates the finitely many witness bounds into the future bound. Starting above an existing condition, use dense requirements below it augmented by incompatible conditions, and retain its bound. The resulting leaves respect the starting condition. This is a finite-partial-stem form of the rank method in Brendle, Judah and Shelah, [§1](https://arxiv.org/pdf/math/9211202).

Graft such trees onto current ordinary leaves. Preserve all previous splits, raise the future bound, and ensure growing ordinary leaf lengths. A path avoids any finite pattern of at most two forbidden values at each coordinate outside the root. At a split on \(J\), at most \(2|J|\) successors violate the pattern. The resulting paths are bookkeeping devices in \(M\). All forcing witnesses below will be genuine finite conditions.

## Joint genericity in ZFC

Fix any \(B\)-condition and strengthen it to the form \(((t,f),(s,\dot H),u)\), where \(u\) is a finite input cylinder for \(x\). Above \((t,f)\), construct successive finite fronts in \(M\) meeting the requirements to decide \(\dot H\restriction(n+1)\) on every leaf at front \(n\), and to reach minimum stem length \(n+1\). Their paths form a compact \(K\). Write \(h(n)\) for the maximum of the finite list of \(\dot H(n)\)-decisions at its front. Subsequent leaves continue to respect the deciding conditions.

We produce a basic \(P\)-condition \(p_*\) such that **every** stronger product basic has a realization below the original \(B\)-condition. Use \((s,h)\) on \(d\). Strengthen \(u\) to decide \(v(j),z(j)\) for \(j<|t|\). For each row with a hit on that root, prescribe its known output. A root hit at \(j\) gives \(i\le k\le j<|t|\), so the skip, if needed, is known. Additionally require \(w(i,0)\ne t(i)\) for \(i<|t|\). Choose any nonempty basic inside this finite open restriction.

Fix a stronger basic with longer terminal stem \(s'\) and bound \(h'\). At each \(r\ge |t|\) exclude the specified input \(v(r)\) and the specified first gap \(w(r,0)\), whenever present. Choose a path \(b\in K\) avoiding these finite restrictions. For every requested gap without a root hit, choose a fresh later index \(j\) in its row beyond all fixed \(v,z\)-coordinates. Impose \(v(j)=b(j)\), choose \(z(j)\) for the requested gap, and make every earlier unassigned input in that row a nonhit. The skip has the required inverse by the exclusions. Different rows use disjoint coordinates. These finite requirements extend the requested input cylinder.

Take a sufficiently late leaf along \(b\) to fix all first-stage values used in these hit and nonhit requirements, and all decisions of \(\dot H(n)\) for \(|s|\le n<|s'|\). The values decided there are at most \(h(n)\le s'(n)\). Thus the genuine first condition at that leaf, terminal condition \((s',\max(h',\dot H))\), and the refined input cylinder form a \(B\)-condition realizing the stronger product basic. All bounds beyond the terminal stem are absorbed by this maximum.

For each old dense open subset of \(P\) take a stronger basic in it below \(p_*\). This proves product genericity. Starting at the top, take the pre-restriction to be top, choose \(\dot H=h=0\), and realize every product basic. This proves full support and identifies \(C\) with \(\operatorname{RO}(P)\). Therefore \(Y\) is Cohen over \(M[d,x]=M[e]\). It follows that \(K_\star(a)\) has no \(M[e]\)-coded meager cover. Its first gaps \(i\mapsto w(i,0)\) give a Cohen real over \(M[e]\) differing everywhere from \(a\).

## A uniform uncountable family

Assume the stated cardinal inequalities in \(M\). The finite-tree order used above consists of a finite legal tree with one common future bound. It is sigma-centered since bounds on the same finite tree can be replaced by their maximum. For at most \(\omega_1\) dense sets, choose a countable maximal antichain in the downward closure of each. By \(\mathfrak b>\omega_1\) one function \(l\) eventually dominates all their bounds and the starting bound. The suborder using only finite modifications of \(l\) is countable. For any member of this suborder, choose a compatible member of the desired antichain. Keep their common extension's finite tree and replace the future bound by the maximum of \(l\) and their two bounds. This is a common extension in the suborder. Thus conditions refining each chosen antichain are dense there. The forcing axiom for countable orders follows from \(\operatorname{cov}(\mathcal M)>\omega_1\). Apply it below a strengthening of the starting condition. The resulting filter meets all requested requirements.

Given positives \(b_\alpha\in B\) for \(\alpha<\omega_1\), strengthen them as above. Thin to common stems \(t,s\) and input cylinder \(u\). Use \(\mathfrak b>\omega_1\) followed by thinning the finite exceptional initial segments to get a pointwise common first bound \(f\) on an uncountable family. In the ground model build a rich tree under \((t,f)\) meeting all leaf requirements deciding each \(\dot H_\alpha(n)\), and all length requirements. Take the finite maxima \(h_\alpha(n)\) of those decisions. Thin once more to a ground uncountable \(I\) with all \(h_\alpha\) pointwise below one \(h\).

Construct one product basic \(p_*\) from \(t,s,h,u\) as above. For any stronger product basic, and any nonempty finite \(E\subset I\), use the same two-value avoidance and finite input extension. Along the chosen path take all decisions for \(\alpha\in E\) on the finite difference between terminal stems. A long enough path prefix with the maximum of the finitely many deciding bounds and \(f\) is an actual common first condition. It preserves the hit witnesses, and all required decision values lie below \(h(n)\le s'(n)\). Use the terminal maximum of \(h'\) and the finitely many names \(\dot H_\alpha\). This realizes the stronger product basic below every \(b_\alpha\) for \(\alpha\in E\). Consequently
\[
p_*\le\pi_C\Big(\bigwedge_{\alpha\in E}b_\alpha\Big)
\qquad(\varnothing\ne E\subset I\text{ finite}),
\]
where \(\pi_C\) is the least \(C\)-element above its argument.

For an alleged failure of precaliber forced by \(c_0\in C^+\), choose \(c_\alpha\le c_0\) deciding a positive ground representative \(r_\alpha\) beneath the \(\alpha\)-th quotient entry. Pick \(0<b_\alpha\le c_\alpha\wedge r_\alpha\). Apply the displayed inequality. Singleton projections put \(p_*\le c_\alpha\) for \(\alpha\in I\). All finite projections then force positive finite intersections of the actual named entries on that single cone. The ground set \(I\) remains uncountable by ccc. This contradicts the alleged failure.

## Consequences for the repair

The reader gives a counterexample on every cone to the proposed reduction to factors whose relative Cohen readers are all Cohen over \(M[a]\). The necessary condition survives old-terminal-coded changes of generator, as proved in the project's November 12 factor-invariant note. The new factor itself has a Knaster quotient under the stated preparation.

Identify this factor over \(A\) with any full-support relative Cohen factor in a ccc algebra. In their common factor extension the first quotient is Knaster and the second is ccc, so their product is ccc. This proves ccc of the canonical common-base amalgam for this pair. The same proof allows any number of copies of the good quotient and at most one arbitrary quotient over that fixed base, by the finite-support product theorem for Knaster orders.

For a canonical tree of free amalgams with the exact pruning formula, ccc of every finite connected subtree algebra suffices for ccc of the whole tree. Close supports under paths to the root, take a delta-system with finite connected core, choose two compatible projections to the core by ccc, and amalgamate the off-core branches by the projection formula. In the actual two-Hechler case the arbitrary-base sweet amalgamation theorem gives the needed finite-tree hypothesis for all prescribed endpoints. The original reader remains relevant for the stronger assertion of a precaliber quotient. Branching for an arbitrary prescribed reader and both consistency conclusions remain open. [Finite-diagram proof](../work/arbitrary_base_sweet_amalgamation_and_relative_approximation.md)


## Extending one specified isomorphism

Let \(E_0\) be any full-support mixed Cohen factor in \(B\), let \(E_1=C\) be the selector factor, and let \(f:E_0\to E_1\) be a specified isomorphism fixing \(A\). Under the same preparation there is a ccc complete extension of \(B\) with an automorphism extending \(f\). This applies the project's one-easy-edge construction to the newly proved good factor.

Use copies \(B_i\), \(i\in\mathbb Z\), identifying \(e\in E_0\) in copy \(i\) with \(f(e)\in E_1\) in copy \(i+1\). Build any finite interval from its left end. In the common edge extension the accumulated interval quotient is ccc because its total algebra is ccc. The incoming quotient \(B/E_1\) is Knaster. Their product is ccc, so adjoining the next vertex preserves ccc. The raw interval embeddings are complete. Right inclusion is an initial iteration embedding. For left inclusion, the two-vertex free amalgam completely embeds the first retained vertex, and the embeddings lift through the subsequent fixed quotient names. The union of the algebras of the intervals \([-n,n]\) is ccc since an uncountable antichain in the union would meet some interval uncountably. The inverse translation induces the required automorphism of the completion, fixing \(A\) pointwise.

This does not yield a two-map repair by composition. After the first interchange the quotient over the common copy of \(E_1\) contains \(B/E_0\) completely. In a free diagram identifying two arbitrary endpoints with one copy of \(E_1\), the finite fork already contains the product of the two arbitrary edge quotients over that base. The one-good-side argument gives no ccc theorem for that product. A proof of its ccc in the required mixed diagrams, or a different way to interchange the two endpoints, would advance the full repair.

In this two-Hechler application the vertex algebra is sigma-centered and hence Knaster. The line extension is itself Knaster by the project's one-easy-edge theorem. At each attachment the quotient is the fixed order from the edge extension. A ccc further forcing preserves its Knaster property: for a name for a bad sequence, choose conditions deciding its entries, thin the decided ground entries to an uncountable linked family, and strengthen to force uncountably many of their deciding conditions into the filter. Ccc gives this last strengthening by the countable covering property for names of countable ordinal sets. Finite iterations of Knaster forcings are Knaster, and a countable increasing union of these intervals is Knaster.

## A limitation of the Universal Meager shortcut

Fix countably many nontrivial heads \(R_i\in M\) with ccc finite-support product. Write \(U\) for the old terminal UM algebra and \(B_i=R_i*\mathrm{UM}_{\rm full}\), using the same terminal tree \(T\) throughout. The project's shared-terminal theorem gives a ccc free amalgam \(D\) whose quotient over \(U\) is the finite-support product of \(B_i/U\). Choose a nontrivial Boolean from each head. Both alternatives at each index have full projection to \(U\). The sequence of choices is Cohen over \(M[T]\) in \(D\), by density of the finite binary decisions on fresh coordinates.

In the forcing with one full UM step over the joint product of all heads, the same sequence already belongs to the preterminal model. The terminal tree places it in the set of finite modifications of branches of \(T\), a countable union of closed nowhere-dense sets coded by \(T\) alone. Thus the comparison retaining all heads and the terminal tree cannot be a regular embedding. This counterexample concerns that particular replacement of the free amalgam.


## A counterexample to preselecting the branching arrays

Fix in \(M\) a family \((K_\xi)_{\xi<\kappa}\) of nonempty compact subsets of \(\omega^\omega\). Suppose their coordinate maxima have a common eventual bound \(l\in M\). This holds in ZFC for a countable family and under \(\mathfrak b>\omega_1\) for a ground family of size \(\omega_1\). Identify the reader \(Y\) with a binary real by a fixed old homeomorphism. Define a new reader on first input \(b\) and terminal input \(e\) by
\[
Z(b,e)(n)=
\begin{cases}
 Y(b,e)(n)& b(n)>l(n),\\
 0&b(n)\le l(n).
\end{cases}
\]
For the actual Hechler \(a\), \(Z(a,e)\) differs from \(Y(a,e)\) in finitely many coordinates, hence is Cohen over \(M[e]\). The first-stage condition with empty stem and bound \(l+1\) forces equality everywhere. The proof of product genericity starting on this cone has empty root and zero terminal bound, so every terminal/output cylinder still has full support in the stated sense. Also \(Z\) lies in the \(M[a]\)-coded meager union of all finite changes of \(K_\star(a)\), in the chosen binary coordinates.

On each \(K_\xi\) there is a uniform \(N_\xi\) with \(b(n)\le l(n)\) for all \(b\in K_\xi\) and \(n\ge N_\xi\). The entire range there, for every terminal input, has at most \(2^{N_\xi}\) values. Any such zero is decided by an ordinary finite first-stage stem. The pooled range is contained in the countable set of eventually zero reals, though that countable set is dense. Thus even a list of \(\omega_1\) compact arrays chosen in advance can miss all the required somewhere-dense individual ranges. The argument allows a different reader for each prelist.

Under the same preparation \(Z\) still has the common-projection property above. Given an uncountable family of positives, strengthen each to decide the finite symmetric difference between the output bits of \(Y\) and \(Z\). Thin to one fixed finite set \(H\). Obtain the old product basic giving a common projection for \(Y\) on all the finite meets of this family. Translate its output coordinate by XOR with the characteristic function of \(H\) to get a condition in the factor for \(Z\). Each stronger basic pulls back by the same translation. Its realization below any finite meet for \(Y\) forces the requested basic for \(Z\), since that meet forces the same difference \(H\). The two product presentations have full support, so this proves the common-projection inequalities and precaliber for \(Z\). Finite range on the preassigned compact sets can therefore occur even for a quotient with precaliber.

