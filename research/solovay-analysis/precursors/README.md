# Earlier full drafts of Solovay analysis

**D1 and D2 are superseded TeX sources.** The [released proof](https://github.com/elliotglazer/astra-6-3-math/blob/bfc119c70e98f34e8d1516f3a7aa468820943fe2/solovay-analysis/manuscript/solovay-analysis.tex) contains mathematical revisions. D2 has the same filename as the released article. The table distinguishes them by location and SHA-256.

| Version | Bytes | SHA-256 |
| --- | ---: | --- |
| [D1](solovay-analysis-draft.tex) | 157,869 | 8b483b37548fd136d4bfb35796e869580bf4b61b73c5a5bb71ada5e1167535ed |
| [D2](solovay-analysis.tex) | 166,324 | a855246385efdd0efcd5d82b927c955c7a697a81610b787e8cd6bcc0f33ee1eb |
| [1.0.0](https://github.com/elliotglazer/astra-6-3-math/blob/bfc119c70e98f34e8d1516f3a7aa468820943fe2/solovay-analysis/manuscript/solovay-analysis.tex) | 173,711 | 21aad860e00bce18165636f6c0113a05826ddd24019973fe640d53543501b602 |

Both archived files are byte-for-byte copies of the drafts identified in the [findings record, D1 and D2](https://github.com/elliotglazer/astra-6-3-math/blob/bfc119c70e98f34e8d1516f3a7aa468820943fe2/solovay-analysis/verification/FINDINGS.md#evidence-and-scope). Both have file dates of 11 December 2026. The original TeX leaves the typeset date blank. The [release manifest](https://github.com/elliotglazer/astra-6-3-math/blob/bfc119c70e98f34e8d1516f3a7aa468820943fe2/solovay-analysis/SHA256SUMS) identifies the third version. The earlier PDFs, D1p and D2p, are omitted.

## What changed in the mathematics

* **Why ordinary set extensions fall short.** [D2, Proposition 2.1](solovay-analysis.tex#L229-L236) adds a limitation to the [plan in D1](solovay-analysis-draft.tex#L195-L221). Suppose every ground ordinal eventually becomes countable and every real lies in a set-generic extension of the ground inside some stage. The argument obtains a single bound $\omega_2^M$ for all these reals. The desired countermodel must escape that conclusion.
* **Countable grounds.** [D1](solovay-analysis-draft.tex#L223-L227) already describes a quotient of names. [D2](solovay-analysis.tex#L251-L272) develops the truth and preservation arguments, including how to work with a possibly nonstandard ground. Both rely on a reference for the atomic forcing recursion. The [released §2.1](https://github.com/elliotglazer/astra-6-3-math/blob/bfc119c70e98f34e8d1516f3a7aa468820943fe2/solovay-analysis/manuscript/solovay-analysis.tex#L254-L283) proves the required clauses in the ground. Assuming a countable transitive ground would change the consistency hypothesis.
* **Reading the terms.** Compare the [description in D1](solovay-analysis-draft.tex#L549-L555) with the [explicit Boolean value in D2](solovay-analysis.tex#L596-L606). D2 also expands the [hull and collapse argument at limits](solovay-analysis.tex#L756-L794).
* **Singular indices.** [D1](solovay-analysis-draft.tex#L324) and [D2](solovay-analysis.tex#L369) appeal to global square. A decoder working at a particular level needs access to the indices there. The [released Lemma 4.2](https://github.com/elliotglazer/astra-6-3-math/blob/bfc119c70e98f34e8d1516f3a7aa468820943fe2/solovay-analysis/manuscript/solovay-analysis.tex#L381-L402) constructs indices using failure of Collection in the special ground. The restricted domain of the least-witness function is part of the data.

For the additional changes involving unused labels and incompatible requests, see R10–R11 in the [findings](https://github.com/elliotglazer/astra-6-3-math/blob/bfc119c70e98f34e8d1516f3a7aa468820943fe2/solovay-analysis/verification/FINDINGS.md#source-and-mathematical-findings). These checks concern the later proof. The digests here verify which drafts were preserved. They confer no verification status on their arguments or citations.
