# Shared-terminal amalgams: exact quotient and failure of full recomputation

1 November 2026. Author derivation and checks only; no independent review
or formal verification. The full Shelah repair remains open.

This note factors the canonical identity amalgam of Cohen preextensions
followed by Hechler forcing, with all vertices sharing the old terminal
Hechler real. The quotient over the combined initial Cohen forcing uses
finite maxima of bounds from the separate vertex models. For countably
many vertices it has a topologically sweet presentation. Already for two
single-Cohen vertices, its natural comparison with full Hechler forcing
over the combined initial model is not a complete embedding.

## Inputs and conventions

Work in a transitive ground model M of ZFC. The following frozen sources
are used with their specified embeddings, not merely up to abstract
forcing equivalence:

- `compact_old_hechler_quotients_and_shared_amalgams.md`, SHA-256
  `04ABB66B58146C4C576D9F0BA8916990FF98D7CC816AFD59EC50716EEBF20FC5`:
  finite normal forms in the identity old-Hechler amalgam and their
  comparison preserving and reflecting finite compatibility.
- `cohen_preextension_old_hechler_projection.md`, SHA-256
  `779D724115A02574EDDC874EC4B5F71AEDC89F4286F78186DE98F041A11CC5CB`:
  the ground-evaluation projection formula supporting that comparison.
- `nondomination_preserves_frozen_hechler_sweetness.md`, SHA-256
  `30EFB95101096BC5BD35D69D590586185833A9E9202A27FF97D39D8A9063EEAE`:
  finite-prefix-preserving infinite-subsequence fusion for old functions
  in a covering extension with no real dominating the old model.

Stronger conditions are smaller. Use unrestricted Hechler conditions
(s,f): a stronger (t,g) extends s, increases f pointwise, and satisfies
t(n)>=f(n) at every newly appended position. Values of f below its own
stem do not affect its separative Boolean value. RO denotes completion
of the separative forcing.

Let J be any ground set, with pairwise disjoint Cohen coordinate blocks
I_j. Put

    C_j = Fn(I_j,2,<omega),
    A   = RO(H^M),
    B_j = RO(C_j * H_full),
    T   = RO(A * product^{FS}_{j in J}(B_j/G_A)),
    R   = Fn(disjoint_union_{j in J} I_j,2,<omega),
    P*  = RO(R * H_full).

Every vertex embedding of A retains the same terminal real b. In P*,
the vertex C_j is the specified j-th block and the terminal b is shared.
The old-antichain argument in the input sources gives complete vertex
embeddings B_j into P*. It does not give completeness of T into P*.

## 1. The combined initial Cohen forcing is complete in T

Let L be the Boolean algebra of finite Boolean combinations of the
vertex algebras inside T, including A. It is dense in T. Its finite
normal forms are finite meets of vertex values and an A-value.

The input comparison defines an injective Boolean homomorphism

    e: L -> P*.

Indeed, finite Boolean expressions reduce to finite unions of normal
forms, and the input proves that a normal form is zero in T exactly
when its proposed image is zero in P*. Thus relations, complements,
finite meets, and finite joins are respected. No infinite-join
preservation is inferred.

A finite R-condition belongs to L by taking the meet of its nontrivial
vertex Cohen conditions. Its e-image is the same R-condition in P*.
These conditions form a complete subforcing of T. To see this, let D
be a ground maximal R-antichain and let t be a positive member of L.
The antichain D is predense in P*, since R is its first factor. Some
r in D is compatible with e(t); reflection of positivity of the finite
meet gives compatibility of r and t in T. Density of L proves the claim.

Identify RO(R) with the resulting complete subalgebra of T and P*.
For every t in L, their Boolean upper projections agree:

    pi_R^T(t) = pi_R^{P*}(e(t)).                         (1)

For each finite r in R, r is compatible with t exactly when it is
compatible with e(t). These compatibility sets determine the Boolean
projection because finite conditions are dense in RO(R). The same
argument applies to every finite Boolean expression in L, including
differences. This is the extra fact needed to pass the comparison
through the R-quotient; ground compatibility reflection alone would
not suffice.

## 2. The exact quotient is Hechler forcing with separate-model bounds

Force with R and write

    N   = M[G_R],
    W_j = M[G_R restricted to I_j].

Introduce one extra index * with W_*=M. In N define

    F = {max(f_1,...,f_m): m<omega and
         each f_i is in omega^omega intersect some W_j,
         j in J union {*} }.

The empty maximum is zero. F is closed under finite maxima and finite
modifications. For the latter assertion, modify all functions in a
finite representation at the finitely many specified positions. All
the finite integer data belong to each W_j, even if selected in N.

Let H_F have arbitrary finite stems and bounds in F, with the Hechler
order just specified. Then, preserving every initial Cohen coordinate
and the terminal real b,

    T/G_R is forcing equivalent to RO(H_F).             (2)

Here and below the completion on the right is calculated in N.

To prove (2), use surviving ground normal forms. They are dense in
T/G_R, and (1) shows that the comparison still preserves and reflects
positivity of finite Boolean expressions after taking the quotient.
We may refine to normal forms whose A-value is an actual old Hechler
condition (s,g) and whose finitely many vertex values are triples
(p_j,t_j,f_j_dot). After R is evaluated, a surviving such form has
compatible finite stems. Its image in P*/G_R is the Boolean value of
the Hechler condition with the longest of these stems and bound

    max(g, (f_j_dot)^{G_j}: j in the finite support).

The finite compatibility test ensures that the longest stem obeys all
shorter-stem bounds where required. This maximum belongs to F.

Conversely, for (s,h) in H_F choose a finite representation of h by
separate-model functions, collapsing repeated indices by maximum.
Each W_j-function has a ground C_j-name f_j_dot; the M-function can
be included in the old A-condition. Use the normal form with this
old condition and the vertex triples (1,s,f_j_dot). Its image after
R is exactly the Boolean value of (s,h), hence is positive. Equation
(1) says that this normal form survives in T/G_R. The finite stem and
finite list of ground names are ground objects, although their
selection was made in N.

Compatibility of two H_F conditions is the same finite-stem test as
in full H^N: a finite maximum of their bounds supplies a common
extension whenever that test passes. Thus the normal-form map has
range all H_F Boolean conditions and preserves and reflects
compatibility. It identifies the separative completions, proving (2).
It also identifies the generic b, since stem decisions are retained.

In particular, for arbitrary J,

    R forces that T/G_R has a sigma-centered presentation.       (3)

Conditions with a fixed stem are centered. This is a statement over
the combined initial factor R, not over the old terminal factor A.

## 3. Countably many vertices give topological sweetness

Assume J is countable in M. Then N satisfies

    RO(H_F) has a topologically sweet presentation.      (4)

First, for every j in J union {*}, N is a Cohen extension of W_j.
It has the countable covering property over W_j and adds no real
dominating all W_j-functions. For completeness, the latter assertion
holds for any number of Cohen coordinates: a real name uses countably
many coordinates. For a countable Cohen forcing, enumerate its
conditions p_i. Given a name v, for each n and i<=n choose an extension
of p_i deciding v(n), and let a(n) exceed all those finitely many
decided values. Then every p_i has, above any cutoff, a strengthening
forcing v(n)<a(n). Thus v does not dominate the old function a. The
same argument applies to the countable support of any real name.

Use a redundant tuple presentation K. A condition is

    p = (s,u,(f_j:j in u)),

where u is a finite subset of J union {*}, s is a finite stem, and
f_j belongs to W_j intersect omega^omega. A strengthening enlarges
u, increases each retained coordinate function, and extends s while
obeying the maximum of the old coordinate bounds. Its map to H_F is

    rho(p) = (s,max_{j in u} f_j).

This map is onto and preserves and reflects compatibility. It also
has the extension lifting property: if (t,h)<=rho(p), represent h
as a finite maximum and unite supports, taking the coordinatewise
maxima at repeated indices. The resulting tuple extends p and has
image (t,h). Hence it presents the same forcing. Treat all empty-stem
tuples whose coordinate bounds are identically zero as one isolated
weakest condition; omit their redundant representatives. Every other
tuple remains, so this convention does not affect the forcing or the
following argument.

Give each fixed-stem, fixed-finite-support component the finite product
of the coordinatewise topologies on its functions. Make these
components open and isolate the weakest condition. There is a
countable basis because there are only countably many finite supports,
finite stems, and finite lists of integer values.

Let p_n converge to p, let q<=p, and prescribe a basic neighborhood U
of q. The case p equal to the isolated weakest condition is immediate.
Otherwise, eventually p_n has the same support u and stem s as p.
Write q=(t,v,(g_j:j in v)), so v contains u. By finite convergence,
t obeys the bounds of all sufficiently late p_n at its new positions.
For such n put

    h_{j,n} = max(g_j,f_{j,n}) if j is in u,
    h_{j,n} = g_j             if j is in v minus u.

Each h_{j,n} is in W_j, and h_{j,n} converges coordinatewise to g_j,
since g_j is pointwise above the corresponding limit bound.

The finite-prefix version of the nondomination fusion lemma, applied
to W_j subset N, gives k_j in W_j above g_j and above h_{j,n} for
infinitely many n, while agreeing with g_j on the finite prefix
specified by U. This is a function statement from that lemma's proof:
cover the new sequence by an old countable family, choose an old
eventual bound for that family, and use an old function exceeding the
new finite-height sequence infinitely often. It does not require that
the sequence itself belong to W_j.

Apply this lemma successively for the finitely many j in v, thinning
the index set each time. There is a common infinite final index set.
Then (t,v,(k_j:j in v)) belongs to U and strengthens q and all p_n
on that index set. This is the full topological sweetness axiom,
including the prescribed strengthening and neighborhood.

For clarity, the redundant presentation causes no completion issue.
Here is the usual dense-map form of the completion argument. If
i:K->D^+ is its canonical map to the Boolean completion, take basic
sets

    W(U_1,...,U_m) = {d>0: for each j there is p_j in U_j
                             with i(p_j)<=d},

and isolate 1_D. These sets form a countable basis. Given d_n->d,
e<=d and e in W(U_1,...,U_m), choose witnesses p_j below e and
shrinking neighborhoods of each p_j inside U_j. Since every such
neighborhood has a witness below d, convergence permits lifting a
subsequence d_{n_k} to convergent sequences of witnesses at all j.
Apply sweetness finitely many times to obtain p_j^* in U_j, extending
p_j and the lifted witnesses on a common infinite index set. The
Boolean join of the i(p_j^*) is positive, is below e and every d_{n_k}
on that set, and belongs to the specified neighborhood. If the
requested neighborhood is the isolated {1_D}, convergence is
eventually constant at 1_D. This proves sweetness of D^+ and (4).

The definition used is Definition 0.2 of Roslanowski and Shelah,
[*How much sweetness is there in the universe?*, p. 72](https://shelah.logic.at/files/95398/856.pdf).
Their Theorem 3.7, pp. 82--83, now gives the following consequence:
for every intermediate complete algebra E with R<=E<=T such that
R forces E/G_R to be single Cohen,

    E forces T/G_E to be topologically sweet,
    and therefore sigma-linked and Knaster.             (5)

Apply the theorem in N to the Boolean completion in (4), using a
countable dense Cohen subforcing of the specified E/G_R. Local
linked neighborhoods give the sigma-linked conclusion. All E with
this property are included, including new readers over N.

No assertion (4) is made for uncountable J: the finite-support
component topology used above would no longer have a countable
basis. Nor does (5) concern every endpoint over the earlier A-factor.

## 4. Two single-Cohen vertices already obstruct full recomputation

Let J={0,1}, I_0=I_1=omega, with Cohen reals c_0,c_1. In
N=M[c_0,c_1] define

    d(n) = min {k>=n: c_0(k) != c_1(k)}.                (6)

The minimum exists for every n by product Cohen genericity. Then

    for every h in F, d is not eventually below h.      (7)

To prove this, collapse h to max(h_0,h_1), with h_i in M[c_i].
Choose ground names for these two functions. Given a product Cohen
condition and a cutoff K, extend its two coordinates to prefixes
u_0,u_1 of the same length n>=K. Each name has a ground dense
G_delta evaluation domain, with every coordinate value locally
constant there. The maps z |-> u_i concatenated with z pull these
domains back to comeager sets of 2^omega. In M choose one z in
their intersection.

At this pair of evaluation points let h_i(n)=a_i. A sufficiently
long common finite piece of z decides both values, since the
coordinate-deciding antichains are locally constant at those
points. Extend the common tail through all positions below some
L greater than n, a_0, a_1, and the lengths needed for those
decisions. Put opposite bits at position L. This product extension
forces

    d(n)=L>max(h_0(n),h_1(n)).

This is dense above every product condition for every cutoff K
and every pair of ground names. It proves (7) simultaneously for
all members of F in N.

Now H_F forces

    d is not eventually below b.                       (8)

Given (s,h) and K, (7) supplies n>=max(K,|s|) with d(n)>h(n).
Extend s through n, obeying h and using b(n)=h(n) at position n.
This forces a violation beyond K. On the other hand full H^N
forces d<=*b, by its defining domination property.

There is an explicit dense-set witness to nonregularity. In N,

    D_0 = {(s,h) in H_F: some n<|s| satisfies s(n)<d(n)}

is dense, whereas the full Hechler condition (empty,d) is
incompatible with every member of D_0. A maximal H_F-antichain
contained in D_0 is therefore not predense in H^N. This antichain
may be new in N; there is no contradiction with preservation of
old ground-coded Hechler antichains.

Consequently the finite Boolean comparison e:L->P* in Section 1
does not extend to a complete embedding T->P* retaining the
specified Cohen coordinates and b. If it did, its quotient over
the common complete R would give the forbidden regular inclusion
H_F->H^N. Equivalently, (8) and d<=*b are contradictory arithmetic
assertions about the same retained reals.

For the same reason there is no common complete extension of T
and P* that identifies these three reals. This is an obstruction
to this specified comparison, not a counterexample to a Knaster
quotient property.

## 5. Consequence for the repair

The identity amalgam has an exact usable quotient: separate-model
bounds, not all bounds of the combined initial model. Countably
many vertices give universal Cohen-quotient control relative to
that combined initial model by (5). This remains valid despite
the negative full-recomputation result.

The result does not settle whether T/G_A is Knaster, whether the
single-vertex old-Hechler quotient B_j/G_A is always Knaster, or
whether new endpoints over earlier parameter bases remain good
through the proposed global construction. These bases are not
interchangeable with R. No later full-Hechler step, global
homogeneity, or final Baire-property conclusion is inferred here.
