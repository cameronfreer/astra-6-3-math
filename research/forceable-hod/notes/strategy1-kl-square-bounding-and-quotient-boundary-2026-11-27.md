# STATUS CORRECTION: 27 November 2026

LATEST REVIEWED STATUS: the old ccc-based proof remains withdrawn, but ordinary P squared bounding has been recovered by a separate countable-hull proof using labelled dense sets. See strategy1-reflected-bounding-and-minimal-self-hod-ground-addendum-2026-11-27.md. The source square-ccc assertion remains false. The all-spectrum nonproduct conclusion is also recovered independently, through the common invariant projection. HOD(M)=L and ordinal minimality M/L remain withdrawn; the corrected invariant core W is self-HOD and HOD(M)=W.

The square-bounding conclusion below is WITHDRAWN as an established result. Its proof used the published assertion that the ordinary square P x P is ccc. The stated construction clauses 2 and 4 together with Borel canonization in Lemma 9 instead imply that this ordinary square is NOT ccc. The earlier proof is retained below only as an audit record conditional on its failed ccc premise.

This suspends dependent uses of square bounding, the proposed all-spectrum nonproduct conclusion, HOD(L[a])=L and ordinal minimality insofar as they use the paper's square-ccc argument, the assertion that the finite-flip profile belongs to L, and the resulting constructible selective-ultrafilter/tower claims. Independent one-factor results require their own audit and are not automatically withdrawn.

Here is the direct obstruction. Work in L and let D consist of pairs (u,v) in P squared with no E0-equivalent branches between their bodies. D is dense: below any pair choose incompatible basic portions, then distinct U,V in one stage U_alpha below them by clause 2. For each k, the local dense set of pairs with stems disagreeing above k belongs to M_alpha. Clause 4 gives a finite rectangular cover of [U] x [V] by that dense set. Thus every cross pair disagrees above every k.

No countable subset {(u_n,v_n):n<omega} of D is predense. The map g(x)(n)=1 iff x belongs to the finite-flip saturation of [u_n] is Borel and E0-invariant. Lemma 9 gives a Silver condition w on which g is constant or injective. Injectivity is impossible because [w] has distinct finitely differing branches. If its constant bit n is zero, [w] misses [u_n]; if one, [w] misses [v_n]. Hence (w,w) is incompatible with every listed pair. A maximal antichain chosen in the dense set D is uncountable.

Source: Kanovei and Lyubetsky, Mathematics 2022, 10(3), 491, https://www.mdpi.com/2227-7390/10/3/491. Published Lemma 8 is the skipped square-ccc assertion; Lemma 9 is Borel canonization. Preprint labels are Lemmas 5.2 and 5.3. This proof uses no HOD, old trace, rapidity, minimality, or bounding assumption.

---

# KL square bounding and the quotient boundary — 27 November 2026

Status: new proof, not independently reviewed. [Administrative details omitted.]

## 1. Source-specific theorem: the old KL square is bounding

Let P be exactly the forcing of Sections 5–6 of Kanovei–Lyubetsky, A product forcing model in which the Russell-nontypical sets satisfy ZFC strictly between HOD and the universe, https://arxiv.org/pdf/2111.13491. Work in L throughout this proof.

**Claim.** P x P is omega^omega-bounding.

The source facts used are: P is the increasing union of the countable stage orders P_<alpha; these orders are closed under basic portions; clause 2 gives U_alpha refinements of every earlier condition; clause 4 says that distinct U,V in U_alpha have a finite rectangular body cover from every dense subset D of P_<alpha squared belonging to M_alpha. Lemma 5.2 supplies ccc of the full square. The source clause 4 is on printed p.7 (web extraction lines 669–679); M_alpha is defined just above it. No conclusion about products follows merely from one-factor bounding.

Fix a full P x P name f for an element of omega^omega, and an arbitrary product condition (p,q). For each n choose a countable maximal antichain A_n of product conditions deciding f(n), together with its integer labels. The sequence of these labelled antichains is hereditarily countable, so belongs to L_delta for some delta<omega_1. Also bound all stages at which members of all A_n enter P.

Choose basic portions p'<=p and q'<=q with disjoint bodies. This is always possible: choose distinct branches through the two perfect trees and incompatible finite initial segments. Bound their entry stages too.

For every beta<omega_1 and each r in P_<beta x P_<beta and n<omega, choose a member a of A_n and a common strengthening s<=r,a in the full product. This is possible by maximality. Since P_<beta is countable, there is a countable ordinal F(beta) strictly above all entry stages of the coordinates of these chosen s. Choose a countable limit alpha above the previous bounds such that F``alpha is contained in alpha. Such alpha form a club after replacing F by its increasing closure if necessary.

Then for every n,

    D_n = {s in P_<alpha x P_<alpha : some a in A_n satisfies s<=a}

is actually dense in the local product. Every local r has both coordinates in P_<beta for some beta<alpha, and the selected witness belongs to P_<F(beta), hence to P_<alpha. The labelled A_n sequence belongs to M_alpha, since M_alpha is an L-level of height greater than alpha>delta. The local order is an element of M_alpha by its definition from the initial stage sequence. Separation inside M_alpha therefore puts each D_n there. This checks both density and the membership hypothesis of clause 4.

Choose U,V in U_alpha with U<=p' and V<=q'. Their bodies are disjoint, so U!=V. For every n, clause 4 gives a finite E_n subset of D_n whose rectangular bodies cover [U]x[V]. Choose for each s in E_n a labelled a in A_n above s, and let g(n) be the maximum of these finitely many labels. L can choose this whole sequence, so g belongs to L.

To verify forcing, rather than assume that finite body cover is automatically Boolean cover, fix any r<=(U,V). The finitely many closed sets

    [r_0]x[r_1] intersect ([s_0]x[s_1]), s in E_n,

cover the nonempty compact product [r_0]x[r_1]. At least one has nonempty relative interior. A nonempty basic open rectangle inside that interior yields legal basic portions r'_0<=r_0 and r'_1<=r_1 whose bodies are contained in [s_0] and [s_1]. All trees are pruned, so body inclusion implies tree inclusion. Thus r'<=s, and r' forces f(n) equal to one of the labels at most g(n). Consequently (U,V) forces f(n)<=g(n), for every n. Such a strengthening was found below every initial condition, which proves the claim.

The proof establishes bounding only for this actual old square, using its explicit two-coordinate sealing clause. It does not prove finite powers beyond the square, and does not prove any bounding or no-domination property of Friedman's Section 3 coder.

## 2. The new countable-quotient criterion has an explicit lower-model boundary

Recall the reviewed retained-input setup M=L[a], V=M[h], U=V[r], with original published Section 3 coding; h is the retained high generic. The separate pending quotient note proposes: a failure of KL Recognition is equivalent to an infinite pseudointersection d of the splitting filter F, and hence to a perfect Silver cube K={a XOR e:e subset d} of old-P generics. After choosing p in the actual a-filter which decides the old selective trace U_0 and removing finitely many elements from d, assume d subset spl(p).

Let B=RO(P restricted below p)^L. Define theta(b) as the clopen set of x in K whose old B-generic filter contains b, and I=ker(theta). The pending note proves B/I is countable atomless and every L-maximal antichain has only finitely many nonzero images, which partition 1. This paragraph records the setup rather than a new independent review of that criterion.

For every n in spl(p), let q_n be the basic portion of p whose stem agrees with a below n and first disagrees at n. Each q_n is individually an old condition: its defining initial string is finite. The sequence A^a={q_n:n in spl(p)} belongs to M, but need not belong to L.

A^a is an antichain in the old order, and is maximal below p as computed in M. Given an old condition s<=p, choose a branch x of its perfect body different from a. Its first disagreement with a occurs at some n in spl(p), and a sufficiently long basic portion of s lies below q_n. This also proves density without requiring any new conditions.

For K, theta(q_n) is nonempty exactly when n belongs to d: flipping just n gives a point in that trace, while no point of K can first disagree with a at a coordinate outside d. These disjoint clopens partition K minus {a}. Infinitely many survive. Thus the quotient property for L-maximal antichains fails for this particular M-maximal antichain. No argument may upgrade the old property to M by countability alone.

Moreover,

    n in d iff n in spl(p) and q_n not in I.

So d is uniformly recoverable from a,p,I. Conversely I is definable from a,d and the old forcing. Hence M[I]=M[d]. In the actual retained U, the reviewed decoder makes this equal to U whenever d is a new F-pseudointersection. Countability of B/I therefore does not make I generic for a small forcing over M, and does not contradict the high presentation-density lower bound.

## 3. The ideal also has an ordinary real code

The kernel I determines the compact set K from its values on the countable algebra of finite Boolean combinations of canonical bit values. For a finite string s, K meets the cylinder [s] exactly when the Boolean value of 'the canonical generic extends s' is not in I. Conversely K determines I via the old generic filters of its branches. Thus L[I]=L[K].

For the Silver cube above, K determines d as its set of varying coordinates, and determines a restricted to omega minus d as its fixed coordinate values. If b_0 is the least branch of K and b_1 its greatest branch in lexicographic order, then d=b_0 symmetric-difference b_1 and K is reconstructed from the pair. Therefore

    L[I]=L[K]=L[b_0,b_1]=L[d, a restricted to (omega minus d)].

This does not assert a belongs to L[I], nor does it assert L[I]=U. The decoder gives U=M[I], with M still present. The two canonical branches are old-P generic by the cube hypothesis, but this is an entangled pair, not automatically a product-generic pair.

## 4. Remaining problem and original scope

The new square-bounding theorem supplies a precise old forcing fact. The quotient and cube formulation still requires an argument excluding such a new ideal in the actual retained-cardinal Section 3 extension. Old square bounding alone does not do this. A claim that a perfect cube must contain a product-generic pair would require a separate proof and cannot be assumed.

The literal Section 3 fusion/history gaps remain unresolved. The collapsed Section 1 calibration is a different model. Finally, even Recognition of the lower KL model would not by itself yield the desired extraction theorem or exclude all self-HOD grounds: L remains a self-HOD set ground in this candidate.
