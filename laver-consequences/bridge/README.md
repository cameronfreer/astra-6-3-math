# Optional finite-table replay

The main Lean package uses only Std. This separate check combines it with
[the finite-table proofs in hzyhhzy/laver-table-results](https://github.com/hzyhhzy/laver-table-results/tree/d736642700645d84b608f9cf264a91f80889d543).
No copy of the upstream source is distributed here.

From this directory with Python 3, Git and Lean 4.36.0 available through elan, run

```sh
work=$(mktemp -d)
git clone https://github.com/hzyhhzy/laver-table-results "$work/tables"
git -C "$work/tables" checkout --detach d736642700645d84b608f9cf264a91f80889d543
python3 build.py "$work/tables"
```

An existing clean checkout at that revision also works. The script checks the
revision, runs Lean from the sibling `lean/` directory to select its toolchain,
and builds the imported sources in a fresh temporary directory. It checks the
printed axiom lists against `propext`, `Classical.choice` and `Quot.sound`.
The upstream proof-length instructions use Lean 4.33.1. The imported subset
also compiles here with 4.36.0. The check takes several minutes.

## What Lean proves

All bridge declarations live in `Consequences.Tables`. A binary family `F`
supplies a finite table at each order. Upstream `LaverConstruction.family`
provides one unconditionally. Rows use natural-number indices, reduced by
the finite operations. Point actions fix inputs above the cap.

* [Tables.lean](Tables.lean) constructs `rows` and `cutoff`. Its `low` theorem
  derives both `Low` and `Supplement` from the unsaturated first-row image
  of 4, using upstream `higherData` and `ProofSize.makeBridge`.
* `translation` proves the two images of row `2^i - 1` used here. At order
  `i+2`, rows strictly between `2^i` and `2^(i+1)` have bit i set, excluding
  i from their images. This bounds their periods and gives the required
  two entries by the row recurrence.
* `QAt F m k` means m is the first order reaching period at least `2^k`.
  We use positive k, where order zero fails automatically. The lemma
  `q_exact` proves the first such period is exactly `2^k`. The theorems
  `reaches_iff`, `orbit_top` and `q_index` identify the nonzero test and
  show that the first such order for exponent `i+1` equals `j(i)+1` whenever
  `j(i)` is below the cap. `q_inputs` constructs the orbit and low data.
* [Concrete.lean](Concrete.lean) checks that the clipped action agrees with
  the action of the genuinely smaller table. Given `QAt F m k`, `4^r * 4 < k`
  and `Squares F m r`, `q_edge` produces the required edge at order `m-1`.
  The theorem `q_adaptive` then proves the game conclusion given the local
  interpretation and starting rules in that table. At k = 5 the theorem
  `q5_adaptive` uses r = 0 and requires no square-scaling premise.
  The intermediate `q5_edge` needs no interpretation hypothesis.
* `q_interval` applies the version with premise decisions and a schedule of
  tail assertions. `period_color` transfers the ordinary interval bound
  to the actual period. The [proof guide](../lean/README.md) describes
  the logical and growth hypotheses for these applications.

## Remaining scale premise

For each `E = 4^(2^i)` with `E ≤ 4^r` and `E*E < m`, **Squares F m r** asks
that the entry in row `2^E - 2`, column `2^E` be nonzero at order `E*E + 1`.
This follows on paper from Hu's Lemma 11.1 at that order. The bridge does not prove
these nonvanishings. Its theorem `square` derives all E+1 images needed for
scaling from that one entry. The nonzero test bounds the last image by
E squared. The row's bits bound its first positive image below by E,
and translation gives the same lower bound for each subsequent gap.
Thus every gap is E.

The replay is conditional on the stated hypotheses. It establishes neither
existence of a witnessing order for arbitrary k nor the local interpretation.

The [concordance proof](../lean/Consequences/Concordance.lean) supplies an alternative for the coloring application. In Concrete, `firstHit_iff` identifies the two conventions for a least order at every positive exponent, since order zero cannot reach those thresholds. Theorem `period_color_of_phi` uses the local interpretation of the single uniform request at sufficiently large indices. It needs no eventual growth premise. It does not derive the local interpretation or bound the length of a PA translation.

## TREE at an actual crossing

[Theorem A](Concrete.lean#L152) uses the first-row period exponent of the given family. `q_theoremA` assumes hits at all indices. `period_A` requires only the ordinary coloring input and the specialized growth hypothesis. Its conclusion includes the interval coloring property.

[Theorem C](Concrete.lean#L171) uses one first hit, square entries for its scale and the local interpretation when both charges fit. Both requests share one interpretation. The [specialization at 5](Concrete.lean#L180) needs no square entries. The generic statements accept any sound verifier. The concrete verifier below removes that parameter.

[The uniform version](Concrete.lean#L197) fixes the charges and takes every start through $2^k$ and every count with $3j\le X(k)$. The [period deduction](Concrete.lean#L203) uses this for one iteration and assumes finite diagonal existence for the remaining cases. See the [proof guide](../lean/README.md) for the alternative premises.

## Arithmetic history check

[Concrete](Concrete.lean#L227) instantiates the game with the two [executable tests](../lean/Consequences/CheckedSearch.lean). The game bounds every component of a reply, including the history. For $j>0$, the final answer $y$ therefore satisfies $(2(y+2))^{y+1}<q(k)-1$. The [version at five](Concrete.lean#L235) again needs no square entry. The local interpretation for these specific requests is still a hypothesis.

[TraceFormula](TraceFormula.lean) imports the upstream bounded arithmetic fragment via `TableSemantics`. A trial formula has two variables, candidate and input. Inside the bounded check, renaming keeps the candidate and skips the code and answer before reaching the input. The formula checks the high digit, each recorded trial and success exactly at the last index. The flag is $1-(y-i)$ with truncated subtraction, valid for $i\le y$.

Given a bounded trial formula, `bounded` verifies boundedness of the resulting matrix in the upstream language. Given a correct representation of the trial, `correct` proves agreement with the executable verifier in the standard model. `tree_total` and `colors_total` prove standard truth given the respective representations, with the latter also using the ordinary coloring theorem. The two trial representations remain to be supplied.

For a trial with $s$ syntax nodes the matrix has $2s+71$ and its universal closure with two existential outputs has $2s+76$. The count treats each relation, variable occurrence, constant, function symbol, connective and binder as one node, expanding the biconditional and universal quantifiers. It excludes the derivation and its bookkeeping. These equations alone give no upper bound on the proof charges.
