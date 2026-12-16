# Lebesgue measurability and a charge on the integers

[Read the paper (PDF)](manuscript/charge-and-lebesgue-measurability.pdf) · [TeX source](manuscript/charge-and-lebesgue-measurability.tex) · [Release v1.1.0](verification/RELEASE.md)

Can every set of reals be Lebesgue measurable while all subsets of the natural numbers carry a finitely additive probability vanishing on singletons? This paper gives two relative consistency proofs.

| Target theory | Equiconsistent with | Construction |
| --- | --- | --- |
| ZF + universal Lebesgue measurability + a charge | ZF | Finite supports. The first uncountable ordinal has countable cofinality. |
| The same theory with dependent choice | ZFC + a strongly inaccessible cardinal | Larger supports and limits of chains of forcing diagrams. The inaccessible becomes the first uncountable ordinal. |

Both constructions allow the charge to extend any prescribed ground-model charge. It gives a medial limit and commutes with integration for uniformly bounded sequences on complete probability spaces. In both models a ball of positive finite volume cannot be duplicated by a finite Banach–Tarski dissection.

The proof of dependent choice is Proposition 3.4. The main problem common to the two constructions is making charge names agree at every occurrence of a smaller forcing diagram. Theorem 6.1 turns eventual agreement of approximations into exact agreement. Section 9 verifies its hypotheses for the two systems, including at limit stages.

## An invariant probability on the line

[Section 11](manuscript/charge-and-lebesgue-measurability.tex#L2016) proves that over ZF + LM the existence of a charge is equivalent to that of a translation-invariant finitely additive probability $P$ on all subsets of $\mathbb R$. Every bounded interval has probability zero. Nevertheless the construction gives

$
 P\{x:x-\lfloor x\rfloor\in S\}=\lambda(S)
 \qquad(S\subseteq[0,1]).
$

For every origin and spacing the cell index and the position in the cell are independent. A single system of conditional probabilities gives normalized Lebesgue measure on each cell and also specifies the law on each translated lattice of fixed position. In both models either family of conditional laws recovers $P$ by integration. The two consistency strengths in the table stay the same with these requirements. Proposition 11.4 states the precise hypotheses for exchanging integrals.

## Verification

**Protocol_A tracked author verification** · [Edition 2](https://github.com/elliotglazer/protocols/blob/9d4be56ed4955ad66a82db6ed1acdbaf4f4144cb/Protocol_A.md) · 16 December 2026

This is an AI-generated research manuscript. Additional readers from the same model family examined precursor arguments and an earlier combined TeX revision. The revised proof and the new §11 received author checks. The earlier readers did not review §11. There has been no external peer review or formal verification.

- [Project scope and assumptions](PROJECT.md)
- [Proof and application inventory](verification/CLAIMS.md)
- [Published sources and forcing details](verification/SOURCES.md)
- [Analytic and elementary arguments](verification/FOUNDATIONS.md)
- [Objections, revisions and review scope](verification/FINDINGS.md)
- [Release, reproduction and effort record](verification/RELEASE.md)

From the repository root run `python lm-charge/verification/check.py` to check [the manifest](SHA256SUMS) and internal references. Add `--rebuild` for a fresh PDF build and byte comparison with the release PDF. No mathematical step depends on a computer calculation.
