# Bi-interpretability at the first possible rank heights

[Released paper](../../zermelo-ranks/manuscript/zermelo-ranks.pdf) · [TeX](../../zermelo-ranks/manuscript/zermelo-ranks.tex) · [Claim inventory](../../zermelo-ranks/verification/CLAIMS.md) · [Original working notes](notes/)

**Research record through 16 December 2026.** Use [version 1.0.1](https://github.com/elliotglazer/astra-6-3-math/tree/zermelo-ranks-v1.0.1/zermelo-ranks) for the statements and proofs. Earlier drafts preserve the development and several failed arguments. In particular, the uncountable-support case in the unified draft needs [simultaneous changes](#why-changing-one-coordinate-at-a-time-fails). The release records author verification of AI-generated research. The earlier reports are mathematical checks by models of the same family. The record includes no external peer review or proof-assistant certification.

## What the problem asks

Suppose two models of set theory can interpret one another and each can define an isomorphism back to itself after the round trip. How much of their membership structures must agree? Ranks give an unusually strong reason to expect agreement. Once one can match the two copies of a rank, Separation matches its power set. The difficulty is to obtain one definition working through all the ranks that matter.

Let $\mathrm{ZR}$ be Zermelo set theory with Infinity, Foundation, full Separation and Ranks, without Choice. For each object the model must contain a hierarchy table through some rank containing that object. Define

$$
E_2\quad\equiv\quad \forall x\ \exists n\in\omega\ (x\in V_{\omega+n}),
\qquad T_2=\mathrm{ZR}+E_2 .
$$

The integer $n$ is internal. The usual shorthand $V=V_{\omega+\omega}$ here expresses exhaustion. It does not require the height to be an ordinal of the model.

The motivating questions in [§1](https://github.com/elliotglazer/astra-6-3-math/blob/zermelo-ranks-v1.0.1/zermelo-ranks/manuscript/zermelo-ranks.tex#L78-L139) concern **tightness**, equality of the deductive closures of any two bi-interpretable extensions in the same language, and **solidity**, the stronger condition requiring a definable identification in an interpretation chain with definable return. Work in ZFC in the metatheory. The constructions give fixed parameter-free interpretations and definable returns in pure membership. A single pair of nonisomorphic bi-interpretable models already refutes solidity. The incompatible extensions in Theorem A also refute tightness.

| Released result | What was obtained |
| --- | --- |
| A | $T_2$ has incompatible recursively axiomatizable bi-interpretable extensions. A sentence about a selector for one particular sequence of pairs separates them. |
| B | Mutually interpretable $\omega$-standard models of $T_2$ are isomorphic. Distinct mutually interpretable transitive models of $\mathrm{ZR}$ both have height at least $\omega\cdot 3$, even allowing parameters and any fixed finite interpretation dimension. Countable bi-interpretable examples of different theories attain the bound. |
| C | In each of the nonstandard exhausted and transitive minimum-height cases there are two countably infinite families of countable, pairwise bi-interpretable models. One family has pairwise different theories. The other has one complete theory and pairwise nonisomorphic members. There are sharp comparison-depth bounds and failures of Kinna–Wagner principles described below. |
| D | For each fixed standard positive $m$ there is a pair of countable transitive models of different theories and both kinds of family with internal $\kappa=\aleph_m$, dependent choice of all lengths below $\kappa$, and exact Kinna–Wagner exponent $\kappa$. A $\kappa$-indexed family of pairs can lack a selector. |

The [project brief](../../zermelo-ranks/PROJECT.md) gives the conventions. In particular, “mutually interpretable” in the lower bound does not require definable returns.

## How the construction developed

The following sequence groups the dated papers and their related working notes by mathematical dependence. The notes overlap and contain earlier statements of questions subsequently answered. File codes are from the [tagged findings ledger](https://github.com/elliotglazer/astra-6-3-math/blob/zermelo-ranks-v1.0.1/zermelo-ranks/verification/FINDINGS.md).

1. **Try to force a single matching map.** [The rank-cut investigation](notes/meadows-z-ranks-interpretations.md) studies Scott ordinals, one-sided choice, compression of joint definable classes and the distinction between individual injections and a sequence of injections. Separate codes for successive quotients cannot just be assembled into a single map. The example of nested symmetric models agreeing on finite power levels illustrates the loss of information. The larger segment in that example lacks the required interpretation in the smaller one. Those restrictions and choice variants are research notes with their own hypotheses.
2. **Identify what a counterexample must encode.** [The parallel investigation](notes/meadows-z-ranks-determinacy.md) tests finite refinements, symmetric families of pairs, parity actions and the use of auxiliary class predicates. In the expanded language a permuted incidence relation can be read at unbounded ranks. The reduct has no reason to define that predicate, and the original rank segments cannot give the desired pure example by simply dropping it. One Cohen-leaf variant also lacks a simultaneous list of discrepancy representatives. These failures motivated a construction where branches through specified trees reveal exactly the required relations.
3. **Build the pure interpretation.** [ZA, the transitive-model paper](notes/output/pdf/zermelo-ranks/zermelo-ranks.tex), develops the products, coded relations, two support systems and definable evaluation. [ZR0](notes/audit.tex) checks an earlier 31-page presentation, including the distinction between agreeing at a generic input and agreeing as rules. Its theorem numbers and hypotheses are local to that version.
4. **Reduce the heights.** [The 12 December construction](notes/meadows-height-construction-dec12.md) gives the bounded name sets, the approximations, the elementary-equivalence variant and the comparison-depth argument. Its $H_1$ is the exhaustion called $E_2$ here. [ZB](notes/output/pdf/zermelo-ranks/short-heights.tex) is the short-height manuscript. [ZR1](notes/meadows-height-audit-dec12.md) also checks the proposed longer construction with one padding level. [ZC](notes/output/pdf/zermelo-ranks/equal-theories.tex) treats the families with the same theory.
5. **Unify and correct the proofs.** [ZD](notes/output/pdf/zermelo-ranks/zermelo-ranks-unified.tex) is the 20-section source preceding the packaged proof. Both [ZR2](notes/ZR2-audit.md) and [ZR3](notes/ZR3-audit.md) identify that exact source. [ZR4](notes/unified-referee-report.tex) gives proofs of the corrections and separate further proposals. The [revision ledger R09–R21](../../zermelo-ranks/verification/FINDINGS.md) traces which claims were rechecked after revision. Read these reports against their original section and line numbers.

## Proof map for resuming work

### 1. Locate the obstruction at the limit of the finite ranks

In the [lower-bound argument](https://github.com/elliotglazer/astra-6-3-math/blob/zermelo-ranks-v1.0.1/zermelo-ranks/manuscript/zermelo-ranks.tex#L143-L165), standard integers and $E_2$ give well-foundedness. Starting with finite predecessor tables for hereditarily finite sets, use Separation over each preceding rank to match interpreted representatives with their actual values. Repeat for each standard $n$. Two transitive models at height $\omega\cdot2$ that interpret each other must therefore coincide.

If just one is taller, the shorter model is a set in it. The domain $D$ interpreting the taller model and its membership relation are then sets there as well. Bound the proposed recursion by a rank containing $\mathcal P(D)$ as an element. Power Set and Separation allow one to take the union of all predecessor-closed partial solutions into that rank. External well-founded induction gives agreement and covers each represented subset of $D$. Diagonalization on the resulting partial map is impossible. This leaves $\omega\cdot3$ as the next possible height.

### 2. Make an individual point interpretable while a selector stays unavailable

In [§§2–5](https://github.com/elliotglazer/astra-6-3-math/blob/zermelo-ranks-v1.0.1/zermelo-ranks/manuscript/zermelo-ranks.tex#L168-L502), a torsor is a set on which a group acts freely and transitively. The proof uses an origin to calculate with points externally. It never names that origin in the final language. At a nonleaf $s$ take

$$
B_s=\prod_{j<\omega}Y_{s(j)},\qquad
Y_s=B_s/\ker\varepsilon,\qquad
\varepsilon(v)=\lim_{\mathcal U}v(j)
$$

where the translations are binary sequences and $\mathcal U$ is a ground nonprincipal ultrafilter. The two elements of $Y_s$ are called halves. Any finite pattern leaves either parity of a translation possible. The construction separately proves existence of the point tuples and that their differences are old sequences.

At a root $t_m$, the predicate $P(m,b,A)$ asks for **one function** making appropriate choices on a whole sequence of auxiliary pairs with the required sum. With $\theta\in\{0,1\}$ the system and $a$ the bit of a tag $A$, the calculation is

$$
P(m,b,A)\quad\Longleftrightarrow\quad
\text{the half of }b\text{ has bit }\theta a.
$$

In the first system this picks out the same half for both tags. In the second it relates the half to the tag, and the support argument prevents a selector. To exclude the wrong sum, choose a pair outside the support, decide both entries, and interchange them with the prescribed shift. Allowed functions stay fixed while the wrong entries change at the same actual positions.

Marker trees encode incidences, sums and the comparisons used to translate the two systems. A branch recognizes a used input. An unused tree cannot acquire such a branch by the synchronized product argument. Raw binary data and markers have different support restrictions. Losing that distinction would compromise both the selector calculation and the proof that later stages preserve earlier subsets.

### 3. Preserve earlier ranks and make both returns definable

In [§§6–8](https://github.com/elliotglazer/astra-6-3-math/blob/zermelo-ranks-v1.0.1/zermelo-ranks/manuscript/zermelo-ranks.tex#L503-L743), the height bound rules out repeatedly storing entire Boolean name hierarchies in the short construction. At each rank the proof works with a set of names closed under the action. It represents a subset by the Boolean coefficients for membership of names from the preceding set. Removing information from a later stage first gives a name in the earlier full extension. To obtain an earlier **symmetric** name, take the join of its translates over the old stabilizer. The proof of agreement on overlaps is essential for this step. Ground histories and their canonical diagrams then let the model recover the marker tests, including the integer identifying the approximation.

The proof of Separation extends a permitted action from one stage to an arbitrarily late finite stage while spending one unit of the remaining tree height. It uses children whose comparisons are still invisible at the destination. Induction on the depth of the formula transports truth. The reverse existential step pulls the condition back, extends the original action and transports the witness using the new inverse. Inverse closure of all actions satisfying the depth restriction would be an unjustified assumption.

In [§§9–12](https://github.com/elliotglazer/astra-6-3-math/blob/zermelo-ranks-v1.0.1/zermelo-ranks/manuscript/zermelo-ranks.tex#L744-L969), a term consists of a ground name, a supporting list of distinct positions called a frame, and a label giving actual values at those positions. A product point at $s$ is represented in the other model by a pair in $B_s\times C_s$ modulo simultaneous translation, with $C_s$ a comparison torsor. Individual comparisons suffice even when there is no set collecting the comparison witnesses.

To decide equality and membership, use a common later reference for the displayed positions and marker inputs. Match the remaining raw overlaps with zero projected displacement. A contrary decision would then be compatible with the original decision. Three fixed uses of Separation suffice to define the terms and their two relations at a stage, so their required maximum depth $q_*$ is independent of the approximation. On the return trip diagonal changes of representatives cancel in $b+(c-c')$. The correction to a whole function is made twice at the same actual index. This gives definable returns in both directions.

### 4. Choose the height, then pass to countable models

[§13](https://github.com/elliotglazer/astra-6-3-math/blob/zermelo-ranks-v1.0.1/zermelo-ranks/manuscript/zermelo-ranks.tex#L970-L1004) makes two different uses of the construction.

* For a positive standard $N\ge 3$, the ordinary tree heights and auxiliary padding lengths are $N$. The structures have height $\omega\cdot2$ and Separation through depth $N-2$. For each finite fragment choose $N$ so this covers $q_*$ and every listed instance, and so the recovered integer exceeds the listed standard bounds. Compactness produces the nonstandard examples with full Separation. Close the two axiom lists under translations in both directions to obtain the recursive presentations.
* The notation $N=0$ instead specifies increasing finite tree heights and padding lengths. It gives full Separation at height $\omega\cdot3$. Take a countable elementary substructure of the joint structure and collapse each sort. The ordinals below that height are individually definable, so the collapse retains the height. A tree of finite approximations to a countable code, with ordinal labels certifying well-foundedness, brings existence back to $L$.

The distinction matters even for the first failure of Separation. In the second system of a fixed sufficiently large positive approximation, one can unroll a formula for the zero comparison point through $N$ levels. This defines the tags and hence the forbidden selector if its Separation instance is available. Remark 13.1 places the first failure there at depth $N+O(1)$. No fixed formula from this argument obstructs the compactness limit.

### 5. Obtain the families, the depth bounds and the choice failures

[§§14–18](https://github.com/elliotglazer/astra-6-3-math/blob/zermelo-ranks-v1.0.1/zermelo-ranks/manuscript/zermelo-ranks.tex#L1005-L1287) use two arrangements indexed by finite subsets of the integers. In publicly identified rows, a selector sentence reads each bit of the index. For the common-theory family, two unnamed copies per row are interchanged. This gives agreement on matched ground arguments while retaining an incompatibility at a changed row. In the nonstandard case an omitted type makes the needed ground-domain elements individually definable, so any external isomorphism would respect the matching and encounter that incompatibility.

For each standard $n$ the isomorphism matching $V_{\omega+n}$ is unique **among jointly definable isomorphisms**, including those using parameters. Coding a pair by one variable adds one nested quantifier per successor step. In the other direction, a formula of translated depth $r$ cannot distinguish a suitable displacement at an invisible child, but that displacement changes the proposed matching at rank $\omega+n$ for $n\ge r+5$. Thus least ordinary quantifier depth is $n+O(1)$. The lower bound permits parameters. The upper bound needs none. The pure-language comparison is for each fixed pair on the specified representatives.

Write $\mathrm{KW}^{\rm wo}_\rho$ for injection of every set into a power iterate at level $\rho$ over some wellorderable base. The table starts at the base and takes unions at limits. Independent forests let a fresh child move a root while fixing the alleged injection and its value. This excludes each finite bound. The resulting universal sentence transfers even to the internal nonstandard integers. Infinite exponents require an existing table, and the rank bound on such a table gives a diagonal obstruction. The models satisfy $\forall \rho\in\mathrm{Ord}\,\neg\mathrm{KW}^{\rm wo}_\rho$. In the exhausted case every **individual** set still has some internally finite bound over $V_\omega$. In the transitive short families $V_{\omega\cdot2}$ witnesses all finite failures at once. The corresponding partial-surjection failures are included.

### 6. Extend supports to obtain dependent choice

[§§19–20](https://github.com/elliotglazer/astra-6-3-math/blob/zermelo-ranks-v1.0.1/zermelo-ranks/manuscript/zermelo-ranks.tex#L1288-L1508) work over $L$ with an uncountable regular $\kappa$. Use a fine ultrafilter on the finite subsets of $\kappa$, trees with strictly decreasing ordinal heights and lists of fewer than $\kappa$ supported entries. Fineness supplies enough children of high remaining height at a limit. A single padding level keeps the rank bound uniform across all copies for one tag.

Preservation has to hold across an entire interval of stages. The auxiliary forcing of ground expressions has closure at the input and a projection with dense image over the same earlier generic. This gives short-sequence closure for the unions before the countable collapse. The final countable transitive examples with internal $\kappa=\aleph_m$ satisfy $\mathrm{DC}_{<\kappa}$, $\mathcal P(\kappa^+)\subseteq L$ and constructibility of all their ordinal sequences of length below $\kappa^{++}$. These are internal conclusions. The comparison starts at $V_{\omega+m+2}$, with the same additive estimate for the next $n$ steps.

Every set injects at exponent $\kappa$ over an ordinal base. The code uses the first admissible name and frame index and **all** realizing label lists at that index. A single independent forest witness defeats every smaller exponent even over a wellorderable base and even for partial surjections. At a limit of corrections, sum the shifts on each leaf along its finite chain of ancestors, then recompute projections. This avoids any countable-completeness assumption on the ultrafilter.

## Corrections to read alongside the drafts

### Why changing one coordinate at a time fails

The sharpest error found in the unified precursor is the individual-flip reading of the marker argument at uncountable support. Both ZR2 and ZR3 flag it. Partition a supply of slots into $\kappa$ disjoint countably infinite blocks. Put $\xi$ into a name for $Y$ exactly when the first bits of the branches in block $\xi$ are eventually one. A single flip preserves this test. Yet each condition misses some block and can force that block's bits to be uniformly opposite to the answer of any proposed ground set there. So $Y$ is new.

The release uses invariance under **simultaneous** permitted changes on fewer than $\kappa$ unprotected coordinates. Raw closure and coding of short node chains first establish that there are no new short ordinal lists. This step is independent of marker invariance. The list of common slots and required differences is therefore ground data. One stabilizer transformation can correct all overlaps together. See [R19](../../zermelo-ranks/verification/FINDINGS.md) and [Lemma 19.1](https://github.com/elliotglazer/astra-6-3-math/blob/zermelo-ranks-v1.0.1/zermelo-ranks/manuscript/zermelo-ranks.tex#L1321-L1334).

### Other changes that affect reuse

| Draft issue | How to use the released argument |
| --- | --- |
| R09–R12, products and labels | Synchronize nonempty tuples. Count names using the dense presentation. Require all terminal edges and distinct slots. Agreement of two branch rules at one generic input does not identify the rules. Replace the rules together at the protected slots before using the literal stabilizer. |
| R13–R14, evaluation | Fix $q_*$ before $N$. The raw part of a condition may mention every leaf. Only the frame and the marker slots with their actual inputs enter the reference. |
| R15, level of the surjection witness | Taking fibers costs one power. For the same target $X_i$ at the very same positive level $i$, fix a preimage name, the graph and the condition, then move its value. For an infinite exponent diagonalize on the domain of the proposed partial map. |
| R16–R18, comparison | The agreement lemma applies to the two-copy arrangement. Applying it to public rows would erase the sentence distinguishing them. Track actual tag and side separately from their formal indices. Count ordinary nested quantifiers and retain the joint-definability qualification. |
| R20–R21, limits and collapse | The closure calculation is for the forcing of expressions. Use the projected forcing over the original base, and distinguish the starting rank of the comparison from the ordinal domain used to separate the copies. The final countable models need no closure under arbitrary external countable sequences. |

## Dependencies, checks and next work

[Z01–Z31](../../zermelo-ranks/verification/CLAIMS.md) connect the claims to the paper. [F01–F06](../../zermelo-ranks/verification/FOUNDATIONS.md) supply the logic, collapse, constructibility, forcing and preservation arguments. [S05–S10](../../zermelo-ranks/verification/SOURCES.md) give the motivating questions, literature comparisons and the precise uses of diamond, symmetry and absoluteness. The proof requires neither large cardinals nor a transitive set model of ZFC. The release records no outstanding premise for Theorems A–D.

The [earlier binary check](notes/check-labels.js) and the [released script](../../zermelo-ranks/scripts/check-labels.js) were both run for this handoff. Each passed 64 local assignments, 512 composition assignments and 16 swap and transfer assignments. The historical script uses earlier numbering. These finite identities do not check the forcing, model theory or preservation proofs.

Three separate questions are worth retaining for further work.

1. **Classify the Separation failures in the positive approximations.** Start with the unrolled comparison predicate of Remark 13.1 and distinguish the two signs. The recorded depth estimate for the second system leaves the precise instances and the behavior of the other system to be examined.
2. **Audit the proposed spectrum of exponents.** Part V of [ZR4](notes/unified-referee-report.tex) goes beyond Theorem D by comparing, set by set, the least partial-surjection and injection levels. Recheck the successor witnesses and the treatment of wellorderable bases at limits against the revised support lemma. An exact universal bound for a model does not by itself give this spectrum.
3. **Locate the choice threshold for rigidity.** The one-sided choice arguments in the rank-cut notes impose additional hypotheses. To reuse one of them, isolate where simultaneous representatives for a wellordered family are needed and check the argument without Replacement. Compare it with the missing selector in Theorem D at length $\kappa$. That theorem already excludes a general tightness conclusion from dependent choices below $\kappa$ alone.

## Version and evidence record

| Snapshot | What it fixes |
| --- | --- |
| [1.0.0](https://github.com/elliotglazer/astra-6-3-math/tree/zermelo-ranks-v1.0.0/zermelo-ranks) · [c9b1b5b](https://github.com/elliotglazer/astra-6-3-math/commit/c9b1b5bedf23cacd03c65a227485167df5124902) | First packaged proof and verification record, 12 December 2026. Includes the corrections to the unified precursor. |
| [1.0.1](https://github.com/elliotglazer/astra-6-3-math/tree/zermelo-ranks-v1.0.1/zermelo-ranks) · [9ac40af](https://github.com/elliotglazer/astra-6-3-math/commit/9ac40af054625dab02ca31dfd2bf090b774f9a14) | Same date. Corrects the EPS-input description and updates project and README links, the release record and manifest. The TeX, PDF, scripts, proof checks and review scope are unchanged. |

Use the [tagged manifest](https://github.com/elliotglazer/astra-6-3-math/blob/zermelo-ranks-v1.0.1/zermelo-ranks/SHA256SUMS) and [release record](https://github.com/elliotglazer/astra-6-3-math/blob/zermelo-ranks-v1.0.1/zermelo-ranks/verification/RELEASE.md) for the packaged files and reproduction instructions. This research archive is separate from both historical snapshots.

### Provenance of the working files

The ten ledger-coded files match the recorded SHA-256 digests. The two unified-draft checks are filed under their neutral ledger identifiers ZR2 and ZR3. Their text and original numbering are unchanged. The TeX subdirectory preserves the working notes' relative links. Files marked “Additional” are local mathematical working notes outside the tagged ledger.

| Ledger | Working file | SHA-256 of archived bytes |
| --- | --- | --- |
| ZR0 | [`audit.tex`](notes/audit.tex) | `e8bbe24cd0ba4a74b11fd5766dec5c69308f34207b6a19f149371892502320f4` |
| ZJ | [`check-labels.js`](notes/check-labels.js) | `f9c9d7cb0f907e3dc0eb7554ed7fbb1e2bffbd632711f1a0590a0a5f829a4b3e` |
| ZR1 | [`meadows-height-audit-dec12.md`](notes/meadows-height-audit-dec12.md) | `eb99ccd8e9c7c8e283006d403df12b4ef717ffa3c4d6f41ca587aa91ff991be6` |
| Additional | [`meadows-height-construction-dec12.md`](notes/meadows-height-construction-dec12.md) | `58c7b199dca5b830269f998361562832e208daed6623037aecf222d0064944e1` |
| Additional (edited) | [`meadows-z-ranks-determinacy.md`](notes/meadows-z-ranks-determinacy.md) | `55813de04a32763ac1360f9dc8c080a9b13b2cff9897c30aa4f9e7e612dba780` |
| Additional (edited) | [`meadows-z-ranks-interpretations.md`](notes/meadows-z-ranks-interpretations.md) | `0eed5976d88ae1f44852bfedc4b05b45c3ef7843d145a887fff353482a6dd64c` |
| ZC | [`equal-theories.tex`](notes/output/pdf/zermelo-ranks/equal-theories.tex) | `beacf9a1d08ea0b04d40ae717eaaa95d4e786f77214457423d83e3a9ef818646` |
| ZB | [`short-heights.tex`](notes/output/pdf/zermelo-ranks/short-heights.tex) | `f5564cab4f6bc370b58d509100269cdf5ffdc689a2b063d13de39a62612c828c` |
| ZD | [`zermelo-ranks-unified.tex`](notes/output/pdf/zermelo-ranks/zermelo-ranks-unified.tex) | `fd31c88eb9bb0efdc24a3e8bfedc82a4ea9c30a43573d6f20b4cf4fbcc5317f5` |
| ZA | [`zermelo-ranks.tex`](notes/output/pdf/zermelo-ranks/zermelo-ranks.tex) | `8d25d49533555c9da1cfe2426efe24fe596c02b9f3fab579dc7a87ff5404193a` |
| ZR4 | [`unified-referee-report.tex`](notes/unified-referee-report.tex) | `64e619c651570a5175699d8c2ac5435e7f5f93f7f492012a61d6824471cd95bc` |
| ZR2 | [`ZR2-audit.md`](notes/ZR2-audit.md) | `81b86e5c36ad252739454998872ea2bff0609859d4d550b0cb69ee967b9836f2` |
| ZR3 | [`ZR3-audit.md`](notes/ZR3-audit.md) | `2a6b93a824127ddf5539b1b2b07ceb91855600c24f28eda27a61570a1711a202` |

The two edited notes each replace one nonmathematical aside with an explicit editorial notice. The mathematical text is preserved. Their original SHA-256 digests were as follows.

* [Rank-cut investigation](notes/meadows-z-ranks-interpretations.md) — `42e0dfdec0570314b1c4b462a47087f4cbf1570950db136c818bec5093d63f48`
* [Parallel investigation](notes/meadows-z-ranks-determinacy.md) — `a947995593cdf27b41cca9a6b682a91464357cf8b6753fbb03b70fae595f083a`

The rendered precursor ZP matched the ledger digest and is omitted along with other redundant PDFs and build products. Private exchanges, third-party materials and unrelated drafts are excluded. The archive preserves the available mathematical records. It cannot identify every intermediate version, timestamp unsaved edits or equate the earlier short-manuscript reviews with review of the packaged text. Reports and links reflect the versions then available. This page is a retrospective synthesis.

For each future revision, retain the prior hashes and append the new tag, exact review target and changes to the mathematical conclusions or dependencies. In particular, distinguish modifications of the short and long support arguments and state which choice and depth conclusions have been rechecked.
