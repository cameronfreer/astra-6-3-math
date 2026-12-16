# Independent audit: sweetness and old closed clique covers

18 October 2026. Internal mathematical review.

**Approved without correction.** This audit pins
`topological_sweet_common_clique_closed_cover.md`, SHA-256
`033859ACB2F12F1404993F51E62A2CB973857195162F30CBEA18C2589542613A`.
It approves the extraction and catalog statements, not a separately
unstated application to arbitrary mixed factors.

I checked the primary source directly: Roslanowski--Shelah,
*How much sweetness is there in the universe?*, Definition 0.2(ii)
and Lemma 0.3(2), printed p. 72,
<https://shelah.logic.at/files/95398/856.pdf>.
The former gives an actual common strengthening of the limit target
and infinitely many sequence terms. The latter supplies common
strengthenings in a prescribed neighborhood for each fixed finite
number of nearby conditions. The source correctly reverses the
paper's stronger-is-larger order convention.

The substantive checks are as follows.

1. **Indexed condensation.** The membership witnesses need not be
   distinct conditions. The countable-basis argument discards only
   countably many indices and selects a limit point that is itself a
   witness below the original condition. Repetitions cause no problem.
   Every neighborhood of this point contains uncountably many witness
   indices, and a decreasing countable local basis exists without a
   separation or metrizability assumption.

2. **Finite bundles and the chosen infinite subsequence.** For each
   term numbered n, the argument handles every cylinder with index
   less than n. Each required pair exists because otherwise that
   cylinder forces an old uncountable clique. The finite-neighborhood
   lemma applies to the resulting 2n witnesses, counting repetitions.
   Their common strengthening forces all the selected closed-edge
   containments. These strengthenings converge to the selected witness.
   Sweetness then supplies a single condition extending infinitely many
   of them. The corresponding infinite index set is an old set, since
   the sequence and the condition both belong to the ground model.

3. **The old closed cover.** Taking the intersection of the selected
   edges gives an old closed code. For every cylinder there is a term
   in the infinite set whose bundle addressed it, and that bundle
   supplies a subcylinder omitted by the intersection. Thus the cover
   is nowhere dense. This does not require a common hole across
   infinitely many terms, and it does not incorrectly assume sweetness
   preserves each color in a partition of the sequence.

4. **Density and the actual generic.** The proof begins below an
   arbitrary positive Boolean condition forcing the compact-clique
   assertion. Its final condition stays below that original condition.
   Hence extracting conditions are genuinely dense below the assertion.
   A maximal antichain chosen from this dense set has that assertion as
   its join. The countable catalog follows from ccc and a countable
   family of names. Whenever an assertion holds, the actual generic
   meets its chosen antichain; no claim is made that one previously
   chosen witness is automatically in the generic.

5. **Full interpretations and scope.** Countable intersections and all
   containments use closed codes in later extensions, so the proof
   covers new points of the compact sets. No caliber assumption enters
   the proof. Substitution for the catalog step of the pinned Borel
   transfer source is valid: that step only needs this countable old
   catalog for the compact-envelope names. The remaining Knaster
   reflection, nondecreasing-Hechler argument, and capture of arbitrary
   terminal names remain separate inputs requiring their own review.

The countable-stage sweetness audit cited by the source was also read.
Its role here is exactly the existence of a topologically sweet dense
presentation; no original sweetness model or uncountable common-bound
property is substituted for that hypothesis.
