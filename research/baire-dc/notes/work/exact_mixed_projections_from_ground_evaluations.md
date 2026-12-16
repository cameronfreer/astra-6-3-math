# Exact mixed projections from ground filter evaluations

2 November 2026. Author derivation only; no independent review or formal
verification. The projection calculation is exact for arbitrary endpoint
names. The uncountable thinning needed for the Knaster theorem remains
unproved.

## 1. Setup

Work in a ZFC model W. Let R be ccc and put

    B=RO(R*H_full),       A=RO(H^W) <= B.

The specified embedding retains the terminal Hechler real d. Let c
be any B-name for a binary real, represented by an R-name eta for
a nice H-name. For a binary string v write

    c_v=||v is an initial segment of c||_B.

Fix finitely many normalized conditions

    q_i=(p_i,s_i,dot f_i),   i<l,
    b=meet_(i<l) q_i.

The empty family is allowed, with b=1. Totalize bound names where
necessary. Select the countably many dense deciding requirements
for the f_i and for the code and rank certificates of eta, as in
[the ranked evaluation argument](selected_open_requirements_for_arbitrary_endpoints.md),
Sections 1--3.

Let E be the set of R-filters H in W meeting these requirements
and containing every p_i. Such a filter evaluates eta to a valid
old Hechler name eta_H. Put

    h_H=meet_(i<l) (s_i,f_i[H]) in A,
    a_(H,v)=h_H meet ||v is initial in eta_H||_A.

For the empty family h_H=1. A zero evaluated meet contributes
zero. Filters in E are evaluation devices, not generic filters
over W.

## 2. The exact prefix-projection formula

**Theorem 1.** For every finite binary string v,

    pi_A(b meet c_v)=join {a_(H,v):H in E}.                (1)

Only countable constructions in R are needed; no forcing axiom
is assumed in this theorem.

For the lower inequality, fix H and a positive old Hechler
condition a below a_(H,v). Refine a to a condition a' below
selected entries in the evaluated nice-name rows witnessing
every bit of v. This is possible because the evaluated rows are
maximal and a forces the indicated finite output string.

Choose one finite terminal stem w long enough to extend the
stems of a', the q_i, and those selected entries. In H choose a
common R-strengthening below all p_i and the decisions of the
selected row indices, labels, and bound coordinates needed
before |w|. Pair it with w and the maximum of the bounds of a',
the q_i, and the selected original row entries.

This gives an original B-condition below a, every q_i, and c_v.
The finite order inequalities hold because a' extends their
evaluated conditions and the relevant finite decisions agree.
Every positive old condition below a_(H,v) is therefore
compatible with b meet c_v. This proves

    a_(H,v)<=pi_A(b meet c_v).

For the reverse inequality, let a be any positive normalized
old Hechler condition below pi_A(b meet c_v). Choose an original
normalized B-condition

    q=(p,t,dot g)<=a meet b meet c_v.

Refine q so that its H-component extends a, every H-component
of the q_i, and selected nice-name entries witnessing the bits
of v. Its R-part can be taken below every p_i and can decide
the finitely many row indices, labels, and stems involved.

By a descending countable construction below p, choose H in W
meeting the requirements defining E, and also the coordinates
of g and the selected witnesses. These extra requirements do
not change membership in E. Evaluating the comparisons gives

    (t,g[H])<=a,
    (t,g[H])<=h_H,
    (t,g[H]) forces_A v is initial in eta_H.

Thus (t,g[H]) is a positive old condition below a and a_(H,v).
The right side of (1) is dense below the left side, proving
equality. This extends the exact old-Hechler projection formula
in [the forcing-axiom quotient note](forcing_axiom_old_hechler_quotients.md),
Section 2, by retaining a specified finite output prefix.

## 3. Countably many evaluations calculate the entire Cohen projection

Now assume c is a full-support Cohen endpoint over A. Put F=<A,c>.
In U=W[d], represent pi_F(b)/G_A by its regular open set O_b
in Cantor space.

For each v, ccc of A compresses the join on the right side of
(1) to a countable subfamily. Choose these subfamilies in W and
let E_b be their countable union as v ranges over all finite
binary strings. Define, in U,

    X_b(d)={eta_H[d]:H in E_b and h_H belongs to G_A}.

**Corollary 2.** A forces

    closure(X_b(d))=closure(O_b),
    O_b=int(closure(X_b(d))).                             (2)

To see this, for each v the quotient projection identities give

    [v] meets O_b
        iff pi_A(b meet c_v) belongs to G_A
        iff a_(H,v) belongs to G_A for some H in E_b
        iff [v] meets X_b(d).                             (3)

The second equivalence uses genericity for the ground-model
join in (1). It is not an assertion about an arbitrary Boolean
ultrafilter. Additional H in E_b chosen for other strings do
not enlarge this join, by the lower inequality in Theorem 1.

Equality of the basic cylinders meeting two sets gives equality
of their closures. Regular openness of O_b then gives (2).
The members of X_b(d) need only lie in closure(O_b); they are
not asserted to lie in O_b or to be Cohen over U.

For b=1, (2) recovers the earlier countable dense-output lemma.
For a general finite meet it calculates its actual mixed
projection, including the zero case. The filters and names are
chosen before d, and only their old Hechler conditions are
tested against G_A afterward.

The same countable-range description holds for an arbitrary
b in B. Choose a countable maximal antichain of normalized
conditions q_j below b, whose join is b. Combine their countable
evaluation lists, retaining each list's own eligibility condition
h_H. Since projection preserves joins, O_b is the regular open
join of the O_(q_j). The closure of the combined evaluation
range equals the closure of the union of the O_(q_j), and its
interior is O_b.
For b=0 use the empty range. Thus no restriction to a particular
dense presentation remains in this conclusion.

For omega_1 many original conditions, there are omega_1 finite
meets. Applying the corollary to each uses altogether at most
omega_1 ground filters, with a specified countable list for
each finite meet. No uncountable index set is introduced by
these evaluations.

## 4. Extra preselected dense requirements do not change the formula

**Corollary 3.** Assume coneFA_omega1(R). Let D be any preselected
family of at most omega_1 dense open subsets of R. In Theorem 1
one may restrict E to filters which also meet every member of D.
Equations (1)--(3), including countable compression, still hold.

The lower inequality is unchanged. For the reverse inequality,
apply the cone forcing axiom below the R-condition p chosen in
that proof, meeting D, the original decisions, and the countably
many additional witness decisions. Restricting a global dense
open set to this cone leaves it dense there. The evaluated old
condition (t,g[H]) proves the same density assertion as before.

In particular D may include the coordinate decisions for an
entire omega_1-sized candidate family. All the selected filters
then evaluate every bound in that family, even though only a
finite subset is constrained to belong to a given filter.

This is a statement about the union of all eligible filters,
or a countable subcollection chosen separately for each finite
meet. It does not say that a prescribed filter or branching
system retains this projection. The delayed-endpoint collapse
example therefore does not contradict it.

## 5. A pair-specific Knaster test

The following elementary Cohen-forcing observation explains
why the exact formula offers a weaker proof target than one
common branching system.

Work in U=W[d], let Q=B/G_A, and consider a family (q_alpha:
alpha<omega_1) of old quotient representatives. Suppose a Cohen
condition t_0 forces all its members to survive in Q/G_C.
For each pair, let X_(alpha,beta) be the countable evaluation
set from Corollary 2 for q_alpha meet q_beta.

There is a positive Cohen condition below t_0 forcing this
family to have an uncountable linked subfamily if and only if
there are an uncountable J in U and a string t extending t_0
such that

    X_(alpha,beta) is dense in [t]
        for all distinct alpha,beta in J.                 (4)

For sufficiency, (2) and density give [t] subset O_(alpha,beta)
for every pair. Thus t forces the ground subfamily J to be
linked. Survival is already guaranteed below t_0.

For necessity, take a Cohen name for an uncountable linked
index set, forced to exist below some condition extending t_0.
For uncountably many indices alpha, choose a stronger finite
string forcing alpha into that set. Since Cohen forcing is
countable, one string t works for an uncountable ground set J.
It forces compatibility of every pair from J. Hence
[t] subset O_(alpha,beta), and (2) gives (4).

Equivalently, for each pair in J and each string v extending t,
some filter in that pair's fixed countable list must have its
evaluated joint Hechler condition in G_A and its output in [v].
The witnessing filter may depend on the pair and on v.

Arbitrary names for quotient families are handled by deciding
original representatives and survival rectangles before this
test, as in the retained quotient proofs. To prove the forced
Knaster property, the test must succeed below every proposed
failure condition. The observation does not itself prove that
it does so.

## 6. Consequence for the remaining work

The common-range criterion in
[the preceding note](somewhere_dense_evaluation_range_criterion.md)
would put one set X inside all the relevant projection
closures, giving precaliber. Equation (4) allows different
dense countable sets for different pairs and asks only for
Knaster. It avoids the unproved requirement that all witnesses
come from one compact branching system with common bounds.

The missing step is now an uncountable thinning with one
uniform output cylinder for these pair-specific dense sets.
Neither ccc nor the forcing-axiom evaluation formula has yet
supplied that thinning. The formula makes this a concrete
condition on ground filter evaluations, but it is not a proof
of the mixed quotient theorem or of Shelah's repaired result.
