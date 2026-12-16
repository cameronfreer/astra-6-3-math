# Branching evaluations for full fresh-branch endpoint quotients

2 November 2026. New author derivation. No independent review or formal
verification. The theorem handles a specified family of endpoints. It
does not settle every relative Cohen endpoint or the full Shelah repair.

The perfect-set argument extends from a Cohen preextension to an arbitrary
ccc preextension under a forcing axiom for finite trees of its conditions.
For the actual fixed product of unused vertices, this axiom can be supplied
by an additional repeated forcing in the parameter base. This is a
modification of that base, not a claim that the unmodified base already
has the required axiom.

## 1. A forcing of finite splitting systems

Let P have a weakest condition 1. Define Split(P) as follows. A condition
u consists of a natural number n_u and a function

    u:2^(n_u) -> P.

For v stronger than u require n_v>=n_u and

    v(t) <= u(t restricted to n_u) for every t in 2^(n_v).   (1)

Repeating each leaf value at all its descendants raises the height
without changing the separative forcing value. The height-zero
condition with value p is denoted root(p).

**Lemma 1.** If all finite powers of P are ccc, all finite powers of
Split(P) are ccc.

For an uncountable family in a finite power of Split(P), make all the
finitely many heights fixed. Its leaf values form an uncountable indexed
family in one finite power of P. Two compatible tuples have coordinatewise
common extensions at those heights, which give a common extension of the
original splitting systems. Repetitions cause no difficulty.

For each fixed z in 2^omega, evaluation

    pi_z(u) = u(z restricted to n_u)

is a forcing projection onto P. Given p<=pi_z(u), replace just that leaf
by p. This gives the required lift below u. Thus P is a complete factor
of Split(P). The map p -> root(p) is not asserted to be the complete
embedding; the embedding is induced by the projection pi_z.

For a set K, use finite-support powers. There is a forcing equivalence

    Split(P^K) equivalent to Split(P)^K.                    (2)

Indeed, a condition on the left has finitely many leaves, each using
finitely many K-coordinates. At each coordinate collect the leaf values
into a splitting system of the same height. Conversely, in a finite
product condition on the right, raise its finitely many heights to one
common height by repeating leaves, and read the tuple at each leaf.
These operations preserve extensions and give mutually inverse
presentations after the inessential height repetitions are identified.
The equivalence transfers cone forcing axioms as well as generic filters.

## 2. The forcing axiom produces continuous evaluations

Write coneFA_omega1(S) for the assertion that any at most omega_1 dense
open subsets of a cone of S are met by a filter containing that cone's
starting condition.

Work in W. Suppose all finite powers of R are ccc and

    coneFA_omega1(Split(R)).                                (3)

Let dot x be an R-name which the top condition forces to be a new
binary real over W. Given at most omega_1 R-names dot f_alpha for
functions on omega, their coordinate-deciding antichains supply dense
sets D_(alpha,k) in R. Also take antichains deciding every bit of dot x.
For each such dense set D, the requirement

    every leaf value of u belongs to D                     (4)

is dense in Split(R): refine finitely many leaves independently.

There are also countably many dense requirements ensuring that the
eventual x-values separate different branches. For every n require
height at least n and pairwise incompatible decided x-prefixes at all
leaves. This is dense because no positive R-condition can force x to
be an old real. Its tree of possible x-prefixes has no isolated branch;
finitely many leaf conditions can therefore be strengthened to decide
pairwise incompatible finite prefixes. Include the requirements to
decide the first k bits at all leaves for every k.

If G is a filter on Split(R) meeting these requirements, define for
z in 2^omega

    H_z = upward closure in R of
          {u(z restricted to n_u):u in G}.                 (5)

This is a filter. A common strengthening of two elements of G gives
a common R-strengthening along each branch. It meets every chosen D,
because an element of G satisfying (4) does so on every branch.

Evaluation of the selected names gives maps

    X(z) = x[H_z],       f_alpha(z) = f_alpha[H_z].          (6)

They are continuous: each coordinate is decided at all leaves of one
finite system in G. The separating requirements make X injective.
These maps have codes in W. Their definitions and finite witnesses
remain valid on new branches z in outer models. In particular, X(z)
is new over W whenever z is new, since the continuous injection on
compact Cantor space has an inverse on its range coded in W.

Compactness supplies, for each alpha, a function h_alpha in W such that

    f_alpha(z)(k) <= h_alpha(k) for all z and k.             (7)

These inequalities also hold for the full interpretations in extensions.

We need a simultaneous selection of original R-conditions as well.
Given an omega_1-indexed family p_alpha in R, ccc of Split(R) supplies
a cone u_* such that its generic filter contains root(p_alpha) for
uncountably many alpha. Explicitly, the tail joins of root(p_alpha)
stabilize at a positive value in the completion. Below a condition
in that value, the requirements

    u <= root(p_alpha) for some alpha>beta                 (8)

are dense for each beta<omega_1. Apply (3) on this cone, including
(4), the separating requirements, and (8). Then

    J = {alpha:some u in G satisfies u<=root(p_alpha)}

is uncountable in W, and every H_z contains p_alpha for every alpha
in J. This is a ground set of indices, not a set first added by a
generic branch.

## 3. Finite evaluation witnesses after a fresh-branch endpoint

Let

    B = RO(R*H_d^full),        A = RO(H^W),
    c = tau_(dot x)(d),       F = <A,c> <= B.

The label data e and v are as in the preceding perfect-set note, with
every v-fiber infinite. Old Hechler maximal antichains remain predense
after R. The retained fresh-branch theorem makes c Cohen over W[d],
so F/A is Cohen on the support of its raw name.

We use a finite-witness fact that does not require the evaluation
filter on R to be generic over W.

**Lemma 2.** In an outer model let d and c induce an F-generic extension
of W. Suppose H is a filter on the fixed R meeting the chosen deciding
antichains for x and finitely many f_i. Put x*=x[H], and suppose

    c=tau_(x*)(d),
    p_i in H,
    s_i is an initial segment of d,
    f_i[H](k)<=d(k) for k>=|s_i|.

Then the original conditions q_i=(p_i,s_i,dot f_i) have a positive
common meet in B/G_F.

**Proof.** Otherwise choose a rectangle a meet [t initial in c] in
G_F incompatible with their B-meet, where a=(v,g) is an old Hechler
condition. Choose a finite initial segment w of d extending all s_i
and v, long enough that its visits to A_(x*) already spell t. Only
finitely many bits of x* determine these visits and nonvisits.

Directedness of H gives r in R below all p_i and all the relevant
antichain decisions for those x-bits and for f_i on [|s_i|,|w|).
Then r forces those decisions to match the displayed evaluations.
Consequently the ground B-condition

    (r,w,max(g,dot f_0,...,dot f_(m-1)))

extends all q_i, extends a, and forces c to extend t. The bounds at
new stem positions hold by the hypotheses and a in G_A. All components
of this finite condition belong to W, even if selected in the outer
model. This contradicts the choice of the rectangle and proves the
lemma.

## 4. The full fresh-branch quotient theorem

**Theorem 3.** If all finite powers of R are ccc, (3) holds in W, and
R forces x to be new over W, then

    F forces B/G_F has precaliber omega_1.                  (9)

**Proof.** Suppose an F-condition forces an omega_1-sequence dot z_alpha
of positive quotient conditions with no uncountable centered subfamily.
As in the preceding perfect-set proof, refine to a starting rectangle

    r_0=a_0 meet [t_0 initial in c],

where a_0 forces [t_0] to be inside the support of the raw Cohen name.
For each alpha choose a rectangle

    r_alpha=a_alpha meet [t_alpha initial in c] <= r_0

and an original normalized B-condition q_alpha which r_alpha forces
positive and below dot z_alpha. Choose a further condition

    e_alpha=(p_alpha,s_alpha,dot f_alpha) <= q_alpha meet r_alpha.

Write a_alpha=(v_alpha,g_alpha). Require s_alpha to extend v_alpha and
obey g_alpha at its new positions. Increase f_alpha by g_alpha. Also
extend the finite stem and refine p_alpha until p_alpha forces the
visits within s_alpha to produce at least |t_alpha| labels, starting
with t_alpha. This only requires finitely many decisions about x.

Make s_alpha=s and t_alpha=t on an uncountable ground index set. Apply
Section 2 to its p_alpha, all f_alpha, and x. Obtain continuous maps
X and f_alpha, an uncountable ground subset J, and branch filters H_z
which all contain p_alpha for alpha in J. Since the selected filters
meet the bit antichains, p_alpha's finite assertion about x and s is
true of X(z) for every z. Thus those finite visits spell t on every
branch.

Bound the continuous maps f_alpha by h_alpha as in (7), enlarging
h_alpha to dominate g_alpha and the bound of a_0. The old Hechler
conditions b_alpha=(s,h_alpha), alpha in J, strengthen a_alpha.
They lie below one common condition with stem s below a_0. Ccc of A
supplies a_* below this condition forcing

    I={alpha in J:b_alpha in G_A} uncountable.              (10)

Now add an auxiliary Cohen branch z over W and then a full Hechler
real d over W[z], below the old condition a_*. The real X(z) is new
over W. By the retained fresh-branch theorem,

    c*=tau_(X(z))(d) is Cohen over W[d].

The finite visit decisions make c* extend t, hence t_0. Since d is
below a_0, the raw support condition is satisfied. Thus (d,c*) induces
an F-generic extension below r_0.

For alpha in I, the branch filter H_z contains p_alpha and its
evaluated f_alpha is bounded by h_alpha, hence by d past s. Lemma 2
therefore gives joint compatibility in B/G_F for every finite subset
of the e_alpha, alpha in I. The set I belongs to W[d] and is uncountable
there. The compatibility statement is about fixed Boolean elements
and the induced F-generic filter, so the finite witnesses prove it
already in W[d,c*]; no new uncountable index set is used.

Also a_alpha belongs to G_A and c* extends t_alpha=t, so r_alpha
belongs to G_F for alpha in I. The original dot z_alpha, alpha in I,
are therefore centered in this F-extension. This contradicts r_0.
All the auxiliary forcings are ccc and preserve omega_1, completing
the proof.

The argument handles arbitrary R-names for the Hechler bounds. It
does not assume a real-coded presentation of R, a Cohen factor of R,
or genericity over W of the evaluation filters H_z.

## 5. Supplying the axiom for the actual fixed product remainder

Let N be a ZFC model, Q a fixed poset all of whose finite powers are
ccc, and put P=Split(Q). Let |L|>omega_1, and force over N with P^L.
In W=N[G_(P^L)], for every ground set K let R be the fixed Q^K.

**Corollary 4.** In W, all finite powers of R are ccc and

    coneFA_omega1(Split(R)) holds.                          (11)

Indeed, Lemma 1 gives ccc of every finite power of P. The wide-repetition
theorem applied to P gives coneFA_omega1(P^K) in W. Equation (2)
transfers this to Split(Q^K). Also Q is a complete factor of P, so
P^L times any finite power of Q^K is a complete subforcing of a
finite-support power of P. It is ccc. Consequently those fixed
powers of R remain ccc after P^L.

The wide-repetition theorem, including the quantification over new
dense families, is Theorem 1 of
[Wide repetition and cores after a Hechler successor](wide_repetition_and_hechler_successor_cores.md),
SHA-256 `C017E590EC00A9525799F9F886B1349238C6C96E63735C064F34ED42E1C6288A`.

Now take the actual mixed vertex

    N=M[h],
    Q=RO(Cohen_y*H_h^full)/RO(H^M).

Its finite powers are ccc by the retained canonical amalgamation
theorem. One can first include any chosen original coordinate core
Q^J in N, then add more than omega_1 copies of Split(Q) to that
parameter model. The finite powers of Split(Q) remain ccc after
Q^J: the joint forcing embeds completely in a finite-support power
of Split(Q), using the fixed-branch projections. The same argument
then proves (11) over this larger parameter base.

For the unused original vertices, R=Q^K. In particular the XOR of two
unused vertex Cohen reals is a new real over the enlarged base. The
fixed regular XOR factor remains regular in this extension. Apply
Theorem 3 after the full new terminal Hechler step. The entire quotient
over the enlarged terminal core and its fresh-branch endpoint has
precaliber omega_1. This conclusion concerns the full Q^K remainder,
not only the Cohen subfactor analyzed in the preceding note.

There is a further useful fact about a single added vertex.

**Proposition 5.** In the original model M, the algebra

    A * Split(E/G_A),

with E=RO(Cohen*H_full) and A its specified old Hechler factor,
has a sigma-centered dense presentation.

Decide the finite height of a splitting-system condition with the
A-coordinate. At a fixed height n its leaf values form a condition
in A*(E/G_A)^(2^n), the finite canonical amalgam of 2^n copies of E
over A. That amalgam has a classically sweet dense presentation and
is therefore sigma-centered. The fixed-height map into A*Split(E/G_A)
preserves finite compatibility. Its countable centered cover remains
centered in the larger forcing. Taking these covers over all finite
heights proves the assertion.

The finite sweet amalgams used here are recorded in
[Countable repetition gives good sweet cores](countable_repetition_gives_good_sweet_cores.md),
SHA-256 `545DD170A65778E72A6F1E47E835D37B028626C030E363965CA11C0F0919E4FC`.
This proof gives sigma-centeredness, not the sequence and neighborhood
axioms needed to claim sweetness of the added vertex.

## 6. What the modification does not establish

The additional copies of Split(Q) are a genuine extra forcing before
the terminal Hechler step. The existing wide Q-product theorem does
not by itself supply (11) for Split(Q^K). No equivalence between Q and
Split(Q), and no completeness of the diagonal root map, is asserted.

The construction remains ccc, with the original Q-vertex factors
retained. Sweetness of the enlarged vertex algebra is not established
here. Nor is preservation through subsequent full Hechler or
homogeneity stages established.

Most importantly, Theorem 3 applies to endpoints of the form
tau_x(d), where x is new in the preterminal R-extension. It does not
classify arbitrary relative Cohen names depending on R and d. The
universal endpoint property and the final BP plus DC_omega1 model
remain to be constructed.

## Sources for the retained endpoint argument

The fresh-branch theorem and ordinary-Hechler source check are in
[Independent audit of the fresh-branch argument](independent_bounding_audit.md),
SHA-256 `6012F88A707A33330E5A8756D8FB90E19E83041824E3B616352CD021B20A6F23`.
The raw-support rectangle argument and the Cohen-only predecessor are in
[Perfect-set extraction for the fresh branch quotient](perfect_set_extraction_for_fresh_branch_quotients.md),
SHA-256 `0C90A6E399546942EC14EC965DC88CC2790170D22FD9C066EFE037C4BB7FE204`.
The regular XOR factor is in
[XOR in shared Hechler amalgams](xor_in_shared_hechler_amalgams.md),
SHA-256 `FB4B2CC03AF315102397CB718207490B3B4EC91420EC01B25B756BC86EE03D95`.
