# Frozen Hechler fusion, bounding, and the scope of old antichain preservation

18 October 2026. Root derivation and scope check. No independent review.

The whole-sequence fusion used in the mixed quotient proof has an
exact preservation threshold for a fixed old Hechler poset. It survives
in an outer forcing extension exactly when that extension is
omega^omega-bounding over the original model. Knasterness of the
intervening forcing does not suffice.

This also makes explicit the distinction between preserving old coded
antichains and regularity of the entire fixed old poset as evaluated
inside a later model. The two-terminal proof uses the former assertion.

## The equivalence

Let W be a transitive model of ZFC and N a forcing extension. Write
H^W for the fixed set of normalized old Hechler conditions (s,F),
with F extending s. The old order and conditions are retained in N.
Use the code topology in which the stem is discrete and the bound
has the Baire-space topology.

The following assertions are equivalent.

1. Every g in N intersect omega^omega is eventually bounded by
   some h in W intersect omega^omega.
2. In N, whenever a sequence (s,F_n) of old conditions converges
   coordinatewise to an old condition (s,F_*), one old condition
   strengthens the limit and every member of the sequence.
3. In N, the fixed old H^W is dense in the full H^N.
4. In N, the inclusion of the fixed old H^W into H^N is regular.

The sequence in item 2 is allowed to be new. Each of its individual
conditions, and its limit, must be old. Items 3 and 4 are assertions
inside N and therefore quantify over N's antichains of the old poset.

**1 implies 2.** Coordinatewise convergence makes

    g(k)=max(F_*(k),sup_n F_n(k))

finite at every k. It is a function in N extending s. Choose an old
h eventually above g. Increase h on the finitely many exceptional
coordinates, and reset its values on the stem to s. The finite
modification is still in W, even though the choice of that finite
list was made in N. The resulting old bound is pointwise above
every F_n and F_*. It supplies the common strengthening.

**2 implies 1.** For arbitrary g in N define old finite-support
functions

    F_n(k)=g(n) if k=n+1, and 0 otherwise.

Every F_n belongs to W, since its only parameters are two natural
numbers. With the fixed stem s=<0>, the old conditions (s,F_n)
converge to (s,0). If h is an old common strengthening's bound,
then g(n)<=h(n+1) for every n. Thus item 1 follows. This uses a
nonweakest limit and remains valid if the weakest condition is
isolated in the topology. Even the weaker demand
for a common strengthening of a tail would suffice here.

**1 implies 3.** For a full new condition (s,g), choose an old
eventual bound and make the same finite modification. It gives an
old condition below (s,g). Density implies regularity, proving
3 implies 4.

**4 implies 1.** Suppose g in N has no old eventual bound. The full
condition q=(empty,g) has no reduction to the old poset. Indeed,
given an old p=(s,F), choose n>=|s| with g(n)>F(n). Extend s through
n by values meeting F, using F(n) at coordinate n. The normalized
result p' is an old condition below p and is incompatible with q.
All the finite data used belong to W.

Consequently the old conditions incompatible with q form a dense
subset of H^W in N. An N-maximal antichain inside that dense set
is not predense in H^N, because q avoids it. This contradicts
regularity. The equivalence follows.

No CH or cardinal-arithmetic hypothesis is used. This proof does
not assert that old H becomes non-Knaster: its fixed stem-centered
cover stays centered in every outer model.

## A stronger failure after a dominating extension

If N contains d eventually dominating every W-function, use the
spikes F_n(n+1)=d(n)+1 with the same nonempty stem s=<0> instead.
They converge to (s,0) in the old code topology. Every old
condition has a bound h in W, and d(n)+1>h(n+1) for all
sufficiently large n. Hence it strengthens
only finitely many of these spikes. The inherited code topology
therefore fails even the subsequence conclusion of topological
sweetness at this nonweakest limit, including when the weakest
condition has been isolated.

This concerns the inherited finite-bound topology. It does not
rule out every possible new sweetness presentation of the old
forcing, and it gives no bad Cohen quotient by itself.

## Why canonical amalgams expose this issue

Consider independent vertex extensions with terminal full Hechler
coordinates. After the initial vertex forcings have been combined,
the terminal factors are the fixed Hechler posets of their own
vertex models. They are not automatically full Hechler forcings
of the combined model.

A sequence selected in the combined model can consist entirely
of bounds from one vertex model while its supremum has no bound
in that vertex model. The spike example is the simplest instance.
Thus a proof that fuses arbitrary such sequences inside the fixed
vertex factor would imply the bounding property in item 1. A
Knaster amalgamation quotient supplies no such property in general.

If the intervening extension is bounding, items 1-3 give a positive
conclusion: the fixed Hechler forcing is dense in its full
recomputation, and the finite-bound fusion argument survives.
This is an explicit sufficient condition for that particular
comparison. It is not asserted for the general repair amalgams.

## Clarification of the two-terminal proof's regularity language

The frozen source `two_terminal_hechler_fusion_quotient.md`, SHA-256
`AD8DB6B93E6FBA30211E9580798BFC526AB27AD80FA01A8CB0A20B90C6DC47AB`,
states in Section 4 that the old T inclusion is regular after
showing preservation of old maximal antichains. The intended and
proved assertion there is the following, with its model specified:

    Every maximal T^W-antichain coded in W remains predense
    in the full recomputation T^N.

If N=W[G_R], this yields, as an assertion in W, the complete
embedding of RO(T^W)^W into RO(R*T_full). It does not say that
the fixed poset T^W is a regular suborder of T^N as computed in N.
The latter would also quantify over new N-antichains of T^W.
The preceding Hechler example shows why this distinction is real.

All uses in the two-terminal transfer require only W-coded
deciding antichains and their labeled finite output values. Their
maximality persists by the stated Sigma^1_2 argument. If an old
condition excludes a selected pattern, it is incompatible with
every old antichain member carrying that pattern. These Borel
incompatibilities persist, so the exclusion persists in T^N.
There is no need to preserve a new antichain of the fixed old poset.

Likewise, the code-convergence fusion in that proof takes place
inside the full T^N. Its newly formed supremum names belong to N,
and the first terminal generic dominates N-functions. The proof
does not try to keep those suprema in W. Therefore the bounding
obstruction does not change the two-terminal theorem; it blocks
an unproved transfer of its fusion to frozen amalgam factors.

The same model qualification applies to the author's check of
that source. Neither frozen file has been changed. This note
records the precise interpretation needed when citing them.
