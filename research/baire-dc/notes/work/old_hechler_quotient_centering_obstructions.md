# Centering obstructions for the old Hechler quotient

1 November 2026. Author derivation only. No independent review or formal
verification. The Knaster question for this quotient and the full
consistency repair remain open.

For a Cohen preextension followed by full Hechler forcing, the quotient
by the specified old terminal Hechler factor is nowhere sigma-centered.
Under ground CH, it is nowhere precaliber omega_1. The latter conclusion
rules out an unconditional strengthening of the desired Knaster theorem
to precaliber omega_1. Neither conclusion refutes Knasterness.

## 1. Models and inputs

Work over a ZFC ground M. Initially use one Cohen real, with

    C=2^{<omega},
    B=RO(C_x*H_h^full),
    A=RO(H^M) <= B,
    Q=B/G_A in M[h].

The specified embedding keeps the terminal real h. Ordinary Hechler
conditions have unrestricted finite stems, and stronger conditions
are smaller. A set of conditions is centered if each finite subset
has a common extension. Precaliber omega_1 requires an uncountable
centered subfamily of every uncountable family.

The exact projection and finite-family evaluation formulas are in
[Ground evaluations for the old Hechler quotient](cohen_preextension_old_hechler_projection.md),
SHA-256 `779D724115A02574EDDC874EC4B5F71AEDC89F4286F78186DE98F041A11CC5CB`.
The dense compact presentation and its full-interpretation criterion are in
[Compact presentations and shared old-Hechler amalgams](compact_old_hechler_quotients_and_shared_amalgams.md),
SHA-256 `04ABB66B58146C4C576D9F0BA8916990FF98D7CC816AFD59EC50716EEBF20FC5`.

In particular, for a normalized ground condition q=(p,t,dot f), the
map f is coordinatewise continuous on a ground dense G_delta domain
U_f. The condition survives in Q exactly when there is a ground a in
[p] intersect U_f with t an initial segment of h and

    f(a)(n)<=h(n) for every n>=|t|.                            (1)

There is a dense set P of such quotient conditions represented by
nonempty compact sets K_h(q) in Cantor space. Finite compatibility
is exactly nonemptiness of the intersection of their compact sets,
interpreted in M[h]. Distinct quotient values may be represented by
choosing one compact representative each.

The external input is Goldstern--Goto,
[*Two variants of minimality in forcing extensions*, Definition 1.2 and Theorem 3.2](https://arxiv.org/pdf/2609.17153v1).
A single Hechler extension M[h] is b-minimal over M. We use only this
consequence:

    There is no x in M[h] which is Cohen over M and for which
    h eventually dominates every function in M[x].            (2)

Indeed, for any new real x, b-minimality supplies a function in M[x]
which exceeds h infinitely often. The cited theorem is for ordinary
Hechler forcing. No full-Hechler theorem is being applied to a fixed
old poset in a larger ground.

## 2. Adding old dense requirements to an evaluation domain

Let V be any dense G_delta subset of Cantor space with code in M.
The projection formula for q=(p,t,dot f) remains valid if its ground
evaluation points are restricted to V:

    pi_A(q)=sup{(t,f(a)):a in M intersect [p] intersect U_f intersect V}.
                                                                    (3)

To check the only new direction, start with an old Hechler condition
below pi_A(q) and normalize a common extension with q. Its finite
Cohen component p' forces the finitely many inequalities required
by the common terminal stem. Choose a ground point in
[p'] intersect U_f intersect V. The dense G_delta condition permits
this choice in M. The evaluated old Hechler condition then supplies
the same refinement as in the original projection proof.

Thus if q survives, it has a ground witness satisfying (1) which
also belongs to any prescribed such V. This assertion is stronger
than merely choosing some point in K_h(q). It follows from the
projection formula with the restricted domain.

## 3. Fitting a countable package into a compact refinement

A ground requirement is either a dense open subset D of C, or a
global nice C-name dot g for a function on omega. For each function
name fix a ground evaluation domain U_g and its evaluation map g.
For a countable package R belonging to M define X_R(h), in M[h],
to consist of the points x such that

* for each dense set D in R, x extends some member of D;
* for each name dot g in R, x belongs to U_g and g(x)<=*h.

**Lemma 1.** For every surviving normalized ground q_* in Q and
every countable ground package R, there is q in P with q<=q_* and
K_h(q) subset X_R(h).

**Proof.** Write q_*=(p_*,t_*,dot f_*). In M let V be the intersection
of U_{f_*}, all U_g for names in R, and all the open dense sets of
branches specified by the dense requirements in R. It is a dense
G_delta set.

Enumerate the names in R as dot g_j, repeating or adding zero names
if necessary, and form the global name

    dot F(n)=max({dot f_*(n)} union {dot g_j(n):j<=n}).           (4)

Its evaluation is continuous on V. In M choose a countable sequence
of maximal Cohen antichains such that meeting all of them ensures
membership in V and decides all coordinates of dot F. This is
possible by refining the open dense requirements and the deciding
antichains for the names involved.

For each n take a common maximal-antichain refinement of the first
n+1 of these antichains and of the antichains deciding dot F through
n. Enumerate it as (p_{n,j}:j<omega), allowing a finite index set when
appropriate. Arrange refinement of earlier levels. On their common
evaluation domain W, write j_n(x) for the selected index and put

    Fplus(x)(n)=max(F(x)(n),j_n(x)).                            (5)

The set W is a ground dense G_delta subset of V. All its antichains
and the name Fplus have been chosen in M, without using h. Now apply
(3) to W to choose a ground a in [p_*] intersect W satisfying the
inequalities (1) for q_*. This order of construction ensures that
the compact coding and its evaluation domain are fixed before the
witness is selected.

The function Fplus(a) belongs to M. Choose N>=|t_*| beyond a cutoff
at which h dominates it. Refine p_* to a finite prefix p of a which
decides dot f_*(n) according to f_*(a)(n) for |t_*|<=n<N. Then

    q=(p,h restricted to N,dot Fplus)                         (6)

is a ground condition, despite the choice of its finite components
in M[h]. It strengthens q_* and survives, witnessed by a. The tail
bound of q is at least f_*; the new stem entries obey f_* by (1).

As in the compact presentation, its evaluation set is

    K_h(q)=[p] intersect intersection_{n>=N}
           union{[p_{n,j}]:j<=h(n) and F(p_{n,j})(n)<=h(n)}.    (7)

Here F(p_{n,j})(n) is the value of dot F(n) decided by that antichain
member. Each union is finite, so (7) is compact. Refinement of the
levels makes every point in (7) belong to W, and its tail inequalities
are exactly those for Fplus. In particular K_h(q) is nonempty.
For a fixed j, equations (4)--(5) bound g_j(x)(n) by h(n) whenever
n>=max(N,j). Also W subset V supplies all dense requirements. This
proves K_h(q) subset X_R(h).

The compact coding in this proof is an instance of the retained dense
compact presentation with extra deciding antichains. Its finite
compatibility criterion follows from the same evaluation proof.
We may enlarge P to include all these ground-coded compact conditions.
It remains a dense presentation with that exact criterion.

## 4. No countable centered cover

**Theorem 2.** Over every ZFC ground M, A forces that Q is nowhere
sigma-centered.

**Proof.** Work in M[h] and fix a surviving normalized q_*. Suppose
the compact conditions below q_* are covered by centered families
C_n, n<omega. For each nonempty C_n, their compact sets have the
finite-intersection property. Compactness in M[h] supplies

    x_n in intersection{K_h(q):q in C_n}.                     (8)

If x_n is not Cohen over M, choose a ground dense open subset D_n
of C which it misses. If x_n is Cohen over M, use (2) to choose a
global ground name dot g_n with

    g_n(x_n) not <=*h.                                       (9)

A function name which is total only below a condition of x_n's
generic filter can be totalized outside that condition. Hence the
global-name convention causes no loss.

These choices form a countable set of elements of a fixed ground
set of requirement codes. Since A is ccc, this countable set is
contained in some countable R belonging to M. To see this directly,
take an A-name for an enumeration of the choices. For each position
a countable maximal antichain decides a ground code. The union of
all possible decided codes is a countable ground cover.

Lemma 1 gives a compact q<=q_* with K_h(q) subset X_R(h). Each x_n
is excluded from X_R(h): either it misses its D_n, or it violates
its named bound (9). But q belongs to some C_n, so (8) puts x_n in
K_h(q), a contradiction.

The argument works below every q_*. Every positive element of the
completed quotient has such a refinement. A sigma-centered cone
would give a centered cover of its dense compact suborder, which
the argument excludes. Thus no positive cone is sigma-centered.

In particular, no positive cone has a countable dense presentation
or a Cohen presentation. The theorem is about all centered covers,
not only the displayed cover by finite stems.

## 5. Under CH there is no uncountable centered extraction

**Theorem 3.** If M satisfies CH, A forces that Q is nowhere
precaliber omega_1.

**Proof.** There are at most continuum many dense subsets of the
countable Cohen poset and global nice Cohen names for functions.
In M enumerate all these requirement codes as

    (R_xi:xi<omega_1).

For each alpha<omega_1 the initial package

    R^alpha={R_xi:xi<=alpha}

is countable and belongs to M. Work in M[h], fix any q_* as before,
and use Lemma 1 to choose a positive compact q_alpha<=q_* with

    K_h(q_alpha) subset X_(R^alpha)(h).                        (10)

Suppose an uncountable index set I gives a centered subfamily.
Compactness yields x in the intersection of all K_h(q_alpha),
alpha in I, inside M[h]. Hechler forcing preserves omega_1, so I is
cofinal in the enumerating omega_1. Equations (10) therefore make x
meet every ground dense subset of C and give g(x)<=*h for every
global ground Cohen function name dot g.

Consequently x is Cohen over M and h dominates every function in
M[x], contradicting (2). Thus this indexed family has no uncountable
centered subfamily. Each quotient value occurs at most countably
often, since an uncountable constant subfamily would be centered.
Choosing distinct representatives gives an uncountable set witnessing
failure of precaliber omega_1. Since q_* was arbitrary, the failure
occurs on every positive cone.

This upgrades the earlier CH example excluding a common ground
evaluation point. Compactness would produce a point in M[h], possibly
new over M. The enumeration of both dense requirements and function
names, followed by (2), excludes those new common points as well.

## 6. Any infinite set of Cohen coordinates

**Corollary 4.** Replace C by C_I=Fn(I,2,<omega) for any infinite
ground set I. Its quotient by the same old terminal H^M is nowhere
sigma-centered, and under ground CH is nowhere precaliber omega_1.

Given a normalized condition q in the larger quotient, choose a
countably infinite J subset I in M containing the support of its
Cohen component and all coordinates used by its bound name. The
specified factor

    B_J=RO(C_J*H_h^full) <= B_I

is complete over A. It follows either from the retained shared-factor
construction or by factoring the Cohen coordinates and preserving
old countable Hechler maximal antichains in the remaining extension.
The condition q belongs to B_J and survives its quotient by A.

In M[h], B_J/G_A is a complete suborder of B_I/G_A and hence reflects
finite compatibility. Theorem 2 or 3 applies below q in the smaller
quotient. A centered cover of the larger cone would restrict to one
of the smaller cone, and an uncountable family witnessing failure of
precaliber in the smaller cone still witnesses it in the larger one.
This proves the corollary. Finite I is excluded; its Cohen forcing is
atomic and adds no reals.

## 7. What changes for the repair

The retained positive theorem gives precaliber omega_1 for the
single-Cohen preextension when M satisfies cov(meager)>omega_1,
and for arbitrary Cohen coordinate sets under the stated uncountable
Cohen forcing axiom. Theorem 3 shows that the ground hypotheses
cannot simply be deleted from that stronger conclusion.

The compact source still proves ccc of all finite powers of these
quotients, in every ground model. That conclusion is consistent with
Theorems 2 and 3. The canonical total amalgams can have precaliber
omega_1 before quotienting by A even when their quotients fail it.

For the repair, a requirement that every old-terminal remainder be
sigma-centered is therefore impossible already after one Cohen
preextension. The corresponding precaliber requirement fails under
CH. An invariant selecting different cores, or requiring only Knaster
at these factors, is not excluded by these results.

The remaining distinction is essential. Knaster only supplies
pairwise intersections of the compact sets. The compactness step in
Theorem 3 requires all finite intersections. It cannot be applied to
a linked family without an additional argument specific to Q. Even
under CH, sigma-linked posets with no uncountable centered subset
exist; see the proof of Proposition 5.5 in Krueger,
[*A forcing axiom for a non-special Aronszajn tree*](https://sites.math.unt.edu/~jkrueger/paper33.pdf).

These conclusions also cannot be transferred directly to S/S_0 in the
selector configuration. That changes the base, and the previous XOR
argument ruled out the proposed canonical-amalgam identification of
the actual selector join.

Thus the unrestricted Knaster theorem, the full selector's gap
interpolation question, and the consistency repair remain unresolved.
