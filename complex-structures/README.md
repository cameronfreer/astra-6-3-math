# Counting complex structures on a fixed manifold

[**Read the paper (PDF)**](manuscript/complex-structures.pdf) · [TeX](manuscript/complex-structures.tex) · [Verification record](verification/RELEASE.md)

**v1.0.0 · 15 December 2026 · AI-generated research preprint**

Can a manifold carry exactly $\aleph_1$ complex structures up to biholomorphism? **Yes if and only if the continuum hypothesis holds.** Under CH even standard $\mathbb R^4$ works.

The paper proves a perfect set dichotomy in ZFC. On any fixed manifold there are at most countably many types or there is a Cantor set of atlas codes for pairwise inequivalent structures. The statement holds both for a fixed topological manifold and when a particular smoothing is prescribed. All manifolds are Hausdorff, second countable and of fixed finite dimension without boundary.

## Why the distinction survives CH

Under CH, cardinality alone cannot distinguish $\aleph_1$ from the continuum. A perfect set of inequivalent codes is still a stronger conclusion than an uncountable list of types. In particular, a thin uncountable equivalence relation cannot occur for these complex structures.

## What the proof uses

* **Open manifolds.** Given a connected noncompact complex manifold of dimension at least two, one can prescribe the original structure near any compact set and still obtain a Cantor family of inequivalent structures on the same smooth manifold. The construction removes a smoothly embedded ray. Comparing two identifications with the same target on a compact set lets a local Hartogs extension detect the rate at which the ray approaches a complex line.
* **Compact manifolds and Riemann surfaces.** For a fixed pair of structures the space of biholomorphisms is a countable union of compact sets. The Arsenin–Kunugui and Silver theorems then give the dichotomy.
* **Varying compact manifolds.** Section 6 addresses the Borelness and real-invariant questions in [Hjorth and Kechris, Problem 6.4](https://doi.org/10.1215/ijm/1255984956). On their compact codes in each complex dimension at least two, biholomorphism is Borel but no Borel assignment of real numbers classifies all the types. A family of complex tori already gives the obstruction. The paper does not determine the exact Borel reducibility degree.

## Verification

[Protocol_A tracked author verification](https://github.com/elliotglazer/protocols/blob/9d4be56ed4955ad66a82db6ed1acdbaf4f4144cb/Protocol_A.md). The manuscript has no byline. The checks are by the generating system. There is no independent referee report or formal proof. The mathematical argument uses no computational premise.

[Scope](PROJECT.md) · [Claims](verification/CLAIMS.md) · [Sources](verification/SOURCES.md) · [Background proofs](verification/FOUNDATIONS.md) · [Findings](verification/FINDINGS.md) · [Reproduction](verification/COMPUTATIONS.md) · [Manifest](SHA256SUMS)

From this directory, with Python 3.10 or later and a local pdfLaTeX installation, run

```sh
python scripts/verify.py --self-test
python scripts/build.py --check
```

The second command tests byte identity with the release PDF. Other TeX distributions may produce different bytes. To typeset a reading copy, use `python scripts/build.py --output ../complex-structures-local.pdf`.
