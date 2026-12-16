# Closed-tree coding of old projections for arbitrary terminal names

17 October 2026. Research deduction, independently reviewed in
`audit_arbitrary_name_projection_trees.md`.

Every normalized terminal condition in the actual full-Hechler iteration
has an exact old-terminal projection described by an old closed tree.
That projection is a countable join of old Hechler conditions obtained
from branches of the tree. The construction admits arbitrary earlier
names and a fixed nonempty terminal stem. It also applies to each joint
finite meet after the terminal stems have been made equal.

This codes projections. It does not prove that individual branch
choices have compatible actual lifts, or settle the unrestricted mixed
Cohen quotient.

## Setting and the feasibility coefficients

Put

    I=RO(P_omega1),       B=RO(P_omega1*H_b^full),
    A=RO(P_delta),        T=RO(P_delta*H_b^old),

where delta is countable. Use the retained complete embeddings of A
and T and the usual Hechler convention: a lower bound constrains new
stem entries, not entries already in the stem.

Let

    q=(p,s,F),

where p is a Boolean value of I, s is an actual finite sequence of
natural numbers, and F is a total I-name for a function omega->omega.
The zero value p=0 is allowed and gives q=0. Put a_0=pi_A(p).

For every finite sequence t, define an A Boolean value k_t as follows.

* If t is an initial segment of s, put k_t=a_0.
* If t and s are incomparable, put k_t=0.
* If s is an initial segment of t, put

      k_t=pi_A(p meet ||F(n)<=t(n)
                       for |s|<=n<|t|||_I).

At t=s the first and third rules agree. Let K_q be the A-name for the
tree whose membership coefficients are k_t:

    A forces t belongs to K_q exactly with Boolean value k_t.       (1)

Equivalently, in an A-generic extension, t belongs to K_q iff k_t
belongs to the generic ultrafilter. This uses quotient survival,
rather than the assertion that k_t is globally nonzero in A. The
distinction matters when p and finite feasibility vary with the core.

Every branch of K_q extends s. Above s, the tree is upward closed at
each level: if t is admitted and t' has the same length, extends s,
and is at least t coordinatewise after s, then t' is admitted.

## Prunedness uses a countable Boolean join

For every finite t,

    k_t = join_(m<omega) k_(t concatenated with m).        (2)

For a proper initial segment of s, the unique allowed next entry is
the next entry of s. For an incompatible t, both sides are zero. For
t extending s, write n=|t|. The finite-feasibility value inside I is
the join of its intersections with ||F(n)<=m|| over m<omega, because
F(n) is a natural number. Upper projection preserves that join, which
proves (2).

Consequently A forces that every admitted node has an admitted child.
On a_0 the tree is nonempty, pruned, and has branches. Off a_0 it is
empty. One can construct a branch from any admitted node by repeatedly
taking the least admitted next entry. This argument takes place in
the A-extension. It uses the forced existential statement supplied by
(2), and does not intersect a decreasing sequence of positive Boolean
values in I.

It follows that [K_q] is an old closed subset of Baire space. On a_0,
choose for each finite t a branch f_t as follows. If t is in K_q, choose
a branch extending t; otherwise use a fixed branch extending s. Off
a_0 give every f_t an arbitrary total value. These choices give total
A-names. Their interpretations form a countable dense subset of [K_q]
on a_0, since every nonempty basic cylinder of [K_q] contains its
chosen branch.

## Exact old-terminal projection

Let b be the terminal real in T and put

    E_q=||b belongs to [K_q]||_T.

Then

    pi_T(q)=E_q.                                        (3)

We verify this by all normalized old tests w=(a,t,g), where a is an
A-value and g is a total A-name. There are three cases.

If s is an initial segment of t, then

    w is compatible with q iff a meet k_t is positive.   (4)

Indeed, the common terminal stem may be t. Its entries newly added to
q must satisfy F on [|s|,|t|). A positive preterminal refinement of p
and a satisfying those inequalities gives a common extension, with
terminal bound max(F,g). Conversely any common extension supplies
those inequalities. For an A-value a, compatibility with a value r
of I is equivalent to positivity of a meet pi_A(r), giving (4).
No comparison with g on its own existing stem t is required.

The same criterion characterizes compatibility of w with E_q. One
direction follows because a branch extending t must have t in K_q.
For the other, restrict the old coefficient to a meet k_t and take
the chosen branch f_t extending t. The old condition with terminal
stem t and bound max(g,f_t) forces b into [K_q]. Every terminal
extension keeps t and is at least f_t thereafter; upward closure
after s supplies the branch assertion. It also extends w.

If t is a proper initial segment of s, put

    z=||g(n)<=s(n) for |t|<=n<|s|||_A.

In this case

    w is compatible with q iff a meet a_0 meet z is positive.       (5)

These are precisely the conditions for p and a to coexist and for
the old terminal stem t to be extended legally to s. Beyond s the
two terminal lower bounds can be maximized. The same test holds for
E_q. Every branch of K_q extends s, so a compatible old condition
must permit that extension. Conversely, under a meet a_0 meet z use
stem s and bound max(g,f_s), which forces the terminal real into
[K_q]. This includes the old-tail inequalities that would be missed
by looking only at membership of the shorter t in K_q.

If t and s are incomparable, w is incompatible with both q and E_q.
All normalized old tests therefore give the same compatibility answer
for q and E_q. They determine the upper projection, proving (3).

## A countable join of branch conditions

For each chosen branch define the old terminal condition

    v_t=(a_0,s,f_t) in T.

If a_0=0 interpret every v_t as zero. Then

    pi_T(q)=join_(t in omega^<omega) v_t.                 (6)

Every v_t is below E_q, because its terminal generic extends s and is
at least the branch f_t after s. For the converse, let an old test meet
E_q. Choose a positive common old refinement and extend its terminal
stem if needed so that the stem u extends s. Its coefficient may be
refined to force u in K_q. The selected f_u then extends u. The same
old stem u, with the maximum of the test's bound and f_u, gives a
common extension of the test and v_u. Thus the displayed family is
predense below E_q, proving (6).

The coefficient a_0 is essential. K_q is empty off a_0, whereas a
condition (1_A,s,f_t) need not vanish there. The coefficient can be
omitted only when pi_A(p)=1.

For any complete subalgebra C of T, projection of (6) and a ground
maximal-antichain argument show that every surviving q has some
surviving old branch condition v_t. This does not use countable
completeness of the generic ultrafilter.

Equation (6) is an identity of Boolean values in the old Hechler
algebra. It need not be a pointwise identity of sets of all functions
in Baire space. A countable dense collection of branches need not
pointwise dominate a branch from below. Predensity and the terminal
Hechler generic are what give the Boolean identity.

Nor is v_t asserted to lie below q in B. It lies below pi_T(q).
For example, with p=1 and F a fresh preterminal Hechler real, the
projection is one even though F has no old eventual bound. The
existence of a branch condition below the projection does not produce
an old-bound refinement of q.

## Joint coding and the unresolved compatibility step

For finitely many conditions with the same terminal stem,

    q_i=(p_i,s,F_i), i<r,

their Boolean meet is represented by

    (meet_(i<r) p_i, s, max_(i<r) F_i).                   (7)

If the preterminal meet is zero, the represented condition is zero.
Applying (1)-(6) to (7) gives an exact closed-tree code and countable
old branch family for every joint projection, without any restriction
on the earlier names.

For a pair, the joint tree is contained in the intersection of the
individual trees. It need not equal that intersection. Membership in
the joint tree requires one preterminal refinement satisfying both
sets of finite inequalities. Two positive separate witnesses do not
provide a common witness.

This failure already occurs in the actual example from
`mixed_canonical_bound_attack.md`. It has distinct canonical markers,
empty explicit stems, and individual old projections one, but every
distinct pair projects to b(0)>=1. In its tree presentation each
individual feasibility tree is the full tree, while the pair tree
omits every nonempty node whose zeroth entry is zero. Thus the joint
information can be lost at a single finite level. Making individual
closed branches compatible does not recover it.

Once b belongs to the joint branch set in the T-generic extension,
equation (3) says that the actual joint meet survives B/T. No further
realization lemma is needed after that membership is known. The issue
is proving the joint membership from the available individual data.

For a fixed terminal real b extending the common stem s, restricting
a joint feasibility tree to
nodes bounded coordinatewise by b gives a finitely branching tree.
If it has a node at every level, compactness gives a branch. In the
upward-closed setting this condition already says that every b-prefix
is in the joint tree. Compactness therefore restates joint finite
feasibility; it does not infer that feasibility from the individual
trees.

There is a separate genericity issue if one tries to turn such a
branch into a condition of the fixed preterminal forcing in the
terminal extension. This changes the forcing under discussion; it is
not a gap in the preceding survival equivalence. For example, take a
fresh Hechler real d over A
and q=(1,empty,d). Its feasibility tree is full and pi_T(q)=1. In an
old-terminal extension by b, every finite test d restricted to L<=b
restricted to L is possible in the fixed old Hechler poset: use a
zero stem through L. But no condition of that fixed poset forces
d<=b pointwise over the enlarged model. Below any condition, append
at a later position a value above b there. Such violations are dense.

The actual quotient condition q survives nevertheless. Its earlier
generic filter is generic over the earlier model; it need not be
generic for every new dense set in the model already containing b.
Thus finite branching of numerical candidates is not a license to
intersect the corresponding positive Boolean values in a different
completion of the fixed preterminal forcing.

The tree formulas give exact individual and joint projection codes
for the full arbitrary-name case. They leave the essential problem
of controlling the joint codes for an uncountable family over the
specified Cohen factor.

## Relation to existing notes

A focused search of the root work and output notes found no existing
general K_q construction or countable branch formula. The closest
earlier ingredients are the finite old-test calculation in
`outputs/bounded_terminal_mixed_quotients_2026-10-17.md`, the old-bound accessibility distinction
in `coherent_projection_investigation.md`, and the failure of lifting
individual compatibility in `mixed_canonical_bound_attack.md`.
The present result generalizes the projection description, while
retaining that last limitation.
