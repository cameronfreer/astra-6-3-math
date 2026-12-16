# Which grounds are visible below a prescribed forcing density?

Work in L. Let B be a set complete Boolean algebra, let λ be an uncountable regular cardinal greater than the L-cardinality of B, and let G × h be generic for the product of B and Add(λ,1) as computed in L. Put M=L[G] and V=M[h]. A ground of forcing density less than λ means a ground over which there is a presentation of V by a forcing with a dense subset of cardinality less than λ as measured there.

**Theorem.** The map N ↦ N[h] is an order isomorphism from the full interval of intermediate ZFC models between L and M onto the grounds of V of forcing density less than λ. None of those grounds satisfies V=HOD internally. V=HOD is set-forceable over V. Moreover, no forcing of density less than λ over V can achieve it.

### Proof of the ground classification

The forcing Add(λ,1) of L is closed under sequences of length less than λ in L. In the product extension λ stays regular: first add h over L, then force with the old B of size less than λ. In particular every bounded initial segment of h lies in L.

Suppose V=D[g] and the forcing from D to V has a dense subset of size less than λ in D. Fix in D a name for h. For each α<λ, some condition from that dense subset in the actual generic decides the full segment of length α to equal a particular member of D. This uses that in this extension h restricted to α belongs to L and hence to D. A single condition does this for unboundedly many α by regularity in V. In D, collect all segments on which that one condition decides a ground value. They cohere, their lengths are unbounded, and their union is h. Thus L[h] is contained in D.

Now V=L[h][G]. Since L[h] has no new subsets of B, B is still complete there, and every complete subalgebra of B in L[h] is a complete subalgebra already in L. By the intermediate model theorem there is such a subalgebra A with D=L[h][G∩A]. Consequently D=N[h] for N=L[G∩A] in the original interval. Conversely every intermediate N has this presentation in L, and the quotient producing V over N[h] has a dense set of size at most the old cardinality of B, which is less than λ.

For order reflection, fix one such N and factor the product at its subalgebra A. Over N the remaining quotient producing M and the literal old Add(λ,1) producing N[h] are mutually generic. Their extensions intersect in N. In particular M∩N[h]=N, which both recovers the original N and reflects inclusion. Order preservation is immediate.

For every such N, the old forcing Add(λ,1) is weakly homogeneous even as viewed in N. Given two old conditions, there is already in L a bit-flip automorphism translating the first compatibly with the second. It follows that every ordinal-definable set of ordinals in N[h] belongs to N. Since h is new over N, N[h] fails self-HOD. On the other hand V is a set extension of the self-HOD universe L, so the forcing invariance theorem in [Hamkins and Yao, The Contingent HOD Dichotomy](https://arxiv.org/html/2611.19573v1) makes V=HOD set-forceable over V.

### The same strict bound applies to forcing upwards

The old Add(λ,1) is less-than-λ-distributive over M. One can see this directly by reversing the order of forcing. A sequence of ordinals of length μ<λ in L[h][G] has a B-name consisting, for each coordinate, of a labelled maximal antichain deciding it. The whole table uses fewer than λ entries in L[h], because B has old size less than λ and λ is regular. Using an old ordinal enumeration of B and an ordinal bound for the labels, this is a sequence of ordinals of length less than λ. The closure of Add in L puts this table back in L, so its interpretation belongs to M. Here the ordinal μ is fixed and the name can be chosen for that length.

Therefore any forcing in V of density less than λ is equivalent there to a poset with order coded on a cardinal less than λ, and this code is already in M. Use this literal old poset to present the extension. If k is generic for it over M[h], then h is generic for old Add(λ,1) over M[k] by the product lemma. The same old bit-flip automorphisms prove weak homogeneity over M[k]. Hence h is outside HOD in the final extension. The strict cutoff cannot be replaced by an assertion about all cardinalities: L remains a self-HOD ground of V, and V=HOD can be forced.

### The retained high-input example

Apply the result to the one-real Kanovei–Lyubetsky model M=L[a]. Its complete forcing algebra in L has size ω₁ by the one-factor countable chain condition and CH. If W is the finite-flip invariant-subalgebra extension, the classification in [Grounds of the one-real extension](kl-three-grounds-classification.md) gives precisely L, W and M as intermediate ZFC models. Thus for every regular λ>ω₁ as above the small grounds of V=L[h,a] are exactly L[h], W[h], and V. The extra middle model W[h] corrects the earlier argument that used ordinal minimality over L. In a subsequent coding extension U retaining regularity of λ, the fresh-segment argument still gives h∈D for every ground D of U of total forcing density less than λ. This alone identifies D's intersection with the earlier V, subject to the argument below; it does not classify D.

In fact for any transitive ZF inner model D of a common outer universe containing the ordinals, D∩M is L, W, or M. To prove it, if there is a shared set outside L, choose one of least rank. Its elements belong to L; a set wellorder from L of a sufficiently large constructible rank segment gives it a shared ordinal code x outside L. The absolute L[x] is an intermediate ZFC model, hence contains W. Once W is contained in D, repeat for any rank-least shared set outside W, this time coding by a set wellorder in W. Its code then generates M over L. This proves the trichotomy without requiring D∩M to satisfy Choice, or even assuming in advance it is a model. With L[h] in place of L and constructions L[h,x], the same proof applies to the displayed three-model interval over L[h]. Thus for a small ground D in the later U the possibilities for D∩V are L[h], W[h], and V. A ground can have sets outside V.

The statement about all ground densities is [Question 20 of Hamkins and Yao](https://arxiv.org/html/2611.19573v1). These examples show how much freedom there is below any fixed density cutoff. They leave that question open.

