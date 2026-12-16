# An Fσ section with the Sacks trace algebra

Let K=L[b] be a coded-HC ground with externally countably many reals, and suppose z belongs to no (available) set-generic extension of K. The basic example is 0♯ over L when it exists. Put

    A = {y ∈ 2^ω : f(y)=z for some continuous f:2^ω→2^ω coded in K}.

A is Fσ in the ambient analysis, since each fiber is closed and the collection of ground continuous function codes is countable. It is nonempty by the identity. It misses every real obtainable by the indicated forcing over K, because all the K-coded evaluations stay in that generic extension.

For every K-coded Borel B, A meets B if and only if K thinks B is uncountable. In the countable case the K-enumeration exhausts B even in the ambient analysis by Borel absoluteness. In the other case K gives a continuous injection h of Cantor space into B with compact image. Its continuous inverse on that image extends in K to a continuous f on all of Cantor space: extend each clopen bit-preimage on the closed image to a clopen set of Cantor space. The ambient real h(z) then lies in A∩B by the same Borel identities.

Hence equality and inclusion of traces on A, for ground Borel codes, coincide with equality and inclusion modulo K-countable Borel sets. All these tests can already be computed in K, including their restrictions to any K-set of pairs of such codes. The resulting forcing has perfect trees as a dense suborder. Every condition admits an uncountable antichain in K, since inside a perfect copy of Cantor space one has continuum many distinct pairwise disjoint perfect fibers of a coordinate projection. Thus Fσ and closure under the Borel trace tests do not force a ccc cone.

This is a test of the trace-algebra argument. A higher definability enrichment can reveal z, and the construction does not give a parameter-free Π¹₂ definition of A in general. It is no counterexample to finite-fragment transfer.

## What remains true for arbitrary Fσ sections

If two product-forcing names in independent coordinates describe the same nonempty Fσ set in the product, some condition forces that the set contains an old real. Indeed a left-hand name for a point must lie in a right-hand compact piece below some rectangle (p,q). Let S be the ground tree of finite prefixes that are possible for the left name below p. Independence forces q alone to put every such prefix in the chosen right tree. A ground branch of S therefore witnesses the claim. Only one-sided inclusion of a left point in a right Fσ code is used.

For a second bound, write ¬Q(x,y) as a union over countable κ of analytic counterexample projections with trees T_{κ,x,y}, using countable ordinal-bounded well-foundedness certificates. For fixed κ and any compact P⊆A=Q_x, the tree synchronizing a branch y through P with a branch through the counterexample tree has no branch. Its countable rank therefore bounds the ranks of all T_{κ,x,y} for y∈P. A countable compact cover of A gives one bound simultaneously over all true witnesses. The bound can be specified as the least ordinal satisfying the boundedness condition without choosing a cover. A fixed analytic presentation of A suffices by the same product-tree argument. This bound applies separately at each κ; it does not compare κ with the heights required for counterchallenges to a new collapse-generic candidate.
