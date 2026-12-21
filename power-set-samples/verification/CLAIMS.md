# Proof inventory

| Result | Lean | Limits |
| --- | --- | --- |
| Truncation, [Minkowski sums](../papers/Minkowski_lifts.tex), Lemma 4 | [`V.clip`](../formal/Tables.lean) | Integer tables with entries from zero to two. |
| First occurrence, [II](../papers/One_label.tex), Section 2 | [`descend`, `least`](../formal/Sections.lean) | |
| [I](../papers/One_more.tex), Lemma 2(1) | [`Rule.pair_code`](../formal/TwoSteps.lean), [`Chain.pair_code`](../formal/Chains.lean) | On a finite list the second member is computed on the sample six stages from the end. On a chain it is the true second member. |
| I, Lemma 2(2) | [`Rule.two_steps`](../formal/TwoSteps.lean), [`Avail.two_steps`](../formal/Chains.lean) | Relations and transposes are visible, with the stated spare samples. |
| Composition and pair codes, I and II | [`Avail.comp`, `exists_pair`](../formal/Chains.lean) | Chains only. |
| Formula interpretation, II, Section 3 | [`truth`, `definable_avail`, `definable_least`, `definable_row`](../formal/Definable.lean) | Chains only. Rows are not shown to occur arbitrarily late, and the empty class is excluded. |
| The clauses imply the Lean conditions | [`OneLabel.toRule`, `DiameterEdge.toRule`](../formal/Rules.lean) | The dimension test is replaced by its two uses. Only lengths recorded by incidence are covered. |
| The conditions can be met | [`finiteSetsChain`](../formal/Rules.lean), [`exists_list`](../formal/FiniteLists.lean) | The chain has infinite samples. The finite lists omit the two halves of the label set, the empty face and clause (b). |

## Paper proofs only

* The interpretation of set theory, Replacement and the Power Set step.
* Clause (b), the six-cycle relation and the triangular minors.
* The upper bounds, including the reservation argument in [III](../papers/Unary_threshold.tex), Section 4.
* Compactness, the comparison of arithmetic and the interpretation in second-order arithmetic.
* Failure of the one-stage bound, which assumes consistency of ZFC.
* The paper on one motion, and the geometry in the two papers on diameter edges.
