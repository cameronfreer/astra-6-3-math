# Computational evidence

The mathematical implications in §§1–30 and Appendices A–G are proved on paper. None takes a numerical experiment or an unproved computer search as a premise. The formal assertions in §31 have the more limited meaning set out there and in [C50 and C68](CLAIMS.md). The following procedures distinguish a rebuild of proofs, a replay with the same kernel, and an integrity check on archived transcripts. All paths are relative to the directory containing [PROJECT.md](../PROJECT.md).

## E01 · Reproduction environment

* The release runs used Windows x86-64, Python 3.12.14 with the standard library, and Git 2.50.1.windows.1. All Lean invocations used the actual compiler paths. Supply the corresponding absolute paths including `.exe` on Windows. Use an empty work directory outside the release. Build each of the three developments in its own empty directory. Files produced by the two Lean versions are incompatible.
* The [standalone project](lean/Pivot/README.md) and the [induction and graph proofs](lean/Induction) used Lean 4.33.0, `d8b18978322de05a8f3dba51ef03cf5461676c17`. The [ordinal adapters](lean/Ordinal/README.md) and both theorem projects used Lean 4.33.0-rc1, `62eed1db4d67327ec8120be05f1a1b0847d74561`. The target in both cases was `x86_64-w64-windows-gnu`. Each toolchain supplies its own `leanchecker`. No local proof build requires a network connection after dependency preparation.
* The following commands use shell notation. Change the first three values. The Python drivers set the library search paths for the chosen builds. If using Elan, `elan which` with the appropriate toolchain can locate the compiler. Supply the resolved binary, since the replay driver finds the checker in the same directory.

```sh
W=/absolute/path/to/empty-work-directory
LEAN=/absolute/path/to/lean-4.33.0/bin/lean
RC=/absolute/path/to/lean-4.33.0-rc1/bin/lean
B="$PWD/verification/lean"
P="$W/pivot"
U="$W/upstream"
O="$W/ordinal"
ROWS="$W/rows/bms-bounds"
PKG="$ROWS/.lake/packages"
```

The inputs to the runs are the files hashed by [SHA256SUMS](../SHA256SUMS), the indicated toolchains, and the external sources and libraries pinned in E03. Within Lean source and log tables `sha256_lf` denotes SHA-256 on bytes with CRLF converted to LF. The release manifest always uses exact file bytes.

## E02 · Standalone finite reduction

```sh
python -B "$B/Pivot/check.py" --lean "$LEAN" --build "$P"
python -B "$B/replay.py" Pivot --lean "$LEAN" --build "$P" --compare
```

The [build driver](lean/Pivot/check.py) checks the hash of the reference file and compiles all 195 modules in dependency order with only the build directory on `LEAN_PATH` in addition to the toolchain. Each compile runs with `-j1`. It checks the axiom list against each explicit request. The release build completed all 195. The 123 local requests are augmented with `FiniteCopy.Proof.extract_result` and `FiniteCopy.Proof.height_barrier` in the aggregate. See the [files and hashes](lean/evidence/Pivot-modules.tsv), [module output](lean/evidence/Pivot-logs.txt), [125 types and axiom reports](lean/evidence/Pivot-statements.txt) and [replay result](lean/evidence/Pivot-kernel.txt). SHA-256 of the type and axiom transcript is `6ca6d7e21e476cf7a454013a28a12d8a3b7713191ff9593826969f23f2bc2c21`.

Read the types with the arithmetic signature, proof acceptance, variable and width conventions in §31. The accepted-tree descent and the order on moves have explicit hypotheses. The finite proofs establish no assertion that a particular paper proof has been formalized in PRA. [C50](CLAIMS.md) identifies the maps of the paper that these formal results check.

The five executable examples below reproduce during compilation. They check the observed behavior of selected transformations. Universal assertions require the theorem proofs.

| Input and implementation | Output | Interpretation |
| --- | --- | --- |
| [PivotExample](lean/Pivot/PivotExample.lean), `report 17` | `(17, 21, 0, 7, 1, true)` | Wrapped cut rank and seed height, compressed cut rank and seed height, number of instances, acceptance. |
| [PivotCutTests](lean/Pivot/PivotCutTests.lean), `runNormal eq_ok` | `(1, 0, 14, true)` | Input cut count and rank, output length including facts, acceptance of the readback. An atomic cut has rank zero. |
| Same, `binderRun` | `(0, 0, 38, true)` | The same fields for equality transport through a binder. |
| Same, `highRun 17` | `(7, 17, 85, true)` | The same fields for the wrapped search proof. |
| [PivotFragmentTest](lean/Pivot/PivotFragmentTest.lean), `report` | `(46, 1, true, false, true)` | Output length, number of matrices, occurrence of the instance at 37, occurrence of its uninstantiated source, acceptance of the readback. |

## E03 · Rebuild the external inputs to the ordinal comparison

Use the exact [finite-row revision](https://github.com/hzyhhzy/proof-theoretic-ordinal-results/tree/837d7d02f96a1955b1a72ae97658fa267fb45a3b/bms-bounds). Its [Lake manifest](https://github.com/hzyhhzy/proof-theoretic-ordinal-results/blob/837d7d02f96a1955b1a72ae97658fa267fb45a3b/bms-bounds/lake-manifest.json) pins the [full comparison](https://github.com/apgoucher/z2_eq_bm4/tree/fd800eccc0d345f9d23dddbe86781d92c0de86b0) and Mathlib `eba3d887fc52c98627f4b81507c0efc3096e91b9` together with the other dependencies. Use the `lake` for the pinned toolchain. From a fresh directory, the dependency preparation is

```sh
git clone https://github.com/hzyhhzy/proof-theoretic-ordinal-results.git "$W/rows"
git -C "$W/rows" checkout --detach 837d7d02f96a1955b1a72ae97658fa267fb45a3b
(
  set -e
  cd "$ROWS"
  lake exe cache get Mathlib.Computability.RE Mathlib.Computability.Primrec.List \
    Mathlib.Logic.Godel.GodelBetaFunction Mathlib.SetTheory.Ordinal.Family
  python -B Upper/prepare.py "$PKG/z2_eq_bm4"
  python -B Upper/prepare.py "$PKG/z2_eq_bm4" --check
)
```

The release run used a source tree obtained by Git object identity and a separate existing package directory at the manifest revisions. One can therefore set `PKG` to such a directory. The preparation script reads the pinned Git objects and checks the 35 generated modules against the hashes in `Upper/fork-edits.json`. All 35 are in the dependency closure. No external checkout or Mathlib cache is supplied in this release.

```sh
python -B "$B/rebuild_upstream.py" --rows "$ROWS" --packages "$PKG" \
  --lean "$RC" --build "$U" --jobs 2
python -B "$B/collect_upstream.py" --build "$U"
```

The [driver](lean/rebuild_upstream.py) traverses local imports from `Z2BM4.Equality`, `RowLimit` and `Forest`. It compares [the ordered table of inputs](lean/evidence/upstream-sources.tsv) before compilation and checks the package revisions. The table includes five metadata or preparation files. Its SHA-256 is `317c377e8a0b3031b80ebb061a4e0685ad3a5cc893520af1a6787960c654fc22`. The compiler builds into an empty directory. The search path omits all old objects of both theorem projects. It uses installed artifacts of their library dependencies. Jobs have separate module logs. The sequential order of completion of unrelated jobs is immaterial.

The run completed 216 modules of the full comparison and 239 of the finite-row project. The [collector](lean/collect_upstream.py) requires all 455 nonempty objects and reads every log in table order. There were 243 axiom reports from 134 modules. The other logs were empty. The [complete nonempty output](lean/evidence/upstream-logs.txt) has SHA-256 `4eb2253b56d1cffe20adc19fdf9688f2b955ca9dcd24b78215cd591c1267879f`. The two identities actually used in the adapters are queried explicitly in E04.

## E04 · Compare ordinal statements

```sh
python -B "$B/Ordinal/check.py" --rows "$ROWS" --packages "$PKG" \
  --upstream "$U" --lean "$RC" --build "$O"
python -B "$B/replay.py" Ordinal --rows "$ROWS" --packages "$PKG" \
  --upstream "$U" --lean "$RC" --build "$O" --compare
```

The [driver](lean/Ordinal/check.py) built 73 modules into a fresh directory, 68 shared sources from Pivot plus 5 from Ordinal. The local [reference adapter](lean/Ordinal/BM4Reference.lean) imports the upstream BM4 module to keep the type identities the same. There are ten local requests. The replay adds `Z2BM4.z2_eq_bm4` and `BMSBounds.pto_eq_next_row`. See the [files and hashes](lean/evidence/Ordinal-modules.tsv), [module output](lean/evidence/Ordinal-logs.txt), [12 types and axiom reports](lean/evidence/Ordinal-statements.txt) and [replay result](lean/evidence/Ordinal-kernel.txt). SHA-256 of the type and axiom transcript is `6933c14e54adf03b61b9697ff1b19adb081b0e367efec421059e7e1e3245fd7c`.

The fragment equality here has the hypothesis 1 ≤ n. The interval starts at the finite-row ordinal itself and ends just before the next. The adapter's ordinal is the one specified by the external theory project. [S02](SOURCES.md) and [C12, C26, C50](CLAIMS.md) address the comparison with the paper's conventions. In particular the adapter does not certify an individual unguarded well-order proof in a subsystem.

## E05 · What the replay verifies

The [replay program](lean/replay.py) writes a short module into each build directory. It imports each locally compiled module in dependency order. The module runs `#check` and then `#print axioms` on the sorted union of the local requests and the two extra names specified for that build. The program then invokes the corresponding compiler's checker in that directory, with the same library path.

```text
leanchecker --fresh ProofInventoryPivot
leanchecker --fresh ProofInventoryOrdinal
```

The mode was checked in `replayFromFresh` of `LeanChecker.lean` in both installed toolchains. It replays the constants including imports into a fresh environment using Lean's own kernel. Both invocations exited with code 0 and empty output. The two kernel records include the SHA-256 of the generated source and of the combined diagnostic stream. The aggregate reports use only subsets of `propext`, `Classical.choice` and `Quot.sound`. These are dependency reports for the named declarations. They do not assert an absence of other declarations in the installed libraries.

The first production of transcripts omitted `--compare`. With that flag, each newly generated set of four reports is also compared against this release. No `--inspect` shortcut substitutes for compilation or replay. The generators operate on the specified sources with their actual import and directive syntax. They are not general parsers for Lean. Trust in the formal checks includes the toolchains, kernel, runtime, supplied libraries, build environment and correspondence of the formal statements with the intended assertions. There is no separate proof checker or formal metaproof about the compiler. No numerical tolerance or probabilistic acceptance criterion enters the checks.

## E06 · File integrity, invalid inputs and the manuscript

```sh
python -B verification/check.py
python -B verification/check.py --negative --rebuild
```

The [inventory check](check.py) requires all released files in the manifest other than the manifest itself. It excludes Git metadata and Python bytecode cache directories. It checks the article's literal label and citation syntax, the local modules, the logs, the aggregate statement inventories, the generated source digests, the kernel records and the external pin table. This compares archived data. E02–E05 and E07 give the commands to rerun the proofs. E09 covers the further checks in this release.

The negative tests use temporary files or in-memory copies. The script rejects each of the following and checks the corresponding positive controls where applicable.

1. A byte change under an unchanged checksum.
2. A repeated manifest path.
3. A different BM4 reference.
4. An unapproved axiom at the module check.
5. An omitted report for a requested name.
6. The placeholder axiom `sorryAx`.
7. An unapproved axiom at the aggregate check.
8. A duplicate aggregate record.
9. A missing label that the manuscript references.

The rebuild uses MiKTeX-pdfTeX 4.21 (MiKTeX 25.3), the installed AMS article class, fonts and packages, and Poppler `pdftoppm` 26.11.0. No supplemental bibliography or figure files are needed. The driver runs three passes of `pdflatex -no-shell-escape -interaction=nonstopmode -halt-on-error Z2.tex` on the exact source in an empty temporary directory. It examines the final log, allowing the MiKTeX message that shell escape is disabled. It renders the archived and rebuilt PDF with `pdftoppm -scale-to 1200` and compares the SHA-256 of every PPM file in numerical order.

In [release 1.0.0](https://github.com/elliotglazer/astra-6-3-math/tree/z2-ordinal-analysis-v1.0.0/z2-ordinal-analysis) the source had 209 distinct labels and 16 bibliography entries. All nine rejection tests passed. All 100 page images agreed. The SHA-256 of the ordered list of lowercase page hashes, each terminated by LF, is `ecb355312459fcb6e208d69ca9b02756001a52cf92a60747bf0174a2208f48a9`. Document dates can alter PDF bytes. Different fonts or renderers can change page images. Inspect differences before attributing them to the mathematics.

## E07 · Induction, networks and the crossing condition

Use the release directory and the variables of E01. The new development uses the same Lean 4.33.0 binary as the standalone reduction, without Mathlib or the separate ordinal projects.

```sh
python -B "$B/Induction/check.py" --lean "$LEAN" --build "$W/induction" --compare
```

For just the first stage use a different empty directory.

```sh
python -B "$B/Induction/check.py" --lean "$LEAN" --build "$W/graphs" --graphs-only
```

The [driver](lean/Induction/check.py) reads the pinned Pivot source table to check the inputs. It copies only the [18 files in the first stage](lean/evidence/Induction-isolated.txt) to the isolated source directory, with the work directory as the only additional Lean search path. Thirteen graph and tree files come from Pivot. The five others are Permissions, Networks, FreeGraphs, NetworkTermination and ActiveLetters. The replay `leanchecker --fresh ActiveLetters` exited 0 with empty output before any BM4 or sequent module was compiled in that build. The optional first-stage command ends here. The standard library, kernel and the assumptions used by Lean remain in scope. This is a check on mathematical dependencies. The Python build driver can read the release.

The full build continues to 69 modules in total. Of these 59 are pinned inputs from Pivot and ten belong to [Induction](lean/Induction). The resulting reports are the [module table](lean/evidence/Induction-modules.tsv), [local logs](lean/evidence/Induction-logs.txt), [32 statement and axiom checks](lean/evidence/Induction-statements.txt), [aggregate replay](lean/evidence/Induction-kernel.txt) and the first-stage record above. The aggregate source is regenerated by [replay.py](lean/replay.py). Its replay `leanchecker --fresh ProofInventoryInduction` returned 0 with empty output. A second run from a separate empty directory with `--compare` matched the archived reports. SHA-256 of the statement transcript is `57d139c77e30d2a423abb97afb427b3dc1044af603a128bfb79bcea7f1b8c556`.

[CheckInduction](lean/Induction/CheckInduction.lean) has 16 type ascriptions and traverses proof dependencies for 12 declarations. For the latter it checks a list of required operations and excludes specific prior general termination and clock theorems. For example the changing-budget comparison uses the finite prefix calculation. The scan follows opaque values as well as types. These tests can detect an unintended argument via known termination theorems. They do not exclude every conceivable proof using other results of similar strength. See §31 and C68 for the formal statements, offsets, and remaining paper proofs.

## E08 · Finite probes

```sh
python -B verification/networks.py --example
python -B verification/networks.py
python -B verification/identity.py
```

The [network calculation](networks.py) compares reachability with a search on pairs of a vertex and a bit recording whether a mark has been seen. For Example E.4 it prints weights 2, 2, 1 and widths 2, 2, 3, 2, 1, 0. The added return permits a loop. At budgets 1, 0, 0, 0 the two resulting widths at each successive time are (3,4), (2,3), (1,2), (0,1). This checks the counterexample following Lemma G.1. Five malformed inputs are rejected. Replacing strict reachability by weak reachability allows the forbidden one-letter loop.

The full run counted the following objects. Each range is finite and stated so the output can be checked independently.

| Inputs | Check | Counts |
|---|---|---|
| All pairs of adjacency tables on 0, 1 or 2 letters | Cycle criterion and weights | 261 tables, 35 safe. Across the tables, 98 safe letters and 418 unsafe ones. |
| Widths 1 through 3, all starts with safe active table, digits 0 and 1 | Projection of all legal replies to a numerical cover | 1,951 starts, 16,769 replies |
| All safe tables above, triangles of width 3 within table height, digits 0 and 1 | Realize free moves by a chain | 1,585 moves |
| All safe tables, maximum widths 0 through 2, initial budgets 0 and 1 | Compare the first empty levels through step 5 with greedy deadlines | 210 comparisons, all reached the empty level |
| Same widths, binary budgets of lengths 0 through 4 | Compare against the running maximum. Require equivalence for each nondecreasing list. | 3,255 lists with table and width, 1,575 nondecreasing |
| All triangles of widths 0 through 4 with entries 0 through 3, digits 0 through 3 | Line rule, inverse by reading the two heads, local order and first unequal entry | 4,166 starts, 60,055 moves and 27,945 adjacent threshold splits |

The last check also tries a line move from the two-vertex start of height two at digit two with the crossing from 0 to 2 erased. The pair of first heads still has entry one. Replaying that free move would give a one at the erased pair. The example is a legal network move outside the image of the free embedding.

The [equation checker](identity.py) uses the fragment of the calculus of D.2 needed for the width recurrence of the changed rule in Appendix F. It builds and checks 50 lines concluding that the empty-width indicator vanishes with time free. It also tests simultaneous substitution and rejects 13 damaged certificates or conclusions. The identification with the modified graph rule uses the proof of completeness of each successive graph in F.2. The file does not implement the full transformations of D.3–D.6. Neither sample run is a premise for a universal assertion.

## E09 · Protocol and release verification

### Handoff supplement · 16 December 2026

The tagged [E09 record](https://github.com/elliotglazer/astra-6-3-math/blob/79b939bcee618a1ecf38f9e77940d020ae1b3bb2/z2-ordinal-analysis/verification/COMPUTATIONS.md) used [the 1.0 checker](https://github.com/elliotglazer/astra-6-3-math/blob/79b939bcee618a1ecf38f9e77940d020ae1b3bb2/z2-ordinal-analysis/ordinal-analysis-protocol/audit.py). The supplemental [1.1 checker](../ordinal-analysis-protocol/audit.py) adds four handoff fields. Its self-test includes ten damaged records, fourteen command-line checks and the same 396 changes of test status and profile. A reported pending or missing handoff still permits an assessment of the mathematical profile. With `--release` either status gives exit 1. The software checks the two link fields syntactically. Inspect the [guide](https://github.com/elliotglazer/astra-6-3-math/blob/z2-research-handoff-2026-12-16-r2/research/z2-ordinal-analysis/RESEARCH.md), [notes](https://github.com/elliotglazer/astra-6-3-math/blob/z2-research-handoff-2026-12-16-r2/research/z2-ordinal-analysis/r2/README.md) and [example results](https://github.com/elliotglazer/astra-6-3-math/blob/z2-research-handoff-2026-12-16-r2/research/z2-ordinal-analysis/r2/examples/README.md) separately.

From the repository root at `z2-research-handoff-2026-12-16-r2` the following commands check the two inventories, the history and the supplemental record. The historical material has a separate manifest. The first command requires the original Git tags.

```sh
python3 -B research/verify.py --tags
python3 -B research/z2-ordinal-analysis/r2/replay.py
python3 -B z2-ordinal-analysis/verification/check.py --negative --examples
python3 -B z2-ordinal-analysis/ordinal-analysis-protocol/audit.py check z2-ordinal-analysis/verification/ORDINAL-ANALYSIS.md --require full --release
```

### Original release checks

```sh
python -B ordinal-analysis-protocol/audit.py selftest
python -B ordinal-analysis-protocol/audit.py check verification/ORDINAL-ANALYSIS.md --require full
python -B verification/check.py --negative --examples --rebuild
```

The [original portable checker](https://github.com/elliotglazer/astra-6-3-math/blob/79b939bcee618a1ecf38f9e77940d020ae1b3bb2/z2-ordinal-analysis/ordinal-analysis-protocol/audit.py) checked fields and profile membership. Its synthetic tests rejected the blank form and five corruptions. They changed each of the 22 statuses in turn to each nonpassing status, checking all six profiles. The command-line tests also exercised initialization, rejection of an unfilled form and refusal to overwrite. With just OA10 open a record can support the Gentzen wording but cannot support the evidence or full wording. The [original run](https://github.com/elliotglazer/astra-6-3-math/blob/79b939bcee618a1ecf38f9e77940d020ae1b3bb2/z2-ordinal-analysis/verification/ORDINAL-ANALYSIS.md) has 22 author passes at their specified scopes. No statement is verified by counting these passes.

This version repeats E02–E04 against the archived reports and includes the new build in E07. The file checker now includes the isolated graph report and the twelve dependency summaries. Two additional deliberate failures substitute a wrong isolated input and remove the closing report line. It checks local links, entry numbering, manuscript file hashes and the six profiles required by the reported statuses. The eleven rejection tests are separate from E08 and the protocol self-test.

In version 1.1.0 the source has 254 distinct labels and 17 bibliography entries. With the settings of E06 all 129 rendered pages agreed on a clean build. The SHA-256 of the ordered LF-terminated list of page hashes is `a76761d24c34435ba3bbba2173eae6dc7dd8fe5c84134940c083606e65d3f48d`.
