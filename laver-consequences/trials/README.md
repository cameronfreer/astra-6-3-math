# From a ZF proof to a standard trial length

A proof that every input has a witness can imply a uniform bound on how far to search in a Laver table. The first step is to fix one ordinary integer that works in **every** model of PA. A PA proof that some length works can leave the length nonstandard in a nonstandard model.

This supplement proves that first step for a checked **ZF** proof in B. Hu’s calculus and one bounded arithmetic matrix with a single numerical witness. It also verifies a consequence for PA proofs of Laver comparisons. It addresses part of [Theorem 13](../manuscript/laver-consequences.pdf#page=13). The paper allows the much stronger huge-cardinal scheme and a tuple of witnesses.

## Statements

Let $p(x,y)$ be a bounded formula of arithmetic with exponentiation. Slot zero holds $y$ and slot one holds $x$. Write $T(k,t)$ for the assertion that $t$ is positive and the first row of the Laver table of order $t$ has period at least $2^k$.

* [zfCertificate](ArithmeticFailure.lean#L88) takes a proof code accepted by Hu’s ZF checker for the set-theoretic translation of $\forall x\,\exists y\,p(x,y)$. It yields a positive **standard** length $n$. In every PA model, every trial of length $n$ at level $s$ admitting $x$ supplies a $y<s$ satisfying $p(x,y)$. The [certificate](Exclusion.lean#L11) is semantic. This step uses no LT.
* [zfTail](ArithmeticFailure.lean#L93) additionally assumes LT, the unboundedness of first-row periods in the ordinary natural numbers. It yields some standard $c$ for which **PA proves** the sentence below.
* [zfExclusion](ArithmeticFailure.lean#L99) keeps a prescribed $c$ if the sentence is true in the ordinary natural numbers. Its hypotheses include the same ZF proof and LT.

$$
\forall k\ge c\ \forall t\ \bigl(T(k,t)\to
  \forall x\le k\ \exists y\ (y+1<t\land p(x,y))\bigr).
$$

The conclusion uses the actual [PA formula](Finite.lean#L56). There is no new independence claim. A witness coding an entire computation must itself fit below the bound.

## Where the uniformity comes from

1. [Uniform](Uniform.lean) proves that a positive standard certificate exists exactly when every trial of nonstandard length succeeds. Shortening a trial preserves the input and level. In the other direction a [free ultrafilter](Free.lean) and [Łoś’s theorem](Product.lean) combine a family of failures into one nonstandard failure.
2. [Capture](Capture.lean) keeps the offending input fixed. Overspill pays for a single nonstandard diagram using Hu’s scoring machinery. On ordinary names, the prescribed witness for failure of a universal formula again has an ordinary name. This gives the [truth lemma](TraceWorld.lean), the shift and three elementary segments.
3. [MoveWorld](MoveWorld.lean) and [InnerMotion](InnerMotion.lean) preserve the shift and its coded graph through Hu’s extensional quotient and the internally well-founded part. The resulting [ZF model](TraceZF.lean) may be externally ill-founded. For [replacement](SegmentZF.lean), an elementary segment contains each unique output on old inputs. Separate the range on that segment.
4. [InnerNumbers](InnerNumbers.lean) embeds the model’s naturals in the PA model, preserving order, zero and successor. Its image contains the offending input and stays below a common bound on which no witness exists. The image need not be assumed initial.
5. [Plots](Plots.lean) reads the three stored operation graphs. [Iteration](Iteration.lean) proves closure under each operation by induction on a formula about the stored graph. The external labeling is unavailable as a separation parameter. [FiniteGraph](FiniteGraph.lean) restricts the graph to an internally finite interval and shows that any competing recursion agrees. [Calculations](Calculations.lean) identifies the results with Hu’s set-theoretic addition, multiplication and exponentiation.
6. [BoundedSearch](BoundedSearch.lean) finds a label witnessing any nonempty bounded definable search with labeled parameters and bound. For a failed universal use the negated formula. [ValueTransfer](ValueTransfer.lean) then proves agreement on every ordinary bounded formula. [countermodel](ArithmeticFailure.lean#L55) gives a model refuting the translated totality sentence. ZF soundness excludes that failure.

## What remains for Theorem 13

The graph of the shift on the lower segment passes [Hu’s internal elementarity test](Widths.lean), including nonstandard widths and formula codes. [certificate](ArithmeticFailure.lean) therefore also applies to a totality statement valid in every ZF model with the specified [motion](MoveWorld.lean) satisfying that test. To use a proof in the full embedding theory we still need the rank stages, limit heights, first moved ordinal and finite critical orbit. The translation from the huge-cardinal theory, the tuple version and a PA proof code for the exact fixed-length trial assertion in the paper are outside this supplement.

## Dependencies and replay

This development builds on [B. Hu’s Laver reflection formalization](https://github.com/Rogerhu12/laver-reflection/tree/90b46bfe40481994ea73a3d79de9dd3b9ff8423b), pinned at commit `90b46bfe40481994ea73a3d79de9dd3b9ff8423b` with Lean 4.34.1. Hu supplies the arithmetic evaluators, trial and scale definitions, small-trial construction, scoring, matching quotient, satisfaction tables and proof checker. [Capture](Capture.lean) adapts the proof in Hu’s GROWTH/Witness/Model and [Reading](Reading.lean) adapts GROWTH/Witness/Induction to a single sample. The local proofs use the original tests for the three operations and bounded witness search.

From this directory, with a local checkout containing the pinned commit, run

```sh
set -eu
log=$(mktemp)
bash check.sh /path/to/laver-reflection > "$log"
tail -n "$(wc -l < axioms.txt)" "$log" | diff -u axioms.txt -
```

[check.sh](check.sh) exports the pinned commit to a temporary directory. [focus.py](focus.py) limits that build to the dependencies used here. It replaces the exponent-zero proof by [direct verification at order one](GroundPeriod.lean), narrows an import and omits later proof-transfer applications in Room and Small/Complete. No proof is replaced by an assumption. The optional `FULL_HU=1` build retains those dependencies and has not been verified. [replay.sh](replay.sh) builds each local file in order with warnings as errors and checks for `sorryAx`. The [axiom report](axioms.txt) records the dependencies of selected theorems.
