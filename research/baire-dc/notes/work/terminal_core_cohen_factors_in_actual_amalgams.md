# Every Cohen factor of the terminal core is good in the actual amalgam

18 October 2026. Root derivation. No independent review or formal
verification of this note has been performed.

The natural terminal core of a two-copy long-Hechler amalgam can
have a nowhere-Knaster remainder. Nevertheless every specified
single-Cohen subalgebra of that core has a Knaster quotient in
the entire amalgam. This includes new factors mixing both terminal
generics, not only factors already in a vertex.

The proof uses a comparison preserving finite meets and the
specified Cohen projections. It does not use fusion of frozen
Hechler conditions in the combined model, and it does not assert
regularity of that comparison.

## 1. Statement with arbitrary Knaster initial forcings

Work in M satisfying ZFC. For i=0,1 let R_i be Knaster and let

    B_i=RO(R_i*H_i^full).

Let T_i be the specified complete old terminal algebra RO(H^M)
inside B_i. Choose any specified complete single-Cohen E_i in
T_i and a complete isomorphism E_0 -> E_1. Use the isomorphism
to identify their standard Cohen generators, and write E for
the common edge. Form the canonical amalgams

    D=B_0 *_E B_1,
    S=T_0 *_E T_1.

Then S is complete in D, and

    every specified complete single-Cohen C in S
    forces D/C Knaster.                                (1)

No CH assumption is used. The initial forcings need not be Cohen
forcings. In particular, R_0=R_1=P_omega1 gives an assertion about
the actual long-Hechler amalgam from the preceding investigation.
The edge E may be any specified Cohen factor of the old terminal
algebras, with the chosen identification; it need not be parity.

The constraint is that E_i and the target C lie in these specified
old terminal cores. An arbitrary factor using private preterminal
parameters is not covered by (1).

## 2. Old Cohen names in a Borel sweet presentation

We give the comparison argument explicitly. A presentation P has
a Borel real-coded condition domain, Borel incompatibility, and
a Borel operation m(p,q) representing the exact Boolean meet,
with a formal zero. Suppose its full recomputation is sweet in
every forcing extension containing its code.

For W=M or any forcing extension, use the same definitions to
form P^W. If an M-coded countable maximal antichain failed to
be predense in P^W, there would be a valid positive condition
incompatible with every member. That existence assertion is
analytic in its old real parameters, so it is absolute and
cannot first hold in W. This is preservation of M-coded
antichains, not regularity of the entire fixed P^M inside W.

Let c be an M-coded P-name generating a complete single-Cohen
factor. Fix countable deciding antichains A_k in M whose labels
are length-k binary strings. If P^W did not force c Cohen over W,
some positive p and a W-coded closed nowhere-dense tree K would
satisfy

    p is incompatible with every member of A_k
    whose label is not in K, for every k.                (2)

Conversely, (2) forces c to be a branch of K. The witness relation
in p and K is Borel, so its existential assertion is analytic and
would reflect to M. This contradicts the original Cohen factor.
The old positive witnesses for every finite output string also
preserve full support. Thus c remains full-support Cohen under
full recomputation, over the entire new model.

For a condition p put

    d_p(w) iff p is compatible with some member of A_|w|
               labeled w.

Its Cohen projection is the regular open set

    pi_c(p) = union { [v] : for every w extending v, d_p(w) }. (3)

To justify (3), a cylinder is contained in a regular open set
exactly when every subcylinder meets it. Each test d_p(w) is a
countable disjunction of Borel compatibility tests, so (3) gives
a Borel code operation. Positivity and overlap of projections
are Borel as well.

Now work in W with

    P^M subset F subset P^W,

where F contains zero and is closed under m. Use the inherited
forcing order, or equivalently its separative order. Compatibility
in F agrees with compatibility in P^W, since a positive meet is
already in F. The old deciding antichains remain predense in F.
The same witness test (2) and the same projection formula (3)
therefore apply to F. In particular F forces c Cohen over W,
and its projections agree with the projections in P^W.

In the c-extension, for surviving p,q in F,

    p,q compatible in F/c iff pi_c(m(p,q)) belongs to G_c. (4)

The identical test holds in P^W/c. Its quotient is topologically
sweet, hence Knaster, by the specified Cohen-quotient theorem.
Thus (4) gives an incompatibility-preserving comparison into a
Knaster forcing, and F/c is Knaster. Repeated images present no
problem: either an image occurs uncountably often, or an
uncountable set of distinct images can be thinned.

No arbitrary new antichain of F has been transported to P^W.
Only old named antichains and exact finite-meet compatibility
are used. This is the comparison mechanism from the earlier
amalgamation note, with its model scope made explicit.

## 3. The old terminal amalgam has the required presentation

Normalized ordinary Hechler forcing has Borel conditions,
incompatibility, and exact meets. The meet of two compatible
conditions uses the longer stem and the maximum of the bounds;
incompatible conditions give zero. Its full recomputation is
classically sweet.

Fix the old names for the two identified edge generators. By
Section 2 they remain Cohen in each full recomputation. Present
the old terminal amalgam by pairs (p_0,p_1) of positive Hechler
conditions whose edge projections overlap. Formula (3), applied
to the edge names, makes admission Borel. The meet of two pairs
is the pair of coordinate meets if its projections overlap, and
zero otherwise. This is the exact Boolean meet of their two
rectangles in the canonical amalgam. It gives Borel zero and
incompatibility tests.

Call this Borel presentation P. Its completion in M is the
specified S. In any extension W, it presents the canonical
amalgam of the two full H^W forcings over the transported edge.
The sweet-amalgamation theorem makes this recomputation sweet.

Consequently every M-specified Cohen C in S has a real-coded
name eligible for Section 2. The coding uses countable deciding
antichains in P; it puts no Borel-reader restriction on C.

## 4. Collecting the independent initial factors

Let R=R_0 times R_1 and N=M[G_R]. In N let

    F_i=H^{M[G_(R_i)]}

with its fixed conditions and order from that coordinate model.
Each F_i contains H^M, and its finite meets agree with those in
H^N. Section 2 for the one-coordinate Hechler presentation makes
the edge E a complete Cohen factor of each F_i over N. Its
projections are the same as in full H^N.

Form F=F_0 *_E F_1 using admitted condition pairs. Then

    P^M subset F subset P^N,

and F is closed under the exact meet operation. Admission and
incompatibility agree with P^N because the edge projections do.
If the inherited semantic order is used, it gives the same
forcing as the coordinatewise pair order: it lies between that
order and its separative order, by preservation of compatibility.

There is an exact forcing equivalence

    D = RO(R*F),                                        (5)

preserving the original initial generics and the old core S.
Here is the factorization check. In M[G_(R_i)] the edge is Cohen,
so each original B_i factors as

    R_i * Cohen_e * Q_i = Cohen_e * R_i * Q_i.

The exchanged Cohen order is the fixed countable order, with
full support. The quotient Q_i is interpreted from its own
R_i-and-e extension. Amalgamating the two vertices over e gives

    Cohen_e * ((R_0*Q_0) times (R_1*Q_1)).

Collect the independent first coordinates R_0,R_1 and commute
their product with the fixed Cohen order. The result is

    R * Cohen_e * (Q_0 times Q_1),

with each Q_i retained from its own coordinate model. In N this
last two-stage forcing is exactly the canonical F_0 *_E F_1,
because its surviving conditions and E-projections are the same.
This proves (5). No Hechler factor has been made full over the
other vertex's initial model.

## 5. The target Cohen quotient

Fix the original specified C in S, with generator c. Apply
Section 2 to P^M subset F subset P^N. It gives

    R forces c Cohen over M[G_R], and C_c forces F/C_c Knaster.

Thus (5) factors, with the same c, as

    R * Cohen_c * (F/C_c)
      = Cohen_c * R * (F/C_c).

R is Knaster in M, since it is a finite product of Knaster
forcings, and the fixed R remains Knaster in the Cohen extension.
After R, the last quotient is Knaster by the comparison theorem.
Two-step Knaster preservation proves C forces D/C Knaster.

The original S is complete in D. One can see this from the
unchanged-edge inclusions T_i into B_i and the product of their
quotients over E. Alternatively, preservation of all M-coded
P-antichains in R*F gives the complete old-algebra embedding in M.
The factor C in the conclusion is therefore its specified image
in D, not a replacement chosen after forcing.

## 6. The parity example and a new explicit mixed factor

For parity edges, write b_i=2d_i+e, with the same binary e at
both vertices. The half-digit splitting gives

    S = RO(Cohen_e times H_(d_0)^M times H_(d_1)^M),
    D = RO(Cohen_e times B'_0 times B'_1),

where B'_i=RO(R_i*H_(d_i)^full) is a fixed original-model
forcing in this product representation. In particular the
product is not replaced by an iteration of recomputed factors.

Define

    c(n)=1 iff d_0(n)<d_1(n).

This is full-support Cohen in the old terminal product. Below
any product condition, extend both stems to a common length.
Every further finite comparison pattern can then be realized:
choose both digits above their required bounds and order them
according to the desired bit. This meets every ground Cohen
dense set. The initially forced comparison prefix merely fixes
the finite Cohen condition from which to meet that dense set.

Hence C_c is a specified Cohen factor of S and (1) gives a
Knaster quotient in the actual long amalgam. This factor mixes
the two terminal magnitudes, rather than belonging to one vertex.
More generally (1) covers every specified Cohen factor in S.

For completeness, it is not contained in either original vertex.
In M[e,d_0], the other fixed old Hechler coordinate can change a
fresh comparison bit below any condition: d_0 eventually exceeds
each old bound, so at a late coordinate one can put d_1 on either
side of d_0. Thus the comparison real is not in M[e,d_0]; the
other direction is symmetric. The canonical unchanged-edge
product calculation gives S intersect B_i=T_i. Containment in
B_i would therefore imply containment in T_i, which was just
excluded.

Under d^M=omega_1, the preceding natural-core result simultaneously
gives S forces D/S nowhere Knaster. These assertions concern
different quotient bases. The goodness of all Cohen subfactors
of S does not imply goodness of S itself.

## 7. A further homogeneity operation and its limit

Take R_i=P_omega1 and let the existing group acting on D have
size at most c^M. The old terminal core S has size at most c^M.
There are at most c^M complete isomorphisms between its specified
single-Cohen subalgebras: such factors and maps are determined
by countably many Boolean generators and their images.

Both endpoints of each such map are now good in D by (1).
The retained simultaneous equivariant construction therefore
extends all these maps, preserves the existing group action,
and adds a Knaster remainder. The resulting algebra and group
still have size at most c^M. These tasks include the new mixed
factors of S created by the first amalgamation.

The statement also applies internally over a common complete
parameter base A, provided the specified construction above is
performed in its extension and the edge and target factors are
single Cohen there. It does not allow enlarging A silently or
assuming an absolute Cohen factor stays Cohen over that larger A.

This advances a further class of actual homogeneity tasks. It
does not prove that every Cohen factor of D lies in S, or that
its preterminal reader data can be placed there. New factors
depending on private initial generics remain outside the theorem.
Preservation through the subsequent full domination steps and
the final parameter and good-value coverage are still required.

## Sources and status

The comparison and factor-collection mechanism is developed in
`outputs/cohen_amalgam_quotients_2026-10-17.md`, Sections 2-6,
SHA-256 `CB3B783AA25D2F7B147509331F9EDA38085DD7AE77E2D6F768A809A7EC8CEDEE`.
This note proves the specific application explicitly instead of
assuming that each whole long-Hechler vertex belongs to that
source's stronger capturing class.

The primary sweetness inputs are Roslanowski and Shelah:

* *Sweet & sour and other flavours of ccc forcing notions*,
  Theorem 4.1.5(1), https://shelah.logic.at/files/95909/672.pdf .
* *How much sweetness is there in the universe?*, Theorem 3.7,
  https://shelah.logic.at/files/95398/856.pdf .

Completion transfer for the arbitrary specified Cohen embedding
is the argument checked in `audit_countable_hechler_sweetness.md`,
SHA-256 `3726C97C3E429373B8A77C080B677BF1DE1E270E114F6DE20AEABD1B3ECCD990`.
The homogeneity step uses `good_quotient_homogeneous_completion.md`,
SHA-256 `CB48A813D382BBB1912057BD025E988F40148F66F71F50353A0D2EDE053B90C0`.
The simultaneous bad-core assertion uses
`amalgam_natural_core_nowhere_knaster.md`, SHA-256
`C137FB567F2AA01E6C90844929813B9830CC44E9F269B22E7E006305EA239302`.

The present application, its comparison checks and the explicit
comparison real have root review only. The full consistency
repair is not a conclusion of this note.
