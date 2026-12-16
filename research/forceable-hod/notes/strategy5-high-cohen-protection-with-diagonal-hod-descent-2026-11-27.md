# High Cohen protection and the diagonal HOD descent

Date: 27 November 2026. Strategy 5. Proposed simultaneous theorem, conditional on the previously checked finite-column construction, its omega intersection lemma, and the small-ground interval theorem. The elementary combination and density bounds are proved here.

## 1. Hypotheses and construction

Work over L. Let D_0=L[G] be the diagonal finite-column extension, with

    HOD(D_k)=D_(k+1),
    D_omega=intersection_{k<omega} D_k,

where D_omega is the complete-subalgebra intermediate model established by the countably distributive intersection lemma. Let B be the FULL Boolean completion in L of the forcing producing D_0. Fix a regular cardinal chi of L strictly above |B|^L and above all the finite-column coding blocks. Let h be Add(chi,1)^L-generic over D_0, and set V=D_0[h].

The choice above the full completion is deliberate: the argument about small grounds needs preservation of the old Boolean algebra and of its complete subalgebras, not merely a bound on the last iterand.

Since B is small relative to chi, chi remains regular. Easton's lemma makes the old Cohen forcing <chi-distributive over D_0. Its order is ordinal-definable from chi, by referring to L, and it remains weakly homogeneous.

## 2. Exact HOD sequence

Homogeneity and ordinal-definability give

    HOD(V) subseteq HOD(D_0)=D_1.

The uniform indexed GCH decoding of D_1 inside D_0 uses only the bounded coding blocks below chi. The high forcing preserves those codes, their relevant cardinals and power sets, and their single uniform indexed decoding. Hence D_1 is memberwise contained in HOD(V). Therefore

    HOD(V)=D_1.

It follows inductively that HOD^k(V)=D_k for every positive finite k. At omega, the defining intersection is D_omega. This is an equality of the actual models; it is not an assertion that HOD(D_omega)=D_omega.

## 3. Every small ground is nonself-HOD

Apply the small-ground interval realization theorem to V=L[G,h]: every set ground D of V whose forcing presentation has V-density below chi has the form

    D=N[h], where L subseteq N subseteq D_0.

For clarity, the key inputs of that theorem are these. L-freshness of h and final regularity of chi force h into any such ground. Thus the intermediate-model theorem applies above L[h]. The old small Boolean algebra B retains its completeness, and the high Cohen forcing adds no new subsets of B, so the relevant complete subalgebra already belongs to L. The corresponding intermediate model is N[h].

Here h remains a new generic for the homogeneous old Cohen order over N. Hence HOD(N[h]) is contained in N, and N[h] is not internally self-HOD. No containment D_0 subseteq D is assumed.

## 4. No small further forcing makes V self-HOD

Suppose Q in V has a dense presentation of V-cardinality delta<chi. Replace it by an isomorphic order on an ordinal below chi. Its order relation is a short ordinal set and thus belongs to D_0, by the <chi-distributivity of the high Cohen forcing over D_0.

If K is Q-generic over V, the two old factors commute:

    V[K]=D_0[h][K]=D_0[K][h].

The old Cohen order is still homogeneous in D_0[K], and h is a new generic over that model. Consequently HOD(V[K]) is contained in D_0[K], so V[K] is not self-HOD.

This applies to arbitrary small Q after replacing it by its small ordinal presentation; Q need not have been originally presented in D_0. The conclusion concerns forcing DENSITY, not the hereditary size of an arbitrary large presentation.

## 5. Uniform internal quotient sizes versus total ground sizes

Put tau=|P^0|^L. In the diagonal construction tau can be bounded by (lambda^+)^L, where lambda=sup_n lambda_n. For every k<=ell<=omega, the complete-subalgebra quotient representing D_k over D_ell has a dense presentation of size at most tau: project the old dense product presentation to the appropriate algebra and take its quotient. The old tau-enumeration remains available in the intermediate model. This statement does not require that D_0 preserve tau as a cardinal.

Thus every individual HOD step, and even D_k over D_omega, has a uniform old bound tau<chi.

By contrast, for every positive finite k and for k=omega, the minimum forcing density for V over D_k is EXACTLY chi. The upper bound is obtained by composing the quotient for D_0/D_k, of size at most tau, with Add(chi,1)^L, of old size chi. The lower bound follows from freshness: h is not in D_k, whereas every ground of V of density below chi must contain h. All the D_k are intermediate set grounds, so the comparison is between actual forcing presentations.

Taking HOD therefore leaves the protected small-ground window immediately. There is no contradiction between uniformly small INTERNAL HOD quotients and the lower bound on the TOTAL quotient from D_k to V.

## 6. Scope for the original problem

V is constructible from a set, hence belongs to the forceable-HOD side of the dichotomy. Nevertheless L remains a self-HOD set ground of V. This example gives an arbitrarily high size window of nonself-HOD grounds and nonself-HOD further extensions, together with the controlled finite and omega HOD descent. It does not remove the self-HOD ground and is not a counterexample to the original implication.

The intrinsic HOD of D_omega remains unresolved in the current construction. The alternatives and sharp first possible non-OD ordinal at lambda^+ are recorded separately.
