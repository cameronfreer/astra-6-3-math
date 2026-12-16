# An ordinal analysis of full second-order arithmetic

**Cumulative handoff · [Revision 2](r2/README.md) · 16 December 2026.** Supplement `z2-research-handoff-2026-12-16-r2` covers both releases below. Start with [the recovered working notes](r2/README.md), [the development before H0](r2/early/README.md), [92 handoff sections](r2/chapters/README.md), [the extended extracts](r2/arguments/README.md) and [the offline replay](r2/replay.py). The [amended Ordinal Analysis Protocol](../../z2-ordinal-analysis/ordinal-analysis-protocol/README.md) supplies the reporting procedure. This is a supplement to the existing research record. The proof and test verdicts on the tagged papers stand at their original scope.

**Research archive · 16 December 2026**  
[Current paper](../../z2-ordinal-analysis/manuscript/Z2.pdf) · [TeX](../../z2-ordinal-analysis/manuscript/Z2.tex) · [Scope](../../z2-ordinal-analysis/PROJECT.md) · [Claims C01–C69](../../z2-ordinal-analysis/verification/CLAIMS.md) · [Findings F01–F30](../../z2-ordinal-analysis/verification/FINDINGS.md)

How much well-ordering is needed to control a proof in $Z_2$? The ordinary proof-theoretic ordinal here is the supremum of order types of recursive linear orders that the theory proves well-ordered, with the presentation conventions of §9. The research asks for a concrete order defined independently of proof syntax, an explanation of where a proof sits in that order, and a test of how the answer changes when a comprehension level is removed.

The manuscript identifies the order on finite copying histories with that ordinal and gives primitive recursive embeddings in both directions with the fourth Bashicu matrix system, BM4. It credits the earlier full and finite-row ordinal equalities to the work identified in the [source register](../../z2-ordinal-analysis/verification/SOURCES.md). The obligations here include literal termination assertions, uniform proof transformations and consequences for particular programs. This is a research manuscript with tracked author verification and selected formal checks. An end-to-end formalization and independent review of these releases remain outstanding.

## Two tagged checkpoints

| Version and date | Evidence | Scope |
|---|---|---|
| [1.0.0 · 12 December 2026](https://github.com/elliotglazer/astra-6-3-math/tree/z2-ordinal-analysis-v1.0.0/z2-ordinal-analysis) | [H15, 100 pages](https://github.com/elliotglazer/astra-6-3-math/blob/775506a0bfb42aa4d9f7fe3c3fe1c4beba93c7f5/z2-ordinal-analysis/manuscript/Z2.pdf) · [Original review](https://github.com/elliotglazer/astra-6-3-math/blob/775506a0bfb42aa4d9f7fe3c3fe1c4beba93c7f5/z2-ordinal-analysis/verification/RELEASE.md) | Ordinary bounds, proof transformation, fragments, computation, local reductions, higher types and the first formal checks. |
| [1.1.0 · 16 December 2026](https://github.com/elliotglazer/astra-6-3-math/tree/z2-ordinal-analysis-v1.1.0/z2-ordinal-analysis) | [H21, 129 pages](../../z2-ordinal-analysis/manuscript/Z2.pdf) · [Release record](../../z2-ordinal-analysis/verification/RELEASE.md) | Worked example in §8, new Appendices C–G, additional Lean development and [22-test audit](../../z2-ordinal-analysis/verification/ORDINAL-ANALYSIS.md). |

The bodies of §§2–7, §§9–30 and Appendices A–B carried forward unchanged according to the v1.1 release record. Earlier judgments apply to their own inputs.

## Original research files

Start with the [research notes index](notes/README.md), the [origin and excerpt table](notes/ORIGINS.tsv) and the [download manifest](notes/SHA256SUMS). These 211 files were copied byte-for-byte from the prepared historical supplement. The SHA-256 of the manifest is `372339dfd4d2e6405cb32ad45a28b8ba3d4363f6eeec48568b446f58b0053d57`.

* The four [early mathematical notes](notes/v1.0.0/early), including the [direct countdown](notes/v1.0.0/early/Z2-direct-countdown.txt), let a reader inspect the model-search approach on its own terms.
* The 149 TeX studies include [superseded variants](notes/v1.0.0/studies/variants). Compare the [pivot reduction](notes/v1.0.0/studies/z2-pivot-reduction.tex), [tree calibration](notes/v1.0.0/studies/z2-tree-calibration.tex) and [quantifier-free induction supplement](notes/v1.1.0/studies/Z2-quantifier-free-induction.tex) with the 31 [first-release](notes/v1.0.0/sections) and [second-release](notes/v1.1.0/sections) section drafts combined. Filenames in these directories are historical.
* Fifteen [early](notes/v1.0.0/arguments) and [later](notes/v1.1.0/arguments) argument files are edited selections. The origin table gives coordinates of the passages and hashes the selected text. It does not purport to publish entire source documents for these excerpts. For the other originals and section drafts, the supplement standardizes line endings, the byte order mark, trailing spaces and final newlines. Where source and distributed digests differ, use the table for provenance and the manifest for the distributed bytes.
* The [eight reverse differences](notes/v1.0.0/checkpoints) recover a8 through a1 from the [a9 base](notes/v1.0.0/checkpoints/BASE.txt). Starting from the tagged H15 TeX and applying these in descending order reproduced all eight expected source digests. In forward order a1 through a9 are H7 through H15. These recovered texts need no duplicate copies here. The archive describes earlier proposals without implying there is an exact file here for every H identifier.

The archive excludes confidential material, instructions, third-party texts and arguments for which no separate file survived. The [origin guide](notes/README.md#provenance-and-recovery) explains which materials are excerpts and how to replay the differences. Treat the early conjectures and tentative verdicts as historical evidence. The four early plain-text files retain historical references. References to the original Markdown names for the [combinatorial order](notes/v1.0.0/early/Z2-combinatorial-order.txt) and [direct countdown](notes/v1.0.0/early/Z2-direct-countdown.txt) lead to the text versions linked here. At the first archival revision the old JavaScript demonstrations and separate self-audit named in those files had not been located. Use the released computation guide for the checks actually delivered.

**Correction at revision 2.** The [self-audit of W](r2/early/arai-2311.12459v4-audit/Pi12-CA0-W-self-audit.md), [demonstrations](r2/examples/README.md) and [H0 package](r2/revisions/H0.zip) have since been recovered. The [recovery guide](r2/README.md) and [source table](r2/SOURCES.tsv) document the corrections and remaining gaps. That revision also recovers the exact bytes of all 22 items in the ledger below, including H17–H20. This is a bounded claim about the named files.

## How the argument developed

### H0–H4 · Removing the dependence on formula numbers

The early relative-consistency package and formula-matrix drafts organized requirements by numerical cuts on formula indices. Renumbering formulas could change which requirements a block tested. A proof checker can also enumerate proved orders and recover a supremum without explaining why a stronger comprehension principle needs a larger order. These are the objections behind F01–F05. A uniform revision and a function revision addressed parts of the problem. The released scalar construction uses finite copying. Compare the [exploratory model labels](notes/v1.0.0/arguments/01-model-copying.txt), the [free triangles](notes/v1.0.0/arguments/08-free-triangles.txt) and the [interval argument](notes/v1.0.0/arguments/09-intervals.txt).

A position is a finite triangle of natural numbers. An entry records how many initial colours are present at a pair. A move deletes the last vertex or copies a final block. Between copies, a minimum rule expresses simultaneous edge requirements and a crossing needs a lower colour. With this rule one can compare the histories before introducing the arithmetic language. Width must be recorded even when every column is empty. The comparison with BM4 needs an embedding that distinguishes siblings. A labelling that decreases on edges can still identify two different leaves.

### H5–H15 · From finite copying to a proof analysis

**Lower bound.** The argument in §§2–4 works at each fixed height. Ordered predecessor types and least numerical names yield an omitted type. Pinned earlier data let one insert a copy before that type, preserving the lower-colour comparisons. The least possible last label decreases with a move. This gives proofs for actual bounded cuts cofinal in the proposed order. Proving each such cut well-founded does not prove their simultaneous well-foundedness. The distinction matters in F09. A true arithmetic guard on a minimum principle may fail internally. The product-tree argument can preserve the external supremum without giving permission to drop a guard in a particular proof.

**Upper bound.** In §§5–9 the finite proof instructions commit to a bound before the next challenge. Cuts save continuations. Opening a stored declaration must preserve its earlier parameters and use the caller’s newly bound argument. The finite records and arithmetic check give a primitive recursive descent for arbitrary legal extensions. Apply the construction to the tree of certified decreasing lists of a provably well-ordered presentation. The rank of a list bounds the position of its last element, and its assigned label bounds that rank. This is the other ordinal inequality. On the unary challenge a contradiction proof would give a descending computation. The well-foundedness needed to rule that out is an extra premise. The [finite interpreter](notes/v1.0.0/arguments/02-cut-interpreter.txt) and [cost calculation](notes/v1.0.0/arguments/03-cost-of-copying.txt) isolate different parts of this passage.

**Levels and programs.** For each standard $n\geq 1$ the claimed individual threshold for $\Pi^1_n\text{-}\mathrm{CA}_0$ is height $n+1$, including each fixed width at that height. The next seed offers all positive widths of the preceding bound as immediate choices. Its termination would require the simultaneous assertion. The proof uses actual derivation transformations, including the interpretation of choice at the required level. A conservation theorem for closed conclusions would not alone produce the proof functions. The [program and fragment checks](../../z2-ordinal-analysis/verification/CLAIMS.md) distinguish totality of a specified machine from existence of some implementation computing the same numerical function. A faster program for zero need not certify the termination of another zero program.

**Other conclusions.** F06–F08 and F12–F17 restrict what the reductions and comparisons mean. The contextual normalization theorem uses the specified contractions. The local calculus retains induction and comprehension. The arithmetic output is a separate theorem. For higher types the maps need finite supports, compatibility with embeddings and the specified signed or positive domains. The sharper one-level comparison on all good inputs is confined to $r\leq3$. The signed variants trade effective comparison against recognition of live roots. The project makes no claim of a universal primitive recursive evaluator for every primitive recursive program.

### H16–H21 · Turning objections into tests

| Question | Failure encountered | Change to inspect |
|---|---|---|
| Can the proof translations use the literal matrices? | Recognizing a visited matrix by checking arbitrarily many times is unbounded. Deletions can make an occurrence too narrow to see at its own time. | H16–H17, F20–F21, Appendix C. Use only covered occurrences. In a perpetual run there must be another within the present width many moves. Use a least covered occurrence on a stopped run. This supports the two primitive recursive translations for numerical proofs. |
| Does the proof give a certificate uniformly? | A search for one equational proof after fixing the theorem need not have a primitive recursive bound in varying proof codes. Checking a long finite run gives no identity with a free time variable. | H17–H18, F23–F24, Appendix D. Specialize and eliminate positive-weight cuts with open leaf certificates. Preserve the free variable before specializing the other parameters. |
| Does the descent survive impredicative duplication? | Renaming the caller wholesale could lose the location to which the proof must return. | H18, F27, §8.2. The [worked trace](../../z2-ordinal-analysis/verification/PROBES.md) follows two consumers of one token, with a returned argument and equality. The uniform theorem still needs C08–C10. |
| Are the graph comparisons reversible? | A proposed ambiguity at fixed digit and pivot was an error. The entry from the first to the second copy head determines the threshold. | H21, F30, Appendix E. Extend the reverse embedding to all free histories. Recognition still requires a full replay, since independently erasing another crossing can leave the threshold unchanged. |
| What if the budget falls or the path has to be computed? | Greedy play at the given budgets need not maximize length. A computably bounded tree of unbounded height need not have a computable path. | H19–H21, F28–F29, Appendix G. Use running maxima and a complete start, allowing both data to change. For oracle plays recheck earlier negative answers against an increasing search bound. |

## Four meanings of termination

The most consequential change after H15 is the separation of a finite consistency obstruction from broader termination principles. The proof uses the same copying mechanism at several levels. The [termination note](notes/v1.1.0/arguments/01-termination-and-consistency.txt), [assumptions](notes/v1.1.0/arguments/02-assumptions.txt) and [transition tables](notes/v1.1.0/arguments/03-transition-tables.txt) record the distinctions under development.

| Test in the manuscript | Strength claimed | Base |
|---|---|---|
| No finite certificate in the specified equational calculus declaring a unit-budget start perpetual | Consistency of $Z_2$ | PRA |
| Termination from every unit-budget start | Reflection for proofs of totality of a specified program | PRA |
| No perpetual safe play computable in the $k$th jump, for each externally fixed $k\geq 0$ | $\Pi^0_{k+3}$ reflection for $Z_2$ | $\mathrm{ACA}_0$ |
| Every infinite play for a finite transition table witnesses a reachable marked cycle in the starting data | Reflection for proofs of tree pathlessness | $\mathrm{ACA}_0$ |

Appendix D connects the first two rows. Let the obstruction test admit one additional true nonhalting equation at a time. Persistence of exclusion under every such addition has the strength of the second row. The finite test itself need not determine which candidate equations are true.

**What justifies the premise?** Appendix F argues directly for graph termination, keeping the proof calculus out of that argument. Its first route uses classical Kripke–Platek set theory with Infinity and an ordinal admitting no injection into the natural numbers. Those resources already permit a separate construction of a set $\omega$-model of $Z_2$. The other route assumes the stated recursion and selection principles on inductively generated trees. These are significant costs. The consistency evidence is relative to accepting such resources independently. There is no claim that either argument lowers the consistency strength. Compare [the probes](../../z2-ordinal-analysis/verification/PROBES.md), F22, F25–F26 and [the protocol on consistency](../../z2-ordinal-analysis/ordinal-analysis-protocol/CONSISTENCY.md).

## Verification boundary and next work

The [Ordinal Analysis Protocol](../../z2-ordinal-analysis/ordinal-analysis-protocol/README.md) is versioned separately. Its [completed run](../../z2-ordinal-analysis/verification/ORDINAL-ANALYSIS.md) records what each test covers. The [computation guide](../../z2-ordinal-analysis/verification/COMPUTATIONS.md) records the standalone and ordinal Lean builds, the added [induction modules](../../z2-ordinal-analysis/verification/lean/Induction), kernel replays and finite examples. The three aggregate checks request 125, 12 and 32 statements respectively. They provide evidence for selected formalized lemmas. In particular, Lean checking a statement with an arithmetic interpretation as parameter does not itself furnish the claimed PRA derivation. A package hash or PDF comparison checks a different property again.

A reader can check the [manifest](../../z2-ordinal-analysis/SHA256SUMS), run the record and negative controls as in [R03](../../z2-ordinal-analysis/verification/RELEASE.md), then rerun the proof and program tests separately. The most useful mathematical checks are to reconstruct the finite-record descent on a duplicated impredicative call, test the top-row allocations in the fixed fragments with variable width, follow the proof-code dependence of Appendix D, and compare the two induction warrants in Appendix F against explicit axioms. The distinction between pointwise higher-order comparisons and natural embeddings is another independent review target.

## Revision ledger

The following identifiers and original SHA-256 values come from the [revision history](../../z2-ordinal-analysis/verification/FINDINGS.md). They identify the historical objects examined for the release. A record for a family of proposals need not be the exact pagination that an earlier reader saw. The dates of the two tags are established above. The identifier order by itself does not supply a calendar date for each intermediate version. This guide is a retrospective account from the recorded evidence. It reproduces no correspondence, reader reports or outside manuscripts.

| ID | Historical object | Source SHA-256 |
|---|---|---|
| H0 | Early relative-consistency package | `a3e38130b92e26971df8d80f7322bc962c20225f6704bb0bc2c7ad7cf56a2d03` |
| H1 | Formula-matrix manuscript | `af4b10e0e27d045c2f6ddcb08fbd95c5cbf9ed13b650acdad70e01ff78c9e7b4` |
| H2 | Uniform formula-matrix revision | `05a6c5936f81b9a00f73fe5c85b4d01a6e069d9d2aa74eaf20f269d5daa01ef6` |
| H3 | Function revision | `e3d0afba925e65c7b3206c3e471a3eb57f1cfda0dafcdd5fa0c6be94e60efeba` |
| H4 | Earlier finite copying manuscript | `19ff6f3ae2e02c6a018be571dfc735eff71901c76dbdd65ed5b7b463779e16e9` |
| H5 | 85-page draft | `83e052bf4120fdbbbef90d0e1a8683c13bceee56315a360c2d8d73571d39418a` |
| H6 | 90-page draft | `3323888d25b854780b9273dbbac5623d7bbe41ffaa2346a839a1ca9155f53f75` |
| H7 | First 97-page revision after the source check | `78740c7d123a05e32a29239f9bbe5245b466fc4be22f5f0aeace2fc03b008f38` |
| H8 | Fixed programs, tree domains and matrix representatives | `cd788482b0295c02b31a6716bea4e1da317a48475baf908b05962849e359eb1f` |
| H9 | Sharp-row execution and proof-term conventions | `f8ec69cd2fac577b8a971141396878b78c5c430520987fc83dd98fcf3e59a684` |
| H10 | Higher-type comparison and qualification of the first cycle | `0cf0ebc85d3efe087ef3f469bf401af359594097248493518b70bd09ec8570f3` |
| H11 | 99-page revision with corrected source locations and navigation | `6a2be0b6bed6f0f4e5ed72f628526118b9688a9868d5cdf4638dff0e8e89d840` |
| H12 | Addition of the special comparison | `079e4ce3ecf6081ea78bfc6e5d0b5d9b43b00699d7e1abd734e8091f4f7f4bf6` |
| H13 | 100-page revision with normal-form details | `8a6b0086d592b216d6e6894bdae8287d1cea0b268680a578ea7805f755fd8110` |
| H14 | Closure of auxiliary parameters | `3efa6d6de854840f7a84d0931b33ae216dbdb5ad38333c907142dc8c006429fc` |
| H15 | [Positive-width and soundness hypotheses](https://github.com/elliotglazer/astra-6-3-math/blob/775506a0bfb42aa4d9f7fe3c3fe1c4beba93c7f5/z2-ordinal-analysis/manuscript/Z2.tex) | `8816ac47e09a469ebefdb2057fdf6816b651f61d7be24f0d093944e06e931404` |
| H16 | Initial separate paper on quantifier-free induction | `8084a0b89e8e0ab50d72011130a427aeb14a3e29dfbe55a028a89c81cd2d2446` |
| H17 | First assembled proof of the obstruction, network result and warrants | `04a55a671d7df44d3dd6d4ceb51adcaafcc43f9bf46d5e55d6bd3d95817c6ede` |
| H18 | Repeated-use example, syntactic proof of D.3 and the added equation | `5acefb0fa6c091d912b8923b6e0d48e9558bc14f83e0cee2a9d63d154c40cdf4` |
| H19 | Computable and oracle plays | `9ee1b01fafc35fe876b96eddbebfd29752c74637489e9802b5a93e591d35e9e3` |
| H20 | Changing budgets, formal comparison and explicit reflection base | `d09c65f770c598fb27aefa6ce6ba8127cb274d79b567871130378a50c4ed2bd1` |
| H21 | [Direct embedding of all free histories into network histories](../../z2-ordinal-analysis/manuscript/Z2.tex) | `10e09d65e7eee1462e164eef2b948f9d0825039c890ce53c414def90dc099559` |
