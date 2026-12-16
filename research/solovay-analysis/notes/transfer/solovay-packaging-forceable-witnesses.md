# A single collapse for all witnesses from one constructible ground

Fix a Π¹₂ relation Q and include its fixed real parameters in v. Let M=L[v]. Use the normalized test P(v,w) requiring, for every u in the real part of L[v], that w computes u and computes at least one Q-witness for u. Over M the following are equivalent.

1. Some set forcing below a condition forces a w satisfying P(v,w).
2. For every real u of M, M has a set forcing below a condition forcing that u has a Q-witness.
3. For some infinite ordinal δ in M, the top condition of Coll(ω,δ) forces a w satisfying P(v,w).

For (1) ⇒ (2), the ground reals of L[v] are unchanged as a collection when L[v] is recomputed with the same ordinals and parameter v. The successful condition therefore works for each ground input.

For (2) ⇒ (3), work entirely in M. The forcing relation for the fixed Q is definable. Collection bounds a set of choices of posets, conditions and names, and Choice selects one triple for each ground u. Restrict each poset to its successful cone. Let R be their finite-support product over all ground reals. The coordinate projections are generic for the selected forcings, so the coordinate names give witnesses for their respective u. Shoenfield absoluteness preserves each particular Π¹₂ witness assertion on passing from a single coordinate to the full product. In the product extension the entire family of chosen names has a simultaneous evaluation as a set.

Take an infinite cardinal δ in M at least as large as R and the set of old reals. After adjoining the R-generic, also force with the ground Coll(ω,δ). It makes the old index set countable; enumerate it and join the old inputs and their corresponding successful outputs as columns of one real w. Each old input and one of its Q-witnesses is Turing computable from w. Shoenfield again preserves their success. The product R × Coll(ω,δ) is forcing-equivalent in M to Coll(ω,δ) by collapse absorption (alternatively choose δ uncountable and strictly larger than both cardinalities). Thus the top condition of a single collapse suffices. The implication (3) ⇒ (1) is immediate.

**Changing the base.** If an inner ground L[u] can force a particular Q-witness for u, any outer constructible ground L[v] containing u can force such a witness as well, with the parameters of Q present in both. In L[v] collapse a set large enough to enumerate the dense subsets, as computed in L[u], of its successful forcing cone. Build a generic over L[u] by countable recursion, evaluate the witness name and use Shoenfield absoluteness. This argument does not require L[v] already to contain a generic over L[u].

**Why Cohen limit coding is insufficient for the normalized test.** In the marker construction over L[z], every real of the unordered-limit model is in the full countable Cohen product extension of L[z]. That extension preserves ω₁ of L[z]. No real there can Turing-compute every old real: its lower Turing cone is countable whereas the old reals are still uncountable. Since z itself belongs to the unordered-limit model, it has no normalized successor there, even when Q is identically true. The unrestricted transfer reduction has to allow a change of cardinality or of the target model as well as insertion of nongeneric witnesses. This objection applies to the strengthened normal form; it does not by itself refute totality for the original Q.
