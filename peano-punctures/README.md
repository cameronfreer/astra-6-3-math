# Finite punctures of a planar Peano continuum

**Working draft · December 18, 2026 · Protocol A in progress, with a Lean supplement**

[Read the paper](manuscript/peano-punctures.pdf) · [TeX](manuscript/peano-punctures.tex) · [Scope and verification ledger](PROJECT.md) · [Lean](formal/PeanoPunctures)

How many different spaces can result from deleting k points if every finite
complement stays connected? Theorem 1 proposes a single one-dimensional planar
Peano continuum with exactly ℵ₁ homeomorphism types for every positive k.
There is no perfect antichain, even under CH. The curve contains no free arc.

The 12-page draft states the result without the earlier order hypothesis.
Section 6 uses the Ackerman–Freer–Knight infinitary theorem and the tree from
[Appendix A of the smoothing paper](../smoothings-and-vaught/manuscript/smoothings-and-vaught.tex).
Lemma 12 extends the branch classification to tuples by matching every branch at
one common level. This is a proposed mathematical proof, still under author review.
Figure 1 on page 4 shows the grid, a rectangle and a marked disk with four sectors.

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
* The weighted embedding has a perfect, compact image with empty interior.
  Its complementary intervals are indexed by the interior rationals. The grid
  is compact and connected, and its complementary components inside the square
  are precisely the corresponding rectangles. Grid homeomorphisms preserve
  the crossings. Removing them leaves the open horizontal and vertical segments.
* Lemma 10 and finite-power thinness are checked. The proofs include the
  Baire property of analytic sets and the Cantor avoidance construction.
* A homeomorphism with the displacement control of Lemma 9 extends by
  the identity. Producing such a homeomorphism remains open in Lean.
* Finite matches extend in densely colored countable orders without endpoints.
* [The extension step of Lemma 12](formal/PeanoPunctures/Stabilized.lean)
  handles one new node and finitely many representatives there. Lean constructs
  the enlarged selection and matches every branch through one common cut.
  The tree's closure and rank rules, finite extension property and realization
  of individual stable ideals are explicit hypotheses. Their verification for
  the specific tree and completion of the automorphism remain open.
* [Assembly](formal/PeanoPunctures/Assembly.lean) proves both cardinalities
  and thinness on tuple codes assuming good crossings, recognition, separated
  representatives and a countable refinement over thin analytic records.

The paper's Section 7 lists the boundaries of the formalization. The planar
construction and the full existence theorem remain informal.

## Other material

The [complete transcription](notes/peano-notes.pdf) and its [TeX](notes/peano-notes.tex)
retain the original numbering, CAT(0) example and obstruction arguments from
the 17-page research note. The typesetting reflows to 16 pages. This is a
reconstruction from the supplied PDF, outside the verification scope of the
focused paper.

## Reproduce

From this directory with elan, pdfLaTeX and TikZ installed, run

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
`propext`, `Classical.choice` and `Quot.sound` on all 64 targets. The project
uses Lean 4.35.0-rc3 and the mathlib revision in the Lake manifest. Its Lean
version matches the adjacent smoothing project's proof bundle. The mathlib
pin differs, so combining the projects requires a compatibility check.
