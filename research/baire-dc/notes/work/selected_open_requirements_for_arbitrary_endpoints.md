# Selected open requirements for arbitrary Cohen endpoints

2 November 2026. Author derivation only. No independent review or formal
verification. The mixed Knaster quotient problem remains open.

The evaluation argument can preserve any preselected family of at most
omega_1 open-membership assertions about an arbitrary endpoint. In
particular, it can avoid the boundaries of all finite projections of an
omega_1-sized family of conditions. The remaining difficulty is avoiding
a meager set determined by the uncountable subfamily that the argument
itself selects.

## 1. Setup and retained inputs

Work in W satisfying ZFC. Let R be ccc, let

    B = RO(R*H_full),       A = RO(H^W) <= B,

and retain the specified embedding with the same terminal Hechler real d.
Let c be an arbitrary B-name for a binary real, written as an R-name eta
for a nice H-name. Let (U_i:i<lambda), lambda<=omega_1, be A-names for
open subsets of Cantor space, and assume

    B forces c belongs to U_i[d]   for every i<lambda.       (1)

Density of the U_i is not needed for the transfer lemma. It will hold
in the application to complements of projection boundaries.

We use the rank certificates for countable maximal H-antichains from
[Ranked evaluations for two terminal Hechler steps](ranked_evaluations_two_hechler_quotients.md),
Section 2, and the finite evaluation argument from
[Finite witnesses for an arbitrary endpoint name](arbitrary_endpoint_finite_witnesses.md).
Every name for an open set is coded by its membership bits on the
countable set of binary strings, using a fixed upward-closed code.

## 2. Transferring selected open assertions

**Lemma 1.** There are at most omega_1 dense deciding requirements on R
such that any R-filter H meeting them evaluates eta to a valid nice
H-name eta_H and has the following property. If d is full Hechler generic
over a model containing W, H, and the evaluated codes and certificates,
then

    eta_H[d] belongs to U_i[d]   for every i<lambda.         (2)

The filter H need not be R-generic over W. The assertion remains valid
for filters and evaluations in outer models.

**Proof.** In the R-extension, (1) says that H forces eta to belong to
the indicated open set. For each i choose a countable maximal
H-antichain (p_(i,j):j<omega) of witnesses to this membership. Pad with
zero entries if necessary. Each nonzero entry carries a finite string
t_(i,j) such that the entry forces

    t_(i,j) is an initial segment of eta,
    t_(i,j) belongs to the open code for U_i[d].

Refine the entries so that these assertions have explicit finite
witnesses: for each bit of t_(i,j), the condition lies below a selected
entry of the corresponding nice-name row for eta; it also lies below
a selected entry of the old H-name row affirming membership of t_(i,j)
in the code for U_i. Such refinements form a dense set, so a maximal
antichain can be chosen among them.

Choose R-names for this entire countable array, its selected row
indices, its finite strings, and ordinal rank certificates for its
maximality. Also include the certificates for the rows of eta. The old
rows coding U_i are maximal in full H by the specified old/full-H
embedding, and their countable rank certificates persist as well.

Require H to decide every integer coordinate and every rank value of
these arrays. Hechler order comparisons between the witness conditions
and selected entries are preserved by these decisions. A failure of an
order comparison is witnessed by a finite stem discrepancy or one
coordinate of a bound. Directedness would give a single member of H
forcing the same failure, a contradiction. The finite labels and row
indices are preserved by the same argument.

The evaluated ranks certify that each evaluated witness antichain is
maximal, including in the later model where d is added. Its generic
filter meets a nonzero entry. That entry and its finite witnesses give
both displayed assertions about its string, now for eta_H and U_i[d].
Openness proves (2).

Each i contributes only countably many decisions and certificates.
Together with the countable code of eta, there are at most omega_1
requirements. This proves the lemma.

Under coneFA_omega1(Split(R)), these requirements can be included in
the branching construction from
[the full branching criterion](branching_forcing_criterion_for_fresh_endpoints.md).
Each chosen dense set is met at every leaf of some finite splitting
system. Consequently (2) holds for every resulting branch filter H_z,
including new branches in outer models. No fresh-branch form of eta is
used here.

## 3. Finite evaluations lie in closures of projections

Now suppose F=<A,c> is a full-support relative Cohen factor. In an
A-extension, identify F/G_A with the Cohen algebra through this c.
For b in B, let O_b[d] be the regular open subset of Cantor space
representing pi_F(b)/G_A. These are A-names. The same argument can be
restricted to the open support when using a raw name of partial support.

**Lemma 2.** Suppose H evaluates eta and the bounds in finitely many
conditions q_k=(p_k,s_k,dot f_k), k<m. Let d be as in Lemma 1, put
c*=eta_H[d], and assume

    p_k belongs to H,
    s_k is an initial segment of d,
    f_k[H](n)<=d(n) for n>=|s_k|.

Then, with b=meet_(k<m) q_k,

    c* belongs to closure(O_b[d]).                          (3)

No Cohen genericity of c* over W[d] is assumed.

**Proof.** If (3) fails, choose a prefix u of c* whose cylinder is
disjoint from O_b[d]. An old H-condition a in the d-generic filter
forces this disjointness. Thus, in the original Boolean algebra B,

    b meet a meet ||u is an initial segment of c|| = 0.     (4)

For each bit of u, select the evaluated eta-row entry met by d. Choose
a common finite prefix w of d extending their stems, all s_k, and the
stem of a. The finite-witness argument gives one r in H below all p_k
and deciding those selected entries, their labels, and all bound
values needed below |w|.

Pair r and w with the pointwise maximum of the old bound of a, all
dot f_k, and the selected row-entry bounds. This is an original
B-condition extending all q_k and a and forcing c to extend u. It
contradicts (4), proving (3).

## 4. Avoiding all finite projection boundaries

Let (q_alpha:alpha<omega_1) be a fixed family of original B-conditions.
For each finite nonempty u subset omega_1 put

    b_u = meet {q_alpha:alpha in u},
    D_u[d] = 2^omega minus boundary(O_(b_u)[d]).

Each D_u is an A-name for a dense open set. Since c is Cohen over the
A-extension, B forces c in D_u[d]. There are only omega_1 such u.
Lemma 1 therefore supplies branch evaluations simultaneously avoiding
every one of these boundaries.

For any such evaluation satisfying the hypotheses of Lemma 2 for u,
equation (3) improves to

    c* belongs to O_(b_u)[d].                              (5)

Indeed, the closure of an open set is its union with its boundary.

For a single evaluation it is enough to assume coneFA_omega1(R).
For a family with a common terminal stem s, include its bound decisions,
the preceding requirements, and the dense tail-selection sets for the
p_alpha in one suitable R-cone. The tail-join argument in the ranked
evaluation theorem supplies that cone. The resulting filter H is in W
and contains p_alpha for an uncountable J in W. Set h_alpha=f_alpha[H],
normalizing its initial segment to s. By old H ccc, some old condition
forces

    I(d) = {alpha in J:(s,h_alpha) belongs to G_A}

to be uncountable. For d satisfying that condition, all finite subsets
of I(d) satisfy (5). The resulting c*=eta_H[d] itself belongs to W[d].
Thus the argument produces a point in

    X_I[d] = intersection {O_(b_u)[d]:u in [I(d)]^<omega,
                                             u nonempty}. (6)

If all finite powers of R are ccc and coneFA_omega1(Split(R)) holds,
one can instead retain the entire family of branch filters H_z. Use
the uniform bounds h_alpha on their continuous evaluations, as in the
full branching criterion. Then (6) holds for every branch and any full
Hechler d over a model containing that branch and its evaluated data.
The same I(d) works for all such evaluations.

In either version I(d) belongs to W[d], but c* need not be Cohen over
W[d]. In the single ground-filter version it cannot be. Therefore (6)
is not yet a centered family in an actual F-generic quotient.

## 5. The remaining obstruction has a countable witness

The following calculation takes place in any fixed model U, in
particular U=W[d]. Let C be the Cohen algebra, with elements represented
by regular open sets, and let (O_u:u in [I]^<omega) be as above. Define

    b_I = meet_C {O_u:u in [I]^<omega, u nonempty},
    V_I = union {int(2^omega minus O_u):u in [I]^<omega,
                                                 u nonempty}.

The Boolean value b_I is exactly the value that C assigns to the
statement that this particular ground family I is centered in the
quotient. If b_I=0, V_I is open dense and

    X_I subset N_I = 2^omega minus V_I,                    (7)

where N_I is closed nowhere dense.

Moreover, second countability supplies countably many finite u_n such
that their complementary open sets already cover V_I. Hence the
countable set K=union_n u_n subset I satisfies b_K=0 as well. This is a
countable witness to failure of a common positive Cohen condition for
the particular family I, not a claim that finite centeredness fails.

For Knaster in place of precaliber, use singletons and pairs u rather
than all finite u. The same computation gives a countable collection
of pair constraints witnessing that no positive Cohen condition forces
the particular family I to be linked.

Nonempty X_I and avoidance of every individual boundary do not prevent
(7). For example, fix r in Cantor space, let O_n=[r restricted to n],
and repeat each O_n in an omega_1-indexed family. All boundaries are
empty and the intersection contains r, but the Boolean meet is zero.
This example concerns the candidate family, not a non-Knaster quotient.

In the application I(d) depends on the filter and bounds chosen during
the forcing-axiom construction. Define E_(I(d)) to be N_(I(d)) when
b_(I(d))=0, and the empty set otherwise. This is always an A-coded
closed nowhere-dense set, selected after that construction. If the
construction also ensured c* outside E_(I(d)), (6)-(7) would force
b_(I(d))>0 and give a positive Cohen condition witnessing the required
uncountable centered family. Lemma 1 handles every preselected family
of at most omega_1 requirements, but does not prove that this additional,
dependent requirement can be met by the same construction. Rerunning it
with that requirement can change I(d). In a contradiction argument the
q_alpha must also be prepared below the starting failure rectangle, so
that the positive condition obtained lies in that rectangle.

This is the remaining gap in this approach. Full auxiliary Cohen
genericity would close it, but is stronger than the one dependent
avoidance assertion actually needed for the candidate family.

## 6. A sufficient countable-color bound for Knaster

The single-filter version gives a further concrete sufficient target
inside W[d]. After thinning I, the singleton projections all contain
one fixed cylinder [c* restricted to n_0]. This follows by countable
pigeonhole. For distinct alpha,beta in the thinned I define

    k(alpha,beta) = least n>=n_0 such that
        [c* restricted to n] subset O_(q_alpha meet q_beta)[d].

Equation (5) and openness ensure that k is defined. If an uncountable
J subset I and an integer n bound all k(alpha,beta) on [J]^2, then the
positive Cohen condition [c* restricted to n] forces every q_alpha,
alpha in J, to survive and the family to be pairwise compatible.
Thus it supplies the desired Knaster witness for this family.

A bounded uncountable subfamily of this coloring has not been proved.
For example, no triangle inequality for these pair-dependent witness
depths follows from the finite evaluation lemma. Establishing such
additional control would finish this route without proving full
auxiliary Cohen genericity. The analogous finite-subset depth bound
would give precaliber instead of just Knaster.

## 7. Commuting the evaluation after the old Hechler real

There is a useful alternative to adding the parameter first and requiring
a full Hechler real over its extension. Fix a branching filter in W as
above, including the code and rank decisions. Add d by H^W. Work now
in U=W[d].

For any one of the continuously evaluated H-conditions a_j(z), the set

    L_j(d) = {z:a_j(z) is nonzero, its stem is initial in d,
                    and d obeys its bound past that stem}

is clopen in Cantor space, with code in U. To see this, the stem and
nonzero indicator have finite ranges by compactness. The bound map
z -> f_j(z) has an old uniform bound

    g_j(k)=max {f_j(z)(k):z in 2^omega}.

Since d dominates g_j, beyond some integer N_j all bound inequalities
hold for every z. Increase N_j beyond every possible stem length. Thus
membership in L_j(d) is determined by finitely many continuously
evaluated coordinates. Zero entries can be assigned a dummy zero bound
when taking this maximum.

For the n-th maximal antichain row of eta, let

    E_n(d) = union {L_(n,j)(d):j<omega}.

This is open and contains every old parameter z in (2^omega)^W: its
evaluated row belongs to W and is maximal, and d is H-generic over W.
Consequently E_n(d) is dense, since every basic cylinder has an old
parameter. Hence

    D(d) = intersection {E_n(d):n<omega}

is a dense G_delta set in U. Reading the labels of the met entries
defines a continuous function

    F_d:D(d) -> 2^omega,      F_d(z)=eta_z[d].              (8)

The notation on the right denotes this explicit evaluation. It does
not assert that d is H-generic over W[z]. Incompatibility of distinct
entries in a row makes their labels consistent, and their clopen
membership sets prove continuity.

Each of the selected open-membership witness rows from Lemma 1 gives
another dense open set E_i^*(d) by the same argument. If z is Cohen over
U, then it belongs to D(d) and every E_i^*(d). Therefore F_d(z) satisfies
all the selected open assertions. This holds for all i<lambda, not
just for a countable subfamily: a Cohen generic meets every individual
ground dense open set.

The finite witness argument still applies in this order of forcing.
It uses that d induces the old A-generic filter, that the needed
evaluated rows are met, and that the evaluated bounds are obeyed.
These facts have just been supplied. It does not require any further
H-genericity over W[z].

## 8. The exact continuous-map test still needed

Let U be any ZFC model, D a dense G_delta subset of Cantor space, and
F:D->2^omega continuous, with codes in U. Then the following are
equivalent:

1. Cohen forcing over U forces F(z) to be Cohen over U.
2. For every nonempty basic cylinder [s], the closed set
   closure(F[D intersect [s]]) has nonempty interior.

For 2 implies 1, the inverse image of a closed nowhere-dense set is
closed in D and has no relative interior. Otherwise some D intersect
[s] would have its image contained in that nowhere-dense set. Thus
this inverse image is nowhere dense in D and is meager in the ambient
Cantor space. A Cohen parameter avoids it. Apply this to each member
of every old countable closed nowhere-dense cover.

For the converse, if the closure for some [s] is nowhere dense, the
positive Cohen condition [s] forces z into D intersect [s] and F(z)
into that old closed nowhere-dense set. This contradicts 1. The closure
has a code in U; its basic open intersections are determined by the
continuous map and its coded domain.

Apply this criterion to (8). If the branching filter can be chosen so
that the old H-condition selecting the uncountable I also forces 2,
the mixed quotient proof finishes: add z Cohen over W[d], put c*=F_d(z),
and use the finite witnesses for every finite subset of I. Now c* is
actually Cohen over W[d], and I belongs to that model. With the original
conditions prepared below the proposed failure rectangle, this is the
required contradiction to failure of precaliber.

Condition 2 has not been established for arbitrary eta. Continuity
alone does not imply it; even a continuous injection can have a
nowhere-dense image. The reduction replaces the unproved genericity
claim by a specific test on the closures of images of basic cylinders.
It also explains exactly why commuting these particular evaluations
is legitimate, without identifying a residual forcing with full H over
the new parameter model.
