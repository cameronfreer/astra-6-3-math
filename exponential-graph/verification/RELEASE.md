# Release 1.0.0

**Primitive Recursive Schanuel** · 16 December 2026 · **Protocol_A tracked author verification**

This first public edition is [tagged `exponential-graph-v1.0.0`](https://github.com/elliotglazer/astra-6-3-math/tree/exponential-graph-v1.0.0/exponential-graph) in `elliotglazer/astra-6-3-math`. The project directory is `exponential-graph/`. It contains the full v30 manuscript and the cumulative handoff for this version.

| Record | Scope |
|---|---|
| [Project](../PROJECT.md) | Claims EG0–EG6, costs, inputs and scope restrictions. |
| [Standalone TeX](../manuscript/exponential-graph.tex) | SHA-256 `7c1efc131171eb39159f5b874516e597a1581bb73b8d4954b64fa7f533b403d7` |
| [PDF](../manuscript/exponential-graph.pdf) | 370 pages, SHA-256 `f6b7b1ee37af34c75fe514446e752d2fc547a3674e16a968ec0f943f73b8f785` |
| [Claim ledger](CLAIMS.md) and [proof map](PROOF-MAP.md) | Dependencies, quantifiers, scope of each conclusion and 185 locations in the reviewed paper. |
| [Source inventory](SOURCES.md) | Published inputs and the specific proofs linked at a fixed Lean revision, including the internal mathematical identifications. |
| [Findings](FINDINGS.md) and [last checks](FINAL-CHECKS.md) | Historical objections, counterexamples, author dispositions, changes of claim and rechecks. |
| [Reproduction](COMPUTATIONS.md) | Offline checks, example certificates, historical replay, TeX build and external proof provenance. |
| [Research handoff](../RESEARCH.md) | Working arguments, edited extracts, surviving drafts, later reviews, missing materials and further questions. |
| [Manifest](../SHA256SUMS) | SHA-256 of every other distributed file. The tag fixes the manifest itself. |

## Review scope

The applicable framework is [Protocol A, edition 2 with the research handoff amendment](https://github.com/elliotglazer/protocols/blob/ed51f74964c5fcddeb6ce0c517c1c1c4937b332a/Protocol_A.md). The author check covers the assembled argument, including the title, abstract, main statements and corollaries. The last mathematical edits clarify logarithmic pullback in G1 and the sources of the exterior, scalar and tangent estimates in C3. The dependent uses, numerical costs and the implication for rounding were checked again. The author found no outstanding required premise or unresolved source check for the unconditional results. The specified implication for additional named functions retains its own hypotheses.

The work and review are model-assisted. The [specialist reviews](reviews/README.md) and the prior working arguments record their actual scopes. Passing examples, successful compilation and source matching establish only the checks described in the reproduction record. There is no independent human review of this manuscript and no Lean formalization of its new quantitative results. The separate formal proofs at the cited revision have the scope described in the [provenance record](../research/leanroute/lean-provenance.md). The checks performed here did not repeat the external kernel replay.

The tower result gives an explicit worst-case upper bound, with the stronger estimate for positive heights in Corollary C1.2. The illustrative computation stops at height 13. Neither practical feasibility at large heights nor optimality is claimed. Other estimates with an absolute additive constant remain as stated in [PROJECT](../PROJECT.md).

The handoff covers this first edition and its development, with no claim to preserve unrecorded intermediate work or complete drafts before v4. The [version table](../research/history/VERSIONS.tsv) and [edition table](../research/EDITIONS.tsv) distinguish the two kinds of provenance. The current review does not retroactively certify an earlier text.
