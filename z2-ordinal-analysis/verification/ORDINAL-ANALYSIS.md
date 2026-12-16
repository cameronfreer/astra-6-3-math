# Ordinal analysis of full second-order arithmetic · Author's run

**Handoff addendum, 16 December 2026.** This record applies the reporting fields of protocol 1.1 to the [original 1.0 run](https://github.com/elliotglazer/astra-6-3-math/blob/79b939bcee618a1ecf38f9e77940d020ae1b3bb2/z2-ordinal-analysis/verification/ORDINAL-ANALYSIS.md) for manuscript v1.1.0. The 22 test entries and their mathematical verdicts are unchanged. The [supplement](https://github.com/elliotglazer/astra-6-3-math/blob/z2-research-handoff-2026-12-16-r2/research/z2-ordinal-analysis/r2/README.md) also covers the v1.0.0 history. It does not apply the v1.1.0 mathematical verdicts to that earlier paper.

Read each verdict at the scope specified in its statement. The numbers C, S, E and F in this run refer respectively to [claims](CLAIMS.md), [sources](SOURCES.md), [computations](COMPUTATIONS.md) and [findings](FINDINGS.md). Decimal numbers such as E.5 identify results in [the manuscript](../manuscript/Z2.pdf). For a review of your own, use the [blank run sheet](../ordinal-analysis-protocol/RUN.md) together with [the tests](../ordinal-analysis-protocol/TESTS.md).

## Scope

* **Project** Full second-order arithmetic $Z_2$, [An ordinal analysis of full second-order arithmetic](../manuscript/Z2.pdf), version 1.1.0. Use the files named in [the release record](RELEASE.md).
* **Protocol** [Ordinal Analysis Protocol 1.1](../ordinal-analysis-protocol/README.md) extending [Protocol A with the handoff amendment](https://github.com/elliotglazer/protocols/blob/ed51f74964c5fcddeb6ce0c517c1c1c4937b332a/Protocol_A.md). The mathematical review used [version 1.0](https://github.com/elliotglazer/astra-6-3-math/blob/79b939bcee618a1ecf38f9e77940d020ae1b3bb2/z2-ordinal-analysis/ordinal-analysis-protocol/README.md) and [the earlier edition 2 pin](https://github.com/elliotglazer/protocols/blob/9d4be56ed4955ad66a82db6ed1acdbaf4f4144cb/Protocol_A.md). This is the author's retrospective application. The warrant was specified for that test. See [the scope agreement](../PROJECT.md).
* **Claims sought** Full suite. We give an ordinal analysis of $Z_2$ for the ordinary $\Pi^1_1$ ordinal, including a primitive recursive proof reduction, and a relative consistency argument for a reader accepting the stated set-theoretic construction. Specify the separate normalization and higher-type theorems at OA17–OA22.
* **Language** Two sorts, extensional set equality by definition, number equality, arithmetic, set induction and full comprehension. Use the two-sided calculus with cut in §5, and the explicit translations in §§16 and 18–23 for their respective purposes.
* **Ordinal convention** Supremum of primitive recursive order types on primitive recursive fields provably well-ordered in the indicated theory. Use §9 also for recursive comparisons and true arithmetical guards. Proof checks have explicit end formulas.
* **Bases** PRA on finite codes, ACA₀ on reals, classical mathematics with ZFC externally. The standard structure with all subsets of the numbers validates the external use of soundness. No soundness predicate for $Z_2$ enters the finite proof transformation.
* **Notation** Generated BM4 words $\mathcal O$, free triangle histories and the finite network histories of Appendix E. Bounds are literal strict cuts, cofinally the cuts at $S_{h+1}$ on words. Free rank is the supremum of successor ranks of children, with rank zero at a leaf.
* **Challenges** The indexed trees and machines of §5. Use $P_n=\Pi^1_n\text{-}\mathrm{CA}_0$ for standard $n\ge1$, height $n+1$ with variable width. At higher types take each finite $r$ in the order-valued convention of §24, including bad inputs in the stated domains.
* **Hard inference** Comprehension inside a derivation with cut, contracted uses, a second query depending on the first and transport of an earlier token through equality. Test coincidence of parameter slots and instantiation at the very set being defined. See §8.2.
* **Prior warrant** $W_1$ of F.1. Grant an uncountable well-order in the sense of no injection into the natural numbers, and elementary set constructions in classical KP with Infinity. The reason is the distinction between the countably many finite descriptions and a supply exceeding them. This premise is strong enough for a separate model proof. A second, optional warrant $W_2$ uses inductive tree formation and the further assumptions of F.2.
* **Controls** See [the probes](PROBES.md) for all eight controls and the deletion, variation, sensitivity and cost checks. Examples E.4 and G.1 and the changed rule following Theorem F.2 have reproducible finite tests in E08.

## Tests

### OA01 · Theory, consequence class and bases

* **Status** PASS
* **Statement** The proof and tree conventions define the ordinary comparison, with internal and external interpretations separated.
* **Evidence** §§1, 5, 9 and 16, C08, C11–C12, C24 and S01–S03. Project set names back to membership tests and trace-certified paths to real sequences. Conversely, arithmetic comprehension collects the fixed traces on a path. §9 handles true guards by a product of trees.
* **Probe** The empty word is always present. The unary and computation tags distinguish the challenge with no numerical input from a live configuration at time zero. Dropping the accepting traces for a partial program could change the field. No transfer uses a path missing from the internal structure.

### OA02 · The actual notation

* **Status** PASS
* **Statement** The linear orders on generated words and on histories admit primitive recursive comparisons and height-preserving embeddings in both directions. The unrestricted free move is well-founded externally. Network histories give a third such order.
* **Evidence** Theorem 1.2, §§1–4, Appendix E, C01–C07, C62–C64. A history orders extensions before the old node, then compares the first unequal choices. The native correspondence uses paths of changed words. The spectrum of free ranks is the whole interval below the common type.
* **Probe** Example 1.1 gives two different replies at one position. The first two copy heads recover the threshold. Keep that entry but erase a different crossing, and the reply can be legal in the network yet fail the free replay. Height zero, the empty history, zero digits and an unbounded positive digit are covered. E08 tries malformed inputs.

### OA03 · Lower bound and literal cuts

* **Status** PASS
* **Statement** For every fixed $h$ the strict cut of $\mathcal O$ below $S_{h+1}$ is provably well-ordered in $Z_2$. Their types are cofinal. All fixed cuts in the two history orders also have proofs.
* **Evidence** Theorem 3.1 and §§4, 9, 11, E.5. C04–C07, C12, C15 and C62. The row proof is internal for each fixed height. The other cuts map by finite comparisons to cuts with explicit endpoints.
* **Probe** A cut just at a seed omits that seed. E.5 includes starts with unused letters and infinitely many starts of lower height. Control 2 defeats an argument based only on an external equality. The comparisons here are internal where used.

### OA04 · Upper bound

* **Status** PASS
* **Statement** Every primitive recursive well-ordering proved in $Z_2$ has type strictly below the full order type.
* **Evidence** §9, C08, C10 and C12. For each certified list ending in $x$ use all extensions by smaller elements, retaining the prior certificates. The root rank bounds the given type and is bounded by the position of its assigned word. Take the supremum only after this comparison.
* **Probe** Every element may be first, even when the domain omits natural numbers. A true auxiliary arithmetic statement gives a witness in the external product argument only. Its uniform removal inside the source theory is unnecessary.

### OA05 · Uniform reduction on arbitrary trees

* **Status** PASS
* **Statement** PRA verifies the uniform cut bound and strict descent for an arbitrary proof of $W_e$ and every legal extension $ui$ of a word $u$. Theorem 1.4 allows the maximum formula depth plus five for the seed index in the specified calculus.
* **Evidence** §§5–8, C08–C10. The stored data and the reserve determine the next instruction. Preparation and each reply give nonempty native paths, including at ignored inputs. The corresponding history bound is the empty history at the seed. C50 specifies the Lean statement.
* **Probe** Remove the path, ranking, witness and supplied execution from the input. The recursion just scans the proof and the supplied finite word. A stopped procedure on invalid codes does not affect the verified conditional. See OA06 for the repeated call.

### OA06 · The hardest inference

* **Status** PASS
* **Statement** Each step of the comprehension example is an instance of the uniform invariant, even after two uses of one cut value and a third opening at a transported argument.
* **Evidence** §8.2 and Lemmas 6.2–6.4 with C09, C10 and C52. Use the actual stored parameter slots and the allocation, invocation and opening steps in [the trace](PROBES.md). The payload has rank five and the opening pivots at seven. The entire new matrix is strictly earlier after each step.
* **Probe** The first continuation obtains $i=s$ and a value $w$ at $n+s$. The second uses both and returns $j=i$ and $v=w$. Substitution of the renamed declaration for the original argument would give the wrong type. Taking $s=0$ and equal earlier parameters does not identify the two callers.

### OA07 · Embeddings and tree conservation

* **Status** PASS
* **Statement** An individual proof yields a primitive recursive embedding of the tree's Kleene–Brouwer order below a fixed term. There is also an effective comparison on presented elements under linearity. $Z_2$ and ACA₀ plus the cofinal literal well-ordering axioms have the same closed $\Pi^1_1$ consequences.
* **Evidence** §§4, 9, 11, C07, C11–C12 and C15. Reserve disjoint replies at a first split. For the elements use successive record minima and compare at the first inequality. Encode the negation of each fixed sentence by guesses for sets and number witnesses. A branch transfers to a play. Each reverse axiom is available by OA03.
* **Probe** Control 4 invalidates the use of bare edge descent. The proof here includes the exhausted common prefix and separates siblings before they can merge. Linearity is needed for the element comparison even though the path reduction itself does not need it.

### OA08 · Relative Gentzen argument

* **Status** PASS
* **Statement** PRA verifies that an empty-conclusion proof would give an infinite primitive recursive descent. Induction excluding its range suffices for consistency.
* **Evidence** §9, C11. Append one right weakening with the unary challenge. At stage $n$ take the label on $0^n$. For a putative occurrence the next term is strictly smaller and also in the range. C53 gives a separate quantifier-free marked-history argument.
* **Probe** The alternative contradiction $0=S0$ first gives the empty sequent by equality and cut. Every unary input is legal. There is no last stage or required witness in this construction. The induction on the whole order is an added premise.

### OA09 · Size of the consistency premise

* **Status** PASS
* **Statement** Over PRA, exclusion $K$ of a finite identity derivation is equivalent to consistency. Termination $U$ at budget one and tree termination $A$ calibrate to totality and tree reflection over PRA and ACA₀ respectively.
* **Evidence** Appendix D, C56–C59, E.6 and G.4. One conversion calculates a fixed selector equation with free time, the other pastes a translated certificate to a printed local stopping proof. $U$ is precisely stability of the exclusion under true nonhalting identities. See [the cost comparison](PROBES.md).
* **Probe** Budget zero would empty every two-vertex seed in two steps. Admitting even false extra identities would collapse the test. Under consistency of the lower extensions, $T+\mathrm{Con}(T)$ fails to prove $U$ and $T+U$ fails to prove $A$.

### OA10 · Independent warrant

* **Status** PASS
* **Statement** Relative to $W_1$ the graph rule admits an independent termination proof for all finite heights, implying $A$, hence $U$, $K$ and consistency. This is evidence for a reader granting that warrant independently.
* **Evidence** Appendix F, C64–C65, S11 and [the deletion argument](PROBES.md). Keep the finite row and insertion lemmas. Delete the proof checker, reflection and all ordinal identifications. The remaining proof works on arbitrary forward graphs. F.2 supplies a different sufficient construction.
* **Probe** Allow arbitrary transition tables with safe active part and arbitrary erasures. Weakening the crossing row gives a loop at height one. $W_1$ itself gives a set ω-model of $Z_2$. This proof gives no weaker consistency bound and the relative verdict can be declined.

### OA11 · Provably total functions

* **Status** PASS
* **Statement** The unary functions with some provably total index are exactly $x\mapsto v(x,T_h(x+c))$ for fixed positive height, fixed natural shift and primitive recursive $v$. Equivalently take the union of primitive recursion relative to each fixed clock.
* **Evidence** Theorem 1.5 and §10, C13–C14. The time bound permits a bounded readout. Conversely search for the first empty time and then perform the given readout. Totality of every fixed oracle recursion follows by building completed traces. Each next clock eventually strictly dominates the preceding class.
* **Probe** At input zero use the actual shift. The unshifted zero budget collapses the two-vertex seeds to two deletions. Eventual domination alone cannot give the readout. The proof works at each input and permits no noncomputable choice of values.

### OA12 · The prescribed index and numerical sentences

* **Status** PASS
* **Statement** For the prescribed machine $a$, a proof of totality is equivalent to a PRA proof that a specified fixed shifted clock deadline forces $a$ itself to halt. For arbitrary closed $\Pi^0_2$ sentences recover the exact consequence class over PRA with separate fixed clocks.
* **Evidence** Theorems 1.5 and 10.2, Corollary 11.3 and Appendix C, C13–C15 and C54. The bound is primitive recursive in the proof and index. Keep the accepting exit and its witness for the converse search transformation. The local clock proofs are printed on the actual parameters.
* **Probe** The delayed zero program of control 3 cannot use the fast zero program's certificate. The failed computation itself supplies arbitrarily long legal words. The extra live steps in §10 rule out equality at the alleged cutoff.

### OA13 · Quantifier-free induction

* **Status** PASS
* **Statement** For closed $\Pi^0_2$ conclusions there are primitive recursive proof translations in both directions, checked in PRA, for quantifier-free transfinite induction over the literal proper cuts. The forward translation needs only one instance on one cut.
* **Evidence** Appendix C, E.5, C53–C55, C62 and S10. A marked live occurrence uses the history length or the matrix width as search bound. On the whole field the particular induction assertion has numerical reflection strength. Translate variable primitive recursive symbols using finite evaluation records.
* **Probe** A matrix can have width less than the current time. The next copy on a perpetual run is at most the current width many steps away and produces a new covered occurrence. No unbounded occurrence test or total primitive recursive evaluator of variable definitions is assumed.

### OA14 · Reflection

* **Status** PASS
* **Statement** Over ACA₀ the whole well-order assertion is equivalent to tree reflection. Over PRA the universal clock assertion is equivalent to machine totality reflection. For fixed $k\ge0$, exclusion of plays computable in the $k$th jump gives exactly $\Pi^0_{k+3}$ reflection over ACA₀.
* **Evidence** Theorem 11.2, Corollary 11.3, D.1–D.6 and Appendix G, C15, C56, C59 and C66–C67. Use the separate proof generators for the reverse implications. For computed budgets pass to their running maximum and the complete start on a longest chain. In the opposite reduction force delayed oracle tests on finite prefixes.
* **Probe** Control 5 prevents taking a universal closure from a proof generator. At level zero keep a supplied batch of traces in the PRA version. A bound program need not select any branch at the original start. Fixed primitive recursive plays cost only numerical reflection.

### OA15 · Intrinsic structure

* **Status** PASS
* **Statement** Free rank at exact height $h+1$ ranges over $[\alpha_h,\alpha_{h+1})$. In a finite transition diagram, reachable marked cycles characterize failure. Otherwise the largest number of marks plus one on walks from used letters determines the positive height, the fragment and the maximal clock over the indicated class.
* **Evidence** §§1–4 and 17, Appendices E–G, C06–C07, C26–C27 and C60–C66. Weights project to a line. A maximizing chain is a section. The entire survival test at nondecreasing budgets has a complete start realizing its maximum.
* **Probe** Renumbering the formulas changes none of these rules. A plain cycle preserves the answer, a reachable marked return can produce a loop and an unreachable one is irrelevant. At budgets $1,0,0,0$ the direct greedy test misses a survivor.

### OA16 · Intermediate theories

* **Status** PASS
* **Statement** For every standard $n\ge1$ the ordinary ordinal of $P_n$ is $\alpha_{n+1}$. The fixed-start and literal-cut criteria are exact. At that height increasing the width gives the numerical classification. The next seed expresses the corresponding uniform reflection.
* **Evidence** §§12–17, Appendix A, C16–C28, C55–C59 and C63–C67. The finite row interpretation and top row reduction give both bounds. Increase the width for the private graphs. The fragment proofs for varying widths use three fixed derivations at the chosen $n$. The finite upper transformation is uniform also in the supplied $n$.
* **Probe** Each fixed width is allowed. Their universal closure fails in the fragment and becomes available at the next level. An extra vertex gives eventual strict domination for height at least two and positive widths. No uniform choice of the three lower derivations in $n$ is asserted.

### OA17 · Cut elimination on derivations

* **Status** PASS
* **Statement** The finite conversion preserves the end sequent with induction and comprehension retained. The reverse introduces at most atomic cuts. In the prepared calculus the specified contextual permutations and principal conversions terminate at cut-free derivations.
* **Evidence** Theorems 18.1 and 18.4, C29–C30. The bound on comprehension is determined by the input matrices and end sequent. Every output matrix is a lifted substitution instance. A cut with cut-free premises permits a step. The path comparison embeds below a fixed width at height two.
* **Probe** Test the two binary discharge orders, three copies at induction, a fresh eigenvariable and a permutation across a cut. The latter requires the strict direction on indices. This excludes unrestricted reordering.

### OA18 · Strong normalization

* **Status** PASS
* **Statement** The stated natural deduction translation is strongly normalizing under all permitted contextual reductions. PRA verifies the primitive recursive descent on histories of each checked typing, with the cut chosen at the outset.
* **Evidence** §§19–20, C31. Include the coercions for predicate substitution, the retained delays in erasure, the closure rules for candidates and the fixed proof of pathlessness printed for the given typing. Apply the arbitrary tree reduction at this last proof.
* **Probe** An inner redex before the outer contraction, both copies after duplication and a redex under a binder are allowed. Erasure retains each step. The print bound uses the original typing and the shapes needed for substitution. It does not bound all later formula depths.

### OA19 · Observable normalization

* **Status** PASS
* **Statement** Numerical normalization is equivalent to totality reflection over PRA. Branching normalization is equivalent to tree reflection over ACA₀. The supremum of actual branching ranks and the supremum of least arithmetic output ranks are both the ordinary ordinal.
* **Evidence** §§21–23, C32–C34. Lengths of ordinary reductions dominate the original halting times by an induction wrapper. At branching requests follow a given path through all repeated queries. For arithmetic proofs compute a rule and any specified premise by a primitive recursive address calculation.
* **Probe** Check the first request at a leaf, where no reply is available. For the least-rank comparison maintain the chain through every allowed inference and use spare representatives outside finitely many negative indices. The arithmetic output permits repetition and only the stated axioms.

### OA20 · Higher comparison

* **Status** PASS
* **Statement** For every fixed finite type the sums of the word and array approximants and the sum over certified objects embed naturally into one another on the specified domains. At positive type the output is an order. The fragments require $n\ge r$.
* **Evidence** §§24–28 and 30, Theorem 24.1, C35–C42 and C46–C48. Use unique supports and finite diagrams, the comparison of joint placements, and one index independent of the input. Each fixed approximant receives a certificate. The positive arrays are specified without the proof enumeration.
* **Probe** For two maps out of a common forest, intersect leaves and restore paths. Merely intersecting nodes can leave an unsupported question. Control 7 defeats pointwise choice. Signs and invisible symbols require OA22 on the full domain.

### OA21 · Higher consequences and evaluation

* **Status** PASS
* **Statement** Over ACA₀ the separate goodness axioms give the closed prenex $\Pi^1_{r+1}$ consequences. At $r\ge1$ and a recursive positive good input with structural laws and totality proved in $T$, the value of the sum has type $|T+\mathrm{Good}(A)|_{\Pi^1_1}$ for the indicated $T$ and input $A$.
* **Evidence** §29, C43–C45. In one direction take finite initial sums with the added goodness axiom. In the reverse build a tree of simultaneous placements of the input and descent in the given order. Apply the certificate comparison. For fixed finite level $n\ge r$ the general certification bound is $n+2$, improved to $n+1$ for $r\le3$.
* **Probe** At an empty or already certified good input there is no cost for the new axiom. The constant scalar example tests an extra goodness assumption. The strict comparison on inputs already certified good in $P_n$ and the jump bound on all good inputs have different hypotheses.

### OA22 · Effectivity of the higher maps

* **Status** PASS
* **Statement** On the whole positive category the comparison is recursive. On the full signed category the first presentation admits a forward map using the halting set and this can be necessary from type two onward. A second presentation admits effective comparisons of the sums in both directions.
* **Evidence** §30, Proposition 30.1 and Theorem 30.2, C46–C48. Recover the location of a hidden sibling by searching for visible paths and using the halting set. In the alternate construction record first admission stages in the additional intervals. The recursive map on each certificate acts on all inputs.
* **Probe** A bad two-point argument detects a hidden path. With decidable live roots, the inverse image of the visible part gives a halting bound. The second construction moves the cost to visibility itself and uses a universal enumeration. The claim of a purely combinatorial scalar notation is not made for that enumeration.

## Report

* **Strongest claim** We give a structural ordinal analysis for the ordinary $\Pi^1_1$ ordinal of full second-order arithmetic with the stated proof reduction, numerical and tree conservation, and the normalization and higher-type results specified above. The consistency argument supplies evidence relative to $W_1$ for a reader accepting its constructions independently.
* **Missing implication** No implication from a finitistic base to acceptance of $W_1$ or $W_2$ has been established. There is no claim of lower consistency strength, strong normalization of unrestricted permutations, or a program-free effective comparison in the alternate signed presentation. The results concern $Z_2$ and the specified fragments.
* **Consistency verdict** PRA verifies the reduction and the exact finite obstruction. A reader granting $W_1$ can prove the graph premise without any use of the target calculus. The fact that $W_1$ can also construct an ω-model is material to evaluating that choice. Withhold OA10 if the proposed independent grounds are unpersuasive.
* **Verification boundary** Protocol_A tracked author verification. No independent review of the complete release is claimed. §31 and E01–E09 delimit the Lean checks, computations and paper arguments. The record checker inspects entries and profiles only.
* **Release evidence** [Release](RELEASE.md), [claim ledger](CLAIMS.md), [sources](SOURCES.md), [computations](COMPUTATIONS.md), [findings](FINDINGS.md) and [integrity manifest](../SHA256SUMS).
* **Handoff status** CHECKED
* **Research handoff** [Cumulative guide](https://github.com/elliotglazer/astra-6-3-math/blob/z2-research-handoff-2026-12-16-r2/research/z2-ordinal-analysis/RESEARCH.md), supplement `z2-research-handoff-2026-12-16-r2` for v1.0.0 and v1.1.0.
* **Research material** [Early self-audit](https://github.com/elliotglazer/astra-6-3-math/blob/z2-research-handoff-2026-12-16-r2/research/z2-ordinal-analysis/r2/early/arai-2311.12459v4-audit/Pi12-CA0-W-self-audit.md), [height argument](https://github.com/elliotglazer/astra-6-3-math/blob/z2-research-handoff-2026-12-16-r2/research/z2-ordinal-analysis/r2/arguments/pivot-exact-1212.txt), [consistency and induction](https://github.com/elliotglazer/astra-6-3-math/blob/z2-research-handoff-2026-12-16-r2/research/z2-ordinal-analysis/r2/arguments/consistency-and-induction.txt), [source table](https://github.com/elliotglazer/astra-6-3-math/blob/z2-research-handoff-2026-12-16-r2/research/z2-ordinal-analysis/r2/SOURCES.tsv) and [research manifest](https://github.com/elliotglazer/astra-6-3-math/blob/z2-research-handoff-2026-12-16-r2/research/SHA256SUMS).
* **Coverage and gaps** The [recovery record](https://github.com/elliotglazer/astra-6-3-math/blob/z2-research-handoff-2026-12-16-r2/research/z2-ordinal-analysis/r2/README.md) distinguishes originals, extracts, corrections and reversible differences for both releases. H0–H21 can be recovered from the repository. Missing stand-alone notes and excluded private material limit the historical account. Compare H10–H13 against F16 and H17–H21 against F20–F30. Run the [offline check](https://github.com/elliotglazer/astra-6-3-math/blob/z2-research-handoff-2026-12-16-r2/research/z2-ordinal-analysis/r2/replay.py).
