# Finite modifications and the remaining preterminal tests

6 November 2026. Author derivation only. No independent review or formal
verification is claimed. The arbitrary mixed Knaster quotient and the
full repair of Shelah's result remain open.

The preterminal test can be reduced to a particular class of perfect
nowhere-dense sets. Every finite-modification class of an original
ground-model real must be dense in such a set. The discarded part of
any closed test has one meager cover in the old terminal model.

This remaining class is nonempty after adding a dominating real. An
explicit member gives a concrete reader to test. The reader is not
claimed to be Cohen over the old terminal model.

## 1. Models, codes, and the preceding reduction

Let N be a ccc forcing extension of a ZFC model M. Let d eventually
dominate every function in N intersect omega^omega, in a common outer
model containing N and M[d]. The intended application is

    N=M[a],    a Hechler over M,    d full Hechler over N.

Closed sets below are given by codes, interpreted on all reals of the
outer model. In N, the original set R_M=(2^omega)^M is available as a
ground-model set. For r in R_M write

    Orb(r)={z in 2^omega: z differs from r at finitely many coordinates}.

Every member of this countable class belongs to M. The class and its
enumeration are unchanged in later extensions.

The preceding [preterminal comparison test](preterminal_cohen_test_for_comparison_persistence.md),
SHA-256 `D36CE1ED729BF7F314BF5537A970226850D94AEAB5DF03CCB0FDB4393F2C1232`,
shows that comparison persistence requires an original relative Cohen
reader to be Cohen over N as well as over M[d]. We now restrict the
closed N-tests that could witness a failure of that requirement.

The covering construction refines the block argument in
[the two-model meager-covering note](meager_covering_for_relative_cohen_endpoints.md),
SHA-256 `E4988C7BEA35C41EE7DE03B3FA7F2E2BFC1D9C2EA37A1FE26977216DC66796B1`.
No nonmeagerness assumption on R_M in N is imposed here.

## 2. A closed set missing one old class has an old-terminal cover

Define in M[d]

    b(0)=0,
    b(j+1)=max(b(j)+1,d(b(j))),
    I_j=[b(j),b(j+1)),
    Z(r,d)={z: for all sufficiently large j,
                     z restricted to I_j != r restricted to I_j}.

For r in M, this is an M[d]-coded meager F_sigma set. Each fixed-cutoff
piece is closed nowhere dense, because any finite word can be extended
to agree with r on a later whole block.

**Lemma 1.** If L is N-coded closed and L intersect Orb(r) is empty,
where r belongs to M, then its full interpretation is contained in
Z(r,d).

For each k and each s in 2^k the point s concatenated with r's tail
from k belongs to Orb(r), hence lies outside L. Closedness supplies a
finite initial segment whose cylinder misses L. Taking the maximum
over the finitely many s gives an integer l(k)>k such that

    [s concatenated with r restricted to [k,l(k))]
        is disjoint from L for every s in 2^k.          (1)

Choose l in N. Eventually d(k)>=l(k). On each sufficiently late I_j,
agreement of z with r would make z extend one of the cylinders in
(1), with k=b(j). Thus every z in L eventually disagrees on every
I_j and belongs to Z(r,d).

The cylinder-disjointness witnesses concern a closed binary tree and
remain valid in later extensions. This proves full inclusion, including
points of L added after N. The same Z(r,d) works for every N-coded
closed L missing this one class; only the starting cutoff may change.

## 3. A derivative of a closed test

For an N-coded closed K define in N

    D(K)=intersection_(r in R_M) closure(K intersect Orb(r)).  (2)

All closures and intersections in this definition are computed in N
and then represented by their closed-set codes. In particular, (2)
is not a claim that arbitrary new subsets of R_M have been included.
Second countability lets N replace the intersection in (2) by a
countable subintersection when choosing its code. The resulting
inclusions between closed-set codes remain true in outer models.

The set D(K) is closed and contained in K. Starting with K_0=K, define

    K_(alpha+1)=D(K_alpha),
    K_lambda=intersection_(alpha<lambda) K_alpha at limits.

This decreasing sequence stabilizes at a countable ordinal theta in N.
Indeed, at each strict successor decrease choose a basic cylinder
which meets K_alpha and misses K_(alpha+1). The cylinder cannot witness
any later strict decrease. There are only countably many cylinders,
so not all alpha<omega_1^N can be strict. Once equality occurs the
sequence stays constant. Write K*=K_theta.

**Theorem 2.** For every N-coded closed K there is an M[d]-coded meager
F_sigma set Z_K such that

    K is contained in K* union Z_K                      (3)

on full interpretations. Moreover K* is the largest closed subset H
of K for which

    H intersect Orb(r) is dense in H for every r in R_M. (4)

If K is nowhere dense and K* is nonempty, K* is perfect nowhere dense.
Consequently every real c which is Cohen over M[d] and belongs to K
must belong to K*.

**Proof of the cover.** At a successor stage, a point removed from
K_alpha lies outside closure(K_alpha intersect Orb(r)) for some old r.
Choose a basic cylinder [s] around it disjoint from that closure.
Then

    L_(alpha,s)=K_alpha intersect [s]

is closed, misses Orb(r), and is wholly removed at that stage. For
each eligible cylinder s choose one such old r. This gives countably
many pieces covering the removed part at that stage.

Since theta is countable, all removed parts are covered by one
countable N-family of these pieces, with associated old reals r_i.
There is no additional removal requiring a new witness at a limit:
membership in a coded countable intersection means membership in
every preceding closed set.

The ccc covering property gives a countable set R in M containing
all r_i. For completeness, a countable sequence in N of members of a
ground-model set has, for each coordinate, only countably many possible
values on a deciding antichain. Their union is a countable ground set
covering the sequence. No bounding assertion for new functions is
being used here.

Lemma 1 now proves (3) with

    Z_K=union_(r in R) Z(r,d).                           (5)

Its code belongs to M[d]. The relevant countable covers and closed-set
identities from N persist as identities of Borel codes, so (3) covers
new points as well. The cutoff in Lemma 1 can depend on the piece;
the F_sigma definition already permits this.

**Proof of the fixed-point claims.** The equality D(K*)=K* implies
closure(K* intersect Orb(r))=K* for every old r, since each closure
is a subset of K*. Conversely a closed H satisfying (4) and H subset K
is contained in every K_alpha by induction, hence in K*. This proves
maximality.

If K* had an isolated point, (4) would place that point in both
Orb(0^omega) and Orb(1^omega), which are disjoint. Thus K* has no
isolated points. It is a closed subset of the original nowhere-dense
K, proving the final topological assertion. A Cohen real over M[d]
avoids (5), so (3) gives the claimed restriction on c.

The theorem does not say that K* itself has an M[d]-coded meager cover.
That is exactly the part left by this reduction.

## 4. Two counterexample constructions excluded by the lemma

Suppose S is infinite in N and v in N is binary. Consider

    K={c: c(n)=v(n) for every n in S}.

One bit i occurs in v on an infinite subset of S. The old constant
real (1-i)^omega and every finite modification of it fail this
requirement. Thus K misses an old class and Lemma 1 supplies an
M[d]-coded meager cover. The same conclusion holds for eventual
agreement by taking a countable union over cutoffs. Merely imposing
preterminal bits on sparse preterminal coordinates cannot produce a
relative Cohen counterexample.

There is a block version. Let (J_j) in N be disjoint consecutive
integer intervals, with min J_j tending to infinity, and choose in N
a forbidden word w_j on each interval. Suppose the lengths |J_j| are
bounded for infinitely many j. The closed set requiring

    c restricted to J_j != w_j for every j              (6)

misses one old class. To see this, pass to an infinite subsequence
with fixed length m, fixed starting residue modulo m, and one fixed
word w. There are only finitely many choices. An old periodic real
can match w at every interval of that type. Every finite modification
still matches on all sufficiently late intervals of the subsequence,
so it cannot satisfy (6). Lemma 1 applies again, also after any fixed
cutoff.

This uses consecutive intervals and bounded lengths on an infinite
subsequence. It asserts nothing about arbitrary scattered coordinate
tuples or about constraints with lengths tending to infinity.

## 5. An explicit nonempty fixed point after a dominating real

Let a in N eventually dominate every M-function. Define

    h(n)=2(a(n)+n+1).

Thus h(n) is even, h(n)>=2n+2, and h eventually strictly exceeds every
M-function. Define an N-coded closed set

    K_h={x: for every n, it is not the case that
                    x restricted to [n,h(n)) is all zero
                    and x(h(n))=1}.                    (7)

**Theorem 3.** K_h is perfect nowhere dense, and every Orb(r), r in M,
meets K_h densely. In particular K_h*=K_h.

Closedness follows because each prohibited finite pattern is clopen.
Given any finite binary word, choose n beyond it, append zeros from
n through h(n)-1 and then a 1 at h(n). The resulting cylinder misses
K_h. Thus K_h is nowhere dense.

Fix r in M. If r has infinitely many 1-bits, its next-1 function

    f_r(n)=min{k>=n:r(k)=1}

belongs to M. Eventually h(n)>f_r(n), so the forbidden pattern at n
cannot occur in r. If r has only finitely many 1-bits, no forbidden
pattern occurs at sufficiently late n either. Let N_r be a cutoff
after which r satisfies every requirement in (7).

Now let s be any finite word extendible to K_h. Choose an odd L with

    L>|s| and L>h(n) for every n<|s|.

Choose T>=max(L+1,N_r), and form x by concatenating s, zeros up to L,
ones from L through T-1, and then the original tail of r from T onward.
This x differs finitely from r. We check (7):

- For n<|s|, a requirement already decided by s is satisfied because
  s is extendible. Any such requirement with endpoint h(n)>=|s| has
  h(n)<L and the bit there is zero.
- For |s|<=n<L, an endpoint below L has bit zero. An endpoint above L
  has the 1 at L before it. Equality h(n)=L is impossible because L
  is odd and every h(n) is even.
- For L<=n<T, x(n)=1, so the required initial all-zero segment fails.
- For n>=T, the original tail of r satisfies (7).

Hence x belongs to K_h intersect Orb(r) and extends s. This proves
density for every old r. The two disjoint constant-real classes then
rule out isolated points as in Theorem 2. Both constant reals also
directly witness nonemptiness.

The set K_h cannot have a closed-set code in any intermediate model
M[G_E] obtained from a specified countably dense first-stage factor.
If it did, its countable union of finite-coordinate translates would
be a meager Borel set there containing all M-reals. This contradicts
preservation of their nonmeagerness by countable forcing. Coverage
of each old point and nowhere density are absolute here.

Thus (7) is an actual preterminal test using more information than a
first-stage Cohen factor, and it survives the derivative unchanged.
This alone does not show that it captures any Cohen real over M[d].

## 6. A concrete reader whose remaining property must be decided

Return to N=M[a] for a Hechler real a, with full terminal Hechler d.
Fix an old continuous injection j:omega^omega -> 2^omega, put x=j(a),
and fix an old injection v:2^<omega -> omega. Let u record the labels
|t| mod 2 at the successive visits of d to

    X_x={v(x restricted to n):n<omega}.

The [fresh-branch lemma](quotients_over_countably_dense_preterminal_factors.md),
SHA-256 `7B6876B523F0F586480DF9AB393F66D3BD53ECFB672A745B0746EAB4E5642D08`,
makes u Cohen over both N and M[d]. Raw full support is not needed here.

There is a canonical N-homeomorphism Psi_h from 2^omega onto K_h.
Build its output from left to right. Appending 0 to a valid prefix
is always legal. Appending 1 at position j is legal exactly when it
does not complete one of the forbidden patterns in (7). At a position
with both choices legal, consume the next input bit. Otherwise append
0 without consuming an input bit.

Every odd position permits both choices, because all h(n) are even.
Thus infinitely many input bits are consumed. Every finite output
prefix uses finitely many input bits and finitely many h-values. The
inverse reads the output bits at the splitting positions, which are
determined by h and the preceding output. These observations prove
that Psi_h is a homeomorphism onto K_h.

Define the actual Borel reader

    c_h=Psi_h(u).                                        (8)

It is Cohen in the relative topology of K_h over N, and is not Cohen
in the ambient Cantor space over N. It is also Cohen over the original
M. Indeed, if F is an M-coded closed nowhere-dense set, choose r in M
outside the countable union of its finite-coordinate translates.
Then Orb(r) misses F. Its dense intersection with K_h proves that
F intersect K_h is nowhere dense in K_h, so the K_h-Cohen real avoids
it. This applies to all M-coded meager sets by their closed covers.

Its status over M[d] is unproved.
In particular a homeomorphism onto an N-nowhere-dense set does not
fall under the earlier theorem for preterminal regular ambient
Cohen readers.

If (8) is Cohen over M[d] on a suitable original cone, it supplies
a failure of the preterminal requirement and hence of comparison
persistence after the appropriate cone and support bookkeeping.
It would not by itself prove a non-Knaster quotient, because comparison
persistence is only a sufficient criterion for that conclusion.

The inserted zeros in (8) occur at positions determined by the earlier
output as well as h. Their set is not asserted to belong to N. Thus the
fixed-coordinate obstruction in Section 4 does not itself decide this
reader. Nor does Cohen genericity over M settle genericity over M[d].

One simpler variant can be ruled out. Replacing u by v=d mod 2 makes
the input belong to M[d], and Psi_h only inserts zeros into its input.
Let p_v(n) be the position of the n-th 1 in v, starting at n=0. The
resulting output lies in the M[d]-coded closed set

    Y_v={z: for every n, z has at most n 1-bits
                               at positions below p_v(n)}.

This set is nowhere dense. The input v has infinitely many zeros
and ones, so p_v(n)-n is unbounded. Given a finite word of length L
with o ones, choose n>=o with p_v(n)>n+(L-o). Appending ones puts the
n-th 1 at position n+(L-o), before p_v(n), and misses Y_v. Thus the
parity-input variant is not Cohen over M[d], even though it is Cohen
over M by the preceding argument. With the fresh input u in (8), this
construction does not supply an M[d]-code for the cover. That does not
by itself prove the desired genericity.

Alternatively an M[d]-coded meager cover of (8), or of all of K_h,
would eliminate this candidate. Neither conclusion is asserted here.
The remaining arbitrary mixed tests and the full repair still require
a proof or an actual counterexample with its quotient verified.

## 7. Independent input and an exact closed-set test

One can separate the input's dependence from the geometry of K_h.
Split the first Hechler real a into

    eta(n)=a(2n),    kappa(n)=a(2n+1).

The pair is generic for H^M times H^M. Indeed, Hechler conditions
with even-length stems correspond to pairs with equally long stems;
these presentations are dense in the two respective forcings. This
uses the fixed old H^M in both product coordinates. It does not make
kappa full Hechler over M[eta].

The real kappa is new over M[eta]. In that model the fixed old
Hechler poset can force its generic to differ from any proposed real
at a fresh coordinate, by choosing a different legal integer there.
Use a fresh-branch trace for a binary code of kappa. Since d is full
over M[eta,kappa], that trace is Cohen over M[eta,d].

Inside B=RO(H_a^M*H_d^full), put

    B_0=RO((H_eta^M*H_d^full)^M),    A=RO(H_d^M).

The specified old/full terminal embedding makes B_0 complete in B.
The complete algebra generated by B_0 and the preceding fresh trace
has, over B_0, a nonzero Cohen interval. Choose in M a B_0-name for an
isomorphism of that interval with the full Cohen algebra. This gives
a generator e with full Cohen support over B_0, and a specified
complete subalgebra

    D=<B_0,e> isomorphic over B_0 to B_0*Cohen_e.         (9)

This normalization is used only to obtain independent full support.
Its code may depend on eta,d. It need not preserve Cohen genericity
over the entire first-stage model, which is not needed below.

Set f(n)=2(eta(n)+n+1), form K_f as in (7), and let

    c_sharp=Psi_f(e).                                   (10)

The real c_sharp is Cohen in K_f over M[eta,d]. It is Cohen over M by
the old-orbit argument, and it is not Cohen over M[eta,kappa], since
K_f is a closed nowhere-dense set in that preterminal model.

Every finite output pattern has full support over A. Given an old
terminal condition q and a desired word s of length m, choose a
first eta-condition making f(n)>m for every n<m. For n>=m this
inequality is automatic. Then s completes no forbidden pattern, so
K_f intersect [s] is nonempty. This first condition together with q
is a positive B_0 condition. Full support of e, and the homeomorphism
Psi_f, give a positive D-extension forcing s to be a prefix of
c_sharp. Hence

    pi_A(||s is a prefix of c_sharp||)=1 for every s.    (11)

**Proposition 4.** The assertion that B forces c_sharp Cohen over
M[d] is equivalent to the following B_0 assertion:

    For every closed nowhere-dense set Z coded in M[d],
    K_f intersect Z has empty interior relative to K_f. (12)

If (12) holds, each such intersection is a closed nowhere-dense set
in K_f as computed in M[eta,d]. The K_f-Cohen point c_sharp avoids
it. The closed pieces of every M[d]-coded meager set are therefore
avoided, proving the desired genericity. Completeness of D in B
preserves these forcing assertions.

Conversely, if (12) fails, strengthen a B_0 condition and choose one
A-name Z and a finite binary s such that it forces

    empty != K_f intersect [s] subset Z.

Full support in (9) gives a positive D-condition forcing c_sharp
into this relatively open piece, hence into Z. The same positive
condition survives in B, which therefore cannot force c_sharp
Cohen over M[d]. This proves the equivalence.

Thus (12) is an exact remaining test for a reader in the original
two-Hechler algebra. If it holds, (11) supplies the required full
support and (10) gives an actual mixed Cohen reader failing the
preterminal test, hence refuting the comparison-persistence strategy.
If it fails, the displayed local containment yields a specific
old-terminal closed test against this reader. Neither side of (12)
has been established. Even a positive answer would still require a
separate analysis of the actual Knaster quotient.
