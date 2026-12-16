# Minimal real submodels and limits of generator-rank descent
27 November 2026. Strategy 1. New checks for the small parameter in a crossing ground.

## 1. The valid intersection dichotomy

Suppose N=L[z] is minimal over L for sets of ordinals: every ordinal set x in N but not L satisfies N=L[x]. Let D be any transitive inner model of ZF with the same ordinals, in a common outer universe. Then
    D intersect N = L, or D intersect N = N.

No ZF assumption on the intersection is needed. If the intersection has a nonconstructible set, take such a set y of least rank. All members of y belong to L. Choose a level L_theta containing them and its canonical L-enumeration e:delta -> L_theta. The ordinal code x={xi<delta:e(xi) in y} belongs to both D and N by Separation and is not in L. Minimality gives N=L[x] subseteq D.

If N is only minimal for reals, this argument does not apply to a shared ordinal set which is not a real. The reviewed KL example is the countertest: M=L[a] is real-minimal but has the proper no-new-reals intermediate W. Thus W intersect M=W.

The dichotomy presupposes the existence of an appropriate minimal L[z]. It does not construct one from a global HOD parameter.

## 2. A global HOD parameter is not a constructibility generator

Use the extracted W=L[H], a self-HOD extension of L adding no countable sequences. Let c be Cohen over W.

The unique old C-generic H remains unique after countable forcing. One proof uses the Souslin-tree presentation of C: a countable forcing cannot add a new cofinal branch through an old omega_1-tree, since one condition deciding unboundedly many branch nodes determines the branch in the ground. Thus W is definable in W[c] from ordinal parameters.

It follows that
    W[c]=HOD_c, and HOD^{W[c]}=W.
The first equality uses the definable self-HOD core W and evaluation of its names from c. The second uses Cohen homogeneity for containment in W, and definability of W for the reverse containment.

Nevertheless W[c] is not L[c]. Product genericity gives H notin L[c]. In fact W[c] and L[c] have the same reals: every nice Cohen name for a real is coded by a countable sequence, and W/L adds no such sequences.

Hence even a real global HOD parameter, together with a uniquely recognized self-HOD core, need not generate the universe over L.

## 3. There need not be a minimal L[z] to choose

In the preceding W[c], every real is in L[c]. If z in L[c] is not in L, then L[z] is an intermediate Cohen extension of L. Its complete Boolean algebra has a countable dense set, obtained by projecting the countable dense set of the Cohen algebra. On the nontrivial generic part it is atomless, hence forcing-equivalent to Cohen forcing.

Write L[z]=L[d] with d Cohen over L. The even and odd coordinates of d are mutually Cohen generic. Therefore L[d_even] is a proper nontrivial intermediate model of L[z]/L.

Consequently W[c] contains no nontrivial ordinal-minimal real-generated model L[z] over L. This does not mean it contains no minimal intermediate model: its extracted core W is minimal and adds no reals. Searching only among L[z] would miss that core.

## 4. Proper grounds do not give strict HOD-parameter rank descent

Let c,d be mutually Cohen over W. Both W[c] and W[c,d] are nonself-HOD, have W as HOD, and have a real global HOD parameter. No parameter of finite rank can help, because every hereditarily finite set is already ordinal definable. Thus the least possible rank of a global HOD parameter in both models is exactly omega.

Yet W[c] is a proper ground of W[c,d]. Both retain the same unique H. So unique recognition of H, a proper ground relation, and the quantitative small-parameter lemma do not imply strict decrease of this rank.

The ordinary version over L gives real-generated examples L[c] subsetneq L[c,d] with the same property. The version over W keeps the nontrivial recognized self-HOD core but is not real-generated over L. This scope difference is deliberate.

These examples concern arbitrary proper grounds. They do not by themselves refute a theorem specifically about the operation D=HOD^U.

## 5. Jensen tests: minimality and internal self-HOD are not upward definability

The ordinary Jensen singleton extension L[j] is already self-HOD: j is its uniquely specified Jensen real. It is also minimal for ordinal sets. Carl--Schlicht--Welch, Theorem 3.13, explicitly supplies the ordinal-set argument, using the countable-chain condition of the square of the original Jensen forcing. This is a different forcing from the KL finite-flip forcing whose square-ccc assertion was rejected in our earlier audit.

Now use the countable finite-support product of ordinary Jensen forcing. Kanovei--Lyubetsky, arXiv:1408.3901v2, Theorem 1.1, proves that its coordinate Jensen reals form a countable Pi^1_2 set with no OD members. Each individual model L[j_n] is nevertheless an ordinal-minimal self-HOD model.

Thus a self-HOD minimal L[z] can be contained in a larger model D while z is not OD in D. Definability of the particular submodel is a separate requirement. If L[j_n] were OD in the product model, its uniquely specified internal Jensen real would be OD there, contradicting the theorem.

The full countable product is weakly homogeneous: move the finite support of one condition away from the finite support of another by a coordinate permutation. Its HOD is therefore L. A proper infinite coordinate subproduct has the same properties. Both the full extension and that proper ground are generated by a real coding their countable generic sequences, and both have least HOD-parameter rank omega.

This supplies the complementary test to Section 3: there can be many minimal real-generated self-HOD submodels, but no definable way to select the relevant one from their mere existence.

This is the ordinary set-generic Jensen singleton/product construction, not the class-coded Jensen model analyzed by Zadrozny. No unverified parameter-rank statement about that class-coded model is used.

## 6. Even a universal descent along actual HOD steps is impossible

Hamkins--Yao, Section 13, states that McAloon's model is a set-forcing extension L[G] and that HOD^omega there satisfies ZF+not-AC. Every finite HOD iterate is a ZFC ground, by their Theorem 7 and the intermediate-model theorem.

Every finite HOD step must be proper: a self-HOD finite iterate would make the sequence constant from then on and its intersection a ZFC model. Hence there is an infinite strict sequence of actual HOD steps in the forceable-HOD case.

Each finite iterate has a least ordinal rank for a global HOD parameter. These ordinals cannot strictly decrease at every step; indeed nondecreasing steps must occur infinitely often. More generally, no ordinal-valued complexity can universally strictly decrease along every proper HOD step in the forceable-HOD setting.

This does not rule out a special descent theorem for the retained Section 3 model. It shows that such a theorem needs a new structural hypothesis beyond set-forceability and the availability of small HOD-parameter presentations.

## 7. What remains for the actual crossing ground

The quantitative argument and unique H give a genuine restriction: if D is a nonself crossing ground in U containing H, then no global HOD parameter for D can lie in W, because W is definable in D and is self-HOD.

For D=HOD^U in the reviewed retained setup, the small parameter b lies outside V: if b were in V, its size below the retained lambda would put it in M; the intersection D intersect M=W would then put b in W, making D self-HOD. Thus a nonself D needs genuinely new small data.

The preceding countertests do not decide whether that new data in the actual Section 3 model has a special minimal degree or definability property. They exclude inferring it from the current abstract hypotheses alone.

## Sources

* Carl, Schlicht, Welch, Recognizable sets and Woodin cardinals, Theorem 3.13: https://www.math.uni-bonn.de/people/schlicht/Recognizable%20sets%20and%20Woodin%20cardinals.pdf .
* Kanovei, Lyubetsky, A countable definable set of reals containing no definable elements, revised Theorem 1.1: https://arxiv.org/html/1408.3901 ; PDF https://arxiv.org/pdf/1408.3901 . The PDF identifies the revision as September 2018; its header also notes an updated product density-preservation proof.
* Hamkins, Yao, The contingent HOD dichotomy, Theorem 17 and the paragraph immediately following it, and Questions 18--20: https://arxiv.org/html/2611.19573 .

All uses of the extracted W and the actual retained model are conditional on the independently reviewed hypotheses in the 27 November recovery notes. This note does not solve the original all-ground question.

