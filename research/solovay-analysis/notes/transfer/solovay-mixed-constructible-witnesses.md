# A mixed measure/category condition that gives finite-fragment transfer

Fix a real parameter b and a Π¹₂ predicate Q(x,y) in the analysis. Suppose that for every x the following set of samples has positive fair-coin measure or is nonmeager (the alternative can depend on x):

    {r : some y in L[b,x,r] satisfies Q(x,y)}.

Then for every prescribed finite Δ ⊂ ZF the ordinal-basis construction yields consistency of Δ together with the set-theoretic translation of ∀x ∃y Q(x,y), retaining b as a parameter. In fact the ordinal bound in that construction can be taken to be ω₁ of L[b,x] for each x.

Fix x and set K = L[b,x] in the usual coded-HC interpretation. In the category case Cohen generics over K form a comeager set. In the measure case random generics over K form a conull set: the K-codes for null Borel sets are among the countably many K-reals. Choose a successful sample which is generic for the corresponding forcing. Then K[r] = L[b,x,r] and some y in it satisfies Q(x,y), also internally by Π¹₂ absoluteness. Thus in K a condition forces the existence of such a witness. This is an assertion of forceability; it does not assert that the top condition works or that the witness can be chosen in K.

Now let w be any real coding an ordinal at least κ = ω₁ of K, which is countable in the ambient analysis. In L[b,x,w], κ is countable. The reals of K have in K an enumeration of length κ by its canonical constructible wellorder and CH. Hence they are enumerated by a real in L[b,x,w]. For Cohen forcing every dense subset there is real-coded in K. For the K-random algebra it suffices to meet the maximal antichains of K: each is countable there by ccc, and its countably many Borel representatives can be coded by one K-real. Therefore in L[b,x,w] one can build a filter generic over K through the successful condition, in the random case using the *old* forcing with its old representatives. Its extension embeds as an inner model of L[b,x,w]. Its witness remains successful by Π¹₂ absoluteness. This proves the ordinal-basis hypothesis with L[b,x,w] in place of L[x,w]. The proof in solovay-ordinal-basis-enlargement.md applies with b included in its ground and every finite subextension.

More generally, the same ordinal bound works if some ccc forcing of K with conditions coded by reals and real-coded maximal antichains can force a witness over K, provided the forcing and its coding are available in L[b,x,w]. The key cost is enumerating K's antichain codes. For the two fixed forcings above this requires no extra parameter.

For example, the mixed test applies when the successful candidates are obtained by Borel readings with a fixed parameter b, or belong to countable Σ¹₂(b,x,r) candidate sections: by the relativized Mansfield–Solovay perfect set theorem every member of such a section belongs to L[b,x,r]. It does not cover arbitrary countable projective sections solely from their countability. The argument never has to exchange a category quantifier with a measure quantifier.

**Optimality.** For each x covered by the criterion there are just two possible least ordinal bounds. If K already has a successful witness, zero suffices. Otherwise every β < κ has a real code w belonging to K. For that code L[b,x,w] = K, so β cannot serve. Thus the least bound is exactly κ. The second case occurs for the Π¹₂ predicate y ∉ L[b,x]: almost every r, in both category and measure, supplies y = r, whereas K itself contains no such witness.

Reference for the candidate-section corollary: [Arnold Miller, Descriptive Set Theory and Forcing, Theorem 21.1](https://people.math.wisc.edu/~awmille1/res/dstfor.pdf#page=95).
