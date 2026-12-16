# A limit on lifting sweetness from canonical-bound projections

17 October 2026. New examination of the dense canonical-bound case.
The countable obstruction below was independently checked by the
mixed-successor researcher. It refutes a projection-based lifting rule,
not the Knaster property. The unrestricted mixed quotient remains open.

## The proposed use of the small sweet core

Let

    I = RO(P_omega1),    B = RO(P_omega1 * H_b),
    T = RO(P_delta * H_b^old),    A = RO(P_delta),

where delta is countable and the iteration uses full Hechler forcing.
Fix a complete single-Cohen factor C contained in T.

The remaining dense class consists of conditions whose terminal bound
is a fresh canonical Hechler real d_eta. At coordinate eta the earlier
condition has empty stem and an arbitrary earlier bound F. This
normalization moves an arbitrary original terminal bound into F; it does
not turn F into an A-name or provide an old eventual bound for it.

The quotient T/C is topologically sweet and sigma-linked. One proposed route is to
thin the old projections of these canonical-bound conditions to a
convergent sequence, or to one linked part of the old quotient, and
lift the resulting old compatibility. The following example shows that
the individual projections and the explicit stems are insufficient for
that lifting step. The marked bounds in the example are unbounded over
the fixed initial model, so the obstruction occurs within the difficult
normal form.

## Constant old projections and a countable quotient antichain

Put x=d_delta and choose distinct eta_i>delta for i<omega. Define the
total P_eta_i-name F_i by

    F_i(0) = 0 if x(0)=i, and 1 otherwise;
    F_i(n) = x(n), for n>=1.

Let p_i be the preterminal condition with the single explicit coordinate

    p_i(eta_i) = (empty,F_i),

and set

    q_i = (p_i,empty,d_eta_i).

All displayed stems are empty. Different p_i have disjoint explicit
supports. Their dependence on x occurs in the bound names. Moreover,
F_i is eventually equal to x, so it has no eventual A-name bound on any
positive preterminal cone.

**Projection identities.** For every i,

    pi_T(q_i)=1.

For every finite J containing at least two distinct indices,

    pi_T(meet_{i in J} q_i) = (1_A,empty,h),

where h(0)=1 and h(n)=0 for n>=1. In the old terminal algebra the
right-hand side is exactly the Boolean event b(0)>=1.

To prove the first identity, test against an arbitrary normalized old
terminal condition (a,u,g). If u is empty, there is no new-stem test and
the terminal bounds can simply be maximized. If u is nonempty, assign
x(0)=i and all further queried entries of x the value zero. This is a
legal stem at the fresh coordinate delta over a, with zero bound.
Extend the marked eta_i-stem through the length of u, using values zero
at all its queried positions. Those values satisfy F_i and are at most
the corresponding values of u. Together with terminal stem u and the
maximum of the terminal bounds, this gives a common extension.

For the finite-meet upper bound, q_i forces b(0)>=d_eta_i(0)>=F_i(0).
For distinct i and j, F_i(0) and F_j(0) cannot both be zero. Thus the
meet forces b(0)>=1.

Conversely, test against an old terminal condition below b(0)>=1 and
refine it to have a nonempty stem u. Set x(0) to any one index of J and
the remaining queried entries to zero. At each marked coordinate use
F_i(0), which is at most one, at its zeroth position and zero at the
other queried positions. These entries fit beneath u. All the marked
bounds depend only on the earlier x, so these assignments can be made
together. The terminal maximum-bound condition completes the common
extension. This proves the exact finite-meet projection.

Now define a binary real from the old terminal generic by

    c(0)=0 iff b(0)=0;
    c(n)=b(n) mod 2, for n>=1.

It generates a complete single-Cohen subalgebra C of T. To check this,
below any old Hechler condition choose an allowed first bit if it has
not already been fixed, then meet any prescribed dense set of finite
binary sequences by extending the remaining parities. At each new
terminal position choose a sufficiently large value of the required
parity. Every finite binary cylinder has a nonzero interpretation.

On the nonzero C-cone c(0)=0, every q_i survives because its T-projection
is one. Every meet of two distinct q_i is killed because its T-projection
is b(0)>=1, which is the opposite C-cone. Therefore

    C forces, below c(0)=0,
    {q_i:i<omega} is a countable antichain in B/G_C.

This is an antichain of conditions with fresh, distinct marked
coordinates and marked bounds unbounded over A. It is not caused by
conflicting explicit stems or by a marked coordinate appearing in
another condition's explicit support.

## What this excludes

The sequence of individual T-projections is identically one. In every
topology on T it converges to one, and its members belong to one linked
set in T/C. Nonetheless no quotient condition on the displayed cone
can extend two distinct lifts q_i. Thus the sequence conclusion in a
sweetness axiom cannot be transferred from old projections to arbitrary
lifts merely by convergence of those projections.

The example also excludes a finite-meet projection formula based only
on individual old projections and agreement of the original explicit
stems. All individual projections are one, while every nontrivial
finite meet has the proper projection b(0)>=1. The hidden shared name x
is exactly where the incompatible finite requirements arise.

It does not exclude a proof that refines the old core to capture the
relevant dependence, or one that retains additional finite decision
data for the marked bounds. Here enlarging the core to include x makes
that extra information visible. For an uncountable family of arbitrary
names, no fixed enlarged countable core has yet been shown to suffice.

The antichain is countable. It gives neither a non-Knaster family nor a
nonccc mixed product. Repeating its countably many alternatives
uncountably often would still allow thinning to one compatible
alternative. It therefore must not be presented as a counterexample to
the original mixed Cohen-factor question.

## The finite-witness issue in the remaining argument

For one old terminal test with finite stem u, the relevant values of an
arbitrary marked bound can be decided by a finite preterminal
refinement. Ordinary finite-support arguments can synchronize such
refinements for many conditions when that single test has been fixed.
But quotient survival requires a positive C-reduction, not just
compatibility with one old terminal test. Different C-tests may require
different finite refinements and different earlier coordinates.

Thinning separately for each of countably many Cohen tests does not
produce one uncountable family satisfying all those refinements. Nor
does a finite support bound on one decision remove dependence through
the bound names of other conditions. The explicit example shows why
these requirements cannot simply be discarded after recording each
condition's individual old projection.

A successful use of sweetness must therefore supply an additional
lifting lemma controlling the joint finite decisions over a positive
C-region. No such lemma is proved here. The earlier old-bound and
fixed-prefix theorems supply that control in their stated classes; this
note does not extend those classes or solve the remaining dense case.
