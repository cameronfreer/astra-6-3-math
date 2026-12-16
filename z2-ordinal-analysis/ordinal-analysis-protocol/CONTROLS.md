# Negative controls for the reviewer

Try to classify each example before reading the verdict. None is an additional hypothesis on the theory being studied. For the examples about incompleteness take $T$ consistent, effectively axiomatized, with the usual proof predicate and enough arithmetic for the second incompleteness theorem. For the first example assume also soundness for the indicated tree sentences and enough internal set theory for the Kleene–Brouwer argument.

## 1. The exact ordinal made from proofs

At position $p$ put the Kleene–Brouwer order of the tree in the conclusion if $p$ is a checked proof of $W_e$ in $T$, and a singleton otherwise. Give every block its own new greatest element and concatenate in increasing numerical order.

Every fixed finite sum is provably well-ordered by checking the finitely many cases and pasting in the proofs. Conversely every provably well-ordered presentation supplies a descending-list tree in some block. Its rank bounds the presented order. Below the new greatest element of block $p$, the projection $(p,u)\mapsto(p,u)$ gives an immediate embedding of the challenged tree order. The ordinal upper bound on the sum uses the lower bounds for its own finite initial sums, cofinal by construction.

**Expected verdict.** Exactness and some uniform reductions can pass. OA15 and the variation test in OA10 fail. Removing the proof test admits the endless unary tree. A finite alphabet encoding the checking machine does not change the result. Treating its transition table as arbitrary data admits a machine that accepts every proposed proof. The objection concerns the source of the strength, not computability of comparison.

## 2. A disguised copy of the natural numbers

Let $b(x)$ be the primitive recursive assertion that some contradiction proof has code at most $x$. Put the numbers with $b(x)$ false first in ordinary order and those with $b(x)$ true last in reverse order.

If $T$ is consistent the order is exactly the usual order externally. Internally a contradiction code $p$ gives the infinite descent $p,p+1,\ldots$. A proof in $T$ of well-ordering would yield a proof of its own consistency.

**Expected verdict.** An external equality of order types is valid here. Substitution of one presentation for the other inside $T$ fails. OA03 must disclose this difference. An attempted OA07 or OA13 using this substitution needs repair.

## 3. A function with two indices

One machine immediately returns zero. A second, on input $n$, returns zero if there is no contradiction proof through $n$, and loops otherwise. The two functions agree externally. A proof of totality of the second machine would give consistency.

**Expected verdict.** OA11 does not imply OA12. Compare the actual index in the theorem to the index of the readout routine.

## 4. A height map pretending to be an embedding

Give the root of a two-leaf tree label 1 and each leaf label 0. Both edges decrease and there is no order embedding by this map. On the other hand a rank argument for well-foundedness can be valid.

**Expected verdict.** Check strict decrease for OA05. Check the missing first difference separately in OA07. Reject an inference from descent alone to preservation of sibling order.

## 5. Proofs for all fixed pieces

For a theory able to verify bounded proof tests let $C_k$ assert absence of a contradiction proof through $k$. For consistent $T$ each fixed $C_k$ has a proof by finite calculation. Even a procedure that always constructs a proof, with an explosion branch in case a contradiction is found, need not give $T$ a proof of $\forall k\,C_k$.

**Expected verdict.** OA14 must separate the generator of proofs from the uniform theorem. Inspect every use of reflection that changes this quantifier order.

## 6. The unused redex

A reduction system has $a\to b$, $a\to a$, and no steps from $b$. Selecting the first rule always terminates. There is also a perpetual sequence.

**Expected verdict.** A valid strategic reduction can survive. OA18 fails for the whole relation. In a proof calculus look especially at permutations of freshly introduced cuts.

## 7. The two choices of an embedding

For finite linear orders there is an embedding of a singleton into each nonempty order. There is no choice of a point in every nonempty order natural with respect to all order embeddings. The two maps from the singleton to a two-point order give opposite requirements.

**Expected verdict.** OA20 requires a coherent family. Pointwise comparison, even when each individual map is computable, leaves a missing theorem.

## 8. An unpriced termination assumption

Declare a new symbol $U$ for a model of the proposed theory. Prove the required tree has no branch by evaluating the theory in $U$ with all reals available.

**Expected verdict.** This can justify external well-foundedness under that assumption. OA10 fails if this is the only argument offered for independent evidence. Repeat the proof with the model and its substitutes removed. If no argument survives, publish the relative result and identify the remaining premise.
