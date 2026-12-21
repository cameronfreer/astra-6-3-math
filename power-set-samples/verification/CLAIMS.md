# Proof inventory

| Result | Lean | Limits |
| --- | --- | --- |
| Truncation, [Minkowski sums](../papers/Minkowski_lifts.tex), Lemma 4 | [`V.clip`](../formal/Tables.lean) | Integer tables with entries from zero to two. |
| First occurrence, [II](../papers/One_label.tex), Section 2 | [`descend`, `least`](../formal/Sections.lean) | |
| [I](../papers/One_more.tex), Lemma 2(1) | [`Rule.pair_code`](../formal/TwoSteps.lean), [`Chain.pair_code`](../formal/Chains.lean) | On a finite list the second member is computed on the sample six stages from the end. On a chain it is the true second member. |
| I, Lemma 2(2) | [`Rule.two_steps`](../formal/TwoSteps.lean), [`Avail.two_steps`](../formal/Chains.lean) | Relations and transposes are visible, with the stated spare samples. |
| Composition and pair codes, I and II | [`Avail.comp`, `exists_pair`](../formal/Chains.lean) | Chains only. |
| Formula interpretation, II, Section 3 | [`truth`, `definable_avail`, `definable_least`, `definable_row`](../formal/Definable.lean) | Chains only. |
| Rows occur arbitrarily late, including the empty row | [`late_row`](../formal/Strong.lean) | `SetChain` only, as in every row below that names it. |
| Bound from clause (b), II, Section 4 | [`bounded_family`](../formal/Strong.lean) | `SetChain` assumes the clause for certified six-cycles, at the anchor `max F`. |
| Certified six-cycles satisfy the hypothesis of clause (b) | [`Cycle.relations`](../formal/Cycle.lean) | Finite samples, with integer relations. Rational ones follow by clearing denominators, which is not in Lean. |
| Replacement, II, Section 4 | [`collect`](../formal/Bounds.lean) | `SetChain`, any delay. |
| Power Set step, I | [`subsets_bounded`](../formal/Subsets.lean) | `SetChain` with delay at least one. The proof differs from the paper's. |
| ZFC without Power Set, and ZFC | [`zfcMinus`, `zfc`](../formal/Axioms.lean) | Axioms in [SetTheory](../formal/SetTheory.lean), with schemas over coded formulas. |
| `SetChain` can be satisfied for every delay | [`exists_chain`](../formal/Ordinals.lean) | Samples are infinite. Uses Mathlib. This is not the upper bound of the papers. |
| The clauses imply the Lean conditions | [`OneLabel.toRule`, `DiameterEdge.toRule`](../formal/Rules.lean) | The dimension test is replaced by its two uses. Only lengths recorded by incidence are covered. |
| The conditions can be met | [`finiteSetsChain`](../formal/Rules.lean), [`exists_list`](../formal/FiniteLists.lean) | The chain has infinite samples. The finite lists omit the two halves of the label set, the empty face and clause (b). |

## Paper proofs only

* A finite list of nonstandard length gives a `SetChain`. This includes the limit label at the cut and the use of clause (b) inside the nonstandard model.
* The interpreted arithmetic is that of the ambient model.
* The upper bounds, including the reservation argument in [III](../papers/Unary_threshold.tex), Section 4.
* Compactness, the comparison of arithmetic and the interpretation in second-order arithmetic.
* Failure of the one-stage bound, which assumes consistency of ZFC.
* The paper on one motion, and the geometry in the two papers on diameter edges.
