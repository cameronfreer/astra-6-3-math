# Proposed limit argument, paused pending verification

This is a record of the argument under development, using
[the interface](mixed-limits-interface-dec15.md). No unconditional
lower bound is asserted here. The last outstanding verification
is described at the end.

The intended induction at a cut $P_\lambda*J_\lambda$ has two
clauses. First, above a common $P_i*J_i$ stem, two normalized
main conditions with empty Cohen entries from $i$ onwards can
be amalgamated after a motion fixing all rows below $i$, with a
common extension having the original odd entries. Earlier even
entries may be strengthened. Second, every pair in the full
main and auxiliary quotient above $W_i[G_{J_i}]$ may be moved
compatible. The second follows by first amalgamating through
the finitely many active Cohen and specialization positions,
displacing the indicated copies and earlier assignment domains,
then applying the first. At a limit $\delta$ obtain the second
clause for $P_\delta*S_\delta$ *before* dealing with $J_\delta$,
by repeated application of the first to proper cuts and taking
unions with empty further odd positions. This use of unions
requires pure lower bounds for all the earlier even commitments.

At a successor $i+1$ the replicated presentation lets us fix
the motion on $C_i$ first. In the actual main extension by
$Q_i=P_i*(C_i\times J_i)$ the Cohen product and $S_{i+1}$
are ccc in product. Read witnesses for each of the countably
many term-domain positions of $J_{i+1}$ by countable
antichains there, using names from earlier cuts for delayed
tuple entries. This yields countably many copy positions in
$Q_i$ covering their supports in the sense of §4 of the
interface. Thus one can move copies disjointly within
each prescribed column without further changes to the
closed data. In the complement application fix one copy
after first arranging coincidence of the corresponding
principal assignment, and use disjointness otherwise.

At a limit $\delta$ use §6 of the interface. All actual labels
in the countable terms of $J_\delta$ are noninvariant under
motions fixing any proper earlier cut, and have readings with
bounded witnesses for every component. On both sides pure-read
each domain position in advance, using installed instructions
as in the earlier notes. These readings include presence,
tags, length and all component indices. Earlier equal prefixes
can be strengthened on both sides by copying the pure changes.

Freeze a common main initial section through $Q_\beta$,
$\beta<\delta$, and a motion there. Predetermine a disjoint
copy motion at $\beta$ by the successor lemma so that both
sides have a common $J_{\beta+1}$ entry over arbitrary values
of the Cohen product at $\beta$. There are no required odd
coordinates from $\beta$ onwards. Work on one pair of domain
positions. For any extension of the common $Q_\beta*S_\beta$
prefix there is some motion of the remaining tail, fixing
through the just prescribed copy motion, and a further common
extension forcing that the two positions are absent on one
side or distinct. Otherwise every translated occurrence on
the second side agrees on overlap with the first, and the
translates are predense there by weak homogeneity over
$W_{\beta+1}[G_{J_{\beta+1}}]$. Taking the union of the
translated names restricted to their cones yields an
invariant name equal to the first on its cone. The union can
be taken on sets of ordered pairs coding the labels, with a
fixed default for empty positions. The asserted invariance
only needs motions fixing through $\beta+1$. This contradicts
§6 of the interface.

Choose a normalized discrepancy witness $(d,t)$ and actual
certifying readings for presence, tags or one component on
both sides. There is a bound $\gamma<\delta$ above $\beta+1$
covering all their finite Cohen and specialization positions,
the bounded earlier component indices, the support of $t$
and the odd positions of $d$. Increase the bound to ensure
progress in a preassigned ladder to $\delta$. On this branch
the discrepancy survives any later motion change beyond
$\gamma$ retaining the two parent conditions and the indicated
prefix commitments. The even instructions for the readings
are then still in force. No uniform bound on the supports of
the even entries of $d$ is required.

One needs the option of the discrepancy without requiring
the additional odd entries of $d$. The proposed construction
keeps the indicated motion and all even entries of $d$ along
the branch where its finite Cohen tests succeed. At a first
failed test at row $k\ge\beta$ the earlier commitments of $d$
have already ensured compatibility through $Q_k$. If $k=\beta$
the predetermined copy motion there already ensures the
$J_{k+1}$ compatibility. Otherwise modify only the piecewise
copy motion at $k$ on the failed part so that the two
$J_{k+1}$ assignment domains are disjoint. Continue from
that cut to the desired endpoint by the induction hypothesis.

Here is the relevant clopen matching. At the fixed $Q_k$
history let $A$ be the success cylinder in the target Cohen
space, and $B$ its inverse image in the proposed original
motion. These have equal product measure. On $B$ use that
motion. On its complement choose a fixed disjoint duplicate
permutation $h$ respecting the already fixed outer-column
motion. For finite supports $F_s,F_t$ of $B,A$, respectively,
use all the bits in $F_s\cup h^{-1}F_t$ on the source and
$hF_s\cup F_t$ on the target. Their two complementary parts
consist of the same number of finite cylinders. Match
cylinders bijectively and on each pair adjust $h$ by finitely
many flips of bits to realize the match. On each failed part
the same displacement applies to all the recorded copies.
No closed entry at row $k$ depends on that row's bits. This
is why duplication is important. Allowing the *outer*
column motion to depend on its own Cohen bits in infinitely
many rows could invalidate the action at the limit.

If every prefix has such a finite continuation plan with
discrepancy opportunity, choose them as follows. In the
actual $Q_\beta$ extension, projections of plans whose main
prefix belongs to the generic are dense in $S_\beta$. Choose
a countable maximal antichain of such projections with the
corresponding plans. In row $\beta$ choose a fresh Cohen
copy unused by any of their finitely supported opportunities.
Its real selects a natural number using a countable dense
antichain of stems. The choice affects only rows after
$\beta$, since the initial copy motion was already fixed.
Use main-prefix names to combine these options and repeat a
countable schedule of all pairs infinitely often with
strictly increasing frozen cuts cofinal in $\delta$.
The choices and endpoint indices may depend on the earlier
main history. A row is reached after finitely many choices,
so the resulting data are still prior-main-history names.

To see why this would suffice, take a putative extension
with finitely many Cohen and specialization positions
forcing equality of two actual labels. Advance the schedule
past those positions, deciding earlier branch controls with
finite extra Cohen bits where needed. At the next relevant
task the specialization record is in the protected prefix.
Choose a compatible member of the maximal antichain there,
set the fresh Cohen control to this option and prescribe
the required Cohen bits of its opportunity. The even entries
are already installed on this branch. The indicated longer
specialization record remains legal over the strengthening
of its prefix, by induction through its finitely many positions.
This contradicts the forced equality.

## Outstanding check

In a finite continuation plan the earlier-cut induction may
strengthen even entries before its starting cut. The actions
on a failed $k$-branch must not force an earlier even entry
to depend on $g_k$ or on the auxiliary specialization
generic. One possible implementation processes the finitely
many failure positions in increasing order, retaining any
earlier pure refinements on the affirmative path as well.
The refinement on the negative path may be chosen by working
over a strengthened ground prefix included in the projection
of the plan. It remains to check that the earlier refinements
can always be made simultaneously on *every* prior history
needed for the negative cylinder, in particular when the
earlier induction requires a pure refinement of that prior
history. Also verify factoring at $P_i*J_i$ if the product
with $C_i$ is written as an iteration, and that the full
weak homogeneity clause follows without incompatible
specialization records on active rows. These are pending
proof obligations, not results established by this note.
