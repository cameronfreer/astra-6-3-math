# OA09 and OA10 · Actual consistency evidence

**The question.** What can a reader who has not accepted the consistency of $T$ learn from the analysis? The answer must specify what that reader is otherwise willing to accept. This protocol distinguishes a formal implication, its exact logical cost and a reason to accept its premise. The last judgment is relative to explicit prior commitments.

## Write the dependency diagram

Use $B$ for elementary reasoning about finite codes. Fill in each of the following entries before issuing the verdict.

| Entry | Record |
|---|---|
| $K$ | A precise obstruction whose absence suffices for consistency. When possible the obstruction should be a finite object with a primitive recursive checker. |
| $N$ | The natural uniform numerical termination assertion about the notation. |
| $A$ | The corresponding assertion for arbitrary plays or well-ordering. |
| $W$ | The specific prior mathematical principles offered as a warrant. Distinguish them from the ambient system convenient for the rest of the paper. |
| $R$ | A reason to consider $W$ independently, and the exact part a reader may reasonably decline. |

For definiteness let $K$ denote **exclusion** of the obstruction in the formulas below. Label every arrow by its base, its proof and any parameter or interpretation needed to compose it.
$$
 W\ \Longrightarrow\ A\ \Longrightarrow\ N\
 \Longrightarrow\ K\ \Longrightarrow\ \mathrm{Con}(T).
$$
A direct arrow to an intermediate entry suffices in place of the longer route. If $W$ only justifies $K$, do not claim that it justifies $N$ or $A$. If a principle can be removed, record the shorter proof. A downward implication never establishes the reverse implication without argument.

## OA09 · Calibrate the cost

1. Prove $B\vdash K\leftrightarrow\mathrm{Con}(T)$. For a finite obstruction give the two algorithms converting counterexamples. One direction must identify a feature of the proposed analysis, for example the exclusion of a perpetual run certified by an independently fixed calculus of numerical identities. Defining the obstruction as an encoded contradiction in $T$ is vacuous.
2. Compare $N$ to reflection for the given totality proofs and $A$ to reflection for the given well-foundedness proofs. Supply the proof printers for the reverse implications. State whether these principles separate, including the relative consistency assumptions for nonimplications. When the proposed notions collapse, prove that fact instead.
3. Explain how much stronger the actual argument is than the implication to consistency. If it uses a soundness hypothesis, record which sentence class is involved. A result about mathematical existence in a metatheory does not by itself give a proof-code transformation.

### A reusable finite test

Suppose $H(i,t)$ is a fixed primitive recursive bit, equal to one for a stopped process. Suppose an elementary equational calculus $Q$ can express this bit. Check the following hypotheses.

* From a contradictory $T$ proof, a primitive recursive transformation produces an index $i$ and a finite $Q$ derivation of the identity $H(\bar i,t)=0$ with $t$ free.
* $T$ can interpret those derivations, and each fixed $i$ has a $T$ proof of $\exists t\,H(\bar i,t)=1$. There are primitive recursive proof transformations for both operations.
* $B$ verifies the syntactic checks uniformly, including for every auxiliary function definition permitted in a $Q$ proof.

Then $K=$ “there is no such finite identity derivation” works. The first transformation gives one implication. For the other, translate the identity, use universal closure and combine with the printed stopping proof. The argument does not infer semantic correctness of arbitrary derivations from consistency. It combines two finite proofs. This test can work for artificial systems too. A separate reason for accepting $K$ is essential.

## OA10 · Assess the warrant

Run the following checks on the **proof of the premise**, independently of the reduction from $T$.

**Prior commitments.** State $W$ without the name of $T$, a correctness assertion for its axioms, a model or truth predicate for it, its proof-theoretic ordinal or an interpreter for its derivations. Name each infinite construction with its parameter range. A phrase such as “ordinary mathematics” is inadequate. Give a reason for accepting the required induction, recursion, choice or existence assumptions that makes no appeal to this consistency result. If the reason is conditional, name the intended stance.

**Deletion.** Remove the target calculus, proof-to-notation map, upper and lower ordinal equalities, and all instances of reflection or soundness for the target. Reproduce a proof of the required termination or obstruction exclusion from $W$. List its remaining lemmas in dependency order. Check the mathematical dependencies of those lemmas, including the truth of any input data, even when the theorem is compiled or imported under a neutral name.

**Variation.** Identify which finite data could encode the theory. Erase those restrictions or allow arbitrary such data of a specified shape. Prove a claim on the resulting independently defined class that still implies the required premise. A proof on all finite coloured graphs rather than only the outputs of a proof compiler is an example when the move rule itself uses no such data. If a universal transition device remains, vary its table as well. Changing Gödel numbers alone is insufficient.

**Sensitivity.** Change one structural condition on which the justification relies. Produce a failed example or a strict change of strength, and identify the exact step of the independent proof that ceases to apply. A control should be capable of falsifying the proposed explanation.

**Cost and verdict.** Record separately whether $W$ could have given consistency already by a model argument, whether it proves a stronger reflection principle, and whether its acceptance is disputed for the same reason as the target axiom. Using stronger mathematics can be informative. A proof of consistency using a full model of the target as its only warrant fails the deletion test. A proof depending on a particular mathematical principle can pass even if a richer ambient theory containing it can independently build a model. The relevant question is what the displayed proof actually requires.

Award a pass **relative to the declared $W$** only when all these checks succeed. A reader who does not grant $W$ still has the reduction and calibration. Do not report an unconditional claim about what everyone should believe, a proof in weaker mathematics without an interpretation argument, or a numerical confidence score. A weaker-sounding vocabulary does not show a decrease in consistency strength. Under the usual hypotheses of the second incompleteness theorem, if $T$ is consistent, interprets the base with the same arithmetic and proves all the extra premises in that interpretation, the resulting internal proof of its own consistency is impossible.

## Calibration is not a substitute for judgment

The tests constrain public claims. They do not decide from a string of symbols whether a premise has been disguised, or determine a person's prior beliefs. Give the exact argument that survives deletion so another reader can contest it. In particular “this can be added for every new axiom” is a reason to inspect the variation test, not by itself a proof of circularity. The project should locate the additional mathematical strength each new axiom costs.
