# Ground Borel traces of an Fσ witness section

Fix a total Π¹₂ relation Q(x,y) on Cantor space, with fixed parameters coded by b. Write A_x for its witness section. Assume in Solovay analysis that every A_x is Fσ. No uniform choice of codes for these sections is assumed.

## A countable candidate family

Take all Borel codes c in L[b,x]. For each, let D_c be the intersection of A_x with the set coded by c. Include D_c among the candidates if it is countable. Also, for every basic cylinder meeting the closure of D_c, include the lexicographically least point of that closure in the cylinder.

This defines one projective relation in x and the candidate. Closure membership is evaluated using the fixed projective predicate for D_c. Leastness and countability each have a fixed projective definition. There are countably many codes in the ambient analysis because the reals of L[b,x] are countable. Projective dependent choice suffices to join enumerations of the countable traces into one enumeration. Equivalently one may select those enumerations by applying the scheme to the fixed projective test on a supplied list of codes.

Suppose some D_c is nonmeager in its closure C. Write A_x as the union of closed sets F_n. If every F_n∩C had empty interior in C, the entire trace D_c would be meager there. Thus some nonempty relatively open cylinder of C is contained in F_n. Its least point belongs to A_x. This works for arbitrary Borel c, including those for which D_c need not itself be Fσ. A nonempty countable D_c gives a candidate by the first clause.

Consequently the countable-candidate finite-fragment theorem applies if, at each x, some ground Borel trace is either nonempty countable or nonmeager in its own closure. Whenever the candidate family misses A_x, every nonempty ground Borel trace of A_x is uncountable and meager in its closure. The proof applies to any uniformly projectively specified countable family of Borel codes in place of the constructible codes. A countable dense-in-itself trace can contribute witnesses through the first clause.

## What the category estimate over a fixed ground implies

Suppose K is a transitive ZFC ground and Cohen forcing over K forces the canonical Cohen real to fail Q(x,·), with x and all fixed parameters in K. Use the Σ¹₂ description of failure to choose names in K for the counterexample real and an ordinal-valued ranking of its well-founded tree. Choose maximal antichains deciding each coordinate and each rank label. The condition that a real meet these countably many antichains gives a K-coded comeager Gδ. At every point of this Gδ the readings give a genuine counterexample. A false local rank comparison or tree-membership check would be witnessed by finitely many compatible forcing decisions. This uses the ordinary closed tree presentation with finite oracle tests. A K-coded homeomorphism gives the same conclusion on each K-perfect support when forcing there forces failure. In particular the exact Sacks trace in the earlier example cannot be the trace of such a Π¹₂ section.

Even closedness allows a perfect limit support along an external branch. Assume 0♯ exists, take K=L, and let A consist of reals whose even bits form 0♯. This is a closed Π¹₂ section using the Π¹₂ singleton definition of 0♯. Every relatively open nonempty subset of a K-coded perfect support contains a constructible real, so its intersection with A has empty relative interior. Nevertheless the perfect sets obtained by fixing finitely many even bits form a K-coded refinement tree. Along the external branch 0♯ their intersection is A. Along every ground branch the intersection is disjoint from A. Thus pointwise relative meagerness gives no well-founded refinement rank in this example. A ground closed under all simultaneous trace tests would recognize which finite even-bit prefixes occur and recover 0♯. The example concerns the fixed raw ground.

The remaining case is an uncountable section for which every available nonempty Borel trace stays meager in its closure after the permitted enrichments of the ground. The Fσ presentation supplies compact pieces externally. The argument above does not recover their codes uniformly.
