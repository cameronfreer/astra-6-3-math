# Finite witnesses and simultaneous bounds from classical Laver tables

[Paper (PDF)](manuscript/laver-consequences.pdf) · [TeX](manuscript/laver-consequences.tex) · [Lean supplement](lean/README.md) · [Research handoff](RESEARCH.md)

How much of an ineffective existence proof can we recover from the first-row periods of Laver tables? Write $p_m$ for the period at order $m$, and $q(k)$ for the first order where the period reaches $2^k$, when there is one.

* **One threshold, many witnesses.** Under the finite-table and interpretation hypotheses on page 1, Theorem 1 gives an explicit proof budget and allows the next input to depend on previous replies. Theorem 12 finds one interval of agreement for all short provable tail assertions.
* **A coloring problem.** Under the separated coloring and eventual witness hypotheses, every $p_m$-coloring of $[1,m]$ eventually admits $p_m$ distinct integers with all nonempty subset sums and products in the interval and of one color. This formulation allows bounded periods. Its input sizes grow only if the periods do. The specific bound at $q(5)$ remains open.
* **Where effectiveness stops.** A membership program for a minor-closed class cannot uniformly bound its last obstruction. Theorem 20 compares the best uniform bound for finding a gap with the length of a controlled bad sequence, with a shift of one in the initial order. This comparison is independent of Laver tables.

## Verification

**Protocol_A tracked author verification** for the stated conditional results and the independent graph argument, edition 2 with the [December handoff amendment](https://github.com/elliotglazer/protocols/blob/ed51f74964c5fcddeb6ce0c517c1c1c4937b332a/Protocol_A.md). AI-generated research with an author check only. The preprint and repository inputs remain hypotheses. There has been no independent review.

### Lean coverage in 0.2.0

* [Theorem 20](lean/Consequences/Obstructions.lean) and [Corollary 21](lean/Consequences/Runs.lean) now use finite simple graphs and actual minor-closed classes. Lean proves the cone lemma, existence of the extrema, the comparison inequalities and the growth bounds assuming the graph minor theorem.
* [Proposition 6](lean/Consequences/Scaling.lean) follows from explicit row, scaling and low-configuration hypotheses. [The adaptive argument](lean/Consequences/Game.lean) of Theorem 1 follows from the projected tall edge and local interpretation rules, including the [numerical budget](lean/Consequences/Budget.lean).
* The [proof guide](lean/README.md) gives the precise boundary. The concrete Laver row inputs, insertion and proof interpretation remain unformalized.

[Scope](PROJECT.md) · [Claim inventory](verification/CLAIMS.md) · [Source checks](verification/SOURCES.md) · [Findings](verification/FINDINGS.md) · [Version and reproduction](verification/RELEASE.md) · [Hashes](SHA256SUMS)

From the repository root run `python3 laver-consequences/verification/check.py --rebuild --lean`.
