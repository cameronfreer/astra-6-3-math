# Ultrafilter decisions escape every fixed constructibility parameter

Starting from L, force to add aleph_2 Cohen reals, obtaining W. Add one more Cohen real and, in the final universe, let S be the reals of W. This is a proper Scott set of size aleph_2, is closed under relative constructibility, is countably directed under Turing reducibility, and has unbounded Church--Kleene heights. It is realized by any internal nonprincipal ultrapower of standard arithmetic in W.

Nevertheless, for every c in S there exist two S-coded arrays g,h of subsets of omega such that for every free ultrafilter D on the Boolean algebra S, at least one of the following holds:

* The real recording D's decisions on the rows of g is outside L[c,g].
* The real recording D's decisions on the rows of h is outside L[c,h].

Both arrays can be fixed before D is chosen. This also excludes a countable menu of helper reals c, since one member of S Turing-bounds every prescribed countable family of helpers. The assertion applies even to ultrafilters D in the ambient universe and independently of whether their decision reals belong to S.

## The calculation over one ground

Work over any ground V_0 of ZFC. Let G be the discrete countable group of finite and cofinite binary flip masks under symmetric difference. Let sigma(s) be the eventual bit of s. Take a Cohen-generic pair in the product of the following ordinary Polish spaces:

    g in (2^omega)^omega,       e in G^omega.

Put h_n = g_n XOR e_n. The map (g,e) to (h,e) is a homeomorphism, so h is Cohen-generic over V_0 too. Consider any binary reals u in V_0[g] and v in V_0[h]. They cannot satisfy

    u(n) XOR v(n) = sigma(e_n) for every n.

Suppose they did. Fix ground Borel readers F,Q for the two Cohen names. The truth lemma gives a nonempty basic product open set p on which the displayed sequence of equalities for F(g),Q(h) holds comeagerly. Choose a row n whose coordinates appear in neither part of the finite description of p. Hold all other rows of g and e fixed at one point for which the required section is comeager in (t,s) in 2^omega times G. Such a point exists by the Kuratowski--Ulam theorem. Because G is countable and discrete, the section is comeager in t for each individual s in G. The other h rows are fixed as well. Thus there are Borel bit functions f,q of t with

    f(t) XOR q(t XOR s) = sigma(s) for comeagerly many t, for each s.

Using the zero mask gives equality of f and q on a comeager set. Every flip acts by a homeomorphism, so we can substitute f for q in each remaining equality. Each finite flip then leaves f unchanged modulo a meager set. The category zero-one law makes f constant modulo a meager set: if its 1-set is nonmeager, the Baire property makes it comeager on a basic cylinder. Finitely supported flips move that cylinder to all cylinders of the same length. Hence the 1-set is comeager everywhere. The mask which flips every bit now contradicts constancy. This proves the assertion for arbitrary u,v.

For a free ultrafilter, changing finitely many bits preserves membership, whereas changing cofinitely many bits reverses it. Its two decision masks must therefore satisfy exactly the forbidden equations. In particular, no ultrafilters internal to V_0[g] and V_0[h] can be simultaneously compatible: the finite/cofinite relationship between a row in each factor already contradicts any inconsistent pair of membership choices modulo finite sets.

## The prescribed large target

In W every name for a real has countable ground support. For any c in W take a fresh pair of Cohen generics over a coordinate subextension containing c. Present this pair as g,e in the spaces above; the two Cohen forcings involved are countable atomless, or one may use a comeager coding of G^omega by Cantor space. Use the computed h as the second reading. Applying the result with the small coordinate subextension as V_0 excludes in particular membership in L[c,g] and L[c,h] for the respective masks. Their incompatibility is absolute to the further Cohen extension: it concerns reals already in the two specified inner models.

The additional Cohen extension is ccc, so any externally countable family of old reals is covered by a ground countable family. W can join its enumeration into one real. All countable ordinals of the ambient universe still have codes in W, and all cardinalities under discussion are preserved. Inside W choose a free ultrafilter on omega and take the ordinary internal ultrapower of standard arithmetic. The standard bit traces are reals of W. Every real of W occurs by taking its finite initial bits as representatives. This remains true of the very same set model in the outer universe.

## Comparison with a choiceless common ground

There is another proof of the obstruction for a single pair. Let K satisfy ZF, and let G and H be mutually generic for an ordinary product of two set posets over K, with both individual extensions satisfying ZFC. There is a compatible pair of internally present free ultrafilters, one in each individual extension, if and only if K has a free ultrafilter on omega.

For necessity the two filters must agree on every old subset of omega, since opposite decisions would have empty intersection. Their common trace C on the old powerset exists as a set in each extension. Any common subset of a ground set lies in K: choose a rectangle forcing equality of the two names. Two conflicting left decisions about a fixed old element would make any right decision impossible, so the left condition decides every old element. Separation in K collects its positive decisions. Thus C belongs to K and is a free ultrafilter there.

For sufficiency, let U be a ground free ultrafilter. Choose in the two ZFC extensions any free ultrafilters extending U. If a rectangle forced an almost-disjoint pair of respective positive sets, strengthen to bound their intersection. Each coordinate condition gives a ground upper envelope, the set of integers which some extension of that condition puts in the named positive set. Both envelopes belong to U, since they contain the respective named positives and the filters extend U. Pick an integer above the proposed bound in both envelopes and combine its independent witnessing extensions. This contradicts the rectangle. Finite intersections yield joint compatibility.

For example, take a choiceless model with no free ultrafilter and pass to K=L(R) inside it, retaining all its reals. Collapsing its set of reals onto omega independently twice gives two generic enumerations g,h with K[G]=L[g] and K[H]=L[h]. A local decision mask on either enumeration reconstructs the same trace on the entire old powerset, so the two masks cannot both belong to their individual factors. Feferman's classical symmetric model with no free ultrafilter suffices; this use of the choiceless construction requires no inaccessible cardinal. The explicit Cohen calculation above supplies simultaneous counterexamples for all fixed helpers in one ZFC model.

The failure concerns constructibility bounds on masks. It is compatible with having an S-amenable free ultrafilter, as the internal ultrafilter of W demonstrates.
