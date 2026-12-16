# Verification of the finite graph papers

[Scope](../PROJECT.md) · [Article and claim index](papers.md#articles) · [Research guide](../RESEARCH.md) · [Source editions](editions.md) · [Release](releases.md)

## Reading the records

The [article table](papers.md#articles) links each mathematical statement to its applications. The records identify the proof locations and the hypotheses of internal and published inputs, give estimates and corrections and separate the roles of the finite programs. The [calculation index](computations.md) distinguishes finite proof steps from regression checks. Use [the recorded invocations and outputs](evidence/hadwiger-nelson-v1.0.0.json) for this edition. For earlier attempts see [the note inventory](origins.md), [the original applications](applications.md) and [the catalogue](../research/history/catalogue.md).

| Argument | Main records |
| --- | --- |
| Reduction from labelled inequalities | [Fourier transfer](transfer.md) · [Spherical reduction](sphere.md) · [Planar estimates](planar.md) · [Initial assembly](assembly.md) |
| Quantitative constructions | [Two layers of radicals](radicals.md) · [Lattice spheres](lattice.md) · [Four dimensions](quaternion.md) · [Quaternion rotations](hopf.md) · [Sums of squares](squares.md) · [Squarefree norms](hopflight.md) · [Rotation sampling](planesample.md) |
| Planar lower bound and order | [Six colours](plane.md) · [Angular bands](bands.md) · [Final order estimate](double.md) |
| Losses and obstructions | [Entropy](entropy.md) · [Reflection](reflection.md) · [Local packing](packing.md) · [Rotation restrictions](obstructions.md) · [Transport](transport.md) · [Arcs](arcs.md) · [Residues](residues.md) |
| Discrete and simultaneous laws | [Distance lists](distances.md) · [Finite tests](tests.md) · [Scale averages](scales.md) · [Colour laws](profiles.md) · [Field bounds](multiquadratic.md) · [Sparsity](sparse.md) |
| Three-dimensional applications | [Chords and extensions](space.md) · [Additional checks](space-review.md) · [Moments](moments.md) · [Purity and great circles](spatialplus.md) |
| Exact finite examples | [Algebraic inputs](unit.md) · [Ordered prefixes](prefix.md) · [Direction coverage](directions.md) · [Separate calculations](direction-checks.md) |

## Shared results and qualifications

* [AL-1–3](algebra.md) give the real algebraic encodings, decision procedure and height estimates used to compare coordinates and extract graphs. Changing a generating list to the induced unit-distance graph requires a test on every pair.
* [AC-1–2](conservation.md) justify the passage to first-order conclusions when the input and conclusion have finite encodings. The statement with an arbitrary real frequency parameter must first be reduced to a successful finite test to use that formulation.
* The agreement functional in [the project statement](../PROJECT.md) uses a uniform direction. The arbitrary-character estimates avoid treating a lattice character as a continuous functional on ambient space. The [simultaneous construction](planesample.md) specifies the common colouring for all tested directions and lengths.
* [PL-S1–S2](plane.md) and [R3a-S1](papers.md#attribution-of-the-planar-construction) identify the antecedents. The paper arguments include the required geometric and Fourier estimates. The external descriptions of constructions are credited for provenance, with exact external inputs to the graph comparisons listed in [AD-S2](directions.md).
* Prefix criticality concerns the given enumeration. The minima in Theorems 4 and 5 of the [heptagon paper](../releases/v1.22.0/directions.pdf) concern the specified starting sets. Neither calculation determines the smallest possible six-chromatic graph in the plane.

The author checks follow [Protocol A, edition 2 with the research handoff amendment](https://github.com/elliotglazer/protocols/blob/ed51f74964c5fcddeb6ce0c517c1c4937b332a/Protocol_A.md). The [release record](releases.md) gives their scope and limitations.
