# Planar Peano punctures · target and evidence ledger

## Scope and trust boundary

This is work toward [Protocol A, edition 2](https://github.com/elliotglazer/protocols/blob/9d4be56ed4955ad66a82db6ed1acdbaf4f4144cb/Protocol_A.md)
with a Lean supplement. Development is on the fork branch
`formalize/peano-punctures`. There is no upstream PR, tag or release.
The [new paper](manuscript/peano-punctures.pdf) targets the planar result.
The [transcription](notes/peano-notes.pdf) preserves the other arguments for reference.
Neither artifact is a claim of completed Protocol A review.

## Target PP

Source is *Punctures of Peano continua*, December 2026, Theorem 2.4 on pp. 13–14,
using §1 and Theorems 2.1–2.2 with Lemma 2.3. The supplied PDF has SHA-256
`5830df271726eef1fd853c269df1c5f3e9db57a55c5afe1b15f316fec8cc2f68`.
The original PDF remains outside the repository. Check attribution and redistribution
terms before release. The transcription at `4352760` is a reading aid.

The original target assumes a thin infinitary sentence with uncountably many
countable model types. Theorem 1 of the new manuscript at `49bd63f` explicitly
assumes the intermediate order hypothesis. For one countable pair coloring of the
interior rationals the action on the completed interval must have uncountably
many point orbits, with thinness and at most ℵ₁ orbits in each positive finite
power. At `d5ccf10` the paper proves this as the order lemma, using the
specific infinitary theorem (V) and the construction of the adjacent project.
The main statement is now unconditional. Its proof is proposed, with the review
status recorded below. The formal proof of (V) is a separate external Lean
development and was not replayed during this revision.

Construct **one** compact, connected, locally connected metrizable subspace X of the
plane of covering dimension exactly one. Require no free arcs and connected
complement in X of every finite subset, including the empty set. For every positive
integer k require both of the following quotients to have cardinality ℵ₁ and no
nonempty perfect antichain, even under CH.

* Ordered k-tuples in X, allowing repetitions, under the diagonal action of all
  self-homeomorphisms of X.
* Unordered k-element subsets of X, identified when the remaining spaces are
  homeomorphic. All homeomorphisms of the remaining spaces count.

Use injective tuples in the ambient product as codes for k-element sets. Proposition 3
also proves thinness informally on the Vietoris hyperspace using local continuous
enumerations near any set of the prescribed size. The CAT(0) construction and the negative
results are outside PP.

## Checked units

All entries below have Lean proofs. None has received outside review. Identifiers
name proof units, not review approvals. See [reproduction commands](README.md).

| ID | Supplier | What it establishes and where it is used |
| --- | --- | --- |
| E1 | [Extension](formal/PeanoPunctures/Extension.lean) | In compact Hausdorff spaces, a homeomorphism between good finite complements extends uniquely. Each puncture needs arbitrarily small neighborhoods with connected nonempty remainder. Inverse continuity excludes surviving target points as cluster values. Compactness forces the image filter into any open cover of the finite target deletion, and connectedness rules out two separated limits. Used in E2. |
| E2 | [Orbits](formal/PeanoPunctures/Orbits.lean) | Finite good sets can be checked point by point. Their complement relation is ambient set equivalence. An infinite family of inequivalent good points supplies equally many distinct complement types at size k+1 by reserving k distinct orbits for fixed deletions. Includes k = 0. Used in E4. |
| E3 | [Attachments](formal/PeanoPunctures/Attachments.lean) | In a T1 space, iterate deletion on an infinite connected piece with no local cuts. A base and any family of such sectors remain connected after every finite deletion if each seam is infinite. Used in G2. This does not assert that the union has no local cuts. |
| E4 | [Spectrum](formal/PeanoPunctures/Spectrum.lean) | Given ℵ₁ inequivalent good points and the tuple upper bound, E2 gives exact cardinality on unordered deletions. For the upper bound, choose a tuple per complement class. For thinness, any perfect antichain on injective codes would already be a tuple antichain. No measurable choice is used in the count. |
| E5 | [Square](formal/PeanoPunctures/Square.lean) | Countability and density of the interior rationals, product splitting, and both directions of the labeled-square characterization. The map need only preserve each union of lines. The comparison is part of the label. |
| E6 | [Descent](formal/PeanoPunctures/Descent.lean) | One horizontal and one vertical identification generate each product fiber. A homeomorphism preserving and reflecting both relations descends uniquely. The distinct-partner test supplies the unions of lines used in E5. |
| E7 | [Split](formal/PeanoPunctures/Split.lean) | The closed bit model is compact. Each marked fiber has two choices and every other fiber one. E6 yields the unique increasing action in Lemma 4 once the endpoint relations and labels are given. |
| E8 | [Embedding](formal/PeanoPunctures/Embedding.lean) | Uniformly summable binary terms and the projection give the normalized real coordinate. It separates all points, including the two in a marked fiber, and gives a closed embedding. |
| E9 | [Gaps](formal/PeanoPunctures/Gaps.lean) and [CantorAxis](formal/PeanoPunctures/CantorAxis.lean) | Compactness gives nearest neighbors of an omitted point. Their collapse coordinates coincide, so gaps are exactly the marked intervals. No point can be isolated, including 0 and 1. Every interval between axis points contains a gap. |
| E10 | [Rectangles](formal/PeanoPunctures/Rectangles.lean) | Coordinate crosses give a compact connected grid. Every point outside it in the unit square lies in a unique rectangle. Projecting a connected subset onto each axis prevents it from crossing a gap endpoint. |

The [audit](formal/Audit.lean) covers the main conclusions. At commit `53bef94`
the default Lake build passed and the audit reported only the three standard
Lean axioms listed in the README. No external mathematical premises are added
as axioms. At `b8c0225` the build and all 14 inspected declarations passed
with the same axiom list, including E5–E7. No external solver or numerical
computation enters the argument. The checks were repeated at `49bd63f`.
At `ab8e841` the default build and all 23 audited declarations passed with
only the same three axioms. This includes E8–E10.

## Remaining Lean work and review obligations

| ID | Obligation | Why it needs review |
| --- | --- | --- |
| M1 | From the infinitary input obtain a countable pair coloring of the ordered rationals with thinly ℵ₁ completed tuple orbits in every positive arity. | The [existing supplement](../smoothings-and-vaught/formal/README.md) covers the input sentence. The cut transfer, finite powers, incidence coding, completion and dense fibers need proofs. |
| G1 | Use the grid of E8–E10 to construct marked disks, residual carpet and null family of carpet sectors with prescribed branch numbers. | Verify disjointness, density, diameter control and accumulation on the intended sides simultaneously. |
| G2 | Prove the Peano and dimension claims, no free arcs, the hypotheses of E3, and good singleton deletions on the grid. | Check punctured neighborhoods at seam endpoints and limits of distinct sectors. Local connectedness alone does not give E1. Check the carpet facts and the countable closed sum theorem for covering dimension. |
| G3 | Recognize the grid and codes intrinsically and descend every ambient map to the labeled square. | Recover the apexes and their branch counts, and the horizontal versus vertical segments. Identify the resulting endpoint relations with E6. The quotient action is now checked in E5–E7. With M1 and G2 this should supply E2's good points. |
| G4 | Lift all required actions with finite-point control. | Audit Banakh–Repovš, Theorem 2, against Lemma 2.3, including tameness, vanishing and continuity at the boundary. Check crosscuts and uniform control in long thin rectangles separately. Nullness of the disks does not imply nullness of the rectangles. |
| D1 | Bound tuple orbits and prove thinness, then assemble PP via E3 and E4. | Give Borel records and prove countable refinement orbit by orbit. Check analyticity, category and the Mycielski argument of §1. A cardinal bound alone cannot prove thinness. |

Next formalization steps are to recognize the two segment directions on the grid,
connect their endpoint relations to E6, and extend the increasing action across
the complementary intervals. The carpet construction in G1 remains separate.

## December 17 revision

| ID | Evidence and status |
| --- | --- |
| F1a | Revisited F1 below using the adjacent manuscript at `99a2c7c7`, §§A.1–A.3 and Appendix B, and its verification claims C01–C09. The original single-branch numerical conclusion is insufficient on its own. Lemma 12 of the revised paper gives the additional argument. After the final split, each enlarged tail stabilizes to an ideal or the empty set. Finitely many merge thresholds admit one common terminal level. Matching all terminal ideals before invoking finite extension keeps the shared prefix constraints in a single embedding. Only forward images are required. The old target tail is empty whenever the enlarged source tail is eventually empty. Author-side analysis only. |
| F1b | Proposition 11 records actual lifted prefixes beyond every splitting and stopping node so that the relative order of a stopped cut and a continuing branch is retained. Analyticity of the single-branch action allows the product argument in §5. Countable refinement is used once for the simultaneous orbits and again for passing to cuts. The transfer now appears in the paper. Review of the full composition remains open. |
| S1 | The infinitary input is the [pinned proof](https://github.com/cameronfreer/vaught-conjecture-palomar/blob/032ccb7a25b0ff6227128aa0aeba549c5901ea9a/Palomar/Solution.lean) identified by the adjacent [formal interface](../smoothings-and-vaught/formal/Spectrum.lean). Its three clauses concern the same sentence. The proof of the configuration properties is the linked project argument in Appendix A. No result about simultaneous branches is imported from an unpublished companion note. |
| R2 | Paper at `d5ccf10` builds to 12 pages with pdfLaTeX and inline TikZ. Figure 1 is a schematic. The theorem uses the explicit null sequences in §3, independently of the finite spacings and example codes drawn. No PR or release is implied by a branch update. |

## Application and findings ledger for the December 16 draft

Evidence below concerns `49bd63f` with Lean sources at `b8c0225`. It records
author-side checks only. Open source checks and incomplete formalization are
different statuses. No outside reports have been received.

| ID | Location | Check and outstanding work |
| --- | --- | --- |
| A1 | Theorem 1, §§1–5 | Proposition 5 supplies finite connectivity and good points. Corollary 6 uses Lemma 4 to separate good orbits. Lemmas 7–9 supply lifts for the count in §5. Lemma 10 and Proposition 3 transfer thinness and the bounds. Recheck assembly after the following source and geometry checks. |
| A2 | Proposition 5 | Read Bonk, [ICM 2006, vol. II, p. 1363](https://www.mathunion.org/fileadmin/ICM/Proceedings/ICM2006.2/ICM2006.2.ocr.pdf#page=1373), Theorems 7.1–7.2. Include the exterior Jordan domain on the sphere. The interiors are dense, closures disjoint and diameters null. The resulting carpet is a planar locally connected continuum of dimension one without local cuts. Check corrections, the countable closed sum theorem and the interval parametrization theorem against published sources. |
| A3 | Lemma 9, §§4–5 | Read Banakh–Repovš, [CMUC 54 (2013), Theorem 2](https://dml.cz/bitstream/handle/10338.dmlcz/143268/CommentatMathUnivCarolRetro_54-2013-2_5.pdf#page=7). The cover controls the map by intersecting stars of closed components. Lemma 9 proves shrinking at the boundary using the distance-to-complement cover. Check corrections and the conventions for tame balls and vanishing in each use, especially after removing finitely many disks and ordinary points. |
| A4 | Lemmas 7–8 | Check planar Schoenflies, annulus interpolation, finite motions and the simultaneous crosscut construction. Long rectangles require a separate uniform estimate because a fixed horizontal gap can occur infinitely often. The marked disks and the additional dense family are treated in separate steps. |
| A5 | Proposition 3, Lemma 10, §§5–6 | The paper now gives the binary avoidance construction and the local Vietoris argument. Verify the background results on Polish hyperspaces, Cantor subsets, analytic Baire property, continuity on a comeager set, Kuratowski–Ulam and countable dense orders. Verify the orbit count after selecting representatives without assuming a Borel transversal. |
| F1 | §6, Proposition 11 | The source note invokes a companion simultaneous cut theorem. Its TeX and PDF were unavailable. The neighboring [smoothing paper](../smoothings-and-vaught/manuscript/smoothings-and-vaught.tex) v1.3.0, §1 and Appendices A–B, treats individual branches. A single-orbit count alone does not give finite powers. The new draft states the order hypothesis, proves a conditional tree reduction and proposes simultaneous stabilization at one common level. Audit the finite extension and gluing assumptions before claiming the original target. |
| R1 | Artifacts | Local PDF builds of the paper and transcription used pdfTeX 1.40.25, TeX Live 2023/Debian. Final passes were free of warnings and overfull boxes. The transcription rebuilt with identical extracted text. Reproduction commands are in the [README](README.md). The original note, the paper and the Lean export have distinct scopes. |

## Earlier review investigation

Protocol A plus the formal supplement is the present target. The adjacent [SV project](../smoothings-and-vaught/PROJECT.md) declares
[Protocol A, edition 2](https://github.com/elliotglazer/protocols/blob/9d4be56ed4955ad66a82db6ed1acdbaf4f4144cb/Protocol_A.md).
At base `d117bdd` there was no repository-wide contribution guide or PR template.
No public rule requiring B for this repository was found. The maintainer's
acceptance policy for a new project remains unconfirmed.

* **A preparation.** Keep targets, source applications, constructions, findings
  and reproducible evidence together. Before release, supply the manuscript,
  reconcile each claim with the code and record the exact versions and hashes.
* **[B](https://github.com/elliotglazer/protocols/blob/9d4be56ed4955ad66a82db6ed1acdbaf4f4144cb/Protocol_B.md).**
  Treat this as a new result. Inventory all critical steps and source applications,
  including repairs. Outside review needs the manuscript and primary sources.
  The automated gate belongs to the default branch and requires two owner-approved
  model families pinned by version, acceptance by all reviewers on the exact commit,
  persistent findings and archived reports. Reviewers also reconstruct dependencies
  blind and check the assembled argument before release or after a route change.
  Same-family checks cannot supply outside acceptance.
* **[C](https://github.com/elliotglazer/protocols/blob/9d4be56ed4955ad66a82db6ed1acdbaf4f4144cb/Protocol_C.md)**
  adds checked project proofs and statement comparisons to B. Any trusted published
  theorem must be explicitly listed and faithfully translated. Preprint inputs need
  proof or a conditional target. **[D](https://github.com/elliotglazer/protocols/blob/9d4be56ed4955ad66a82db6ed1acdbaf4f4144cb/Protocol_D.md)**
  also requires formal proofs of cited results.

No release, reviewer gate, outside reports or protocol certification exist for PP.
The open units above are proof obligations. No external review findings have been received.
