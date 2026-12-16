# Ranked evaluations for two terminal Hechler steps

1 November 2026. Author derivation only. No independent review or formal
verification. The relative Cohen-endpoint problem and the full consistency
repair remain open.

The forcing-axiom criterion for an old terminal Hechler quotient extends
to a block of two full Hechler steps. Evaluating a name for a condition
requires more than deciding its real code: ordinal ranks must also certify
that the evaluated antichains are maximal. This yields Knaster-tail cores
after the two-step block used for the persistent category cover.

## 1. A criterion for evaluating names for conditions

Work in M satisfying ZFC. Stronger conditions are smaller. Let R be ccc
and satisfy coneFA_omega1: below every r in R, every family of at most
omega_1 dense open sets has a filter meeting the whole family.

Let P have a presentation by real codes, with the same interpretation
P^N in the forcing extensions N under consideration. Assume:

1. P^M and its full interpretations are ccc, and P^M embeds completely
   in R*P^full by the specified old-condition map.
2. Validity of a code is given by countably many closed, finite-test
   requirements and well-foundedness of countably many countable trees
   whose node membership is determined by finitely many code coordinates.
3. For each positive integer k, compatibility of k valid condition codes
   is the restriction of a fixed open subset of the ambient code space.
   Its finite witnesses have the same meaning in M and its extensions.

Put A=RO(P^M), B=RO(R*P^full), with that specified embedding.

**Theorem 1.** Under these hypotheses,

    A forces B/G_A has precaliber omega_1.                 (1)

The finite witnesses in hypothesis 3 concern existence of a common
extension of the whole finite family, rather than merely pairwise
compatibility. No topological sweetness of the quotient is assumed.

### Evaluating the validity certificates

For an R-name tau forced to be a valid P-code, choose names for ordinal
rank functions on all its well-foundedness trees. Extend each rank
function arbitrarily to the countable ambient set of nodes. There are
countably many code coordinates and rank values to decide. The trees
are countable, so their ranks can be chosen below omega_1; R preserves
this ordinal.

If a ground R-filter F meets the corresponding deciding dense sets,
evaluate those names according to F. Its evaluated real tau[F] is a
valid P^M-code. To verify this, each finite-test requirement can be
checked after finitely many decisions in F. For an edge in an evaluated
tree, finitely many code decisions establish that edge, and two more
decisions give the ranks of its endpoints. A common strengthening in F
forces the strict rank inequality. The evaluated rank function therefore
decreases on every tree edge. Such a tree is well-founded in M.

This argument does not claim that bare coordinatewise evaluation
preserves well-foundedness. The ordinal ranks are part of the data
whose deciding sets F must meet.

If p forces an open compatibility assertion involving tau and fixed
old codes, choose a name for one finite witness to that assertion and
include its deciding sets. When p belongs to F, that compatibility
assertion also holds of the evaluated codes. In this use a chosen
witness is needed: mere openness alone does not make a forced open
assertion survive an arbitrary evaluation.

### A projection inequality from open finite compatibility

Suppose a finite list of normalized B-conditions is

    q_i=(p_i,tau_i),

and F is a ground R-filter containing every p_i and evaluating their
codes with the validity certificates just described. Set e_i=tau_i[F].
Then

    meet_i e_i <= pi_A(meet_i q_i).                        (2)

All meets and the projection are in the indicated Boolean completions.
If the left side is zero the assertion is immediate. Otherwise let a
be any old P-condition below that meet. The finite family consisting
of a and all e_i has a common extension in P^M. Hypothesis 3 provides
finitely many code coordinates witnessing this fact. A condition of F
can decide all those coordinates of the tau_i and strengthen all p_i.
It therefore forces a and all tau_i compatible in P^full. Thus a and
all q_i are compatible in B.

Every old P-condition below meet_i e_i has this property, which proves
(2). This is the needed lower projection inequality. An exact formula
for the whole projection is not required.

### Proof of the precaliber assertion

Start below any a_0 in A forcing that (dot b_xi:xi<omega_1) is a family
of distinct positive quotient conditions. Use the dense presentation
by surviving ground B-elements. For each xi choose a_xi<=a_0 deciding
dot b_xi as a ground b_xi and forcing it positive. Normalize a common
B-refinement of a_xi and b_xi as

    q_xi=(p_xi,tau_xi) <= a_xi meet b_xi.

Here a_xi is represented by an old P-code. Totalize tau_xi outside p_xi
to a fixed old P-condition. Below p_xi its interpretation is compatible
with a_xi. Include a name for a finite witness to that compatibility.

There is a positive cone of R on which the sets

    D_eta={r: r<=p_xi for some xi>=eta},    eta<omega_1,

are dense. Indeed, in RO(R) the decreasing tail joins of the p_xi
eventually stabilize to a positive value. Otherwise their strict drops
would give an uncountable antichain. Take the cone below that value.

Apply coneFA_omega1 to these tail sets and all code, rank, and finite
witness deciding sets for all xi. Let F be the resulting ground filter.
The set J={xi:p_xi belongs to F} is uncountable. For xi in J the evaluated
e_xi=tau_xi[F] is a valid old P-condition compatible with a_xi. Choose
an old h_xi below both.

Since A is ccc, some a_*<=a_0 forces uncountably many h_xi into G_A.
For completeness, if no such a_* existed, a_0 would force their generic
index set countable. A countable maximal antichain would then bound that
index set below one ground countable ordinal, contradicting that each
h_xi forces its own index to belong to it.

In that A-extension, take finitely many of these indices. The meet of
their h_xi belongs to G_A and is below meet e_xi. By (2) it is below
pi_A(meet q_xi). Thus the q_xi have a common quotient extension. Since
h_xi<=a_xi, their b_xi are the actual values of the original names. They
form an uncountable centered subfamily. This works below every a_0
and proves (1).

## 2. The presentation for two full Hechler steps

Let H be ordinary normalized Hechler forcing. A condition (s,f) has
s in omega^{<omega} and f in omega^omega extending s. The order is
extension of s and pointwise increase of f. Give stems the discrete
topology and bounds the product topology. Compatibility of a finite
family of H-conditions is clopen: its stems must form a chain, and the
longest stem must respect the finitely many shorter-stem bounds at
the newly specified positions.

Use the following presentation P_2 of H*H^full. A condition is

    (u,f,v,g),

where (u,f) is the first condition, v is a fixed second stem, and g is
a global nice H-name for its bound. Code g by a countable array
(a_(n,j),m_(n,j)), where for each n the nonzero a_(n,j) are a maximal
H-antichain and the integers m_(n,j) are their values for g(n). Zero
entries allow padding. Require every nonzero label at n<|v| to be v(n).
This makes the name extend v globally. The presentation is dense by
deciding the second stem, totalizing the bound name, and normalizing it.

This is the presentation from Section 1 of
[Two full terminal Hechler steps](two_terminal_hechler_fusion_quotient.md),
SHA-256 `AD8DB6B93E6FBA30211E9580798BFC526AB27AD80FA01A8CB0A20B90C6DC47AB`.
The relevant coding facts are verified below for the present use.

### Maximality has countable well-foundedness certificates

Pairwise incompatibility within each row and the normalization
requirements are countably many finite tests. For a fixed row, failure
of predensity says that some H-condition (s,f) is incompatible with
every nonzero entry of the row.

For each possible finite s build a tree of finite approximations to f.
At level l check f extends s wherever decided. For every j<l whose
entry stem has length at most l, check incompatibility with that entry.
The check reads only this finite approximation to f and finitely many
coordinates of the row code, since s is fixed. Omit zero entries. These
tests are monotone as the level increases. A branch is exactly a bound
f for which (s,f) witnesses failure of predensity. Combine the trees
over s under one root. The row is predense exactly when the resulting
countable tree is well-founded.

Thus validity of P_2 satisfies hypothesis 2 of Theorem 1. In an R-name
for a valid code, choose names for ranks on these trees, one tree for
each row. Evaluating those ranks is what keeps the resulting rows
maximal in M.

### Finite compatibility is open on the code space

Consider finitely many valid P_2-codes. Their second stems must form a
chain. Let v be the longest. For each shorter second stem v_i and each
n with |v_i|<=n<|v|, choose an entry from row n of g_i with label at most
v(n). Require that all these chosen H-conditions and all first
coordinates of the P_2-conditions have a common H-extension.

These requirements are sufficient: that first-coordinate extension
forces the finite inequalities needed to extend every second stem to
v, and the maximum of the named bounds supplies a common second
condition. They are necessary: strengthen the first coordinate of any
common P_2-extension to select the relevant finitely many deciding
antichain members.

Each choice of entries is witnessed by finitely many code coordinates,
using clopen finite compatibility in H. Taking the union over the
countably many choices gives an open finite-compatibility predicate
on the ambient P_2-code space. This verifies hypothesis 3 for every
finite arity, rather than just for pairs.

### The old two-step algebra embeds with both real coordinates retained

For transitive M subset N, each old maximal H-antichain remains maximal
in H^N. Failure would be an analytic assertion, with the old countable
antichain as parameter, giving a condition incompatible with all its
members. Well-founded-tree absoluteness excludes such a new witness.

If d_0 is full H-generic over N, it is also H-generic over M. Its old
generic filter is determined by the same real d_0, so old nice names
have the same evaluations. Now H^{M[d_0]} embeds completely in
H^{N[d_0]} by the same argument. A subsequent full generic d_1 therefore
induces the old two-step generic pair (d_0,d_1) over M. This proves the
specified complete old/full embedding for P_2. Both full steps are ccc,
so hypothesis 1 holds.

**Corollary 2.** If R is ccc and satisfies coneFA_omega1 in M, and

    A_2=RO((H*H^full)^M),
    B_2=RO(R*H^full*H^full),

then, with both terminal reals retained by the embedding,

    A_2 forces B_2/G_(A_2) has precaliber omega_1.          (3)

This applies Theorem 1 to the whole two-step block. It does not assume
that the forcing axiom survives the first Hechler step.

## 3. Cores through the two-step category-cover block

Use the canonical repeated-sweet setup: E is a countably generated
complete algebra with a classically sweet dense presentation, A is a
specified complete factor, Q=E/G_A, and

    T_I=RO(A*product^{FS}_{i in I} Q_i).

All copies use the same specified A. The wide-product theorem in
[Wide repetition and cores after a Hechler successor](wide_repetition_and_hechler_successor_cores.md),
SHA-256 `C017E590EC00A9525799F9F886B1349238C6C96E63735C064F34ED42E1C6288A`,
gives, for |J|>omega_1,

    T_J forces coneFA_omega1(Q^(I\J)).

Define

    B=RO(T_I*H_d0^full*H_d1^full),
    S_J=RO(T_J*H_d0^full*H_d1^full),

where the embedding keeps the same two terminal reals.

**Corollary 3.** S_J is complete in B and forces B/G_(S_J) to have
precaliber omega_1 whenever |J|>omega_1. Consequently B has KCap_kappa
for every infinite cardinal kappa>omega_1, in particular KCap_omega2.

The quotient assertion is (3) inside M[G_(T_J)]. For capture, represent
at most kappa target Boolean values by countable antichains of
T_I*P_2 conditions. Collect every T_I-coefficient needed to decide their
P_2 real codes and ranks certifying their validity. Each ordinal-valued
rank entry has a countable deciding antichain, by ccc. There are therefore
at most kappa such coefficients. Represent them by countable antichains of
finite vertex normal forms, and retain their indices in J of size
kappa. If |I|<=kappa take the whole B instead.

These are valid P_2-names already over T_J: their rank certificates
prove maximality of all the evaluated antichains there. The normalized
conditions and the joins representing the target values therefore
belong to S_J. The selected vertex generators and the two terminal
reals give at most kappa complete generators for S_J. The quotient
assertion gives its Knaster remainder.

In the mixed application take E=RO(C_x*H_h^full) and A=RO(H^M), with
their shared old terminal h. This adds two new full terminal reals
d_0,d_1 after the canonical shared-h amalgam.

The pair d_0,d_1 also gives the persistent category cover of the
T_I-model: parity of d_0 is Cohen there, and d_1 dominates all functions
of that Cohen extension. The direct finite-block proof of the full
Borel cover is in
[Sparse mixed quotients, the argument following equation (24)](../outputs/sparse_mixed_quotient_knaster_2026-10-17.md),
SHA-256 `4121F42B36F75B780134D9D41B9BE4232A2D561135DD48A1CB935BDD6413FAF1`.
Its meager F_sigma cover includes the full interpretations of all old
Borel meager codes and persists to further extensions. Thus that cover
and the core conclusion above hold in the same actual two-step block.

## 4. Remaining limitations

The new proof handles validity certificates for nice names over one
Hechler forcing. It does not establish the same presentation hypotheses
for three terminal steps or for arbitrary countable sweet iterations.
In particular no iteration of the forcing-axiom hypothesis through a
Hechler step has been used.

As in the one-step result, a relative single-Cohen endpoint over S_J
is contained in S_(J union K) for some countable set K of additional
vertices. Capture its countable relative generators using the real-code
and rank-coefficient argument above. The latter core has a Knaster
tail, so the endpoint quotient question reduces exactly to its quotient
inside S_(J union K), by complete-subforcing descent and two-step
composition. Its Knasterness after the extra Cohen quotient is still
unproved.

The result supplies KCap_omega2 and the category-cover block together.
It does not supply the original omega_1-base bound, the stronger
relative endpoint property, or a construction preserving that property
through unboundedly many stages. Shelah's consistency conclusion
remains unproved.
