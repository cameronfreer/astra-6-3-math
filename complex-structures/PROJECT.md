# Project scope

**CX · Counting complex structures on a fixed manifold · v1.0.0**

This is the scope agreement for a [Protocol A, edition 2](https://github.com/elliotglazer/protocols/blob/9d4be56ed4955ad66a82db6ed1acdbaf4f4144cb/Protocol_A.md) release. The argument is in the [manuscript](manuscript/complex-structures.pdf) and the evidence begins with the [claim inventory](verification/CLAIMS.md).

## Objects and targets

Work in ZFC on Hausdorff, second countable manifolds of fixed finite dimension without boundary. Connectedness is imposed only where stated. A complex structure is an integrable atlas, taken up to equality of its maximal extension. Count classes under all biholomorphisms. No marking, orientation or behavior at infinity is prescribed.

* **CX1.** For every topological manifold $M$, either at most countably many types induce the given topology, or a Cantor set of pairwise inequivalent codes exists. The latter case has exactly $\mathfrak c=2^{\aleph_0}$ classes. The same statement holds if a smoothing of $M$ is prescribed and only structures inducing that smoothing are considered. A Cantor set means an embedded copy of $2^{\mathbb N}$ in the Polish atlas space of §4. It need not meet all classes.
* **CX2.** The assertion that some manifold has exactly $\aleph_1$ classes is equivalent over ZFC to CH. The assertion with standard $\mathbb R^4$ in place of the existential quantifier has the same equivalence. Failure of CH is needed only to distinguish the two uncountable cardinals.
* **CX3.** For every connected noncompact complex $d$-manifold $(M,J)$ with $d\ge2$ and every compact $A\subset M$, construct an integrable family on the same smooth manifold, smooth in $t\in[1,2]$ and the point, equal to $J$ near $A$ on a common open set $U$. Each class has at most countably many parameters, and a Cantor set gives distinct classes. For each $t$ the tensor is a limit in the compact-open smooth topology of pullbacks of $J$ by diffeomorphisms isotopic to the identity relative to $U$. In particular every neighborhood of $J$ contains a Cantor family in this orbit closure.
* **CX4.** For connected compact $M$ and for connected real surfaces, biholomorphism on the codes for $M$ is Borel. The higher-dimensional noncompact case of CX1 has no assumption about the Borel complexity of the full equivalence relation.
* **CX5.** In the Hjorth–Kechris arrays of §6 with the underlying connected manifold allowed to vary, the compact locus and its biholomorphism relation are Borel in every complex dimension $d\ge1$. For $d\ge2$ the relation fails to be smooth in the descriptive sense. This failure already holds for the family of complex tori on the fixed smooth $2d$-torus. This addresses the Borelness and real-invariant questions in their Problem 6.4. No exact degree or obstruction to classification by countable structures is claimed.

## Representation and limits

The §4 parameters are sequences of charts with domains in any fixed countable basis of relatively compact coordinate neighborhoods lying in components. The topological convention uses continuous embeddings. The smooth convention uses smooth embeddings with nonsingular derivatives for the specified smoothing. The two choices have different function space topologies. Witnesses are pairs of continuous inverse maps, with no Lipschitz bound fixed across codes. The §6 parameters instead use a countable dense metric array, chart index sets and chart values. Two arrays of distance vectors uniquely record a bijection and its inverse. The proofs of the Borel tests are part of the release.

Properness is used to remove a ray from the ambient smooth manifold. The modification may extend to infinity. The limit of the diffeomorphisms is an embedding onto the complement. The comparison of two complements takes place in one chart of the original complex manifold. No extension hypothesis is made on an arbitrary target.

## Trust and delivery

The mathematical inputs are the [published statements](verification/SOURCES.md) and the arguments here, including the [background proofs](verification/FOUNDATIONS.md). No preprint, numerical evidence, unproved set-theoretic hypothesis, proof assistant or other project result is a premise. There is no essential computation. The [reproduction record](verification/COMPUTATIONS.md) describes the PDF build and release integrity checks.

The tagged deliverable is confined to `complex-structures/` in [elliotglazer/astra-6-3-math](https://github.com/elliotglazer/astra-6-3-math), tag `complex-structures-v1.0.0`. Ship a complete authorless AMS article in [TeX](manuscript/complex-structures.tex) and PDF, this brief, the reader guide, verification tables and proofs, integrity manifest and scripts. The manuscript has no byline or PDF author attribution. The surrounding records identify AI generation and the actual review scope. No conversation, credentials, third-party scans, private reviews or unrelated project changes are included. No external preprint submission is part of this release.
