# Release v1.1.0

**R01 · 16 December 2026 · Protocol_A tracked author verification**

This release comprises the `lm-charge/` directory of the commit tagged [lm-charge-v1.1.0](https://github.com/elliotglazer/astra-6-3-math/tree/lm-charge-v1.1.0/lm-charge). It contains the complete paper with both consistency results and the new §11 on translation-invariant probabilities. The [first release](https://github.com/elliotglazer/astra-6-3-math/blob/d117bdd50966e639c206536f7e6af59381275f5b/lm-charge/verification/RELEASE.md) remains available at its original commit. The governing standard is [Protocol_A, edition 2](https://github.com/elliotglazer/protocols/blob/9d4be56ed4955ad66a82db6ed1acdbaf4f4144cb/Protocol_A.md), Git blob `42379bdda79deed243db5dde53907128d4e5a497`. The project scope is in [PROJECT](../PROJECT.md).

## R02 · Objects checked

The identifiers in [CLAIMS](CLAIMS.md), [SOURCES](SOURCES.md), [FOUNDATIONS](FOUNDATIONS.md) and [FINDINGS](FINDINGS.md) apply to the following versions unless marked historical.

| File | SHA-256 |
| --- | --- |
| [Manuscript TeX](../manuscript/charge-and-lebesgue-measurability.tex) | `29d02b0303fb503d97ba43ef543434a2dba0388b6316f4001b5d6a9719a6cb1b` |
| [Manuscript PDF](../manuscript/charge-and-lebesgue-measurability.pdf) | `b82ab39853d2f329e21a33513b57dce82c577d482f8981f19c1b057a49148c6b` |
| [Release checker](check.py) | `92f2ccf4f155bae9f7ccf329c3916b5cdab1a45d1524efa887156c41571bb6cd` |

[SHA256SUMS](../SHA256SUMS) binds all ten release files except the manifest itself. The tag's Git tree binds the manifest. The repository's attributes preserve the file bytes. Any change to the main result requires an incremented version, a complete paper and renewed checks of the affected arguments and their consumers.

## R03 · Author check

The author checked the assembled J5 manuscript against T1–T6. The mathematical text through §10 agrees with J2 apart from the updated plan in §1 and the heading of §10. The title and abstract still describe the two constructions, with the same upper and lower bounds. The earlier evidence for the unchanged arguments is retained in A01–E05 and CF-01–11. The proof of Corollary 10.2 was checked again for the precise integration hypothesis used in Proposition 11.4 and Corollary 11.5.

For §11 the checks covered the pushforward to a charge, the window estimates, independence and the formula on all grids, the proof of local countable additivity in ZF + LM, and the single conditional system on both kinds of fibers. G01–06 and F10–11 give the details. The two orders of conditioning were checked separately, including product measurability for the exchange theorem, and both consistency conclusions were checked against Theorems 1.1 and 1.2. CF-12 credits the dyadic saturation argument used in Lemma 11.2. The needed assertion is proved in the paper. There is no new external theorem premise and no known required mathematical or source check remains open.

This is an AI-generated proof. [FINDINGS](FINDINGS.md) preserves the earlier reviews and their scope. J3–J5, including the new section, received author checks only. There has been no external peer review or formal verification. An error could have escaped the checks.

## R04 · Reproduction

No computation is an essential mathematical premise. In particular, the proof establishes the finite intersection arguments, the ordinal recursions and the truncation invariants symbolically. Numerical examples and finite tests during exploration supply no proof step.

From the `lm-charge/` directory of the tagged checkout run

```sh
python verification/check.py
python verification/check.py --rebuild
```

The first command uses the Python standard library. It checks the file list and manifest, manuscript label and citation syntax, release digest entries, local documentation links and inventory identifiers. It also checks the line link to §11 and the historical J2 and current J5 manuscript digests. Six negative tests in memory alter the TeX, duplicate a manifest entry, introduce an undefined reference, cite an absent bibliography key, repeat a claim ID and change the J5 review digest. Each must fail for the indicated reason. The reference patterns cover this manuscript only.

The second command additionally needs pdfLaTeX with the packages named in the TeX preamble. It copies only the TeX into a temporary directory, runs the following command three times there, checks the final log and compares the new PDF byte for byte with the release PDF.

```sh
pdflatex -no-shell-escape -halt-on-error -file-line-error -interaction=nonstopmode charge-and-lebesgue-measurability.tex
```

There is no separate bibliography database or external figure. The source disables volatile pdfTeX date, trailer ID and file metadata. Different engines, package revisions, fonts and compression libraries can still change the bytes. A mismatch calls for inspection. The checksum and reference checks do not test mathematical inferences.

## R05 · Recorded output

Recorded on Windows with Python 3.12.14, MiKTeX 25.3, pdfTeX 3.141592653-2.6-1.40.27, LaTeX2e 2024-11-01 patch level 2 and amsart 2.20.6. The rebuild command produced

```text
SHA256SUMS OK for 10 files
TeX OK for 71 labels, 167 references, 8 bibliography keys, 12 citations
Local links, ledger IDs and release digests OK
Six in-memory negative tests OK
Clean 28-page pdfLaTeX build OK, PDF bytes identical
```

The final TeX log had no missing references, warnings, missing characters or overfull or underfull boxes. All 28 pages were rendered with Poppler 26.11.0. Pages 3–22 and 24 gave identical PNG files to the reviewed first release. The updated or added pages 1–2, 23 and 25–28 were inspected visually. To generate the page images in an empty working directory, use the following command with the release PDF there.

```sh
pdftoppm -r 66 -png charge-and-lebesgue-measurability.pdf page
```

## R06 · Effort record

The [v1.0.0 measurement](https://github.com/elliotglazer/astra-6-3-math/blob/d117bdd50966e639c206536f7e6af59381275f5b/lm-charge/verification/RELEASE.md#r06--effort-record) covers the earlier charge research and release. This separate measurement covers the invariant probability discussion, drafting and checks for v1.1.0. It runs from **16 December 2026 at 20:27:41.917 UTC** to the accounting cutoff **20:45:12.803 UTC** on that date. One agent worked on this addition, for **0.244205 agent-hours** through the cutoff.

| Activity | Responses | Agent time | Elapsed time | Tokens incl. cached input | Uncached input + output |
| --- | ---: | ---: | ---: | ---: | ---: |
| Mathematics | 30 | 0:07:36.334 | 0:10:28.083 | 5,083,255 | 306,874 |
| Review | 35 | 0:05:45.000 | 0:05:45.000 | 2,761,201 | 60,566 |
| Release | 10 | 0:01:17.803 | 0:01:17.803 | 1,040,835 | 13,381 |
| v1.1.0 increment | 75 | 0:14:39.137 | 0:17:30.886 | 8,885,291 | 380,821 |

Times are in hours, minutes and seconds. Agent time measures active turn intervals, including tool waits. Elapsed time includes the two gaps between turns. The first two turns had recorded end times. The last recorded response at the cutoff supplies the endpoint of the third turn. The allocation by predominant activity uses 20:38:10 UTC for the transition from mathematics to review and 20:43:55 UTC for the transition to release. Responses are assigned by their timestamps. Drafting, checking and packaging overlap in purpose, so the category boundaries are estimates.

The meter recorded 8,842,076 input tokens, including 8,504,470 cached and 337,606 uncached, and 43,215 output tokens, including 12,321 reasoning tokens. Distinct response counts were checked against running per-turn totals and changes in the thread totals. These are processed tokens including repeated context. Only aggregate figures are published. Finalizing this record, the final manifest and rebuild checks, the Git operations and the remote verification after the cutoff are excluded.
