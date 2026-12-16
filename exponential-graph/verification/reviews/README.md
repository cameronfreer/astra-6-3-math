# Mathematical reviews and extensions

These files record model-assisted mathematical work on specified **earlier** source texts. They include challenges, unsuccessful variants and arguments later developed in the paper. “Independent” in a note means a separate calculation or reading in that exercise. No file represents independent human review. Line numbers refer to the [historical versions](../../research/history/VERSIONS.tsv), available by [replay](../COMPUTATIONS.md). Use the [findings](../FINDINGS.md) to trace changes and the [proof map](../PROOF-MAP.md) for the current text.

**Correction to [CX01](complex.md) and v28.** The last sentence of the paragraph on translation gives an incorrect example. In a full positive-dimensional torus the point and its enlargement to the torus have the same weak defect, zero. Instead use $W_1+W_2=1$ in the two-dimensional torus. Its weak defect is one since neither $W_1$ nor $1-W_1$ nor any nontrivial monomial in them is constant, as seen at zero and one. Every point has defect zero and is weakly optimal in that curve. The argument bounding the degree by translation is unchanged. The [family calculation](family-critique.md) and Lemma 29.5 give the corrected example. The earlier note is preserved as written.

| Reviewed TeX | Arguments and checks |
|---|---|
| v24 | [Approximation and tower](front.md), also checking changes in v25–26. [Fixed inputs](bridge.md), [concentration and radii](boundary.md), [transport and selection](transport.md), [geometric source ledger GS](SOURCES.md), [exact and torus consequences](other.md), [grid estimates](numerics.md). |
| v26 | [Real geometry](realgeometry.md), [numerical decision](decision.md), [fixed dimension](poly.md), [geometric tests](geotests.md) with v24 source comparison, [prices](prices.md), [registers](grid.md), [activation and flags](flags.md). |
| v26 | [Weak optimality and complex coefficients](complex.md), [simultaneous orbit tests](orbit.md), [local ideals and fibers](locus.md). These contain further deductions. The release includes versions of the deductions in §§25 and 29. |
| v27 | [Family argument and examples](family-critique.md), [real constructions and ideals](crossreals.md), [specialization and rank](synthesis.md), [local parameters](sourcecheck.md), [tower height and alternative algorithm](arrows.md), [array selectors](crossvol.md), [interfaces with linked proofs](boundarycheck.md). |

The historical references in [sourcecheck](sourcecheck.md) use v27, SHA-256 `dc08175fcb59b4639771b5c4213ad51aab6e252ac5d999f16a6f56ed22832ede`. The [manifest](../../SHA256SUMS) binds the texts of the notes. See the [research guide](../../RESEARCH.md) for earlier work and the [current source inventory](../SOURCES.md) for the inputs and checks surviving into the release.
