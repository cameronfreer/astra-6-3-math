# One shared Hechler step already prevents Cohen recovery

2 November 2026. Author derivation and author check only. No independent
review or formal verification. This strengthens the earlier intersection
theorems. It does not prove the mixed quotient Knaster property or finish
the repair of Shelah's result. Earlier completed sources are unchanged.

## 1. The one-step intersection theorem

Let M be a transitive ZFC ground, let R be any ccc forcing, and let
N=M[G_R]. Let d be full ordinary Hechler generic over N. The specified
old/full embedding makes d Hechler generic over M as well.

**Theorem 1.** If c in N[d] is Cohen over M[d], then

    N intersect M[d,c] = M.                                (1)

This is equality of all sets, not just of reals. There is no forcing
axiom, no special reader for c, and no assumption that R itself has a
Cohen factor. Only one shared terminal Hechler step is required.

The key observation is that M[d,c] is itself a single Hechler extension
of M. Its Hechler generator can be chosen within one of d at every
coordinate. The Hechler minimality theorem then excludes real recovery;
the Knaster intermediate-model lemma excludes recovery of other sets.

## 2. Explicit absorption of an additional Cohen real

Use ordinary Hechler conditions (s,f) with unrestricted finite stems.
The subposet of conditions (s,2g) is dense. The map

    (s,2g) |-> ((floor(s/2),g), s mod 2)

is an order isomorphism onto the dense subposet of H times C in which
the Hechler stem and binary Cohen stem have equal lengths. Indeed, at
a new coordinate the inequality 2u+e>=2g, for e in {0,1}, is equivalent
to u>=g. Increasing bounds and extending stems are preserved exactly.
Equal stem lengths can be achieved densely in the product.

Consequently, if d is Hechler over M, then

    u(n)=floor(d(n)/2),      e(n)=d(n) mod 2

give an H times C generic pair over M, and M[d]=M[u,e]. In particular
e is Cohen over M[u]. If c is Cohen over M[d], then (e,c) is a pair of
mutually Cohen generic reals over M[u]. Define

    e_*(2n)=e(n),            e_*(2n+1)=c(n),
    h(n)=2u(n)+e_*(n).                                     (2)

Interleaving is the usual equivalence between two Cohen reals and one,
so e_* is Cohen over M[u]. The inverse of the displayed product
equivalence shows that h is Hechler generic over M. Moreover

    M[h]=M[u,e_*]=M[u,e,c]=M[d,c],
    |h(n)-d(n)|<=1 for every n.                            (3)

All inverse operations are explicit: obtain u and e_* from the half
digits and parity of h, recover e and c from the even and odd parity
coordinates, and reconstruct d=2u+e. Thus for names in the original
ambient algebra, <d,c> and <h> have exactly the same complete Boolean
generators. This is not a claim that the original d was replaced in
the old/full embedding.

Although h dominates every function of N, it cannot be full Hechler
generic over N. If it were, its half digits u and parity e_* would be
H times C generic over N. Splitting the parity coordinates would make
(e,c) jointly Cohen over N[u], hence make c Cohen over N[u,e]=N[d].
This is impossible because c belongs to N[d]. Thus (2) cannot be used
as a new old/full quotient factorization with h as terminal generic.

## 3. Minimality excludes a common new real

We use Goldstern--Goto,
[Two variants of minimality in forcing extensions, Definition 1.2 and Theorem 3.2](https://arxiv.org/pdf/2609.17153v1):
every ordinary Hechler extension L of M is b-minimal. In the form needed
here, for every real x in L minus M and every z in L intersect omega^omega,
some function in M[x] is not eventually bounded by z. This is a statement
about arbitrary z in that extension, not only its canonical generic.

Put L=M[d,c]=M[h]. Suppose x in N intersect L is a new real. Then
M[x] is contained in N. The original terminal d is in L and dominates
every function of N, since it is full Hechler over N. In particular d
eventually bounds every function of M[x]. This contradicts b-minimality
of L over M. Therefore

    N intersect L intersect 2^omega = M intersect 2^omega. (4)

This use of minimality does not assume that d is Hechler generic over
M[x] within L. Its domination of M[x] alone is enough. Equivalently,
one could use h in place of d: (3) and domination of each f+1 show that
h also dominates every f in N.

## 4. Passage from reals to all sets

We use the proved lemma in
[No preterminal sets are recovered after shared Hechler blocks, Sections 1--2](no_preterminal_sets_recovered_after_shared_blocks.md):
an intermediate extension of a Knaster extension which has no new reals
is the ground model. The proof makes every no-real Knaster complete
algebra atomic by constructing a refining omega_1-tree of countable
antichains. An uncountable linked family would give a branch with
uncountably many pairwise incompatible siblings.

Here L is a Hechler extension of M and hence is Knaster over M. If z
is a set of ordinals in N intersect L, its intermediate extension M[z]
inside L is also contained in N. Ground names and their evaluations
from z give this containment. Equation (4) says M[z] has no new reals,
so the lemma gives M[z]=M and z is old.

If any new set were in the intersection, choose one of least rank.
Every member would then be in M. Code that set by a set of ordinals
using a ground well-order of a sufficiently large ground rank segment.
The code belongs to both N and L and is new, contrary to the preceding
paragraph. This proves (1) without treating the intersection itself as
a ZFC model.

The proof works for every actual endpoint which is Cohen over M[d].
If a name has only partial Cohen support, localize to that support.
No claim that the raw name induces a full-support Boolean embedding
on the original entire algebra is needed for the model statement.

## 5. Consequences for the actual mixed factor and shared blocks

For the specified algebras

    B=RO(R*H_full),       A=RO(H^M),       F=<A,c>,

the common complete algebra RO(R) intersect F is atomic, with at most
countably many atoms. Its extension lies in the intersection (1), so
adds no new set. This does not make it the two-element algebra: a
shared old-valued integer or bit can give a nontrivial atomic factor.
It also does not identify the two factors as a regular product.

The same argument applies over any chosen intermediate ground before
a shared successor Hechler step. In particular let R be ccc, let
d_0,...,d_(m-1) be a finite shared full block, and write

    M_k=M[d_0,...,d_(k-1)],
    N_k=N[d_0,...,d_(k-1)].

If c is Cohen over M_m, then for every k<m,

    N_k intersect M_m[c] = M_k.                            (5)

For k=m-1 apply Theorem 1 over M_(m-1), with preextension N_(m-1).
For smaller k, use the same theorem without an added Cohen real to
obtain N_k intersect M_(k+1)=M_k, and descend through the finite block.
The no-Cohen version follows from Sections 3--4 with L=M[d] directly.
This proves (5) for m=1 as well. No passage to an infinite limit is
asserted.

A countable jointly Cohen family over M[d] can replace c: it is
equivalent to one Cohen real and can be absorbed in the same way.
Merely assuming that every finite subfamily is jointly Cohen does not
establish this hypothesis for a countably infinite family.

## 6. The Hechler preextension also permits a sigma-centered tail

For the test case N=M[a], where a is full Hechler over M, there is a
further strengthening. Let L be an intermediate extension of M[d]
inside N[d], obtained through a sigma-centered complete factor of the
quotient over M[d], with that cover belonging to M[d]. Then

    M[a] intersect L = M.                                 (6)

The Cohen absorption argument need not hold for an arbitrary
sigma-centered tail. Instead use Palumbo's theorem that every new
real in a Hechler extension generates an intermediate model containing
a Cohen real over the ground. The ZFC theorem and its application to
ordinary Hechler forcing are in
[Hechler forcing and its relatives, Section 8, Theorem 8.1 and its introduction, printed pages 36--37](https://escholarship.org/content/qt41f4123s/qt41f4123s.pdf).
The theorem is first stated for tree Hechler forcing; the text explicitly
passes it to ordinary Hechler forcing by the complete embedding.

If a new real x belonged to M[a] intersect L, choose a Cohen real y
over M in M[x]. Then y belongs to that intersection too. In the
quotient over M[d], the intermediate complete algebra generated by y
is the specified quotient

    (C_y*H_full)/H^M.

It is nowhere sigma-centered by
[Centering obstructions for the old Hechler quotient](old_hechler_quotient_centering_obstructions.md).
It cannot be a factor of the sigma-centered forcing producing L.
If recovery is asserted only below a positive ambient condition,
the multiplication-and-projection argument in
[Cohen endpoints do not recover preterminal reals, Section 4](cohen_endpoints_do_not_recover_preterminal_reals.md)
embeds a positive interval of that nowhere sigma-centered algebra
into an interval of the sigma-centered factor, giving the same
contradiction. Thus no new real is common.

Finally L is Knaster over M: first force with the old H, then with
the forced sigma-centered factor. Section 4 promotes real non-recovery
to (6). No forcing axiom is used in this strengthening either.

## 7. What this changes, and what it leaves open

The earlier two-step hypothesis for arbitrary preforcing was unnecessary
when the added endpoint is Cohen. Theorem 1 supplies the missing one-step
case for all ccc R. The stronger sigma-centered-tail statement in (6)
also covers the Hechler preextension currently under examination.

Thus a mixed endpoint cannot be used to recover a new preterminal real,
tree, or ordinal-coded object, even in this one-step setting. The
remaining possible obstruction must involve dependence without such
recovery. Equality of the model intersection, or atomicity of the
common complete factor, does not ensure Knasterness of B/F.

In particular the recoded h in (2) is Hechler generic over M and
provably fails full Hechler genericity over N. Treating it as full
Hechler over N would erase precisely the mixed-factor issue. Neither
the arbitrary R=H Knaster theorem nor its failure has been proved
here. The stronger preparation from the
preceding Cohen-preextension theorem still cannot be substituted into
the current Luzin preparation without changing that construction.

Frozen local inputs:

    no_preterminal_sets_recovered_after_shared_blocks.md
    26E49644CCF3F3FC45E0E03FB377F30E1744A4BAE6348ED04BF82781435A22F1

    cohen_endpoints_do_not_recover_preterminal_reals.md
    8CEB62DD39F0A527D880B58C441278551774418BCE2EF285C7D10848C3459D37

    old_hechler_quotient_centering_obstructions.md
    5184D51F4F0886D5311D31B4DD856CA7F5CC38C687C9338BEA96B59340156D46
