# Small-ground parameter localization and a fresh-row test

Date: 2026-11-27. Strategy 5 research note. This is a local theorem and two boundary tests, not a solution of the forceable-HOD/self-HOD-ground problem. The original uniform-ground source was freshly checked. The illustrative product below is not the proposed coordinated selector/compressor construction.

## 1. A definable-ground transfer lemma

Let B be a transitive inner model of ZFC, let Q in B be weakly homogeneous, and let V=B[G] for a B-generic G subset Q. Suppose D is an inner model of V definable in V from a parameter r in B and ordinal parameters. Then

    HOD^D is contained in B.

First let x be an ordinal-definable subset of an ordinal in D. Relativize its defining formula to the definition of D. In V this defines x from r and ordinals. Weak homogeneity implies that every sentence with these old parameters is decided by the top condition. The set of ordinal bits selected by the forcing relation is a set of B, and equals x. No definability of B in V, and no containment B subset D, is needed.

For general x in HOD^D, use D's canonical HOD well-order to form an ordinal-definable well-founded extensional ordinal code for the transitive closure of {x}, with a marked root. That code is in B by the first paragraph. Its absolute Mostowski collapse puts x in B.

Consequently, if a particular h belongs to D but not B, then h is not in HOD^D. If h is a set of ordinals, it is not even OD in D.

The hypothesis is about the parameter defining D in the final V. It is not enough that D had an old definition in some smaller intermediate universe.

## 2. Localizing all parameters for a fixed small-ground window

Assume additionally that lambda is a regular uncountable cardinal of B, Q is <lambda-distributive in B, and delta is an infinite ordinal such that

    |P(delta)^B|^B < lambda.

Consider a ground D of V whose presentation has a D-dense forcing set of D-cardinality gamma, where the ordinal gamma is at most delta. Replace the presentation by a forcing order on gamma. Here smallness is measured using an actual dense presentation in D; it is not merely a bound on the size of the old order after some further collapse in V.

The ground-definability theorem gives a definition of D from r=P(gamma)^D, together with ordinal parameters if needed. This is the standard successor-cardinal version of the parameter (<eta 2)^D, for eta=(gamma^+)^D. Equivalently the published theorem permits P(P)^D. Coding an order on the infinite cardinal gamma uses the canonical ordinal pairing and does not add a new parameter outside r and the ordinals.

Distributivity first gives P(gamma)^V=P(gamma)^B. Thus r is a subset of the old B-set P(gamma)^B. This set has B-size less than lambda, so distributivity a second time gives r in B. Section 1 therefore applies simultaneously to every ground in this window:

    HOD^D is contained in B.

The size bound on P(delta)^B is essential to this proof. A low rank bound for r alone does not suffice.

Source: Fuchs--Hamkins--Reitz, *Set-theoretic geology*, arXiv:1107.4776v2, pp. 3--4, especially the paragraph following Lemma 8 and Theorem 12. It explicitly reduces the successor version to P(gamma)^D and states the P(P)^D parameter for set-forcing grounds.

https://arxiv.org/pdf/1107.4776

## 3. Capturing a fresh row

Let h subset lambda be in V minus B. Suppose cf^V(lambda)>delta and every bounded initial segment of h is in L. Then every ground D in the preceding window contains h.

Indeed V=D[K] has a dense forcing presentation of size at most delta. For each alpha<lambda choose a condition in K forcing the name for h restricted to alpha to equal its actual value, which is in L and hence D. One condition occurs for cofinally many alpha, because cf^V(lambda)>delta. In D take the union of all initial segments which that condition decides to old values. Compatibility makes the union a function, and the cofinally many correct decisions make it exactly h. Therefore h belongs to D.

Combining this with Sections 1--2 gives h in D minus OD^D for EVERY ground in the fixed window, including grounds incomparable with B. In particular all such D are nonself-HOD.

The freshness premise can be weakened to bounded initial segments in a common inner model known to be contained in the grounds under consideration. L is a convenient automatic common model. Freshness alone proves membership, not non-ODness.

## 4. A concrete product illustration

Over L take product-generic g,h for R times Add(lambda,1)^L. Here R is a set forcing of L of size less than lambda, lambda is regular uncountable in L, and choose an infinite bound delta with

    delta < lambda and |P(delta)^{L[g]}|^{L[g]} < lambda.

Such a choice can be arranged before forcing by taking lambda sufficiently large relative to R and delta; this is only a fixed set-sized window. Put B=L[g] and V=L[g,h].

The literal old order Add(lambda,1)^L is weakly homogeneous over B: its old bit-flip automorphisms still move any two old conditions to compatibility. Easton's lemma, applied to R (lambda-cc) and the old <lambda-closed Cohen order, shows that this old order is <lambda-distributive over B. Reordering the product also shows lambda remains regular in V. The row h is new over B, while h restricted to every alpha<lambda belongs to L.

Sections 1--3 now apply. This proves uniform non-ODness of h in all delta-small grounds without asserting that they contain B. It does not exclude the larger ground L. The separate small-ground-interval realization over L gives a stronger structural classification in its particular product setup; the present argument instead isolates a general parameter criterion over arbitrary B.

For the Easton lemma used here: if P is lambda-cc and Q is <lambda-closed, P forces that the literal old Q is <lambda-distributive. One proves this by simultaneously deciding each coordinate of a short name along a maximal P-antichain, fusing the fewer-than-lambda Q-refinements. Regularity of lambda bounds the total recursion. A primary exposition with this convention is Lemma 6.6.13 at the following source.

https://home.mathematik.uni-freiburg.de/maxwell/coursenotes-settheoryandindependenceproofs.pdf

## 5. Why the same certificate cannot work at unbounded heights

Suppose a fixed V has nontrivial presentations V=B_lambda[G_lambda] at unbounded regular cardinals lambda, with each forcing weakly homogeneous and <lambda-distributive over B_lambda, and each B_lambda a proper inner model. Then V is not HOD(p) for any set p.

Fix p. Choose such a lambda above the V-cardinality of the transitive closure of {p}. In V choose a well-founded extensional relation on an ordinal mu<lambda coding this transitive closure, with a marked root. By <lambda-distributivity, its ordinal code is in B_lambda. The absolute collapse gives p in B_lambda. Homogeneity now puts every ordinal set OD from p in B_lambda, and the same hereditary coding argument gives HOD(p)^V subset B_lambda. Since B_lambda is proper, V is not HOD(p).

Thus repeating the ambient homogeneous/distributive certificate at unbounded heights rules out the forceable-HOD prong. This conclusion does not require a single fixed base, a class product presentation, or a uniform definition of the B_lambda. It is an obstruction to this particular sufficient criterion, not to all methods of proving non-ODness in grounds.

## 6. Freshness survives coding into a self-HOD ground

There is a direct countertest to dropping Section 1. Begin with h Add(lambda,1)^L-generic, lambda regular uncountable. By Reitz's continuum-coding construction, started above a sufficiently high rank, obtain a class-forcing extension D of L[h] satisfying the Continuum Coding Axiom and preserving V_{lambda+2}^{L[h]}. In particular lambda remains regular, h remains fresh over L, and D=HOD^D.

Now add a Cohen real c over D and put V=D[c]. Then D is a countable-forcing ground of V, but h is OD in D. High continuum codes for every old set survive the small Cohen forcing, so D is memberwise contained in HOD^V. Every set of V is definable from c and an old name, hence V=HOD(c). This countertest itself belongs to the forceable-HOD prong, yet contains a small self-HOD ground with the fresh row.

The source is Reitz, *The Ground Axiom*, Theorem 13 and its proof (PDF pp. 12--13): the construction can preserve any specified initial rank while forcing CCA. The proof, not only the theorem's GA conclusion, supplies CCA. CCA implies self-HOD, and its arbitrarily high codes supply the preservation statement after the final small forcing.

https://openlab.citytech.cuny.edu/jonasreitz/files/2024/06/GroundAxiomPaper.pdf

## 7. Relevance and outstanding work

The theorem isolates a genuine sufficient condition for ground-internal non-ODness: the final definition parameter of the ground is old with respect to a homogeneous presentation that still adds the row. It covers incomparable grounds and does not require capturing a fixed nonself core in all of them.

It has not been verified for the actual coordinated selector/compressor family. The class-coding example shows that freshness and preserved regularity do not supply the missing condition. Section 5 shows that applying the full ambient homogeneous/distributive version at arbitrarily high ranks is too strong for the original problem. A viable ground-dependent witness scheme would need weaker, ground-specific symmetry or another internal non-OD argument compatible with one global HOD parameter.
