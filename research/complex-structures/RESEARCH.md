# Counting complex structures on a fixed manifold

**Cumulative research record · original draft sources and a reconstructed guide through v1.0.0**

[Tagged project](https://github.com/elliotglazer/astra-6-3-math/tree/complex-structures-v1.0.0/complex-structures) · [Paper](../../complex-structures/manuscript/complex-structures.pdf) · [Proof inventory](../../complex-structures/verification/CLAIMS.md) · [Supplementary proofs](../../complex-structures/verification/FOUNDATIONS.md) · [Findings and draft history](../../complex-structures/verification/FINDINGS.md)

The [source inventory](notes/PROVENANCE.md) accompanies three historical TeX drafts. This page is a retrospective reading of those drafts, the [released text R1](../../complex-structures/manuscript/complex-structures.tex) and the checks attached to [v1.0.0](https://github.com/elliotglazer/astra-6-3-math/commit/52b88b2a1b00d7c1859ed19c401edaa1e5c9b090). The [release record](../../complex-structures/verification/RELEASE.md) describes the AI-generated author checks and their limits. Those checks apply to R1.

## Reading the original drafts

* [D0](notes/drafts/D0.tex) survives as a complete file, including its original AI byline. Read the sections on removing a ray and the compact test together. The two-map comparison already occurs here. The distinction between a Cantor set of parameters and one of atlas codes is easiest to see by comparing this text to D1.
* [D1](notes/drafts/D1.tex) makes the atlas presentation a separate part of the proof. Its sections on atlas space and the perfect set conclusion explain the second thinning of the parameter set. Its appendix addresses the variable width of the tube.
* [D2](notes/drafts/D2.tex) adds the varying compact problem. Follow §6 from witnesses for the maps through the torus calculation. The compact varying case makes a stronger descriptive assertion than the fixed-space cardinal dichotomy.

D2 and D1 were recovered by reversing successive edits from R1 and checking them in both directions. The bytes of all three drafts match the TeX hashes already published in the [version ledger](../../complex-structures/verification/FINDINGS.md#version-boundaries). There are no new edits to these sources here. The [archive manifest](notes/SHA256SUMS) covers the drafts and their provenance note. Run `sha256sum -c SHA256SUMS` in `research/complex-structures/notes/`. The manifest itself has SHA-256 `8e9b627e808956e81574dac5bda3e3215220c58b861bbcc07485f3d31408186a`.

This gives the mathematical texts at all three recorded pre-release stages. Historical PDF builds and a continuous account of discovery are outside the archive. No additional standalone working notebook was identified.

## What has to be counted

Fix a Hausdorff second countable finite-dimensional manifold without boundary. Count integrable complex atlases up to biholomorphism, allowing all changes of coordinates on the manifold. In one version the induced topology is prescribed, in the other the induced smooth structure is prescribed as well. Can exactly $\aleph_1$ classes occur? In ZFC the paper gives a stronger answer. Every such space has at most countably many types or has a Cantor set of pairwise inequivalent atlas codes. The code space has cardinal at most $2^{\aleph_0}$, so the second alternative has exactly continuum many types.

The construction already produces the second alternative on standard $\mathbb R^4$, starting from $\mathbb C^2$. Thus the existence of a manifold with exactly $\aleph_1$ types is equivalent to CH, even with that particular smooth manifold prescribed. The perfect family still has content under CH. For comparison, the [smoothing problem](../smoothings-and-vaught/RESEARCH.md) allows an uncountable quotient with no perfect set of pairwise inequivalent codes. The complex-structure argument uses no result from that project.

## Why the proof divides into two parts

A holomorphic atlas on a fixed space can be restricted to a countable basis. One can then search for two continuous inverse maps and impose holomorphy in the given charts. This gives a projection of a closed relation, so by itself it gives only analyticity of biholomorphism. The compact and surface cases admit an extra compactness argument. For open manifolds of higher complex dimension the useful change of question is whether one can directly build many different structures near the original one.

### Producing a parameter the complement remembers

Let $(M,J)$ be connected, noncompact and of complex dimension $d\ge2$, and let $A$ be compact. The construction in §§2–3 and Appendix A starts with a proper smooth ray away from $A$ whose first piece is straight in one holomorphic chart. In a thin tube the longitudinal coordinate is compressed to omit the forward central half-line. A family of self-diffeomorphisms becomes an embedding onto the complement at its limiting parameter. The transverse size of the tube can shrink along the ray. Properness reduces the collision test for a given interval to finitely many other intervals. A fixed positive tube radius along the entire ray would require extra justification.

A small shear near the endpoint makes the initial arc, in coordinates $(z,w,\zeta)$, the graph

$$
  z=x,\qquad w=c\exp(-x^{-t}),\qquad \zeta=0,\qquad x>0,
  \qquad 1\le t\le2 .
$$

It extends flatly to the endpoint. Pulling the complex structure on each complement back to $M$ gives a smooth family. There is a common neighborhood of $A$ on which the family agrees with $J$, and for each parameter the tensor is a compact-open smooth limit of pullbacks by diffeomorphisms isotopic to the identity relative to that neighborhood.

The test of $t$ is local. A biholomorphic germ taking one such arc into another cannot send the flat endpoint to a regular real analytic point. The inverse image of that regular arc would give an analytic graph there. At the endpoint the real longitudinal coordinate of the image is $u(x)\sim ax$ for some $a>0$. Flatness forces all transverse components of the holomorphic germ to vanish on the complex line, by their one-variable Taylor series. The inverse preserves the line as well. Comparing distances to it in both directions gives

$$
                 x^{-t}-u(x)^{-r}=O(1).
$$

Multiplication by $x^{\max(t,r)}$ excludes both strict inequalities between $t$ and $r$. This two-sided estimate permits mixing of the transverse coordinates.

### Why one target gives only countably many parameters

A map to an arbitrary complex target need not extend across a ray. To obtain a germ, fix a target and one identification with it for each parameter realizing that type. Compare two identifications by composing with the inverse of one of them. The comparison $F$ now maps one complement to another in the original space. In the closed unit polydisk, take the compact test set

$$
 K=\{(z,w,\zeta): |w|=1 \ \text{or}\ |z+1/2|\le 1/8\}.
$$

Here the unit polydisk restriction applies to every coordinate. The first part encloses the missing arc in each relevant $w$-slice. The second includes whole disks on the left, away from the ray. For sufficiently close identifications $F(K)$ stays in the coordinate chart and the displacement on $K$ is below $\epsilon=1/(100d)$ in maximum norm. Integrate the displacement over the $w$-circle using the Cauchy kernel and add the identity back. The extension has displacement at most $2\epsilon$ for $|w|<1/2$. At the origin each derivative error is at most $4\epsilon$ and the row sums are at most $4d\epsilon<1$. This gives a locally invertible germ.

The full disks on the left prove agreement there. Each punctured fiber connects to $w=i/4$, so the identity theorem propagates agreement on the complement. If the germ carried a missing point into the target complement, continuity of the actual inverse would recover that missing point as a point of the source complement. Thus the germ maps the missing arc into the missing arc, as required in the calculation above.

Consequently the chosen restrictions to the test set are isolated from one another in a second countable mapping space. This proves the countable-fiber assertion of Proposition 6. It uses compactness of the test set, with no compactness assumption on the automorphism group of the open manifold. See [checks C01–C09](../../complex-structures/verification/CLAIMS.md) and [findings Q01–Q04](../../complex-structures/verification/FINDINGS.md).

### Two passages from parameters to codes

1. Lemma 7 treats the projection with closed witnesses on the parameter square. The bad relation has countable sections. The category argument excludes a nonmeager rectangle, and a binary refinement supplies a Cantor set with no off-diagonal identifications. Assuming Borelness merely from countable sections of an analytic relation would leave a gap.
2. A family of smooth tensors can cross the boundary of an atlas-domain test. On the Cantor parameter set remove the relative boundaries of all tests that the closure of a basis domain maps inside a chart. Refine again to a Cantor subset. Each test is now locally constant. Each finite list of chosen indices is then locally fixed, and the charts themselves vary continuously. This produces a Cantor set in the actual atlas topology in either convention. See Q05 and C15.

### Compact, surface and disconnected cases

Lemma 8 builds a Polish code space. The inverse-pair equations and holomorphy pass to limits relative to valid charts, using eventual inversion on compact subdisks. For a fixed compact source and target, integer bounds on both Lipschitz constants exhaust all biholomorphisms by compact families. For a noncompact connected Riemann surface, uniformization gives the disk or plane as universal cover. The normalizer of the deck group is closed in a $\sigma$-compact automorphism group, and descent gives the required exhaustion. Arsenin–Kunugui now applies to the witness sections. Silver's dichotomy applies to the resulting Borel relation. The [source register](../../complex-structures/verification/SOURCES.md) identifies these inputs in S01–S04.

The disconnected argument groups the countably many components by underlying type. When varying a single component through a perfect family, remove the countably many fixed types that could hide a change by permutation. In the countable-type case compare multiplicities. Infinitely many independent choices, or infinitely many options on an infinitely repeated group, supply binary coding. In the remaining case only countably many possibilities survive. Empty spaces, dimension zero, odd positive dimension and components with no admissible structure are covered separately in C16.

## The later compact classification problem

[Hjorth and Kechris, Problem 6.4](https://doi.org/10.1215/ijm/1255984956) allows the underlying connected compact manifold to vary. The fixed-manifold result alone does not address their arrays. Section 6 records a map and inverse by their distance vectors on dense points. The vectors are unique. Arbitrarily many choices of converging approximants for one map could destroy the compact exhaustion of the witness section. The coding also checks overlaps with the correct domains and uses a uniform positive margin to detect inclusion of a closed polydisk. Dense-point membership alone can miss a boundary point.

This gives Borelness in every positive complex dimension. For $d\ge2$, a torus family has identifications under shifts by $1$ and $-\sqrt2$. Any Borel complete real invariant would be constant on a comeager set by density of the periods. Yet every fiber of the actual type relation is countable, since a biholomorphism lifts to an affine map with a full integral change of lattice basis, and the tensors in the family are distinct. This proof allows extra identifications beyond the two shifts. It settles failure of smoothness in the descriptive sense without computing the exact Borel degree. See C18–C21, F08–F09 and Q06–Q08.

## Recorded changes and checks

| Text | Documented change | TeX SHA-256 prefix |
| --- | --- | --- |
| D0 | Five pages, cardinal conclusion and Cantor parameters | `019e106966ca` |
| D1 | Nine pages, perfect families in atlas codes, category proof and geometric appendix | `351f11bb0a80` |
| D2 | Twelve pages, including varying compact codes and tori | `c58cde31e5f6` |
| R1 | Eleven-page release after reflow and the final source and artifact checks | `cba268e180cf` |

The [draft ledger](https://github.com/elliotglazer/astra-6-3-math/blob/complex-structures-v1.0.0/complex-structures/verification/FINDINGS.md#version-boundaries) records full TeX and PDF hashes. The [release manifest](../../complex-structures/SHA256SUMS) gives the R1 PDF digest `cff09494c640537144c4c1a1006615473fe8ee06fa141a046cb582aebde6a482`. The findings distinguish objections to possible shortcuts from actual changes to the proof. The comparison inside a chart was already part of D0.

To repeat the file checks at the tag, start in `complex-structures/` with Python 3.10 or later and a local pdfLaTeX installation.

```sh
python scripts/verify.py --self-test
python scripts/build.py --check
```

[Reproduction details](../../complex-structures/verification/COMPUTATIONS.md) explain the TeX environment and byte comparison. These are integrity and build tests. The mathematics is informal and has no computational premise. For a mathematical recheck, follow C05–C09 through Lemma 5 and its inverse argument, then C15 through the two refinements of the Cantor set. A separate audit of the compact result can start with F08 and verify the witness topology before using the projection theorem.

## What remains open here

The full higher-dimensional noncompact relation has no Borelness conclusion in this proof. A next test is to determine whether inverse pairs there admit a Borel choice of countably many compact bounds or whether one can exhibit a family obstructing that approach. For the varying compact problem, determining the exact Borel reducibility degree would require a finer comparison. The torus calculation only obstructs real-valued complete Borel invariants. Neither an obstruction to classification by countable structures nor an independent proof-assistant verification is part of the release.
