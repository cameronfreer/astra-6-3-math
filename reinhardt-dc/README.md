# Dependent choice and Reinhardt embeddings

[Read the paper](manuscript/reinhardt-dc.pdf) · [TeX source](manuscript/reinhardt-dc.tex) · [Version 1.0.0](verification/RELEASE.md)

**Theorem A.** Adding dependent choice to Reinhardt set theory preserves every first-order arithmetic consequence. In particular,

$$
\operatorname{Con}(\mathsf{ZFR})\iff
\operatorname{Con}(\mathsf{ZFR}+\mathsf{DC}).
$$

**Corollary B.** $\mathsf{ZFR}$ proves $\operatorname{Con}(\mathsf{ZFC}+I_0)$.

The first seven sections prove the conservation theorem. A tree of possible witnesses is represented by a complete Boolean algebra with projections along its finite histories. The embedding bounds the ranks of the presentations needed for these trees. The resulting small category supports an interpretation in which the embedding lifts and dependent choice holds.

Appendices A–G give the separate deduction with dependent choice, following Goldberg's strategy for a global embedding. Arithmetic conservation transfers that deduction to ZFR.

## Verification

[Protocol_A tracked author verification](https://github.com/elliotglazer/protocols/blob/9d4be56ed4955ad66a82db6ed1acdbaf4f4144cb/Protocol_A.md) · AI-generated research manuscript · No independent peer review or formal verification.

- [Precise targets and language](PROJECT.md)
- [Proof inventory](verification/CLAIMS.md) and [background arguments](verification/FOUNDATIONS.md)
- [Sources and scope of use](verification/SOURCES.md)
- [Objections, checks and resolutions](verification/FINDINGS.md)
- [Release, reproducibility and limitations](verification/RELEASE.md) · [SHA-256 manifest](SHA256SUMS)

With Python 3.12 and pdfLaTeX available, run the following from this directory.

```sh
python scripts/verify.py
python scripts/build.py
```

The first command checks the release files and references. The second builds the paper in a fresh directory with shell escape disabled.
