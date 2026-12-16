# Checks behind the Z₂ run

[Protocol](../ordinal-analysis-protocol/README.md) · [Completed run](ORDINAL-ANALYSIS.md) · [Paper](../manuscript/Z2.pdf) · [Evidence](COMPUTATIONS.md)

This is a worked application. The eight controls are tests of arguments. The finite examples can be rerun with Python. The proofs of uniformity are in the manuscript.

## A hard inference, followed all the way through

For the exact formulas and derivation use §8.2. The state is the checked table of §8.1 with the active vertex $b$, valuation, saved arguments and a reserve. The cut on $M(n)$ intervenes between the defining inference and the two consumers. It carries a token for the defined membership. Its two left copies can be used at different times.

Write $X$ for the current generated word and $X'$ for the result of one of the operations below. The bound is fixed before entry at $S_{\lambda+2}$, where $\lambda$ is the reserve colour of §6. Every line in the table gives $X'<X<S_{\lambda+2}$. The comparison uses the changed native path of Lemma 2.2. It applies even if the numerical position of the new endpoint equals that of the old one.

| Operation | Pivot and new active endpoint | Check at the endpoint |
|---|---|---|
| Allocate $N$ cells at grade $d>0$ | Last reserve point $a$, digit $N+1$, endpoint $b+N(b-a)$ | Remove $a$ from the reserve. The earlier new cells and the active position have grades at most $d-1$. For $N=0$ this still changes the word. |
| Invoke a closure of type $Q$ stored at $a$ | Pivot at its rank with digit one, keep through the first new head $b$ | The saved data precede $a$ and are inherited. The explicit arguments have smaller rank than $Q$. Use the saved reserve. |
| Open the token at $t$ for the declaration $m$ | $m<t<b$, pivot in row seven at $m$, digit one, endpoint $b+t-m$ | Copy the records from $[m,t)$ by adding $b-m$ to their positions and rename their references. The free parameters before $m$ stay fixed. The rank-five payload arrives by inheritance. The original caller at rank six is available using the crossing or the earlier prefix. |

1. Declare the set. Allocate its opening and packing closures with it, in that order. The first premise of the cut packs $d_n$. Identity delivers the resulting token to the saved second premise. Contraction gives two references to it.
2. Open the first. The saved $d_n$ is instantiated at the caller's original $Y$. Its two arguments are $L,K$. The use of $L$ packs the second token $w$, this time at $n+s$ for the number parameter $s$ in §8.2. The first continuation now has $i=s,w,q$.
3. Open the original token again, calling with $L_i,K'$. This use of $L_i$ mentions the preceding inputs. The next environment has $j=i,v=w,q'=q$. Specializing to $s=0$ does not identify the two continuations. The earlier parameters $P$ and $Q$ in the example may coincide.
4. Use the equality cut and transport on $v$. The ground values of $\operatorname{pred}(S(n+j))$ and $n+j$ agree. The third opening uses $w$, obtained from the first call. The side derivation may ignore the opened value.

For each argument evaluation, §8.2 gives the sequence of allocations and invocations. A concrete check on the position calculation is $m=3,t=6,b=9$. The copied interval has positions $9,10,11$, and the new active position is 12. A continuation at 8 is still usable there. Its image at 14 has been discarded. Renaming that caller or requiring direct access to the old payload from 9 would both be unjustified. The path test can be made to admit the entire finite prefix by the bounded-length tree of §8.2. The proof with arbitrary input is the invariant in §8.1 and the proof of Theorem 1.4.

## What pays for consistency

Let $T=Z_2$. Use $U$ for the numerical assertion called $N$ in the [general test](../ordinal-analysis-protocol/CONSISTENCY.md). The set assertion $A$ concerns all starts at the indicated seeds and all legal digit choices. The arrows below have different bases.

| Result | Base | Proof and check |
|---|---|---|
| $K\leftrightarrow\mathrm{Con}(T)$ | PRA | D.3–D.4. In a certificate for perpetual running the time variable stays free. A proof at a single time would be worthless. The reverse translation uses a printed proof at the one specified height. |
| $U\leftrightarrow$ machine totality reflection | PRA | D.1–D.2. Paying with extra height permits one initial budget for all the clocks. The opposite implication uses the fixed clock proofs, uniformly printed. |
| $U\leftrightarrow$ stability of $K$ under every true extra nonhalting equation | PRA | D.6. Keep the machine and input fixed as numerals while substituting at the offending time. Changing truth to provability in the extra premise would change this test. |
| $A\leftrightarrow J\leftrightarrow$ tree reflection | ACA₀ | §11 and E.6. $J$ asserts that infinite network play forces a reachable marked cycle. Line tables of starting width two already suffice. |
| $W_1\Rightarrow J$ | Classical KP with Infinity and an ordinal admitting no injection into $\omega$ | F.1. The set interpretation of ACA₀ and the numerical implication are detailed at the end of Appendix F. |
| $W_2\Rightarrow J$ | ACA₀ with the tree operations, recursion and choices of F.2 | Structural induction applies to the last tree label. For the formal top use the preceding tree cases. The selection at the stages is a separate commitment. |

Theorem D.5 tests the reverse implications. Over the respective bases, $U$ implies consistency even after adding a fixed true universal numerical sentence, and $A$ does so for a fixed true arithmetical sentence. Consequently $T+\mathrm{Con}(T)$ cannot prove $U$ if consistent, and $T+U$ cannot prove $A$ if consistent. Theorems G.2–G.4 distinguish fixed primitive recursive programs from ordinary total programs and then from programs with each fixed finite jump. No set of arithmetical consequences of $T+A$ can replace $A$ over $T$ if $T+A$ is consistent.

### Deletion

Reconstruct the proof of $J$ in this order. None of these steps calls a printer for $T$.

1. Compute the reachable letters and the maximum mark counts by the walk calculation in E.1. A safe active table projects every move to the coloured graph rule, with possible loss of edges.
2. In $W_1$ form the row tables on $\kappa+1$ by bounded separation and the recursion on certified records in F.1. At the upper endpoint use the ordinary recursion with $\kappa$ as an available point. Use the equations of §3, omitting its interpretation by codes in arithmetic.
3. Minimize tuples realizing positive finite diagrams. The named positions have numerical names. Choose the first unnamed point and the next named endpoint. Prepending diagrams fixes earlier named parameters. Restriction to the intermediate endpoint and induction on the row give the required copying relations across the gap.
4. Use the insertion calculation of §3 on arbitrary graph data. A complete graph with one extra row supplies all widths. Insert copies while pinning the earlier prefix. Strictly lower boundary rows provide the crossings. Drop the final point. The least attainable last label strictly decreases. Erasure and further truncation can only reduce the demands.

The alternative in F.2 uses a sequence of trees instead of a least unnameable position. It requires predicate-valued recursion and choices of realizing tuples for countably many patterns through a sequence of stages. Inductive formation of trees alone would leave that step open. [E07](COMPUTATIONS.md) checks a graph argument in Lean with the matrix and calculus sources absent from its build. It does not verify an interpretation of KP in Lean.

### Variation, failure and price

Allow every finite alphabet, every pair of plain and marked adjacency relations, all forward graphs, arbitrary starting width, and independent legal choices at every new pair. Include loops unreachable from a start. The proof works whenever the active part has no marked cycle. E.2 gives the converse, including an explicit repetition. The projection and section of E.3 give exact maxima. Enlarging the alphabet arbitrarily within this rule still cannot justify a consistent extension which proves $J$ and has the stated syntactic properties. Such a reduction would give an internal proof of its own consistency.

If the pivot row itself may cross, the two-vertex one-colour graph repeats at digit one. At budget $1+t$ the modified greedy rule remains complete with width $2+\sum_{i<t}i$. The row transfer in step 4 above supplies only strictly lower rows. The [identity example](identity.py) checks the width calculation for the changed rule. It makes no claim of an obstruction in the intended system.

The reason offered for $W_1$ is acceptance of a well-order exceeding the capacity of countably many finite descriptions, with elementary constructions on sets. It is possible to grant that premise without using any assumption about the correctness of comprehension. It is also reasonable to withhold it. Proposition F.3 proves that the premise already suffices for a separate set ω-model construction for $Z_2$. In contrast, ACA₀ with $J$ has a model in which there is no real coding even an ω-model of ACA₀. The latter observation concerns set existence. It establishes no equiconsistency or reduction of consistency strength.

## Negative controls applied

Each row applies one of the [general controls](../ordinal-analysis-protocol/CONTROLS.md) to a potentially invalid inference in this project.

| Control | What would fail | What was checked |
|---|---|---|
| 1. Proof sum | Exactness plus a label might amount to assigning a proof to its own block. | Erasing the proof check from that sum admits the unary path. The free rule and the network argument survive the deletion above. The sum over certificates in the higher comparison is explicitly the object of comparison. |
| 2. Disguised natural order | External identity need not give internal well-ordering. | Use literal cuts in §§3, 9 and C. The product tree in §9 handles the external guard separately. |
| 3. Two zero programs | A faster index can hide unprovable totality. | The failed computation of the given index supplies the legal challenge. The actual trace through the deadline is the readout in §10. |
| 4. Two leaves with one label | Strictly decreasing edges can merge siblings. | Lemma 4.3 separates the whole reply interval before the simulation. In E.5 on a line the two copy heads read the threshold. An erasure elsewhere may keep that value while failing the free replay. |
| 5. All bounded checks | Proof generation does not discharge universal reflection. | Separate proofs for every width and impossibility of their simultaneous assertion occur at exactly the claimed height in §17. |
| 6. Self-loop beside a terminating choice | A chosen strategy can avoid a cycle. | §18 specifies the permitted permutations. §20 treats all contextual steps of the translated system. The failure of greedy maximality at decreasing budgets in G.1 guards against conflating a prescribed play with all plays. |
| 7. No natural singleton choice | Pointwise inequalities ignore naturality. | §§25–28 use actual placements and finite diagrams with shared roots. §30 uses bad arguments to test the cost of the extension. |
| 8. Model as a premise | Inferring $J$ solely from soundness would defeat the independence claim. | F.1 proves graph termination before the model construction. Removing Proposition F.3 leaves the proof intact while concealing a cost, so the release includes both. |
