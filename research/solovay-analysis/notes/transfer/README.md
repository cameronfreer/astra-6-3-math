# Could a finite fragment of ZF realize every true witness problem?

[Inventory of all 74 notes](ORIGINALS.md) · [Editorial changes](ORIGINALS.md#edited-copies) · [Later manuscript, version 1.0.0](https://github.com/elliotglazer/astra-6-3-math/tree/bfc119c70e98f34e8d1516f3a7aa468820943fe2/solovay-analysis)

The first approach to Solovay analysis tried to establish transfer at the fourth projective level. Its most permissive form allowed a new model of set theory with different reals and even different integers. The central difficulty was to supply witnesses for **every real in the model eventually constructed**, including reals introduced while solving earlier instances.

These files record that investigation on 10–11 December 2026. The [subsequent paper](https://github.com/elliotglazer/astra-6-3-math/blob/bfc119c70e98f34e8d1516f3a7aa468820943fe2/solovay-analysis/manuscript/solovay-analysis.tex#L95-L187) gives a lightface $\Sigma^1_4$ sentence $\Phi$ with

$$
\mathrm{ZF}\vdash\Phi^*,\qquad
\operatorname{Con}(\mathrm{ZFC})\Longrightarrow
\operatorname{Con}(\mathrm{SA}+\neg\Phi).
$$

Thus, under the stated consistency assumption, the proposed general transfer fails. The archived attempts at positive results are still of interest for determining which hypotheses on a witness relation allow transfer.

## The finite question

Here $\mathrm{SA}$ extends two-sorted $Z_2$ by projective dependent choice, Lebesgue measurability, the Baire property and the perfect set property, with real parameters. The translation $^*$ uses the set universe's $\omega$ and $\mathcal P(\omega)$. Write a closed $\Pi^1_4$ sentence as

$$
\theta\equiv \forall x\,\exists y\,Q(x,y),\qquad Q\in\Pi^1_2.
$$

[T19](solovay-finite-fragment-reflection.md) identifies an equivalent scheme for transfer of closed $\Sigma^1_4$ sentences. For each such $\theta$ and each externally fixed finite $\Delta\subseteq\mathrm{ZF}$ one would need

$$
\mathrm{SA}\vdash \theta\longrightarrow
\operatorname{Con}(\Delta+\theta^*).
$$

In one direction, ZF can reflect the fixed finite target into a rank. In the other, a proof of $\neg\theta^*$ uses only finitely many axioms. Its proof code refutes the corresponding consistency assertion already in arithmetic. The later counterexample makes this failure concrete. Take $\theta=\neg\Phi$ in prenex form and let $\Delta$ support the ZF proof of $\Phi^*$.

An effective Henkin construction can provide a model code *given* consistency. It cannot supply the missing consistency implication. [T27](solovay-bounded-output-transfer.md) approaches the proof itself by collecting counterexamples to all members of a countable candidate set. [T29](solovay-stable-pool-counterexamples.md) gives examples where superficially permanent candidates survive such challenges. [T30](solovay-proof-cuts.md) instead follows a branch of a restricted proof, adjoining certificates for positive queries. A general reduction of ZF proofs to this form would require an additional argument.

## What the witness constructions need

* **Countably many choices at each input.** [T67](solovay-countable-witness-sections.md) assumes a single projective subrelation whose sections are nonempty and countable. At each successor level the construction inserts those sections and their members without choosing an enumeration uniformly. For Power Set it orders traces of subsets by first appearance. An uncountable trace family would have a perfect copy on which the comparison and its reverse are both meager. This is the key use of regularity. [T66](solovay-all-sharps-scale-transfer.md) proposes to obtain a single-valued operation using an extra hypothesis that every real has a sharp.
* **Access to a witness.** [T09](solovay-bounded-witness.md), [T12](solovay-unordered-provenance.md) and [T13](solovay-one-collapse-test.md) track which parameters suffice to recover witnesses. One test requires a projectively specified countable list of candidates depending on an input and a sample, with success on a nonmeager set of samples of some collapse type. [T47](solovay-relative-section-category.md) illustrates the advantage of sampling in the closure of the section itself.
* **Presentation alone.** In [T11](solovay-perfect-witness-padding.md) a payload and a free track produce perfect subsets in every basic cylinder of each nonempty section. The new section remains null and meager, and a successful output still decodes an original witness. [T26](solovay-monotone-witness-normal-form.md) puts the search into a Turing-upward form. Its stronger simultaneous version uses countability of the reals constructible from a given input in SA. The reverse implication needed in ZF only takes the input itself.

## Where forcing can miss a section

[T38](solovay-single-cohen-test.md) asks for a match between an input read from one Cohen real and a witness in the same relative constructible extension. [T40](solovay-cohen-analysis-semantics.md) sets up the interpretation on the analysis side. In that setting [T42](solovay-cohen-factor-reflection.md) argues that a witness found after a further independent Cohen coordinate already existed at the first coordinate, by taking a good vertical section of a comeager set. [T43](solovay-cohen-absorption-obstruction.md) examines which extra forcings could be absorbed into this test.

[T52](solovay-conull-section-missed-by-collapse.md) gives a useful test for the parameters. Let $b$ be Cohen over $K$, and let $N_b$ consist of reals agreeing with $b$ on infinitely many disjoint prescribed blocks of lengths $n+1$. The agreement probabilities are summable. Yet for any ground poset and $g$ generic for it over $K[b]$, the real $b$ is Cohen over $K[g]$. Hence $N_b$ contains all reals of $K[g]$. A larger generic collapse still misses the conull complement if the search omits $b$. With $b$ available, its bitwise complement works immediately.

[T65](solovay-proper-witness-iteration.md) explains the stronger hypothesis under which iteration could succeed. In **each proper extension**, every real there must have a properly forceable witness. A round can then handle the current list of reals and another round can handle reals introduced in the meantime. Compare [T74](solovay-stabilization-of-collapse-witnesses.md), which explicitly limits its observation to old inputs, and [T25](solovay-admissibility-spectrum-test.md), which explores a possible obstruction to set forcing. The admissibility-spectrum formula is a separate candidate from the sentence used in the paper.

## What changes at the limit

[T18](solovay-transfer-diagram.md) is the longer working document on elementary extensions, compositional truth, Power Set and completion of a union of real sorts. Its finite mutual genericity argument corrects an unjustified enumeration of all ground dense sets by moving to a further collapse and descending the resulting inner model. Three shorter tests isolate different issues.

1. [T31](solovay-tower-omission.md) asks that every real belong to some named constructible stage. A consistent formula saying that an input has no successor already entails all the conditions describing an uncovered real. The usual nonprincipality hypothesis for omitting that type therefore fails for the bare tower theory.
2. [T32](solovay-bounded-elementary-limits.md) considers directed systems whose stages have their own power sets of the integers. Under bounded elementarity, if the limit has such a power set then some stage's power set is carried to the correct one at every later stage. With the arithmetic structure preserved, a projective totality first becoming true at the limit is impossible. [T17](solovay-first-uncountable-cut.md) gives a different obstruction to stopping a transitive construction too early.
3. [T57](solovay-unordered-limit-codes-a-real.md) shows how an unordered family can encode a prescribed real while every finite subfamily generates exactly its old extension. The construction used the prescribed real to coordinate the family. It supplies no general rule for witnessing new inputs.

## Scope of the evidence

The [inventory](ORIGINALS.md) identifies 67 unchanged originals and seven edited copies. The notes are exploratory, including conditional claims, incomplete arguments and historical statements of open questions. The dates are file dates. The guide orders the arguments by subject. Public citations are retained as given in the notes and have not all been rechecked. The [release findings](https://github.com/elliotglazer/astra-6-3-math/blob/bfc119c70e98f34e8d1516f3a7aa468820943fe2/solovay-analysis/verification/FINDINGS.md) concern the later manuscript and its own listed inputs. They do not certify this supplement.

Throughout these notes, read claims about the size of $L[x]\cap\mathbb R$ by their displayed formulas. The guard $I$ of the later paper is $\forall x\,(\omega_1^{L[x]}<\omega_1)$. Replacing that inequality by a statement that $L_{\omega_1}[x]$ satisfies a specified fragment of set theory would require justification. Likewise, an argument about a model with standard integers or about one fixed real sort should retain that restriction when compared with the unrestricted question.
