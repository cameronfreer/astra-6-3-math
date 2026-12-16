# Countable support for changing bases in free amalgamations

December 2, 2026

Work in a ground model \(W\). Write \(P*_H S\) for the Boolean completion of the amalgam which, over \(H\), takes the product of the two fixed quotients. All inclusions below are complete embeddings of Boolean algebras. A sweet algebra has a dense presentation with classical sweetness in \(W\). Write \(\pi_A(p)\) for the least element of \(A\) above \(p\). An ordinal end stage always uses finite support.

## 1. The construction and its preservation theorem

Start with the trivial algebra. At step \(i\) choose in \(W\) a sweet algebra \(S_i\), a complete subalgebra \(H_i\) of it, and a specified copy of \(H_i\) in \(P_i\). Put
\[
P_{i+1}=P_i*_{H_i} S_i .
\]
One may use any countably completely generated \(H_i\). More generally the construction accepts any \(H_i\) whose image lies in a countable selected subconstruction of \(P_i\). Here and below, countable refers to the number of coordinates in the selection. One selected algebra can have an uncountable dense set. Assign to coordinate \(i\) a countable set of earlier coordinates containing the support of its attaching map, closed under the earlier assignments. A selection \(J\) is closed if it contains the assignments of all its members. Along a closed selection construct the same amalgams at the retained stages, with the same incoming algebras and roots. Write \(C_\beta(J)\) for the selected algebra at \(\beta\).

**Theorem.** For every end stage \(\delta\) the following assertions hold.

1. \(P_\delta\) is ccc. The algebras \(C_\delta(J)\) for countable closed \(J\) are sweet complete subalgebras. They contain every countable collection of Boolean values in \(P_\delta\), in the sense that one such algebra contains the whole collection.
2. Suppose \(F_j\subseteq P_\delta\) for \(j<m<\omega\), each \(F_j\) contained in a countable selected algebra. Let \(T_j\) be sweet with a specified complete copy of \(F_j\). Then the forcing
\[
P_\delta*\prod_{j<m}(T_j/G_{F_j})
\]
is ccc. In this display the product is the independent product of the fixed quotients in the \(P_\delta\)-extension. The roots may differ and may intersect. The statement allows the entire selected algebra as a root.
3. If the incoming algebras have density at most \(\lambda\), where \(\lambda^{\aleph_0}=\lambda\), all countable selected algebras have size at most \(\lambda\). The number of coordinates of the entire construction can be arbitrarily large.

### Selected algebras and projections

We use the following square for one fixed closed \(J\). For \(\beta\le\gamma\) and \(p\in P_\beta\), the projections satisfy
\[
\pi^{P_\gamma}_{C_\gamma(J)}(p)=\pi^{P_\beta}_{C_\beta(J)}(p).
\tag{1}
\]
The equality uses the selected embeddings. At an omitted successor the selected algebra is constant. At a retained \(i\), the inclusion \(H_i\subseteq C_i\) gives
\[
C_{i+1}=C_i*_{H_i}S_i,\qquad
P_{i+1}=P_i*_{C_i}C_{i+1}.
\tag{2}
\]
Over \(H_i\) both descriptions use the fixed quotient \(S_i/G_{H_i}\). The free amalgam gives (1) at once: a new restriction on the selected side is compatible with \(p\) precisely when its projection to \(C_i\) is compatible with \(\pi_{C_i}(p)\).

For a limit \(\mu\), every raw condition of \(P_\mu\) already lies in some \(P_\beta\), and the same holds for selected conditions. A raw \(p\in P_\beta\) has reduction \(c=\pi_{C_\beta}(p)\) to the full selected limit. Indeed each raw selected test below \(c\) belongs to a bounded stage, where the preceding equalities give compatibility. Incompatibility among selected raw conditions is also decided at a bounded stage. This proves regularity at the limit. It proves (1) there first on raw conditions, and then on Boolean values by taking joins. The same proof shows \(C_\beta(J)\subseteq C_\beta(K)\) when \(J\subseteq K\) are closed selections. A countable closed selection takes only countably many nontrivial steps. Classical sweetness follows by the sweet amalgamation and countable direct-limit theorems, Sh:176, 7.12 and 7.10, retaining the compatible presentations at successive embeddings. For the size assertion, the countable selection uses at most \(\lambda\) many finite raw conditions. In a ccc forcing each Boolean value is a countable join of those conditions.

At a ccc stage any countable family of Boolean coefficients has countably many antichains of raw conditions representing it. A raw quotient condition can use a ground element of its incoming \(S_i\): strengthen the earlier part to decide the name. Iterating this gives finite ground labels for dense raw conditions. Take the union of the coordinate supports and close under the already assigned countable memories, in countably many steps. The resulting selected algebra contains every chosen coefficient. When \(H_i\) is countably completely generated, apply this to the images of a sequence of complete generators. Their complete closure gives the required copy of all of \(H_i\). For an already supported larger \(H_i\) use its specified selection. Unions of countably many countable closed selections are countable and closed.

### Joint chain condition

Prove the chain condition and the finite test assertion together by induction. The assertion for a single test at \(i\) gives ccc for \(P_{i+1}\). The usual finite-support ccc iteration theorem handles limit stages of \(P\), since each proper successor is ccc and the stages embed completely. This establishes the countable capture just used at the new stage.

For a finite test at \(\delta\), put the supports of all \(F_j\) in one countable closed \(J\), and write \(C_\beta=C_\beta(J)\). Over \(C_\delta\) attach the finitely many \(T_j\) in succession, each over \(F_j\), to form \(T^*\). This is sweet by classical sweet amalgamation. The requested test is \(P_\delta*_{C_\delta}T^*\). For \(\delta=i+1\), include \(i\) and its memory in \(J\). By (2) the test is \(P_i*_{C_i}T^*\). The inductive assertion at \(i\) applies, since \(C_i\) itself is supported. At stage zero use sweetness of the finite amalgam.

For limit \(\delta\) consider, for \(\beta\le\delta\),
\[
R_\beta=P_\beta*_{C_\beta}T^* .
\]
For every \(\beta<\delta\), \(R_\beta\) is ccc by the inductive test. At a retained successor \(R_{\beta+1}=R_\beta\), by (2). At an omitted one \(R_{\beta+1}=R_\beta*_{H_\beta}S_\beta\). Here \(H_\beta\) maps through \(P_\beta\); associativity follows by commuting the two fixed quotient factors over \(P_\beta\). Both descriptions give complete embeddings of the earlier \(R_\beta\).

At any limit \(\mu\le\delta\) the union of the earlier \(R_\beta\) is dense. In a pair \((p,t)\) on the two sides of the amalgam, refine \(p\) to a raw condition of bounded support while preserving compatibility with \(t\). Such a refinement exists by intersecting \(p\) with \(\pi_{C_\mu}^{T^*}(t)\), taking a raw stronger condition, and retaining \(t\). For raw \(p\in P_\beta\), (1) implies that its compatibility with \(t\) over \(C_\mu\) is equivalent to compatibility over \(C_\beta\). The same projection test proves that the earlier orders embed regularly at \(\mu\), or equivalently identifies the union with the finite-support limit of the successor descriptions. In more detail, represent the earlier amalgam by pairs whose base is already aligned, and move a later positive pair to a bounded stage as above. A bounded stage supplies a reduction to any earlier stage, by the established complete successor embeddings there. Every bounded refinement of that reduction remains compatible with the pair in the final amalgam: a common extension at their common bounded stage stays positive by (1). This also preserves incompatibility: a later compatible pair would have a common refinement at a bounded stage. Thus the direct-limit description and the Boolean completion agree. The resulting finite-support iteration begins with \(T^*\). Its proper successor quotients are forced ccc because each proper \(R_{\beta+1}\) is ccc. The finite-support ccc theorem gives ccc at \(\delta\). This proves the theorem.

A set-sized family of supported tests also has ccc finite-support product over \(W[G_{P_\delta}]\). Apply the finite test in \(W\) at each finite set of indices. A delta system of finite conditions reduces any proposed uncountable antichain in the product to its common finite root.

## 2. A tail with full Universal Meager stages

Write \(P=P_\delta\). The designated-factor fan applies over \(P\) to all its supported roots at once. Fix a size bound \(\lambda=\lambda^{\aleph_0}\) for the selected algebras and for the catalogue of sweet extensions. In \(W[G_P]\), alternate full Universal Meager stages with cofinal repetitions of each fixed quotient \(S/G_F\), where \(F\) is supported in \(P\) and \(S\) is an eligible \(W\)-sweet algebra extending \(F\). Use canonical representatives of the small marked algebras in \(W\). Take regular final cofinality \(\kappa>\omega_1\) and enough slots for the catalogue.

At each tail stage maintain ccc after product with any additional finite list of the fixed quotients. The theorem starts the induction. At a fixed-quotient successor append its factor to the list at the predecessor. At a Universal Meager successor, the full forcing as computed over the chronological predecessor has its countable centered cover there. It remains centered by that cover after forcing with the finite test product. Commuting the fixed product past this fixed set of Universal Meager conditions gives ccc. At a limit first force with the fixed product and use finite support on the chronological coordinates. The bounded stages keep their antichains countable by the inductive product assertion. The finite-support ccc proof applies in this extension.

For countable capture in the entire tail, take the countably many selected tail coordinates, the roots of their fixed quotients, and the earlier \(P\)-coefficients of all deciding antichains and selected names. Ccc provides countable ground covers for countable sets of indices. During the recursive extraction include the supports of any newly exposed predecessor names. Each countably supported \(F\) comes with its whole closed selection, even when \(F\) has no countable family of complete generators. One countable closed union \(J\) in the initial construction captures all of this information. Start the small construction with \(C_\delta(J)\). At a retained quotient stage attach \(S\) by a sweet amalgam over its actual \(F\). At a retained full Universal Meager stage use Universal Meager as computed in the selected predecessor. Regularity of that restricted iterand uses the old-countable-antichain absoluteness for Universal Meager from the designated-factor fan proof. This yields a \(W\)-sweet small capture with the marks used in that proof. Relative cylinder extraction factors the marked reader, and a cofinal catalogue repetition replays its witness over the actual base.

Consequently the fan proof gives \(\Sigma^1_3\) Baire property for all parameters in \(W[G_P]\), and for parameters in \(W[G_F][c]\) whenever \(F\) is supported and \(c\) is Cohen over \(W[G_F]\) in the final model. It also gives \(\operatorname{add}(\mathcal M)>\omega_1\) by use of full Universal Meager at cofinally many chronological stages. See the companion notes *Relative cylinder certificates* and *A fan over a designated ground factor* for the marked-reader and open-rule arguments. This construction allows unboundedly many changes of base before the fan starts. A real in the tail can dominate all \(W[G_P]\)-functions. Such a real belongs to none of the displayed parameter extensions: one Cohen forcing adds no dominating real over its own ground. The theorem leaves its \(\Sigma^1_3\) sets open.

## 3. What a genuine full successor preserves

Suppose \(P\) satisfies the finite sweet test assertion for a family of old roots. Let \(P'=P*\dot U\), where \(U\) as computed over \(W[G_P]\) stays ccc in every ccc extension of that model. Full Universal Meager qualifies by its countable centered cover. Suppose \(H'_j\subseteq P'\) extend old supported \(H_j\subseteq P\), for \(j<m<\omega\), and \(H_j\) forces \(H'_j/G_{H_j}\) to be Cohen. Then \(P'\) satisfies the joint finite sweet test for these new \(H'_j\). Each individual relative Cohen mark can be any such mark in \(P'\).

Indeed, given sweet \(T_j\supseteq H'_j\), use relative cylinder extraction to embed \(T_j\) over \(H'_j\) into \(H'_j*_{H_j}S_j\) with \(S_j\) globally sweet. In the \(H'_j\)-extension this gives a regular embedding of the quotient into \(S_j/G_{H_j}\). It remains regular as a map of the fixed dense orders in \(W[G_{P'}]\): regularity can be witnessed pointwise by reductions, and incompatibility and the order on the fixed orders stay unchanged. Finite products preserve these regular embeddings. On the target side first force over \(P\) with the old tests \(S_j/G_{H_j}\). This is ccc by hypothesis. The fixed \(U\) from the \(P\)-extension is still ccc after that product. Equivalently \(P'\) followed by the product of the fixed old tests is ccc. Its regular subforcing gives the required new test. No independence among different \(H'_j\) is used.

## 4. Two limitations on iteration by free amalgams

Suppose the free construction starts with \(\omega_1\) independent Cohen coordinates. Its initial family of Cohen reals is a Luzin set at the end of the free construction, before the full fan. To see this, put the code of any final Borel meager set in one selected algebra \(C_\delta(J)\). If \(\xi\) among the initial coordinates lies outside \(J\), include it in the selection. By induction the algebra on \(J\cup\{\xi\}\) factors as \(C_\delta(J)\times\mathbb C_\xi\). The new coordinate had empty memory, and at a later retained coordinate the attaching root is already in the \(J\)-part. Successive product amalgams commute with the untouched factor. Finite-support limits preserve this factorization. The \(\xi\)-th Cohen real therefore avoids the given meager set. Only countably many members of the family can belong to it. This Luzin set implies \(\operatorname{add}(\mathcal M)=\omega_1\) in this example. Closing initial cardinal arithmetic by preliminary countably closed forcing does not turn all of this Cohen family into one countably supported subconstruction.

Finally let \(C\) be one selected ground algebra and let \(P=C\times\mathbb C_d\). The putative exact square identifying \(P*_{C}(C*{\rm UM}^{W[G_C]})\) with \(P*{\rm UM}^{W[G_P]}\), preserving both original factors and the same Universal Meager generic, already fails here. In the free amalgam \(d\) is Cohen over the selected Universal Meager extension, so it avoids the meager set coded by the closed set of the generic tree and its countable rational translates. In the full chronological extension the corresponding meager set covers the old real \(d\). This comparison identifies where a new preservation argument is needed for arbitrary dominating roots at late stages. It gives no antichain in a mixed quotient.
