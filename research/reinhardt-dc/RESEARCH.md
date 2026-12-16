# Research history · Dependent choice and Reinhardt embeddings

[Paper](../../reinhardt-dc/manuscript/reinhardt-dc.pdf) · [Exact statements](../../reinhardt-dc/PROJECT.md) · [Proof inventory](../../reinhardt-dc/verification/CLAIMS.md) · [Version 1.0.0](https://github.com/elliotglazer/astra-6-3-math/tree/reinhardt-dc-v1.0.0/reinhardt-dc)

**Can one add dependent choice while retaining a Reinhardt embedding?** The paper gives a proof that adding ordinary dependent choice to $\mathsf{ZFR}$ preserves every first-order arithmetic consequence. A second argument in $\mathsf{ZFR}+\mathsf{DC}$ constructs a set model of $\mathsf{ZFC}+I_0$ in a set-forcing extension. Arithmetic absoluteness gives the consistency sentence in $\mathsf{ZFR}+\mathsf{DC}$, and the first result transfers it back to $\mathsf{ZFR}$.

$$
\begin{aligned}
\mathsf{ZFR}+\mathsf{DC}\vdash\varphi
  &\ \Longrightarrow\ \mathsf{ZFR}\vdash\varphi
       &&\text{for arithmetic }\varphi,\\
\mathsf{PA}&\vdash
  \operatorname{Con}(\mathsf{ZFR})\leftrightarrow
  \operatorname{Con}(\mathsf{ZFR}+\mathsf{DC}),\\
\mathsf{ZFR}&\vdash\operatorname{Con}(\mathsf{ZFC}+I_0).
\end{aligned}
$$

Here $j:V\to V$ is nontrivial and elementary for pure membership formulas. Separation and Replacement apply to formulas mentioning $j$. Dependent choice concerns set relations of length $\omega$. These conventions matter both for restricting $j$ to sets and for interpreting the axioms of the target theory. See [§7.1](https://github.com/elliotglazer/astra-6-3-math/blob/a8c91f857dd88825a7246ba9d93945b4c7927022/reinhardt-dc/manuscript/reinhardt-dc.tex#L1003-L1037) and [the formulation checks](../../reinhardt-dc/verification/SOURCES.md#s01--schlutzenbergs-conjecture-and-the-language).

## Original research materials

Each link below leads to the original mathematical text, unchanged. The first three notes document the development of the construction. Their digests identify the archived copies. The last three match W0–W2 in the [tagged snapshot ledger](https://github.com/elliotglazer/astra-6-3-math/blob/a8c91f857dd88825a7246ba9d93945b4c7927022/reinhardt-dc/verification/FINDINGS.md#evidence-and-scope). The historical working labels and section numbering are preserved. **The released paper supersedes the proposals and preliminary checks.**

| Source | Scope | SHA-256 |
|---|---|---|
| [Original problem and attempts](notes/berkeley-reinhardt-dc-dec16.md) | The local collapse, a limitation of small covers in iterates, and the move to coherent diagrams. The last section separates the diagram construction from the semantics still needed. | `93480bb37e22f7bc72bf60afb29409e0e954a5aa85f1b56a5123d980ffb17011` |
| [Adding branches](notes/berkeley-master-cones-dec16.md) | The direct-image cone idea and the obstruction for relations first appearing in an extension, especially §6. | `af8eb25a54c213bd933ac1d47c47b60d81af31659c14ee7d85caf29d75421b93` |
| [Boolean projections](notes/berkeley-projection-site-dec16.md) | Construction of the category. Section 8 supersedes the limitation stated at the end of §7 by using pure definability. Section 10 checks the first draft. | `d9fdf5ca3d587e5a848ff085b1c22bfdb0b7380dda9e8810474d1d298b39f3f1` |
| [W0 · Working TeX](notes/output/pdf/berkeley-dc/reinhardt-dependent-choice.tex) | First combined argument with additional applications. Its section numbers are used by the companion notes. | `e57d81039a3f224ab99686425ddd2b613154060fdd9205eaba4fba10c30c6722` |
| [W1 · The consistency consequence](notes/zfr-i0-dec16.md) | A short citation-based deduction, followed by a longer route through the smaller embedding and the iteration. | `ae33aea9206b1c4eca9a006dc52aa741e82e398ebf395cc9099c14e35a042109` |
| [W2 · Direct diagram and proof checks](notes/zfr-i0-independent-audit-dec16.md) | Replaces the sharp characterization, checks the long argument and gives the shorter proof of the power-set calculation in §6. This is a preliminary mathematical check within the project. | `b0fc4e0a786ad6c19f08711dc0b2824731cfbf07156c530c2c5c9da2bc163e1a` |

The directory structure preserves the relative links to W0. The redundant draft rendering, unrelated companion investigations, ongoing work on higher choice, correspondence and copies of third-party papers are omitted. The intermediate assembly drafts D1–D3 were not located as separate surviving files. Their digests and changes are in the ledger. The [release source and rendering](https://github.com/elliotglazer/astra-6-3-math/tree/reinhardt-dc-v1.0.0/reinhardt-dc/manuscript) are the T and P entries in that record.

## From a local problem to arithmetic conservation

The investigation began with a stronger hypothesis and a weaker target. Could a Berkeley cardinal give the consistency of a Reinhardt embedding together with DC? A natural plan was to find a rank carrying an elementary self-map and impose choice there by a collapse. For names bounded below the limit of the critical sequence one can move up finitely many critical points until a larger collapse wellorders the relevant names. The difficulty was obtaining a **single bound** for arbitrary serial relations. An argument for each low rank separately leaves open what happens to a relation using the entire forcing.

Two intermediate ideas explain the eventual construction.

1. **Add a branch directly.** For a pruned tree $T$ of finite sequences, order its nonempty pruned subtrees by inclusion. The pointwise image $e[T]$ under an elementary map is a condition for $e(T)$. The map $U\mapsto e[U]$ identifies the original forcing with the entire cone below $e[T]$. Since $e[U]\subseteq e(U)$, this provides a way to lift the embedding. It deals with a prescribed old tree. A new serial relation may need another forcing at each successive choice. See [§1.1](https://github.com/elliotglazer/astra-6-3-math/blob/a8c91f857dd88825a7246ba9d93945b4c7927022/reinhardt-dc/manuscript/reinhardt-dc.tex#L128-L162).
2. **Keep all possible finite histories.** A descending sequence deciding successively longer chains need not lie in a common generic filter. Instead, let the available forcing vary along the histories and record precisely how much of each history its successors cover. This turns the question of finding a branch into the question of presenting a single coherent forcing for all the histories.

The reversal in the large-cardinal hypothesis came from the size argument. Once the class of presentations was defined in the pure language, **one global embedding** bounded their minimum sizes. The proof could then start in $\mathsf{ZFR}$ itself, giving the stronger comparison asked for in [the conjecture and problem list, S01–S02](../../reinhardt-dc/verification/SOURCES.md).

## How the interpretation works

**The projections.** At history $h$ there is a complete Boolean algebra $B_h$. An arrow from a child $k$ to $h$ projects a Boolean value by $f_{kh}$. A condition is an array of values, with

$$
d_\varnothing>0,\qquad
d_h=\bigvee_{k\text{ immediately extending }h} f_{kh}(d_k).
$$

Cutting at a positive part of a row concentrates the possible histories through that row. At each finite level the cuts give a partition in the completion, and the projections agree along longer histories. Support points carry their history as a tag. This forces rows outside the direct image to vanish on the image cone, making the cone map onto. The proof uses neither a choice of one successor at every node nor a selected maximal antichain. See [Lemmas 3.2–3.3 and Proposition 3.4](https://github.com/elliotglazer/astra-6-3-math/blob/a8c91f857dd88825a7246ba9d93945b4c7927022/reinhardt-dc/manuscript/reinhardt-dc.tex#L355-L488).

**The bound.** For a diagram $D$, minimize the rank needed to label, *together*, all positive histories of one condition, their restricted Boolean algebras and their supports. Call this minimum $t(D)$. The cone maps give a bijection of these data with the corresponding data in the image diagram. Thus

$$
j(t(D))=t(j(D))\le t(D).
$$

The equality uses pure definability. The inequality uses a restriction of $j$ to a sufficiently high fixed rank. Hence every minimum is fixed. If the minima were unbounded, the increasing enumeration of this definable class would move at index $\operatorname{crit}(j)$, a contradiction. Bounding the algebras alone would have left the histories and carriers uncontrolled. [§4](https://github.com/elliotglazer/astra-6-3-math/blob/a8c91f857dd88825a7246ba9d93945b4c7927022/reinhardt-dc/manuscript/reinhardt-dc.tex#L489-L634) uses this calculation to obtain a small category.

**New relations and the embedding.** For an interpreted serial relation, form the diagram of all possible successor witnesses after restriction. Seriality ensures coverage below every positive part. The partitions assemble one function on $\omega$ whose adjacent values satisfy the relation. This argument is repeated below every extension. The lift on names is

$$
L_A(\sigma)=\pi_A^*j(\sigma),
$$

where $\pi_A$ identifies a stage with its image cone. Commutation with restriction and transfer for both a formula and its negation give internal elementarity. The expanded schemes follow by bounding the ranks of witnesses. Since natural numbers are locally represented by check names, the interpretation translates arithmetic proofs back to the original theory. See [§§5–7](https://github.com/elliotglazer/astra-6-3-math/blob/a8c91f857dd88825a7246ba9d93945b4c7927022/reinhardt-dc/manuscript/reinhardt-dc.tex#L635-L1002) and [findings F01–F07](../../reinhardt-dc/verification/FINDINGS.md#conservation).

## Why the second proof is separate

The early deduction of the $I_0$ consequence used a citation. The release proves the special case needed for a **global** embedding in Appendices A–G. The [source comparison S03–S07](../../reinhardt-dc/verification/SOURCES.md#s03--goldbergs-question-and-strategy) explains the debt to Goldberg's strategy, inverse limit reflection and the forcing construction. The proof does not assume the corresponding theorem from a self-map of a single rank.

| Step | Key change and reason |
|---|---|
| [Appendices A–B](https://github.com/elliotglazer/astra-6-3-math/blob/a8c91f857dd88825a7246ba9d93945b4c7927022/reinhardt-dc/manuscript/reinhardt-dc.tex#L1059-L1562) | With $\lambda$ the limit of the critical sequence and $A=V_{\lambda+1}$, use all ambient functions on $A$ for a countably closed hull. Collapse its intersection with $L(A)$. Every countable family of members of the induced ultrafilter in the ambient universe has nonempty intersection. The intersection itself need not belong to the inner power set. Finite products give a uniquely determined diagram of indiscernibles. |
| [Appendix C](https://github.com/elliotglazer/astra-6-3-math/blob/a8c91f857dd88825a7246ba9d93945b4c7927022/reinhardt-dc/manuscript/reinhardt-dc.tex#L1563-L1775) | Protect intermediate values of every committed fragment as domains shrink. Uniqueness in a product extension brings the lower diagram back to the ground, yielding an elementary self-map of $L_\delta(V_{\mu+1})$ for $\mu<\delta=\operatorname{crit}(J)$. |
| [Appendices D–E](https://github.com/elliotglazer/astra-6-3-math/blob/a8c91f857dd88825a7246ba9d93945b4c7927022/reinhardt-dc/manuscript/reinhardt-dc.tex#L1776-L2172) | Reflection supplies endpoints for the iteration giving choice below $\delta$. Quotient closure uses a prefix name for a whole descending list, since a new list of old conditions can have a new union. |
| [Appendices F–G](https://github.com/elliotglazer/astra-6-3-math/blob/a8c91f857dd88825a7246ba9d93945b4c7927022/reinhardt-dc/manuscript/reinhardt-dc.tex#L2173-L2435) | Factorization alone does not compute the new power set at $\mu$. Choose bounded names for the successive fragments by DC. Countable closure returns the list of names to the ground, so the smaller extension can evaluate it. The master condition then permits a lift on the correct base. |

The set model supplies the consistency sentence **with DC**. Only then does Theorem A remove DC. This order avoids circularity. The [correction record F08–F18](../../reinhardt-dc/verification/FINDINGS.md#the-consequence-with-choice) distinguishes discarded proof attempts from checks on the released proof.

## Status and next questions

[Version 1.0.0](../../reinhardt-dc/verification/RELEASE.md) records informal author verification of an AI-generated manuscript. There is no independent referee report or formal verification. [The findings ledger](../../reinhardt-dc/verification/FINDINGS.md#evidence-and-scope) distinguishes earlier snapshots from the released source. This history reconstructs the mathematical progression and does not purport to date every intermediate argument.

* **What changes at $\omega_1$?** For trees closed under countable increasing unions, a proposed construction must handle new countable histories. A useful test is a tree whose successor rule depends on coordinates unbounded in a tower of approximations. Giving branches to trees from every earlier stage still leaves such a tree untreated. The higher choice used locally in Appendix D gives no global conservation theorem at that length.
* **How local can the $I_0$ argument be made?** List the uses of the global map in the hull, the shortening of domains and the endpoint reflection. Check which can be replaced by maps of bounded ranks before weakening the input to Theorem A.1.
* **Independent verification.** The first places to recheck are the simultaneous rank bound in §4, the passage from the partitions to a function in §6, and the power-set equality in Lemma F.1. The [claim inventory](../../reinhardt-dc/verification/CLAIMS.md) records the dependencies as R09–R10, R13–R14 and R33.
