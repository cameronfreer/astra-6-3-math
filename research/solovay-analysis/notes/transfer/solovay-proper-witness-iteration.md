# Proper forcing for individual witness obligations

Let K=L[b] be a ZFC ground in the coded-HC interpretation. Fix a Π¹₂ predicate Q(x,y) with parameters in K. Write H(x) for ∃y Q(x,y) and θ for ∀x H(x). Once a forcing extension satisfies H(x), a particular witness persists in further forcing extensions by Shoenfield absoluteness. These statements use the original obligation for x, with no request for a real collecting witnesses for all the constructible reals of x.

The following two conditions on K are equivalent.

1. In every proper forcing extension of K, every real x has a properly forceable H(x).
2. In every proper forcing extension of K, θ is properly forceable.

Include the trivial forcing. Interpret forceability below a condition or replace the witnessing forcing by its cone. The second condition implies the first by using the same forcing for each x.

For the converse, begin in any proper extension W of K. Every further proper extension of W is a proper extension of K by the two-step iteration theorem. Work in W. Use a countable-support iteration of proper posets for ω₁ rounds. At the beginning of a round, wellorder its model's reals. For each real on this list in turn, use a further proper forcing that adds a Q-witness for it. Use countable support at the limits of this inner iteration. Every intermediate forcing over W is proper by the proper iteration theorem, so the hypothesis continues to apply, including when the chosen next poset depends on the generics already added. The entire inner iteration is a set-sized proper forcing in the current model. Use it as the next outer iterand. All the reals present when that round began have witnesses at its end, and their witnesses persist. As the original ground is L[b], its set forcing extensions have a definable global wellorder with a set parameter: code the generic as a subset of an ordinal using a ground enumeration. This permits a definable choice of names for witnessing forcings when specifying each set-sized iteration. Forcing names and the maximum principle implement the same round when the current model occurs as an intermediate extension.

At the final ω₁ limit the full iteration is proper, and every condition has bounded support. In its generic extension, take any real name τ and choose for each integer n a generic condition p_n deciding its nth bit. The support bounds of these conditions have a common bound δ<ω₁ because the final forcing preserves the regularity of ω₁. There is a ground P_δ-name whose value is this real: put (n,p) into the name whenever p∈P_δ forces the nth bit of τ to be one in the full iteration. The deciding conditions prove equality at every bit, and the complete embedding of P_δ gives the correct restriction of the generic. Thus the real was present at a bounded stage and received a witness by the end of a subsequent round. This proves the implication and yields a full forcing extension satisfying ZFC+θ, hence every fixed finite Δ with θ.

The bounded-reading argument applies to other complete increasing forcing iterations whenever every condition comes from a bounded stage and the final forcing preserves the uncountable cofinality of the length. For the usual formulation see [Halbeisen, Combinatorial Set Theory, forcing iterations](https://people.math.ethz.ch/~halorenz/publications/pdf/cst.pdf#page=372).

## Why solving every old input once is insufficient

Take K=L. Let C(x,w) be a Π¹₁ certificate for x∈L, given by a real coding a countable well-founded constructible level containing x. Use the Π¹₂ singleton definition Sharp(s) of 0♯. Consider the Π¹₂ predicate

    Q(x,y) iff y₀∉L and (C(x,y₁) or Sharp(y₂)).

Every old x has a certificate in L. In a single Cohen extension of L, use the fresh real as y₀ for every old x. In contrast, θ for this predicate is equivalent in ZFC to existence of 0♯. A witness at zero gives a nonconstructible real u, then a witness at u must include 0♯. If 0♯ exists it supplies a nonconstructible real and the sharp disjunct at every input. No set forcing over L adds 0♯. The example is compatible with a larger universe satisfying the original target and the regularity assumptions, for instance under projective determinacy.

A variant requires only the usual consequence of Solovay analysis that the constructible reals are countable. Replace Sharp(s) by the Π¹₂ predicate B(s) that every constructible real occurs among the columns of s. The resulting θ is equivalent in ZFC to countability of the constructible reals. In the forward direction apply θ first to zero and then to the supplied nonconstructible real. Conversely a covering list s is itself nonconstructible by diagonalization in L and supplies both y₀ and y₂. A single Cohen extension still solves all the original old inputs of L, using their constructibility certificates. No proper forcing over L can solve θ, since such a list would make its ω₁ countable. An ordinary collapse can solve it. This variant separates old-only forceability from the hereditary proper hypothesis even for an SA theorem.

## An exact Cohen-product test

Over K the forcing Add(ω,ω₁) forces θ precisely when, for every ordinary one-Cohen name τ for a real, the two-coordinate Cohen forcing forces H(τ(g₀)). For the forward implication fix the first factor in the large product and choose a name for a witness. A nice name uses only countably many extra coordinates. Put these in one further countably generated Cohen factor and descend the Π¹₂ matrix into that subextension. Conversely, every real of the large product is read on some countable first support. There is a disjoint fresh countable support, and the two-factor hypothesis supplies a permanent witness.

This two-factor test can hold when a one-Cohen extension fails θ. For Q(x,y) saying that y is Cohen generic over L[x], a fresh coordinate supplies the witness, whereas in L[b,g] the input b⊕g has none. Moreover, ccc preserves ω₁ of L[b], so the large product does not even have a real enumerating all old constructible-in-b reals. The stronger normalized collection demand can therefore fail in a successful model of the original sentence.

The proper-forceability hypothesis is additional. The sharp example also explains why an ambient instance of θ need not supply that hypothesis for a specified root.

## An obstruction for every choice of real parameter

Consider the single parameter-free sentence

    θ♯ = ∀x ∃y (y is the sharp for x).

The uniform sharp predicate is Π¹₂. In the indiscernibles presentation one checks the blueprint and requires its models on all coded countable wellorders to be well-founded. Thus θ♯ has the witness form considered above, and holds, for example, under projective determinacy. For the complexity calculation see [the discussion of sharps for L[x]](https://sites.math.unt.edu/~cdance/WPP.pdf#page=19).

For every real b and every set forcing P in L[b], the real b itself is an input with no witness in L[b][G]. Indeed b♯ does not belong to L[b]. If a condition forced a name to be b♯, take a product of two copies of the forcing below that condition. The two interpretations are still sharps for b in the product extension by Shoenfield absoluteness. Uniqueness makes them equal there. Two mutually generic extensions intersect on reals in the ground: if two conditions in the first factor could decide a bit of the first name differently, pair both with the same condition in the second factor deciding that bit of the second name. Consequently the name was constant below the original condition, with value in L[b]. Absoluteness back to the ground gives a contradiction.

The quantifier over b matters. Enlarging the preload can solve a previous sharp obligation, but the enlarged preload is itself a new input. Hence no method restricted to full set-generic extensions of real-constructible grounds can realize every ambient instance. This obstruction leaves open the requested realization in a different model of the fixed finite fragment Δ, including a model with nonstandard integers.

For θ♯ itself the [inner-model argument](solovay-bounded-witness.md) supplies such a different model: apply [Krapf, chapter 5](https://jdh.hamkins.org/wp-content/uploads/2017/01/Regula-Krapf-dissertation-Bonn-2017.pdf#page=128) to obtain L♯. The remaining problem concerns arbitrary witness predicates Q.
