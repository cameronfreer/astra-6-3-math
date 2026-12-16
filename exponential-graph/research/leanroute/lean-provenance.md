# Lean input provenance

Evidence consulted 16 December 2026. Proved Lean results are used through the linked mathematical proofs in the source repository. Each mathematical use still requires a translation and a hypothesis check. This record identifies the formal work, its independent checks and the scope of the source comparison.

## LP1. Verified sources

The common source revision is [openai/math at d8a83e95f2784780115951f4e26343f0de305676](https://github.com/openai/math/tree/d8a83e95f2784780115951f4e26343f0de305676/lean). The toolchain is Lean 4.34.1 and the pinned Mathlib revision is `d13f23b723b8a846827a245b89c10fc7d3f11612`. Modules begin at `lean/`. Replace dots by slashes and append `.lean` to locate a module.

| Record | Independent evidence | Formal scope |
| --- | --- | --- |
| LP1-Z | Andrew Sutherland, MIT, [Effective Zilber–Pink](https://math.mit.edu/~drew/zilber-pink/), updated 16 December 2026 at 02:15 UTC. [Modules](https://math.mit.edu/~drew/zilber-pink/logs/modules.txt), [axioms](https://math.mit.edu/~drew/zilber-pink/logs/axioms.log), [scan](https://math.mit.edu/~drew/zilber-pink/logs/scan.txt) | Common revision. Solution module [OAI.AlgebraicGeometry.ZilberPink.EffectiveTheorems](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/AlgebraicGeometry/ZilberPink/EffectiveTheorems.lean). The two checked conclusions concern total degree bounds and listing. The build covers 13,808 modules. |
| LP1-S | Andrew Sutherland, MIT, [Schanuel](https://math.mit.edu/~drew/schanuel/), updated 14 December 2026 at 01:05 UTC. [Modules](https://math.mit.edu/~drew/schanuel/logs/modules.txt), [axioms](https://math.mit.edu/~drew/schanuel/logs/axioms.log), [scan](https://math.mit.edu/~drew/schanuel/logs/scan.txt) | [Revision 0a7d702ba75db81ba09de7600adeefcd637588c1](https://github.com/openai/math/tree/0a7d702ba75db81ba09de7600adeefcd637588c1/lean). The nine challenge solutions together comprise 5,993 modules. The exact [Schanuel](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/Transcendence/Schanuel.lean) solution with imports comprises 5,984. The [discrepancy solution](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/Transcendence/Schanuel/Discrepancy.lean) has separate checked conclusions about spans and derivations. |

In both records the reported solution builds succeeded. The reported axiom lists for the 2 and 14 respective challenge theorems contain only `propext`, `Classical.choice` and `Quot.sound`. The reports document successful lean4lean whole-closure replays at 4.34.1, comparison of the exported solutions to the separately built challenge specifications, and export checks by the Lean default and paranoid kernels. Both reports distinguish interrupted attempts to rerun the whole closure with Lean's own `--fresh` command. The bundled lean4lean for 4.36 could not read these older exports. The separate 4.34.1 replay supplies that check. Earlier Zilber–Pink results with a challenge-file mismatch at the earlier commit were superseded by the LP1-Z revision.

The MIT reports provide external checking evidence. The project has checked the source identities and signatures described here. We have not repeated MIT's kernel runs. The formal solutions live in `OAI/`. The `ComparatorChallenges/` files use placeholder proofs to specify the targets and are used only to identify the statements. The [scope note for family 382](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/docs/382.md) limits the headline coverage of the preprints. Importing a file does not establish that any particular printed inequality is a formal theorem. A source lemma with parameters or typeclass assumptions can be used only after those parameters and hypotheses have been accounted for.

## LP2. Revision comparison

The LP1-S module list uses only `OAI.Algebra`, `OAI.Analysis`, `OAI.Combinatorics.DirectedWalk`, `OAI.NumberTheory.Approximation` and `OAI.NumberTheory.Transcendence`. Comparison of the Git trees at the two pins gives identical trees for Algebra, Analysis and Approximation, and the same DirectedWalk blob. The complete changes inside Transcendence are a new file `Arith/Place/FixedEmbedding.lean` and edits to `IteratedPeriods/FrameComparison.lean`. Neither occurs in LP1-S. The Lean toolchain and package manifest are unchanged. The LP1-S challenge files and JSON specifications in the newer checkout match the MIT digests. Thus the newer pin supplies the same code for every module in LP1-S. The LP1-Z and LP1-S lists intersect in 5,983 modules and cover 13,818 distinct modules.

For a Git checkout with both commits, reproduce the relevant source comparison using

```sh
git diff --name-status 0a7d702ba75db81ba09de7600adeefcd637588c1 d8a83e95f2784780115951f4e26343f0de305676 -- lean/lean-toolchain lean/lake-manifest.json lean/lakefile.lean lean/OAI/Algebra lean/OAI/Analysis lean/OAI/Combinatorics/DirectedWalk.lean lean/OAI/NumberTheory/Approximation lean/OAI/NumberTheory/Transcendence
```

## LP3. Source findings

The line beginning `axiom` in the Zilber–Pink scan is in the module comment of [MumfordTate/EffAG/Validity.lean, lines 7–26](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/Transcendence/MumfordTate/EffAG/Validity.lean#L7-L26). The 65 lines matching `admit` in LP1-Z include five code lines. In `OAI.AlgebraicGeometry.ZilberPink.Jacobi.CurveInduction` these are the proved lemma [Interior, lines 117–122](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/AlgebraicGeometry/ZilberPink/Jacobi/CurveInduction/Interior.lean#L117-L122) and its use in `System:98`. In `OAI.NumberTheory.Transcendence.PeriodBounds.HodgeBounds.FourierGates` they are fields at `ActualArrays:90` and `VariationBounds:38` and an initializer at `Actual:94`. The other lines are prose. The LP1-S hits are all prose.

The 12 actual `opaque` declarations in the union have defining bodies. Under `OAI.NumberTheory.Transcendence` their locations are `Geo.Simplicial.EZ:123,293`, `MixedTate.KTheory.ConstructionRaw:553,563`, `Modularity.LLC.BLabel:95`, `Modularity.LLC.CMoves:84`, `Modularity.LLC.ModelCore:213`, `PeriodRelations.FiniteIntegrals.Series:138`, `TateAlgebra.Basic:301,486,658` and `Tensor.Diagonal.BoundCore:37`. No `sorry`, `sorryAx`, `native_decide` or `debug.skipKernelTC` occurrences were found in the solution-module lists. These textual checks address the reported source flags. They cannot replace kernel checking.

## LP4. Reproduction

Run [verify-lean.mjs](../../scripts/verify-lean.mjs) under Node.js 24.24.0 against an exact checkout of the common pin with no newline conversion. The script's SHA-256 is `fe027afb5394fda2b0b447e87608968ae9c08958a0a277c391ff2a9aaf7302b8`. It verifies the toolchain pin, Mathlib pin, eight file digests from the MIT reports, challenge file and configuration digests, theorem name lists and axiom sets. It fingerprints each source file, then hashes the concatenation of lowercase SHA-256, two spaces, dotted module name and a line feed in the order of each verified module list. These source fingerprints were computed in this project.

```sh
node verify-lean.mjs /path/to/math/lean --fetch OAI.AlgebraicGeometry.ZilberPink.Theorems OAI.NumberTheory.Transcendence.Schanuel.Proof OAI.NumberTheory.Transcendence.Schanuel OAI.NumberTheory.Transcendence.Schanuel.Discrepancy
```

The tested invocation uses a local evidence directory instead of `--fetch`. Download each of `modules.txt`, `axioms.log`, `scan.txt` and `challenge-files.sha256` from the two `logs/` URL prefixes in LP1 and save it as `mit-zp-` or `mit-s-` followed by the original filename. The script accepts further dotted module names, checks each for membership and prints the matching records. A negative run using `OAI.NumberTheory.Transcendence.Schanuel.AbsentTestModule` instead of the four names above returned exit status 1 for a missing module.

| List | Modules | Line feeds | Source fingerprint |
| --- | ---: | ---: | --- |
| LP1-Z | 13,808 | 2,607,454 | `97306da7ffc25493e7a08952e96101cac11d5b8a5460d00d97852f0955c475e2` |
| LP1-S | 5,993 | 1,410,020 | `8ff46b5aac54bb3085beb1d4a9ae276f476eb8572c9362b67a84cccf48afbbea` |

The four example modules matched LP1-Z, both records, LP1-S and LP1-S respectively. The script checks source provenance. Neither inclusion in a module list nor the reported axiom list for a headline theorem implies a mathematical match between a particular supporting declaration and an application. The separate mathematical ledger supplies that check wherever a formal input is invoked.
