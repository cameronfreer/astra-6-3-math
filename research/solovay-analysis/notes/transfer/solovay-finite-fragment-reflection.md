# An exact finite-fragment reflection test

Fix a closed prenex Π¹₄ analysis sentence θ and write θ* for its set-theoretic translation. For an externally fixed finite Δ⊂ZF, Con(Δ+θ*) denotes ordinary syntactic consistency, expressed in the number sort.

The following two assertions are equivalent as metatheoretic schemes.

1. Every closed Σ¹₄ consequence of ZF in its intended translation is a theorem of SA.
2. For every such θ and Δ, SA proves θ → Con(Δ+θ*).

For the forward direction, ZF proves the translated implication. Assuming θ*, reflect the fixed finite list Δ together with θ* (and the needed subformulas) into a rank Vα. Set satisfaction and first-order soundness give Con(Δ+θ*). The implication has complexity Σ¹₄: negating θ starts with an existential real, and the other disjunct is arithmetical. Moving this arithmetic disjunct inside the four existing blocks needs no choice. Conversely, if ZF proves ¬θ*, some standard finite Δ supports that proof; a concrete derivation now refutes Con(Δ+θ*) in elementary arithmetic. Apply assertion 2.

There is also a joint model construction on the ZF side. In ZF, the full theory of the set structure (ω,ℝ) is a subset of ω by the set satisfaction theorem. Form the numerically coded theory consisting of Δ together with the translations of all sentences in that complete analysis theory. Any finite subtheory is consistent by reflection, and a Henkin construction on the enumerated language gives a countably presented membership model. Its arithmetic and reals reduct has exactly the original projective theory, although its numbers can be nonstandard. This construction uses no choice of actual reals satisfying existential real statements. The model's real witnesses are represented by term indices. On the SA side, truth at any *fixed* projective complexity is available by comprehension; the missing assertion is the consistency with Δ of the translation of those truths.

There is a choice issue in trying to extract one prenex Σ¹₄ reflection sentence from the preceding ZF argument. In a formula asserting that one coded Δ-model contains every true Π¹₄ sentence, a true implication for each code rejected by the model may require an actual real witnessing failure of that Π¹₄ sentence. Replacing ∀n∃x by existence of a sequence (xₙ) implicitly uses a countable choice principle. By retaining the displayed external scheme one avoids this rearrangement entirely.

For the single pair (Δ,θ), a model code can always be taken computable from the halting set. Add a computable Henkin scheme to Δ+θ*, enumerate the sentences, and at each decision ask the halting oracle whether a proof of contradiction exists from the base and the finitely many decisions including the proposed next sentence. For a consistent base this algorithm stays consistent and its complete term model has a membership relation computable in the oracle (use least representatives of term equality). The construction formalizes in the arithmetic portion of SA and is uniform in the initial codes. Thus a constructible real suffices to *present* a model of each consistent finite target, even in situations where the actual reals of L fail θ. Coding complexity supplies no obstruction once a change of both real sort and integers is allowed.

## Which oracles can build the complete Henkin diagram?

There is an exact degree bound for the construction, even with a prescribed real x. Include a named subset c of the internal integers, the signed numeral diagram of x on c, and any fixed further sentence ψ*(c). Suppose the resulting theory Tₓ is consistent and Δ includes the finite elementary arithmetic of finite oracle computations: it verifies each concrete halting run from its queried oracle bits and proves that two halting runs of one deterministic program on one input have the same output. One can arrange this by adding finitely many ZF axioms or instances supporting these fixed formalized facts. The following equivalence concerns complete diagrams with the truth decisions included.

For an oracle D computing x, the following are equivalent:

* D computes a complete consistent Henkin theory extending Tₓ in a fixed effective witness language.
* D computes a total binary diagonally nonrecursive function relative to x.

From a diagram, take F(e)=1 when the sentence “program e with oracle c on input e halts with output zero” is in the theory, and zero otherwise. An actual zero run has a finite proof from the numeral diagram. An actual one run has a finite proof as well, and determinism refutes the zero-run sentence. Thus F avoids both possible binary outputs on their respective diagonal inputs. The diagram itself also computes x.

Conversely the choices of consistent completions of a fixed effective Henkinization form the paths of an x-computable binary tree. A finite guess specifies truth decisions; at length n discard it if a contradiction proof from those decisions and the Henkinized theory has appeared within n steps. Standard fresh-witness axioms preserve consistency. To choose a path using F, at a live prefix σ compile an x-oracle diagonal program that searches for a level witnessing one of the two child subtrees is empty and outputs that child's bit. A binary DNR value at its index therefore selects a live child, whether or not the search terminates. Iterating computes a complete Henkin theory. This is also a direct weak König's lemma construction of a term model for each internally consistent target in a model of WKL₀, using an internal consistency assertion and the usual formalized Henkinization.

In particular **every Scott set containing x** already contains such a diagram whenever the target is consistent (in the ordinary standard-number metatheory). No jump-closure assumption is needed. The necessity argument reads truth decisions in the fixed language; it makes no degree claim about a bare membership relation presented without them. The remaining transfer problem is proving the corresponding consistency assertion within SA.

## A fixed-point candidate reduces to the ordinary test

Fix B in Π¹₄ and let Δ contain the finite arithmetic needed to formalize its proof predicate and the diagonal construction. Choose θ with θ ↔ B ∧ Pr_Δ(⌜¬θ*⌝), using the computable translation on syntax. Let ψ=¬θ* and T=Δ+B*. The arithmetic equivalence Pr_Δ(ψ) ↔ Pr_T(ψ) follows by uniform proof transformations: Δ proves ¬B*→ψ, so a T-proof of ψ yields a Δ-proof of B*→ψ and hence a Δ-proof of ψ. In T one has ψ ↔ ¬Pr_T(ψ). In weak arithmetic a T-proof of ψ therefore yields both a T-proof of ¬Pr_T(ψ) and a T-proof of Pr_T(ψ) by positive introspection. Conversely a T-proof of a contradiction gives a T-proof of ψ. Consequently Pr_T(ψ) ↔ ¬Con(T) is provable in arithmetic. Substitution into the fixed point gives SA ⊢ θ ↔ (B ∧ ¬Con(Δ+B*)). This fixed point cannot introduce a new obstruction absent from the original B.

A distinct candidate would be a consistent SA+B, B in Π¹₄, for which ZF+B* proves Con(SA+B). Gödel's second theorem would then separate the theories with the translated implication B→Con(SA+B). This condition demands a uniform consistency proof in the set theory. Proving each standard regularity axiom separately does not establish it. Moreover any B whose section capture is already provable in SA+B is ruled out as such a candidate by the finite-fragment reflection test.
