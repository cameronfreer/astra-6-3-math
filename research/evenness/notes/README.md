# Evenness in ZF · Sixteen standalone research texts

**Coverage** · [evenness-v1.0.0](https://github.com/elliotglazer/astra-6-3-math/tree/evenness-v1.0.0/evenness) · 12 December 2026 · [commit 075eb66](https://github.com/elliotglazer/astra-6-3-math/commit/075eb66bdb0f932b821f0baa50a992fe226395c0)

The single release contains **both** pure ZF separations. Relative to consistency of ZF, its [Theorem 1.1](https://github.com/elliotglazer/astra-6-3-math/blob/075eb66bdb0f932b821f0baa50a992fe226395c0/evenness/manuscript/evenness.tex#L77-L116) gives one model with dependent choice, weak evenness and failure of moderate evenness, and another with moderate evenness and failure of strong evenness. The [release record](https://github.com/elliotglazer/astra-6-3-math/blob/075eb66bdb0f932b821f0baa50a992fe226395c0/evenness/verification/RELEASE.md) describes Protocol_A tracked author verification. The supplementary preservation work does not change the tagged proof or confer that verification status on discarded or preliminary arguments.

Version 1 of this supplement dates from 16 December 2026. It follows the [cumulative handoff amendment](https://github.com/elliotglazer/protocols/blob/ed51f74964c5fcddeb6ce0c517c1c1c4937b332a/Protocol_A.md#publish-the-cumulative-research-handoff). The original paper used [the earlier framework](https://github.com/elliotglazer/protocols/blob/9d4be56ed4955ad66a82db6ed1acdbaf4f4144cb/Protocol_A.md).

## Provenance and limits

These are the sixteen recovered standalone mathematical TeX files from 6–12 December 2026, byte for byte. [ORIGINS.tsv](ORIGINS.tsv) gives each original filename, byte count and SHA-256 digest. W0, B0, B1, B2 and Z0 match the corresponding [release findings](https://github.com/elliotglazer/astra-6-3-math/blob/075eb66bdb0f932b821f0baa50a992fe226395c0/evenness/verification/FINDINGS.md#evidence-versions). W01–W03 and R01–R08 are identifiers added for this guide. The table descriptions are editorial. No original in this collection was reconstructed.

This selection covers the first separation and the work toward the second through the permutation model. The source handoff and its attachments, exploratory scratch files and intermediate joint drafts are outside this selection. The reference to `04-odd-tower.md` in W01 identifies the starting proposal. W01 states the return property and develops its own test. For the final pure construction and the substantive repairs use the pinned Part III and findings D3, D5–D9. This selection leaves gaps in the interim history and makes no claim of a continuous record.

## Pairing without halving

All three principles quantify over every infinite set. A pairing is a fixed-point-free involution. A halving orients the pairs, or equivalently gives a bijection with $2\times Y$ for some $Y$. A doubling gives a bijection with $2\times X$ for the original set $X$.

| Source | Question and outcome in the working text |
| --- | --- |
| [W01 · Odd-order tower](standalone/zf-pairing-odd-tower.tex) | Tests the proposed addition of continuous odd-order cocycles. The $S_3$ return calculation gives triples, and the finitary alternating group gives a test against finite permutation fibers. This is a historical counterexample argument. The final paper makes no claim about this tower. |
| [W02 · Countable-group extension](standalone/zf-pairing-cyclic-reduction.tex) | An infinite auxiliary fiber handles a chosen family of quotients. A further quotient defeats the countably based construction. |
| [W03 · Single rows](standalone/zf-pairing-one-row.tex) | A local forcing treats arbitrary countable bundles computed in a single row. Names can depend on several rows at once. |
| [W0 · First separation](standalone/zf-pairing-separation.tex) | The first complete standalone argument uses nested tails. A return that is odd in row $i$ can change higher rows as well. Compare the revised [Part I](https://github.com/elliotglazer/astra-6-3-math/blob/075eb66bdb0f932b821f0baa50a992fe226395c0/evenness/manuscript/evenness.tex#L149-L708). |

The change in W0 lets a second return from a later tail align the finite Sylow data while preserving the original parity. The two relevant claims are [Proposition 5.1](https://github.com/elliotglazer/astra-6-3-math/blob/075eb66bdb0f932b821f0baa50a992fe226395c0/evenness/manuscript/evenness.tex#L480-L557) and [Theorem 6.1](https://github.com/elliotglazer/astra-6-3-math/blob/075eb66bdb0f932b821f0baa50a992fe226395c0/evenness/manuscript/evenness.tex#L633-L708). The latter reduces arbitrary names to countable bundles and handles unmatched points using dependent choice.

## Halving without doubling

The intermediate models vary from file to file. A positive result for one class of quotients gives no general rule for arbitrary names. The negative tests below refer to the constructions and hypotheses in their own files.

| Source | Question and outcome in the working text |
| --- | --- |
| [R01 · Random rows](standalone/moderate-evenness-random-quotients.tex) | Simultaneous halvings for subspace quotients leave an obstruction for lifts preserving each row's measure. |
| [R02 · Coupled rows](standalone/moderate-evenness-coupled-rows.tex) | Diagonal coupling in finite blocks repairs that example. A family with different stabilizers defeats uniform coupling. |
| [R03 · Finite fibers](standalone/moderate-evenness-finite-fibers.tex) | Contrasts finite-to-one and countable-to-one maps into $\omega_2$. |
| [R04 · Countably many quotients](standalone/moderate-evenness-countable-quotients.tex) | One array of halvings handles countably many quotients per column. An uncountable list of Prüfer quotients supplies a further test. |
| [B0 · Rotation obstruction](standalone/moderate-evenness-rotation-obstruction.tex) | Uses CH and a bound on the number of cycles to rule out one class of rotation models. |
| [R05 · Sequence spaces](standalone/moderate-evenness-linear-model.tex) | Uses an integral triangular action on a linearly orderable witness. A countable-to-one quotient escapes the finite-to-one result. |
| [R06 · Finite powers](standalone/moderate-evenness-finite-powers.tex) | Compares fixed tuple length with the union over all lengths. The obstructing finite fibers have unbounded powers of two in their sizes. |
| [B2 · Inserting coordinates](standalone/moderate-evenness-unitriangular.tex) | A congruence for finite actions leaves an obstruction to simultaneous control across a countable direct sum. |
| [R07 · Abelian actions](standalone/moderate-evenness-abelian-actions.tex) | Investigates common supported kernels for countably many maps to small abelian groups. The bounds and cardinal arithmetic hypotheses matter. |
| [R08 · Binary tests](standalone/moderate-evenness-binary-actions.tex) | Extends the rotation obstruction to direct sums of arbitrary size by testing maps into a direct sum of Prüfer groups. The finite support of each group element matters. |
| [B1 · Wreath actions](standalone/moderate-evenness-wreath.tex) | Treats quotients of the whole set of finite sequences. A countable-to-one quotient of a sequence space still resists halving. |
| [Z0 · Matrix towers](standalone/evenness-matrix-towers.tex) | Gives the matrix group argument and an application in a permutation model **with atoms**. The positive assertion in pure ZF requires the additional construction in Part III of the paper. |

The change from B1 and B2 to Z0 is visible in the [section test](https://github.com/elliotglazer/astra-6-3-math/blob/075eb66bdb0f932b821f0baa50a992fe226395c0/evenness/manuscript/evenness.tex#L1098-L1164). An action commuting with a given group on one transitive orbit yields a homomorphism into a quotient of a subgroup. Fix a lift of the switch first. Its finite support bounds the factors that the commutator must kill. The lengths of the paths can then depend on the lift even when the depths of all factors together have no finite bound.

For the obstruction to doubling see the [terminal stabilizer and double-coset count](https://github.com/elliotglazer/astra-6-3-math/blob/075eb66bdb0f932b821f0baa50a992fe226395c0/evenness/manuscript/evenness.tex#L1508-L1569). The final proof counts exactly $2^h$ copies of one moving type. A doubling would have to preserve this finite positive count. For the passage to pure sets compare [the graph-entry argument](https://github.com/elliotglazer/astra-6-3-math/blob/075eb66bdb0f932b821f0baa50a992fe226395c0/evenness/manuscript/evenness.tex#L1947-L1988), [the test for an action at one filter](https://github.com/elliotglazer/astra-6-3-math/blob/075eb66bdb0f932b821f0baa50a992fe226395c0/evenness/manuscript/evenness.tex#L1990-L2016) and [the construction for all infinite sets](https://github.com/elliotglazer/astra-6-3-math/blob/075eb66bdb0f932b821f0baa50a992fe226395c0/evenness/manuscript/evenness.tex#L2817-L2972).

## How to use these sources

Begin with the [paper](https://github.com/elliotglazer/astra-6-3-math/blob/075eb66bdb0f932b821f0baa50a992fe226395c0/evenness/manuscript/evenness.pdf), [claim inventory](https://github.com/elliotglazer/astra-6-3-math/blob/075eb66bdb0f932b821f0baa50a992fe226395c0/evenness/verification/CLAIMS.md), [sources](https://github.com/elliotglazer/astra-6-3-math/blob/075eb66bdb0f932b821f0baa50a992fe226395c0/evenness/verification/SOURCES.md) and [findings D1–D9](https://github.com/elliotglazer/astra-6-3-math/blob/075eb66bdb0f932b821f0baa50a992fe226395c0/evenness/verification/FINDINGS.md#d1). References in the early texts belong to the approach under examination. The release proves both results directly and gives its own foundations. In particular, the transfer citations in the exploratory texts carry no part of the released universal positive assertions.

For further review, compare the two endpoint plans in [Lemma 15.4](https://github.com/elliotglazer/astra-6-3-math/blob/075eb66bdb0f932b821f0baa50a992fe226395c0/evenness/manuscript/evenness.tex#L2173-L2235) with [the product argument in Lemma 16.2](https://github.com/elliotglazer/astra-6-3-math/blob/075eb66bdb0f932b821f0baa50a992fe226395c0/evenness/manuscript/evenness.tex#L2345-L2441). Check that simultaneous compatibility with a given common refinement survives every intermediate step. For the final countable selection, compare the agreement event in [Lemma 19.1](https://github.com/elliotglazer/astra-6-3-math/blob/075eb66bdb0f932b821f0baa50a992fe226395c0/evenness/manuscript/evenness.tex#L2873-L2957) with the single-filter test in §15. Neither check reduces to a finite identity.

The standalone texts are UTF-8 TeX files. To typeset one, copy it into an empty directory and run `pdflatex -no-shell-escape -interaction=nonstopmode -halt-on-error FILENAME.tex` there twice. For the released computations, use a checkout of the pinned paper repository and run `python evenness/scripts/verify.py` with Python 3.10 or later. Add `--build` for the paper's PDF check. See the [exact build and algebra record](https://github.com/elliotglazer/astra-6-3-math/blob/075eb66bdb0f932b821f0baa50a992fe226395c0/evenness/verification/RELEASE.md#c1-supplementary-exact-identities).
