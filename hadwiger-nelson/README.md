# Finite unit-distance graphs and the Hadwiger–Nelson problem

[All 41 articles](verification/papers.md#articles) · [Research guide](RESEARCH.md) · [Working notes](verification/origins.md) · [Verification](verification/README.md) · [Reproduction](verification/computations.md)

The plane contains a finite unit-distance graph with algebraic coordinates, chromatic number six and fewer than $2^{2^{2^{92}}}$ vertices. The [planar paper](releases/v1.21.0/double.pdf) gives the bound, including an explicit Cartesian square containing a witness. The size bound describes a finite construction. The full graph has not been enumerated.

The underlying transfer theorem applies in every dimension $d\ge2$. A finite certificate with a strictly positive gap for $k$ labels yields a finite set of algebraic points whose unit-distance graph has no proper $k$-colouring. The argument preserves constraints on simultaneous colour assignments. Benjamin Przybocki introduced the finite rotation and translation method in his planar construction. James Davies supplied the [lattice comparison in dimensions at least four](https://arxiv.org/html/2610.12301v1). The [research guide](RESEARCH.md#coverage-and-provenance) describes the antecedents and records which arguments are proved here.

## Selected papers

| Question | Paper | Source |
| --- | --- | --- |
| How does the planar size bound follow? | [Finite six-chromatic unit-distance graphs in the plane](releases/v1.21.0/double.pdf) | [TeX](releases/v1.21.0/double.tex) |
| How is a positive agreement bound obtained? | [The angular band argument](releases/v1.16.0/bands.pdf) | [TeX](releases/v1.16.0/bands.tex) |
| How does one sample a full sphere and control arbitrary lattice characters? | [Sampling rotations for prescribed distances and colour distributions](releases/v1.22.0/planesample.pdf) | [TeX](releases/v1.22.0/planesample.tex) |
| How small a field suffices in three dimensions? | [Rotations with squarefree norms](releases/v1.22.0/hopflight.pdf) | [TeX](releases/v1.22.0/hopflight.tex) |
| How does one obtain a nine-chromatic graph in three dimensions? | [An elementary bound for a nine-chromatic unit-distance graph](releases/v1.22.0/tree.pdf) | [TeX](releases/v1.22.0/tree.tex) |
| How many points force an additive obstruction? | [Additive five-colourings and direction coverage on a heptagon module](releases/v1.22.0/directions.pdf) | [TeX](releases/v1.22.0/directions.tex) |

For smaller computations start with the [exact graph examples](research/hn-unit/README.md). The [scope](PROJECT.md) distinguishes the finite arithmetic conclusions from measurable statements and from comparisons needing outside data.

## Edition

[hadwiger-nelson-v1.0.0](https://github.com/elliotglazer/astra-6-3-math/tree/hadwiger-nelson-v1.0.0/hadwiger-nelson) is the first public edition of this collection. The [edition table](verification/editions.md) explains the source numbering and the twelve earlier papers retained for citations. The [catalogue](research/history/catalogue.md) preserves earlier arguments and errors as working notes. The [release record](verification/releases.md) describes the scope of the author checks.

Run the finite checks from this directory with Python 3.11 or newer.

~~~sh
python -B -X utf8 scripts/protocol_a.py
~~~
