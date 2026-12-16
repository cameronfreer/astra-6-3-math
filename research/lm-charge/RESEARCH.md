# Lebesgue measurability and a charge on the integers

[Current paper](../../lm-charge/manuscript/charge-and-lebesgue-measurability.pdf) · [Precise targets](../../lm-charge/PROJECT.md) · [First edition](https://github.com/elliotglazer/astra-6-3-math/tree/lm-charge-v1.0.0/lm-charge) · [Second edition](https://github.com/elliotglazer/astra-6-3-math/tree/lm-charge-v1.1.0/lm-charge)

**Can every set of reals be Lebesgue measurable while there is a finitely additive probability on all subsets of the integers that vanishes on singletons?** The paper gives two relative consistency proofs. The distinction between them is the amount of choice available in the resulting model.

Write $\mathsf{LM}$ for Lebesgue measurability of every subset of the line, using outer measure from countable interval covers. A *charge* here is a finitely additive $m:\mathcal P(\omega)\to[0,1]$ with $m(\omega)=1$ and $m(\{i\})=0$ for every $i$. Its domain must include every subset of $\omega$ in the final model.

| Theory in the symmetric model | Equiconsistent with | First uncountable ordinal in the construction |
|---|---|---|
| $\mathsf{ZF}+\mathsf{LM}+$ a charge | $\mathsf{ZF}$ | The ground $\beth_\omega$, of countable cofinality |
| $\mathsf{ZF}+\mathsf{DC}+\mathsf{LM}+$ a charge | $\mathsf{ZFC}+$ a strongly inaccessible cardinal | The ground inaccessible $\kappa$ |

Both constructions can preserve the values of any one prescribed ground charge on the old subsets of $\omega$. They also yield a medial limit and rule out a finite Banach–Tarski duplication of a ball of positive finite volume. The [statements in §1](https://github.com/elliotglazer/astra-6-3-math/blob/b0dc58b231bc26f999c77cbdc60d479d4d6ea8c4/lm-charge/manuscript/charge-and-lebesgue-measurability.tex#L68-L146) distinguish two useful obstructions. A charge taking only values zero and one on *all* subsets would violate $\mathsf{LM}$. Any charge, even a real-valued one, gives a set without the Baire property.

## Editions and research history

| Release | What changed | Evidence |
|---|---|---|
| [1.0.0](https://github.com/elliotglazer/astra-6-3-math/blob/d117bdd50966e639c206536f7e6af59381275f5b/lm-charge/manuscript/charge-and-lebesgue-measurability.tex) | Combined the finite-support model and the dependent-choice model, including the integral identities and the volume consequence. | [Release record](https://github.com/elliotglazer/astra-6-3-math/blob/d117bdd50966e639c206536f7e6af59381275f5b/lm-charge/verification/RELEASE.md) · [Manifest](https://github.com/elliotglazer/astra-6-3-math/blob/d117bdd50966e639c206536f7e6af59381275f5b/lm-charge/SHA256SUMS) |
| [1.1.0](https://github.com/elliotglazer/astra-6-3-math/blob/b0dc58b231bc26f999c77cbdc60d479d4d6ea8c4/lm-charge/manuscript/charge-and-lebesgue-measurability.tex#L2016-L2293) | Added §11 on a translation-invariant probability on the line, its conditional laws and exchange of integrals. The proofs of the two constructions are unchanged. | [Release record](https://github.com/elliotglazer/astra-6-3-math/blob/b0dc58b231bc26f999c77cbdc60d479d4d6ea8c4/lm-charge/verification/RELEASE.md) · [Manifest](https://github.com/elliotglazer/astra-6-3-math/blob/b0dc58b231bc26f999c77cbdc60d479d4d6ea8c4/lm-charge/SHA256SUMS) |

### Reading the archive

The [42 research files](notes/) include 38 for the first edition and four for the second. The [provenance record](PROVENANCE.md) identifies all eleven historical versions in the [snapshot ledger](https://github.com/elliotglazer/astra-6-3-math/blob/b0dc58b231bc26f999c77cbdc60d479d4d6ea8c4/lm-charge/verification/FINDINGS.md#review-objects). Ten match their recorded SHA-256 digests exactly. H0 omits a supersession link and administrative and review instructions. The [inventory](SOURCE-FILES.tsv) gives the original and delivered hashes and identifies editorial changes for every file. The released manuscripts J2 and J5 remain at the two commits linked above.

| Historical versions | How to read them |
|---|---|
| [H0](notes/work/charge-checkpoint-2026-12-16-finite.md) · [H1](notes/drafts/H1.tex) · [H2](notes/output/pdf/charge-and-lebesgue-measurability.tex) · [H3](notes/drafts/H3.tex) | The finite-chart outline, first manuscript, corrections to the representation and integral arguments, then a source revision. These versions treat the model without dependent choice. |
| [P0a](notes/work/dc-approximation-P0.md) · [P0b](notes/work/dc-diagram-P0.md) | First paired notes on analytic approximation and forcing. Read P0b with P0a. The diagram filename in the original P0a link was later reused for P1b. |
| [P1a](notes/work/dc-approximation.md) · [P1b](notes/work/dc-diagram.md) | The analytic and forcing arguments as they stood when combined. The marked partitions in P1a supply the coherent charges required by P1b. |
| [J1](notes/drafts/J1.tex) | The combined draft introduced one induction for both models. The first edition J2 incorporates subsequent revisions. |
| [J3](notes/drafts/J3.tex) · [J4](notes/drafts/J4.tex) | First §11 draft and revised measure argument. The working fragments on [conditioning](notes/drafts/fragments/conditioning.tex) and [reverse conditioning](notes/drafts/fragments/reverse-conditioning.tex) belong inside the paper. J5 includes the lattice laws and Corollary 11.5. |

These are selected mathematical sources. Some preliminary branches and transient versions are absent. The checks below address particular stages, and some early findings survive only in the ledger. For the final statements and proof status, use the corresponding release.

### 1. The finite-support construction

The initial obstacle was to preserve an entire function while adjoining reals. The measurability proof compares decisions made in different generic extensions after identifying the same random real. A charge chosen arbitrarily in each extension can give different answers on a common set of integers.

The construction records the extensions in labelled forcing diagrams called *charts*. A chart has a greatest vertex. A smaller chart can occur in a larger one in several ways. If $W_c$ is the extension at an earlier vertex $c$, the assignment must give a single name per type satisfying

$$
m_v(A)=m_c(A)\qquad\bigl(c\preceq v,\ A\in\mathcal P(\omega)^{W_c}\bigr)
$$

for **every occurrence**. Recording the embeddings and ordered inputs is essential. Isomorphic top algebras can have different histories. Ordinary joins localize supported reals. Joins over a common random real prevent contradictory membership decisions on a set of positive measure. A single support for a sequence of arbitrary sets of reals gives simultaneous Borel representatives off one coded null set, avoiding a countable choice of codes. See [§§2–3](https://github.com/elliotglazer/astra-6-3-math/blob/b0dc58b231bc26f999c77cbdc60d479d4d6ea8c4/lm-charge/manuscript/charge-and-lebesgue-measurability.tex#L191-L542).

The first breakthrough was to separate the desired charge from the auxiliary ultrafilters used to construct it. A partition of $[0,1)$ with integer marks assigns mass to $A$ equal to the length of the cells marked in $A$. Taking a limit while marks escape finite sets gives a charge. Smoothing the auxiliary law restores norm convergence for Hilbert-valued tests while preserving these mass readings. Thus the finite-height method can update the auxiliary law repeatedly without losing the values already prescribed.

One correction between H1 and H2 is easy to miss. A function whose domain is the old unit interval has no values at newly added reals. The proof must transport the *code* of a step function and evaluate it in each extension. In the combined paper the record includes the actual endpoints, even a boundary between adjacent cells with identical marks. The [representation and uniformity checks](../../lm-charge/verification/FINDINGS.md#construction-and-forcing) explain where this is used.

The early alternatives include [prescribed charts](notes/work/prescribed-chart-forcing.md), [chain conditions](notes/work/agent-tree-ccc-charts.md), [binary diagrams](notes/work/agent-profiles-binary-diagrams.md), [localization of random charts](notes/work/agent-profiles-panel-chart.md), [paired height laws](notes/work/agent-model-paired-heights.md), [coherent towers](notes/work/agent-tags-idempotent-towers.md) and [a Hilbert-space ultrafilter](notes/work/universal-hilbert-ultrafilter.md). The [forcing source check](notes/work/charge-protocol-forcing.md) complements the finite-stage checks of [lifts](notes/work/agent-lifts-finite-chart-audit.md), [temporal diagrams](notes/work/agent-profiles-finite-audit.md), [semigroups](notes/work/agent-orthogonal-finite-semigroup-audit.md), [smoothing](notes/work/agent-synchronization-chronological-smoothing.md) and [histogram preservation](notes/work/agent-tags-simultaneous-audit.md).

The final finite construction needs no inaccessible cardinal. Each finite chart has forcing size below the ground $\beth_\omega$, so no real localized there can code a wellorder of that type. On the other hand, once a chart counts $\beth_n$, each old subset of $\beth_n$ is coded by a real there. The next collapse can therefore count $\beth_{n+1}$. Choosing real codes for these order types all at once would make their supremum countable, which explains the [failure of countable choice for sets of reals](https://github.com/elliotglazer/astra-6-3-math/blob/b0dc58b231bc26f999c77cbdc60d479d4d6ea8c4/lm-charge/manuscript/charge-and-lebesgue-measurability.tex#L543-L569).

### 2. Why dependent choice needed another argument

There were two distinct limit problems.

* **Analysis.** A scalar ultrafilter limit need not preserve Hilbert norm convergence. Even an orthonormal sequence converges weakly to zero along a free ultrafilter while every norm is one. And estimates integrated over a random parameter do not automatically hold at the particular real used in a join.
* **Forcing.** A short sequence of names chosen in the full extension need not have a ground-model support obtained by taking the union of their individual supports. The support bound must work after the collapses, and the choices of names themselves need to be controlled.

Simply allowing ground-countable charts does not solve the forcing problem. The [diagram note P1b, §7](notes/work/dc-diagram.md) considers this variant. Its charts all have rank below the ground $\omega_1$, which becomes countable. At each of those ranks there is a real missing from every earlier chart. A simultaneous choice of such reals could be coded by a single real, which would itself belong to one chart and so contradict the choice at the next rank.

On the analytic side, the [proposed extension of integrated tests](notes/work/dc-induction.md) ran into a [product counterexample](notes/work/dc-rows.md). The [stable-filter argument](notes/work/dc-semigroup.md) explores the role of substitution. In the final construction, marks record which approximation to use when substituting a partition into a cell. For a fixed occurrence, the eventual comparison must work above one threshold for every finite arity. A threshold chosen only after seeing the later test would not suffice.

[Theorem 6.1 and §§7–8](https://github.com/elliotglazer/astra-6-3-math/blob/b0dc58b231bc26f999c77cbdc60d479d4d6ea8c4/lm-charge/manuscript/charge-and-lebesgue-measurability.tex#L1064-L1647) turn eventual compatibility into exact agreement. Substitution gives a semigroup. A minimal left ideal leads to a common compact space of scalar readings. If that space had more than one point, choose an open set whose closure is proper. A family of tilings survives all the subsequent finite smoothings and furnishes a substitution sending every reading into that closure. This contradicts density in the common space. Once the readings are independent of the input marks, agreement at large marks suffices even at mark zero.

[Section 9](https://github.com/elliotglazer/astra-6-3-math/blob/b0dc58b231bc26f999c77cbdc60d479d4d6ea8c4/lm-charge/manuscript/charge-and-lebesgue-measurability.tex#L1648-L1840) verifies the hypotheses first at bounded finite height and then at arbitrary chart ranks. The finite approximations must eventually retain each fixed ancestor occurrence and preserve shared subcharts at joins. The proof solves the finite systems on the full Boolean algebras **before** mixing according to which truncation is selected. Conditioning first could destroy the product argument needed for the join.

On the forcing side [Proposition 3.4](https://github.com/elliotglazer/astra-6-3-math/blob/b0dc58b231bc26f999c77cbdc60d479d4d6ea8c4/lm-charge/manuscript/charge-and-lebesgue-measurability.tex#L571-L674) separates the $<\kappa$-closed order of charts from a direct union of algebras satisfying the $\kappa$-chain condition. This lets the proof bound the possible names and place their deciding antichains in a common chart. The symmetric model contains every sequence of its members of length $<\kappa$ from the full extension, giving DC. The [objections and corrections I16–I27](../../lm-charge/verification/FINDINGS.md#extension-to-dependent-choice-and-the-combined-proof) track these two arguments separately.

The two rounds of mathematical checks have different inputs.

* The developing notes were checked for [analytic estimates](notes/work/dc-check-analytic.md), [diagram compatibility](notes/work/dc-check-diagram.md), [forcing and choice](notes/work/dc-check-forcing.md), [induction](notes/work/dc-check-induction.md), [towers](notes/work/dc-check-tower.md) and [truncations](notes/work/dc-check-truncation.md). The truncation check expressly identifies P0a and P0b.
* The seven checks of J1 cover [forcing](notes/work/combined-force.md), [observation fields](notes/work/combined-fields.md), [tower projection](notes/work/combined-tower.md), [scalar readings](notes/work/combined-scalar.md), [mixing](notes/work/combined-trunc.md), [measure and consistency conclusions](notes/work/combined-limits.md) and [possible counterexamples](notes/work/combined-skeptic.md). The two notes on tower projection and measure refer to this [combined draft J1](notes/drafts/J1.tex) as `first.tex`. The readers were AI models. Subsequent revisions received author checks only.

### 3. From a charge to a probability on the line

In $\mathsf{ZF}+\mathsf{LM}$ let $\lambda$ be Lebesgue measure and let $L_m$ denote integration of bounded sequences against the charge. The second edition defines one probability for all origins and spacings by

$$
W_n=[-(n+1),n+1),\qquad
P(A)=L_m\left(\left(\frac{\lambda(A\cap W_n)}{2(n+1)}\right)_{n\in\omega}\right).
$$

Translating a window by $t$ changes the normalized measurement by at most $|t|/(n+1)$. This gives translation invariance without any shift-invariance hypothesis on $m$. Conversely, pushing any translation-invariant finitely additive probability forward by $x\mapsto\lfloor |x|\rfloor$ gives a charge in ZF alone.

Every bounded interval has $P$-probability zero, yet the fractional part has the uniform law. More generally, for any $a>0$ and $b\in\mathbb R$ the cell index $\lfloor(x-b)/a\rfloor$ and position in the cell are independent. On a cell the conditional law is normalized Lebesgue measure. On the lattice of points at a fixed position the construction uses normalized counts in the same windows. This supplies coherent extra data on specified null events. No uniqueness or extension to every nonempty conditioning event is claimed. See [Theorem 11.1 and Proposition 11.3](https://github.com/elliotglazer/astra-6-3-math/blob/b0dc58b231bc26f999c77cbdc60d479d4d6ea8c4/lm-charge/manuscript/charge-and-lebesgue-measurability.tex#L2016-L2221).

There is a choice issue even in calling the cell laws countably additive. One cannot simply select near-optimal interval covers for countably many sets. [Lemma 11.2](https://github.com/elliotglazer/astra-6-3-math/blob/b0dc58b231bc26f999c77cbdc60d479d4d6ea8c4/lm-charge/manuscript/charge-and-lebesgue-measurability.tex#L2096-L2149) first handles a sequence of null sets by taking successively finer dyadic translates. Unions of the resulting disjoint layers have measure zero or one by translation invariance modulo null sets. If the original union had positive measure, measuring subunions of layers would give a two-valued charge. With this excluded, least-index dyadic approximations and one null remainder suffice to obtain countable additivity.

## Dependencies, boundaries and next checks

* **Consistency strength.** The inaccessible lower bound already applies to $\mathsf{ZF}+\mathsf{DC}+\mathsf{LM}$. The [source check CF-10](../../lm-charge/verification/SOURCES.md#cf-10-lower-bound-in-theorem-12) identifies the exact consistency conclusion in Shelah's 1984 paper. The finite model lacks the choice hypothesis of that comparison. The [forcing inputs](../../lm-charge/verification/SOURCES.md) and [analytic details](../../lm-charge/verification/FOUNDATIONS.md) are listed separately.
* **Integration.** [Corollary 10.2](https://github.com/elliotglazer/astra-6-3-math/blob/b0dc58b231bc26f999c77cbdc60d479d4d6ea8c4/lm-charge/manuscript/charge-and-lebesgue-measurability.tex#L1916-L1993) supplies commutation with integration for uniformly bounded measurable sequences on complete probability spaces. [Proposition 11.4](https://github.com/elliotglazer/astra-6-3-math/blob/b0dc58b231bc26f999c77cbdc60d479d4d6ea8c4/lm-charge/manuscript/charge-and-lebesgue-measurability.tex#L2222-L2293) states the extra assumption needed for exchanging integrals and proves a converse. The exchange involves a countably additive factor. Using $P$ in both variables, the indicator of $|x|<|y|$ gives iterated integrals zero and one.
* **Further questions.** How far can the conditioning domain grow while retaining translation covariance and the multiplication rule? The window-count proof uses a uniform bound on the number of points per unit interval to control both endpoints. For the reverse conditional law, isolate the countable union of rectangles in Corollary 11.5 and determine which restricted integral comparisons suffice for that case.
* **Review priorities.** Recheck the quantifiers on approximation thresholds, the order of mixing at limit charts and the passage from local names to a single supported sequence. The [claim inventory](../../lm-charge/verification/CLAIMS.md) and [version-specific record](../../lm-charge/verification/RELEASE.md) document informal author verification of an AI-generated paper. The earlier checks did not cover the new §11. Neither version has an independent referee report or formal verification on record.
