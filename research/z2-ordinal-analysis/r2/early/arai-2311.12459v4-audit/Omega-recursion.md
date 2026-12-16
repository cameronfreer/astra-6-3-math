# Lowering witnesses for well-founded recursion by Ω-reflection

The [uniform diagonal matrix](Decreasing-requests.md) separates every cap from its high witness in a model of the pure logical rules. There is an ordinary derivation of its unrestricted numerical stability instances **with** the set version of Ω-reflection. It works even when the coded relation varies with the branch. It gives a proof transformation for a class of bounded formulas in the changed calculus, on the same ordinal, height and operator hypotheses as the [bounded input](First-collapse.md). Arai's target still requires general stability elimination. [Definition 4.14](https://arxiv.org/html/2311.12459v4#S4.Thmtheorem14) · [§5.3](https://arxiv.org/html/2311.12459v4#S5.SS3)

### A relation and two different witnesses

Let A and E have controlled RS names of levels <Ω. Write bEa for the bounded ordered-pair test on E, restricted to b,a∈A. Suppose a possibly high set h is a function on A such that

    bEa implies h(b) ∈ h(a).

This is an antecedent in the proof. No test for the external truth of well-foundedness is used. Values and ordered pairs can be accessed by bounded quantifiers in the graph and the constituents of a Kuratowski pair. A high ordinal-valued strict ranking suffices. We derive the existence of a graph g∈L_Ω on A satisfying

    g(a) = { g(b) : b∈A and bEa }.

All quantifiers in the displayed recursion equation are expressible as bounded quantifiers once the graph and its domain are given. A is allowed to be empty, and E need not be extensional. If there is a high graph that already satisfies the equation, it agrees pointwise with the low graph. If only a descending h is given, the low graph may give different values from h.

For d⊆A call a graph on d a solution if d is closed under E-predecessors in A and the graph satisfies this equation at every member of d. Put

    P(a) = ∃d,g∈L_Ω [a∈d and (d,g) is a solution].

This is a pure Σ formula at Ω. Its ordinary parameters are A,E,a. In particular neither h nor any bound on its rank occurs in P.

**Agreement.** Two solutions agree on the intersection of their domains. Under the high descent hypothesis use set induction on x for the assertion that their values agree at all common c with h(c)=x. A predecessor bEc lies in both domains and h(b)∈x. The induction premise identifies the predecessor values pairwise. The two recursion equations then identify the sets of values by extensionality. The same argument compares a low solution with a high one. The induction uses h as an ordinary parameter. The induction here and below can be restricted to a controlled transitive L-bound containing the high graph and all its values.

**Progression.** Fix a low a∈A. Suppose every E-predecessor b of a satisfies P(b). Reflect the pure Σ formula

    ∀b∈A (bEa → P(b))

at Ω. The resulting y∈L_Ω contains d and g for at least one such solution covering each predecessor. Filter all pairs d,g∈y by the bounded solution test, then take the union G of their graphs. By agreement this is a function. Its domain is downward closed. Its restriction to any constituent domain is the corresponding old graph, so it still satisfies the recursion there. If a belongs to its domain, this graph already witnesses P(a). Otherwise form v={G(b): b∈A and bEa} and adjoin (a,v) to G. This gives a solution on the enlarged domain: every predecessor of a was covered, and no old domain node has a among its predecessors. It follows that P(a) holds. This includes a node without predecessors, for which the new value can be empty.

All these new graphs and domains have actual low RS names. Upon receiving y on the universal branch for the reflected existential, use a level β larger by ω than the maximum of |y|, |A|, |E|, |a| and ω. The elements and pair constituents of old graphs in y are in L_β, as are the possible low input elements. Define G over L_β by the test that the candidate is a member of some graph g with d,g∈y satisfying the bounded solution test. Use similarly bounded comprehensions for its domain and the predecessor values. Finite extra levels suffice for adjoining a pair, taking a range and reversing a graph. They are below Ω. The purely bounded arguments that identify the sets use equality substitution and the defining membership tests for these names. Agreement is used to prove functionality, outside the term definitions. In particular none of these comprehensions takes h as a parameter. The progression inference carries the high hypotheses only as side context in Ω-reflection.

**Induction using h.** Apply bounded set induction on x to

    ∀a∈A (h(a)=x → P(a)).

In the step at x each bEa has h(b)∈x, so the induction premise supplies P(b) and progression gives P(a). In the RS calculus an assumed membership h(b)∈x supplies a representative z of level <|x| and equality to h(b). Use that representative for the smaller call and transport by equality. This detail is necessary because the syntax of h(b) alone has no smaller-level guarantee. Since h is total this proves ∀a∈A P(a). Reflect **this** pure Σ formula at Ω once more. A single y∈L_Ω now supplies solutions covering all a∈A. Filter and take their union just as above to obtain the required global g. The two uses of reflection collect successful witnesses over a known domain. Neither asks the rule to collect over a class defined by success of an unbounded search.

The same proof produces a low *ordinal* ranking when h is a descending high graph. Change the bounded solution test to require ordinal values and the equation

    g(a) = sup { g(b)+1 : b∈A and bEa }.

For the empty family the value is 0. The new value exists below Ω from the low graph by taking the union of the indicated ordinal successors. Equivalently separate the ordinals that belong to or are equal to an indicated value, over a low L-bound containing all such values. Uniqueness at a node follows from equality of all predecessor values. The descent used for agreement is still h, so does not require either candidate graph to be membership-valued in advance. The low graph strictly ranks E, whether or not the original h took ordinal values.

### Controls for the ordinary derivation

The preceding steps use ordinary logic and cuts, bounded comprehension names, equality, set induction on names, and the pure set version of Ω-reflection. For the latter the derived sequent C ⇒ ∃y∈L_Ω Cʸ has the two identity premises of [Finite-embedding.md](Finite-embedding.md). Keep high graphs, functions and their bounds in the side context. Every value of a low variable in an Ω auxiliary is supplied as a representative from a low bounded universal; when introduced through equality, transport to that representative first. For the inductions use the bounded version of the name-level induction in the same note. The proof of the step for arbitrary x uses only ∀z∈x H(z); if elaborated with a universal step hypothesis, relativize it at a fixed L_K strictly above all high parameters and containing their constituents. This uses no reflection at K. All graph notation denotes bounded formulas; replacement of an assumed graph value by an equal representative is justified by [bounded substitution](Extensional-embedding.md).

For example take a controlled strongly critical K<I above Ω and the common bound X for the original names. It accommodates high inverses, finite unions, fixed comprehension levels and all values of high graphs. One may take the set inductions over names below K, even if the high graph varies over a source universal of bound X. Choose a larger controlled strongly critical L<I. For a fixed scheme, the ranks and heights of identities, bounded substitutions and elementary name constructors, with K also allowed as a quantifier bound, have a common arithmetic bound <L by the estimates in the linked notes (use K+ω in place of their bound on ordinary levels). One elementary set induction adds a product by K+2: if J<L is an additive principal above the heights of the nonrecursive work, use J·(β+1) with finite or ω padding at a name of level β<K, and J·(K+2) for the closing universal. Equivalently enlarge J once to dominate all padding. Each occurrence of a smaller name has its level in the augmented branch seed. First bound the agreement induction for arbitrary controlled graphs, then the progression step using that bound, then the outer induction. These are a fixed finite number of such increases and bounded quantifier wrappers, all <L. A larger fixed cut bound <I includes Ω-reflection and all auxiliaries. The fixed root majorants can be supplied at a larger ordinary stage as in the [finite-family proof](Finite-reflection-families.md); candidate low graphs only enter after their universal branch supplies y. The derivation is uniform in A,E and the high names within these bounds.

### Application to the diagonal and to stability

Suppose a high ordinal η and high graph f witness that (A,E) is isomorphic to (η,∈), where A,E are low. Reverse f if necessary so h maps A onto η. This h supplies the descent and satisfies the membership-valued equation above, by surjectivity and the order isomorphism. The low global solution therefore agrees with h. Its range is a low set identical to η, and its inverse graph is a low isomorphism with the requested orientation. This proves by ordinary rules the high-to-low inference for **any** low coded relation, with no promise that the relation is recursive, linear or well-founded outside the antecedent.

In the numerical diagonal B(x,n), take any m E n. B(t,n) gives an ordinal and an isomorphism in the high t for the E-predecessor section of m. Form that section by low bounded separation on D, keeping E as a relation restricted to it. The preceding inference gives an ordinal and isomorphism in L_Ω for exactly that section. Introduce the bounded universal over m and reflect the resulting pure Σ formula B(L_Ω,n). The reflected set v∈L_Ω satisfies B(v,n). Thus, for every low D,E,n and every controlled high t,

    B(t,n) ⇒ ∃v∈L_Ω B(v,n).

This comparison even yields the [partial collection statement](Decreasing-requests.md) for numerical n at any U>Ω: take y=L_Ω itself, which is a member of L_U, and apply the displayed inference to each high witness supplied under its antecedent. More directly, the sequent eliminates a stability axiom for B at any U>Ω by enlarging the outer existential to L_U. It applies independently at every source occurrence, so arbitrary nesting, infinitely many actual n,D,E and unrelated high witness names do not require a decision tree. Replacing those axioms in a bounded input leaves ordinary cuts; the uniform height bound above covers the infinitely branching embedding. This explains exactly where the pure-logical countermodel ceases to apply.

The final assembly also works for finite positive combinations of certified witness assertions with conjunction, disjunction, low bounded quantifiers and pure low tests of either polarity. More precisely, in a formula P(t,p) let t occur only in packages of positive existential bounds ∃u₁,…,uₖ∈t with fixed bounded bodies, each package already admitting its own high-to-L_Ω comparison for low parameters. All intervening binders range over low sets independent of t, with low representatives. Compose the comparisons by bounded logic to obtain P(L_Ω,p), a pure Σ formula at Ω, and reflect it to one v∈L_Ω. A single v is thereby obtained even after a bounded universal over infinitely many parameter requests. The general stability axiom allows the witness in other positions and its parameters can have levels anywhere below the pivot. No downward-copy theorem for those general witnesses follows from the recursion above.
