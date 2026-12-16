# Punctures of Peano continua

Private work in progress on Theorem 2.4 of the December 2026 research note. The
[project scope and evidence ledger](PROJECT.md) distinguishes the checked results
from the open construction and records the review requirements to investigate before release.

The strongest current Lean result is
[`complement_count_eq_aleph_one`](formal/PeanoPunctures/Spectrum.lean).
In a compact Hausdorff space, suppose there are ℵ₁ point orbits represented by points
with arbitrarily small neighborhoods connected and nonempty after puncturing.
If the diagonal action on ordered k-tuples has at most ℵ₁ orbits, then there are
exactly ℵ₁ homeomorphism types of k-point complements, for k positive.
The [extension argument](formal/PeanoPunctures/Extension.lean) uses compactness to
separate possible limits, with no metric or countable neighborhood basis.
Thinness transfers separately on tuple codes. The existence of a planar example is open here.

## Reproduce the checks

From `peano-punctures/formal`, with elan installed, run

```sh
lake exe cache get
lake build
lake env lean Audit.lean
```

The first command populates the mathlib cache on a fresh checkout.
The audit prints dependencies of five principal results. Expect only
`propext`, `Classical.choice` and `Quot.sound`. The project uses Lean 4.35.0-rc3
and pins mathlib in the Lake manifest. It builds independently of the proof
bundle in `smoothings-and-vaught`. The Lean version matches that bundle, but the
mathlib commit differs. Check compatibility before combining them.
