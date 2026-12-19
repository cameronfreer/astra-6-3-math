# Research handoff · 0.1.0 and 0.2.0

This handoff covers the two available AI-generated mathematical drafts and their revision for this project. The question was which very ineffective existence results acquire useful finite bounds from Laver tables. Throughout, the order is the logarithm of the table size. The two-parameter coloring threshold of the first note becomes a five-parameter threshold in the second.

## Development record

* [First note, original TeX](research/Laver_witnesses1.tex) gives the rescaling argument, retains the line prefix, checks insertion and proposes the tower-height bound $\max(250,k)$. Its final sections separate witness search, ineffective final tails and controlled gaps. The original estimate for specialized proofs requires a constant for the translation.
* [Expanded note, original TeX](research/Laver_witnesses2.tex) iterates several square scales and the four-point action. Sections 1–3 use the saved prefix twice, then change realizations while fixing numerical replies. This removes the cost of writing large input numerals. Sections 4–7 develop the trial search, numerical and coloring applications, padding argument and joint search.
* [Current paper](manuscript/laver-consequences.tex) retains the expanded numbering. The introduction and local statements specify the assumptions. The [findings](verification/FINDINGS.md) explain changes to the trial, coloring, graph and set-theory arguments. [Lean](lean/README.md) isolates exactly which parts of the doubling, period and graph arguments use only abstract data.

Both original files are unedited author-supplied sources, preserved as superseded notes. Their stronger language is historical. The current scope is in [PROJECT.md](PROJECT.md). The [manifest](SHA256SUMS) identifies each version. No original draft PDFs were available in the supplied files. The new PDF is built from the revised TeX. No conversations, third-party papers or private workspace paths are included.

## Obstacles and next steps

Writing a proof for each specialized input loses control of the budget. In §3 the proof is charged once, and rank-zero equalities keep numerical answers fixed when a chain changes. An existential PA theorem about lengths does not by itself provide a PA proof for a particular length. Section 4 uses a model with bad trials at all standard lengths and explicitly separates the internal induction from the external schedule. The most useful independent check here is to formalize the finite command and record extension lemmas for a fixed formula against the [pinned interpretation](verification/SOURCES.md).

For graphs a computable bound on the last obstruction would decide halting. To force gaps to start late, padding by isolates alone can admit unwanted minors. For instance a padded edgeless graph can embed in any sufficiently large host. Coning before padding lets one recover the old minor by removing the host apex. Section 6 also checks starts between successive iterates. The 0.2.0 [padding implementation](lean/Consequences/Compactness.lean) now discharges this target.

To settle the first-threshold coloring question, construct the actual tableau for the uniform statement in §5.1 and count its expanded rules and auxiliary formulas under §3.1. The [report and calculus](verification/SOURCES.md) are the relevant inputs. The original drafts and the new partial Lean proofs supply no such count. See [reproduction](verification/RELEASE.md) for a clean starting point.

## Formal supplement · 19 December 2026

The [0.1.0 snapshot](https://github.com/cameronfreer/astra-6-3-math/tree/c8736ec41f7f2ed9e4e476292fac1e059bf9d593/laver-consequences) remains available. The 0.2.0 manuscript and both historical source drafts are unchanged. The new mathematical work is in the [proof modules](lean/README.md) with dependencies and checks recorded in [C19–C23](verification/CLAIMS.md).

The abstract comparison originally required equality of comparable antichain members. Labels mean different representatives need not be equal. The new upper estimate uses equal sizes alone. For the other direction it suffices to prove that the chosen padded graphs occur among the obstructions. This gives the graph theorem without formalizing a canonical labelling algorithm. The block construction of Corollary 21 uses the zero-based offset $i+2^i-1$.

On the Laver side the prefix retained by the original path proof is now deleted in Proposition 6. The two sides of the insertion gap are available as [Scaling](lean/Consequences/Scaling.lean) and [Columns](lean/Consequences/Columns.lean). A further formalization could extend the row signature with cutoff congruence, the transport and strict-read lemmas, and the remaining data of (5). These are needed to reconstruct the low row in Lemma 8. On the logic side the next problem is to realize the local rules in [Game](lean/Consequences/Game.lean) using the actual types and commands of R2.
