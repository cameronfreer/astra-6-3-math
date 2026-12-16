# Finite punctures of a planar Peano continuum

**Private working draft · December 16, 2026 · Protocol A in progress, with a Lean supplement**

[Read the paper](manuscript/peano-punctures.pdf) · [TeX](manuscript/peano-punctures.tex) · [Scope and verification ledger](PROJECT.md) · [Lean](formal/PeanoPunctures)

How many different spaces can result from deleting k points if every finite
complement stays connected? Theorem 1 proposes a single one-dimensional planar
Peano continuum with exactly ℵ₁ homeomorphism types for every positive k.
There is no perfect antichain, even under CH. The curve contains no free arc.

The theorem assumes a countably colored rational order whose action on the
completed interval has uncountably many orbits and whose finite powers are
thin with at most ℵ₁ orbits. Section 6 explains how a simultaneous branch
classification could supply this input. The derivation from the infinitary
Vaught example still needs verification.

## What Lean checks

* A homeomorphism of good finite complements extends uniquely. The lower bound
  uses unordered deletions, so it works even when the punctures can be permuted.
* The tuple upper bound gives the complement upper bound. Thinness passes on
  tuple codes. The paper separately treats the Vietoris topology.
* A base and sectors meeting it in infinite seams stay connected after finite
  deletion under the stated hypotheses on the pieces.
* Splitting interior rationals gives a compact space with an interval quotient.
  The horizontal and vertical endpoint relations and the crossing labels force
  a unique increasing action on both quotient coordinates.

The paper's Section 7 lists the boundaries of the formalization. The planar
construction and the full existence theorem remain informal.

## Other material

The [complete transcription](notes/peano-notes.pdf) and its [TeX](notes/peano-notes.tex)
retain the original numbering, CAT(0) example and obstruction arguments from
the 17-page research note. The typesetting reflows to 16 pages. This is a
reconstruction from the supplied PDF, outside the verification scope of the
focused paper.

## Reproduce

From this directory with elan and pdfLaTeX installed, run

```sh
(
  cd formal
  lake exe cache get
  lake build
  lake env lean Audit.lean
)
out=$(mktemp -d)
for source in manuscript/peano-punctures.tex notes/peano-notes.tex; do
  for pass in 1 2 3; do
    pdflatex -halt-on-error -interaction=nonstopmode -output-directory="$out" "$source" || exit 1
  done
done
printf 'Rebuilt PDFs in %s\n' "$out"
```

The cache command is for a fresh checkout. The audit should report only
`propext`, `Classical.choice` and `Quot.sound` on all 14 targets. The project
uses Lean 4.35.0-rc3 and the mathlib revision in the Lake manifest. Its Lean
version matches the adjacent smoothing project's proof bundle. The mathlib
pin differs, so combining the projects requires a compatibility check.
