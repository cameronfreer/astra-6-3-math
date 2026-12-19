# Finite witnesses and simultaneous bounds from classical Laver tables

[Paper (PDF)](manuscript/laver-consequences.pdf) · [TeX](manuscript/laver-consequences.tex) · [Proof map](verification/PROOF-MAP.md) · [Lean supplement](lean/README.md) · [Research handoff](RESEARCH.md)

How much of an ineffective existence proof can we recover from the first-row periods of Laver tables? Write $p_m$ for the period at order $m$, and $q(k)$ for the first order where the period reaches $2^k$, when there is one.

* **One threshold, many witnesses.** Under the finite-table and interpretation hypotheses on page 1, Theorem 1 gives an explicit proof budget and allows the next input to depend on previous replies. Theorem 12 finds one interval of agreement for all short provable tail assertions.
* **A coloring problem.** Under the ordinary coloring and eventual witness hypotheses, every $p_m$-coloring of $[1,m]$ eventually admits $p_m$ distinct integers with all nonempty subset sums and products in the interval and of one color. This formulation allows bounded periods. Its input sizes grow only if the periods do. The specific bound at $q(5)$ remains open.
* **Where effectiveness stops.** A membership program for a minor-closed class cannot uniformly bound its last obstruction. Theorem 20 compares the best uniform bound for finding a gap with the length of a controlled bad sequence, with a shift of one in the initial order. This comparison is independent of Laver tables.

## Verification

**Protocol_A tracked author verification** for the stated conditional results and the independent graph argument, edition 2 with the [December handoff amendment](https://github.com/elliotglazer/protocols/blob/ed51f74964c5fcddeb6ce0c517c1c1c4937b332a/Protocol_A.md). AI-generated research with an author check only. The preprint and repository inputs remain hypotheses. There has been no independent review.

### Lean coverage in 0.4.0

* The [concrete table proof](bridge/Concrete.lean) derives the tall edge in the table of order $q(5)-1$ given just the first-hit hypothesis in a binary table family. At larger scales it needs [one specified nonzero product per scale](bridge/README.md). The [insertion proof](lean/Consequences/Insertion.lean) handles the general line.
* The [adaptive game](lean/Consequences/Game.lean), [conditional replies](lean/Consequences/Conditional.lean) and [common interval](lean/Consequences/Envelope.lean) use explicit local interpretation assumptions. The proof of those rules for the tableau calculus remains on paper.
* [Section 5.1](lean/Consequences/Hindman.lean) now reduces separation, divisibility and both collision conditions to ordinary finite sums and products on the **same interval**.
* [Theorem 20](lean/Consequences/Obstructions.lean) and [Corollary 21](lean/Consequences/Runs.lean) use the graph minor theorem. [Theorem 22](lean/Consequences/Diagonal.lean) adds finite lists of programs and eventually true tests. The uniform bound is independent of the classes.
* The [proof guide](lean/README.md) lists the external inputs and the remaining work on formal arithmetic. The [alternative coloring proof](bridge/Concrete.lean) uses the uniform request in the finite-order game and avoids the eventual growth estimate for this application. There is no formal proof-length estimate for the coloring problem at $q(5)$.

[Scope](PROJECT.md) · [Claim inventory](verification/CLAIMS.md) · [Source checks](verification/SOURCES.md) · [Findings](verification/FINDINGS.md) · [Version and reproduction](verification/RELEASE.md) · [Hashes](SHA256SUMS)

From the repository root run `python3 laver-consequences/verification/check.py --rebuild --lean`.

For the additional check against the pinned Laver sources follow the [bridge instructions](bridge/README.md).
