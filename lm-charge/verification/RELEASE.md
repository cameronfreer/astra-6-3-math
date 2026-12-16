# Release v1.0.0

**R01 · 16 December 2026 · Protocol_A tracked author verification**

This first release comprises the `lm-charge/` directory of the commit tagged [lm-charge-v1.0.0](https://github.com/elliotglazer/astra-6-3-math/tree/lm-charge-v1.0.0/lm-charge). Both relative consistency results are in the same complete paper. The governing standard is [Protocol_A, edition 2](https://github.com/elliotglazer/protocols/blob/9d4be56ed4955ad66a82db6ed1acdbaf4f4144cb/Protocol_A.md), Git blob `42379bdda79deed243db5dde53907128d4e5a497`. The project scope is in [PROJECT](../PROJECT.md).

## R02 · Objects checked

The identifiers in [CLAIMS](CLAIMS.md), [SOURCES](SOURCES.md), [FOUNDATIONS](FOUNDATIONS.md) and [FINDINGS](FINDINGS.md) apply to the following versions unless marked historical.

| File | SHA-256 |
| --- | --- |
| [Manuscript TeX](../manuscript/charge-and-lebesgue-measurability.tex) | `a4dba98603bd478a881a8f46f2dfd17f100f99340ed12896ecae7bbf01625ea8` |
| [Manuscript PDF](../manuscript/charge-and-lebesgue-measurability.pdf) | `eaab4b5bb78cfcc0f9fa51795edf00a8a37e14620852775ae0b6e208facf7c8f` |
| [Release checker](check.py) | `4a2719c98214a8da48a46f8823a22866acbee2e904aee8c4cbba87476bc93b8e` |

[SHA256SUMS](../SHA256SUMS) binds all ten release files except the manifest itself. The tag's Git tree binds the manifest. The repository's attributes preserve the file bytes. Any change to the main result requires an incremented version, a complete paper and renewed checks of the affected arguments and their consumers.

## R03 · Author check

The final check covered the title, abstract and introduction, both main theorems and all three corollaries. For the forcing argument it covered the projection and join rules, local names, representatives with common null error, the cardinal computations and full dependent choice in Proposition 3.4. For the analytic construction it covered compatibility of fields, the ordered kernels and tower estimates, the scalar induction and prescribed charge, the finite bootstrap, and the truncation and mixing argument at unbounded chart ranks. The conclusions were checked against the two different ground theories and the published lower bound in CF-10. The article and linked proof supplements together contain the arguments for the other inputs. No known required mathematical step, publication check or essential computation remains unresolved.

This is an AI-generated proof with tracked author verification. Six focused AI readers of the earlier finite manuscript, six checks of the developing extension argument, and seven readings of the first combined manuscript are distinguished in [FINDINGS](FINDINGS.md). They were from the same model family, with some returning for a later stage. These counts describe assignments. The exact version in R02 received the final author check. This review does not confer external peer review or formal verification. An error could have escaped the checks.

## R04 · Reproduction

No computation is an essential mathematical premise. In particular, the proof establishes the finite intersection arguments, the ordinal recursions and the truncation invariants symbolically. Numerical examples and finite tests during exploration supply no proof step.

From the `lm-charge/` directory of the tagged checkout run

```sh
python verification/check.py
python verification/check.py --rebuild
```

The first command uses the Python standard library. It checks the file list and manifest, manuscript label and citation syntax, release digest entries, local documentation links and inventory identifiers. Four negative tests in memory alter the TeX, duplicate a manifest entry, introduce an undefined reference and cite an absent bibliography key. Each must fail for the indicated reason. The reference patterns cover this manuscript only.

The second command additionally needs pdfLaTeX with the packages named in the TeX preamble. It copies only the TeX into a temporary directory, runs the following command three times there, checks the final log and compares the new PDF byte for byte with the release PDF.

```sh
pdflatex -no-shell-escape -halt-on-error -file-line-error -interaction=nonstopmode charge-and-lebesgue-measurability.tex
```

There is no separate bibliography database or external figure. The source disables volatile pdfTeX date, trailer ID and file metadata. Different engines, package revisions, fonts and compression libraries can still change the bytes. A mismatch calls for inspection. The checksum and reference checks do not test mathematical inferences.

## R05 · Recorded output

Recorded on Windows with Python 3.12.14, MiKTeX 25.3, pdfTeX 3.141592653-2.6-1.40.27, LaTeX2e 2024-11-01 patch level 2 and amsart 2.20.6. The rebuild command produced

```text
SHA256SUMS OK for 10 files
TeX OK for 58 labels, 139 references, 8 bibliography keys, 11 citations
Local links, ledger IDs and release digests OK
Four in-memory negative tests OK
Clean 25-page pdfLaTeX build OK, PDF bytes identical
```

The final TeX log had no missing references, warnings, missing characters or overfull or underfull boxes. All 25 pages were also inspected after rendering with Poppler 26.11.0. To generate the page images in an empty working directory, use the following command with the release PDF there.

```sh
pdftoppm -r 66 -png charge-and-lebesgue-measurability.pdf page
```

## R06 · Effort record

The charge project is measured from **11 December 2026 at 02:47:35.067 UTC** through the release accounting cutoff **16 December 2026 at 17:34:44.715 UTC**. Elapsed time was **134:47:09.648**. The first, finite manuscript handoff at 15:01:17.657 UTC on 16 December accounted for 18,634,862,478 tokens and 631:52:10.891 of agent time. The combined work after that handoff through the cutoff added 138,987,686 tokens and 5:48:19.187 of agent time. Final publication and remote checks after the cutoff are excluded.

| Activity | Responses | Agent time | Active wall time | Tokens incl. cached input | Uncached input + output |
| --- | ---: | ---: | ---: | ---: | ---: |
| Mathematics | 113,073 | 632:25:49.144 | 85:00:53.704 | 18,610,192,022 | 353,924,958 |
| Review | 996 | 4:39:09.279 | 1:17:47.285 | 141,299,792 | 3,570,534 |
| Release | 166 | 0:35:31.655 | 0:35:31.655 | 22,358,350 | 318,428 |
| Charge total | 114,235 | 637:40:30.078 | 86:07:44.920 | 18,773,850,164 | 357,813,920 |

Time is in hours, minutes and seconds. The summed agent time is **637.675 hours**. Active wall time takes the union of active turn intervals and overlaps between categories, so those entries do not add. Elapsed time includes breaks. The calculation includes tool and other waits within recorded turns. It does not measure compute time. Out of 319 in-scope turns in 22 threads, 50 lacked a recorded end at the cutoff, including the open release turn. For those the last recorded usage supplies the endpoint. Summing first merges intervals within each thread. Earlier work on other topics, three subsequent diversions on the lead thread and separate conversations are excluded.

The response meter gives 18,695,379,705 input tokens, including 18,416,036,244 cached and 279,343,461 uncached. It gives 78,470,459 output tokens, including 56,249,932 reasoning tokens. The latter are included once. Distinct response identifiers and the running per-thread and per-turn totals were checked. These are counts of processed tokens, including repeated context. They do not measure unique text or billing.

The split is an allocation by predominant activity and response timestamp. It includes research and failed approaches, drafting and ancillary analysis in mathematics, focused checks and proof revisions in review, and accounting, packaging and build work in release. Before 14:28 UTC on 16 December work is grouped as mathematics, then as review to the first handoff. The later work is apportioned per thread, including parallel checks of the new arguments. Mixed-purpose intervals make the category labels approximate. The aggregate uses each recorded response only once. Only aggregate measurements are published.
