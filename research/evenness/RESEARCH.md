# Pairing, halving and doubling infinite sets in ZF

Research history through 16 December 2026 · Version 1.0.0 · 44 pages

[Paper](../../evenness/manuscript/evenness.pdf) · [TeX](../../evenness/manuscript/evenness.tex) · [Sixteen original working texts](notes/README.md) · [Targets T1–T4](../../evenness/PROJECT.md) · [Claim inventory](../../evenness/verification/CLAIMS.md) · [Revision ledger](../../evenness/verification/FINDINGS.md) · [Sources](../../evenness/verification/SOURCES.md)

## The two questions

What does it mean for **every** infinite set to be even when no choice principle is assumed? The three assertions quantify over all pure sets. Infinite means that no finite ordinal is in bijection with the set.

| Assertion | Data provided for an infinite $X$ | Consequence |
| --- | --- | --- |
| Weak evenness, WE | A partition of $X$ into pairs | Each point has a partner. |
| Moderate evenness, ME | $X\cong 2\times Y$ for some $Y$ | A pairing with a designated first point in each pair. |
| Strong evenness, SE | $X\cong 2\times X$ | Two disjoint copies of $X$ fit together exactly into $X$. |

Taking $Y=X$ and forgetting orientations proves $\mathrm{SE}\Rightarrow\mathrm{ME}\Rightarrow\mathrm{WE}$ in ZF. The [first question](https://mathoverflow.net/questions/69461/) asks for a model separating pairing from halving. The [second](https://mathoverflow.net/questions/516973/) asks whether halving implies doubling. [Theorem 1.1](../../evenness/manuscript/evenness.tex#L96-L109) gives two different relative consistency results from consistency of ZF.

- Theorem 6.1 gives $\mathrm{ZF}+\mathrm{DC}+\mathrm{WE}+\neg\mathrm{ME}$.
- Theorem 19.2 gives $\mathrm{ZF}+\mathrm{ME}+\neg\mathrm{SE}$. Here the reals are well-orderable and countable choice fails (Corollary 19.3).

A counterexample set alone settles only the negative half of a separation. The central issue in both proofs was how to supply a suitable matching for **every** other infinite set in a symmetric model without losing the counterexample.

## Evidence and chronology

The [standalone collection](notes/README.md) preserves sixteen original mathematical TeX files from 6–12 December 2026, byte for byte. [ORIGINS.tsv](notes/ORIGINS.tsv) identifies their names, sizes and SHA-256 digests. The guide assigns W01–W03 to three pairing experiments and R01–R08 to eight halving experiments. The other five sources match W0, B0, B1, B2 and Z0 in the [release ledger](../../evenness/verification/FINDINGS.md#evidence-versions). A digest identifies the version of an argument, without certifying its reasoning.

This history connects those working texts to the [12 December release](https://github.com/elliotglazer/astra-6-3-math/tree/evenness-v1.0.0/evenness), [pinned at 075eb66](https://github.com/elliotglazer/astra-6-3-math/tree/075eb66bdb0f932b821f0baa50a992fe226395c0/evenness). It draws the account of the later pure-set construction and its revisions from the tagged paper and verification records. H0, the G proposals and the intermediate joint drafts Q0–Q4 and M1–M7 are represented by that record. The archive omits the original attachments, scratch files and third-party literature. The interim results on specialized classes of quotients use their own hypotheses. The verification status of the tagged paper applies only to the assembled result.

| Versions | What was learned | Where to compare |
| --- | --- | --- |
| H0, [W0](notes/standalone/zf-pairing-separation.tex) | The 6 December notes identified the parity witness. The standalone first separation changed the scope of the construction to arbitrary countable Boolean presentations. | [D1](../../evenness/verification/FINDINGS.md#d1), §§2–6 |
| [B0](notes/standalone/moderate-evenness-rotation-obstruction.tex), [B1](notes/standalone/moderate-evenness-wreath.tex), [B2](notes/standalone/moderate-evenness-unitriangular.tex), G0 | Rotation, finite wreath actions, triangular insertion and a path substitution proposal exposed problems with stabilizers across many factors and commutation with incident edges. | [D2](../../evenness/verification/FINDINGS.md#d2), §§8–10 |
| G0a, [Z0](notes/standalone/evenness-matrix-towers.tex) | Matrix and module constructions supplied the finite towers. The first model using them had atoms. | [D2–D4](../../evenness/verification/FINDINGS.md#d2), §§9–11 |
| Q0–Q2 | Regular and permuted shifts failed to control all earlier data. The affine proposal used polynomial evaluation and finite vanishing constraints. | [D3](../../evenness/verification/FINDINGS.md#d3), §§12–14 |
| Q3, Q4, M1 | The joint draft needed separate repairs to a high-entry comparison and to the production of a countable subset. | [D5](../../evenness/verification/FINDINGS.md#d5) and [D6](../../evenness/verification/FINDINGS.md#d6) |
| M2–M5 | Added the exact count and choice corollary, expanded the return arguments and specified the test for an action on classes at a single generic filter. | [D4](../../evenness/verification/FINDINGS.md#d4) and [D8](../../evenness/verification/FINDINGS.md#d8) |
| M6–M8 | Corrected antichain preservation, displayed the dual row calculation and counted the terminal switch representatives directly. | [D7–D9](../../evenness/verification/FINDINGS.md#d7), [M8](../../evenness/manuscript/evenness.tex) |

The release history records changes in the arguments. It does not give a continuous timeline of the intermediate experiments. The proof guide below follows the dependencies in the final version, with earlier claims qualified by the recorded corrections.

## First separation · keep the parity obstruction while adding pairings

**The negative witness.** Start with finite binary conditions on $\omega_1\times\omega$. The finite-change class of each row splits into two parity classes. A fresh odd change exchanges them. Requirement (R) ensures a compatible odd return at the tested row fixing the earlier rows, even after matchings have been added. A supported halving of the tagged union cannot separate the two points of a sufficiently high row. Matching across different rows fails too. Decide an image, invert the proposed correspondence if needed, and return at the higher row while leaving the lower row alone. This contradicts injectivity. See [Lemma 2.1](../../evenness/manuscript/evenness.tex#L182-L207) and W1.

**Why the original idea stopped.** A calculation about a finite odd-order action need not apply to a quotient of a countable list of names. [W01](notes/standalone/zf-pairing-odd-tower.tex) investigates a three-point obstruction. [W02](notes/standalone/zf-pairing-cyclic-reduction.tex) uses an infinite auxiliary fiber to treat specified quotients, then constructs a further test. [W03](notes/standalone/zf-pairing-one-row.tex) handles countable bundles computed from a single row. Arbitrary names can depend jointly on several rows. W0 retained the parity witness and replaced the proposed general reduction with an iteration on countable presentations. The positive construction is designed around preserving (R).

**The preservation step.** For a remaining part of a presentation choose the least bound $r$ giving the needed finite invariant pieces. Let $\gamma$ bound the numerical label action. Proposition 5.1 treats three ranges. At $j\ge\gamma$ the added numerical test is fixed. For $r\le j<\gamma$, a Sylow subgroup of the return group supplies the prescribed parity while preserving the matching data. At $j<r$, avoidance first separates two finite lists. A second return starting at level $r$ adjusts the common finite projection without altering the first parity. The decisions for all tested slots must hold on one refinement. No group element has to realize an entire infinite table. See W3–W6 and [§5](../../evenness/manuscript/evenness.tex#L480-L562).

**All ranks and DC.** The finite-support iteration schedules the countable presentations. Chain condition and support bounds put each final code at an earlier stage. For an arbitrary supported name, order its constituent orbits in the ground, assign a value to the first orbit representing it and decode the partial matchings with a common support. The unmatched points inject into an ordinal. A well-orderable infinite remainder pairs directly. For a finite odd remainder, DC supplies enough existing pairs to rearrange countably many points. W7–W9 separately justify DC by bounded supports for deciding antichains. This closes the universal assertion in [Theorem 6.1](../../evenness/manuscript/evenness.tex#L633-L687).

## Second separation · finite multiplicities and the passage to pure sets

**Which tests changed the problem?** In [R01](notes/standalone/moderate-evenness-random-quotients.tex) a measure-preserving repair within each row met an obstruction. [R02](notes/standalone/moderate-evenness-coupled-rows.tex) moved between rows and then varied the stabilizers to test that repair. A second line of experiments varied the size of the family to be halved. [R04](notes/standalone/moderate-evenness-countable-quotients.tex) contrasts countably many quotients per column with an uncountable test family. [R06](notes/standalone/moderate-evenness-finite-powers.tex) asks what happens when a bound on tuple length is removed. The [full index](notes/README.md#halving-without-doubling) also traces the finite-fiber, sequence-space, abelian and binary action tests. These examples explain why the final group theorem has to range over arbitrary actions.

**What a group action can distinguish.** Two isomorphic moving orbits admit an equivariant halving by pairing one orbit with the other. An equivariant doubling would double the multiplicity of each type. One positive finite multiplicity rules it out. The task was to get the even multiplicities needed for arbitrary actions while retaining one finite witness through every prescribed finite depth.

**Why finite checks were insufficient.** A commuting action on a transitive $K$-set with stabilizer $J$ can involve the quotient $N_K(J)/J$. A stabilizer can relate arbitrarily many factors of the full group. Tests of separate finite factors miss such relations. In Lemma 9.2 a lift of a single switch image has finite support. Fix that lift first. Then choose the paths that force the image of the corner $z$, or of the specified translation, to be trivial. The switch itself can have nontrivial image. The order matters when there is no uniform depth bound across the target factors. The parity arguments and successive expansions give [Theorem 7.1](../../evenness/manuscript/evenness.tex#L720-L750), including persistence for new actions in countably closed extensions. See G2–G10.

For each height $h$ there is a tower of locally finite $2$-groups $H^h_0\ge\cdots\ge H^h_h$. For direct sums of rows, passing down one level makes every finite multiplicity of a moving type even. The distinguished action has a moving terminal type with multiplicity exactly $2^h$ by §11.4. The upper bound alone in Theorem 7.1 would already defeat doubling. The direct count is used again in Corollary 19.3.

**Why the model with atoms was only an intermediate result.** The positive theorem must cover every infinite pure set. Transferring bounded information about a witness leaves that quantifier open. Moreover, transporting a forcing name generally changes the generic filter. The first shift constructions either risked discarding all earlier shifts or moved data on rows meant to be fixed. The affine construction introduced a separate coefficient field of size $\aleph_1$ and polynomial evaluations to impose finitely many zeros. The key calculations in §§12–14 control where Boolean entries remain invariant.

[Proposition 14.5](../../evenness/manuscript/evenness.tex#L1964-L1988) replaces each coset by a set of pure labels and takes the tagged union. A proposed bijection between this set and its double has a support. On a fresh row the Boolean value of each graph entry is fixed, while the row action carries its indices to the transformed indices. This makes the interpreted bijection equivariant on that row at a single filter. The terminal subgroup fixes all other rows. The moving type in question would therefore occur both $2^h$ and $2^{h+1}$ times.

**From local agreements to internal halvings.** Sections 15–18 record the transformations under which a local name returns to the same class on overlaps. Uniform witnesses and gluing provide sections fixed by the required subgroup. Nonfull profiles supply many distinct copies. Where a row action is defined on classes at one filter, the tower theorem supplies parity information. Proposition 18.3 adds oriented matchings leaving at most one point. Section 19 schedules the diagrams, decodes them at all ranks with one support and uses Lemma 19.1 to obtain a countably infinite subset. Closing this subset under partners and adding the possible exception lets one re-pair it in order. See P7–P19.

## Four corrections worth checking in the proof

1. **High entries, Q3 to Q4.** The four translates in the earlier comparison would require translating an arbitrary refinement. [Lemma 15.4](../../evenness/manuscript/evenness.tex#L2173-L2236) proves only what is needed on the overlap of the projected plan with its translate. It uses all eight $Z_*^w g^u T^v q$ on a common refinement. M7 writes the dual row calculation explicitly.
2. **Countable subsets, Q4 to M1.** One constituent may agree with a section only on a local event. Translating that constituent can lose the event. [Lemma 19.1](../../evenness/manuscript/evenness.tex#L2873-L2958) instead decodes sections using all agreeing candidates on invariant events. The support argument for infinite full families differs from the nonfull copying argument.
3. **Prefix forcing, M5 to M6.** Conditions incompatible at a later key may have identical prefixes. The inclusion of the earlier forcing preserves incompatibility. Project a hypothetical common extension to see this. Lifting a strengthening of a prefix proves preservation of maximal antichains. See Appendix A.2 and [D7](../../evenness/verification/FINDINGS.md#d7).
4. **Products of returns.** An overlap of the two ends need not extend an intermediate plan. Lemma 16.2 uses separate auxiliary slots and the cross term $-B_{\rm shared}A_{\rm private}$ when removing unshared terms. The [algebra check](../../evenness/scripts/identities.py) deliberately omits it once to expose the error. See [D9](../../evenness/verification/FINDINGS.md#d9).

## The choice distinction and the scope of verification

In the second model the reals admit a well-order. Each fixed finite iteration of halving yields a partition of the witness into $2^n$ indexed equipotent parts with specified bijections. A simultaneous sequence would have one support. Choose a fresh row of height $h$ above that support level and take $n=h+1$. The bijections would make $2^{h+1}$ divide the terminal multiplicity $2^h$. Thus countable choice fails. The distinction between each finite iteration and a single sequence is essential to [Corollary 19.3](../../evenness/manuscript/evenness.tex#L2975-L2999).

[Release L1](../../evenness/verification/RELEASE.md) records author verification of M8, TeX SHA-256 `a323a877061442a4ee47bd053416ad93017ac472f3d7bc19841b54337ee4588a`. The appendix handles the preparation of the choice ground and the consistency implications. No transitive set model is assumed. The record leaves no required proof check open at T1–T4. Independent verification of the forcing and group arguments remains valuable. The result supplies no model of the second separation with DC, and [D1](../../evenness/verification/FINDINGS.md#d1) leaves the unrestricted behavior of the earlier odd-order construction undecided.

From the repository root, with Python 3.10 or later, run

```sh
python evenness/scripts/verify.py
python evenness/scripts/verify.py --require-same-pdf
```

The earlier 64-case algebra checker was not recovered. The release supplies the 128-case successor.

The first command checks the twelve manifest entries and runs the exact algebra tests, including 128 relative transformations and pullbacks and the missing-term negative control. The second command also performs three pdfLaTeX passes and compares PDF bytes using the [documented environment](../../evenness/verification/RELEASE.md#c2-integrity-and-typesetting).

The working texts have their own [manifest](notes/SHA256SUMS). Run `sha256sum -c SHA256SUMS` inside `research/evenness/notes/` with GNU coreutils, or compare the individual SHA-256 digests using the tool of your choice. The [collection guide](notes/README.md#how-to-use-these-sources) explains how to typeset a standalone text.

To examine the mathematics independently, follow W1 through W6 and W9 for the first model. For the second, verify the full section argument G5, the single-filter use of G9 in P16, then the transfer of the solution and its support through P18–P20. The finite algebra tests do not check these implications.
