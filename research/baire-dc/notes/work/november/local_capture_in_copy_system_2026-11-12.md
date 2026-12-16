# Local sweet capture in the system of independent copies

12 November 2026. The full local-capture assertion for the omega-two construction remains unproved. This note proves the full-UM successor closure, records the exact coordinate structure of the construction, and gives a counterexample to a stronger mixed-embedding lemma which would otherwise appear to settle the issue.

Fix a chronological base A. Work in its generic extension when discussing relative forcing. Say that a ccc forcing P has the local-capture property when every countable set of Boolean values is contained in a complete subalgebra S admitting a classically sweet forcing presentation, and S forces every finite power of P/S ccc. The relative version applies this definition to B/A in the A-extension. A specified coherent family of sweet presentations is additional data when taking countable limits. Sweetness of a complete algebra below always means existence of such a presentation; it does not prescribe equivalence relations on all its positive Boolean elements.

## Full UM successors preserve local capture

Suppose P has local capture, and let Q=P*UM_full. Then Q has local capture.

For a countable target family of Boolean values of Q, choose countable antichains of normalized conditions representing them. Such a condition has an initial Boolean value p, a finite freezing height, and a P-name for a compact nowhere-dense side tree. Choose countable deciding antichains for every bit of every tree name. Collect all their Boolean coefficients and the initial p's. This is a countable set of P-values. Choose a complete sweet S containing it and satisfying the finite-power quotient requirement.

The same normalized conditions are in the canonical complete subforcing

    T = S*UM_full(S).

The terminal generic tree is retained in this inclusion. Completeness follows from the old/full UM theorem in the actual S and P predecessor models, preserving the maximal antichains belonging to the smaller predecessor model. It makes the represented target Boolean values belong to T. Classical sweetness of T follows from sweetness preservation under full UM.

After S let R=P/S. Every finite power of R is ccc. The shared-terminal theorem in shared_um_products.md applied to finitely many copies of R states that the old UM factor forces every finite power of

    (R*UM_full)/UM_old

ccc. This is precisely Q/T with its specified inclusion. Thus T is the required core. The argument applies verbatim in the A-extension to prove relative successor closure.

Local capture for a family already contained in an earlier stage also persists through a Knaster tail. If S forces every finite power of P/S ccc and P forces R Knaster, then S forces every finite power of (P*R)/S ccc. In the S-extension, its k-th power first forces with (P/S)^k. This is ccc. Each of the k fixed evaluated R's remains Knaster after the other k-1 prefix coordinates, because those together form a ccc extension of its own prefix model. Their finite product is Knaster. The full product is therefore ccc. This proves the assertion without assuming that P/S itself is Knaster.

Consequently, at a limit of uncountable cofinality where every countable target family is bounded in an earlier stage and every later tail is Knaster, local capture follows from earlier local capture. At countable-cofinality limits, capture of a new countable family still requires a coherent countable system of sweet cores. The existence of unrelated cores at individual earlier stages does not establish that coherence.

## Absolute capture through the first uncountable stage

In the concrete construction from homogeneity_extension_2026-11-12.md, B_alpha admits a classically sweet presentation for every alpha<omega_1. This needs the prescribed-model extension theorem, not just sweetness of individual finite amalgams. The following source-level check supplies it.

Shelah's Definition 7.9(2) gives the strong extension relation for sweetness models: the forcing inclusion is complete, the old equivalence relations are retained, no new points enter an old equivalence class, and the old distinguished dense set is downward closed inside the new one. Claim 7.10(2) gives an upper-bound sweetness model for a countable increasing chain. Claim 7.11 extends a given model through full UM. Claim 7.12 extends the given model on P_1 through P_1*_(P_0)P_2 whenever P_2 is sweet and P_0 embeds completely into both completions. It imposes no sweet presentation on P_0 and no matching of presentations along P_0. [Shelah, Definitions 7.9 and Claims 7.10–7.12, printed pp.40–42](https://shelah.logic.at/files/95333/176.pdf#page=40)

Roslanowski and Shelah restate the strong relation in Definition 4.1.4(1) and give a stronger two-input extension version in Theorem 4.1.5(1). Only the one-sided version just cited is needed here. [Roslanowski–Shelah, p.641](https://shelah.logic.at/files/95909/672.pdf#page=59)

Maintain a sweetness model M_alpha on a forcing P_alpha, together with a coherent identification RO(P_alpha)=B_alpha. At a countable successor, first apply Claim 7.11. For countable alpha the acting group Gamma_alpha and the new label set alpha+1 are countable, so the coset tree has countably many vertices. Enumerate its vertices with every parent earlier than its child. When attaching a new vertex, use the already constructed aggregate as P_1. Use a transported sweet presentation of the new copy of Q_alpha as P_2. The edge algebra is an arbitrary complete subalgebra of both completions, even when its embedding has been twisted by an old automorphism. Claim 7.12 extends the aggregate's specified model. Repeating this produces an increasing countable sequence of sweetness models; Claim 7.10(2) supplies its union. Its completion is the intended countable tree amalgam because finite connected subtrees are cofinal among finite normal forms.

At a countable chronological limit lambda, take the union of the already increasing presentations. Equivalently use a cofinal omega-sequence when lambda has no largest predecessor. Claim 7.10(2) again supplies a sweet model extending all earlier ones. Its completion is B_lambda: the union of the presented forcings is dense in the union of their Boolean completions, and B_lambda was defined as the completion of that direct limit. Thus the induction preserves the required model inclusions, rather than choosing unrelated witnesses after each completion.

The installed group need not preserve any chosen sweetness model. Its actions live on the Boolean completions. A vertex copy receives a transported witness when it is attached; Claim 7.12 asks only that this witness exist. The aggregate witness extends the earlier chronological witness, with no demand that it be invariant under the coset-tree action or agree with another witness on an edge. All group actions and all Boolean embeddings therefore remain those of the original construction. This use of presentations also avoids treating distinct amalgam conditions with the same Boolean value as identical members of a sweetness model.

Every countable family of Boolean values in B_(omega_1) is contained in some B_delta with delta<omega_1. Ccc expresses each Boolean value by a countable antichain of bounded finite normal forms, and regularity of omega_1 bounds the union of their stages. The quotient B_(omega_1)/B_delta is Knaster. Hence B_(omega_1) has absolute local capture with even Knaster remainders for these cores.

The full-UM successor result just proved gives absolute local capture for

    Q_(omega_1)=B_(omega_1)*UM_full.

This assertion concerns the ground base. It does not establish classical sweet cores relative to every nontrivial B_beta. A quotient of a classically sweet algebra by an arbitrary complete subalgebra has ccc finite powers by the classical amalgamation theorem, but classical sweetness of that quotient is a separate assertion.

## The coordinate structure retained by identity-base copies

There is a canonical coordinate representation of the construction by UM nodes with predecessor memories. A full UM successor adds a new node whose memory is the entire earlier coordinate set. A copy step takes copies of the existing coordinate system and identifies the initial coordinate ideals representing its prescribed base algebras. Existing automorphisms act by permutations of coordinates and their memory sets. The full-UM name-transport lift fixes the newly added node and transports its earlier coordinates. The coset-tree action acts by permutation of the copied systems.

Each copied old system remains a predecessor ideal in the union. Indeed, a node identified across an edge belongs to the edge ideal. Every predecessor of that node already belongs to that ideal and is identified by the same map. Gluing introduces no additional predecessor for an old node. This also rules out a new descending dependency chain: a chain starting at a node remains inside any vertex system containing that node. At direct limits the same fact holds by induction. Thus the union dependency relation is well founded.

This representation respects the actual generic trees and all installed automorphisms. It is stronger than merely writing the Boolean algebra as an iteration of unspecified Knaster quotients.

For local capture one would like to retain a countable collection X of nodes and recompute each retained UM forcing over its retained memory. There are two further assertions to prove.

1. The resulting restricted forcing P_X is a complete subforcing of the actual system, with the same retained generic trees.
2. The complete inclusion has ccc finite powers of its remainder, and countable restrictions have coherent classical sweet presentations.

Well-foundedness of the node dependency relation alone does not prove either assertion. It also does not by itself prove that the family of finite unions and intersections of memory sets satisfies the well-foundedness hypothesis of an indexed-template theorem.

The standard simple-template formulation requires care. Its restricted iterands with a fixed memory C_x become trivial when C_x is absent from the chosen coordinate set. They do not automatically recompute full UM over the intersection with C_x. Thus that particular restriction theorem does not directly produce the proposed cores here. The Borel computation theorem still explains how countably many coordinate names can read a real once a suitable iteration has been established. [Mejia, Definition 2.7 and Theorem 3.5](https://www.kurims.kyoto-u.ac.jp/~kyodo/kokyuroku/contents/pdf/1949-06.pdf)

## Correctness does not imply the required mixed embedding

The new proof in um_preserves_correct_squares_2026-11-12.md establishes preservation of a correct square when every corner receives its own full UM successor. The following distinct mixed-embedding assertion is false without additional hypotheses.

For a correct square A<=B,C<=D, one might propose a canonical complete map

    C *_A (A*UM_full)  --->  D *_B (B*UM_full).

Take A trivial. Let C add a Cohen real x, and let D=C*UM_full add the full UM tree T over M[x]. Let B be the canonical old UM factor generated by that same T over M. The square is correct. Every old UM condition is positive above every Cohen condition, so its upper projection to C is one. This is the exact common-reduction criterion for the trivial bottom algebra.

For completeness, an old maximal UM antichain is countable, and its predensity in the full Cohen extension follows from absoluteness of the finite-front incompatibility test. Thus B really is complete in D. Correctness extends to every nonzero Boolean b in B: choose an old raw condition below b, which remains compatible in D with every Cohen stem. Hence pi_C(b)=1. The endpoint investigator independently checked these points and the following persistent-coverage argument.

Let w be the terminal UM tree in the displayed mixed construction. The source is the independent product C times UM^M. It forces x to be Cohen over M[w], hence

    x not in W(w),

where W(w) is the meager finite-modification saturation of the generic compact body.

The target has the presentation

    Cohen_x * UM_T^(M[x]) * (UM_w^(M[T]))^fixed.

Its last iterand is the fixed full-UM forcing of the intermediate T-model. The induced w is UM-generic over M[T]. The original full UM tree T covers x, so x belongs to W(T). The next UM cover W(w) contains the full interpretation of the M[T]-coded meager set W(T). These Borel inclusions persist after further forcing.

The covering assertion concerns full tree bodies: dense grafting of the compact T-body into the w-side gives its inclusion in W(w), and finite-modification invariance extends this to W(T). It is not merely coverage of points already in M[T]. Thus the target forces

    x in W(T) subset W(w).

No complete map preserving the indicated coordinates can satisfy both statements. This counterexample does not contradict preservation of full correct squares, and it does not refute the local-capture target. Its B is the terminal old UM factor inside D, not a predecessor ideal: T was formed after x. It proves that a successful memory argument must use the predecessor-ideal structure, in addition to correctness.

A simpler instance also identifies an error in an older campaign note. For H=UM^M and an independent Cohen x, H times Cohen cannot embed canonically into Cohen*UM_full while preserving x and the whole H-tree. The product makes x avoid its tree's meager cover, and the recomputed iteration makes that tree cover x. The first proof in independent_gaps_and_fresh_endpoints.md is now marked withdrawn. Its quotient conclusion remains unproved. The planar-section method, bounded-head comparison, and the full-head encoded endpoints use different embeddings and do not make this invalid promotion.

## Remaining local-capture obligation

The unresolved successor is the general identity-base coset tree after its vertices have ceased to be globally sweet. A countable set of finite normal forms selects countably many vertex pieces, but their incident edges can be large chronological bases and moved images of such bases. Replacing each piece by an unrelated sweet core does not control the edge intersections. The desired proof must choose compatible restrictions of the actual predecessor memories and establish their complete inclusions and joint remainder condition.

The full-UM successor closure above isolates this obligation at the copy operation. The coordinate-ideal structure rules out the explicit mixed-square counterexample, and the finite-front correctness theorem provides a necessary input. A proof that these inputs yield the required memory restrictions has not yet been completed.
