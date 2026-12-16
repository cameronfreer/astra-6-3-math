# A persistent cover from a Cohen real followed by domination

18 October 2026. Direct proof of a standard category-covering fact for use
in the repair construction. This note makes no priority claim.

Let M be a transitive ZFC model, let z in 2^omega be Cohen over M, and
let N contain M[z]. Suppose d in N intersect omega^omega eventually
dominates every function in M[z] intersect omega^omega. Define in N

    g(0)=0,
    g(n+1)=max(g(n)+1,d(g(n))),
    I_n=[g(n),g(n+1)),
    W(z,d)={x in 2^omega: for all sufficiently large n,
                          x|I_n != z|I_n}.

Then W(z,d) is a meager F_sigma set containing the full N-interpretation
of every meager Borel set whose code belongs to M. Its Borel code continues
to have that inclusion in every further forcing extension of N.

The hypothesis concerns domination over M[z], rather than just over M.
In particular the theorem does not assert that one ordinary Hechler step
alone covers the old meager ideal.

## The common cover is meager

For each k, the set

    W_k=intersection_{n>=k}{x:x|I_n != z|I_n}

is closed. It is nowhere dense: given any finite binary cylinder, choose
n>=k with g(n) beyond its length and extend the cylinder by assigning the
block I_n to agree with z. The resulting subcylinder misses W_k. Since
W(z,d)=union_k W_k, it is meager and F_sigma. The definition of this cover
depends only on z,d, not on the old meager set to be covered.

## A function associated with each old meager code

Fix in M a meager Borel set X and an increasing sequence (F_k:k<omega)
of closed nowhere dense sets covering X. Such a sequence and its codes
can be chosen in M. All sets below are interpreted by their Borel codes.

For every k there is l>k such that

    [s concatenated with z|[k,l)] is disjoint from F_k
    for every binary string s of length k.                 (1)

Here the bracket is the cylinder of the concatenated word, whose length
is l. To see existence, let V_k be the set of finite binary words v such
that [s concatenated with v] misses F_k for every s of length k. The set
of infinite words extending a member of V_k is dense open and coded in M.
Indeed, given an initial word v, enumerate the finitely many s of length
k. Successively lengthen v so that the cylinder for each current s avoids
F_k, using nowhere density. Later lengthenings preserve earlier avoidance.
An extra digit ensures the word is nonempty. The tail z|[k,infinity) is
Cohen over M, so it meets this dense open set and proves (1).

In M[z], let f_X(k) be the least such l>k. This is a function in M[z].
The assertions of cylinder disjointness in (1) concern fixed closed-set
codes and persist in further forcing extensions.

## Domination makes the one cover work for every old code

In N, d(k)>=f_X(k) for all sufficiently large k. Fix any x in the full
N-interpretation of X and choose K with x in F_K. For all sufficiently
large n, k=g(n) is at least K and d(k)>=f_X(k). The interval I_n therefore
contains [k,f_X(k)). If x|I_n equaled z|I_n, equation (1), with s=x|k,
would put x outside F_k. This contradicts x in F_K subset F_k.

Thus x|I_n differs from z|I_n for every sufficiently large n, so x belongs
to W(z,d). The argument handles every x in the interpreted X, including
points not present in M or M[z]. It also handles every old X using the
same z,d and the same W(z,d).

Finally, inclusion between two fixed Borel codes is absolute to further
forcing extensions. One proof codes nonempty Borel difference by an
analytic tree; a tree that is well founded has its old ordinal rank in
every extension. Consequently no further extension introduces a point of
an old X outside W(z,d). Meagerness of the displayed F_sigma cover also
persists by its explicit closed nowhere dense decomposition.

## Two full Hechler stages suffice

Suppose a ccc construction has a stage with extension model M. At a later
stage append full Hechler forcing and let a be its generic real. Its
digitwise parity z is Cohen over that preceding model, hence over M.
At a still later stage append full Hechler forcing and let d be its
generic real. The preceding model contains M[z], so d dominates every
function of M[z]. The theorem gives a code W(z,d) covering every M-coded
meager Borel set, with full interpretations and persistence as above.

Other intervening complete forcing extensions cause no problem. The
second Hechler step must be full in its actual preceding model. No
commutation of the two steps, restricted Hechler copy, or bound chosen
before z is used.

This supplies the category-covering operation for a construction with
cofinally many full Hechler stages. It does not establish the relative
Cohen homogeneity needed to deduce that all sets in the intended inner
model have the Baire property.
