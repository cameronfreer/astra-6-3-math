# Lean guide

Lean 4.36.0. Only [Ordinals](Ordinals.lean), [Compactness](Compactness.lean) and [Existence](Existence.lean) use an external library, Mathlib. Run `bash check.sh`. It builds the other modules in a temporary directory with warnings as errors and compares 32 reports with [axioms.txt](axioms.txt). With `MATHLIB_PATH` set it also checks those three, as described in [Reproduction](../verification/RELEASE.md). Only the standard axioms occur.

| Module | Contents |
| --- | --- |
| [Tables](Tables.lean) | Samples, visible integer tables, restriction and truncation at one in five stages |
| [Sections](Sections.lean) | The conditions `Rule`, first occurrence, and the first two members of a row |
| [TwoSteps](TwoSteps.lean) | `expose`, the argument with one failure table. `pair_code` and `two_steps` are the two parts of Lemma 2 |
| [Chains](Chains.lean) | Infinite chains, composition and codes for ordered pairs |
| [Definable](Definable.lean) | First-order formulas, `definable_avail`, `definable_least` and `definable_row` |
| [Rules](Rules.lean) | The clauses of the papers imply `Rule`. A chain with hereditarily finite rows |
| [FiniteLists](FiniteLists.lean) | Finite samples satisfying `OneLabel` at every depth |
| [Classes](Classes.lean) | Definability with constants, and the tactic `dfn` |
| [Strong](Strong.lean) | `SetChain`, late rows and the bound from clause (b) |
| [Bounds](Bounds.lean) | Definable functions on initial segments are bounded, the first limit, canonical labels |
| [Subsets](Subsets.lean) | Canonical labels of subsets of an initial segment are bounded |
| [SetTheory](SetTheory.lean) | The axioms of ZFC, with and without Power Set |
| [Interpretation](Interpretation.lean) | The interpreted sets, comprehension, Collection and pairs |
| [Axioms](Axioms.lean) | `zfcMinus` and `zfc` |
| [Cycle](Cycle.lean) | A certificate gives the relation space of clause (b) on finite samples |
| [Model](Model.lean) | A `SetChain` built from a long well-order |
| [Ordinals](Ordinals.lean) | The small ordinals are such an order |
| [Lists](Lists.lean) | The finite lists of the papers, `Choice.Passes`, and their ultraproduct |
| [Compactness](Compactness.lean) | `zfcMinus_of_lists` and `zfc_of_lists` |
| [Existence](Existence.lean) | `exists_list`, passing lists of every length |

## Reading the main theorems

`zfc_of_lists` assumes that for each `m` some list of length at least `m` passes with delay `s ≥ 1`, and gives a model of ZFC. `Choice.Passes` states clauses (i), (a) and (b) for all tables generated from constants, order and nonincidence over the integers. A list that passes with the rational spaces of the papers also passes here, because there are fewer faces to test. The statement does not mention PA or definable classes. `exists_list` proves the hypothesis, and Lean can prove the conclusion directly, so the substance is the construction `Lists.chain` followed by `SetChain.zfc`.

The proof goes through `SetChain`, with an ultraproduct in place of a nonstandard list. `SetChain.zfc` takes a `SetChain U s` with `1 ≤ s` and proves the ZFC axioms for a relation on part of `U`. For `s = 0`, `SetChain.zfcMinus` gives all of them except Power Set. The number `s` is the delay in the papers, so `s = 0` stops at the third sample.

`SetChain` adds to `Chain` a limit label, a greatest label in each sample, rows above the old maximum, the empty row and clause (b). Clause (b) is assumed for faces that carry an explicit six-cycle, called a `Certificate`. `Cycle.relations` shows that on finite samples such a face satisfies the hypothesis in the papers.

`Rule.two_steps` concerns a list with last sample `S.d`. The relations and their transposes are visible on sample `l+1`, where `l+13 ≤ S.d`. A common solution in `D l` for parameters in `D j`, `j ≥ 3`, gives one in `D (j+2)`. The spare samples pay for truncation. `OneLabel.two_steps` starts from the nonincidence matrix used in the papers and needs five more.

`Rule` assumes no finiteness. A `Chain` satisfies the conditions at every natural stage and is meant for the standard stages of a nonstandard list. That such a list gives a `Chain` is a paper argument.

`DiameterEdge` states what the geometric condition gives for singletons and for faces bounded by their anchor. That orthogonal projection preserves dimension in those two cases is proved in the papers, not in Lean.
