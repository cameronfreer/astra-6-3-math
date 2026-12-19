# Lean supplement to the two Laver papers

Lean 4.36.0 · 59 audited declarations · [proof inventory](../verification/CLAIMS.md)

The [finite shelf theorem](Minimum.lean) and the [full-twist bounds](Times.lean) hold for the actual Laver tables with no assumption of LT. The [square estimates and probability recurrence](Square.lean) are also independent of LT. The proofs concern ordinary mathematical propositions in Lean. The internal PA proofs and the applications to reflection remain outside this supplement.

## Reproduce

Install the toolchain in [lean-toolchain](lean-toolchain) with elan. From the repository root, use two local Git clones containing the revisions below. For example, with Git, Bash, tar and Python 3 installed, run

```sh
deps=$(mktemp -d)
git clone https://github.com/Rogerhu12/laver-reflection "$deps/hu"
git clone https://github.com/hzyhhzy/laver-table-results "$deps/blocks"
bash laver-dynamics/formal/check.sh "$deps/hu" "$deps/blocks"
```

Passing just the first path checks the shelf and braid results. The full command checks both groups, including the finite probability results. Neither command needs network access once the sources and toolchain are available. The [script](check.sh) builds in a new temporary directory and compares the output of [Audit](Audit.lean) and [BlockAudit](BlockAudit.lean) with [axioms.txt](axioms.txt) and [block-axioms.txt](block-axioms.txt). The only axioms reported are `propext`, `Classical.choice` and `Quot.sound`. This check tracks transitive axiom dependencies. Read the theorem statements for their mathematical hypotheses.

* [Rogerhu12/laver-reflection at 90b46bf](https://github.com/Rogerhu12/laver-reflection/tree/90b46bfe40481994ea73a3d79de9dd3b9ff8423b/LT) supplies Rows, Period, Algebra, Action and Orbit.
* [hzyhhzy/laver-table-results at d736642](https://github.com/hzyhhzy/laver-table-results/tree/d736642700645d84b608f9cf264a91f80889d543) supplies the backward representation, compression, restoration and stretch arguments. [blocks.py](blocks.py) reads a Git archive at that revision. It builds the 32 modules needed for compression using selected declarations in six of them. This avoids unrelated numerical targets, including a large numeral in EndpointArithmetic that exceeds the default reduction limit here.

The script also prepares two modules for the square induction. `SquareInputs` assembles finite auxiliary results from the same archive. `FiniteStretches` adapts parts of ShiftedCrossing, ShiftedPeriods, NativeStretch and DoubleWidths. It removes the parameters `H : FirstRowUnbounded` and `law : FiniteBlockLaw` from eight declarations and the matching arguments at thirteen calls. Lean recompiles those proofs against the two finite theorems in [Carry](Carry.lean). The script checks the substitution counts. No upstream checkout is modified. All local Lean files build with warnings treated as errors. The extracted source uses some deprecated names.

To inspect the generated proof text, run `work=$(mktemp -d)` and then `python3 laver-dynamics/formal/blocks.py "$deps/blocks" "$work"` from the repository root. This leaves `SquareInputs.lean` and `FiniteStretches.lean` in that directory. The full check command above compiles both in dependency order.

## Finite shelves

[Cycle](Cycle.lean) represents a shelf of size $n$ on `Fin n`. Faithfulness means injectivity of the map to left translations. Monogenicity means existence of an element contained in no proper subalgebra. [Classification](Classification.lean) proves that such a shelf admits a bijective presentation by a standard table. [Height](Height.lean) and [Transfer](Transfer.lean) connect consecutive powers to strict inclusion of images under a single endomorphism.

In [Minimum](Minimum.lean), `Realizes n r` asks for **r + 1** drops. The predicate `Threshold r m` is the graph of $q^{\circ r}(1)=m$. A missing iterate has no witness.

* `spectrum` gives every possible size, including the case when no shelf exists.
* `exact_minimum` and `unique_witness` give the least size and uniqueness of the endomorphism on each shelf of that size.
* `height_distribution` gives the pointwise tail event in terms of the preceding row. `shelves_iff_LT` proves the equivalence of the two unboundedness assertions.

## Full twists

[Products](Products.lean) defines a pass directly by moving the first strand past all the others. [Twist](Twist.lean) tracks a distinguished position through a revolution. [Width](Width.lean) proves `width_independent` for all counts of full twists and all colorings. [Survival](Survival.lean) gives both bounds by comparing critical points, including the depth estimate on the generator input.

In [Times](Times.lean), `tau s n` is the least successful time at level $s$ on **n + 2** strands. The predicate `Done` quantifies over every list of that length and counts nonzero entries after the prescribed passes. `beyond` connects the first zero of the right comb with the threshold definition of $d_s$. For positive levels `full_twists` proves

$$
\left\lceil (d_s+1)/2 \right\rceil \le \tau_{n+2}(s)=\tau_2(s) \le d_s.
$$

`divergence_iff_LT` uses eventual divergence over all sufficiently large levels. `four_twists` assumes only that the first-row period is less than 32. [Sixteen](Sixteen.lean) checks all 256 successor equations for a packed table with the Lean kernel and identifies its entries by induction. The arbitrary-word bounds, orbit sizes and the relation to the maximum two-strand zero-free length remain outside the proof.

## Random rows

[Words](Words.lean) identifies both libraries' table operations and proves that the period of row $2^m-1-w$ equals $2^{\ell(w)}$ for $w<2^m$. It proves suffix replacement by a run of ones. [Reset](Reset.lean) gives the deterministic mixed/reset criterion. [Counts](Counts.lean) bounds the number of words avoiding such a pair by a two-step recurrence.

[Stopping](Stopping.lean) proves `proposition8` by counting suffixes after a first hit. For $M=2^d$, write $B=\mathrm{bad}(d)$ for the number of failed resets, $u=U/(MV)$ and $G=U^2-2MV^2$. Take $U,V,G>0$. The assumptions on $u$ become $U\le MV$ and $BVU+2MV^2\le U^2$. For $t=d/2-1$, divide the concluding integer inequality by $2^{d^2}UV^{2t}G$ to recover the displayed estimate in Proposition 8 for rational $u$. [Jump](Jump.lean) counts changes between levels $d$ and $d^2$.

### From the square lemma to the recurrence

[Carry](Carry.lean) sets the cutoff to the finite value of the shifted action itself. Restoring the low digits at that cutoff gives the required comparison upon projection. This is where the proof avoids an unbounded first-row assumption.

For $d=2^{2^e}$, [Square](Square.lean) proves both parts of Lemma 6. The theorem `scaling` identifies the action of row $2^d-2$ on every index through $d$ at every level above $d^2$. The theorem `lemma6` covers every aligned cut $s$ with a mixed digit and cleared lower bits.

| Upper bound on word length | Upper bound on the period exponent |
| --- | --- |
| $s+d^2$ | $d$ |
| $s+2d^2-d$ | $2d$ |
| $s+4d^2-3d$ | $4d$ |

The theorem `square_estimates` supplies both predicates defined in [Reset](Reset.lean). Use `square_recurrence` and `jump_count` for the resulting statements with the square assumptions discharged. The initial numerical bounds of Lemma 9, passage to the infinite law, support, dimension and inverse-limit geometry remain open in Lean.
