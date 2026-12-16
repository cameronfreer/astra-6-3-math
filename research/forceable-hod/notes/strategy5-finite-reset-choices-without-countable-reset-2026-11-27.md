# Finite reset choices need not have a common countable choice

27 November 2026. The finite-orbit example below rules out a shared-reset certificate, not compatible quotient maps. Its mixed extension also has a proper-image map and still admits common sealed levels.

## 1. The countable family of nice kernels

Let kappa be regular uncountable and kappa^{<kappa}=kappa. Identify a digit alphabet D of size kappa with omega times 2 times kappa, and let T=D^{<kappa}. For i<omega define

    h_i(m,b,xi)=(m, b xor indicator(i>m), xi).

Thus h_0 is the identity. These are commuting involutions. Every finite family fixes d_M=(M,0,0) when M is at least all its indices, but the full family has no common fixed digit.

Partition D into pairs (a_beta,b_beta), one for each 1<=beta<kappa. Define an automorphism g_i of T as follows. On a node whose first digit is a_beta or b_beta, swap that first digit. If the node has length greater than beta, also apply h_i to its digit at coordinate beta. Leave all other coordinates unchanged. Fix the root.

The index beta is unchanged when its first-digit pair is swapped. Hence each g_i is an involution, and the actions commute with taking predecessors. The different g_i also commute, although that is not needed below.

Let E_i be its finite-orbit relation: s E_i t iff t=s or t=g_i(s). Each E_i is nice. Given a quotient extension above the class of s, its representative has predecessor s or g_i(s); in the latter case apply g_i to obtain a representative above s. The quotient is normal, less-than-kappa closed and kappa branching. One can see this directly by choosing the representative in each a_beta cone: the quotient has one root successor per pair, and each resulting cone is a full kappa-branching tree.

The kernels are pairwise distinct even on every tail of levels. If i<j, choose a coordinate-beta digit with first component m=i. Then h_i fixes it and h_j moves it. At a node of length beta+1 in the a_beta cone, g_i and g_j give different nodes in the b_beta cone. Choosing beta above any prescribed bound proves tail distinctness. All kernels are proper and nontrivial.

## 2. Every finite family has a common successor choice

For a finite I subset omega choose M>=max I and set

    sigma_I(t)=t followed by d_M.

Since h_i(d_M)=d_M for all i in I, g_i commutes with sigma_I at every NONROOT node. The only potentially new affected coordinate is beta when the old node has length beta, and that is precisely where h_i fixes the appended digit. At the root its E_i-class is a singleton, so congruence imposes no cross-node condition. Thus sigma_I is congruent for every E_i in I. No commutation with g_i at the root is asserted.

The same argument works on any common cofinal restriction of the old levels. Extend a node to the next retained level by filling the gap with d_M. The resulting strict extension choice is congruent for the finite family.

Every old node already has full bounded lifting for E_i, since E_i is nice. Thus the finite reset choices satisfy the lifting part of the shared-reset certificate as well.

## 3. The countable family has no common strict extension choice

Let C be any unbounded set of old levels. Suppose tau assigns to every node on C a strict extension and is congruent for all E_i. In particular this covers a common successor choice on T restricted to a club, or a choice after deletion of any bounded initial segment.

Choose 1<=beta in C. Let u and v have length beta, start with a_beta and b_beta respectively, and have identical remaining digits. Coordinate beta has not yet been specified, so

    g_i(u)=v for EVERY i.

Congruence forces tau(u) E_i tau(v) for every i. Their first digits differ, so they cannot be equal; consequently tau(v)=g_i(tau(u)) for every i. The relation E_i also forces their lengths to agree. Write d for the coordinate-beta digit of tau(u), which exists because tau(u) strictly extends u.

For i=0, the coordinate-beta digit of tau(v) is d. For arbitrary i it is h_i(d). Hence d would be fixed by every h_i. If d=(m,b,xi), the index i=m+1 flips its middle digit, a contradiction.

No quotient isomorphism was used in this proof. Changing any output isomorphism cannot alter the obstruction. If actual quotient maps commuted with one strict extension operation, that operation would be congruent for their kernels, so no choices of those maps produce such a common operation.

The statement is invariant under one common tree isomorphism and survives common cofinal restrictions. It is not a claim about every possible independent presentation of abstract Boolean algebras on unrelated trees. The local kernels are given simultaneously on this T. If countably many individual club domains are used, their common intersection is club, so the obstruction applies there.

## 4. Compatible maps nevertheless exist for the whole family

Choose any full quotient-tree isomorphisms psi_i:T/E_i->T and put f_i=psi_i pi_i. Each full branch map is continuous, open and onto X=[T], with fibers of size two.

For these orbit relations the full fibers are literally the two-point orbits. Their first digits already decide whether the representative is x or g_i(x), so there is no changing orientation at higher levels. Niceness gives the open cone-image formula. The full source and quotient presentations give surjectivity.

The full space X is kappa-Baire, and each finite fiber is discrete and kappa-Baire. The reviewed open-map omega theorem therefore supplies, for any at most kappa dense-open seals, a dense selected level Q of size kappa with f_i[Q]=Q and all finite fibers selected, for every i simultaneously.

Thus even arbitrary fixed quotient isomorphisms for this finite-orbit family have compatible sealed levels. The failure in Section 3 concerns only the shared-reset certificate.

There are also explicit quotient maps preserving a simple dense level. Choose a bijection theta from the pair indices beta to D. Map the a_beta representative's first digit to theta(beta), leaving its tail unchanged. For a branch in the b_beta cone, first apply g_i to select the a_beta representative, then use the same map. This f_i changes only coordinate 0 and possibly coordinate beta. The dense kappa-sized set of branches eventually equal to one fixed digit is invariant onto under all these maps, with its complete finite fibers. Arbitrary seals use the preceding omega theorem.

## 5. A proper-image mixed example

For this section also assume the normal kappa-Aronszajn tree used in the restart construction. Put A={d_m:m<omega}. Use the allowed-reset construction with reset digits in A, and identify its source with T so that every input d_m is a designated live reset whose output is d_m. Call its full branch map r_A.

Its full image is

    Y_A={x in X:{alpha:x(alpha) in A} contains a club}.

This is a proper dense kappa-Baire subspace of X. Its complement includes branches with a club of a fixed digit outside A. The same club fusion shows that Y_A contains no ambient kappa-comeager subset of a nonempty cone.

The restriction r_A:Y_A->Y_A is continuous, open and onto with kappa-Baire fibers. For any target in Y_A, fix a club of its A-positions and take the matching designated input resets there. Live nodes lift the bounded gaps, and pending limits can take the next prescribed A-reset. Interleaving this lift with dense fiber requirements proves the category assertion and full-fiber density.

Use the EXPLICIT canonical maps f_i from the last paragraph of Section 4. Each changes only two coordinates on an individual branch, though the second coordinate beta is not globally bounded across branches. Each preimage likewise agrees with the target on a tail. Consequently all f_i preserve Y_A in both directions. Their restricted maps are open and onto with their complete finite fibers, since

    f_i[U intersect Y_A]=f_i[U] intersect Y_A

for every open U.

The common-space theorem on Y_A supplies dense sealed levels compatible with r_A and every f_i. Common X cannot be used for this family because r_A is not onto X. A common congruent strict extension choice cannot be used because the E_i subfamily already rules it out. The common subspace Y_A handles the mixed family nonetheless.

Every finite mixed family even has an eventual common live reset. Choose M at least all its finite-orbit indices. The map r_A commutes with appending d_M, and the canonical f_i do so above the root because h_i(d_M)=d_M. Bounded root behavior does not affect the tail shared-reset certificate. The corresponding reset successor is live for r_A and all nodes are live for each nice E_i.

## 6. A persistent property of the finite maps

For the explicit f_i, each x and f_i(x) agree on a tail. Thus every preimage of a target y also agrees with y on a tail. Every subset B of X invariant under changing a bounded initial segment satisfies f_i[B]=B. If B is used as a new common space, the same cone-image equality proves that f_i restricted to B is open, and its full finite fibers are unchanged.

This property persists under arbitrary intersections of such spaces, whether or not those intersections remain Baire or dense. Hence later club-block marker refinements automatically retain these finite maps. It needs no common congruent successor and no uniform bound on how far an individual f_i changes a branch.

More generally, an eventually-equal-saturated selected level Q is invariant onto under EVERY surjective map f:X->X with f(x) eventually equal to x. Forward images stay in the equivalence class; any preimage of y belongs to that class too. Under kappa^{<kappa}=kappa each eventual-equality class has size kappa, so saturating a kappa-sized level need not enlarge its size. Meeting seals inside a saturated level still requires the earlier invariant-core argument; arbitrary saturation of an already sealed level need not preserve its seals.

This is a genuine persistent certificate for the displayed finite part. It is not an arbitrary-kernel certificate: if f(x) eventually equals x for every x, then every pair in ker(f) is eventually equal. A finite-orbit relation arising from an automorphism with unbounded changes may fail this necessary condition.

## 7. Scope

These examples refute compactness of the common-reset certificate: finite availability does not imply availability for the countable family, even after arbitrary bounded deletion or common club restriction. They do not refute compatible levels. The pure finite-orbit family is handled on X, and the mixed family is handled on Y_A.

They also do not show that a fixed common subspace is available for every new surviving relation. The earlier successor-coordinate obstruction rules out that shortcut. The remaining construction problem is a certificate that can be maintained while choosing and later continuing maps for arbitrary actual subalgebras.
