# Compact presentations and shared old-Hechler amalgams

1 November 2026. New proof, author verification only. No independent
review or formal verification. The unrestricted Knaster quotient
question and the full Shelah repair remain open.

## Setting and retained input

Work in M, a ground model of ZFC. Let

    C_I = Fn(I,2,<omega),
    B_I = RO(C_I * H_full),
    A = RO(H^M) <= B_I,

where A is embedded using the same terminal Hechler real b. Fix an
A-generic filter G_A and work in M[b] when discussing Q_I=B_I/G_A.

We use the exact projection and finite-family formulas in
`cohen_preextension_old_hechler_projection.md`, SHA-256
`779D724115A02574EDDC874EC4B5F71AEDC89F4286F78186DE98F041A11CC5CB`.

For a normalized ground condition q=(p,t,f_dot), that source defines
a dense G_delta evaluation domain U_f in 2^I and proves

    pi_A(q) = sup { (t,f(x)) : x in M intersect [p] intersect U_f }. (1)

It also proves the corresponding finite-family formula. In M[b],
finite quotient compatibility is equivalent to the existence of a
common ground evaluation point obeying b at every required tail
position. The old Hechler condition (s,g) is in G_A exactly when
s is an initial segment of b and g(n)<=b(n) for n>=|s|.

## Evaluation points in larger universes give no extra compatibility

Define the full interpretation of the evaluation set by

    Ehat_b(q) = {x in 2^I : x extends p, x belongs to U_f,
                    t is an initial segment of b, and
                    f(x)(n)<=b(n) for every n>=|t|}.

Here 2^I and the Borel evaluation domain are interpreted in M[b].
For any finite list of ground conditions q_i,

    intersection_i Ehat_b(q_i) is nonempty
        iff the q_i are compatible in Q_I.                       (2)

Consequently a nonempty intersection in (2) contains a ground point.
The same assertion holds if the evaluation sets acquire more points
in a further forcing extension of M[b].

Only the forward implication needs proof beyond (1). Suppose x is
in all the full evaluation sets, but the q_i have zero meet in the
quotient. Choose r=(s,g) in G_A whose Boolean value is below the
complement of pi_A(inf_i q_i). It is incompatible in B_I with their
meet. Let v be the initial segment of b long enough to extend s
and every t_i. Each of the finitely many values of f_i needed
between |t_i| and |v| can be decided by a finite Cohen condition
satisfied by x. Their union with the p_i is a ground finite
condition p'. The inequalities required by v hold because x is
an evaluation witness. Also v obeys g past s because r is in G_A.
Thus

    (p',v,max(g,f_0_dot,...,f_{m-1}_dot))

is a B_I-common extension of r and all q_i, a contradiction.
Every finite condition used here belongs to M, even if x is new.

## Dense compact conditions

For each nice Cohen name f_dot, start with its coordinate-deciding
antichains. At level n take all consistent unions of one condition
from each of its first n+1 antichains, removing repetitions. This
is a countable maximal antichain (p_{n,j}:j<omega) deciding f_dot
restricted to n+1. The level-n antichain refines every earlier
level. Finite antichains are allowed by using their finite index
sets. Write v_{n,j} for the decided sequence of integers. The
intersection of these deciding unions is the original U_f.

On the common evaluation domain, let j_n(x) be the index selected
at level n, and define the stronger bound name

    fplus(x)(n) = max(f(x)(n), j_n(x)).                           (3)

Choose the original evaluation domain to be the intersection of
the deciding unions just specified. It is also the domain of
fplus. For a ground triple q=(p,t,fplus_dot), put

    K_b(q) = [p] intersect intersection_{n>=|t|} V_n,

where

    V_n = union { [p_{n,j}] : j<=b(n) and v_{n,j}(n)<=b(n) }.      (4)

Set K_b(q) empty if t is not an initial segment of b. Each V_n
is a finite union of clopen cylinders. Hence K_b(q) is compact
in 2^I. Membership in all V_n for n>=|t| puts a point in U_f:
for any earlier level m, choose n>=max(m,|t|) and use refinement
of the level-m antichain. The tail levels also supply all the
required inequalities for fplus. It follows that

    K_b(q) = Ehat_b(q).                                         (5)

These compact conditions are dense in the actual quotient. Given
a surviving q_0=(p,t,f_dot), choose a ground witness x using (1).
The value fplus(x) is a ground function. Choose N>=|t| such that
b(n)>=fplus(x)(n) for n>=N. Take a finite Cohen p' extending p,
satisfied by x, which decides f on [|t|,N) according to f(x).
Then

    q'=(p', b restricted to N, fplus_dot)

is a ground condition below q_0 and still survives, witnessed by
x. The finite stem and finite Cohen condition are ground objects;
their selection need not have been made in M.

This is a dense set of quotients of actual ground conditions. No
full Hechler forcing has been replaced by its fixed old suborder.

## The order and compatibility are represented exactly

For compact conditions q,r as above,

    q and r are compatible in Q_I iff K_b(q) intersects K_b(r);
    q <= r in Q_I                 iff K_b(q) is a subset of K_b(r). (6)

The finite-family version of the first assertion follows from (2).
For the forward order assertion, suppose x belongs to K_b(q) but
not K_b(r). There is a finite clopen cylinder W containing x and
disjoint from K_b(r). Refine q's Cohen condition by W. This is
again a compact condition, and it survives by (2). It is
incompatible with r by (2), contradicting q<=r.

Conversely, if q is not below r in the completed quotient, choose
a positive compact condition u below q and disjoint from r, using
density. The direction just proved gives K_b(u) subset K_b(q),
while compatibility gives K_b(u) disjoint from K_b(r). Thus
K_b(q) cannot be a subset of K_b(r).

Taking one representative for each distinct compact set therefore
gives an order isomorphism from a dense subset of the separative
quotient to the corresponding family of nonempty compact sets,
ordered by inclusion. This assertion concerns that particular
family. It does not identify the quotient with all compact sets,
all perfect sets, or Sacks forcing.

Ground points are dense in every represented nonempty compact
intersection. Intersect with any clopen cylinder meeting it and
apply (2) and the ground-witness formula (1).

## In countably many coordinates the intersections contain old perfect sets

Suppose I is countably infinite. A nonempty finite intersection
of represented compact sets contains a nonempty perfect compact
set coded in M, with its full interpretation in M[b]. The same
holds in every nonempty relatively open part of the intersection.

To prove this, take a common ground witness x for the finite
family. Let U be the intersection of its evaluation domains and
the relevant Cohen cylinder; restrict the latter further if a
relatively open part was specified. For each integer k choose in
M a nonempty perfect compact P_k contained in U on which every
f_i agrees with f_i(x) below k. This is possible because the
finitely many evaluation maps are coordinatewise continuous on
the dense G_delta domain U. A nonempty open part of a dense
G_delta subset of Cantor space contains a perfect compact set.

For each k choose a ground function h_k bounding every f_i on
P_k pointwise. Such a bound exists by continuity and compactness.
Put

    h(n) = max { h_k(n) : k<=n }.

Choose k beyond the finitely many terminal stem lengths and
beyond a cutoff at which b dominates h. On P_k, coordinates
below k obey b because they agree with the original witness x;
coordinates at least k obey b because h_k(n)<=h(n)<=b(n).
Thus P_k is contained in the represented intersection.

In particular, every nonempty represented compact intersection
is perfect. This stronger geometric fact still does not prove
that uncountable families have uncountable linked subfamilies.

## Unconditional shared-factor amalgamation

Let (I_j:j in J) be any ground family of sets, and put

    B_j = RO(C_{I_j}*H_full),
    Q_j = B_j/G_A.

All B_j contain the same specified old factor A, using their
terminal real. Form the canonical finite-support amalgam

    T_J = A * product^{FS}_{j in J} Q_j.                         (7)

Then T_J has precaliber omega_1, hence is Knaster, in M. In particular,

    A forces product^{FS}_{j in J} Q_j is ccc.                   (8)

The embeddings of A in (7) are the identity on the old Hechler
algebra. No arbitrary twist of this algebra is included in the
statement.

For the proof, take pairwise disjoint copies of the coordinate
sets I_j and let R be the Cohen forcing on their disjoint union.
In

    Pstar = R * H_full,

interpret the j-th Cohen block as usual and use the single final
Hechler real for every vertex. Each B_j embeds completely into
Pstar: first factor its Cohen block, then apply preservation of
old Hechler maximal antichains through the remaining Cohen
forcing. These embeddings agree on A.

An algebraic finite normal form in T_J specifies a positive
old A-condition a and finitely many vertex conditions q_j. Its
positivity criterion is

    a meet inf_j pi_A(q_j) > 0.                                 (9)

Map it to the meet of the corresponding conditions in Pstar.
This meet is positive exactly when (9) holds. One implication
follows since every q_j is below the image of its A-projection.
For the other, use (1) and finite distributivity over complete
joins to choose independent ground evaluation points x_j and an
old Hechler condition r=(s,g) below a and all their evaluated
conditions. Finite Cohen neighborhoods of the x_j decide the
bound values required by s. Their disjoint coordinate supports
allow their union, and the maximum of g and the finitely many
vertex bound names gives a Pstar-condition in the displayed meet.

The same argument applies to any finite set of normal forms,
using the finite-family projection formula at each vertex.
Thus the map preserves and reflects finite compatibility. This
argument also handles normal forms obtained by refining a
vertex condition by the old A-part: use the Boolean meets in
(9), and then take normalized dense vertex conditions. It is
the usual surviving-ground-value dense presentation of (7).

Cohen forcing R has precaliber omega_1, by the finite-support
Delta-system argument. In an uncountable family of normalized
Pstar-conditions, first fix the terminal Hechler stem, and then
thin the Cohen conditions to a centered family. Any finite
subfamily has a common Cohen extension and the maximum of its
finitely many names for bounds supplies a common terminal
extension. Thus Pstar has precaliber omega_1. An uncountable
family of normal forms either has uncountably many distinct
images, to which this property applies, or has an uncountable
fiber. Finite compatibility reflection transfers the resulting
centered family to T_J. This proves the claim and (8).

No completeness or density of the map from T_J to Pstar is
claimed. Its compatibility reflection is sufficient for this
chain-condition conclusion. Mixed bounds in Pstar can depend
on several Cohen blocks, whereas a finite normal form carries
only finitely many separate vertex bounds.

## Consequences and remaining limit

For any Cohen index set I, the actual quotient Q_I has ccc finite
powers. The statement also covers heterogeneous products over
the same old Hechler real. The canonical total amalgams have
precaliber omega_1 before taking the quotient by A.

Neither this conclusion nor the compact presentation proves
that Q_I itself is Knaster. Knasterness need not descend to a
complete quotient. The preceding CH example already prevents
one common ground evaluation point from witnessing an
uncountable subfamily in general. The compact presentation
allows new common points and therefore does not contradict it.

The remaining question is an uncountable extraction theorem for
this specific family of compact sets, or a family in it with no
uncountable pairwise intersecting subfamily. Its relevance to
the repair is preservation over the specified old parameter
factor; an arbitrary re-embedding of that factor would not
settle the needed question.

The literature also prevents a different shortcut: Souslin ccc
alone does not imply Knaster. Judah, Roslanowski and Shelah give
a consistent counterexample in
[*Examples for Souslin forcing*, Theorems 2.7 and 2.8](https://shelah.logic.at/files/198144/373.pdf).
No claim that their example is realized by Q_I is made here.
