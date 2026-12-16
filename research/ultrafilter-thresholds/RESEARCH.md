# Free ultrafilters and conservativity at finite types

[Version 1.1.0 paper](https://github.com/elliotglazer/astra-6-3-math/blob/ultrafilter-thresholds-v1.1.0/ultrafilter-thresholds/manuscript/ultrafilter-thresholds.pdf) · [TeX](https://github.com/elliotglazer/astra-6-3-math/blob/ultrafilter-thresholds-v1.1.0/ultrafilter-thresholds/manuscript/ultrafilter-thresholds.tex) · [Version 1.0.0 paper](https://github.com/elliotglazer/astra-6-3-math/blob/ultrafilter-thresholds-v1.0.0/ultrafilter-thresholds/manuscript/ultrafilter-thresholds.pdf) · [Original working files](notes/)

## The question and the answer so far

How much can a sentence about numbers and reals detect about the existence of an ultrafilter far up the hierarchy of sets? Work over ZF or ZF with dependent choice, abbreviated DC. For an external natural number $j$, put $D_j=V_{\omega+j}$. Write $\mathsf U_j$ for a proper ultrafilter on the full power set of $D_j$ containing no singleton. No uniformity condition is imposed. Coding hereditarily finite objects by integers identifies the first four domains with $\omega$, $\mathbb R$, $\mathcal P(\mathbb R)$ and $\mathcal P^2(\mathbb R)$.

Here conservativity means that every parameter-free sentence of the indicated language provable after adding the axiom is already provable over the base. A free ultrafilter pushes forward along the inclusions $D_j\subseteq D_k$ for $j\le k$. Hence the axioms get weaker as the index rises. The [current statements](https://github.com/elliotglazer/astra-6-3-math/blob/ultrafilter-thresholds-v1.1.0/ultrafilter-thresholds/PROJECT.md) give the following least indices, assuming consistency of ZF for the strict lower bounds.



| Language | ZF | ZF + DC |
| --- | --- | --- |
| All second-order arithmetic | $4$ | $0$ |
| $\forall A\subseteq D_d\ \exists B\subseteq D_d\ \varphi(A,B)$, $d\ge1$ | $d+3$ | $d+3$ |
| All of $\mathcal L_d$, $d\ge2$ | $d+3$ | One of $d+2,d+3$ |

In the middle row the matrix has arbitrary quantifiers through $D_d$, with arithmetic, equality and adjacent membership. The two outer predicates live one sort higher. In the last row quantification stops at $D_d$ and is unrestricted there. This distinction matters already for $d=1$, where the middle row allows two blocks ranging over sets of reals. The second-order question over DC and the middle row over DC therefore have different answers.

**Reading the archive.** The numbered claims and theorems below refer to the tagged papers. The [working files](#working-file-inventory) include conjectural arguments, conditional results and broader projects. A recorded attempt can be useful even when its conclusion is absent from the paper. In particular, [draft D3](notes/projectivity-papers/unrestricted-finite-types-dec16.tex) precedes the correction to Lemma 13.1 described below.

## How the separation problem changed

The [initial problem notes](notes/glazer-thread-conservativity.md) explore a concrete test for the strength of a free ultrafilter on the integers. Suppose choosing a successor in a tree amounts to choosing between opposite sides of partitions of the integers, with a compatibility rule under finite changes. An ultrafilter consistently chooses a side and can provide a recursive rule for following the tree. To separate the theories, one has to prevent other canonical rules in ZF. The notes isolate a telling case. If at every node some successor fibre contains a closed set of positive fair-coin measure, the maximal positive weights leave only finitely many ties. The lexicographically first tied successor gives a branch. So a construction defeating all branches must also defeat this selection rule.

The [compact-pair draft](notes/projectivity-papers/ultrafilter-separation.tex) links a choice of representatives modulo finite changes to compact sets of pairs of reals retained in an inner model. The [low-rank calculation](notes/ultrafilter-finite-ranks.md) pushes the proposed obstruction to index $2$. In the other direction the [upper-bound notes](notes/glazer-thread-rank-upper.md) and [intermediate paper](notes/projectivity-papers/ultrafilter-levels.tex) obtain index $4$ and give sufficient hypotheses at index $3$. The question that remained was whether a free ultrafilter on $\mathcal P^2(\mathbb R)$ could always be introduced without new projective consequences.

Three tests explain the move to anonymous rows.

* [Synchronized blocks](notes/projectivity-papers/synchronized-tower-dec14.md) give a tower with no simultaneous choice of generators in which a free ultrafilter survives. Failure of the particular choice function is too weak.
* [Ordered rows](notes/projectivity-papers/ordered-rows-dec14.md) allow a tail ultrafilter in a same-real extension under the hypotheses of that note. The order gives a preferred direction on which membership eventually settles. The successful construction needs control of what can be recovered from the rows.
* [Cutting an ordinal column](notes/projectivity-papers/cut-columns-dec14.md) tries to exploit a new surjection from the reals onto an old cut. The note exhibits restrictions on the traces that can appear when the reals are unchanged. [Delayed approximation](notes/projectivity-papers/projective-delay-dec14.md) instead studies which ordinal information can be brought back to an earlier stage, allowing a stage of delay.

## The shared upper bound

The [upper-bound draft](notes/projectivity-papers/finite-thresholds/upper.tex) and §2 of both releases preserve a **specified failure** of the two-block sentence. Start with a counterexample $A$ and take $M=L(U,A)$ with $U=D_d$. The lower sorts remain the same. A potential danger is a new subset $B$ of $U$ that repairs the failure. Descriptions in $M$ allow an ordinal index and an input from $U$. Varying that input produces the dense requirements for a preservation argument in a definable inner model with choice.

One tempting justification for taking unions is wrong. A descending play built outside that inner model need not belong to it. The proof uses the first condition meeting an unmet demand, with all necessary parameters fixed. Each initial play is hereditarily definable in the required model. The length bound comes from the least ordinal $\theta$ which $U$ cannot map onto. First meeting times would otherwise yield a forbidden surjection.

The resulting symmetric family of columns has eventual constancy of membership in each of its subsets. Swapping two late columns and correcting bounded differences fixes the parameters of a proposed distinction. For length $\omega$ the family is amorphous and the cofinite filter works. With DC the length is $\omega_1^M$, the initial parts are countable and the cocountable filter is countably complete. In that case preservation of countable sequences is needed separately. The family has no linear ordering. The injection $\theta\hookrightarrow\mathcal P(U)$ puts the family inside a copy of $\mathcal P^3(U)$, explaining the three extra types. The details are U04–U08 and finding R11.

## From anonymous rows to an explicit sentence

The [first anonymous-row paper](notes/projectivity-papers/anonymous-paper/main.tex) treats the unrestricted projective problem. [D1](notes/projectivity-papers/anonymous-sigma4-paper/main.tex) adds the complexity bound. Both have two separate obligations. The first is to construct a model realizing the proposed structural assertions. The second is to prove in **arbitrary ZF** that those assertions exclude the ultrafilter. A model just satisfying $\neg\mathsf U_3$ would leave the conservativity question unanswered.

### Building a model

In §§5–8 a row records countable tuples of generic objects without their full indexing. Permutations and permitted changes of coordinates keep the row available while limiting what one definition can distinguish. The construction combines collapses, stationary-set coding, specialization of trees and almost disjoint coding into reals. The [row draft](notes/projectivity-papers/anonymous-sigma4-paper/anonymous-rows.tex) and [limit argument](notes/projectivity-papers/anonymous-sigma4-paper/anonymous-tail.tex) show where bookkeeping matters. One cannot assume that the indexed and anonymous models have the same names or maximal antichains. Lemma 6.3 compares a shared dense presentation across a finite cut. The restriction test for generic membership is used on legal old conditions. The chain forcing is handled by meeting dense requirements in a suitable hull with a permitted terminal trace. Treating it as countably closed would skip that requirement.

### Transferring the obstruction

The [transfer draft](notes/projectivity-papers/anonymous-sigma4-paper/anonymous-transfer.tex) and [check C2](notes/projectivity-papers/anonymous-terminal-audit-dec14.md) lead to §§3–4. Intersecting descriptions of a target can produce a forbidden injection into a smaller ordinal. Encode ranges **and their transported orders** in a single record. When that record is captured at a finite stage it bounds where obstructions can occur. There are two uses of this cutoff.

1. Keep the original restrictions unchanged in the coloring argument. Running parity turns changing a single bit into complementation modulo finite changes. The local pair with equal colors contradicts an orientation, meaning a set of reals invariant under finite changes and reversed by complementation.
2. Let labels change along descent when coding a sequence. This yields a countable cover of $\mathcal P(H_{\omega_2})$ by wellorderable pieces. The record needs the first obstruction along each such descent **as well as** all intersecting original labels from the previous step. Tracking only the changing labels would leave a gap in the parity argument (R06).

Without an orientation, a free ultrafilter would have to be countably complete. Form the set of coordinates where membership holds on an ultrafilter-large set. Almost every input to a free ultrafilter disagrees somewhere with this majority set. Countable completeness picks one piece containing a disagreement on a large set. Only now wellorder that piece. Principality of the image of the first disagreement map contradicts the majority at the resulting coordinate. The covering calculations use Jensen covering on an **uncountable** set in an appropriate model with choice, padding the range of the sequence first (R10).

### Controlling projective complexity

The [clock proposal](notes/projectivity-papers/sigma4-clock-dec14.md), [check C1](notes/projectivity-papers/sigma4-clock-audit-dec14.md) and [verification text](notes/projectivity-papers/anonymous-sigma4-paper/anonymous-verification.tex) address the risk of accepting a partial table or using surjectivity to prove itself. The final digit convention supplies a value at every argument. Totality of truth tables, assignments, order isomorphisms and the interpretation of the first uncountable ordinal admit explicit challenges. First check the tables presented, then recover unique bases by Replacement. Put the canonical segment codes in a single stage and only then prove the decoder is onto. In the constructible cardinal test the order and its comparison list use the same real parameter. Delayed approximation down to the first row is enough for the size argument (R02–R05).

The polarity matters. The lightface $\Pi^1_4$ sentence $\Psi$ is consistent relative to ZF and rules out both the orientation and $\mathsf U_3$. Its **negation** is the separating $\Sigma^1_4$ consequence. Proposition 1.5 handles the opposite polarity by descending a failure to $L[x]$ using ranked search trees. Over DC, Proposition 1.3 uses countable partial conditions to obtain a map onto all reals without adding a real. An inner $L[z]$ then has the same second-order arithmetic and has choice.

## What each release established

### [Version 1.0.0](https://github.com/elliotglazer/astra-6-3-math/tree/ultrafilter-thresholds-v1.0.0/ultrafilter-thresholds) · 38 pages

The first release combined D1 with the [finite-type draft D2](notes/projectivity-papers/finite-thresholds/main.tex). It established the projective and two-block rows of the table. For unrestricted languages at $d\ge2$ it gave the interval $[d+2,d+3]$ over **both** bases. The lower end comes from the two-block result at $d-1$. The upper end follows by allowing unused predicate variables at $d$.

The new ingredient of §§9–11 is a table for **all traces of one set** on wellorderable pieces. There must be a single defining parameter, with ordinal indices allowed to vary from trace to trace. Taking the least successful index pairs gives a cover of the next power set without choosing a sequence of wellorderings. The countably complete ultrafilter argument can then use the disagreement calculation again. One outer predicate encodes the tables, and a universal block tests them. Negating the resulting exclusion sentence gives exactly the required two-block polarity.

The [real case](notes/projectivity-papers/finite-thresholds/real-case.tex) uses properness for bounded capture of reals and coherent relative homogeneity to preserve the intermediate real sorts. In the [higher case](notes/projectivity-papers/finite-thresholds/higher.tex), closure applies **strictly below** the bound on names. At the bound itself suffix homogeneity puts each relevant name in a prefix. The diagram of the enumeration enters the next piece, making the enumeration available internally. These distinctions underlie R12–R14.

### [Version 1.1.0](https://github.com/elliotglazer/astra-6-3-math/tree/ultrafilter-thresholds-v1.1.0/ultrafilter-thresholds) · 49 pages

This version retained §§2–11, revised the introduction and Theorem 1.4, and added §§12–14. A sentence with outer predicates on $D_d$ cannot settle the unrestricted $\mathcal L_d$ lower bound. The new sentence $\Xi_d$ has to stay inside the prescribed types. Individual elements of the last sort may fail to be hereditarily wellorderable, so a wellordered diagram for each object is unavailable. Instead the proof represents **names** of bounded hereditary size by diagrams on subsets of $D_{d-1}$. It evaluates them over allowed prefix extensions, checking surjectivity separately.

Stationary patterns identify high parameters. After one common high cutoff, take the least description index that works and save **every** tuple of low arguments producing the desired value at that index. A single set of reals suffices to record the sequence, even at $d=2$. Guessing must cover new strings, so the construction guesses forcing data and decision tables. Preservation at the limit is proved for the required inner model using finite-prefix capture. After adding a finite Cohen prefix one still uses the old tuple lists, old permutations and fixed evaluation bound (R16–R22).

**Correction R24.** [Working draft D3](notes/projectivity-papers/unrestricted-finite-types-dec16.tex) and an intermediate assembled manuscript tried to bound short tuples on each smaller ordinal using just regularity of the successor $\mu$. This does not suffice. In the corrected Lemma 13.1, $\mu=\tau^+$ with $\tau$ regular. Bounded ranges and GCH in the constructible calculation give $\tau^{<\rho}=\tau$, so the tuple sets have size strictly below $\mu$. Three-successor spacing gives the needed predecessors at all applications. This repairs the proof without adding an assumption to the principal theorems. Use the [released text](https://github.com/elliotglazer/astra-6-3-math/blob/ultrafilter-thresholds-v1.1.0/ultrafilter-thresholds/manuscript/ultrafilter-thresholds.tex) for this step.

## Unfinished questions and possible next checks

* **Unrestricted higher types with DC.** The outstanding case starts at $d=2$. To obtain threshold $4$ there, show how to preserve a given failed $\mathcal L_2$ sentence while introducing $\mathsf U_4$ and retaining DC. In the other direction, seek a consistent $\mathcal L_2$ description over DC excluding $\mathsf U_4$. Start by checking which captures in §§12–14 survive closure under countable sequences, especially the use of finitely many low coordinates. Neither endpoint follows from the DC two-block theorem alone.
* **Finer matrix restrictions.** The [binary draft](notes/projectivity-papers/finite-thresholds/binary.tex) and [matrix draft](notes/projectivity-papers/finite-thresholds/higher-matrix.tex) address additional restrictions outside the tagged claims. The [mixed limit interface](notes/projectivity-papers/mixed-limits-interface-dec15.md) isolates a compatibility requirement for a matrix of the form $\exists x\,\forall y,z$. The [paused fusion argument](notes/projectivity-papers/mixed-limit-fusion-dec15.md) identifies a concrete test. Verify that a refinement needed on the earlier history can coexist with the negative cylinder and check the proposed factorization and homogeneity at the limit before using the static transfer.

## Evidence and provenance

Both release records are dated 15 December 2026. These are informal author checks of AI-generated manuscripts. They do not establish independent peer review or machine verification. The source records specify the versions and hypotheses used for constructibility, covering, the ultrafilter trace, proper iterations, stationary sets and coding.

| Version and commit | Evidence |
| --- | --- |
| [1.0.0](https://github.com/elliotglazer/astra-6-3-math/commit/101730c37d4215141ea732ffae597c8cf9f660e0) · U01–U35, R01–R15 | [Release checks](https://github.com/elliotglazer/astra-6-3-math/blob/ultrafilter-thresholds-v1.0.0/ultrafilter-thresholds/verification/RELEASE.md) · [Claims](https://github.com/elliotglazer/astra-6-3-math/blob/ultrafilter-thresholds-v1.0.0/ultrafilter-thresholds/verification/CLAIMS.md) · [Findings](https://github.com/elliotglazer/astra-6-3-math/blob/ultrafilter-thresholds-v1.0.0/ultrafilter-thresholds/verification/FINDINGS.md) · [Foundations](https://github.com/elliotglazer/astra-6-3-math/blob/ultrafilter-thresholds-v1.0.0/ultrafilter-thresholds/verification/FOUNDATIONS.md) · [Sources](https://github.com/elliotglazer/astra-6-3-math/blob/ultrafilter-thresholds-v1.0.0/ultrafilter-thresholds/verification/SOURCES.md) · [Checksums](https://github.com/elliotglazer/astra-6-3-math/blob/ultrafilter-thresholds-v1.0.0/ultrafilter-thresholds/SHA256SUMS) |
| [1.1.0](https://github.com/elliotglazer/astra-6-3-math/commit/a7da8190a94583654d699bb1217cce5a55c5f4a1) · adds U36–U51 and R16–R24 | [Release checks](https://github.com/elliotglazer/astra-6-3-math/blob/ultrafilter-thresholds-v1.1.0/ultrafilter-thresholds/verification/RELEASE.md) · [Claims](https://github.com/elliotglazer/astra-6-3-math/blob/ultrafilter-thresholds-v1.1.0/ultrafilter-thresholds/verification/CLAIMS.md) · [Findings](https://github.com/elliotglazer/astra-6-3-math/blob/ultrafilter-thresholds-v1.1.0/ultrafilter-thresholds/verification/FINDINGS.md) · [Foundations](https://github.com/elliotglazer/astra-6-3-math/blob/ultrafilter-thresholds-v1.1.0/ultrafilter-thresholds/verification/FOUNDATIONS.md) · [Sources](https://github.com/elliotglazer/astra-6-3-math/blob/ultrafilter-thresholds-v1.1.0/ultrafilter-thresholds/verification/SOURCES.md) · [Checksums](https://github.com/elliotglazer/astra-6-3-math/blob/ultrafilter-thresholds-v1.1.0/ultrafilter-thresholds/SHA256SUMS) |

The file digests in the findings identify five D1 components in [anonymous-sigma4-paper](notes/projectivity-papers/anonymous-sigma4-paper/), three D2 components in [finite-thresholds](notes/projectivity-papers/finite-thresholds/), the checks C1 and C2, and D3. All eleven match the copies below. The earlier [anonymous-paper](notes/projectivity-papers/anonymous-paper/) has some of the same filenames and a different scope. The integrated pre-release text identified in R24 by SHA-256 `aa8e2dfe6291c068f1ca10517412916b3983020735252c221e934d7daae2c019` was not recovered among the available working texts. Its precise intermediate edits cannot be reconstructed from the digest.

The account above is an editorial reconstruction from the surviving drafts and the two tagged packages. The records do not establish an exact order for all the parallel attempts or preserve overwritten revisions. Dates in filenames are retained as identifiers. No private exchanges, third-party source texts, build trees or duplicate rendered drafts are included. The historical files keep their original language and working status. Claims and objections in a working note should be checked against the applicable version of the paper.

## Working file inventory

The archive preserves 129 mathematical source files byte for byte and includes one unchanged copy of [the related countable-cover note](notes/projective-countable-cover.md) to preserve historical links. See its [separate history](../countable-covers/RESEARCH.md). The table identifies source bytes, including original line endings. There are no redactions or reconstructed passages in those files. The published packages have separate manifests linked above.

<details>
<summary>Original filenames and SHA-256 digests</summary>

| File | SHA-256 |
| --- | --- |
| [glazer-thread-conservativity.md](notes/glazer-thread-conservativity.md) | `10d7fcda4ec75db36353e7cab68a8c062ace868d37dcafb900533c3d5caa1ec6` |
| [glazer-thread-rank-upper.md](notes/glazer-thread-rank-upper.md) | `72858294f6e0622515b47e6796eb6eba722571404b18bf45d5dad5cc780cb72d` |
| [projective-countable-cover.md](notes/projective-countable-cover.md) | `98a748c1debcc5b268d6af7a5901fd8e3619e612655d0042c32c2d0c3fe1b8b2` |
| [projectivity-papers/anonymous-cardinals-dec14.md](notes/projectivity-papers/anonymous-cardinals-dec14.md) | `301bf07f460ef3c5c5019186b97a2f871403a03fc03c6056620b257948f017b3` |
| [projectivity-papers/anonymous-ccc-dec14.md](notes/projectivity-papers/anonymous-ccc-dec14.md) | `74aad1efd47d68661f988d09d279883372d41de181d4d2c5d3d4d72b9db96431` |
| [projectivity-papers/anonymous-paper/anonymous-rows.tex](notes/projectivity-papers/anonymous-paper/anonymous-rows.tex) | `508d34fcfd9eb92fbd70b89697c3329ed3107051458ffecef5ff16026db06957` |
| [projectivity-papers/anonymous-paper/anonymous-tail.tex](notes/projectivity-papers/anonymous-paper/anonymous-tail.tex) | `c2b9fe3ad4f96ed49a77f3095a31914f33f430805e12a4038c0f9cde06d68a12` |
| [projectivity-papers/anonymous-paper/anonymous-transfer.tex](notes/projectivity-papers/anonymous-paper/anonymous-transfer.tex) | `9287e238d1d516984f51b0c64c63d2836f253a999608d87864c68937014c418a` |
| [projectivity-papers/anonymous-paper/main.tex](notes/projectivity-papers/anonymous-paper/main.tex) | `5ef63d7d0e000c8df061a68f328e35595e864d10b00c3bfbb24a4098469d80a8` |
| [projectivity-papers/anonymous-reduction-dec14.md](notes/projectivity-papers/anonymous-reduction-dec14.md) | `e1957af85e1cf98638212415c4efd7c46c0d1815c7159defe7d861800e99fb8f` |
| [projectivity-papers/anonymous-sigma4-paper/anonymous-rows.tex](notes/projectivity-papers/anonymous-sigma4-paper/anonymous-rows.tex) | `4773fe925fdd0f543c48a8eb2343d57ea721734762fd7047eb9b334ef68c582f` |
| [projectivity-papers/anonymous-sigma4-paper/anonymous-sigmafour.tex](notes/projectivity-papers/anonymous-sigma4-paper/anonymous-sigmafour.tex) | `b84e47eab7baa417b98c848ced3110a13885f9bbd5d6ec3ab2c2236cac780744` |
| [projectivity-papers/anonymous-sigma4-paper/anonymous-tail.tex](notes/projectivity-papers/anonymous-sigma4-paper/anonymous-tail.tex) | `c2b9fe3ad4f96ed49a77f3095a31914f33f430805e12a4038c0f9cde06d68a12` |
| [projectivity-papers/anonymous-sigma4-paper/anonymous-transfer.tex](notes/projectivity-papers/anonymous-sigma4-paper/anonymous-transfer.tex) | `31857de1614964ecccdd4ff747696a85186966fb1e055e977929dc82a8617060` |
| [projectivity-papers/anonymous-sigma4-paper/anonymous-verification.tex](notes/projectivity-papers/anonymous-sigma4-paper/anonymous-verification.tex) | `81a0f54c2568dd2aa10cae38aca197ba58fc16dc0ac2244a395071c2881f7446` |
| [projectivity-papers/anonymous-sigma4-paper/main.tex](notes/projectivity-papers/anonymous-sigma4-paper/main.tex) | `b64e08e17e3ffb5bbe81e55edfcdd5f40b8a26df1dce7e2807a48b8664b3bbe7` |
| [projectivity-papers/anonymous-tail-dec14.md](notes/projectivity-papers/anonymous-tail-dec14.md) | `1977c67bf3af44470b7a2aa09f064785bf0ae1a18023e1430ea30cb5abb2ca9d` |
| [projectivity-papers/anonymous-terminal-audit-dec14.md](notes/projectivity-papers/anonymous-terminal-audit-dec14.md) | `66774b7948a670361a6bd94f7f5f4db5b3266c969de13e2ab9ec42ddec5b10e4` |
| [projectivity-papers/anonymous-tower-dec14.md](notes/projectivity-papers/anonymous-tower-dec14.md) | `c5c3bfad60340ac3f6d37f105ec4f27755a6bf4a90401e27bdb2040652e0fdaa` |
| [projectivity-papers/binary-equality-dec14.md](notes/projectivity-papers/binary-equality-dec14.md) | `2253ec849f9796a9a619edce70e941f9c085d16e36ba6d0e72a93d208f689fc4` |
| [projectivity-papers/binary-polarity-dec14.md](notes/projectivity-papers/binary-polarity-dec14.md) | `c728a52d995ec402bb8b39cdac9344442d9c7a245ed48380513086c0ad6bd83a` |
| [projectivity-papers/bounded-tests-dec14.md](notes/projectivity-papers/bounded-tests-dec14.md) | `aa47ac21300b44602d42485f665d69912b9d6cfb1a96362a09d656250ed4fcd7` |
| [projectivity-papers/causal-cutoffs-dec14.md](notes/projectivity-papers/causal-cutoffs-dec14.md) | `a6968ca73adf064823f38b3c94381fc23c7dba2f812f166406e562cd75a159d9` |
| [projectivity-papers/central-lifts-dec14.md](notes/projectivity-papers/central-lifts-dec14.md) | `27ebd6b6112b0aa14992e28f16a440ecab49870c8394b3b22b2d7ae2fdead6b9` |
| [projectivity-papers/class-continuum-dec14.md](notes/projectivity-papers/class-continuum-dec14.md) | `37599c2f6ca5b0d183baae87d5a6fc634bef8a701a2f0b99b964be0cb912aed4` |
| [projectivity-papers/clean-nice-dec14.md](notes/projectivity-papers/clean-nice-dec14.md) | `5a6c62b13767a76a157185a2711fd00889e62cc074df89595eb863d76f000ebf` |
| [projectivity-papers/cofinal-lifts-dec14.md](notes/projectivity-papers/cofinal-lifts-dec14.md) | `e9a7ca2f84a8a2ecc5253440ada76ac071fbccb6317d1fbac37efd752008a733` |
| [projectivity-papers/collapse-reduction-dec14.md](notes/projectivity-papers/collapse-reduction-dec14.md) | `8281796b0fdd89a2cc592b1c9b22b0ed606019700b249184e019b1e526485994` |
| [projectivity-papers/cross-prime-dec14.md](notes/projectivity-papers/cross-prime-dec14.md) | `17daa460eb2f16e08d921023db1b6653d20dd019c369864bae3a7726d7c380bb` |
| [projectivity-papers/cut-columns-dec14.md](notes/projectivity-papers/cut-columns-dec14.md) | `bc4949109eabc5432e3ccdaea177491e8996600d31d6e87c09bfcf19e02a1a39` |
| [projectivity-papers/dc-ell-inner-ultrafilter-dec14.md](notes/projectivity-papers/dc-ell-inner-ultrafilter-dec14.md) | `5612d362206cdac322f3f74b8cf7a79407404e948c968dc9d4167a6aa6c3fd2f` |
| [projectivity-papers/dc-ell-ordinal-structure-dec14.md](notes/projectivity-papers/dc-ell-ordinal-structure-dec14.md) | `ce6fb05020d90816da99ad99742df9e52cad42044dfbe916a519aae1f51ebdbb` |
| [projectivity-papers/dc-ell-real-free-dec14.md](notes/projectivity-papers/dc-ell-real-free-dec14.md) | `2984e531eda81e70c0c61e07fb21dbcc27d5ff3a36d370adc1f4c1da37306a4f` |
| [projectivity-papers/dc-ell-spectrum-dec14.md](notes/projectivity-papers/dc-ell-spectrum-dec14.md) | `a787694dfd7ba62f11d6b56b26c0d342f0c9f7e7227a25b8597d52ff382373aa` |
| [projectivity-papers/dc-ell-successors-dec14.md](notes/projectivity-papers/dc-ell-successors-dec14.md) | `bf1b4380cab296867489b7bb1376c8c35161560f148267f3be6f41b1fef7ee62` |
| [projectivity-papers/dc-finite-types-lower-dec14.md](notes/projectivity-papers/dc-finite-types-lower-dec14.md) | `213fc1fda0dd56d998c17470d0e1129b2019a08ab09ee1a8a8c9e9350bf300d4` |
| [projectivity-papers/dc-finite-types-strong-dec14.md](notes/projectivity-papers/dc-finite-types-strong-dec14.md) | `1d221c0b333e9d46164febed21e21f4cb34101e2ea554280edb10213eb69e91d` |
| [projectivity-papers/dc-real-sharp-matrix-dec14.md](notes/projectivity-papers/dc-real-sharp-matrix-dec14.md) | `863d010556242a0645fa3ef7ce33dab622a4939ea6241fac157fe1280654e5d4` |
| [projectivity-papers/dc-u2-lower-dec14.md](notes/projectivity-papers/dc-u2-lower-dec14.md) | `9f00b5cb17648ff294542c14b7aa4303c117f6ff969176264b93762c271276fb` |
| [projectivity-papers/dc-u3-lower-dec14.md](notes/projectivity-papers/dc-u3-lower-dec14.md) | `eda17ba76182d51cfbfbfea5d32b44c5e4cdce38b0df72fbdcfba08a9128de4b` |
| [projectivity-papers/dc-u4-omega1-high-dec14.md](notes/projectivity-papers/dc-u4-omega1-high-dec14.md) | `1e76f470cf014788aa92c496488832517b1cb6ddd1b8d10c6ea16da780f70a30` |
| [projectivity-papers/disjoint-supports-dec14.md](notes/projectivity-papers/disjoint-supports-dec14.md) | `4a5bbdf2e5d6a19b3a6ee42ba1c841ebbacf1302905c1f259714e045ba66ed8c` |
| [projectivity-papers/dual-fibers-dec14.md](notes/projectivity-papers/dual-fibers-dec14.md) | `9534a298b33a6cb43adba381746ae7eed88f25d2d4ff0a23ee24b425fb6b750a` |
| [projectivity-papers/dual-minimization-dec14.md](notes/projectivity-papers/dual-minimization-dec14.md) | `80143f209bbd1638d9936f5655f8acefa253419a7b40ad66b31df4ac069556e1` |
| [projectivity-papers/finite-petals-dec14.md](notes/projectivity-papers/finite-petals-dec14.md) | `6e0031646038967c625cb193dd3da90de8270688e2e783be84958633ded26420` |
| [projectivity-papers/finite-thresholds/binary.tex](notes/projectivity-papers/finite-thresholds/binary.tex) | `370aad03b6d80ae9bcc9bbb0f8debe69bf5be98f564b7b02445fbc04938f5a8b` |
| [projectivity-papers/finite-thresholds/higher-matrix.tex](notes/projectivity-papers/finite-thresholds/higher-matrix.tex) | `860ffa1162a8c0d5295312c807e619cd83ade222eb6dbff9b57253051037bffc` |
| [projectivity-papers/finite-thresholds/higher.tex](notes/projectivity-papers/finite-thresholds/higher.tex) | `b70b905ad26506f3570dbaf92f309ffe25024e301803ede6651e76e38f34d945` |
| [projectivity-papers/finite-thresholds/main.tex](notes/projectivity-papers/finite-thresholds/main.tex) | `579f3a518f76185dcc9ee5f5e9c0a3eaba645e1a924012bec1d218bb4bb24534` |
| [projectivity-papers/finite-thresholds/matrix.tex](notes/projectivity-papers/finite-thresholds/matrix.tex) | `8da1f4e78e92b51a9f2361de597b58cdad701b806af26239144171866311bb7d` |
| [projectivity-papers/finite-thresholds/real-case-bib.tex](notes/projectivity-papers/finite-thresholds/real-case-bib.tex) | `f6506dd27d0d2bacb50a48eba122cf208680bd21df0fae7fdb24203ed1958eb1` |
| [projectivity-papers/finite-thresholds/real-case.tex](notes/projectivity-papers/finite-thresholds/real-case.tex) | `69c7f0027620d33b8c0b904e04630913596a20f127b65592496fd02262901785` |
| [projectivity-papers/finite-thresholds/upper.tex](notes/projectivity-papers/finite-thresholds/upper.tex) | `798042449a0631d69d0375cb4059d3d62c1e83f08745247ec4c75fe7e0e8f4ea` |
| [projectivity-papers/higher-binary-dec14.md](notes/projectivity-papers/higher-binary-dec14.md) | `8b88d132e2ab057ac7fed8ebf5ec8792b81198e8af0c19f2028d33d617433cb8` |
| [projectivity-papers/indiscernibles-dec14.md](notes/projectivity-papers/indiscernibles-dec14.md) | `7dc52feb71560470151c7f35595d2d5db11b4a6c0f6962808be3c882d64be3ee` |
| [projectivity-papers/integer-cut-dec14.md](notes/projectivity-papers/integer-cut-dec14.md) | `2e64b251329c6024d4a5b8f8d2b8b2c79f30d3af77f0a6cb336705803be8d195` |
| [projectivity-papers/ladder-payload-dec14.md](notes/projectivity-papers/ladder-payload-dec14.md) | `efd5e67a96cea8658fde4c5077f9e4491f87b2d705be174e49dc5eb936856731` |
| [projectivity-papers/lagged-approximation-dec14.md](notes/projectivity-papers/lagged-approximation-dec14.md) | `51f58c24fcd87c89d69df30fc4e85ec054e120a63d7556b6fd9d06438fd0f4b4` |
| [projectivity-papers/laver-sacks-dec14.md](notes/projectivity-papers/laver-sacks-dec14.md) | `1b3c477c59d2d183a89af699288a23800f9554b943db75717f44ed756f1cfb78` |
| [projectivity-papers/laver-tower-dec14.md](notes/projectivity-papers/laver-tower-dec14.md) | `5b00b8299d184a3393794b4d677e4af373b0bdbcbea9c73336d648e0dd8c212b` |
| [projectivity-papers/lower-dec14.md](notes/projectivity-papers/lower-dec14.md) | `b99b196d6bd62413f37e7f8ae9497a80ad055ca4836c00658858988d777e7f36` |
| [projectivity-papers/luzin-matrix-dec14.md](notes/projectivity-papers/luzin-matrix-dec14.md) | `1608df9655ed4f58398e0a8ee77bf938312b1ef1802223e0601a688a17e21364` |
| [projectivity-papers/marker-canonization-dec14.md](notes/projectivity-papers/marker-canonization-dec14.md) | `f1c7431443cdd37508d25b0a550075514e1d60728144880955527f7a446085ed` |
| [projectivity-papers/mixed-high-comparison-dec14.md](notes/projectivity-papers/mixed-high-comparison-dec14.md) | `20f2c8949f84a593d47ab546515e277842f2328ebfc90ab396bc7ae014342690` |
| [projectivity-papers/mixed-limit-fusion-dec15.md](notes/projectivity-papers/mixed-limit-fusion-dec15.md) | `fe47ff490964a2d2707d478ed413dc0aaf70eb5768215ceafacdd5d4c9e547b2` |
| [projectivity-papers/mixed-limits-interface-dec15.md](notes/projectivity-papers/mixed-limits-interface-dec15.md) | `aa00360f884d23e35b94cc51eba3544cf1caa8ad078abd03561822921b3cef75` |
| [projectivity-papers/mixed-ordinal-profiles-dec14.md](notes/projectivity-papers/mixed-ordinal-profiles-dec14.md) | `109c2d455e98643cc77ee8fd91948309e683f6fadf305e7bca6298f0b1eac7d0` |
| [projectivity-papers/mixed-real-fusion-dec14.md](notes/projectivity-papers/mixed-real-fusion-dec14.md) | `2db2308eac807d82426b405ef26e28b9b0697b1b79be1045e085672d8796f93f` |
| [projectivity-papers/mixed-runs-dec14.md](notes/projectivity-papers/mixed-runs-dec14.md) | `0df9c308bc737d7b35db661c79d708350c1987c15dd284ae00facdcb3f02b43e` |
| [projectivity-papers/mixed-same-ordinals-dec14.md](notes/projectivity-papers/mixed-same-ordinals-dec14.md) | `6a8955944e9629f75a3f17b9542844c08c454fb6dca34735a78762933302786d` |
| [projectivity-papers/mixed-specialization-dec14.md](notes/projectivity-papers/mixed-specialization-dec14.md) | `88319f64b1babe5a9e5674c415297633c618efa07d4071ebcece3846e853ff30` |
| [projectivity-papers/motion-counting-dec14.md](notes/projectivity-papers/motion-counting-dec14.md) | `2298b546e3094f5ecdd2ea713b339395d10c91ba01bf438e4e648926c43a3ca8` |
| [projectivity-papers/nonsplitting-limits-dec14.md](notes/projectivity-papers/nonsplitting-limits-dec14.md) | `8db1c46b4bcecc7a1ffa061780249ffa599af18223ddccb9e3014ec338ca2719` |
| [projectivity-papers/ordered-rows-dec14.md](notes/projectivity-papers/ordered-rows-dec14.md) | `8757f86329fef653e91145ac077d3de07fadcf3877acd57856aeec776cf10f00` |
| [projectivity-papers/ordinal-analytic-descent-dec14.md](notes/projectivity-papers/ordinal-analytic-descent-dec14.md) | `1084ed279ad2de7107d2336a168075299476ee0e5a45f671da6834eebd2efd81` |
| [projectivity-papers/outer-fusion-dec14.md](notes/projectivity-papers/outer-fusion-dec14.md) | `28178e25ddf22fc2efceac06d7cd1a87349d8403d83e6fcd7f0746597fa05494` |
| [projectivity-papers/paired-cohomology-dec14.md](notes/projectivity-papers/paired-cohomology-dec14.md) | `ff7f797fe56dbf31b74f9bd2618b28a036455e842e9cdbdd5f33d99c8066391d` |
| [projectivity-papers/paired-finite-groups-dec14.md](notes/projectivity-papers/paired-finite-groups-dec14.md) | `8b66bd9ec775ea93466428beefceb5c6d75d2addf03487dc0b3d9a4092e52ab3` |
| [projectivity-papers/paired-prime-tower-dec14.md](notes/projectivity-papers/paired-prime-tower-dec14.md) | `56d07b2cbfbaceb3bb19853c6b27f7c791a030c0089a0081ed87efaa166527bd` |
| [projectivity-papers/parity-criterion-dec14.md](notes/projectivity-papers/parity-criterion-dec14.md) | `5ce40f16221e17ec9c571851e5b9429743f3efe220fd7f3c5238dd0bee3b02f1` |
| [projectivity-papers/patterns-dec14.md](notes/projectivity-papers/patterns-dec14.md) | `9ebba33eebbeaf7c87298fc2afd3227d6fb9137945be6f9af789ed753779d646` |
| [projectivity-papers/perfect-coding-dec14.md](notes/projectivity-papers/perfect-coding-dec14.md) | `930a0a56b571669b1e3907a42eb9cf8b7a99f1f4123542b0fc12249bf9147015` |
| [projectivity-papers/power-base-choice-dec14.md](notes/projectivity-papers/power-base-choice-dec14.md) | `6f4a014b0e08a017253f6b3c67588bbeed019d592fb323dd9780e8df6ee2c61d` |
| [projectivity-papers/prime-matet-dec14.md](notes/projectivity-papers/prime-matet-dec14.md) | `4e31f240efb02617bb4bdbefc5af0918071680f2cc7ed650cea076803bee49e3` |
| [projectivity-papers/prime-spectrum-dec14.md](notes/projectivity-papers/prime-spectrum-dec14.md) | `7e9462f776f9066411383c6b93300e1ad4b81a9eb4eb3a672283004176a1578f` |
| [projectivity-papers/primitive-test-dec14.md](notes/projectivity-papers/primitive-test-dec14.md) | `f97e1a26f9d8d71c5b3a620a63d64cc25eda657ee59fecafe5f48d8a3f7f9e4c` |
| [projectivity-papers/profile-dichotomy-dec14.md](notes/projectivity-papers/profile-dichotomy-dec14.md) | `0a4dd0b413e806c5332826d8cf4480abbea7049ce480d8fb3cf07a7812ec7d8a` |
| [projectivity-papers/profinite-block-dec14.md](notes/projectivity-papers/profinite-block-dec14.md) | `e360b0424b900a26ef3069ce75d3c41d810be5d4a8b105ac1da71fd09207db88` |
| [projectivity-papers/projective-capture-dec14.md](notes/projectivity-papers/projective-capture-dec14.md) | `51840506953a264a69a784b9087d4f8b6739a47129296ae9fb7b5f8b9fa5f797` |
| [projectivity-papers/projective-delay-dec14.md](notes/projectivity-papers/projective-delay-dec14.md) | `4a1c557425b2a00cd67dad130ed4f8f3bcdd799ab9752a8b3b2fa23cc2c3377d` |
| [projectivity-papers/projective-markers-dec14.md](notes/projectivity-papers/projective-markers-dec14.md) | `fcc70e74b621ee7b696ceecf338d25114555ad2ada5c98f4b330803b12c40491` |
| [projectivity-papers/prufer-obstruction-dec14.md](notes/projectivity-papers/prufer-obstruction-dec14.md) | `553c7ba2a255ac25a02c4ab8b63e1f274a548fc33d4d86d4fb718c5fc2dde0fd` |
| [projectivity-papers/reaping-tower-dec14.md](notes/projectivity-papers/reaping-tower-dec14.md) | `4c6022d3209aadefce72c0c8f6bd2f9e0127140be04255b8d95363c9eba829ed` |
| [projectivity-papers/relative-permutations-dec14.md](notes/projectivity-papers/relative-permutations-dec14.md) | `c5ad011aca9167b3b2d2cba94febdc94f9b4d84a7f17ae56aca2cd8cc6223b22` |
| [projectivity-papers/restriction-ideal-dec14.md](notes/projectivity-papers/restriction-ideal-dec14.md) | `6df8f153ea9204cacc82564cc1954fa2b96c8c13a7f746e9bbd5bd18147192cd` |
| [projectivity-papers/row-reduction-dec14.md](notes/projectivity-papers/row-reduction-dec14.md) | `c5e81d33b232b28a4781c6fa4da00c226981428d3c464b0516e33c2e309c5850` |
| [projectivity-papers/sigma4-clock-audit-dec14.md](notes/projectivity-papers/sigma4-clock-audit-dec14.md) | `2b52f2bdc328bdcc8967de93eb22474b6d5b51d345fe6355bf5da1815f4e78fa` |
| [projectivity-papers/sigma4-clock-dec14.md](notes/projectivity-papers/sigma4-clock-dec14.md) | `658f20ed8c6cae54f11aee30b6767fad844b9160ae461bf3a8fbdc0fd23b47ac` |
| [projectivity-papers/singular-chart-obstruction-dec14.md](notes/projectivity-papers/singular-chart-obstruction-dec14.md) | `dc5e09f73af4ed506ca4539c33b42216b7f1dbefa63ccd7350bb0797e4bc0f7c` |
| [projectivity-papers/slalom-avoidance-dec14.md](notes/projectivity-papers/slalom-avoidance-dec14.md) | `27732d753b16363fbf453e8df19bc8c79b82aa839f3310d4b51567a9d317fdbb` |
| [projectivity-papers/small-world-markers-dec14.md](notes/projectivity-papers/small-world-markers-dec14.md) | `67b26714c7c4438ad6aead2436a36d149296a9ed29dc3fa05305b289b7e043e0` |
| [projectivity-papers/smooth-layers-dec14.md](notes/projectivity-papers/smooth-layers-dec14.md) | `d8e828370df48e22f52ff7296d4c197a131e57d1136b38fd2223ed9040b2bb82` |
| [projectivity-papers/sparse-wreath-dec14.md](notes/projectivity-papers/sparse-wreath-dec14.md) | `1b1166ba684ed72f60f4b6691c81f900ffc45f46b3545436344c03d452034094` |
| [projectivity-papers/splitting-dec14.md](notes/projectivity-papers/splitting-dec14.md) | `6fdb28a63dde17f77c00850d88fd2c7985089fe1d5509fbe184ad3a05f53cc42` |
| [projectivity-papers/stationary-dec14.md](notes/projectivity-papers/stationary-dec14.md) | `64a13e2330902934f5c1ddb00010bd71d62dcc76bc459d962194de109767658e` |
| [projectivity-papers/sunflower-canonization-dec14.md](notes/projectivity-papers/sunflower-canonization-dec14.md) | `6d97d4f9fa294bf4f29128e46a9408faa7fa59bc00c1b4379f18339d01419bf3` |
| [projectivity-papers/svc-analytic-locality-dec14.md](notes/projectivity-papers/svc-analytic-locality-dec14.md) | `7f67f57ed8033809461fc834b13426c8352d3c0f2d792042a906aa5532d9f816` |
| [projectivity-papers/symmetric-grid-dec14.md](notes/projectivity-papers/symmetric-grid-dec14.md) | `cc5d1d3c93aae488a50e20b55d007c3623ffc3b4ffb16a9040d32d9aa6c1b3a0` |
| [projectivity-papers/synchronized-coding-dec14.md](notes/projectivity-papers/synchronized-coding-dec14.md) | `af85b45bb60f240e0a55d2d04b6d3ace7c9c50a4db2f51944191c0ed9b80a233` |
| [projectivity-papers/synchronized-matet-dec14.md](notes/projectivity-papers/synchronized-matet-dec14.md) | `fba486a9bc5f8a1b72c73cae70564facad7459bd5f2e1b5bdf3258a21072906b` |
| [projectivity-papers/synchronized-tower-dec14.md](notes/projectivity-papers/synchronized-tower-dec14.md) | `b512073e3fea9895b7e907f1bd9cc924dbf87fb5d14c64d627c9cab16da722da` |
| [projectivity-papers/terminal-blocks-dec14.md](notes/projectivity-papers/terminal-blocks-dec14.md) | `ef59cf1e68a86d8d939cc0f396ca583e1a1727229facb770a2290f1fc806bd7b` |
| [projectivity-papers/torsors-dec14.md](notes/projectivity-papers/torsors-dec14.md) | `389660ade60c2a0cda10b1931bbf23b614a5acf0c71ed408017965e2223859de` |
| [projectivity-papers/twin-extension-dec14.md](notes/projectivity-papers/twin-extension-dec14.md) | `959fa8b2de400b2e9e19aff6d352dbbd1cb5e13efc14f68bf57908aa8bf61b21` |
| [projectivity-papers/u3-dc-density-dec14.md](notes/projectivity-papers/u3-dc-density-dec14.md) | `f74d92ed28b1598281588d62451b2f6eb6ad6f5447fd2cdeeea18c77aa3fa91f` |
| [projectivity-papers/u4-analytic-base-dec14.md](notes/projectivity-papers/u4-analytic-base-dec14.md) | `164ac6254bcec3b2c249ae179aa2c6dad892ecdd60b7e24ce876719a19c0280e` |
| [projectivity-papers/u4-analytic-lift-dec14.md](notes/projectivity-papers/u4-analytic-lift-dec14.md) | `e35be03ac8ca19950f9aa2258b6fa7f226a3d8ccdde2c0eae6f8d4684194c8af` |
| [projectivity-papers/u4-dc-fixed-dec14.md](notes/projectivity-papers/u4-dc-fixed-dec14.md) | `d3920b5d9bd61576f97583a3588d64f35558742ea956ed98f7a8d6d210c07625` |
| [projectivity-papers/u4-dc-prefix-dec14.md](notes/projectivity-papers/u4-dc-prefix-dec14.md) | `56eda4453de792b157db2e55e00e192763b34792ee97fb1353970cc3b759820a` |
| [projectivity-papers/u4-dc-rank-dec14.md](notes/projectivity-papers/u4-dc-rank-dec14.md) | `bf00343fe0a0979a9fd0bdd96f7ffcd444ec7fd5ece20e7625bdba267748f00d` |
| [projectivity-papers/u4-lift-audit-dec14.md](notes/projectivity-papers/u4-lift-audit-dec14.md) | `6e4edaec96054ecfc1cbafcd3d17442137bbe5527e787e86ad69eb52d98977af` |
| [projectivity-papers/u4-power-base-dec14.md](notes/projectivity-papers/u4-power-base-dec14.md) | `b0d364b4c8639e243495ad692e74a593a3ef3c2d265ce55240a10fe49fadfbeb` |
| [projectivity-papers/u4-power-choice-dec14.md](notes/projectivity-papers/u4-power-choice-dec14.md) | `fcce8180ec96a4395ebe8d3e399b506844c51ab22130323d7132abea1dc393ba` |
| [projectivity-papers/u4-structural-dec14.md](notes/projectivity-papers/u4-structural-dec14.md) | `037228ba2df3be8a072e0e2968788e49b905fba0c9364ea1f6f2dc59185bd878` |
| [projectivity-papers/ultrafilter-levels.tex](notes/projectivity-papers/ultrafilter-levels.tex) | `3eaefc3459d28acfb1e108e9b2900044776be7c0dac995f5b61bac724b06c191` |
| [projectivity-papers/ultrafilter-separation.tex](notes/projectivity-papers/ultrafilter-separation.tex) | `5629ef7dae7b36fa4695b57eafb4ba1afa3ffd5ab6d5ac3f5b5799ab192a0629` |
| [projectivity-papers/unrestricted-finite-types-dec16.tex](notes/projectivity-papers/unrestricted-finite-types-dec16.tex) | `d07409ec01f6fea77c5c31555c8159073f2e6c25f2f2f087b0b37615ef10f160` |
| [projectivity-papers/upper-dec14.md](notes/projectivity-papers/upper-dec14.md) | `7053b69cb3e1f4c6eb6160e0c54fcf33de79943dae25979d442e050252cf7ccd` |
| [projectivity-papers/vopenka-colors-dec14.md](notes/projectivity-papers/vopenka-colors-dec14.md) | `b0caaa25dac1c63aca6a526f9790cb867a9d0cc083d8e36218f3d1927d29d29e` |
| [ultrafilter-finite-ranks.md](notes/ultrafilter-finite-ranks.md) | `0949f0d5ddca66c5da08dbbc9174a3c664cfb902d7cf5a045dbacb40a9f149c7` |

</details>
