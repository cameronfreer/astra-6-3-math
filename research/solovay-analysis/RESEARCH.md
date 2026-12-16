# Solovay analysis and the projective consequences of ZF

Research history through 16 December 2026 · [Paper, 39 pages](../../solovay-analysis/manuscript/solovay-analysis.pdf) · [TeX](../../solovay-analysis/manuscript/solovay-analysis.tex) · [Version 1.0.0](https://github.com/elliotglazer/astra-6-3-math/tree/bfc119c70e98f34e8d1516f3a7aa468820943fe2/solovay-analysis)

## The question and the result claimed in the paper

For a sentence $\varphi$ of two-sorted second-order arithmetic, $\varphi^*$ interprets the sorts by $\omega$ and the full $\mathcal P(\omega)$ of the set universe. Does $\mathrm{ZF}\vdash\varphi^*$ imply $\mathrm{SA}\vdash\varphi$? Here SA adds to $Z_2$ the schemes of projective dependent choice, Lebesgue measurability, the Baire property and the perfect set property, with real parameters.

The [main theorem and §1](https://github.com/elliotglazer/astra-6-3-math/blob/bfc119c70e98f34e8d1516f3a7aa468820943fe2/solovay-analysis/manuscript/solovay-analysis.tex#L95-L187) give a negative answer assuming the consistency of ZF. For a particular lightface $\Sigma^1_4$ sentence $\Phi$ the claims are

$$
\mathrm{ZF}\vdash\Phi^*,\qquad
\operatorname{Con}(\mathrm{ZFC})\Longrightarrow
\operatorname{Con}(\mathrm{SA}+\neg\Phi).
$$

The first claim is unconditional. Passage to $L$ gives the stated consistency qualification for the separation. The countermodel is a two-sorted first-order structure. Its integers can be nonstandard, and its second sort consists of the reals available in the construction. All schemes, including the codes for dependent sequences, are interpreted there. See the [precise targets](../../solovay-analysis/PROJECT.md).

### A convention that matters

The first guard of the sentence is exactly

$$
I\quad\equiv\quad\forall x\in 2^\omega\quad \omega_1^{L[x]}<\omega_1.
$$

Lemma 1.2 specifies the formula on real codes. The expression “inaccessible to the reals” also occurs in discussions of stronger hypotheses under which $L_{\omega_1}[x]\models\mathrm{ZF}$ for every real $x$. The proof uses the displayed formula. A proposed shortcut via a countable elementary substructure must specify which structure satisfies which theory, how the substructure is obtained, and why the resulting existence statement separates the same two theories. Terminology and a choice convention for $Z_2$ do not establish these steps.

## Why the order of the quantifiers matters

For a countable ordinal $a$, call $\lambda$ bad for $a$ if $\operatorname{cf}^{L}(\lambda)\le a$ and $L_\lambda$ sees a largest infinite cardinal. The first test uses the full constructible universe. The second uses the particular level. Write $\operatorname{Fit}(\lambda,y)$ for the hereditary test of §1. The real $y$ must belong to $L_\lambda[y]$, which satisfies ZFC without Power Set, with Collection and well-orderability. The same theory must hold in $L_\lambda[v]$ for each set of ordinals $v$ in $L_\lambda[y]$.

Let $C_L$ mean that a countable $L_\xi$ satisfies ZFC. With real codes for countable ordinals, the sentence is

$$
\begin{aligned}
(I\land\neg C_L)\ \Longrightarrow\
&\exists a<\omega_1\ \forall y\in 2^\omega\ \forall t<\omega_1\\
&\exists\lambda<\omega_1\
  [t<\lambda\land\operatorname{Bad}_a(\lambda)
               \land\operatorname{Fit}(\lambda,y)].
\end{aligned}
$$

**One bound must work for every real.** In ZF the guards make $a=\omega_2^{\mathrm{HOD}}$ countable. Each $y$ lies in a set-generic extension of HOD inside the universe. Above the size of that forcing the proof finds a club of suitable heights and takes a ground subclub. Covering in HOD bounds the constructible cofinality of a suitable point. A countable hull in a constructible universe over real parameters converts the data into one coded certificate. A separate constructible level can certify the cofinal map. No countable family of choices in ambient ZF is needed. See [A01–A05](../../solovay-analysis/verification/CLAIMS.md), [F01–F04](../../solovay-analysis/verification/FOUNDATIONS.md) and [S01](../../solovay-analysis/verification/SOURCES.md).

## Early attempts at projective transfer

The first version of this guide covered the nine notes cited in the release. The [earlier transfer investigation](notes/transfer/README.md) adds 74 working notes dated 10–11 December 2026. The [inventory](notes/transfer/ORIGINALS.md) distinguishes 67 unaltered originals from seven copies with background references edited and records the changes and file digests.

[T19](notes/transfer/solovay-finite-fragment-reflection.md) asks whether SA proves $\theta\to\operatorname{Con}(\Delta+\theta^*)$ for each closed $\Pi^1_4$ sentence $\theta$ and each fixed finite $\Delta\subseteq\mathrm{ZF}$. [T67](notes/transfer/solovay-countable-witness-sections.md) develops a positive argument assuming projectively specified nonempty countable sets of witnesses. [T32](notes/transfer/solovay-bounded-elementary-limits.md) explains why certain directed limits cannot repair failed totality, and [T52](notes/transfer/solovay-conull-section-missed-by-collapse.md) shows how omitting a parameter can leave a conull section entirely out of reach.

The open questions in these notes reflect that stage of the investigation. The paper's counterexample defeats the unrestricted scheme under the stated consistency assumption. Take $\theta=\neg\Phi$ in prenex form and let $\Delta$ support the ZF proof of $\Phi^*$. The conditional arguments retain their individual hypotheses. The release review does not verify this earlier material.

## Nine preparatory notes cited in the release

The nine notes below are unedited copies of the preparatory texts identified as N1–N9 in the [version and findings record](https://github.com/elliotglazer/astra-6-3-math/blob/bfc119c70e98f34e8d1516f3a7aa468820943fe2/solovay-analysis/verification/FINDINGS.md). Their SHA-256 digests were matched against that record. The sequence here follows dependencies among the notes. The identifiers do not establish exact dates of discovery. Remarks about open steps describe the state of work **in that note**.

| Original | What it addressed | Where the argument went next |
| --- | --- | --- |
| [N6 · Sampled strategies](notes/sampled-strategies.md) | A conditional route to conservation using projective samplers at existential moves in finite strings of real quantifiers. | The sampler must work uniformly in the earlier tuple with one fixed notion of largeness. A nonempty witness section can be both null and meager. No general sampler theorem followed. |
| [N1 · Club forcing](notes/club-forcing.md) | Force clubs with a restriction on constructible cofinalities for one fixed bound. | A real had to transmit the club information to individual countable levels. |
| [N2 · Diagonal clubs](notes/diagonal-clubs.md) | Read many names simultaneously while keeping a fixed prefix. | The proof needed a schedule at singular endpoints. The release changes the source of the indices. |
| [N3 · Localization](notes/localization.md) | Introduce the largest-cardinal test at the level itself. | Access to the code in the full $L[y]$ would leave the assertion about $L_\lambda[y]$ unanswered. |
| [N8 · Singular rows](notes/singular-rows.md) | Record long jumps between rows under an additional reshaping hypothesis. | N7 removes the proposed preliminary predicates. |
| [N7 · Simultaneous coding](notes/simultaneous-coding.md) | Combine the club and row methods to produce one defeating real. | A model containing all the required reals and satisfying regularity still had to be built. |
| [N5 · Parallel products](notes/products.md) | Put systems of columns over a common ground. | Homogeneity alone does not identify an arbitrary generic real found later with a designated coordinate. |
| [N9 · Presentations](notes/window-framework.md) | Allow changes of the lower set order, compare at two cutoffs and formulate projective truth before taking the union. | The lifting requirement for isolated lower changes was too strong. |
| [N4 · Refinement of lifting](notes/presentation-refinements.md) | Lift extensions of the projection of an actual full condition, preserving terms off the surviving changed events. | This is the form used in the amalgamation and comparison arguments. |

## How the parts fit in the release

Proposition 2.1 explains the obstacle to ordinary collapse stages. Even if every old ordinal eventually becomes countable, a union whose reals all arise in set-generic extensions of the original ground inside its stages still has a uniform ground bound. The paper therefore builds class-forcing extensions of a countable ground with common ordinals. The union taken for the final structure is the union of the real sorts.

For a ground regular $b>a$, §§3–6 aim to produce a real $y_b$ forcing every relevant height above $b$ to have constructible cofinality at least $b$. Sections 7–10 supply the generic strings and verify their limit conditions. Sections 11–12 define a projective forcing relation using enlargements of presentations. Theorem 13.4 compares a set generic found inside a larger extension with its canonical presentation. Proposition 14.1 uses two cutoffs to reduce the perfect set argument for a new real to a set extension.

Section 15 constructs one code covering all internal integer indices for dependent choice. The external countable schedule in §16 realizes requests and proves the truth lemma for the union. Section 17 uses the comparison to obtain a common Boolean value for random or Cohen inputs and a splitting argument for the perfect set property. Finally every coded $a$ is surpassed by a ground regular $b$. The schedule includes its column and the final coding forcing, and makes $b$ countable. Taking $t=b$, a purported witness would have constructible cofinality both at most $a$ and at least $b$. The same chain satisfies both guards.

## What changed in the audit

| Point at risk | Resolution in the released argument |
| --- | --- |
| Covering in a universe without choice | Proposition 1.3 works in HOD and pads the cofinal sequence to meet the covering hypothesis. The source check also covers the later application. See R01 and S01. |
| Global coherence versus decoding at the exact height | Lemma 4.2 replaces the draft appeal to global square by a construction from failure of Collection, retaining the actual restricted witness domain. At collapse, §9 uses the decoding rule on prefixes of earlier conditions. See R02, R06–R07 and A09–A17. |
| An unintended transitive-model hypothesis | Section 2.1 proves the witnessed atomic recursion in the ground and uses a quotient of names. Pretameness and the small-set reading argument have separate jobs, including verification of Power Set. See R03, A05 and A18. |
| Incompatible extensions and spurious requests | Sections 11–15 compare full projected conditions, handle unused labels explicitly and discard entries incompatible with the initial condition before assigning witnesses. See R08–R11 and A19–A26. |
| Regularity only for specially placed generics | Lemma 17.1 uses Theorem 13.4. Proposition 17.4 handles both possibilities in the two-cut comparison. All later branches must still work. See R12 and A28–A29. |

The [findings](../../solovay-analysis/verification/FINDINGS.md) give the author’s dispositions. The [proof inventory](../../solovay-analysis/verification/CLAIMS.md) distinguishes conditional arguments from their eventual discharge. The [source register](../../solovay-analysis/verification/SOURCES.md) separates the published covering and sharp facts from arguments supplied in the manuscript.

## Status and next checks

The 12 December 2026 [release record](../../solovay-analysis/verification/RELEASE.md) reports tracked author verification of the assembled AI-generated paper under Protocol A. The [two complete earlier drafts](precursors/README.md) preserve the TeX of D1 and D2 with the exact historical digests. The release revises the forcing recursion, singular indices, labels and requests. The archive also preserves 83 working notes across the two collections described above. The draft PDFs and build artifacts are omitted. These historical documents are outside the original release manifest. The record establishes neither independent peer review nor proof-assistant certification. This retrospective adds no new verification verdict.

* **For a fresh audit**, start with Lemma 9.1 at a singular endpoint and reproduce the dependency on Lemma 6.2. Then trace a set generic through (13.1), Theorem 13.4 and Lemma 17.1.
* **For further research**, the paper leaves minimal projective complexity undecided. A lower-bound project should fix the same translation and parameter conventions, then isolate the fragment below $\Sigma^1_4$ for which realization can be proved. A separate question asks whether the separation persists when attention is restricted to structures with standard integers. The countable-ground argument alone does not settle that restriction.
* **For reproduction**, use a clean checkout of [the tagged version](https://github.com/elliotglazer/astra-6-3-math/tree/solovay-analysis-v1.0.0/solovay-analysis) and follow [V02–V03](../../solovay-analysis/verification/RELEASE.md). File checks and typesetting do not verify mathematical inferences.
