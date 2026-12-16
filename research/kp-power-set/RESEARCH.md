# How the paired games give non-tightness over KP

[Released paper](../../kp-power-set/manuscript/kp-power-set.pdf) · [TeX](../../kp-power-set/manuscript/kp-power-set.tex) · [Claim inventory](../../kp-power-set/verification/CLAIMS.md) · [Original working notes](notes/)

**Research record through 16 December 2026.** The mathematical reference for this handoff is [version 1.0.1](https://github.com/elliotglazer/astra-6-3-math/tree/kp-power-set-v1.0.1/kp-power-set). The working files preserve earlier approaches, including claims whose hypotheses or proofs changed. Read the [corrections](#checks-that-changed-the-argument) before reusing a draft. The release records author verification of AI-generated research. Earlier reviews are same-family mathematical checks of specified drafts. There is no external peer review or formal certification recorded here.

## What the problem asks

A theory is **tight** when any two bi-interpretable extensions in its own language have the same deductive closure. The question originally concerned bounded Zermelo theory plus KP, constructibility and the assertion that no countable transitive model of **full** Zermelo theory plus KP exists. Can these last two sentences enforce tightness? The construction gives opposite answers to a single sentence in two extensions, together with fixed parameter-free interpretations and definable isomorphisms after both round trips.

The general result is [Theorem 1.1 and Corollary 1.2](https://github.com/elliotglazer/astra-6-3-math/blob/kp-power-set-v1.0.1/kp-power-set/manuscript/kp-power-set.tex#L47-L80). Work in ZFC outside the object theories. KP includes Infinity, bounded Separation and Collection, and full Set Induction with parameters. Fix standard finite $s,k$ and write

$$
T_s=\mathrm{KP}+\mathrm{Power\ Set}+\mathrm{KWP}_s,
\qquad
\mathrm{KWP}_s:\ \forall x\,\exists\alpha\in\mathrm{Ord}\ 
                  (x\hookrightarrow\mathcal P^s(\alpha)).
$$

Here $\mathcal P^0(\alpha)=\alpha$. The set $U$ of extra axioms may be arbitrary within the Boolean closure of prenex $\Sigma_k$. Count bounded quantifiers before the last unbounded quantifier when counting blocks. The final bounded matrix costs none.

* If $T_s+U$ is consistent it has two mutually inconsistent bi-interpretable extensions. Computably enumerable $U$ allows computably axiomatizable extensions.
* The same witnesses extend $\mathrm{KP}+U$. Tightness of $\mathrm{KP}+U$ therefore rules out consistency of every $T_s+U$, in particular of $\mathrm{ZFC}+U$. This explains the vacuity of the suggested implication to $V=\mathrm{HOD}$ and the Ground Axiom when the target is consistent. In §1 the notation $\mathrm{MOST}_{\mathrm{Ind}}$ means $T_0+\Sigma_1$-Separation. Its consistent quantifier bounded extensions are therefore non-tight.
* [Theorem 7.1 and Corollary 8.1](https://github.com/elliotglazer/astra-6-3-math/blob/kp-power-set-v1.0.1/kp-power-set/manuscript/kp-power-set.tex#L368-L430) give the completion count and the original example. For a fixed $W\models T_s$ and fixed $k$, among completions extending its true bounded-complexity fragment there are continuum many bi-interpretability classes of cardinality exactly $\aleph_0$. For the original application, $H_{\beth_\omega}$ supplies a transitive model of full Zermelo plus KP. At the least such height $\delta$, passing to $L_\delta$ gives the required bounded theory and minimality excludes a smaller transitive model.

## How the argument developed

The sequence below follows mathematical dependence in the surviving December 2026 drafts. The early notes overlap, and their order here does not purport to reconstruct every edit. Codes KA–KR2 refer to [the versioned evidence ledger](https://github.com/elliotglazer/astra-6-3-math/blob/kp-power-set-v1.0.1/kp-power-set/verification/FINDINGS.md).

1. **Separate the two Separation schemes.** The [full-Separation comparison](notes/meadows-tightness.md) studies a stronger background with well-orderability, comparing interpreted ordinal cuts and pulling back marked relations. Its argument uses Separation for formulas supplied by arbitrary interpretations. It therefore cannot settle the bounded case. Its minimal transitive-height example survives in the final application. The solidity assertion of that working note is outside the released theorem.
2. **Encode a strategy in the opponent's diagram.** The [bounded Zermelo construction](notes/meadows-bz-tightness.md) uses constructible levels to furnish the diagram and plays two finite-rank games on a common input. The [rank generalization](notes/meadows-bz-rank-generalization.md) studies ranks of transitive models in place of a prescribed constructible level. The [set-model enumeration](notes/meadows-rank-diagram-lemma.md) isolates the universal tests that recover the ranks without adding separate decision nodes. [KA, the first game manuscript](notes/output/pdf/meadows-games/tightness.tex), combines these methods under stronger auxiliary consistency assumptions. Its §6 discusses a finite extra Separation bound at fixed input complexity.
3. **Replace the auxiliary-model hypothesis by a diagonal test.** The [first bad game analysis, KR1](notes/meadows-first-bad-audit.md), asks what Player I would have to supply to defeat a definable class response. An ordinal ranking on a response tree gives the needed contradiction. That makes it possible to select the first obstruction and feed its strategy bits into the obstruction's own diagram. The [finite Kinna–Wagner enumeration, KE](notes/meadows-choiceless-enumeration.md), and [constructible cuts, KC](notes/meadows-constructible-cuts.md), handle two different uses of the finite choice level. [KB, the diagonal manuscript](notes/output/pdf/meadows-games/diagonal.tex), assembles the method for arbitrary bounded $U$.
4. **Check uniformity and remove the determinacy dependency.** The [diagonal review, KR2](notes/meadows-independent-audit.md), separates the syntax bounds, checks the integer identification used to replay the strategies, and explores the count of completions. The [note on removing Choice](notes/meadows-no-choice.md) explains why adding witness moves to make the payoff closed can lose uniform recovery of the input. The released paper proves the finite determinacy bound in [Appendix A](https://github.com/elliotglazer/astra-6-3-math/blob/kp-power-set-v1.0.1/kp-power-set/manuscript/kp-power-set.tex#L431) and verifies its local use in §3. Neither KR1 nor KR2 reviewed this new appendix.

## Proof map for resuming work

The following steps refer to [K01–K15](../../kp-power-set/verification/CLAIMS.md). Keep the external standard fragment number, the internal integers of $W$, and the labels of the constructed diagram separate.

### 1. Get an enumeration that the diagram can reconstruct

In [§2](https://github.com/elliotglazer/astra-6-3-math/blob/kp-power-set-v1.0.1/kp-power-set/manuscript/kp-power-set.tex#L81-L171) the finite list of formulas is fixed before choosing the syntactic fixed point. Decide bounded-block tests with rank comparison as an extra atom. Each positive existential choice receives least feasible ranks, with extension to the remaining variables checked at each coordinate. The eventual equality quotient is a model whose membership decreases in the assigned ranks. A least-rank counterexample would violate the given Set Induction, including for classes defined by translating a fixed formula. The integer identification includes nonstandard integers.

The quotient can rerun the choices by ruling out a witness after a negative decision and ruling out a smaller viable rank tuple after a positive one. These universal tests are within the chosen block bound. The quotient uses its own ranks. For an injection of the transitive closure of a singleton into $\mathcal P^s(\alpha)$, the range, membership graph and distinguished point cost levels $s+1,s+3,s$. Decode their integer labels, ask for the marked collapse, and default to the empty set on a failed code. The intended code has the inverse injection as its collapse. This is the source of a single enumeration formula at each fixed $s$.

### 2. Obtain only the determinacy that the finite fragment needs

[§3](https://github.com/elliotglazer/astra-6-3-math/blob/kp-power-set-v1.0.1/kp-power-set/manuscript/kp-power-set.tex#L172-L228) uses Power Set and the finite choice bound to produce enough initial ordinals. If $\mathcal P^{s+1}(\mu)$ injects into $\mathcal P^s(\alpha)$ then $\alpha$ cannot inject back into $\mu$, by iterated direct image and Cantor's argument. Work inside $L^W$ for regularity of the successor cardinals and the hull calculations. The ranks already assigned to the hulls suffice for their collapses. This puts the needed finite towers of powersets into an appropriate cut.

For a fixed finite group of arithmetic payoffs, Appendix A gives a sufficient bound $h=d+6$ at the depth convention there. The game transformation covers a closed test using an offer and a challenge, preserving terminal outcomes. The countable iteration postpones the new annotations so that earlier positions and finite strategy transfers stabilize. On the relevant cones the projection to the original alphabet controls the size of the combined construction. The clopen computation deals first with terminal outcomes and then with a branchless remainder. A different fragment may use a different cut.


### 3. Diagonalize against the first ranked strategy

In [§§4–5](https://github.com/elliotglazer/astra-6-3-math/blob/kp-power-set-v1.0.1/kp-power-set/manuscript/kp-power-set.tex#L229-L325), the $n$th fragment uses the first $n$ axioms and the true bounded-complexity sentences with codes below $n$. Every standard requirement eventually occurs. No set inside $W$ coding $U$ or its entire truth sequence is assumed.

Player I supplies bits of $x$. Player II supplies the membership diagram $E$ on integer labels, including the chosen sign and the required arithmetic. For $p$ the length-lexicographic enumeration index of all finite bit strings, II must also satisfy

$$
\chi(E)(t)=E(4t+2,0),\qquad
x(m)=\chi(E)\bigl(p(E\restriction m)\bigr).
$$

A certificate for I is a constructible strategy real and a decreasing ordinal ranking of the tree searching for a successful reply. The rank need not be constructible. A definable class diagram with $\chi(E)$ equal to that strategy provides every internally finite prefix of a putative branch, by induction. A definable nonempty class of ordinals with no least member would result. This is why the proof works without collecting the class diagram into a set.

Select the first certified pair by $2n+j$, then the least constructible candidate strategy. Use defaults if there is none. The simultaneous fixed point chooses the formula for labeling the universe and the sign sentence only after the enumeration lemma has been applied with a variable code. If a standard pair has a certificate, the first such pair is standard. Label zero carries the strategy on its even bits and all odd integers. The label for integer $m$ is $2m+2$, so $4t+2$ tests integer $2t$. Agreement on all integer arguments now yields precisely the forbidden class diagram.

### 4. Recover both maps and both return isomorphisms

By [§6](https://github.com/elliotglazer/astra-6-3-math/blob/kp-power-set-v1.0.1/kp-power-set/manuscript/kp-power-set.tex#L326-L367), an I win in the common cut would give such a certificate since the integer tree and rank inequalities transfer to $W$. Feed both winning II strategies their own interleaving. Either output recovers the input, and reading the opposite parity recovers the other output. The strategy index for II ranges over **nonempty** bit strings because II sees the current move of I. The oracle computation uses the integer isomorphism with the cut. The double interpretation sends the original label $m$ to integer $2m+2$ in the host, itself bearing label $4m+6$.

Take both ultraproducts using the same free ultrafilter. The interpretation formulas are fixed while the finite fragments grow, and each axiom and return requirement holds eventually. For computably enumerable $U$, close the two theories under the translations by dovetailing. In §7 the extra signs give countably many different theories in one class, and odd input bits distinguish continuum many families. Countably many parameter-free interpretations from a complete theory bound its entire class and hence the number of displayed families it can meet.

## Checks that changed the argument

| Failure to avoid | Resolution in the released argument |
| --- | --- |
| Requiring a code for arbitrary $U$, or letting the enumerator depend on the final fixed point | Use finite truth strings and apply enumeration with a variable input code. Distinguish the truth bound for $U$, the rank-decision bound counting all blocks, and the path's satisfaction table. |
| Treating ordinal labels as identical ordinals in two models | Reconstruct minimality using the quotient's own ranks. Transfer tuple computations at all internal integers. |
| Using a definable class as a set counterplay | Use the ordinal rank certificate. Every internally finite segment suffices for the contradiction. |
| Importing a stronger determinacy theorem or identifying weak theories with different conventions | Prove the finite bound in Appendix A. In §8 form the constructible subsets by full Separation in the outer minimal-height model and collect histories to bound their levels. The application needs only bounded Separation internally. |
| Assuming induction for the diagram oracle or inferring the class count merely from distinct completions | Compute prefixes in the cut and check the label conversion above. Count interpretations per complete source theory. |

For dependencies and review scope see [R01–R08](../../kp-power-set/verification/FINDINGS.md), the [background proofs](../../kp-power-set/verification/FOUNDATIONS.md) and [source inventory](../../kp-power-set/verification/SOURCES.md). The latter separates the comparison with the Glazer–Meadows enumeration and the Martin and Mathias references from the arguments actually required. No external game determinacy axiom, transitive set model of ZFC or essential software computation is assumed.

## Open directions and next checks

1. **Remove the fixed finite choice bound.** Attempt separately to obtain one formula evaluating the represented objects, and to obtain ranked strategies for the relevant finite games. A sequence of evaluation formulas with unbounded depth gives no fixed interpretation. A promising test for a proposed closed-game replacement is to recover the shared input by one fixed oracle formula while the Set Induction fragment grows. The last section of the [choice note](notes/meadows-no-choice.md) explains the witness-complexity obstruction.
2. **Determine the remaining reach of tightness.** The released implication leaves bounded extensions of KP incompatible with every $T_s$ outside its scope. Distinguish a new proof of non-tightness there from a conditional result assuming a stronger consistent theory.
3. **Check any additional self-interpretation claims separately.** The final part of [KR2](notes/meadows-independent-audit.md) proposes a group-action extension. Before counting it as a result, check the uniform action on the interpreted domains and the definable composition maps for each standard pair. The claim inventory for this release stops at K15.

## Version and evidence record

| Snapshot | What it fixes |
| --- | --- |
| [1.0.0](https://github.com/elliotglazer/astra-6-3-math/tree/kp-power-set-v1.0.0/kp-power-set) · [3e58b57](https://github.com/elliotglazer/astra-6-3-math/commit/3e58b57cc829e2d9ce859213ba3a4fa00a7f27d6) | First packaged proof, including Appendix A and the tracked mathematical checks, 12 December 2026. |
| [1.0.1](https://github.com/elliotglazer/astra-6-3-math/tree/kp-power-set-v1.0.1/kp-power-set) · [4780755](https://github.com/elliotglazer/astra-6-3-math/commit/47807558d9a50ae408f20879670a2fbb384edc13) | Same date. Corrects the EPS-input description in the release record. Only the project and README links, release record and manifest changed. No TeX, PDF, proof inventory or script changes. |

Use the [tagged manifest](https://github.com/elliotglazer/astra-6-3-math/blob/kp-power-set-v1.0.1/kp-power-set/SHA256SUMS) and [release record](https://github.com/elliotglazer/astra-6-3-math/blob/kp-power-set-v1.0.1/kp-power-set/verification/RELEASE.md) for the packaged files and reproduction instructions. The research archive is separate from those historical payloads.

### Provenance of the working files

The following table gives SHA-256 of the files in this handoff. The six ledger-coded text originals match their recorded digests. Additional items are dated to the December 2026 work by the surviving files and their cross-references. The TeX subdirectory preserves the other notes' relative links.


| Ledger | Working file | SHA-256 of archived bytes |
| --- | --- | --- |
| Additional | [`meadows-bz-rank-generalization.md`](notes/meadows-bz-rank-generalization.md) | `05eb793ef71dfc8341a55e65dff522e004d58bb744659d00d04ae53b37927384` |
| Additional | [`meadows-bz-tightness.md`](notes/meadows-bz-tightness.md) | `18ea87ae4c2fb2530d30cd8e1f3e0eba99c325a3a56fea8986107a6d61082982` |
| KE | [`meadows-choiceless-enumeration.md`](notes/meadows-choiceless-enumeration.md) | `e7d308b921fb96f44e55ec138c6fbb01c0559add03011f7826f266777931427d` |
| KC | [`meadows-constructible-cuts.md`](notes/meadows-constructible-cuts.md) | `8decae79c55bfd6b5654ca120267d3299d95856a4749d185d8bb261ca997ea7f` |
| KR1 | [`meadows-first-bad-audit.md`](notes/meadows-first-bad-audit.md) | `6ac09a180e14d58ecf31080e2d94a1049c5407d0920e6d61d05b5cdee10fc0f9` |
| KR2 | [`meadows-independent-audit.md`](notes/meadows-independent-audit.md) | `3710a4da55929f7f1e3e4ba43411e48c3fda092bd5d87a5b1c23415b52be81e4` |
| Additional | [`meadows-no-choice.md`](notes/meadows-no-choice.md) | `9f7d60730780ff3451810ade28b754b90a0fa77ca5b81c07184025b2165b6ca7` |
| Additional | [`meadows-rank-diagram-lemma.md`](notes/meadows-rank-diagram-lemma.md) | `9ffe52a4b48b918fee69ab1f2a42c1ab23833ffdf8243004648eb2ddfb259e55` |
| Additional (edited) | [`meadows-tightness.md`](notes/meadows-tightness.md) | `a5b1b62faccf898a0c4a7b97df7d81bbed80de803e347f80942c99f60ad9cf68` |
| KB | [`diagonal.tex`](notes/output/pdf/meadows-games/diagonal.tex) | `92e412cfdecedb9fee948f7caa63e67e00eede74932931b84943df512af688b2` |
| KA | [`tightness.tex`](notes/output/pdf/meadows-games/tightness.tex) | `77c531b0cb0e73217453239e25d55c288caf2e58949ca7bd6f12d27b876069b2` |

All originals here are local mathematical notes, working manuscripts or draft checks. Files marked “Additional” have no separate identifier in the tagged ledger. In the full-Separation note one contextual draft reference has been replaced with an editorial notice. The original SHA-256 was `7fdedc279def421bebb07d9c4ee929927f8a272dc4e4f2634d5141d4fa7ae008`. The mathematical text is preserved. The other ten files are unchanged.

The rendered diagonal draft KP matched its recorded hash and is omitted as a duplicate of the TeX evidence. Build products, private exchanges, third-party materials and unrelated drafts are excluded. KR2 identifies a 12-page draft. Neither report records a target digest, so the archive cannot establish exact agreement with KB or recover intervening edits. The explanatory sequence above is a retrospective synthesis. Links in working notes reflect their original dating and may point to earlier source versions.

For a future revision, append the new tag and change to the theorem or proof here. Retain the prior hashes and specify the exact source reviewed, especially for any change to Appendix A, the arithmetic identification or the fixed-point formulas.
