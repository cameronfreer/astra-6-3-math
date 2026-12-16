# Forceable HOD and the order of grounds

**Research archive · 16 December 2026**  
[Version 1.0.0, 12 December](https://github.com/elliotglazer/astra-6-3-math/tree/forceable-hod-v1.0.0/forceable-hod) · [Paper](../../forceable-hod/manuscript/forceable-hod.pdf) · [Source](../../forceable-hod/manuscript/forceable-hod.tex) · [Project statement](../../forceable-hod/PROJECT.md) · [Review ledger](../../forceable-hod/verification/FINDINGS.md)

If set forcing over $V$ can produce a universe satisfying $V=\mathrm{HOD}$, must $V$ have a ground $W$ with $W=\mathrm{HOD}^W$? A ground here is a transitive inner model of ZFC with all ordinals over which $V$ is a **set** forcing extension. The trivial ground is allowed. The equality uses the ground’s own definitions. HOD in the surrounding universe can answer a different question.

The paper proposes a counterexample relative to consistency of ZFC. In Theorem A a real $x$ suffices for $V=\mathrm{HOD}_x$. A single parameter-free definition enumerates all grounds as a strictly decreasing sequence $(X_i)_{i\in\mathrm{Ord}}$ starting with $V$, with

$$
\mathrm{HOD}^{X_i}\subseteq X_{i+1}\subsetneq X_i,
\qquad
X_b=\bigcap_{i<b} X_i\quad\text{at each nonzero limit } b.
$$

Every ground satisfies GCH. The mantle is not a ground. Theorem B adds a separation requirement to obtain equality at the first inclusion. This is a claim about a modified construction. The [release record](../../forceable-hod/verification/RELEASE.md) describes an informal author check. External review and formal verification remain outstanding.

## How the construction changed

### 27–28 November 2026 · What must go wrong in every ground?

The [rank-cutoff analysis](notes/rank-cutoff-and-omega-hod-grounds.md) and [cofinal cost criterion](notes/cofinal-cost-criterion.md) test how far the first witness to failure of ordinal definability can move as one descends. A fixed small parameter or uniformly cheap forcing across a cofinal family could obstruct a counterexample. The [parameter-size estimate](notes/strategy1-parameter-size-bound-for-hod-of-a-ground-2026-11-27.md) and [small-ground localization](notes/strategy5-small-ground-parameter-localization-2026-11-27.md) develop that constraint.

The [finite columns](notes/strategy5-diagonal-finite-columns-and-increasing-hod-defect-2026-11-27.md) test whether strict descent at every finite stage could suffice. Their [limit](notes/strategy5-diagonal-column-omega-limit-ground-2026-11-27.md) and the [first possible witness there](notes/omega-hod-limit-first-possible-witness.md) expose the extra obligation at a limit. The [nondensity example](notes/strategy5-limit-projection-and-diagonal-nondensity-2026-11-27.md) and [complete generation calculation](notes/strategy5-limit-diagonal-complete-generation-2026-11-27.md) address different questions. Arbitrary Boolean operations on factors can generate an algebra even if their union has no extension below a particular positive element.

Another route tested rigid quotients and a square of a tree forcing. Read the **withdrawal** at the start of the [square-bounding note](notes/strategy1-kl-square-bounding-and-quotient-boundary-2026-11-27.md) before using the original argument. The [antichain calculation](notes/kl-square-antichain-and-invariant-ground-root.md) challenges the ccc premise. The [reflected bounding argument](notes/strategy1-reflected-bounding-and-minimal-self-hod-ground-addendum-2026-11-27.md) investigates a replacement using labelled dense sets. Recovering a bound would not reinstate the earlier proof or all the stronger claims for which it was used. The main theorem does not depend on this side route. In the November sequence, read the R17 withdrawal together with the addendum and its revised scope.

The [bounded-history](notes/strategy5-bounded-history-grafting-limit-obstruction-2026-11-27.md), [reset](notes/strategy5-common-reset-repair-of-countable-graft-2026-11-27.md) and [decoder](notes/strategy5-hidden-permutation-and-lost-row-decoder-2026-11-28.md) tests isolate why good choices separately in every bounded problem need not yield a coherent choice at a limit. The last example still has a self-HOD ground.

### 11 December · Coordinating cuts

The [assessment](notes/assessment-2026-12-11.md) and [coordinated class forcing](notes/coordinated-class-forcing-2026-12-11.md) move the question to related tail extensions. Three difficulties determined the design.

1. A ground can contain a mixture of factors. [Presentation and rigidity](notes/presentation-parameter-and-rigidity-2026-12-11.md), [the initial factor](notes/rigid-initial-factor-2026-12-11.md) and the [compactness test](notes/positive-compactness-obstruction-2026-12-11.md) explain the need to recover a whole layer from a genuinely new ordinal set in **any** candidate ground.
2. Restoration is needed when a lower history changes. The [two-cut test](notes/negative-two-dependent-cuts-2026-12-11.md), [binary coder](notes/negative-regular-binary-coder-2026-12-11.md) and [prepared coding](notes/negative-prepared-coding-2026-12-11.md) distinguish an allowed local extension from a tuple of independently chosen extensions.
3. A countable limit can break [strategic closure](notes/positive-strategic-obstruction-2026-12-11.md) and a [nested trace schedule](notes/positive-nested-schedule-obstruction-2026-12-11.md). A projected trace can miss a dense set. The target became existence of a joint bound for each given short list, allowing a fresh preparation level. This leaves both a strategy on a fixed preparation and a raw product generic outside the conclusion.

### 11–12 December · Manuscripts and corrections

| Evidence | What it records | How to use it |
|---|---|---|
| [D1, 41-page intermediate source](notes/hod-ground-D1.tex) | Older consistency argument. [E01](notes/positive-referee-2026-12-12.md) and [E02](notes/negative-referee-2026-12-12.md) read evolving material through §10. | The intermediate file need not coincide with either read. Compare F08, F10 and F15. |
| [E03, integrated audit](notes/negative-journal-audit-2026-12-12.md) | Two different nodes chosen to complete the same gap would break alignment. | F03 records the 17:57 observation and 18:10 revision on 11 December Pacific time. C10 and C26 now take the least node in the fixed enumeration. |
| [D2, 45-page frozen source](notes/hod-ground-D2.tex) and [E04](notes/fresh-referee-2026-12-12.md) | The fresh reading recommended revision and identified a failure under the weaker intersection rule. | Compare F05–F06 against D3. E04 is an internal fresh read and carries no external referee verdict. |
| [D3, release source](../../forceable-hod/manuscript/forceable-hod.tex) | Tagged version with changes, [source checks](../../forceable-hod/verification/SOURCES.md) and [supplementary proofs](../../forceable-hod/verification/ARGUMENTS.md). | [C01–C49](../../forceable-hod/verification/CLAIMS.md) link hypotheses to applications. [F01–F22](../../forceable-hod/verification/FINDINGS.md) track objections and their dispositions. |

**The intersection countertest.** At a cut through $\omega$, restrict the chosen coordinate to bit zero on controlled stages but to bit one on a single omitted intermediate stage for certain inputs. Controlled stages can compare correctly while the intersection starting at the first controlled stage retains only the root there. Eventual control alone cannot justify this operation. D3 Lemma 4.3 demands increasing control intervals $I_j\subseteq I_\ell$ for $j<\ell$ and coverage of every cut of the union. The first controlled occurrence starts an uninterrupted tail. The condition and interval must be decided together, with a separate witness allowed for each decision. No single filter element below an entire list is inferred. See C11, C15, C24 and C28.

**The consistency correction.** At a cutoff of countable cofinality an externally imposed terminal entry could code a cofinal sequence. Using the full ambient rank segment could also lose Collection. Compare the [reflection test](notes/positive-reflection-2026-12-12.md) and [fixed-top objections](notes/negative-fixed-top-2026-12-12.md) with F15 and C41. For a fixed finite target, D3 reflects the requisite finite list in the source with the index variable, takes ambient set generics for the orders defined there, and uses **values of names of the source**. Each projection comes from the same prepared model. This argument is schematic. The separate implementation at a first inaccessible of $L$ uses a stronger starting assumption.

## How the release aims to close the argument

* **Local data and preparation, C02–C21.** A certificate for the preceding tree must extend into the next stem. Public lower histories witness earlier comparisons. [Restoration at successors](notes/restoration-successor-2026-12-12.md) and [at limits](notes/negative-restoration-limits-2026-12-12.md) track how to complete gaps without changing common data. Terms must fit at the actual cut of evaluation. A bound on the string after evaluation gives no such size estimate by itself.
* **Joint extension, C22–C29.** [Pure rounds](notes/activation-by-pure-rounds-2026-12-12.md) control the extra support too. First check the default and acceptance rules on every admissible tuple, including tuples giving a false reading. Then prove success of the designated case on the actual projected generics. The next selected top lies above the whole preceding support so that no old support already occupies the terminal cut.
* **Truth and preservation, C18–C19 and C30–C35.** The [class antichain test](notes/negative-class-antichain-2026-12-12.md) illustrates the danger of using rectangle forcing truth in its own justification. The stopping argument uses the residual preparation relation. Atomic forcing by bounded prefixes precedes the full forcing theorem. Power Set has a separate bounded-name argument.
* **All grounds, C01 and C36–C40.** At a limit the proof brings a short list of name indices into the lower model before using Boolean limsups. Trivial intersection of the tail algebras alone would not compute the intersection of models. In an arbitrary ground the persistent stationary codes are read above the size of its presentation. The common core cannot itself be a ground, since arbitrarily long fresh paths with old proper prefixes cannot be added by one fixed small forcing. The first failure of containment of a ground in the tower is therefore a successor. A new ordinal set recovers the path at that cut, and the path with old data recovers the whole layer. Compare the [tower argument](notes/tower-and-grounds-2026-12-12.md) and [factor tests](notes/positive-factors-2026-12-12.md).
* **Equality and costs, C43–C48.** The [history test](notes/positive-local-unique-history-2026-12-12.md) and [exact iteration note](notes/positive-exact-iteration-2026-12-12.md) distinguish uniqueness from minimality. Appendix A adds simultaneous separation. Appendix B gives two minima. For $\kappa_i$ the $i$th infinite regular of $L$, the least hereditary size of a defining parameter in $X_i$ is $\kappa_i$. The least forcing size for self-HOD there is $\max(\aleph_1,\kappa_i)$. At the top the witness adds no real and preserves cardinals, cofinalities and GCH. The implementation can change cofinality for larger $\kappa_i$.

## Remaining checks and limits

The closing author review lists no unresolved required finding for D3. A high-value independent check would reconstruct the intersection and its uses in C24 and C28, replay C26 on a tuple with multiple collisions, and audit the order C18 → C19 → C30 → C31 → C32 before accepting C41. A formalization could start with the finite-fragment interpretation and its uniformity in the index. Reproducing the top witness’s preservation features throughout the tower is outside the stated result. The [manifest](../../forceable-hod/SHA256SUMS) and [checker](../../forceable-hod/verification/check.py) concern the deliverables.

## Coverage and provenance

Both complete predecessor TeX files match the D1 and D2 SHA-256 values in the [findings](../../forceable-hod/verification/FINDINGS.md#witnesses-to-the-revision-history). The working copies of E01–E28 were also matched to the original [evidence identifiers](../../forceable-hod/verification/FINDINGS.md#evidence-identifiers) before preparation. E29 concerned production and private exchanges and is omitted. The release record supplies the public build information. The unnumbered files include intermediate tests and four TeX fragments for navigation. “Submitted” and “referee” in the working documents refer to internal review. They imply no journal submission, editorial decision or external peer review.

### The two proofs of Appendix B

The [version history](notes/appendix-b-version-history.md) explains an important change of file contents. The opening of [E13](notes/positive-end-2026-12-12.md) describes the earlier **full-support iteration** under a filename that was later reused. D1, lines 3004–3101, and a [separate surviving iteration fragment](notes/club-iteration.tex) illustrate that approach over $X_0$. The first stationary pattern codes the real and each later one codes the preceding club. Recovering the filter at the limit takes an additional argument. The [surviving chapter](notes/12-force.tex) linked in E13 instead contains the **single-club** method of D2, lines 3431–3557. It codes the path and the generic club together, applies throughout the tower and obtains the sharp size. The exact intermediate source read at the start of E13 is unknown.

The historical index covers 110 original mathematical documents, including the additional TeX fragment below. The separate editorial version history is dated by this archive. These two supplements are listed separately because their roles differ.

| File | Status | SHA-256 |
|---|---|---|
| [club-iteration.tex](notes/club-iteration.tex) | Original TeX fragment with manuscript macros | `099cd5d237454d0a42706054b4a9355d79c5bfe1caebf75f03315005a08fef15` |
| [appendix-b-version-history.md](notes/appendix-b-version-history.md) | Editorial clarification, 16 December 2026 | `7c2a50d0acc7f9a8af29fa848f4d66218c056fb0b4d43200964ffa7bf565d315` |

Dates use the explicit date in the file or its title where present and otherwise the saved calendar date. Time zones can put the same revision on adjacent dates. Historical links to a changing draft now point to the preserved D2 snapshot. Earlier line numbers and conclusions can belong to a different revision. Links to the four retained TeX fragments now point to their copies here. Other editorial changes remove internal logistics and review attributions while preserving the arguments and withdrawals. The dated records retain their historical status even where a later note gives a different answer. This retrospective guide does not reconstruct absent discussions or intermediary builds.

### File index

| 2026 | Record | Document | Copy | SHA-256 of download |
|---|---|---|---|---|
| 11-27 |  | [cofinal-cost-criterion.md](notes/cofinal-cost-criterion.md) | original | `59756f9085b88bb435527e25a63c06731fb99104fbeb9f958b499f52dd011650` |
| 11-27 |  | [combined-density-cutoff-and-hod-descent.md](notes/combined-density-cutoff-and-hod-descent.md) | original | `246e46851f0dcc64939ae40c498a60ebac00088c5726ad192299fd28101d1a4d` |
| 11-27 |  | [kl-square-antichain-and-invariant-ground-root.md](notes/kl-square-antichain-and-invariant-ground-root.md) | edited | `10533837304faaa0462f2ba4e3426dfe8134f8a8491bb81ec9f347673154c590` |
| 11-27 |  | [kl-three-grounds-classification.md](notes/kl-three-grounds-classification.md) | original | `dfb009a002909ca15069b7122a0e1731d3e892a390d7f1bdd4eb1c1a6edada3f` |
| 11-27 |  | [omega-hod-limit-first-possible-witness.md](notes/omega-hod-limit-first-possible-witness.md) | original | `7edc006b32ef394b58aab019d8b1762ee57ad00572c206c8ea281bc2d1679965` |
| 11-27 |  | [rank-cutoff-and-omega-hod-grounds.md](notes/rank-cutoff-and-omega-hod-grounds.md) | original | `1e2fca7d5c103071cdd9a41df9481536e47dd3776ddc5d6cf7836201239e20c3` |
| 11-27 |  | [small-ground-interval-realization.md](notes/small-ground-interval-realization.md) | original | `8666b9eaf0cda27553a357046668ee7711e3befc50fbde4b26171ccf7939b920` |
| 11-27 |  | [strategy1-canonical-collapse-cost-and-club-reflection-2026-11-27.md](notes/strategy1-canonical-collapse-cost-and-club-reflection-2026-11-27.md) | original | `00b0347107741f16a18a5ab9c4bb9f82008c51156ee755a01250a4a38e1af754` |
| 11-27 |  | [strategy1-coherent-family-and-quotient-powers-2026-11-27.md](notes/strategy1-coherent-family-and-quotient-powers-2026-11-27.md) | edited | `101326aab55d53dfb827b58d79112f8d294746345016b365551862851b2b212d` |
| 11-27 |  | [strategy1-countable-quotient-recognition-criterion-2026-11-27.md](notes/strategy1-countable-quotient-recognition-criterion-2026-11-27.md) | original | `a976b1763e7f681b7d90e06de9b8e3961539f5833e3c391955d577ffdbd0f122` |
| 11-27 |  | [strategy1-countably-distributive-decreasing-intersections-2026-11-27.md](notes/strategy1-countably-distributive-decreasing-intersections-2026-11-27.md) | edited | `689eaf94b27e79f9f06e1ddac3b140821e008cb3f7ee9a5ddbc53959b915ea59` |
| 11-27 |  | [strategy1-fixed-algebra-unique-generic-self-hod-ground-2026-11-27.md](notes/strategy1-fixed-algebra-unique-generic-self-hod-ground-2026-11-27.md) | edited | `2c5f05b83034ba8189946c9ff328f10068fe2dbeb110da875baa5cc63340e2fe` |
| 11-27 |  | [strategy1-fixed-cc-rigid-quotient-cofinality-2026-11-27.md](notes/strategy1-fixed-cc-rigid-quotient-cofinality-2026-11-27.md) | edited | `505f747a9a65e5ce42ef0f21003060234a4569f41fb76af2278a4875a8d8315e` |
| 11-27 |  | [strategy1-fixed-rank-parameters-and-vopenka-size-2026-11-27.md](notes/strategy1-fixed-rank-parameters-and-vopenka-size-2026-11-27.md) | edited | `3bdb73ee178b22098871f7d611e07837ca5b77f57a1054c2f7be890bd86c3908` |
| 11-27 |  | [strategy1-high-protection-and-selfification-cost-2026-11-27.md](notes/strategy1-high-protection-and-selfification-cost-2026-11-27.md) | edited | `308212cdcfbd814c0cc6f5c9ac9e765a4852ac27afcc6ba91357e0f704b3d940` |
| 11-27 |  | [strategy1-kl-square-bounding-and-quotient-boundary-2026-11-27.md](notes/strategy1-kl-square-bounding-and-quotient-boundary-2026-11-27.md) | edited | `24ea6d9b271252bc490441d6dc1e81d97a20d1f5ce27680fba364f3f0340f595` |
| 11-27 |  | [strategy1-minimal-submodels-and-generator-descent-tests-2026-11-27.md](notes/strategy1-minimal-submodels-and-generator-descent-tests-2026-11-27.md) | original | `43aea15617f1819480ceb5163d3e41a7d8b5201cde4b888fbd077f9b0388a2e9` |
| 11-27 |  | [strategy1-omega-diagonal-hod-column-audit-2026-11-27.md](notes/strategy1-omega-diagonal-hod-column-audit-2026-11-27.md) | edited | `3c1e6b24728d82ff12f96acf0a46bc75d426f2a552c6be8873badadb8b194c91` |
| 11-27 |  | [strategy1-omega-limit-strategic-closure-boundary-2026-11-27.md](notes/strategy1-omega-limit-strategic-closure-boundary-2026-11-27.md) | edited | `f05895d8944d26406641bad26a8d61d34a9b731b3ff22f9df8157b5df39725fe` |
| 11-27 |  | [strategy1-parameter-size-bound-for-hod-of-a-ground-2026-11-27.md](notes/strategy1-parameter-size-bound-for-hod-of-a-ground-2026-11-27.md) | edited | `883e4ddf28fbb3e6d78b4fd01da5bb2b85d25f610c8278208e47638f155794b8` |
| 11-27 |  | [strategy1-progressive-factor-complete-generation-2026-11-27.md](notes/strategy1-progressive-factor-complete-generation-2026-11-27.md) | edited | `f36ac72a54ffc0bdeb01fae13af004fa7aeaf7608a73476cd39345a7c156530a` |
| 11-27 |  | [strategy1-rank-cutoffs-and-fixed-cc-cofinality-2026-11-27.md](notes/strategy1-rank-cutoffs-and-fixed-cc-cofinality-2026-11-27.md) | edited | `5826417ad108f79fd62bc8faef5d5baed05a528e938bc4c70976384037034a5b` |
| 11-27 |  | [strategy1-reflected-bounding-and-minimal-self-hod-ground-addendum-2026-11-27.md](notes/strategy1-reflected-bounding-and-minimal-self-hod-ground-addendum-2026-11-27.md) | edited | `4c04f3f5b76d07caac62bc9b059426849dd932ca03685f2ba8c0694e475897d6` |
| 11-27 |  | [strategy1-successor-strategic-closure-countertest-2026-11-27.md](notes/strategy1-successor-strategic-closure-countertest-2026-11-27.md) | edited | `7bea60c41a877b0d377e917e33ec3c00de2d4a66d89ed5c8bc02bc605dba3752` |
| 11-27 |  | [strategy1-three-grounds-and-bounded-density-realization-2026-11-27.md](notes/strategy1-three-grounds-and-bounded-density-realization-2026-11-27.md) | edited | `765147fe7de8db8befd17b574bdaaf8f6665d3f1fc2a590ec2a652b717717c8c` |
| 11-27 |  | [strategy1-unique-invariant-generic-in-retained-model-2026-11-27.md](notes/strategy1-unique-invariant-generic-in-retained-model-2026-11-27.md) | edited | `8d4ffe492b0f9463105b27672fd672a312e17fc9f468ec7e2603d76691fe4e31` |
| 11-27 |  | [strategy5-bounded-exposure-in-mixed-class-columns-2026-11-27.md](notes/strategy5-bounded-exposure-in-mixed-class-columns-2026-11-27.md) | edited | `a97e115cac3d07f9069201b73a7906a52f0bd3c1380ea3aa272698d3843486b2` |
| 11-27 |  | [strategy5-bounded-history-grafting-limit-obstruction-2026-11-27.md](notes/strategy5-bounded-history-grafting-limit-obstruction-2026-11-27.md) | edited | `e8d8afbbb8b45449751d6e1171aeadaef8b1e280ecce2ed549d5fe8b179b766e` |
| 11-27 |  | [strategy5-common-reset-repair-of-countable-graft-2026-11-27.md](notes/strategy5-common-reset-repair-of-countable-graft-2026-11-27.md) | edited | `0b3a45244bad0dd0febcb83d35a841ce9602e0edbc743388ad23538f4e7b4ae2` |
| 11-27 |  | [strategy5-diagonal-column-omega-limit-ground-2026-11-27.md](notes/strategy5-diagonal-column-omega-limit-ground-2026-11-27.md) | original | `16f3b4a684a6978029a4bad6a835b694fe44001c53b52e5ce4e9767ab7fb4fb5` |
| 11-27 |  | [strategy5-diagonal-finite-columns-and-increasing-hod-defect-2026-11-27.md](notes/strategy5-diagonal-finite-columns-and-increasing-hod-defect-2026-11-27.md) | edited | `48c391d55a933d8489fd957c6dc0d3df7f7f94d606b2a13ae37815d59f12a4f4` |
| 11-27 |  | [strategy5-family-prefix-capture-and-diagonal-obstruction-2026-11-27.md](notes/strategy5-family-prefix-capture-and-diagonal-obstruction-2026-11-27.md) | edited | `ad83cb044b109d7b92a1a952eefdcb232d98abd56e1222d821413c53be19728b` |
| 11-27 |  | [strategy5-finite-fresh-witness-condensation-obstruction-2026-11-27.md](notes/strategy5-finite-fresh-witness-condensation-obstruction-2026-11-27.md) | edited | `c1f20a40ba1d82d3cb21b412ac8ce98c8f30079813e99b82f5d2588b8da2220a` |
| 11-27 |  | [strategy5-finite-reset-choices-without-countable-reset-2026-11-27.md](notes/strategy5-finite-reset-choices-without-countable-reset-2026-11-27.md) | edited | `0ccaf93ee6283dc9db5fc9530214858513e146412ef083b5a85d4a40de1803d8` |
| 11-27 |  | [strategy5-first-non-od-cardinal-and-small-forcing-2026-11-27.md](notes/strategy5-first-non-od-cardinal-and-small-forcing-2026-11-27.md) | edited | `3b93521ca07ba196c7f2ab885d72518e0f9ebefa9d5e8c2e9d8e6f1209be6a66` |
| 11-27 |  | [strategy5-fresh-row-height-window-2026-11-27.md](notes/strategy5-fresh-row-height-window-2026-11-27.md) | edited | `faccd1e11f06a0d452bcfaa00e11f3723ed0a03e199bd5f8b17bb8fd2ba27d9a` |
| 11-27 |  | [strategy5-fresh-witness-capture-and-variable-core-boundary-2026-11-27.md](notes/strategy5-fresh-witness-capture-and-variable-core-boundary-2026-11-27.md) | edited | `b7c5f6db4524806b8f42ddd884557759be2d6cb7d8379812a315ed52a497d0f8` |
| 11-27 |  | [strategy5-high-cohen-protection-with-diagonal-hod-descent-2026-11-27.md](notes/strategy5-high-cohen-protection-with-diagonal-hod-descent-2026-11-27.md) | edited | `79d2bbf8357194b6c91c87c69bb25c505c7be8cc156fbd730bd7960742be778a` |
| 11-27 |  | [strategy5-homogeneous-interval-and-incomparable-ground-test-2026-11-27.md](notes/strategy5-homogeneous-interval-and-incomparable-ground-test-2026-11-27.md) | edited | `f8962ee8a6c399eda171340dc860b31b61f4f957c86120a273fc03f08dc6c64b` |
| 11-27 |  | [strategy5-index-thinning-and-cofinal-homogeneity-test-2026-11-27.md](notes/strategy5-index-thinning-and-cofinal-homogeneity-test-2026-11-27.md) | edited | `1ead7042c2e0b37d84d6740d9912b7a35cbff450bb813fa86bfd080ff57abbc0` |
| 11-27 |  | [strategy5-limit-diagonal-complete-generation-2026-11-27.md](notes/strategy5-limit-diagonal-complete-generation-2026-11-27.md) | edited | `a1477985b84db3716b1793617014115317645f722931d6a33d332d12e027437e` |
| 11-27 |  | [strategy5-limit-projection-and-diagonal-nondensity-2026-11-27.md](notes/strategy5-limit-projection-and-diagonal-nondensity-2026-11-27.md) | edited | `9c28a57bdcb3d72840489116e27589c34c29087004d0eb66d04e658aa51c4323` |
| 11-27 |  | [strategy5-limit-successor-jump-and-finite-depth-reduced-factors-2026-11-27.md](notes/strategy5-limit-successor-jump-and-finite-depth-reduced-factors-2026-11-27.md) | original | `e3a005f3b4768748900509d1081e17bc5e7ff82f862e799a34f89b868c91d81a` |
| 11-27 |  | [strategy5-nowhere-rigid-index-witness-criterion-2026-11-27.md](notes/strategy5-nowhere-rigid-index-witness-criterion-2026-11-27.md) | edited | `bb693a6e66ba69537e75ed9a91ab2151a807d86d4c145c22d6b0e9b110817880` |
| 11-27 |  | [strategy5-od-high-cohen-row-captures-global-key-2026-11-27.md](notes/strategy5-od-high-cohen-row-captures-global-key-2026-11-27.md) | edited | `90a13f86d92e6afff38bd7327a2719eb86c888e73fbebe4faddfdb12fe0070cc` |
| 11-27 |  | [strategy5-small-ground-parameter-localization-2026-11-27.md](notes/strategy5-small-ground-parameter-localization-2026-11-27.md) | edited | `12f27ad13c4178dc9ba8176c810e6867ce1b881333c9085530ce67c6bce57768` |
| 11-27 |  | [strategy5-subalgebra-versus-quotient-symmetry-2026-11-27.md](notes/strategy5-subalgebra-versus-quotient-symmetry-2026-11-27.md) | original | `356017f94fb54cd51d0a73526c249a3fe26d0af06e3549a5d2c7a0dc9c1c7590` |
| 11-27 |  | [strategy5-unique-generics-and-selector-self-copies-2026-11-27.md](notes/strategy5-unique-generics-and-selector-self-copies-2026-11-27.md) | edited | `bee35ea348e2dcdb79b01414aaef76588da357db93cb03c647b8fe34171d719c` |
| 11-28 |  | [strategy1-indiscernibility-amplifies-self-hod-grounds-2026-11-28.md](notes/strategy1-indiscernibility-amplifies-self-hod-grounds-2026-11-28.md) | edited | `fa082473f280f0b1a65cf01f908429de317bb09c24250a96506d2e322c8c7d77` |
| 11-28 |  | [strategy1-indiscernible-hull-for-set-constructible-models-2026-11-28.md](notes/strategy1-indiscernible-hull-for-set-constructible-models-2026-11-28.md) | edited | `0f5e7f5127c81789352c7f09febc5f96a53de2498e4d723f854402ec8afd051a` |
| 11-28 |  | [strategy1-removing-low-code-by-ambient-generic-2026-11-28.md](notes/strategy1-removing-low-code-by-ambient-generic-2026-11-28.md) | edited | `a671232d060b3b3d44216839623f0fa51c919e103b763f91b5641275f4d509d9` |
| 11-28 |  | [strategy1-single-iterate-ground-and-short-branch-interface-2026-11-28.md](notes/strategy1-single-iterate-ground-and-short-branch-interface-2026-11-28.md) | edited | `b0b78412717943ad2988e2f9be2948af8258c742c639e1a8f22ba236d7e83a4b` |
| 11-28 |  | [strategy5-current-product-row-array-captures-key-2026-11-28.md](notes/strategy5-current-product-row-array-captures-key-2026-11-28.md) | edited | `0268347cf53a2e72db15292675e2bf0032a0b7c1bad5c5d83d312b118cca34ff` |
| 11-28 |  | [strategy5-growing-rank-enumerations-and-global-parameters-2026-11-28.md](notes/strategy5-growing-rank-enumerations-and-global-parameters-2026-11-28.md) | edited | `33672e63e8767952cd79e9e828c0945c434a10406e7ccad1bd6b7a0a181df89d` |
| 11-28 |  | [strategy5-hidden-permutation-and-lost-row-decoder-2026-11-28.md](notes/strategy5-hidden-permutation-and-lost-row-decoder-2026-11-28.md) | edited | `1fde77815f2ec7ebe7f7085bd9cafd59035bdcfc2b35fb9c8cbf419ed15d836c` |
| 11-28 |  | [strategy5-permutation-invariant-block-capture-2026-11-28.md](notes/strategy5-permutation-invariant-block-capture-2026-11-28.md) | edited | `271bbba77d344f410d170efca9297a24bc736b075ab89e26c1f495b371553dac` |
| 11-28 |  | [strategy5-symmetric-suslin-row-with-an-od-code-2026-11-28.md](notes/strategy5-symmetric-suslin-row-with-an-od-code-2026-11-28.md) | edited | `5cbdba3ab38afef8739ec33536767c7e1ec748973a0b946a86b5dc0348836b6e` |
| 11-28 |  | [strategy5-tail-intersection-no-global-index-2026-11-28.md](notes/strategy5-tail-intersection-no-global-index-2026-11-28.md) | edited | `51456e86acac2b0834f0d23106ad9d22cd6b9070c0e274edb6ba5284c5fa2486` |
| 12-11 |  | [05-small.tex](notes/05-small.tex) | original | `a6c86c80f24fb462346e419f980fbd65418cb2b5012cd0a88cb72ca462e20409` |
| 12-11 |  | [08-class.tex](notes/08-class.tex) | original | `34f9c1c8922415eff9a25988f538e53087d24e78f888ffa996149eae89ebdd29` |
| 12-11 |  | [10-grounds.tex](notes/10-grounds.tex) | original | `f3071917a037d15cab0f322f1e9389c33796914c50ed3bdfe3fdbf327c632a96` |
| 12-11 |  | [12-force.tex](notes/12-force.tex) | original | `d4fa499e804e498c9ddd6a4637e6e1f85309a2c78fb4b3c283d6bf9a1c4b4e3a` |
| 12-11 |  | [assessment-2026-12-11.md](notes/assessment-2026-12-11.md) | original | `c9dea87d3be1d0cd6e5ae70a26fc71cc64aa5de06e6df0e46b3e21db59d41775` |
| 12-11 |  | [collapse-ground-limit-density-2026-12-11.md](notes/collapse-ground-limit-density-2026-12-11.md) | original | `e36c3bab17a849f33110b9ce89e02635d5287efb2388f62ac70d0c4080ad2033` |
| 12-11 | E27 | [coordinated-class-forcing-2026-12-11.md](notes/coordinated-class-forcing-2026-12-11.md) | original | `03c3e189df2cf4961d75eb8e215c64ab0bdd61c329be67f12b2a9b8cac927f82` |
| 12-11 |  | [covering-at-singular-cuts-2026-12-11.md](notes/covering-at-singular-cuts-2026-12-11.md) | original | `55180866a4adea9231cb54bbeeee049c1a979e63af4c698b4f9c0c3132764564` |
| 12-11 | D1 | [hod-ground-D1.tex](notes/hod-ground-D1.tex) | original | `82bff42d1572b3322c966328069c5d57b0ab531a81353f4fa77e5da0bbc8a80a` |
| 12-11 | D2 | [hod-ground-D2.tex](notes/hod-ground-D2.tex) | original | `b72ebb1e08678952745f972e492b32bdff03d64164de6c70a18211c63f09fd88` |
| 12-11 |  | [negative-fine-scale-alignment-2026-12-11.md](notes/negative-fine-scale-alignment-2026-12-11.md) | original | `f26a5599977a6782ca9130831c6fddc398ee6578c4b5d9bf66a220e80f649693` |
| 12-11 |  | [negative-large-algebra-joint-coder-2026-12-11.md](notes/negative-large-algebra-joint-coder-2026-12-11.md) | original | `5e9b975d3310414c22e5e11d67b633834d2d24a5d511837266e0b16ae49e4bfd` |
| 12-11 |  | [negative-locked-normalization-2026-12-11.md](notes/negative-locked-normalization-2026-12-11.md) | original | `3122196e7b44d8998a38bb19fcef43f341ecc6ce1999d063954f01f0ae80401b` |
| 12-11 |  | [negative-prepared-coding-2026-12-11.md](notes/negative-prepared-coding-2026-12-11.md) | original | `45e92fe044ea1eeff3b528738b28fcb7329e96e75e2c986d82c7860a7e0a8112` |
| 12-11 |  | [negative-regular-binary-coder-2026-12-11.md](notes/negative-regular-binary-coder-2026-12-11.md) | original | `9fa7c4062a6dacff16795a29e861eac9eae009de8e5fffb9179621872559d608` |
| 12-11 |  | [negative-sparse-traces-2026-12-11.md](notes/negative-sparse-traces-2026-12-11.md) | original | `90eff0f311032263e5b8592231734322e8eff13084faac34d61727ec79021dc5` |
| 12-11 |  | [negative-two-dependent-cuts-2026-12-11.md](notes/negative-two-dependent-cuts-2026-12-11.md) | original | `dd64a0c14c4c0412aeca11db62a0dc3f4c38e6a3454482f57e1572735287106f` |
| 12-11 |  | [positive-auxiliary-base-2026-12-11.md](notes/positive-auxiliary-base-2026-12-11.md) | original | `0883ef54dfcdb99dbc69ab7aea858370da0bee242fbd248d1eb4d5bff69d30b2` |
| 12-11 | E22 | [positive-compactness-obstruction-2026-12-11.md](notes/positive-compactness-obstruction-2026-12-11.md) | original | `fa858a96abf3cf369300e12a2d1fe3b3867742a6b1bb5f4aa8b31f9302fa9d41` |
| 12-11 | E26 | [positive-limit-square-and-alignment-2026-12-11.md](notes/positive-limit-square-and-alignment-2026-12-11.md) | original | `e9cee74ba8237f07bc18bbe89d076556ce8e2ff603341637a0886671bb73a336` |
| 12-11 |  | [positive-limit-traces-2026-12-11.md](notes/positive-limit-traces-2026-12-11.md) | original | `3ca3c8c4d7ba081a6e1afb8b3e04c55156a3762ce45e6f6f0107eb60b59f4459` |
| 12-11 | E23 | [positive-marker-window-obstruction-2026-12-11.md](notes/positive-marker-window-obstruction-2026-12-11.md) | original | `71f50af13c44525fea17eaa9e9fab3aa8a56a66c1a99cb60773da73387c6679a` |
| 12-11 | E24 | [positive-nested-schedule-obstruction-2026-12-11.md](notes/positive-nested-schedule-obstruction-2026-12-11.md) | original | `3d858e1672611222d37602808f44c48a206ace4816fa79ee3ef7f22fbe5ebd5c` |
| 12-11 |  | [positive-rigid-marker-slices-2026-12-11.md](notes/positive-rigid-marker-slices-2026-12-11.md) | original | `737659e86a865e55734a4521ff8442461e0dbda1e4010ccebbec5bb98b89d42d` |
| 12-11 | E25 | [positive-strategic-obstruction-2026-12-11.md](notes/positive-strategic-obstruction-2026-12-11.md) | original | `65a6cfde70c2c65cbd96f9795d6b58ca4e259c70df02439e5987961ce8696982` |
| 12-11 | E28 | [presentation-parameter-and-rigidity-2026-12-11.md](notes/presentation-parameter-and-rigidity-2026-12-11.md) | original | `1733d1be4a70ebe0e0241e52e72cc8d7dbd23137adf176ee07cfe07c4d4f23a8` |
| 12-11 |  | [reduced-tree-product-homogeneity-2026-12-11.md](notes/reduced-tree-product-homogeneity-2026-12-11.md) | original | `9e505e93f529f3e70056ff252fa7197687b873fe909a29d2b8aa6461e044609c` |
| 12-11 |  | [rigid-initial-factor-2026-12-11.md](notes/rigid-initial-factor-2026-12-11.md) | original | `9f54919768e8f77f1dcce92b16e55e0a515132a6d0863672061f464196b639f8` |
| 12-11 |  | [simultaneous-liftable-symmetries-2026-12-11.md](notes/simultaneous-liftable-symmetries-2026-12-11.md) | original | `9decd07e8be768507e878f9407f856282957502bf71d2b5952e202e1df8582b4` |
| 12-11 |  | [trace-assembly-countable-2026-12-11.md](notes/trace-assembly-countable-2026-12-11.md) | original | `c363c54ff6bdd93ab57bf9feb814518a7cb2603e38976543a9a588ced81ef3ca` |
| 12-12 | E19 | [activation-by-pure-rounds-2026-12-12.md](notes/activation-by-pure-rounds-2026-12-12.md) | original | `e346e7f33680574f3c44caf002d8008765f12cfad91bd405f090558a46cebf20` |
| 12-12 | E04 | [fresh-referee-2026-12-12.md](notes/fresh-referee-2026-12-12.md) | original | `91ac388296449c86900e383f6bb427510799a7a5db625b97692ffddf30dbbde8` |
| 12-12 | E17 | [negative-class-antichain-2026-12-12.md](notes/negative-class-antichain-2026-12-12.md) | original | `47baeb993853717f86082a2ecd81c98c60fdbe57d364200f8df2904b6c313192` |
| 12-12 | E12 | [negative-diagonal-stress-2026-12-12.md](notes/negative-diagonal-stress-2026-12-12.md) | edited | `12ee02d9d6352dd7cfc572d884bf0168ee6720c9fdf4241ca56a0e1bbcdee247` |
| 12-12 | E09 | [negative-fixed-top-2026-12-12.md](notes/negative-fixed-top-2026-12-12.md) | edited | `27bfaec484fa04351864d81352b7b6e1504e362a032e22790430a3ae3d5cbe7f` |
| 12-12 | E03 | [negative-journal-audit-2026-12-12.md](notes/negative-journal-audit-2026-12-12.md) | edited | `9d77e6be8c5caa149d81bca1fd84aecebf2d13ddc6555880571b220bc9be15ad` |
| 12-12 | E15 | [negative-preparation-factorization-2026-12-12.md](notes/negative-preparation-factorization-2026-12-12.md) | original | `71ef2bec2574a26d0b287b143e5b65b18311985e8197f16165b7ec4c303e9387` |
| 12-12 | E02 | [negative-referee-2026-12-12.md](notes/negative-referee-2026-12-12.md) | edited | `8e45c8c47a5a1ee05eab147dfae1e93d3c5a04d555ab97966d51f34416845049` |
| 12-12 | E18 | [negative-restoration-limits-2026-12-12.md](notes/negative-restoration-limits-2026-12-12.md) | original | `af295b21236ec7935f5c8b77e6f3681e18c6bbdbfad26b494c68fe5fa2c596a7` |
| 12-12 | E07 | [negative-scrutiny-2026-12-12.md](notes/negative-scrutiny-2026-12-12.md) | original | `241337c81fd5a41783d0883adead2d54fa2a17496d5afb09346c65cf57f0903c` |
| 12-12 | E13 | [positive-end-2026-12-12.md](notes/positive-end-2026-12-12.md) | edited | `5083111babd23d122231909e334c6c3ce6becb8d685e6034df61672d754bef3e` |
| 12-12 | E11 | [positive-exact-iteration-2026-12-12.md](notes/positive-exact-iteration-2026-12-12.md) | edited | `2d6a40585166be16fec31580a75001f00d37316f7e87fda9ea9a8348e255ea6c` |
| 12-12 | E10 | [positive-factors-2026-12-12.md](notes/positive-factors-2026-12-12.md) | edited | `ecb38e2a150b3873744ff481a892131de3d6fee45517bbb0c6a32b8c71862fb2` |
| 12-12 | E05 | [positive-local-coder-audit-2026-12-12.md](notes/positive-local-coder-audit-2026-12-12.md) | original | `4a3b7c30dd82790f14120a88ecd1024a241ffde64311ffa161177dd2dfb95969` |
| 12-12 | E16 | [positive-local-unique-history-2026-12-12.md](notes/positive-local-unique-history-2026-12-12.md) | original | `1fe00225dcd20d1fc8781b2a3cb49a80cb6bb873c22aad8e706d5422f87595a1` |
| 12-12 | E01 | [positive-referee-2026-12-12.md](notes/positive-referee-2026-12-12.md) | original | `fb8fb53f5c6a5d2e1a1fb97cba8561217319a3399a598718827fcd4af09b29ef` |
| 12-12 | E08 | [positive-reflection-2026-12-12.md](notes/positive-reflection-2026-12-12.md) | edited | `e58d39007fcf207efa5213524fe364b3d424d6c37f7a31191f9424a9ec310141` |
| 12-12 | E14 | [positive-restoration-tests-2026-12-12.md](notes/positive-restoration-tests-2026-12-12.md) | original | `19dedf15fd7a023ce1cc3ba32429c1505acd5e6fd0105068aad0be7f7964442b` |
| 12-12 | E06 | [positive-scrutiny-2026-12-12.md](notes/positive-scrutiny-2026-12-12.md) | original | `2070457903809c32d1f4c2101ff2d985f0babc00c5502ff96b5e93191b586fd4` |
| 12-12 | E21 | [restoration-successor-2026-12-12.md](notes/restoration-successor-2026-12-12.md) | original | `496f6fae3727dd0d73e9ca1b2918900d3b5783d7443ef05cf0259693d23b7902` |
| 12-12 | E20 | [tower-and-grounds-2026-12-12.md](notes/tower-and-grounds-2026-12-12.md) | original | `97c01ea4c201015e4f7929587cb74a6cce10971ca6aedc3d683374080e3686cb` |

### Source digests of edited copies

The table above identifies the distributed bytes. The following values refer to the sources before editorial changes. Each remaining copy has identical source and download digests.

| Document | Original SHA-256 |
|---|---|
| kl-square-antichain-and-invariant-ground-root.md | `b14af22ccb1a94c050b02a31eb158fc0d2ab5babe4f2f60e98afbaf7a3919599` |
| negative-diagonal-stress-2026-12-12.md | `a05d1d844f5ba2dca83e9d377765c66f381d1918f55c5b5049797c4655fd8d9b` |
| negative-fixed-top-2026-12-12.md | `4baa55ef09a74adc7e4a906ba2cb4b2626ba692e32135e16a205fcafc5ac5082` |
| negative-journal-audit-2026-12-12.md | `75c38de589cc1e8d1f247ad224430ce6972d9826c7050b038ad173f054bb53aa` |
| negative-referee-2026-12-12.md | `7029948326db73820fa359527bc7f0b51bbc05c3d0da7198ceba151d4b230d2f` |
| positive-end-2026-12-12.md | `1125379f17fa0eddeb9f3a42ad08cc340cff1c1453dbbfa2659c4445c730d5e9` |
| positive-exact-iteration-2026-12-12.md | `b95bbf7aea208327e724df43c93536fbfffd05bf3d77d30eb35f38a4573dc013` |
| positive-factors-2026-12-12.md | `642fba3b820fd49354fa86284cadf2fa4545b38762d23d492810f25eaed6f852` |
| positive-reflection-2026-12-12.md | `fbdb72f60feda4eb1de41a2e8723f7f1db0fb86e0876f9df6c192760ef8200bf` |
| strategy1-coherent-family-and-quotient-powers-2026-11-27.md | `cf2d6ded8dd0483eb82f7daeee8c55bea1664bd02630d9ca3db9a8a20b0b4790` |
| strategy1-countably-distributive-decreasing-intersections-2026-11-27.md | `c7f228298867bc2c3aefe85f3f76e49a21699db5452703e59c68172a1d20f835` |
| strategy1-fixed-algebra-unique-generic-self-hod-ground-2026-11-27.md | `688ac02a7ede98a425eab0a2b49411c644130ed809e24fa4ecbc38e4dc567b51` |
| strategy1-fixed-cc-rigid-quotient-cofinality-2026-11-27.md | `c17234ecb893692dc1c8c3bdf74a2bd83c8746a4cc6b94a19691e49d38b890d9` |
| strategy1-fixed-rank-parameters-and-vopenka-size-2026-11-27.md | `c42b634eec049d85d5aa4a465855d26e1cdd12a455a7f6cdd6f8c05def2c46fb` |
| strategy1-high-protection-and-selfification-cost-2026-11-27.md | `903b21f3eaff2ca7a12d02b6b1c039b1321c650ace94b86a30db0d36407bfe1d` |
| strategy1-indiscernibility-amplifies-self-hod-grounds-2026-11-28.md | `97ff3c7c60c35aae486a3c697ca8c9f43a66be2af22c0da143ebf88e6267cf6f` |
| strategy1-indiscernible-hull-for-set-constructible-models-2026-11-28.md | `72237b343bf6d28c102d88088c32d8bfab3fac35e3b358b267c312ae03b3f46a` |
| strategy1-kl-square-bounding-and-quotient-boundary-2026-11-27.md | `f256a72a9b77c37ad4fc36e8f078d22485fbbc32fe4a049a4ca1836b88aad4ab` |
| strategy1-omega-diagonal-hod-column-audit-2026-11-27.md | `cf0a0ea06cbd5f1c7c7bf58ceeb08afc1ad687b204660aea96324911b89bf969` |
| strategy1-omega-limit-strategic-closure-boundary-2026-11-27.md | `fe67dc5d557c8b14e70607ed0c3730ff8f7428a9092e41b95ffaaea5c4fdaecc` |
| strategy1-parameter-size-bound-for-hod-of-a-ground-2026-11-27.md | `f8388f81c6c02911833eda211a7de8f50e0e7ef458ac30e752e51640efc2b88c` |
| strategy1-progressive-factor-complete-generation-2026-11-27.md | `89a6d6570bb6ae2b2f80b2b125d44a3f1b1e9205cb18c857531d8f9dabaf4274` |
| strategy1-rank-cutoffs-and-fixed-cc-cofinality-2026-11-27.md | `93ebdd00c05ed93722bbe70c1f2455889cbbe7a5923a96debc866bf5db7861f6` |
| strategy1-reflected-bounding-and-minimal-self-hod-ground-addendum-2026-11-27.md | `93425cbdd6069f73cb75fb47631a17af8d23b1a138fceb70c3d21f2842d41c15` |
| strategy1-removing-low-code-by-ambient-generic-2026-11-28.md | `c1844a743bfecf680d854aeffe685800f103166576af598bcf09545076ef8266` |
| strategy1-single-iterate-ground-and-short-branch-interface-2026-11-28.md | `2e34edd02947ee524629f26e37e09d0d04dada879691783e783161440f64f1d2` |
| strategy1-successor-strategic-closure-countertest-2026-11-27.md | `33d8232f0a364c8fd9d737a80d8c27e27d1ad1e18587c6bcfade8559033130d7` |
| strategy1-three-grounds-and-bounded-density-realization-2026-11-27.md | `82267d1b50fccb4e7c887325d49f55c9e2009c4d8b201d6014c1593528a361a4` |
| strategy1-unique-invariant-generic-in-retained-model-2026-11-27.md | `5348f5f7eb91ae5e459a0f1fdb90d0b3438bac0d0c2d7281ee5202994af35407` |
| strategy5-bounded-exposure-in-mixed-class-columns-2026-11-27.md | `4d329a21bb1ddc04a7afa3c01b2a86d58f8032596b6aa9dd98bf3e04990235e7` |
| strategy5-bounded-history-grafting-limit-obstruction-2026-11-27.md | `aca2a9041f16303373dc40f104c62932032bd75953a19093b25dd547ba78dc74` |
| strategy5-common-reset-repair-of-countable-graft-2026-11-27.md | `93a0a3aad7013f9ddc891b46a1afb156e8ddb93cc249fc34ecee5653d3cf0733` |
| strategy5-current-product-row-array-captures-key-2026-11-28.md | `b9573cac3ce78a181b6baaf943c4118ba8dd8bf2eb95c92f2d5ee2e6b9741440` |
| strategy5-diagonal-finite-columns-and-increasing-hod-defect-2026-11-27.md | `26d5d876b95bf56dc0b55c0c19c1abf4847d9aef4ad618ab3bee1378b6b1b935` |
| strategy5-family-prefix-capture-and-diagonal-obstruction-2026-11-27.md | `d4d82b6922d10f9d3dd862d2d5a42f8e5df2923f432de74deff0c7d0f2375f91` |
| strategy5-finite-fresh-witness-condensation-obstruction-2026-11-27.md | `a5039995b4c080c41dbe0d314fbc613ccf34f614d5cf85446ccb3fc560025706` |
| strategy5-finite-reset-choices-without-countable-reset-2026-11-27.md | `84dde5c469c0351d0572019315114ca8a8682a1ff35a3d8f9e75ea3f3c3f55f7` |
| strategy5-first-non-od-cardinal-and-small-forcing-2026-11-27.md | `be250d2c9eea6cc7ee59d012e04107b8bc279912675ca5be0e6211e2740c8aa2` |
| strategy5-fresh-row-height-window-2026-11-27.md | `d7b3306f79cdc80983a45af1e0ddc10917e3401fb870035d681d1440ad229997` |
| strategy5-fresh-witness-capture-and-variable-core-boundary-2026-11-27.md | `c07130e16f5ae00c25b756202be980caaf8e9d84bc73e704f0e4ee377340a081` |
| strategy5-growing-rank-enumerations-and-global-parameters-2026-11-28.md | `002a1b489a612ce3e4d4ac541dced854b8c52f8856ba8b33e10b9f6b4fa985af` |
| strategy5-hidden-permutation-and-lost-row-decoder-2026-11-28.md | `cbe199727fa9d80e4c2d948f6063107293ec43233ae06b03fcb96f3465998525` |
| strategy5-high-cohen-protection-with-diagonal-hod-descent-2026-11-27.md | `83beb74b209cbbcf9736d920e1a4bb401c087e2562f83c48baab8763ec12c237` |
| strategy5-homogeneous-interval-and-incomparable-ground-test-2026-11-27.md | `ebf1c321180e870741ca122156e04f393b9f008cc500d724a7bb76fd491953be` |
| strategy5-index-thinning-and-cofinal-homogeneity-test-2026-11-27.md | `e129f0a9b57929c632110c1756acf4dd446655f19605a5804819ac337b1c5245` |
| strategy5-limit-diagonal-complete-generation-2026-11-27.md | `d1f097c17aa37f8ae788b3c2a2fd0b52623647dbb718d9bdf8be1a9269b3176f` |
| strategy5-limit-projection-and-diagonal-nondensity-2026-11-27.md | `585450f2b85131b85d2e762dca5374801b52c20c55ce6a2bdd368b89078a99b3` |
| strategy5-nowhere-rigid-index-witness-criterion-2026-11-27.md | `d224a7d1ea88e1fc9b1b74401b7fea9506d8b44d06449834700f63b2bb749044` |
| strategy5-od-high-cohen-row-captures-global-key-2026-11-27.md | `32ccae98b85164192be5cbe07127d3f50bdeec7df56779acbe44cedfa48731f5` |
| strategy5-permutation-invariant-block-capture-2026-11-28.md | `1f85289c9e997374f2de7b2fa6683e43a861cd14da0ff6329c9e19de5bfcb92d` |
| strategy5-small-ground-parameter-localization-2026-11-27.md | `466af33e4b2d04de605bb327d6c2e2e4fee578cc901ff132f8447ea350322262` |
| strategy5-symmetric-suslin-row-with-an-od-code-2026-11-28.md | `816abf173936df407a0ebfd20f6bce6240727eddf194707159c40b3d387efbc0` |
| strategy5-tail-intersection-no-global-index-2026-11-28.md | `8fb0a579c5e6aa57df5b32f7b44a28943086f1610e4dcb2aa5be2f69e24d7a2b` |
| strategy5-unique-generics-and-selector-self-copies-2026-11-27.md | `43b7187dd329887c39c453746ac34d93321bbed2916c245ea9ae0ec243308596` |
