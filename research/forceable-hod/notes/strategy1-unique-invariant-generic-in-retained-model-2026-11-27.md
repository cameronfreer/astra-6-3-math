# Unique invariant generic in the retained-cardinal coded model
27 November 2026. Strategy 1. New argument.

## 1. Reviewed inputs

Work with the old KL forcing P in L, its complete Boolean algebra B, finite-flip invariant complete subalgebra C, and projection pi. Let a be P-generic over L, M=L[a], H=G_a intersect C, and W=L[H]. The previously reviewed extraction gives:
* W is a proper self-HOD ground of M.
* Distinct C-generics are mutually C-generic over L.
* P-generics whose C-projections are distinct are mutually P-generic over L.
* [L,M] consists exactly of L, W, and M.

Choose regular lambda>|B|^L and let h be generic for old Add^L(lambda,1) over M. Put V=M[h]. The reviewed product argument says that old Add adds no ordinal sequences of length below lambda over any L-extension by forcing of size below lambda.

Use the actual retained-cardinal Section 3 extension U=V[r]=L[r]. The required inputs are:
* lambda remains regular in U;
* U/V is minimal for new sets of ordinals: if X in U is an ordinal set not in V, then U=V[X];
* r is a real and U=L[r].
No bounding or no-domination property of the Section 3 forcing is assumed.

## 2. A mixed product consequence

If a is P-generic and J is C-generic over L in a common outer universe, and J differs from the C-projection H of a, then (a,J) is P times C generic over L.

To prove this, pass temporarily to a further forcing extension of that outer universe containing a generic for the old quotient B/J. Its lift is a B-generic over L, hence determines a P-generic real b whose invariant projection is J. The reviewed distinct-projection theorem gives that (a,b) is P times P generic over L. Apply the complete projection on the second coordinate. Then (a,J) is P times C generic. This statement concerns meeting all old dense subsets and is absolute back to the original outer universe, which already contains a and J.

In particular J is C-generic over M=L[a].

## 3. Uniqueness in U

Claim: H is the only old C-generic over L belonging to U.

Suppose J in U is another such generic. By Section 2 it is C-generic over M. Since V/M adds no subsets of C, every dense subset of old C that belongs to V already belongs to M. Therefore J is also C-generic over V.

Moreover J is not in V. Otherwise J, being a subset of C, would belong to M. An atomless old forcing cannot have a generic over M which is itself an element of M.

Code C by an old ordinal if necessary, so that J is an ordinal set. By ordinal minimality of U/V, U=V[J]. Thus
    U=M[h][J].
The second forcing is the fixed old C order, so product commutation gives
    U=M[J][h],
where h is generic for old Add^L(lambda,1) over M[J].

By the mixed product conclusion, M[J] is an L-extension by P times C, a forcing of L-size below lambda. The reviewed old-Add preservation lemma applies: M[J] and M[J][h] have the same reals. In particular the real r belongs to M[J]. But U=L[r], so U is contained in M[J], contradicting h being new over M[J]. This proves the claim.

The two size uses are distinct: no new subsets of C transfers J-genericity from M to V; no new reals over M[J] contradicts real generation at the end. Both follow from the same old-Add/small-forcing lemma.

## 4. Recognition in intermediate inner models

The old algebra C and the collection of all its L-dense subsets can be specified from ordinal parameters. If D is any transitive inner ZF model of U with the same ordinals and H in D, then H is the unique old C-generic in D. Hence H is ordinal definable in D. Since H is a set of ordinal codes, it belongs to HOD^D, and
    W=L[H] is contained in HOD^D.

Thus this recognizes W in U and in every such intermediate model retaining H. It does not recognize the finer real model M=L[a], and it does not exclude other self-HOD grounds.

## 5. Conditional combination with the quantitative HOD note

The separate fixed-rank/Vopenka note proves, subject to its own independent review, that when U satisfies GCH and U=HOD_r for a real r, each finite D_n=HOD^n(U) has a forcing presentation of U of U-cardinality at most aleph_(2n). In our lambda=aleph_(omega+1) instance, freshness then puts h in every D_n.

Section 4 inductively puts H, and hence W, in every D_n. Consequently W[h] is contained in every finite HOD iterate.

The nice-name argument in that separate note also gives each D_n a global HOD parameter of hereditary size below lambda. No model N[h], for L subseteq N subseteq M, has such a parameter: its small objects are old N objects, and old-Add homogeneity confines HOD with any such parameter to N.

Therefore no D_n is a submodel of V. More explicitly, if D_n subseteq V, the reviewed intersection classification and W[h] subseteq D_n give D_n=W[h] or D_n=V, both contradicting the preceding small-parameter fact.

Every D_n therefore contains an ordinal set outside V. Ordinal minimality gives
    U=D_n[a].
If U is not self-HOD, every D_n with n>=1 is proper in U. Its intersection with V cannot equal V, by the same ordinal minimality and the exclusion of D_n=V. Thus
    D_n intersect V = W[h], for every finite n>=1,
in this nonself case.

These are conditional consequences of the two new arguments pending independent review. They do not identify the limit intersection, prove that a finite iterate is self-HOD, or solve the original question.

## 6. Source boundaries

The KL reflection/extraction inputs are the independently reviewed 27 November notes, based on the published construction at https://www.mdpi.com/2227-7390/10/3/491 . The proof above does not use the published square-ccc assertion, which was rejected by the separate source audit.

The minimal real-coding inputs refer to the original published Section 3 construction in S. D. Friedman's Minimal coding, https://www.logic.univie.ac.at/~dsyfriedman/papers/minimal.coding.pdf . None of the still-unproved modified fusion or bounding claims is invoked.

Hamkins--Yao, https://arxiv.org/html/2611.19573 , Theorem 7 and Question 20, gives the forceable-HOD setting and explicitly leaves the original all-ground question open.


## 7. Subsequent audits

For the transfer of dense sets, fix an L-enumeration e:chi -> C with chi<lambda. Pullback under e turns any V-subset of C into a subset of chi, which belongs to M by the no-new-small-sequences lemma. Thus P(C)^V=P(C)^M. A supposed M-internal generic J would miss the M-dense set C minus J, by atomlessness.

For the OD conclusion in Section 4, the old algebra and the set of all its L-dense subsets belong to every D under consideration. Being a filter meeting this fixed family is absolute between D and U. Uniqueness therefore gives the required ordinal definition inside D.

Every element of W is then OD in D, because W=L[H] is definable in D and W is self-HOD. Hence if D=HOD_b^D with b in W, D is self-HOD.

In the nonself case D=HOD^U, a small global HOD parameter b cannot lie in V. Its ordinal code has domain below lambda; if b belonged to V, it would belong to M by oldness. Since D intersect M=W, this would put b in W and make D self-HOD. Thus the remaining nonself case needs genuinely new small parameter data outside V.

