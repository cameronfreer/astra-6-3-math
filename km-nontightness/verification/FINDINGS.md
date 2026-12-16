# Findings and dispositions · version 1.0.0

[Inventory](CLAIMS.md) · [Background arguments](FOUNDATIONS.md) · [Sources](SOURCES.md) · [Release](RELEASE.md)

## Versions examined

All references to a draft below use the SHA-256 digests in this table. The working materials record when a suggestion or an objection first applied. The released [manuscript](../manuscript/km-nontightness.pdf) and [proof inventory](CLAIMS.md) contain the arguments needed to check the results independently of the working materials.

| ID | Snapshot | SHA-256 |
|---|---|---|
| W0 | Earlier proposal without Choice in the set universe, including variants with different consistency assumptions. | `36de62d0b30cbebb915cc408e5dbdeaa28c75ce4d81130cb5faf9b36173d4e43` |
| W1 | Global Choice working note, including five points for verification in §11, countable supports in §12, rank agreement and proposed sharpness in §13. | `91fdfa7bd9a90bab1f97f773b0badd360fa907c03b254706d66bdd5820160ee4` |
| W2 | Separate working TeX on higher class choice. | `aaaa94a63383e7150168415a741348e16da6cea277d8c4bd8435e326194a79d2` |
| D | Combined December 14 TeX with the first two theorems and higher choice. | `115912fb7f13b55061eaf713e2b7d6c2b50ea35cf21046903bc2b862780a68ef` |
| D-PDF | PDF of D. | `6223e7c44178c0f2b3d6cc47c6af70ccf284adbc6de3eba7512e5304457745b2` |
| R0 | 29-page revision with the direct proof of the ground. | `63cfe62970fba5eb0e114c6339e6b7bb0f9a2eec04b5f7d9ba9b0993298f285f` |
| R0-PDF | PDF of R0. | `1c8027c3d12acc4953d837fd0f2b5deab56ccc4b196024b86423b4af3f1a0166` |
| R1 | 33-page revision with Theorem C, the diagram test and an expanded forcing argument. | `107f9015cd398e663d570b6ef83c610eb46018ab9f50920fd7aa36448f0d1490` |
| R1-PDF | PDF of R1. | `3063c99b55a037b0d51db523addf0a214224cd6900e6b286787b0ccafd7cdafa` |
| R2 | 34-page revision before the final matrix and layout changes. | `f9ed779cbe745ff90c8fe234ca80d4d666948a8ad24fdd0c5a7b2be4cdc5da1d` |
| R2-PDF | PDF of R2. | `489c5fe75b9b7d8a03a6d7b2307fa15e44e9ef21c23e9c0281cb9c0811ed547d` |
| T | Release TeX. | `8b592c9a2e9dcebe682065800502377c2490796437e3ca66811f59abc7bbeafc` |
| P | Release PDF. | `a97c60989445fc1d93f74d0a9a4dccb92449f4fd0fbb64edaf24a2070e38f72c` |

W0 and W1 were proposed arguments for audit. W1 listed checks to perform and distinguished its several variants. D incorporated much of W1 and the higher-choice argument, but left out the rank example. The release incorporates the rank argument with new bounds. Earlier suggestions and preliminary checks are part of the same AI-assisted research history. The resolutions below are author checks of T. No independent referee report or formal verification of T is available. The checks requested in W1 §11 are covered by F07, F09–F13 and F16. No other substantive adverse review of this manuscript was located in the available project materials.

## Source and ground checks

### F01 · Which theory and which interpretation?

W0 considered failure of set choice. W1 §§1–11 used finite supports and failed countable class choice. Neither conclusion follows from the construction used in T. D and T use the countable system of W1 §12 and the common-set variant of §13. T §§1, 7–9 spell out the positive choice scheme, the nontrivial equivalences on both sorts and the saturated isomorphisms. K01, K33, K36–K41 check the two valid conclusions. There is no conflict with schemes for selecting representatives for every set-sized family. That extra choice is absent in these examples.

### F02 · A strict order-type bound in the square argument

A citation to the displayed coherence clauses of Jensen's original Theorem 5.1 alone would leave the regressive function in Lemma 3.1 insufficiently justified. S01 identifies the precise published form with the strict order-type bound and verifies its definability. T applies it in the set $L_\kappa^D$, above which only Collection and Separation are used to obtain the sequence. Rechecked pressing down and the use of a constant fiber in K16, as well as the avoidance clubs in K19 and K42.

### F03 · Access to the older ground theorem

D §10.1 applied an inner-model theorem followed by an unrolling theorem, through the formulation in Williams. The exact final 1975 text was not verified, including its treatment of the initial choice hypothesis. This is a remaining historical source limitation, with no verdict against the published argument. R0 replaced the dependence by Proposition A.1. T retains the historical attribution and proves everything needed in K02–K11. The theorem and its transitive variant consequently do not depend on resolving the bibliographic question. See S07–S09.

### F04 · Existence of tables before Collection

The proof introduced in R0 must avoid constructing a sequence of arbitrary class representatives or using a truth predicate for the entire interpreted universe. In T the ambient recursion takes unions of unique elementary histories. Each formula about the union translates separately. Lemma A.2 gives an explicit level bound for graphs, with correctness at shorter lengths tested over a fixed containing level. A block of rows suffices for each level and its truth table. K02–K05 check all uses, including the distinction between internal finite tuples and externally finite syntax.

### F05 · Condensation and the two possible heights

In R0–T the crucial issue raised by the unrolling problem in S08 is bounding a family of types. If a first uncovered type exists, K06 and K08 show that the collapsed height of a covered hull is smaller. This puts the actual surjections in the cut. A failure of Collection would cover the cut by $K^2$. In the other case K09 uses the invariant least covers to define unique relations on first representatives in $K$. Their sum gives the needed bound. The supremum for finite reflection is obtained from unique initial comparisons. K07 and K10 check the absence of new small subsets, regularity, countability and the well-founded case.

### F06 · Inaccessibility and the weak forcing ground

For D and T it would be insufficient to say that the largest cardinal is regular. The theory used in §2 requires $V_\kappa$ as a set and the bounded power sets there. K07, K10–K12 and B05 check these properties, including passage to $H_{\kappa^+}$ only when that successor exists. K13–K15 and B07–B08 verify completions on cones and the low name pools. The proof uses full Collection, with no appeal to a set of all names or a power set of the largest cardinal.

## Trees, projections and comprehension

### F07 · Copies and separation

W1 §11(1) asks about multiple slots with the same marker specification. A chain-condition assertion for the whole product would actually be false, by the antichain splitting from the diagonal. D already restricted this to cones. In T Lemma 3.2 uses distinct candidate labels where conflicts can occur, normality along the specified input, and separation of raw nodes and repeated copies. Lemma 3.3 forms the product before separating. Checked K18–K22, K28–K29 and the larger systems in K42.

### F08 · Bounds during sealing

W1 §12 and D require more than a correct guess of the antichain. Its restrictions must allow enough room to finish each batch below an appropriate cofinality. For T the common bound on any assigned list follows from the cofinality of the guessed height. Close the club of maximality points under the function selecting the higher-cofinality restriction points. Thus (3.1) is met at a correct guess and limit unions inside a batch occur on the avoiding club. K17–K20 check the diamond proof and the construction, K42 the general bound.

### F09 · The alleged extra path

In W1 §11(1) and D the additional-slot argument must allow the deciding condition to grow beyond the prefix it decides. The existing shorter-prefix solution is retained in T. Use the old tuple cut back to $\gamma$ and the new node at that height. The original deciding condition is stronger than this projection and forces the large antichain in the quotient. K14, K23 and B09 justify the contradiction for both raw and marker branches, including a marker with no previous copies.

### F10 · The two parts of the return test

W1 §11(2) asks whether the two equalities in (4.1) might be witnessed by different slots. In D and T the two bit lists in (5.1) must have a common one at the same set slot. An old branch cannot receive a fresh slot later by K23 and separation. Thus a negative test stays negative. K24–K26, K30 and K37 also check that the return formula works on all representatives of an equivalence class, including distinct intermediate branches.

### F11 · A native parameter in the other type

W1 §11(3) identifies a potential circularity in comprehension. In T a proposed $J$ records its argument only on the side where that argument lives. The shape on the other side knows only the incidence. Joint tests occur after separate extension tables have been calculated. Thus the entire opposite code is fixed while the native variable varies. K26–K27 and K31–K33 verify this for both comprehension and the selection of alternatives in the choice proof.

### F12 · The location of a type

W1 §11(4) warns against evaluating a type again after adjoining unrelated generics. Lemmas 5.2–5.3 use fresh slots for the extensions, which interact with the older frame only through the base projection. Each possibility is realized with its witnesses in its own projection. The combined extension contains the resulting list of values. The proof never transfers the projected type by absoluteness to the combined extension. Checked K22, K26–K31 and B10, including the converse direction needed at an existential quantifier.

### F13 · Simultaneity and the length of a list

W1 §§11(5), 12 and D distinguish an external enumeration of stages from an internal list of choices. Choosing one separate witness per stage would give no class joining them. In T the lists of arguments, conditions, names and projected filters are all sets of the indicated models. The one product condition is used for the whole list. An internal valuation recursion reads every entry in the resulting extension, and its projections agree by uniqueness. K24, K29, K33, K40 and K43 cover all internal indices including nonstandard ones.

### F14 · Factorization without external well-foundedness

The short account of the forcing equivalences in D and R0 left the relation of the internal Boolean quotient to the two-step extension to the reader. In particular, external induction on names would be invalid for Theorem A. R1 and T give the order correspondence on regular opens, the induced substitution on names, local surjectivity by the internal name-rank induction and the check maps on nested projections. K13–K14 and B07–B10 check the cone restriction, Collection and agreement of valuations needed by K22–K23 and K28–K29. No appeal to an external well-founded rank remains.

## Interpretation and announced conclusions

### F15 · Identifying the ground ordinals

In the level test of D, identifying the order on a point's predecessors alone can lose the intended ordinal. For example $\{1\}$ has one predecessor under membership and is not the ordinal $1$. T §8.1 explicitly requires transitivity of $k$ as well as the order isomorphism to its predecessors. It allows the subset point and $k$ to coincide. K34–K35 check the ordinal labels, the tables, bounded well-foundedness and recovery of the marker tables before the low parameter. This prevents the recovery of $c_i$ from presupposing that same parameter.

### F16 · Internal correctness of the interpretations

W1 §11(5) and D require more than agreement on standard formulas when an internal satisfaction table is used to recognize levels. For T the finitely many class tables occur together in a local extension. Bounded restrictions agree with the set universe, then internal inductions on length, syntax and height verify the full tests, using K13–K14. In contrast the truth argument for comprehension is an external induction on each standard formula with every internal assignment. Checked K31–K32, K34–K38 and K40. The independent argument for the last entry of any witness list in Remark 8.3 uses internal uniqueness of ordinal order types.

### F17 · Failure with a single elementary matrix

The announcement must fail at the stated ordinal with one and the same formula. R2 still left the test of a branch largely in words. T Proposition 7.3 displays it with one tree-table parameter, a class witness and only set quantifiers. Each tree admits a branch and any join in a local extension would require too many slots. The scheme instance is universally closed in its extra parameters, so its negation uses an existential table parameter in §9. Rechecked K33, K39, K41 and K44. This matrix does not use the more complex representative test in Remark 8.3.

### F18 · Theories and solidity

The existence of two bi-interpretable models by itself would leave the effectiveness assertion in D open. T retains the earlier simultaneous closure of axiom lists and spells out the enumeration and the deductive step. Add domain, congruence and both return requirements and then close under the two syntactic translations. K36–K41 and B02 verify the return graphs, consistency and disagreement on fixed sentences. The same examples disprove solidity by the interpreted chain under the stated convention. No result about equality-preserving interpretations is inferred.

### F19 · An unnamed support bound

The higher-choice proposal W2 and D must recover $\chi$ before using the marker labels. In T the first ordinal admitting the tree-family obstruction identifies it without referring to a prescribed family. Regularity is used for unions and the lengths of lists. A definable cardinal in the set universe's $L$ has the same value on both sides. For the least elementary height use the common truth table only in the common-set construction. K42–K45 check both the parameter-free interpretation and which specifications yield the named theory extensions. The construction does not purport to name each externally specified ordinal by a sentence.

### F20 · Sharpness and common codes at finite ranks

W1 §13 proved the agreement argument and proposed sharpness using GCH. D had no sharpness theorem. R1–T prove it with the spaced bounds $\beth_{2n}$ instead. The finite flips belong together to the ground at each finite stage, while the excluded full sequence is diagonalized against every ground name. Force with the tail first when bounding the codes of subsets. The tagged set built from the missing generic is a subset of the common limit rank. A separate collapse makes the first-order set theories differ. K46–K50 and B12 check all these steps. In this version the spaces of types and their well-orders can be new over $D$. Their actual finite ranks put them in both low grounds, which suffices. The use of a transitive ground is retained in the existence direction.

### F21 · Final presentation and downstream checks

The early renderings R0–R2 had different page counts as the argument was expanded. R2 left a very short tail of the references on the last page. T starts the appendix on a new page and keeps the bibliography together. After the changes to the branch test and its description, the final text, displays, references, layout and release wording were checked again, including K33, K39, K41, K44 and K51. The paper and the supporting inventories state the consistency and $\beta$ hypotheses separately. C01–C02 in the [release record](RELEASE.md) cover the file checks and rendering.

All resolutions above are at the scope of T and P. The missing historical source comparison in F03 is relevant to a superseded proof. There is no known pending mathematical premise for the results as stated. Independent verification would be particularly useful for the weak ground, the simultaneous projections and the nonstandard forcing argument.
