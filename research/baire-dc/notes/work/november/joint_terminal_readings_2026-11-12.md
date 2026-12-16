# Joint terminal readings using an exit-parity control

Use the actual bounded-head comparison from `arbitrary_terminal_sides_2026-11-12.md`. The original ground is M. The comparison ground W contains increasing compact nowhere-dense K_j, their union L, and the countable forcing P whose sides are K_j restricted to finite exact fronts. Its conditions are also conditions of full H_W=UM^W. The name y is the exit-parity Cohen real obtained from points r_i outside L converging to an old point r_infty retained by an initial p_*.

This note extends the escaping-extension theorem to jointly continuous terminal side readings K(z,y), where z is any old head name. It also explains the finite and countable control versions. The theorem still tests a specified class of terminal conditions. It does not prove density of that class or genericity after every arbitrary terminal enlargement.

## The finite realization property

For every p below p_*, the construction in `terminal_singleton_endpoint_test_2026-11-12.md` provides p_0 below p, a full-head h below p_0, and a finite word s such that the following holds. If h' is any full-head extension of h, a is any old head condition compatible with h', and v is any finite word extending s, there is a bounded extension of p_0 and a forcing y to extend v.

The old condition a can be chosen from a joint deciding row for finitely many bits of any finite list of old head names. Thus one can simultaneously realize those old decisions and v. The full h contains an entire tail of the r_i, whereas the bounded conditions omit each r_i; finite front construction supplies arbitrary exit parities while preserving the old row.

Let eta denote an independent Cohen real over H_W. Suppose z is an old head name and D is a W-coded G_delta subset of the product real-code space. If H_W times Cohen forces (z,eta) in D, then P below p_* forces (z,y) in D.

To prove this, write D as an intersection of open sets. Given any p and one open requirement, use its h and s. The product condition (h,s) has a stronger product condition deciding a finite z-prefix u and eta-prefix v inside that open set. Choose an old z-deciding row condition compatible with the strengthened head. Finite realization gives a P-extension forcing (z,y) to have those same prefixes. This makes each open requirement dense below p_*.

The local version may instead assume the two forced domain-membership assertions separately. In that formulation the comparison product must force membership below the particular (h,s) used in the argument, and P must force membership below the original p. Membership only below (h,s), without the separate P assertion, is not enough to justify the transfer to all bounded extensions.

## Escaping a fixed closed nowhere-dense set

Let c be any specified original Cohen endpoint in H^M followed by full UM. Let z be any old head name for a real. Let D be as above, and let K be a W-coded map continuous relative to D, taking values in nonempty compact nowhere-dense subsets of Cantor space. Then, for every p below p_*, n in omega, and W-closed nowhere-dense F, the condition

    (p, n, K(z,y))

in P followed by full UM has an extension forcing c outside F.

Here is the full comparison used in the proof. The original c is Cohen in the full recomputation H_W*UM_full by the countable-iteration theorem in `correlated_terminal_blocks.md`, section "A specified Cohen factor under recomputation", applied to length two. This recomputed algebra embeds canonically in

    (H_W times Cohen_eta) * UM_full.

The inclusion preserves the head and the terminal UM tree. After the head, it is the ordinary old/full UM inclusion across the extra Cohen extension. Its maximal antichains belong to the smaller head model. Therefore the same c remains Cohen over W in this larger comparison.

Given p, take p_0,h,s from finite realization. In the comparison use the valid terminal condition

    (h, s, n, K(z,eta)).

It meets an old c-row (a,m,S_b) for an output cylinder disjoint from F. Take a product-head compatibility witness and refine it to decide the fronts of K(z,eta) and the old side S_b through height ell=max(n,m). Relative continuity of K gives finite z- and eta-prefixes that certify this K-front for every point of D with those prefixes. Further strengthen the product head to these prefixes. Take a joint old head row for the z-prefix, the S_b-front, and a, compatible with this strengthened full head.

Finite realization now gives a bounded extension of p_0 and that old row, with y having the selected eta-prefix. P forces (z,y) in D. Hence its actual K(z,y)-front is the one used in the full compatibility witness, and its S_b-front is the same too. The union K(z,y) union S_b with height ell is therefore a legal common terminal extension. It meets the old c-row outside F. This proves the theorem with the actual endpoint and terminal tree unchanged.

For standard Borel domain and continuous-map codes, the finite-neighbourhood assertions used here are absolute. Failure of a stated finite-front certificate is analytic nonemptiness of the coded domain restricted to the indicated cylinder. A more general domain can be used if its interpretation and the certificate assertions have the same required absoluteness.

This includes finite unions of old compact side names with continuous readings from y, and maps applying a jointly continuous family of homeomorphisms, selected by old head data, to a compact set read from y. The hypothesis also allows K to depend on the complete old head code z. Arbitrary Borel readings of that code need not have a common domain of continuity forced by both head interpretations.

## Several exit controls

Partition one convergent sequence of r_i into finitely or countably many infinite subsequences. The corresponding exit-parity reals form one tuple Y. Code its bits by a fixed bijection between omega and the tuple's countable coordinate set. The original finite-freedom proof prescribes every finite tuple pattern, so Y is generic for the finite-support product of the corresponding countably many Cohen factors over W. The realization property uses a finite product cylinder in place of s. The joint-reading theorem consequently applies to K(z,Y) continuous on a product domain forced by H_W times that countable Cohen product. A finite output front requires only finitely many input bits, even when the side reading uses the entire countable tuple.

For every specified old head Cohen factor x, the pair (x,Y) is itself product Cohen over W. Full H_W times the independent Cohen tuple forces this pair to meet any W-dense open set of the product. Applying finite realization to that open set makes it dense for P as well. In particular the control tuple Y cannot generate the whole P-extension, since it does not contain the old head Cohen x.

## A fixed control tuple does not give all shared continuous readings

Reserve an additional infinite subsequence of the convergent sequence and let y' be its exit-parity real. Keep Y for the other subsequences. A terminal singleton {y'} still cannot, on any P-cone, be enlarged into K(z,Y) with a shared continuous compact nowhere-dense reading of the kind above.

The proof is the earlier separation argument with two groups of output bits. From the proposed bounded cone build a full h containing a tail of every point in the combined enumeration. Freeze the finitely many earlier exits. This fixes a finite cylinder for Y and a finite prefix for y'. Any strengthened full-head condition and any finite compatible patterns for Y and y' can be jointly realized by a bounded condition, together with any finitely many old head-row decisions.

In the full product of h and an independent tuple eta in the fixed Y-cylinder, choose a finite y'-word v extending its fixed prefix whose cylinder misses K(z,eta). Relative continuity supplies finite z- and eta-prefix certificates for this omission. The simultaneous realization property gives a bounded condition with these old z-decisions, Y in that eta-cylinder, and y' extending v. Forced membership of (z,Y) in the shared domain then contradicts y' in K(z,Y).

Thus adding a preselected countable family of these controls does not make the shared continuous compact-enlargement criterion dense. One can handle the reserved singleton by using y' as an additional control in the positive theorem. The present argument does not settle whether a suitable control can be chosen separately for every arbitrary terminal side name.

The branching investigator and coordinator reviewed the joint-reading and reserved-control arguments. The reviews require the stated shared-domain membership and the absolute finite-front certificates; they do not extend the theorem to arbitrary Borel readings of the old head code.
