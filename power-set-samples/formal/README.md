# Lean guide

Lean 4.36.0, with no external libraries. Run `bash check.sh`. It builds everything in a temporary directory with warnings as errors and compares 21 reports with [axioms.txt](axioms.txt). Only the standard axioms occur.

| Module | Contents |
| --- | --- |
| [Tables](Tables.lean) | Samples, visible integer tables, restriction and truncation at one in five stages |
| [Sections](Sections.lean) | The conditions `Rule`, first occurrence, and the first two members of a row |
| [TwoSteps](TwoSteps.lean) | `expose`, the argument with one failure table. `pair_code` and `two_steps` are the two parts of Lemma 2 |
| [Chains](Chains.lean) | Infinite chains, composition and codes for ordered pairs |
| [Definable](Definable.lean) | First-order formulas, `definable_avail`, `definable_least` and `definable_row` |
| [Rules](Rules.lean) | The clauses of the papers imply `Rule`. A chain with hereditarily finite rows |
| [FiniteLists](FiniteLists.lean) | Finite samples satisfying `OneLabel` at every depth |

## Reading the main theorem

`Rule.two_steps` concerns a list with last sample `S.d`. The relations and their transposes are visible on sample `l+1`, where `l+13 ≤ S.d`. A common solution in `D l` for parameters in `D j`, `j ≥ 3`, gives one in `D (j+2)`. The spare samples pay for truncation. `OneLabel.two_steps` starts from the nonincidence matrix used in the papers and needs five more.

`Rule` assumes no finiteness. A `Chain` satisfies the conditions at every natural stage and is meant for the standard stages of a nonstandard list. That such a list gives a `Chain` is a paper argument.

`DiameterEdge` states what the geometric condition gives for singletons and for faces bounded by their anchor. That orthogonal projection preserves dimension in those two cases is proved in the papers, not in Lean.
