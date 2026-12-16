# Simultaneous evaluation measures for countably many dominating names

6 November 2026, local date. Author derivation, without independent
review or formal verification.

The measure theorem for one dominating Hechler name extends to a
countable family. One measure retains the selected Hechler diagram
and makes every named output diffuse. This does not assert that the
outputs are independent.

Use ordinary Hechler conditions (s,f), with unrestricted stems, and
Body(s,f)={x:s subset x and x(n)>=f(n) for n>=|s|}. The input is
[the single-name measure theorem](evaluation_measures_for_arbitrary_dominating_names.md),
SHA-256 `B8183C9D7BC8C255ED595A6CC744D79F0FF4EC3AEDC72D15DD0E28C0AB415BCE`.

## 1. Statement

**Theorem 1.** Assume MA_(omega_1)(sigma-centered). Let
(dot y_r:r<omega) be ordinary Hechler names, each forced to dominate
all ground-model functions. For every r fix positive rational
b_(r,n) tending to zero as n tends to infinity. Prescribe at most
omega_1 maximal Hechler antichains A and at most omega_1 positive
Hechler conditions P.

There are an old nonatomic Borel probability nu on the input space,
Borel evaluations Y_r of these names, and finite constants C_r, such
that all selected antichains are met on a fixed set of full measure,
nu(Body(p))>0 for every p in P, and

    nu({x:Y_r(x)(n)=j}) <= C_r b_(r,n)                 (1)

for all r,n,j. The measure is supported on countably many old compact
sets on each of which all Y_r are continuous.

Each evaluation uses fixed digit-deciding antichains, included in A.
The theorem permits arbitrary dependence between the names.

## 2. Finite joint boundary sets

Put Z=(omega union {infinity})^omega, with the one-point
compactification on each coordinate. For a finite set J of indices,
let L_p^J be the compact possible-value support of the tuple
(dot y_r:r in J) in Z^J. It is obtained by deleting every clopen set
which p forces the tuple to avoid. Define

    K_s^J = intersection_f L_(s,f)^J.                  (2)

All these sets are nonempty compact. Maximum bounds give the finite
intersection property. Requiring all f to exceed any fixed bound
does not change the intersection.

For finite J subset J', coordinate projection maps K_s^(J') onto
K_s^J. First, projection maps L_p^(J') onto L_p^J: clopen separation
of compact sets and the definition of possible-value support prove
both inclusions. For v in K_s^J, the compact sets

    L_(s,f)^(J') intersect projection^(-1)({v})

are nonempty and have the finite intersection property, again by
maximum bounds. Their intersection supplies the required lift.

Call a stem s suitable for J if, for each r in J, some condition
with stem s forces a localization of the single-name form

    y_r(n) >= z_(r,0)(u(z_(r,1)(n))) for n>=N_r,
    u(k)=min{x(i):i>=k},                               (3)

where both z functions are old, nondecreasing, and unbounded.
Conditions which force such localizations for all r in J form a
dense open set. This follows by successively applying the dense
single-name localization finitely many times.

If s is suitable, pure strengthening gives, for each r in J, a
fixed cutoff N_(s,r) after which y_r can be forced above any old
function. Finitely many such strengthenings can be combined. Thus

    v_r(n)=infinity whenever v in K_s^J and n>=N_(s,r). (4)

In particular K_s^J is countable, and each of its points has only
finitely many finite cells (r,n,v_r(n)). No assertion of this kind
is made about the boundary set for an infinite J.

## 3. Joint weighted reflection and allocation

Let w_(r,n,j)>=0, with sum_j w_(r,n,j)<infinity for every r,n, and
extend each row by zero at infinity. For finite J write

    W(v)=sum_{r in J,n} w_(r,n,v_r(n)).

If s is suitable for J and p=(s,f) forces W(y)>=a, then W(v)>=a
for every v in K_s^J. Indeed, pure strengthening makes the sum of
all tails n>=N_(s,r) smaller than epsilon, using a summable error
allocation over the finitely many r and all their tail coordinates.
The remaining finite sum is continuous. Its closed superlevel set
contains the support of that strengthening and hence K_s^J. Let
epsilon tend to zero. This is the joint version of weighted
reflection in the single-name proof.

**Lemma 2.** Fix suitable s, p=(s,f), v in K_s^J, and rational m>0.
Assign positive rational capacities c_(r,n,j), with a positive
infimum over j in each row. Suppose m<c_(r,n,v_r(n)) at every finite
cell of v. For any dense open D below p there are finitely many
q_i=(t_i,f_i) in D, suitable t_i, boundary points v_i in K_(t_i)^J,
and positive rational masses m_i summing to m, with

    sum_{i:v_(i,r)(n)=j} m_i < c_(r,n,j).              (5)

To prove this, restrict D to conditions forcing (3) for all r in J.
Use all pairs (t,v') with t a stem in that restriction and v' in
K_t^J. They form a countable collection of finite cell sets. If no
finite allocation has mass greater than m, finite linear-programming
duality and product compactness give a row-summable array of cost
at most m which covers every such v' with weight at least one.

For each eligible t it covers all of K_t^J. Its finite restriction
there has a clopen neighborhood on which the weight exceeds
1-epsilon. Pure forcing of that neighborhood gives a condition
with the same stem t. These conditions are predense below p by
same-stem compatibility. Consequently p forces W(y)>=1. Joint
weighted reflection gives W(v)>=1, but the strictly larger root
capacities then make its cost greater than m, a contradiction.
Scaling and rational approximation finish (5). The empty J case
has no constraints and follows by choosing one condition in D.

## 4. Activate finitely many names at a time

Work below a prescribed input condition p_*. A measure condition
consists of a finite J, positive rational constants C_r for r in J,
and an indexed finite list

    (p_i=(s_i,f_i), v_i in K_(s_i)^J, m_i),

where p_i<=p_*, each s_i is suitable for J, the positive rational
masses sum to one, and

    A_(r,n,j):=sum_{i:v_(i,r)(n)=j} m_i < C_r b_(r,n).  (6)

A refinement may enlarge J. It keeps each old C_r, refines each
input leaf, and preserves the total mass descending from each
leaf. Boundary points themselves need not persist. Start with
J empty and the single leaf p_* of mass one.

For fixed J the private capacity for leaf i in a list of length k is

    c^i_(r,n,j)=(m_i if v_(i,r)(n)=j, else 0)
                    +(C_r b_(r,n)-A_(r,n,j))/k.       (7)

Its row infima are positive and its root capacities exceed m_i.
The private capacities sum to the global capacity. Lemma 2 therefore
gives refinement through any prescribed Hechler dense set while
preserving (6).

To activate r not in J, first use this refinement to make every
leaf suitable for J union {r}. Lift each new boundary point from
K_s^J to K_s^(J union {r}) using the surjectivity proved above.
There are only finitely many leaves and finitely many finite cells
in each lifted point. Choose a sufficiently large rational C_r to
satisfy all the finitely many new nonzero loads. This proves density
of activation without changing any old C_r.

The forcing is sigma-centered. Fix J, the constants, and the indexed
stems, boundary points, and masses. Maximum bounds give a common
extension of any finite collection of conditions of this type.
There are countably many types because J is finite, the index set
is countable, and (4) makes all the boundary choices countable.

Apply MA to the selected antichains, input mesh requirements, all
activation requirements, and all digit-decision requirements.
Choose a descending sequence in the resulting filter meeting the
countably many mesh, activation, and digit requirements. Its finite
parent maps and masses define a compact abstract branch space and
a probability. Push it forward by the union of its input stems.

The closed-body argument from the single-name proof puts every
point of the compact image in each selected antichain's union of
bodies, including requirements outside the chosen sequence. Once r
is active, its C_r is fixed throughout the filter. At a level deciding
y_r(n), the boundary coordinate is its decided value, so (6) is the
actual marginal estimate. Compatibility of conditions whose bodies
contain the same input point makes each evaluation well-defined.
Its finite closed value fibers at deciding levels give continuity.
This proves the local compact version of Theorem 1.

## 5. Mixing the local measures

As in the single-name proof, b>omega_1 partitions P into countably
many classes with old common stronger conditions p_l. Construct
local measures mu_l below them, with constants C_(l,r). Use the
same digit antichains throughout so evaluations agree on overlaps.

Choose positive mixture weights proportional to

    2^(-l)/(1+sum_{r<=l} C_(l,r)).                     (8)

For each fixed r the tail l>=r contributes at most sum_l 2^(-l)
to the unnormalized marginal constant. The finitely many earlier
terms contribute a finite amount. Thus every global C_r is finite.
All required bodies have positive mass. Any one output has no atoms
by (1), which also makes the input measure nonatomic. This proves
Theorem 1.

For each r separately, one may choose b_(r,n) from any family of
Hausdorff gauges with bounded decay rates. Then the rth output law
annihilates that family's null sets. In particular b_(r,n)=2^(-n-1)
gives, for its marginal lambda_r,

    lambda_r([v]) <= C_r 2^(-|v|) for |v|>=1.          (9)

These are marginal bounds. The theorem neither supplies product
independence nor asserts that an infinite joint boundary support is
countable.
