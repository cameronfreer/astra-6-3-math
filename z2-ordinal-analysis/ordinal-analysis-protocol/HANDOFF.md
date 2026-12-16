# The research handoff

**Ordinal Analysis Protocol 1.1 · 16 December 2026**

[Protocol A, edition 2 with the research handoff amendment](https://github.com/elliotglazer/protocols/blob/ed51f74964c5fcddeb6ce0c517c1c1c4937b332a/Protocol_A.md#publish-the-cumulative-research-handoff) · [Run sheet](RUN.md) · [Tests](TESTS.md)

A reader should be able to recover the development of the proof, find the reason for a change, and try the next unresolved case from the released files. Preserve substantive mathematical work by agents and human authors while it is being done. A new summary, a hash list and the final proof alone leave the development inaccessible.

## Keep two judgments separate

The 22 tests assess mathematical claims. The handoff concerns the evidence accompanying a release. An old argument can be correct even when its development has been lost. A complete archive can document a failed proof. Keep the individual mathematical verdicts in either case.

Use the same visibility for the handoff and the release. A release in a public project needs a public handoff there. A private release keeps its handoff private. Do not put private archive links in a public guide.

## What to keep

For each significant change, preserve the underlying working file, illustrated calculation, proof fragment, failed construction, counterexample or substantive difference between drafts. Keep distinct versions of the comparison algorithm when the definition changes. A checklist can refer to existing files by their immutable revision. Keep one copy of repeated material and record where the other versions fit.

A useful way to organize the [tests](TESTS.md) is by the inference a later reader might wish to dispute.

| Part of the argument | Material that lets a reader continue it |
|---|---|
| OA01–OA04 | The language and base, original order rules, treatment of malformed terms, explicit maps for both inequalities, and a counterexample to a stronger presentation claim. |
| OA05–OA08 | A worked proof at the hard inference, its residual obligations, ranks before and after duplication or substitution, the exact rule of progress and a case in which an earlier reduction failed. |
| OA09–OA10 | The prior warrant, its mathematical cost and possible circularity, a termination proof and the strongest reverse implication known. Date a retrospective justification as such. |
| OA11–OA14 | Programs and proof translations in both directions, a fixed index, the induction scheme, and the exact sentence class of the reflection theorem. |
| OA15–OA16 | The construction without the target proof predicate, comparisons under recoding, fragment calibration and a failure at one boundary. |
| OA17–OA22 | Normalization rules and excluded reductions, domains and actions at higher types, and a witness to any gap in uniformity. |

The rows suggest useful contents. Retain evidence for the results actually pursued, including open or negative outcomes. No particular file structure, additional theorem or proof assistant is required.

### A worked record of a repair

Suppose a proof claimed that every duplication strictly decreased a label. A single contraction copying an equal-rank obligation defeats a proposed maximum measure. Archive the original definition, a pair of equal-rank calls, and the two successive states. If a replacement argument uses a multiset, point to the rule replacing one element by finitely many **strictly smaller** elements and to the proof of strictness for each child. If either child can still have the original rank, keep the test open. Record which subsequent proofs used this rule. This is an illustrative audit case.

## Assemble the guide

Put a linked guide such as `RESEARCH.md` in the project repository. One workable entry for each significant revision has the following fields.

| Field | What a reader needs |
|---|---|
| Scope | Problem, conventions, changes of scope, version, date, exact paper and affected tags. |
| Obstruction | Attempted implication, objection, failing instance or gap, and a link to the old argument. |
| Resolution | Mathematical change and why it helps. Link to the new proof, findings, dependencies, pinned sources and affected test IDs. Mark any remaining conditional or superseded assertion. |
| Evidence | Link the actual working files, their origins, edits and coordinates. Identify the manifest or immutable revision binding the bytes. Preserve the base for a difference file and tell the reader how to recover both versions. |
| Limits | Lost or restricted originals, discarded duplicates, redactions, reconstructions and their evidence, and which conclusions or historical questions cannot be checked. |
| Next check | The smallest unresolved case, inputs, commands and expected output, or the next mathematical implication to test. |

Preserve the original mathematical content wherever redistribution is authorized. Exclude private conversations, reasoning transcripts, credentials, confidential inputs and unrelated work. For a mixed file, publish an edited mathematical extract when possible. Give safe provenance, state what was removed and distinguish a later reconstruction from a contemporaneous note. Never substitute speculation for lost text. Keep a correction alongside its original context.

For old releases retain the original tags. Publish a newly identified supplement linking each covered tag to the handoff. Explain the scope of any new checks. A recovered draft adds evidence about development without retroactively changing what was reviewed at the earlier tag.

## Check from a reader's checkout

1. Use the exact proposed tree. Follow the project link to the guide, then to the original material, final proof and findings. Check the earlier tags and the revision named in the release record.
2. Verify the manifest or pinned objects. Recover an actual earlier version from each difference chain. Test a corrupted input. Check the visible files, including filenames, embedded metadata and archives, for release suitability.
3. Take a disputed implication from the guide. Locate the old statement, the correction, the current argument and any remaining limitation without using the author's workspace. Follow the continuation instructions. Record gaps and their effect.
4. Follow the links again from the published revision. If a target is wrong, add a correction at a new revision and retain the old one. The [Z₂ example](https://github.com/elliotglazer/astra-6-3-math/blob/z2-research-handoff-2026-12-16-r2/research/z2-ordinal-analysis/r2/README.md) supplies an offline recovery test.

## Complete the run

Copy [RUN.md](RUN.md) and fill the four final fields. For **Handoff status** use `CHECKED` when the review above has been carried out at the declared scope, `PENDING` for work still in progress or `MISSING` for a missing handoff. A checked handoff may disclose irrecoverable history. It must include the available substantive material. A blanket statement that working notes are unavailable cannot take the place of accessible files.

* **Research handoff** links the guide and names the revision.
* **Research material** links directly to an actual working argument, or to the specific documented gap if none survived. Identify the manifest or immutable revision.
* **Coverage and gaps** names the versions, editing policy, significant omissions, changes and a continuation check. Link to longer details if needed.

For `CHECKED` the first two link fields use ordinary Markdown links with an HTTPS URL or a relative filename. For a missing or pending handoff, describe the search and the remaining work. Keep one line per field.

```sh
python3 audit.py init my-run.md
# Complete the run before continuing.
python3 audit.py check my-run.md --require ordinal
python3 audit.py check my-run.md --require ordinal --release
```

The last command also requires a report of `CHECKED`. Replace `ordinal` with the profile under review. A mathematical profile can pass with a pending handoff, while the release check fails. The program checks structure and reported statuses. It cannot inspect the destination of a link, detect an omitted notebook, establish redistribution rights, certify Protocol A or prove a theorem.

## Moving from version 1.0

Keep the old record at its revision. Copy the four new report fields from the end of [RUN.md](RUN.md), identify both protocol versions and fill the fields after review. Record separately any change to a mathematical verdict. For the earlier form and checker see [the version 1.0 guide](https://github.com/elliotglazer/astra-6-3-math/blob/79b939bcee618a1ecf38f9e77940d020ae1b3bb2/z2-ordinal-analysis/ordinal-analysis-protocol/README.md). All 22 test IDs and the six mathematical profiles are unchanged.
