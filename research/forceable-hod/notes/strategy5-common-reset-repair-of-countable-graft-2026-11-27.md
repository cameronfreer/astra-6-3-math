# A common reset repairs the countable restart family

27 November 2026. This is a positive choice-of-isomorphism result for the restart family and its grafted version. It does not repair quotient maps whose values have already been fixed cofinally through the cut.

## 1. Which data may be chosen

The saved note `strategy5-bounded-history-grafting-limit-obstruction-2026-11-27.md` exhibits honest maps r_n on a common full height-kappa tree whose full branch images are

    Y_n={x:{alpha:x(alpha) in A_n} contains a club},
    A_n={m in omega:m>=n}.

Every finite initial family has a common dense invariant space Y_N, but the countable family has no nonempty common level since intersection_n Y_n is empty.

That example fixed both the kernels and the quotient isomorphisms. The present construction refines the initial source identifications so that the SAME kernels admit a compatible alternative family of quotient isomorphisms.

Assume kappa is regular uncountable, kappa^{<kappa}=kappa, and the normal kappa-Aronszajn tree used by the restart construction exists. The concrete case is omega_1 with CH. All old source and quotient trees in the local tail are full, normal, less-than-kappa closed and exactly kappa branching.

## 2. Reserve one input reset for every kernel

Keep all the requirements from the bad family: at each source node, every input digit m in A_n selects a designated restart copy of quotient digit m.

Add one more requirement for the nth source identification:

    input digit 0 selects a restart copy of quotient digit n.

For n=0 this is already among the original requirements. For n>0, input 0 was not in A_n and was free. Use a DIFFERENT reset copy from the copy assigned to input n; the padding provides kappa copies of each permitted restart. The remaining successor bijection can still be completed, because only countably many pairs were prescribed and kappa successors remain on both sides.

The original map r_n therefore still has full image Y_n, while now satisfying at EVERY old node t

    r_n(t followed by 0)=r_n(t) followed by n.

Moreover t followed by 0 is a live restart node for the nth kernel and has every bounded quotient lift. The previously required pairs outside omega can still be reserved to make the kernels distinct: they do not conflict with these countably many reset assignments.

Let sigma(t)=t followed by 0. For every n, sigma is congruent for the nth equivalence relation, and its induced quotient successor appends n.

## 3. Choose compatible output isomorphisms

Let p_n be the permutation of kappa swapping n and 0, with p_0 the identity. Apply it coordinatewise to the full quotient tree and put

    g_n=p_n composed with r_n.

Postcomposition by a tree automorphism does not change the kernel. It does change the quotient map, which is exactly the available choice here. The maps now satisfy

    g_n(sigma(t))=sigma(g_n(t))

for every n and t. The same sigma-successor is live for every kernel.

Let Y_0^* be the space of branches whose 0-positions contain a club. It is dense and kappa-Baire. For every n, g_n restricted to Y_0^* is continuous, open and onto Y_0^*, with kappa-Baire fibers and density in each relevant full old fiber.

Here is the lifting argument. A target in Y_0^* has a club C of output 0-positions. Before p_n, these are quotient n-positions, which are permitted resets for the nth construction. Lift using input digit 0 at the positions in C. After each reset the source is live and permits all intervening bounded quotient choices. At a proper limit of reset positions, C contains the union position, so the pending source can take its permitted reset there. The resulting input has a club of 0s.

This works above any source cone with the matching immediate old lift. Honesty gives a lift to the next member of C, followed by the reset. It proves density in the full relevant fibers and gives the actual top-honesty witnesses. Above a live node every compatible target cone has such lifts, which proves relative openness.

For fiber kappa-Baireness, interleave the same fixed-club construction with the at most kappa relatively dense open fiber requirements. Choose a bounded extension into a requirement and then reset at a later member of C. The same limit rule applies. Thus no new category theorem is needed.

The reviewed common-space theorem now supplies a dense selected level of size kappa, meeting any prescribed kappa-sized dense-open seal family, invariant onto under ALL g_n, and honest for all their kernels. The counterexample's empty-intersection obstruction has been removed by changing the output isomorphisms.

## 4. Bounded initial map values can be retained

Fix any bounds beta_n<kappa through which the old r_n values must remain unchanged. Define p_n^beta on quotient branches to leave every coordinate below beta_n unchanged and to apply the transposition (0 n) at every coordinate at least beta_n. This is a genuine tree automorphism, equal to the identity on levels at most beta_n.

Then

    g_n^beta=p_n^beta composed with r_n

has the original kernel and agrees with r_n through beta_n. Above beta_n it commutes with sigma. The space Y_0^* is unaffected by bounded initial exceptions. The preceding fixed-club lifting starts after beta_n and proves the same open/onto/fiber properties for g_n^beta.

No single common bound is required for the family: each individual lifting argument starts after its own beta_n. In the countable case the regularity assumption also gives a common bound, but the common-space proof does not need that extra observation.

This preserves initial values that equal the specified r_n through beta_n. More generally, any already prescribed quotient-tree isomorphism through beta_n can be extended by choosing successor bijections above that level to carry the induced nth reset successor to sigma. The full closed tree presentations ensure that the successor recursion and unique limit unions define a full isomorphism.

## 5. Repair above a retained graft level

Use the initial data of the grafting note: an old tree through level L=T_delta, countably many maps f_n fixed there, and f_n[L]=L with honest old kernels. Attach the restart tails above every t in L.

Instead of the incompatible continuation, use

    G_n(t,s)=(f_n(t),g_n^beta(s)).

Every old map value through delta is unchanged. Any prescribed bounded tail values through beta_n can also be retained as in Section 4. The kernel of G_n agrees with the kernel of the corresponding incompatible graft because the tail postcomposition is injective.

Pool the dense-open seal requirements over the kappa old roots. A common tail level D in Y_0^*, supplied by Section 3, gives the new selected level

    {(t,x):t in L, x in D}.

It is invariant onto under every G_n. Old root-fiber lifts come from honesty at L; tail lifts come from the full-fiber density of D. These two facts prove honesty at the new level, including requests originating below delta. The old domains and the old selected level have been retained literally.

Thus the grafting obstruction does not survive this controlled choice of future output isomorphisms.

## 6. The general sufficient condition

A precise local hypothesis behind the repair is as follows. Let pi_i:T->S_i be honest level quotient maps. Suppose on a tail above a bound beta_i:

1. T and S_i have full normal less-than-kappa closed, kappa-branching presentations.
2. One fixed source successor choice sigma is congruent for pi_i. Thus pi_i(sigma(t)) depends only on pi_i(t) and defines an immediate quotient successor sigma_i.
3. Every sigma(t) has full bounded lifting for pi_i above its quotient image.
4. A prescribed quotient-tree isomorphism through beta_i is the only prior commitment.

Extend that isomorphism using successor bijections that match sigma_i to sigma and unique unions at proper limits. The resulting g_i commutes with sigma above beta_i. The fixed-club argument from Section 3 gives a common dense kappa-Baire marker space for at most kappa such maps, with open surjections, kappa-Baire fibers, full-fiber density and top honesty. The common-space theorem then gives simultaneous sealed selected levels.

For an ALREADY fixed family, the corresponding check is whether its actual maps commute with sigma on tails and whether sigma-successors have the required bounded lifting. Those are conditions on the actual old maps and kernels. They cannot be inferred from separate finite compatibility or from the existence of one bounded selected level.

## 7. Remaining coverage issue

Congruence of a common successor operation is a condition on the kernels; changing output isomorphisms cannot create it. The earlier two-nice-relation hidden-switch example shows that even individually nice relations need not admit a common strict reset. Thus Section 6 is a sufficient condition for a controlled class, not a necessary condition for legal level construction and not arbitrary-subalgebra coverage.

The repair also cannot retain the bad r_n values when those values are already fixed cofinally through the full cut. Applying p_n then changes forbidden old data. At that stage the original empty-intersection proof remains valid.

The result identifies exactly why the displayed countable and grafted families are avoidable when isomorphisms can be chosen in advance. It leaves open a certificate that can be maintained for arbitrary actual subalgebras and their cofinally committed maps. No conclusion about eliminating all self-HOD grounds follows.