# The Baire property and dependent choice of length \(\omega_1\)

[Revised paper](../../../../baire-dc/manuscript/Baire_property_and_dependent_choice.pdf) · [LaTeX source](../../../../baire-dc/manuscript/Baire_property_and_dependent_choice.tex)

11 December 2026. This is the current version. It supersedes the [first manuscript](twin_coordinates_and_causal_automorphisms_2026-12-11.md). The two targets are [Judah and Shelah, Theorems 1.1 and 1.2](https://shelah.logic.at/files/94693/446.pdf#page=3). The [2020 retraction](https://shelah.logic.at/files/204858/Shelah2020_Article_RetractionNoteOfBairePropertyA.pdf) concerns the proof in the original publication.

## Finding

The review found a false generalization of the lifting assertion under an unrestricted reading of the first manuscript. The repair is to quantify only over **countable** exceptional sets at every stage. No application requires more. No counterexample to the resulting extension theorem or the ccc argument emerged. The paper is a proposed proof. These are AI reviews with separate initial contexts, and they leave room for a common oversight. There has been no external peer review or formal verification.

## The scope error and its repair

An automorphism can have a presentation with different exceptional ranks in different vertex copies. Countability of the exceptions for each vertex separately need not give a common countable bound.

The [symmetry report, §1](../work/fresh_referee_symmetries.md) gives the example inside the proposed construction. Fix the same Cohen subalgebra from the first product. For uncountably many earlier tree ranks \(s\), lift a translation which fixes this subalgebra and moves the stage at \(s\). At a later tree, put these maps at different neighbors of a fixed root, identifying the chosen Cohen algebra on the incoming edges. Each local action needs its own rank \(s\). Distinctness of vertex copies makes those requirements intrinsic. The resulting action would be allowed if an uncountable union of exceptions were admitted. It cannot be used at the next tree as a member of the union of groups with countable bounds.

In §3 of the paper, the family \(\Gamma_\alpha(E)\) is defined only for countable \(E\). A tree presentation must witness this **same** bound at all vertices. Lemma 3.1 uses the identity off the root when lifting, and adds no exceptions. Lemma 4.2 uses that an exceptional set belonging to the countable elementary model is a subset of it. The universal bound for the second family of actions is \(M\cap\alpha\). Lemma 4.4 also makes the compatibility of a prescribed root map with a prescribed earlier restriction explicit.

## Checking the new proof

* **Lemma 4.6, pp. 7–8.** The step at a rank outside \(M\) is an equality in the ground algebra. The join of the translates of \(b\) by all lifts of \(a\) equals \(a(\pi_{B_i}b)\). This justifies generic selection even when the requested finite family has been selected using a later generic.
* **Lemma 5.4, p. 9.** The induction statement (5.5) quantifies over ground sets of arrays. An array read by the prefix generic is already a sequence in that intermediate model. This avoids transferring an unbounded existence assertion to a larger forcing extension.
* **Theorem 5.5, pp. 9–13.** At a product, the complete sequence of side trees is in the predecessor extension. At a tree, (5.6) is exact at every index on both ends of each retained edge. The countable family of vertex sequences can be chosen in the total extension. At each index only finitely many terms from this family are used to prescribe a ground automorphism. All entries in one departing component are combined before its projection is computed.
* **Limit case, pp. 12–13.** The induction (5.9) is on original ranks strictly below \(\alpha\). For a fixed finite family its true subset is in \(M\), so its joint projection can be compared by induction. No rate of convergence is needed for the growing list. The top level uses only tagged bounded presentations \((\eta,c)\).
* **Theorem 6.1, p. 13.** A single first-failure argument works at products, trees and limits. Lemma 4.3 fixes the chosen dense presentation. Theorem 5.5 compares its images. Neither requires ccc of the stage under examination. The former separate limit proof is unnecessary.
* **Corollary 6.3, p. 14.** A finite star gives ccc for the specific mixed quotient products. A delta-system argument gives the finite-support version. This gives no Knaster conclusion for arbitrary mixed Cohen factors.
* **Sections 7–8, pp. 14–17.** The calculation for the mixed name gives two unital embeddings, one of which realizes the actual input. Only closed nowhere dense codes are used for the covering argument. The final model reconstructs dependent choices using one subset of \(\omega_1\) and least ordinal labels. The regularity assertion uses set-sized satisfaction, with the height of a rank as an external parameter.

## Reports

Seven fresh reviewers received the original manuscript independently, without its earlier assessments. Their written reports refer to its section and equation numbers. The reviewers for limits, forcing semantics, symmetry and transfer subsequently checked the relevant revised passages. Later editorial changes and the star proof of Corollary 6.3 were checked separately by the authoring assistant.

| Review | Subject |
| --- | --- |
| [Edges](../work/fresh_referee_edge.md) | Joint projection, internal labels and simultaneous prescriptions |
| [Ground objects](../work/fresh_referee_ground.md) | Forcing semantics, matrices, finite choices, Universal Meager forcing |
| [Limits](../work/fresh_referee_limit.md) | Moving ranks, diagonalization, location of restrictions |
| [Symmetries](../work/fresh_referee_symmetries.md) | Scope counterexample, normalization and lifts |
| [Chain condition](../work/fresh_referee_ccc.md) | Overall induction and a second argument for finite mixed products |
| [Consequences](../work/fresh_referee_consequences.md) | Tests involving colorings and random reals, conditional on the induction |
| [Transfers](../work/fresh_referee_transfer.md) | Uniform Baire witnesses, embeddings, choice and the inner model |

The auxiliary consequences in the sixth report are exploratory and are not premises of the paper. The [older review index](judah_shelah_proof_and_audit_2026-12-11.md) is retained for comparison. The current TeX file is a standalone AMS article. Its PDF was compiled with Tectonic using the standard AMS class. The earlier Markdown-to-PDF script only builds the superseded manuscript.
