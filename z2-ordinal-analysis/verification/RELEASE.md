# Release 1.1.0 · 16 December 2026

**Protocol_A tracked author verification** under [edition 2](https://github.com/elliotglazer/protocols/blob/9d4be56ed4955ad66a82db6ed1acdbaf4f4144cb/Protocol_A.md), 13 November 2026, with [Ordinal Analysis Protocol 1.0](https://github.com/elliotglazer/astra-6-3-math/blob/79b939bcee618a1ecf38f9e77940d020ae1b3bb2/z2-ordinal-analysis/ordinal-analysis-protocol/README.md). This is an AI-generated research manuscript for expert review.

## Research handoff supplement · 16 December 2026

The [original release record](https://github.com/elliotglazer/astra-6-3-math/blob/79b939bcee618a1ecf38f9e77940d020ae1b3bb2/z2-ordinal-analysis/verification/RELEASE.md) and [manifest](https://github.com/elliotglazer/astra-6-3-math/blob/79b939bcee618a1ecf38f9e77940d020ae1b3bb2/z2-ordinal-analysis/SHA256SUMS) describe H21 at the original tag. The [cumulative guide](https://github.com/elliotglazer/astra-6-3-math/blob/z2-research-handoff-2026-12-16-r2/research/z2-ordinal-analysis/RESEARCH.md) and [revision 2](https://github.com/elliotglazer/astra-6-3-math/blob/z2-research-handoff-2026-12-16-r2/research/z2-ordinal-analysis/r2/README.md) cover both Z₂ tags under the [amended Protocol A](https://github.com/elliotglazer/protocols/blob/ed51f74964c5fcddeb6ce0c517c1c1c4937b332a/Protocol_A.md). The supplement tag is `z2-research-handoff-2026-12-16-r2`. The first supplement is retained at [its own revision](https://github.com/elliotglazer/astra-6-3-math/blob/2da8692860945fc275ce4ebacad759f5e14802f9/research/z2-ordinal-analysis/RESEARCH.md).

[Protocol 1.1](../ordinal-analysis-protocol/README.md) adds the handoff fields to the [run](ORDINAL-ANALYSIS.md). The current [project manifest](../SHA256SUMS) covers those administrative and software changes. The [research manifest](https://github.com/elliotglazer/astra-6-3-math/blob/z2-research-handoff-2026-12-16-r2/research/SHA256SUMS) covers the working notes. This supplemental review checks the recovery, finite examples, links and records. It leaves both manuscripts, the mathematical findings and the declared scope of the earlier verification unchanged. No new independent or end-to-end proof check is claimed.

## R01 · Release identity

[Tag z2-ordinal-analysis-v1.1.0](https://github.com/elliotglazer/astra-6-3-math/tree/z2-ordinal-analysis-v1.1.0/z2-ordinal-analysis) in `elliotglazer/astra-6-3-math`. The release and the complete protocol are confined to `z2-ordinal-analysis/`. The protocol extends the pinned general framework for this subject. Its version is independent of the manuscript version.

| Object | SHA-256 |
|---|---|
| [Standalone TeX](../manuscript/Z2.tex), H21 | `10e09d65e7eee1462e164eef2b948f9d0825039c890ce53c414def90dc099559` |
| [129-page PDF](../manuscript/Z2.pdf) | `81859ad49785a8ec460e51c373512aaa37378f86b60040ed69fd422d1a4df6f5` |

The tagged [manifest](https://github.com/elliotglazer/astra-6-3-math/blob/79b939bcee618a1ecf38f9e77940d020ae1b3bb2/z2-ordinal-analysis/SHA256SUMS) records every other project file by exact bytes. The previous [1.0.0 record](https://github.com/elliotglazer/astra-6-3-math/blob/775506a0bfb42aa4d9f7fe3c3fe1c4beba93c7f5/z2-ordinal-analysis/verification/RELEASE.md) applies to H15. The [findings](FINDINGS.md) distinguish the revisions and retain that earlier disposition.

## R02 · Review scope and result

The [project brief](../PROJECT.md) fixes the claims. See [C01–C69](CLAIMS.md), [S01–S11](SOURCES.md), [E01–E09](COMPUTATIONS.md), [F01–F30](FINDINGS.md) and the [completed run](ORDINAL-ANALYSIS.md). The status in this run is the author's assessment at the specified scope of each test. Earlier questions from readers and AI reviews of prior drafts are recorded as objections. No independent review of this release is claimed.

The following earlier applications carry forward. The bodies of §§2–7, 9–30 and Appendices A and B are unchanged. The earlier §8 proof is followed by the new worked derivation. The review revisited the interfaces to the new results, especially the local proof functions, comparisons on finite positions, budgets and bounds on numerical proofs.

* C01–C15 include the graph-to-matrix identification, both ordinal bounds, finite proof checking, uniform descent in primitive recursive arithmetic, relative consistency, conservation, clocks and reflection. The check distinguishes proof of the universal numerical implication from its application using well-foundedness.
* C16–C28 include the two lower colors, the simultaneous tree witnesses, Appendix A, the fragment translation, the top-row allocations and the uniform proof functions at fixed n. In particular the interpretation of the choice axioms is used at the level of derivations for the proof functions. A conservation statement for closed conclusions alone would not justify that use.
* C29–C34 separate finite elimination, local cut reductions, contextual descent after translation, numerical and branching observers, and cut-free arithmetic output. The local calculus retains induction and comprehension. The strong normalization assertion is relative to the specified contractions. The lower rank comparison for the infinitary reader uses its precise axioms.
* C35–C48 use the two categories, complete and partial finite supports, simultaneous choices, proof exclusion, and evaluation. These give natural embeddings in both directions. They do not identify all functors pointwise by their order types. The sharper one-level comparison on all good inputs has the range r ≤ 3. The signed constructions trade decidable identification of live roots against computability of the embedding.
* C49–C51 retain the comparison on the specified finite functions from Arai's version 4, the scope of the original formal checks and the original announcement checks. The independent comparison has no implication here for realizability by collapse terms.
* C52–C55 check the repeated-use example, literal induction predicates, the two translations of numerical proofs and the fixed-fragment versions. The computation records for a variable primitive recursive definition are syntactic inputs to the verification.
* C56–C59 check the trade of height or width for initial budget, conversion of first-order proofs to identities, the consistency obstruction and the effect of an extra true equation. The reverse direction uses local termination proofs at the requested parameters. The strictness assertions are conditional on the consistency hypotheses specified in D.5.
* C60–C65 check finite transition tables, reachable cycles, absolute rank intervals, the common maxima, history comparisons, the two independent termination arguments and their set-existence costs. After F30 the final read checked the direct embedding and recognition of its image, both cut comparisons, the transfers of induction and the applications to reflection. The independent proof of termination does not rely on the history comparison.
* C66–C69 check computed budgets and oracle programs, the level-zero batch convention, the new formal statements and all claims in the revised opening. Each finite jump is fixed externally. The all-level conclusion does not assert the existence of a single arithmetic truth predicate.

The author found arguments for all announced results at these scopes and no remaining required source or mathematical check for those statements. External final texts unavailable for comparison are identified in S01–S09. None supplies a required theorem. Direct arguments cover the relevant change of presentation, strong choice interpretation and higher evaluation. The formal ordinal comparisons import the pinned developments specified in S02 and E03. The manuscript proves its two ordinal inequalities separately.

**Consistency verdict.** The result is a relative consistency argument. The elementary verification of descent, the calibration in Appendix D and the warrant in Appendix F have separate dependencies. The proof in $W_1$ survives deletion of target syntax and correctness assertions. The same $W_1$ already suffices for a model construction. The author counts the argument as independent evidence only relative to accepting those principles on separate grounds. The alternate construction also needs its stated selection and recursion assumptions. No reduction in consistency strength is claimed. See [the probes](PROBES.md) for a reader's test.

The assessment is fallible. The formal development checks selected mathematical statements and does not verify the entire paper. Important remaining areas for outside scrutiny include the strength of the fixed-fragment constructions, formalizability of the proof transformations, treatment of arbitrary histories, the higher-type comparison and the cost of the independent constructions. These are invitations to check the given proofs.

## R03 · Reproduction

Use Python 3.12 in the release directory. The last command also uses pdfLaTeX and Poppler.

```sh
python -B ordinal-analysis-protocol/audit.py check verification/ORDINAL-ANALYSIS.md --require full
python -B verification/check.py --negative --examples
python -B verification/check.py --negative --examples --rebuild
```

[The computation guide](COMPUTATIONS.md) gives the separate Lean build and replay commands. In this release the fresh comparison build checked 455 pinned upstream project modules. The 195-module standalone build and the 73-module ordinal build both matched the earlier evidence. The new ten modules use 59 standalone inputs. The first stage checks graph accessibility and transition tables with just 18 files. The three aggregate modules requested 125, 12 and 32 statements with axiom reports respectively. All three kernel replays and the isolated replay exited successfully with no diagnostics. A second build of the new checks into an empty directory matched the reports. E08 gives the inputs, counts and deliberate failures in the sample programs. E09 records the page comparison and record tests. No successful software check suffices for the mathematical verdict in R02.

## R04 · Effort record

One authoring agent carried out this extension. The measured window on 16 December 2026 runs from 17:16 to 19:12 UTC, rounded to minutes, or 1 hour 56 minutes. It covers work on the protocol, the mathematical arguments, the formal comparisons, the new examples and the release checks through the clean H21 page comparison. Proof builds overlapped the other work. The interval excludes earlier work, final packaging and publication checks. This is a wall-time measurement, without separate billing for concurrent compiler processes. There is no reliable token measurement. The earlier release has its own effort record.
