# Planar Peano punctures · target and evidence ledger

## Target PP

Source is *Punctures of Peano continua*, December 2026, Theorem 2.4 on pp. 13–14,
using §1 and Theorems 2.1–2.2 with Lemma 2.3. The supplied PDF has SHA-256
`5830df271726eef1fd853c269df1c5f3e9db57a55c5afe1b15f316fec8cc2f68`.
The note is a proposed proof. It is outside this repository. Confirm attribution
and redistribution terms before including any manuscript.

Assume a thin infinitary sentence with uncountably many countable model types.
Construct **one** compact, connected, locally connected metrizable subspace X of the
plane of covering dimension exactly one. Require no free arcs and connected
complement in X of every finite subset, including the empty set. For every positive
integer k require both of the following quotients to have cardinality ℵ₁ and no
nonempty perfect antichain, even under CH.

* Ordered k-tuples in X, allowing repetitions, under the diagonal action of all
  self-homeomorphisms of X.
* Unordered k-element subsets of X, identified when the remaining spaces are
  homeomorphic. All homeomorphisms of the remaining spaces count.

Use injective tuples in the ambient product as codes for k-element sets. An
alternative formulation using the hyperspace of finite subsets needs a separate
comparison of perfect-set statements. The CAT(0) construction and the negative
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

The [audit](formal/Audit.lean) covers the main conclusions. At commit `53bef94`
the default Lake build passed and the audit reported only the three standard
Lean axioms listed in the README. No external mathematical premises are added
as axioms. Published results below are candidates for future work.

## Open units in dependency order

| ID | Obligation | Why it needs review |
| --- | --- | --- |
| M1 | From the infinitary input obtain a countable pair coloring of the ordered rationals with thinly ℵ₁ completed tuple orbits in every positive arity. | The [existing supplement](../smoothings-and-vaught/formal/README.md) covers the input sentence. The cut transfer, finite powers, incidence coding, completion and dense fibers need proofs. |
| G1 | Construct the Cantor grid, marked disks, residual carpet and null family of carpet sectors with prescribed branch numbers. | Verify disjointness, density, diameter control and accumulation on the intended sides simultaneously. |
| G2 | Prove the Peano and dimension claims, no free arcs, the hypotheses of E3, and good singleton deletions on the grid. | Check punctured neighborhoods at seam endpoints and limits of distinct sectors. Local connectedness alone does not give E1. Check the carpet facts and the countable closed sum theorem for covering dimension. |
| G3 | Recognize the grid and codes intrinsically and descend every ambient map to the labeled square. | Recover the apexes and their branch counts, horizontal versus vertical sides, gap-endpoint quotient and diagonal increasing order action. With M1 and G2 this should supply E2's good points. |
| G4 | Lift all required actions with finite-point control. | Audit Banakh–Repovš, Theorem 2, against Lemma 2.3, including tameness, vanishing and continuity at the boundary. Check crosscuts and uniform control in long thin rectangles separately. Nullness of the disks does not imply nullness of the rectangles. |
| D1 | Bound tuple orbits and prove thinness, then assemble PP via E3 and E4. | Give Borel records and prove countable refinement orbit by orbit. Check analyticity, category and the Mycielski argument of §1. A cardinal bound alone cannot prove thinness. |

A useful next milestone is the G3 descent for a labeled square with its two
rational line families already distinguished. It isolates the order argument
from carpet topology. In parallel mathematically, G2 must produce exactly
`GoodDeletion {x}` at grid points and `NoLocalCuts` on each individual carpet.

## Review investigation

The adjacent [SV project](../smoothings-and-vaught/PROJECT.md) declares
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
