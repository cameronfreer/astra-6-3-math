# Fresh referee report on the transfer to Baire property and dependent choice

I examined the 42,949-byte version of [the manuscript](../outputs/twin_coordinates_and_causal_automorphisms_2026-12-11.md), SHA-256 `90A11996F0316139CEB5A5FA6AE6F9FBF0D06B65FF28EB175BA931610ED05272`. The target statements are [Judah and Shelah, Theorems 1.1 and 1.2, p. 437](https://shelah.logic.at/files/94693/446.pdf#page=3).

**Verdict.** I found no fatal flaw in §§7–8. The argument below proves the transfer conditional on the stated chain condition and the specific complete embeddings and lifts of §§1–2. I also tested several possible failures in the proof of the chain condition. Those checks are recorded separately at the end. They are a referee assessment, with no claim of formal verification.

## 1. The exact hypotheses used in §7

Let \(B\) be the completion of the final bounded union. The argument uses four properties.

1. The canonical stage embeddings are unital and complete, \(B\) is ccc, and the construction has cofinality greater than \(\omega_1\).
2. At cofinally many stages \(i\), **every ordered pair** of complete embeddings \(j_0,j_1\) of \(H=B_\beta\otimes\mathbb C\) into \(B_i\) that agree with the canonical embedding of \(B_\beta\) can occur on a single edge. This includes \(j_0=j_1\).
3. A translation taking the root to that edge's other endpoint and acting by the identity in local coordinates extends to an automorphism of \(B\).
4. Arbitrarily late stages supply a finite-support product of full UM forcings with at least countably many slots. The product is computed in its immediate predecessor model.

For (2), take \(k=l=1\) in §2, with the root endpoint \(j_1\) and the other endpoint \(j_0\). For (3), left multiplication in the specified Cayley tree preserves the oriented labels. The translation has the singleton exceptional rank set \(\{i\}\). In each future tree lift, the rule \(k\mapsto gk\) bijects the near types and leaves the other endpoint unchanged. The far components can be matched by their internal labels since deleting one edge leaves \(\kappa\) neighbors of each type. The UM lifts transport names. At each later limit the coherent maps on the dense bounded union extend to the completion, with threshold \(i+1\) for preservation of prefixes. Thus the exceptional rank bound does permit the translation needed here.

By (1), a countable antichain of bounded refinements has join any given Boolean element, and the antichain fits into one stage. For a name for an \(\omega_1\)-sequence of ordinals one needs at most \(\omega_1\) such refinements altogether, by taking a countable deciding antichain at every index. If a name is only locally forced to have the required type, totalize it off a true condition. This also bounds names for reals. For an embedding \(j:H\to B\) fixing \(B_\beta\), bound the countably many \(j(1\times[s])\) together with the stage \(\beta\). The entire image lies there because the rectangles are dense and their images are meets of those generators with elements of \(B_\beta\). Arbitrary joins of elements of a complete stage are the same in the stage and in \(B\). This gives the bounded image without bounding the cardinality of \(H\).

## 2. Projection and transfer of Boolean truth

Fix a formula \(\varphi\) and a \(B_\beta\)-name \(\vec a\) for its auxiliary parameters. For every ground embedding \(j\) as above put \(b_j=\|\varphi(\vec a,j(\dot z))\|_B\). For a particular pair, first compute these two values in the **final** forcing. Then choose the common pre-tree stage \(i\) containing both ranges and both values. For \(b\in B_i\) the projection to \(H\) is
\[
 \pi_H^j(b)=\bigwedge\{t\in H\mid b\le j(t)\}.
\]
The set on the right is identical in the calculation using \(B_i\) and in the calculation using \(B\). There is no requirement that the truth of \(\varphi\) be preserved between intermediate and final extensions.

Write \(e_r,e_v\) for the root and neighbor inclusions into \(B\). For the translation \(g\) in item 3 one has \(g e_r=e_v\) on \(B_i\) and \(e_v j_0=e_r j_1\). In particular \(g\) fixes the canonical \(B_\beta\) pointwise. Its action on a \(B_\beta\)-name fixes that name by induction on rank. Boolean truth is equivariant under \(g\), so \(g(b_{j_0})=b_{j_1}\), identifying the root with the predecessor. The finite edge test from §1 and completeness of all the further embeddings give
\[
 0=e_v(b_{j_0})\wedge e_r(\neg b_{j_1})
 \quad\Longrightarrow\quad
 \pi_H^{j_0}(b_{j_0})\wedge \pi_H^{j_1}(\neg b_{j_1})=0.
\]
For a repeated embedding \(j\), the two projected values are disjoint and cover one. Thus \(b_j\le j(\pi_H^j b_j)\le b_j\), where the second inequality follows by projecting the complement. Now put \(u_j=j^{-1}b_j\). For distinct embeddings the displayed argument gives \(u_{j_0}\le u_{j_1}\) and reversing the order gives equality. The use of the repeated edge is essential since upper projection in general does not commute with complementation.

## 3. Every relevant Cohen input is obtained from a ground embedding

Let \(G\) be final generic, \(G_\beta\) its prefix, and \(z\in W[G]\) Cohen over \(W[G_\beta]\). Choose a stage containing a name \(\dot x\) for \(z\), with the stage at least \(\beta\). Use the ground set of all nice \(B_\beta\)-names for subsets of \(2^{<\omega}\). Test whether each evaluation which is dense open is met by an initial segment of \(\dot x\). This test has the same truth already in the indicated stage extension. The matrices of membership in each such subset are ground sets, their evaluations use only \(G_\beta\), and the tests on finite strings are absolute. Thus some true stage condition \(p\) forces this test and that \(\dot x\) is a binary real. It continues to force both facts in the final algebra.

At a later UM product, take one slot for \(e\) and countably many disjoint other slots for \(d\). Each bit uses membership of the node \(\langle0\rangle\) in the frozen union. A height-one singleton branch through either first digit realizes the desired bit. Every condition in the product can be strengthened to decide the bits on the finitely many relevant slots in its support, then to decide a prefix through the largest of these indices. Every further prefix extension can be imposed on untouched slots. Hence \(d\) is forced Cohen over the predecessor. In addition, for each digit \(q\) and string \(s\), the event \(e=q,\ s\subset d\) has predecessor upper projection one. Disjoint slots give this last fact even when the target condition in the predecessor is arbitrarily small.

For each \(\epsilon\in2\) form the ground name \(\dot y_\epsilon\) which equals \(\dot x\) on \(p\wedge[e=\epsilon]\) and \(d\) off this Boolean value. Each \(\dot y_\epsilon\) is forced Cohen over the prefix, globally. The prefix generic paired with it is forced generic for the product completion \(H\) over \(W\). Denote this induced generic by \(\dot F_\epsilon\). The ground map
\[
 j_\epsilon(t)=\|\check t\in\dot F_\epsilon\|_B
\]
is unital, preserves complements and fixes \(B_\beta\) in the specified sense. For every ground family \(S\subseteq H\), below \(\bigvee S\) the refinements of members of \(S\) are dense. Genericity gives \(j_\epsilon(\bigvee S)=\bigvee j_\epsilon[S]\). For every positive rectangle,
\[
 j_\epsilon(a\times[s])\ \ge\
 a\wedge[e\ne\epsilon]\wedge[s\subset d]\ >0.
\]
Density of rectangles now implies injectivity on \(H\). In the actual extension take \(\epsilon=e[G]\). This selects one of two ground maps and realizes \(z\), even when \(p\) restricted \(z\) to a proper cylinder. In particular the construction supplies embeddings for the preceding section. The simpler choice of \(d\) alone also gives at least one.

## 4. From Cohen agreement to the Baire property

For the common \(u\in H\) let the prefix model code the open union of the cylinders \([s]\) for which some \(a\in G_\beta\) has \(a\times[s]\le u\). This is an open **code** whose interpretation includes later reals. For every Cohen \(z\) over the prefix, the product filter contains \(u\) exactly when some such rectangle belongs to it, by the dense set deciding \(u\) by rectangles. Section 3 supplies an embedding realizing this very \(z\), so \(z\) belongs to the open interpretation exactly when the final \(\varphi(\vec a,z)\) holds.

A later full UM slot suffices for all exceptions. For a predecessor pruned closed nowhere dense code \(C\) and condition \((l,T)\), choose an occupied node \(s\) at height \(l\). For each occupied node \(t\) of \(C\) at that height, flip the first \(l\) bits by \(s\mathbin{\mathrm{xor}}t\) on the piece through \(t\). Adjoining these finitely many translated closed trees keeps the frozen truncation through \(l\) and preserves nowhere density. The condition ensures inclusion of the translated trees in the frozen union, since the generic freezes arbitrarily high levels. This is inclusion of trees on finite strings, hence covers branches added later. For any given string one can freeze a missing extension, so the frozen union itself remains nowhere dense. Its countably many finite flips cover the interpretations of all the predecessor closed nowhere dense codes. Complements of dense open sets of Cohen conditions have exactly such codes. Consequently the error is meager. No identification of the set of old branches with all branches in later extensions is used.

The same argument applies to the closed covers of an \(\omega_1\)-family of meager sets in the final ZFC model. Choose the covers there, code the \(\omega_1\times\omega\) many trees by one subset of \(\omega_1\), and bound that code at a stage. The finite-string tests for prunedness and nowhere density are absolute. The separate assertion about arbitrary meager Borel codes is dispensable. To retain it, note that emptiness of the Borel difference from a chosen closed-union cover is absolute by well-foundedness of a tree representing its analytic projection.

For definability the proof gives every fixed formula. A uniform first-order version can use satisfaction in \(V_\theta\) with \(\theta\) included as an ordinal parameter. Reflection for each fixed defining formula puts its truth on all reals, with the prescribed parameters, into such a rank. The projective application already has a single formula using satisfaction for the set structure of second-order arithmetic with full real sort. Passing to the line uses the usual definable homeomorphism between dense \(G_\delta\) subspaces of the line and Cantor space. Relative nowhere dense sets there have nowhere dense ambient closures.

## 5. The inner model and the length of dependent choice

Take \(D=\mathcal P(\omega_1)^V\) and specify \(K_0=\operatorname{TC}(\{D\})=D\cup\{D\}\). The equality holds because every ordinal below \(\omega_1\) belongs to \(D\). Use definable subsets at successors and unions at limits. This is the standard construction of the ZF inner model \(K=L(D)\) over a transitive set. Every real belongs to \(K\). Each countable ordinal of \(V\) has a real code for a well-order whose collapse in \(K\) is the same ordinal. Conversely \(\omega_1^V\) remains uncountable in \(K\). Thus \(D=\mathcal P(\omega_1)^K\), and regularity of \(\omega_1\) in \(V\) rules out any short cofinal map in \(K\).

The levels calculated in \(K\) and \(V\) agree by induction, since satisfaction for the same set structure is absolute. Each member of a level has a finite definition tree. At a successor take the formula and one finite tree for each of its finitely many parameters, which needs only finite choice. At a limit use an earlier level. The leaves are \(D\) itself or elements of \(D\). The tree shape, formula indices and level indices can all be coded by ordinals, and finitely many subset parameters can be packed into a single element of \(D\). The base \(D\) is definable in \(V\). Evaluating such trees uses one formula with satisfaction for the indicated set levels. The preceding Baire-property argument therefore applies to every set of reals in \(K\). The open code and countable sequence of closed error codes can be packed into a real of \(K\). Inclusion of the error follows pointwise in \(K\) because the reals and all these codes are shared.

For \(X\in K\) nonempty, bound \(X\)'s members in one level and in \(K\) well-order the possible finite trees of ordinal and formula labels below that bound. One can order finite strings by length and then lexicographically. For an ordinal \(\gamma\), the resulting evaluation gives a surjection \(f:\gamma\times D\to X\) in \(K\), sending invalid codes to one fixed \(x_0\in X\). This construction requires no well-order of \(D\) in \(K\).

Let \(R\in K\) be a serial rule on histories from \(X\) of lengths below \(\omega_1\), as computed in \(K\). In \(V\), whenever the current history is \(h\), compute
\[
 \rho(h)=\min\{\rho<\gamma\mid
                 \exists d\in D\ R(h,f(\rho,d))\}.
\]
Choose a witnessing \(d_\xi\) using a fixed well-order of \(D\) **in \(V\)** and play \(f(\rho(h),d_\xi)\). One may give this recursion a default value for empty searches. Inductively, for every \(\lambda\le\omega_1\), the sequence \((d_\xi)_{\xi<\lambda}\) is coded by one element of \(D\) using a common pairing of \(\omega_1^2\) into \(\omega_1\) and the length \(\lambda\). From that code, \(K\) recovers the play of length \(\lambda\) by recursion using \(f,R,\rho\). All searches use the same sets \(\gamma,D,f,R\) in both models. At each earlier step the reconstructed history agrees, so the least ordinal and the answer agree. At a limit all initial segments agree, giving the same history there. The next search is nonempty whenever \(\lambda<\omega_1\) by seriality in \(K\). This proves by induction that the default is never used and puts the full play in \(K\). No closure of \(K\) under arbitrary \(\omega_1\)-sequences of ordinals in \(V\) is assumed.

For a definable globally serial rule in \(K\), at each step of an increasing rank sequence of length \(\omega_1\) bound the least possible reply ranks for the set of histories with entries in the preceding rank. Replacement supplies that bound. At the supremum, every countable history of entries in the resulting rank is bounded at an earlier step by regularity of \(\omega_1\) in \(K\). Restrict the rule to that rank and apply the set argument. This yields the full history-dependent form of \(\mathrm{DC}_{\omega_1}\).

The two consistency implications use the interpretation in \(L\) of ZFC over ZF, the set-forcing theorem, and the interpretation in \(K\) for the first target. The argument for definability can use the fixed evaluation formulas above throughout. It does not require deriving the existence of a transitive set model from consistency.

## 6. Stress tests on the chain condition

* **Noncanonical charts.** At a limit in \(M\), a conjugating map in \(M\) has a threshold and a countable exception set in \(M\). Below the threshold use the induction at that threshold. Above it, an intermediate tree rank outside \(M\) cannot be exceptional, so its root is fixed by a presentation of the restriction. This allows the induction on restrictions even at those intermediate ranks. At tree ranks in \(M\) the action on each \(M\)-vertex is in \(M\) for a presentation in \(M\). Thus the normalization needed for conjugated charts survives the limit.
* **Location of an entire sequence.** At an \(N\)-edge the assertion that the transported sequence lives in the shared prefix extension follows from (2) for the chart \(k\), not merely from each entry being ground. Goodness there is absolute using the ground matrices of §4. The sequence can therefore be extended inside the far vertex model after changing chart by \(l\). At the top, prescribing larger finite subtrees of \(N\)-vertices eventually recovers every chart restriction. A finite change by ground entries belongs to the same intermediate model. This avoids assuming that a countable list of generically chosen actions belongs to the ground.
* **Full UM.** For \(T_n\to T\), any branch through \(K'\cup\bigcup_{n\ge N}T_n\) that uses unbounded indices on longer and longer initial segments belongs to \([T]\). A branch using bounded indices lies in one of the finitely many relevant trees or in \([K']\). In the predecessor model the closed body is therefore meager and hence nowhere dense by the Baire theorem. The presence of the whole sequence in that model is essential. The proof uses convergence through each finite height and permits increasing the cutoff \(N\) below any strengthening.
* **Fresh offshoots.** A finite demand with projection \(c\) to \(v\) can be copied at a neighbor disjoint from the finite subtree of any test below \(e_v(c)\). The test has nonzero projection at \(v\) below \(c\), so adjoining the demand remains positive. This proves the required ground join equality. Finite choices of ground demands after observing the generic are still ground data. No ccc of the candidate tree successor enters that step.
* **Limit and first failure.** For a limit \(\alpha\in N\) with \(\delta=\sup(N\cap\alpha)<\alpha\), the proof has to cover all ranks in \(M\cap[\delta,\alpha)\). At a fixed such successor, the projection of the true finite meet is a member of \(M\), as finite subsets of \(M\) belong to \(M\). Previous truth transfer therefore eventually gives (3) for its image. At a limit, a true bounded refinement in \(M\) is justified by prior ccc. A first failure at a limit is independently excluded by the projected countable subfamily in §6. At a first failing tree successor only raw fixation is required. I did not find an appeal to ccc of that successor in these steps.

The most useful editorial changes would be to include the explicit homomorphism calculation, state the exact initial level of \(L(D)\), and distinguish the fixed-formula transfer from its uniform formulation by reflection. These clarifications leave the construction unchanged.
