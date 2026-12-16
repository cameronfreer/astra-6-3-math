# Tests for a proposed analysis

In each entry below prove the displayed claim or state the exact substitute under review. A substitute counts for the same test only after a proof that it supplies what the test asks for. Record counterexamples to broader readings. Use the [run sheet](RUN.md) to identify the particular formulas and algorithms once for the whole run.

## Fix the comparison before proving it

### OA01 · Theory, consequence class and bases

* Give the logic, sorts, axioms, induction, schemes, parameters, equality and choice conventions of $T$. Specify the proof checker, structural rules, substitutions and permitted cuts. If the reduction uses a different calculus, translate an arbitrary source deduction, including uses of every scheme.
* Fix the finite base $B$ (default PRA), the base $C$ for reasoning about sets of numbers (default $\mathrm{ACA}_0$), the external mathematics $E$ and any proposed prior warrant $W$ for consistency. State inclusions or interpretations used between them.
* Specify a uniform primitive recursive test for the nodes of trees $T_e$ on numbers. Put $W_e=$ “$T_e$ has no infinite branch”. Include the tree of descending lists, an endless unary tree and the tree of a nonhalting computation. Attach finite traces for partial computations. Check the empty word and time zero.
* Under the default convention $|T|_{\Pi^1_1}$ is the supremum of the order types of primitive recursive linear orders on primitive recursive fields for which $T$ proves linearity and well-foundedness. Specify the coding of subsets, orders and minima. Prove any change of convention, including true arithmetic guards and the treatment of externally known linearity. State the soundness assumption used to regard the presentations as actual well-orders.

**Probe.** Translate a statement about absence of a real path into the exact language of $T$ and back. An interpretation that may omit the proposed path needs a justification.

### OA02 · The actual notation

Define validity, comparison, constructors, starting terms, permitted moves and canonical choices on finite data. Give an executable comparison and prove its laws, its complexity and external well-foundedness. Specify whether histories, positions or equivalence classes are compared. Prove that a local move decreases the proposed order. Relate the rank of a branching tree to any linearization, with the conventions for its root and for the empty history.

**Probe.** Compute a deletion, a nontrivial expansion and a first split. Try a malformed code, repeated labels and a limit of unbounded arities. If there are two presentations, say which conversions preserve comparison, levels and moves.

### OA03 · Lower bound and literal cuts

For $\alpha=\operatorname{otp}(D)$, prove $\alpha\leq |T|_{\Pi^1_1}$. Give cofinal presentations, actual proofs in $T$ for each, and the order comparisons. Mark separately whether $T$ proves well-ordering of the **literal** cuts $D_{<b}$ for a cofinal family of $b$. State where the embeddings themselves are verified.

**Probe.** Replace one presentation by an extensionally identical order with a true arithmetic guard. An external isomorphism may still prove the inequality. It does not transport the internal proof across the guard. OA07 and OA13 require the internal transport at the places where it is used.

### OA04 · Upper bound

Bound **every** source presentation, with no supplied ranking of its descending sequences. For the tree method, prove that descending lists through $x$ have tree rank at least the position of $x$, and account for the root. When there are computation witnesses, lift the lists coherently. Compare the rank with a point of $D$ and take the supremum.

**Probe.** A fixed sequence of impressive lower bounds, or an existential comparison for one selected proof, does not quantify over the required presentations. A nonconstructive argument can pass OA04 while OA05 stays open.

## Reduce actual proofs

### OA05 · Uniform reduction on arbitrary trees

Exhibit primitive recursive $s,L$ and prove the following in $B$ with all the codes variable. For $\mathrm{Prf}_T(p,W_e)$ put $b=s(p,e)$ before reading any input. For each legal word $u$,
$$
 L(p,e,u)\in D_{<b},\qquad
 ui\in T_e\ \Longrightarrow\ L(p,e,ui)<_D L(p,e,u).
$$
Prove preparation, preservation of all state conditions, existence of a next step and strict descent. Check what happens if the reduction defers a query or never looks at the latest letter. If one challenge uses several moves, give the nonempty finite list or prove the required strict comparison directly. Specify how much of the result a formal check covers.

**Probe.** Delete any supplied execution, model, evaluator, access proof or witness bound from the input. The operation must still be defined and the invariant derivable from $p,e,u$ alone. A proof of $\forall p\,\exists b$ in the external theory is insufficient here.

### OA06 · The hardest inference

Name the inference that contributes the strength. Record the initial environment, the changed occurrences, the saved context, the new bound and the strict inequality for each permitted step. Give a worked trace or a symbolic derivation that covers all values of its parameters.

* At comprehension, cut against a definition with an impredicative parameter. Use the witness twice and let a later argument depend on a previous answer. Test capture and coincident parameters.
* At higher-order comprehension also test extensionally equal arguments in different positions, and state where a simultaneous selection of objects is obtained.
* At Replacement or Collection use an arbitrary totality proof containing further instances. Hide the witness behind a cut, transport an equality and duplicate the consumer. Check Power Set, Infinity, arbitrary unbounded formulas and Foundation separately. At an empty conclusion show that the strategy always has a next step. For a semantic comparison supply the corresponding closure and simultaneity arguments and state which syntactic tests remain open. For a large-cardinal axiom identify exactly the extra operation that it licenses and the hypothesis used to justify it.

A reduction by prior cut elimination must prove the preprocessing theorem at the claimed effectiveness and complexity. If the production calculus has a known permutation cycle, state why the selected steps exclude it. A proof that works only when the witness is already a term or arrives with a decreasing call order fails this test for unrestricted proofs.

### OA07 · Embeddings and tree conservation

Give the individual tree map, and obtain an embedding on elements of a presented well-order or an equally strong effective comparison. Check both extension and first difference. Identify the base that supplies linearity. Specify the base for the two implications in
$$
 T\equiv_{\Pi^1_1} C+\{\mathrm{WO}(D_{<b}): b\text{ in the specified cofinal family}\}.
$$
Use the chosen interpretation for different languages. For the forward implication convert a negative instance to an infinite branch and use OA05. For the reverse implication use the literal cuts or a proved internal bridge. Convert the entire declared sentence class, including number witnesses.

**Probe.** A map that labels every node by its remaining depth can preserve descent yet identify siblings. An embedding of one tree need not itself prove conservation for a class of sentences.

### OA08 · Relative Gentzen argument

Give the finite transformation of an empty-conclusion proof into a challenge on the unary tree, or a direct proof reduction. Specify exactly which induction or descent exclusion suffices. In $B$ check the resulting implication from a hypothetical contradiction code to a primitive recursive infinite descent. Include terminal and failure cases. A soundness theorem in $E$ is no replacement for this syntactic implication.

### OA09 · Size of the consistency premise

Isolate a premise sufficient just for consistency. Compare it over the named base in both directions with $\mathrm{Con}(T)$. Also compare the unrestricted numerical and set termination principles to the corresponding reflection assertions. A full pass requires an exact calibration of the consistency premise and a proof of the claimed separation from the stronger tests. [Consistency evidence](CONSISTENCY.md) gives one general construction and its limits.

### OA10 · Independent warrant

Supply a reason to accept the premise identified in OA09. Identify its mathematical assumptions and perform the deletion and variation tests in [Consistency evidence](CONSISTENCY.md). State whose prior commitments would be needed to regard the argument as evidence. A score based on the number of previous passes cannot decide this question.

## Recover numerical and structural information

### OA11 · Provably total functions

Independently define a class $\mathcal F(D)$ by computations on the notation. Prove the extensional equality
$$
 f\in\mathcal F(D)\quad\Longleftrightarrow\quad
 \exists a\;(\varphi_a=f\ \land\ T\vdash\mathrm{Tot}(\bar a)).
$$
Give the machine, clock, input bound and readout. Extract from a proof and realize each fixed construction in $T$. If using a hierarchy, establish the claimed closure operations, one-call versus repeated oracle use, domination and strictness. State the exact ranges of indices.

**Probe.** A function eventually below a total bound can hide noncomputable information. Require an effective readout or a certified index, and check the finitely many small inputs.

### OA12 · The prescribed index and numerical sentences

For the **same** $a$ in a totality proof, exhibit a bound which $B$ proves forces that computation to halt. Prove the converse from a proof of the bound by way of the literal local termination theorem. Translate an arbitrary $\forall x\,\exists y\,R(x,y)$ with primitive recursive $R$ to a search index and back. Show that a trace through the exit contains a witness. State which maps are primitive recursive on proof codes.

**Probe.** Replacing a slow index by a faster index for the same function can pass OA11 and fail OA12. A machine that searches in parallel for a contradiction is a useful test.

### OA13 · Quantifier-free induction

Write the induction axiom with the domain test, strict segment and all number parameters. Prove both $\Pi^0_2$ proof translations between $T$ and
$$
 B+\{\mathrm{TI}_{\rm qf}(D_{<b}): b\in D\text{ fixed externally}\}
$$
or an internally cofinal equivalent family. Verify the transformations in $B$, including variable function definitions and evaluation evidence. Identify a single predicate with parameters if claiming it suffices. Separate this scheme from one induction assertion over the whole order.

**Probe.** A proposed predicate defined by “this node lies on the infinite run” requires an unbounded search unless a bound is proved. An arbitrary truth function for variable primitive recursive definitions is not a primitive recursive operation.

### OA14 · Reflection

For fixed parameters give proof generators for the literal local well-ordering and numerical statements. Verify their syntactic outputs in $B$. Prove both implications for each whole-system assertion, using the indicated tree and machine normal forms of reflection. Name the base on each line. Separate every fixed parameter, a proof generator for those parameters, and one theorem with a universal quantifier over them.

**Probe.** The unverified step from the second assertion to the third can amount to reflection itself.

### OA15 · Intrinsic structure

Present the operations without the target syntax. Permute the numbering of its formulas, hide the proof checker and remove any model search component. Record what survives. Prove a structural theorem predicting an observable change in rank, reachability or computational strength under a change of the rules. Give a failed variant and explain the failure. A built-in universal interpreter with a theory-specific transition table is still a dependence on the theory.

**Probe.** Ask which move becomes possible after adding a colour, support or argument type. Merely reindexing a list of provable well-orders cannot answer this. A comparison with another notation must preserve the operations used to make the prediction.

### OA16 · Intermediate theories

Specify a logical hierarchy $T_n$ and a structural hierarchy $D_h$, each defined without reference to the other one's measured ordinal. Determine their correspondence by proving both bounds at the indicated levels. Repeat the uniform reduction, conservation, computation and reflection tests at the stated fragment parameters. Prove the strict changes, including a witness for failure at the preceding level. For individual terms give a provability criterion or prove sharp positive and negative boundary cases. Locate where a stronger comprehension or selection principle is used.

**Probe.** A proof of termination for every fixed width within a fragment can coexist with failure of the one assertion for all widths. Vary the width independently of height. A filtration by proof code alone does not pass.

## Test what happens beyond scalar well-orders

### OA17 · Cut elimination on derivations

Translate arbitrary checked proofs into a specified target calculus. Prove preservation of the end sequent, all eigenvariable restrictions and the claimed bound on the formulas and cuts that remain. Define the local conversions and any allowed contextual permutations. State the terminal forms, exhibit progress, and compare them back to the source. Separate administrative cuts from principal uses of axioms.

**Probe.** A derivation of the same arithmetic consequence or a labeling of an external challenge is insufficient evidence of cut elimination on proofs.

### OA18 · Strong normalization

Give the translation into the reduction calculus if it differs from the source. List the reductions, allowed contexts, simultaneous substitutions and any data introduced by one step. Show that **every** permitted step on a well-typed history decreases the assigned label, including reductions under binders and in duplicated arguments. Prove preservation and specify what opens further redexes. If claiming a strategy only, report that narrower theorem.

**Probe.** Reduce the nonselected redex first. Dropping the residual of a duplicated subterm or excluding a step without changing the advertised relation invalidates the all-steps assertion.

### OA19 · Observable normalization

Determine what numerical information the lengths of actual reductions encode. Compare uniform termination with numerical reflection. Give the corresponding branching reduction result for tree reflection. Extract a cut-free arithmetic derivation with an explicit procedure for reading a requested premise. Establish sharpness for the actual trees or lengths, distinguishing the ranks of the reductions, the assigned bounds and any claimed least ranks of outputs.

**Probe.** Padding labels by arbitrarily large unused ordinals cannot establish a lower bound on the rank of an actual derivation.

### OA20 · Higher comparison

For every claimed finite type give the domain, output category, embeddings, finite supports, presentation laws and preservation property. Say which objects are certified in $T$. Construct the comparison object independently of the enumeration of certificates if making a structural claim. Prove that its specified approximants are certified, and that each certified object embeds naturally into an approximant. Check both directions of any claimed equivalence of presentations.

**Probe.** A pointwise inequality of order types need not give coherent maps. Test two embeddings from a common subobject and the induced pullback. A scalar ordinal alone supplies no dilator or ptyx.

### OA21 · Higher consequences and evaluation

State the sentence class and allowed parameters. Prove the higher conservation theorem over the named base. For each input meeting the stated effectiveness and goodness hypotheses, identify evaluation at that input with the ordinal of the corresponding augmented theory, in both directions. Determine the level bounds and strictness actually claimed.

**Probe.** Test the empty input, a constant input and an input whose structural laws are provable but whose goodness is an additional assumption. Do not drop the assumption in the lower comparison.

### OA22 · Effectivity of the higher maps

Check effectiveness on the whole claimed category, including definable restrictions, signs or supports that are invisible on good arguments. State what an algorithm receives, where it must be total, and how it acts on embeddings. If a restriction or oracle is needed, justify the restriction or bound and test a harder presentation. Record any loss under a change of presentation. A full-suite run includes comparison on the full stated domain and a proof of the claimed effectiveness there.

**Probe.** Agreement on all good inputs can conceal a noncomputable visibility decision. A uniform extension algorithm needs a separate proof for those hidden symbols.
