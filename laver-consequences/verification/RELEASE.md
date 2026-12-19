# Research snapshot 0.5.0 · 19 December 2026

**Protocol_A tracked author verification** for the conditional and independent results delimited in [PROJECT](../PROJECT.md). The AI author reviewed the assembled argument. Three AI subagents contributed Lean proofs in 0.3.0. There was no separate referee. The [cumulative research handoff](../RESEARCH.md), [claim inventory](CLAIMS.md), [findings](FINDINGS.md), [source record](SOURCES.md) and [manifest](../SHA256SUMS) travel with the manuscript. The fork tag for this snapshot is `laver-consequences-v0.5.0`. No upstream release is implied.

The [0.4.0 snapshot](https://github.com/cameronfreer/astra-6-3-math/tree/b7e839ba3b9e25ad51129c23d2314c450d8226f0/laver-consequences) preserves the earlier manuscript and its review. This version leads with the TREE and Hindman example, gives an index for iterated requests and adds a numerical two-color bound. One contributing AI agent developed the finite coloring argument and checked §5.3. See [C33–C39](CLAIMS.md) and [I19–I22](FINDINGS.md). The formal supplement is unchanged.

## Reproduction

Run from the repository root with Python 3.12.3, pdfTeX 1.40.25 (TeX Live 2023/Debian, including Latin Modern and microtype), and Lean 4.36.0 through Elan. The Lean package uses Std with no external Lake packages.

```sh
python3 laver-consequences/verification/check.py --rebuild --lean
```

Without flags this checks the manifest, local document links, proof map numbering and source lines, TeX labels and citations, and K1. The extra flags use fresh temporary directories for K2 and K3. For manual inspection in the project directory run `sha256sum -c SHA256SUMS`. The manifest covers every project file except itself and Lake's local build cache. Use a clean checkout since extra build products affect this test.

**K1 · Finite arithmetic.** [low_rows.py](low_rows.py) constructs the 32 by 32 residue table by descending recursion. A separate verifier checks the range, all successor equations and all 32 cubed distributivity equations. Uniqueness in §1 identifies this table. Columns 1 through 4 of row 1 give 2, 12, 14, 16, so columns 1, 2, 4 have valuations 1, 2, 4. Setting the fourth entry to zero forces rejection by the distributivity check. [Expected output](low_rows.txt). This uses Python integer and list semantics. No experimental large threshold is used.

**K2 · Lean.** The script runs `lake build`, `lake env lean Consequences.lean` and `lake env lean Check.lean` in a clean copy of [lean](../lean/Consequences.lean). The [audit](axioms.txt) records the transitive axiom output for the 58 declarations. Only propext, Quot.sound and Classical.choice occur. No placeholders or external certificates are used. The Lean kernel and standard library are trusted for this supplement. See [C18–C32](CLAIMS.md) for what the formal statements mean. The paper stands separately.

For an additional replay, add `--replay` to the command above. The package-wide invocation of `leanchecker Consequences` exited with signal 11 on this host. K2 uses the normal Lean build and axiom audit. The optional replay instead uses a fresh `lake env leanchecker Consequences.ModuleName` process for each proof module and checks every exit code. The root file only imports modules. This is a second pass by the same Lean kernel, with the imported environment trusted at each step.

**K3 · Documents.** [check.py](check.py) invokes pdflatex three times with shell escape disabled. The source suppresses timestamps, trailer identifiers and optional build metadata. A warning, missing glyph, overfull box or byte mismatch fails the rebuild. Different TeX distributions or fonts may change the bytes. A successful rebuild does not check the mathematics.

**K4 · Concrete tables.** The [separate check](../bridge/README.md) uses the same Lean kernel with a clean checkout at the revision specified there. From the project directory run `python3 bridge/build.py PATH_TO_LAVER_TABLE_RESULTS`. The [builder](../bridge/build.py) compiles the required source modules in dependency order and checks the axiom reports of the bridge files, including the upstream construction. [Recorded reports](bridge-axioms.txt). These are additional to the 23 local modules replayed in K2. No upstream binary artifacts or external certificates enter K4.

| Artifact | SHA-256 |
| --- | --- |
| [TeX](../manuscript/laver-consequences.tex) | `98665f701e04ad4047f6df107cddaeeccd7cf9f6fdf3f3404c35ba441f5433e7` |
| [PDF](../manuscript/laver-consequences.pdf) | `ba7fa2bf59ef89cc761dcb40377a9d130c8d5d2f0e27960bcfc38a368dd73cfe` |
| [Lean import root](../lean/Consequences.lean) | `1f434fccefa3550b81d61df8ed1855adeeaf4b1f426584854613ebec0db84b73` |
| [Table checker](low_rows.py) | `47d7dd089ce64ced66f25e78b91acbdc01ed6aa1384afa507b1651d9ea822ee1` |

Large finite procedures in the paper are specified by generators and termination arguments. The game, trial search, Ramsey thresholds, tower floors and graph extrema were not evaluated. The §5.3 recursion is specified symbolically. The paper estimates its proof charge. There is no machine-checked tableau or numerical estimate for the general coloring theorem.
