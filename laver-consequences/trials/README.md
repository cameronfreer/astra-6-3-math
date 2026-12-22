# A standard trial length from an embedding proof

Suppose a proof in B. Hu’s embedding theory establishes that every input has a tuple of witnesses for a bounded arithmetic test. [`teTupleStandard`](TupleStandard.lean#L78) gives a **positive standard integer** $n$ for which **PA proves** that every length-$n$ trial admitting an input has witnesses below its table level. The bound applies to each component separately. This step requires no LT.

This is [Theorem 13](../manuscript/laver-consequences.pdf#page=13) after passage to the embedding theory. A proof in PA of the existence of a suitable length would by itself allow a nonstandard length in a nonstandard model. Here the integer is chosen outside PA and occurs as a numeral in the proved sentence.

## Statements

* The [input](TupleStandard.lean#L14) is a proof code accepted by `B.Prf (.te B.embedding)` for Hu’s translation of $\forall x\,\exists\vec y\,p(x,\vec y)$. A [witness block](WitnessBlock.lean#L10) uses one constructor per existential and ends with a bounded matrix in arithmetic with exponentiation. For example, two successive `witness` constructors applied to `matrix p` bind the last two arguments. In $p$ the slots are the second witness, the first witness and the input, in that order.
* The [output](WitnessBlock.lean#L80) universally closes Hu’s 33 trial slots. For each trial of length $n$ at level $s$ and each admitted $x$, it asserts $\exists\vec y<s\ p(x,\vec y)$. [`noBadAt`](WitnessBlock.lean#L85) verifies this reading in every PA model. [`teStandard`](EmbeddingFailure.lean#L30) gives the direct single-witness version. These are existence and derivability theorems. The supplement does not run a proof search for a particular input theorem.
* For one witness, [`teTail`](EmbeddingFailure.lean#L36) additionally assumes LT, the unboundedness of first-row periods in the ordinary natural numbers. It gives a standard $c$ for which PA proves the [comparison](Finite.lean#L56) below. [`teExclusion`](EmbeddingFailure.lean#L43) keeps a prescribed $c$ if the comparison is true in the ordinary natural numbers. Write $T(k,t)$ for the assertion that $t$ is positive and the first row of the Laver table of order $t$ has period at least $2^k$.

$$
\forall k\ge c\ \forall t\ \bigl(T(k,t)\to
  \forall x\le k\ \exists y\ (y+1<t\land p(x,y))\bigr).
$$

## Where the uniformity comes from

1. [Uniform](Uniform.lean) proves that a positive standard certificate exists exactly when every trial of nonstandard length succeeds. Shortening a trial preserves the input and level. In the other direction a [free ultrafilter](Free.lean) and [Łoś’s theorem](Product.lean) combine a family of failures into one nonstandard failure.
2. [Capture](Capture.lean) keeps the offending input fixed. Overspill pays for a single nonstandard diagram using Hu’s scoring machinery. On ordinary names, the prescribed witness for failure of a universal formula again has an ordinary name. This gives the [truth lemma](TraceWorld.lean), the shift and three elementary segments.
3. [MoveWorld](MoveWorld.lean) and [InnerMotion](InnerMotion.lean) preserve the shift and its coded graph through Hu’s extensional quotient and the internally well-founded part. The resulting [ZF model](TraceZF.lean) may be externally ill-founded. For [replacement](SegmentZF.lean), an elementary segment contains each unique output on old inputs. Separate the range on that segment.
4. [InnerNumbers](InnerNumbers.lean) embeds the model’s naturals in the PA model, preserving order, zero and successor. Its image contains the offending input and stays below a common bound on which no witness exists. The image need not be assumed initial.
5. [Plots](Plots.lean) reads the three stored operation graphs. [Iteration](Iteration.lean) proves closure under each operation by induction on a formula about the stored graph. The external labeling is unavailable as a separation parameter. [FiniteGraph](FiniteGraph.lean) restricts the graph to an internally finite interval and shows that any competing recursion agrees. [Calculations](Calculations.lean) identifies the results with Hu’s set-theoretic addition, multiplication and exponentiation.
6. [BoundedSearch](BoundedSearch.lean) finds a label witnessing any nonempty bounded definable search with labeled parameters and bound. For a failed universal use the negated formula. [ValueTransfer](ValueTransfer.lean) then proves agreement on every ordinary bounded formula. [countermodel](ArithmeticFailure.lean#L55) gives a model refuting the translated totality sentence.
7. [SegmentRanks](SegmentRanks.lean) supplies the reflection hypotheses of Hu’s rank identification theorem. Write the marked sets as $a=V_\alpha$, $b=V_\delta$ and $j(b)=V_\tau$. Since $a\in j(a)$, uniqueness of rank stages forces $j(\alpha)\ne\alpha$. The least moved ordinal $\kappa$ is at most $\alpha$. Thus $j^i(\kappa)\subseteq j^i(a)\in b$, so $j^i(\kappa)<\delta$ for each standard $i$. [CriticalOrbit](CriticalOrbit.lean#L64) constructs a set coding each finite orbit. Together with [internal elementarity](Widths.lean) at all internal widths, this gives [every standard embedding axiom](CriticalOrbit.lean#L92).
8. For a tuple use the auxiliary matrix $q(x,z)\equiv\exists\vec y<z+1\ p(x,\vec y)$. Given witnesses in the set model, [collect](TupleStandard.lean#L18) bounds their labels and the input label by their maximum. This covers even the empty block. Soundness now rules out failure for $q$. Since $z<s$ implies $z+1\le s$, [standard](WitnessBlock.lean#L101) yields the separate bounds by PA completeness. The [trial formulas](TrialSentence.lean) express the orbit of an arbitrary nonidentity row and the admission path.

## What remains for Theorem 13

The paper starts with the huge-cardinal scheme. Hu’s [toEmbeddings](https://github.com/Rogerhu12/laver-reflection/blob/90b46bfe40481994ea73a3d79de9dd3b9ff8423b/LTF/Transfer/Forward.lean) concludes provability using `LaverReflection.prfTE` for a sentence in the arithmetic translation graph. Our input uses the [B checker](https://github.com/Rogerhu12/laver-reflection/blob/90b46bfe40481994ea73a3d79de9dd3b9ff8423b/LTF/B/Predicate.lean). The remaining task is to connect the sentence encodings and proof predicates for the full quantified statement.

For one or two witnesses, Hu’s [compileOne and compileBoth](https://github.com/Rogerhu12/laver-reflection/blob/90b46bfe40481994ea73a3d79de9dd3b9ff8423b/LTF/GROWTH/Witness/Compile.lean) already accept proofs in the former format with a translation graph and substitution certificate. They produce a checked proof with a derived matrix code. To use this route, identify the resulting conclusion with the translation used here, then extend the argument to arbitrary finite blocks. A proof of the existence of a length *inside* PA alone would leave the standard-length issue open.

## Dependencies and replay

This development builds on [B. Hu’s Laver reflection formalization](https://github.com/Rogerhu12/laver-reflection/tree/90b46bfe40481994ea73a3d79de9dd3b9ff8423b), pinned at commit `90b46bfe40481994ea73a3d79de9dd3b9ff8423b` with Lean 4.34.1. Hu supplies the arithmetic evaluators, trial and scale definitions, small-trial construction, scoring, matching quotient, satisfaction tables, rank identification, critical graph lemmas and proof checker. [Capture](Capture.lean) adapts the proof in Hu’s GROWTH/Witness/Model and [Reading](Reading.lean) adapts GROWTH/Witness/Induction to a single sample. The local proofs use the original tests for the three operations and bounded witness search.

From this directory, with a local checkout containing the pinned commit, run

```sh
set -eu
log=$(mktemp)
bash check.sh /path/to/laver-reflection > "$log"
tail -n "$(wc -l < axioms.txt)" "$log" | diff -u axioms.txt -
```

[check.sh](check.sh) exports the pinned commit to a temporary directory. [focus.py](focus.py) limits that build to the dependencies used here. It replaces the exponent-zero proof by [direct verification at order one](GroundPeriod.lean), narrows an import and omits later proof-transfer applications in Room and Small/Complete. No proof is replaced by an assumption. The optional `FULL_HU=1` build retains those dependencies and has not been verified. [replay.sh](replay.sh) builds each local file in order with warnings as errors and checks for `sorryAx`. The [axiom report](axioms.txt) records the dependencies of selected theorems.
