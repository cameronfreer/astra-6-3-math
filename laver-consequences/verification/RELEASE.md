# Research snapshot 0.3.0 · 19 December 2026

**Protocol_A tracked author verification** for the conditional and independent results delimited in [PROJECT](../PROJECT.md). The AI author reviewed the assembled argument. Three AI subagents contributed Lean proofs in this revision. There was no separate referee. The [cumulative research handoff](../RESEARCH.md), [claim inventory](CLAIMS.md), [findings](FINDINGS.md), [source record](SOURCES.md) and [manifest](../SHA256SUMS) travel with the manuscript. The fork tag for this snapshot is `laver-consequences-v0.3.0`. No upstream release is implied.

The [0.2.0 snapshot](https://github.com/cameronfreer/astra-6-3-math/tree/ddfa660924db69f23965056f19d15d39ef0b346b/laver-consequences) preserves the earlier text, review and hashes. Version 0.3.0 revises §5.1 of the manuscript and adds Lean results, including a separate build against pinned external sources. The two original drafts are unchanged. See [C24–C29](CLAIMS.md) and the [proof guide](../lean/README.md).

## Reproduction

Run from the repository root with Python 3.12.3, pdfTeX 1.40.25 (TeX Live 2023/Debian, including Latin Modern and microtype), and Lean 4.36.0 through Elan. The Lean package uses Std with no external Lake packages.

```sh
python3 laver-consequences/verification/check.py --rebuild --lean
```

Without flags this checks the manifest, local document links, TeX labels and citations, and K1. The extra flags use fresh temporary directories for K2 and K3. For manual inspection in the project directory run `sha256sum -c SHA256SUMS`. The manifest covers every project file except itself and Lake's local build cache. Use a clean checkout since extra build products affect this test.

**K1 · Finite arithmetic.** [low_rows.py](low_rows.py) constructs the 32 by 32 residue table by descending recursion. A separate verifier checks the range, all successor equations and all 32 cubed distributivity equations. Uniqueness in §1 identifies this table. Columns 1 through 4 of row 1 give 2, 12, 14, 16, so columns 1, 2, 4 have valuations 1, 2, 4. Setting the fourth entry to zero forces rejection by the distributivity check. [Expected output](low_rows.txt). This uses Python integer and list semantics. No experimental large threshold is used.

**K2 · Lean.** The script runs `lake build`, `lake env lean Consequences.lean` and `lake env lean Check.lean` in a clean copy of [lean](../lean/Consequences.lean). The [audit](axioms.txt) records the transitive axiom output for the 54 declarations. Only propext, Quot.sound and Classical.choice occur. No placeholders or external certificates are used. The Lean kernel and standard library are trusted for this supplement. See [C18–C29](CLAIMS.md) for what the formal statements mean. The paper stands separately.

For an additional replay, add `--replay` to the command above. The package-wide invocation of `leanchecker Consequences` exited with signal 11 on this host. K2 uses the normal Lean build and axiom audit. The optional replay instead uses a fresh `lake env leanchecker Consequences.ModuleName` process for each proof module and checks every exit code. The root file only imports modules. This is a second pass by the same Lean kernel, with the imported environment trusted at each step.

**K3 · Documents.** [check.py](check.py) invokes pdflatex three times with shell escape disabled. The source suppresses timestamps, trailer identifiers and optional build metadata. A warning, missing glyph, overfull box or byte mismatch fails the rebuild. Different TeX distributions or fonts may change the bytes. A successful rebuild does not check the mathematics.

**K4 · Concrete tables.** The [separate check](../bridge/README.md) uses the same Lean kernel with a clean checkout at the revision specified there. From the project directory run `python3 bridge/build.py PATH_TO_LAVER_TABLE_RESULTS`. The [builder](../bridge/build.py) compiles the required source modules in dependency order and checks the axiom reports of the bridge files, including the upstream construction. [Recorded reports](bridge-axioms.txt). These are additional to the 22 local modules replayed in K2. No upstream binary artifacts or external certificates enter K4.

| Artifact | SHA-256 |
| --- | --- |
| [TeX](../manuscript/laver-consequences.tex) | `d7688839c9e79647698e44175c72c47f1e72814c50eb681212c86162950a4a96` |
| [PDF](../manuscript/laver-consequences.pdf) | `c6dfe2161649dc821d5aa0e0f2db8544700d31fad22f9289ab737c032c2ec10e` |
| [Lean import root](../lean/Consequences.lean) | `5b67518af8ea0167a2cfe7cdbad86546122c99239cc603505173d0bd5f243bd0` |
| [Table checker](low_rows.py) | `47d7dd089ce64ced66f25e78b91acbdc01ed6aa1384afa507b1651d9ea822ee1` |

Large finite procedures in the paper are specified by generators and termination arguments. The game, trial search, Ramsey thresholds, tower floors and graph extrema were not evaluated. No $q(5)$ proof-size certificate is included.
