# Further quotient and coherent-family deductions

27 November 2026. This supplements the fixed-algebra and reflected-bounding notes.

## Simplicity correction

The universal distinct-generic-pair property implies that C has no proper atomless complete subalgebra A. This strengthens the earlier minimality statement and corrects any suggestion that atomic quotients could evade it. For b not in A, pi_A(b) meet pi_A(not b)>0; otherwise b would equal pi_A(b). Take an A-generic K through this meet. Since A is atomless, K is nonground. Two quotient-generic lifts choosing b and not b exist in a common outer universe. They are distinct C-generics with the same A-trace K. Mutual genericity would make (K,K) product generic, which is impossible. The two quotient choices may be atoms; that does not affect the contradiction. Root and strategy 5 proposed this strengthening; strategy 1 checked it.

## HOD of the real extension

The source's explicit Section 8 formula for [a]_E0 uses stage predensity, normalization, and one-factor ccc/Borel reading. It does not use ordinary P squared ccc. Thus the orbit profile is OD in M=L[a], and in M[x] for a Cohen real x.

The profile and H=G intersect C are interdefinable over L. A condition p is in the profile iff pi(p) belongs to H; the projected conditions are dense in C. Hence W=L[H] is contained in HOD^M.

The quotient Q=B/H is weakly homogeneous under the finite-flip group. If b,c survive, then pi(b),pi(c) belong to H, and
pi(b) meet pi(c)=join_gamma pi(b meet gamma(c)).
The ground-generic H meets a summand. Thus b and some gamma(c) are compatible in the quotient. Ordinal parameters are fixed, so every OD ordinal set in M belongs to W. Coding hereditary OD sets by well-founded relations gives HOD^M contained in W. Therefore HOD^M=W. Cohen homogeneity and the same explicit orbit formula yield HOD^{M[x]}=W as well.

Source: https://www.mdpi.com/2227-7390/10/3/491, Section 8, especially its displayed orbit formula and the two normalization cases.

## Exact coherent-family representation

For each alpha<omega_1^L, H chooses exactly one U_alpha from the source stage: distinct stage trees have disjoint projections and the stage projections form a maximal antichain. Let f_alpha be U_alpha's fixed-bit function on omega minus split(U_alpha). This sequence belongs to W. The actual a agrees modulo finite with every f_alpha, so the family is pairwise coherent. That finite-disagreement fact is absolute to W.

In ANY outer universe, a real z agrees modulo finite with all f_alpha iff z is P-generic over L and its C-projection is H.

For the forward direction, agreement says z belongs to a finite flip of [U_alpha] at every stage. Given an old dense D, reflect D and its finite-flip transforms into an appropriate M_alpha. Source clause 3 gives a finite D-cover of the relevant shifted U_alpha, so z meets D. The family of old conditions containing z is a filter: for p,q use the dense set of trees below both or with body disjoint from one, obtained by successive basic portions. Thus z is generic. Reflecting the decision set of each c in C shows that its projection is H.

Conversely a generic with projection H meets the ground join pi(U_alpha)=join_gamma gamma(U_alpha), so belongs to one of these shifted bodies for each alpha. Complete-subalgebra factorization identifies these reals exactly with Q-generics over W.

The quotient is atomless: both immediate splitting portions of any surviving p have the same surviving projection pi(p) and remain incompatible. Thus there is no trivializer in W.

When the retained-model decoder and density bound give a common H for all old-P generics in U, the finer Recognition statement is therefore equivalent to absence in U of an infinite d such that
d is almost contained in split(U_alpha) for every alpha.
Indeed b and a both trivialize the family iff their difference a symmetric-difference b has that property. Conversely flipping a on any such d gives another trivializer. This removes the previous shared-stage-dichotomy dependency, but does not prove the required absence.

## Finite powers of the quotient: independently reviewed

Q is ccc in W, by the complete-subalgebra factorization of the one-factor ccc algebra B. In M=W[G], the OLD poset Q is sigma-centered. For gamma in the countable flip group, let S_gamma consist of q such that gamma(q) belongs to G. Each S_gamma is centered. They cover Q because the orbit of every q is predense, by the quotient homogeneity calculation above.

Therefore every finite power of old Q is sigma-centered in M. An uncountable antichain in Q^n from W would remain uncountable in M, since W to M is ccc. Hence every Q^n is ccc already in W.

This does NOT imply Q^n is bounding. A pair generic for Q squared over W has a common projection H and is not generic for B squared over L. The reflected bounding theorem for B squared cannot be transferred to this fiber.

The independently reviewed finite-power-ccc argument yields ordinal minimality of M/W. The extension is real-minimal: W/L has no new reals, and every new real of M generates a over L by the one-factor Borel canonization. For a new ordinal set X over W, use Q squared ccc to choose a countable antichain of pairs distinguishing its name, and collect the distinguishing ordinals in a countable old set A. Then X intersect A is new over W, hence is a new real code that generates a. Thus M=W[X]. This is the corrected base for ordinal minimality; it does not restore the false claim over L.

## Base visibility countertest

A recognizable base alone is insufficient for self-HOD extraction. Let T in L be a normal splitting Suslin tree that remains Suslin off its generic branch, and take Cohen times T generic (c,H). Set K=L[c] and N=L[c,H]. Countable Cohen forcing preserves ccc of T and of its disjoint-cone products. Consequently T remains countably distributive over K, so R^N=R^K and K=L(R^N) is parameter-free definable in N.

Nevertheless HOD^N=L[H], not N. Cohen homogeneity gives the upper inclusion. For the lower inclusion, the unique old T-branch H remains unique after Cohen forcing. A countable forcing cannot add a cofinal branch to an omega_1-tree: one condition decides nodes at unboundedly many levels, yielding a ground cofinal branch that it forces to be the entire branch. Thus H remains OD in N.

This does not contradict the sufficient criterion requiring a self-HOD base that is also recognizable: K=L[c] is not self-HOD.

## Obstruction to naive class stacking

Suppose N=K[a] is not a set-forcing extension of K, and W is a set ground of N containing K. Then W cannot be an increasing union of inner models W_alpha each a set-forcing extension of K.

Write N=W[G] for a set poset Q in W and choose a Q-name tau in W for a. If W is the proposed union, choose alpha containing Q and tau. G is generic over W_alpha, so a=tau_G belongs to W_alpha[G]. Therefore
N=K[a] subset W_alpha[G] subset N,
and N=W_alpha[G] is a set-forcing extension of K, contradiction.

Thus a relevant class projection must compress unbounded information into a W-set not captured by one initial set-generic invariant factor. Merely stacking the set KL extractions does not supply the missing class-forcing globalization or solve the original question.

