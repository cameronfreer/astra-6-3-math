# Endpoint trees: a capture dichotomy and coded endpoints

6 November 2026. Author derivation only. No independent or formal
verification is claimed. The arbitrary mixed Knaster quotient and
the full repair remain open.

For the proposed endpoint trees, a local old-terminal capture already
implies a global old-terminal closed nowhere-dense cover. The exact
remaining question can be stated as the unboundedness of a joint
function. Coding initial segments into the endpoints also rules out
a family of possible covers.

## 1. Setup and a bridge

Initially let R subset S be transitive ZFC models. In S fix an
even-valued function f with f(n)>n, and put

    K_f={x: for no n is x on [n,f(n)) all zero
                         and x(f(n))=1}.

It is closed nowhere dense. Each admissible finite word s has an
extension u such that u ends in 1 and u followed by all ones belongs
to K_f. To see this, choose an odd L>|s| above every f(n), n<|s|.
Append zeros up to L and a 1 at L, then continue with ones. Earlier
unfinished constraints end below L with a zero. For a constraint
starting between |s| and L, an endpoint below L has a zero, and an
endpoint above L has the earlier 1 at L. Equality with L is impossible.
Later constraints start with 1. This also shows that every admissible
word extends to an infinite branch.

The intended application is S=M[eta,d], R=M[d], where eta is first
Hechler and d is full Hechler over M[eta]. The independent-input reader
from [the finite-modification note](finite_modification_kernel_for_preterminal_tests.md)
is then a K_f-Cohen point over S, in a further complete factor of the
original two-Hechler algebra. That source has SHA-256
`C9C927C595A3FBDF6384091EEBAAC3D51D16C192143203D7F0ACAFD26B24F174`.

## 2. A cofinal form for closed nowhere-dense sets

For r in 2^omega and h(n)>n define

    C_N(r,h)={x: for every n>=N,
                       x on [n,h(n)) differs from r on that interval}.

These are closed nowhere dense, with codes in any model containing
r,h,N. To leave the set below a prescribed cylinder, choose n beyond
that cylinder and append a copy of r on [n,h(n)).

**Lemma 1.** Every R-coded closed nowhere-dense Z is contained in
C_0(r,h) for some r,h in R.

In R choose r outside the countable union of finite-coordinate
translates of Z. Thus Z misses every finite modification of r.
For each n, compactness gives h(n)>n such that no point of Z agrees
with r on [n,h(n)). Otherwise the decreasing nonempty compact sets
of points agreeing on longer such intervals would give a point of
Z with exactly the tail of r. This proves the lemma. The inclusion
is an inclusion of closed-set codes and persists in S and beyond.

## 3. Local capture is equivalent to a bounded hit function

For r in R define in S

    J_f(r)={k: r on [k,f(k)) is all zero and r(f(k))=1}.

If J_f(r) is infinite, define the total function

    q_(f,r)(n)=min{f(k)+1: k>=n and k in J_f(r)}.       (1)

It records the earliest endpoint after which the tail starting at n
contains a forbidden pattern for K_f. If J_f(r) is finite, no bounded
hit assertion below is made.

**Theorem 2.** The following are equivalent, in S:

1. An R-coded closed nowhere-dense Z contains a nonempty relatively
   open subset of K_f.
2. An R-coded closed nowhere-dense set contains all of K_f.
3. An R-coded meager Borel set contains all of K_f.
4. For some r,g in R, J_f(r) is infinite and q_(f,r)<=*g.

For 1 implies 4, choose an admissible s with K_f intersect [s]
contained in Z, and use Lemma 1 to put Z inside C_0(r,h). Choose u
extending s by the bridge in Section 1. For n>=|u| form x by taking u,
then ones up to n, then r on [n,h(n)), then zeros forever.

If x belonged to K_f, it would contradict the claimed containment
in C_0(r,h). It must therefore have a forbidden pattern. A pattern
starting below n cannot be new: patterns ending before n are already
valid, and a later endpoint has the 1 at n-1 before it. A pattern
whose endpoint is at least h(n) has endpoint bit zero. Consequently
some k>=n satisfies

    f(k)<h(n),    r on [k,f(k))=0,    r(f(k))=1.

This proves that J_f(r) is infinite and q_(f,r)(n)<=h(n) for all
n>=|u|.

For 4 implies 2, take N after the eventual bound and put
h(n)=max(n+1,g(n)). If x in K_f agreed with r on [n,h(n)) for any
n>=N, a witness to q_(f,r)(n)<=h(n) would give a forbidden pattern
inside that interval. Hence

    K_f subset C_N(r,h).                              (2)

The implication 2 implies 3 is immediate. For 3 implies 1, cover the
R-coded meager set by countably many R-coded closed nowhere-dense
sets. The nonempty compact space K_f is Baire in S, so one closed
intersection has nonempty relative interior. This completes the proof.

All resulting closed inclusions persist on full interpretations.
In particular (2) includes branches added after S.

**Corollary 3.** If c is K_f-Cohen over S, then c is Cohen over R
exactly when the equivalent capture assertions of Theorem 2 fail.

If they fail, every R-coded closed nowhere-dense set has a relatively
nowhere-dense intersection with K_f, which c avoids. If they hold,
the global closed cover from assertion 2 contains c. Thus a failed
test does more than produce one bad relatively open part of this
reader: it gives a closed cover of the entire endpoint tree.

The unresolved test is therefore

    for every r in R with J_f(r) infinite,
    q_(f,r) is unbounded over R.                      (3)

This is a joint function of the preterminal f and the terminal r.
Domination by d of preterminal functions alone does not decide (3).

## 4. Encode prefixes into the forbidden endpoints

Return to eta Hechler over M and d full Hechler over M[eta]. Fix in M
an injection j:omega^<omega -> omega with

    j(t)>=|t| and j(t)>=max(range(t)) for nonempty t.

Such an injection is obtained by an enumeration and a recursive
choice of unused larger integers. Put v(t)=2^(j(t)+2), and define

    f(n)=v(eta restricted to (n+1)).                   (4)

The function is injective, even-valued, greater than 2n+2, and
eventually strictly above every M-function. The previous proof that
every old finite-modification class is dense in K_f applies unchanged.
In particular K_f is perfect and remains a fixed point of that
derivative.

For every r in M, J_f(r) is finite. If r has infinitely many ones,
its old next-1 function is eventually strictly below f. If it has
finitely many ones, no sufficiently late constraint can end in 1.
Thus any witness to assertion 4 of Theorem 2 must use a new terminal r.

**Lemma 4.** No infinite set X in M[d] is a subset of range(f).

Such an X would recover eta: apply the old inverse of v to its
members and take the union of the resulting initial segments.
Their lengths are unbounded because f is injective and there is
one endpoint per length. This would put eta in M[d].

That is impossible by the no-Cohen version of
[one-step non-recovery](one_step_nonrecovery_by_cohen_absorption.md),
SHA-256 `442691BC19187B77FB24C4D1484754B5DCB7E5E2FF7FFCE6771ABF5302B48DA2`.
Explicitly, M[d] is a Hechler extension of M and is b-minimal. If it
contained eta, its element d could not dominate every function of
M[eta], whereas full Hechler genericity over M[eta] says exactly that
it does. The external input is
[Goldstern--Goto, Definition 1.2 and Theorem 3.2](https://arxiv.org/pdf/2609.17153v1).

This lemma does not say that range(f) has finite intersection with
every infinite terminal set. It excludes containment of an entire
infinite terminal set.

## 5. Terminal endpoint trees cannot capture the coded tree

For an arbitrary function g in M[d] with g(n)>n, and N<omega, write

    K_(g,N)={x: no n>=N has x on [n,g(n))=0 and x(g(n))=1}.

This is closed nowhere dense; g need not be even or dominating.

**Theorem 5.** K_f intersect K_(g,N) has empty interior in K_f.

Suppose K_f intersect [s] were nonempty and contained in K_(g,N).
Choose a bridged extension u of s as in Section 1. For each
n>=max(N,|u|), put p=g(n). Take u, then ones up to n, then zeros
on [n,p), and then ones from p onward. This point extends s and
violates the g-constraint at n. The only possible new f-violation
is at endpoint p, starting at some k in [n,p). Thus the presumed
containment requires

    for every sufficiently large n,
    some k>=n has f(k)=g(n).                          (5)

The set {g(n):n>=max(N,|u|)} is an infinite M[d]-set contained in
range(f), contrary to Lemma 4. This proves the theorem.

There is also a translated version.

**Corollary 6.** For every old r in M and every g,N as above,
K_f intersect (r xor K_(g,N)) is relatively nowhere dense in K_f.

If r has finitely many ones, the translation disappears from all
sufficiently late constraints, and Theorem 5 applies.

If r has infinitely many ones, f eventually exceeds the position
of the second 1 of r at or after n. Given admissible s, choose
x_0 in K_f intersect [s] differing finitely from r. Choose T>=|s| so
x_0 equals r from T onward and the second-1 bound holds for n>=T.
Choose L>T above every f(n), n<T. Changing any one bit of x_0 at
a position p>=L leaves a point of K_f. Earlier constraints are
unaffected, and later constraints still have at least one of those
two earlier 1-bits, even if the change removes the other one.

Now choose n>=max(N,L) and flip x_0 at p=g(n). Beyond T, the xor
of the resulting point with r is zero except at p. It violates
the g-constraint at n. This excludes the presumed local containment
and proves the corollary.

Thus the independent-input reader for (4) avoids every countable
union of these translated terminal tests, when the sequence of
tests belongs to S. This is a family of tests, not a cofinality
claim for the entire terminal meager ideal.

## 6. One joint function is total and escapes finite-lookahead bounds

For r(n)=d(n) mod 2, the set J_f(r) is forced infinite. Below any
full terminal condition and above any cutoff, choose k beyond its
stem, and prescribe parity zero on [k,f(k)) and parity one at f(k).
Arbitrarily large integers of either parity respect the terminal
bound. This forces a new member of J_f(r).

Let ell and (F_n) belong to M[eta], where ell(n)>=n+1 and
F_n:omega^(ell(n))->omega. Put

    G(d)(n)=F_n(d restricted to ell(n)).

**Proposition 7.** Full terminal Hechler forces q_(f,r) not <=*G(d).

Below a condition and any cutoff, choose n past its stem and that
cutoff. Extend through ell(n) with odd values at all new positions,
respecting the old bound. This decides m=G(d)(n). Continue with odd
values through max(ell(n),m+1). If m>=n, then r is one on [n,m], so
no hit k>=n can have f(k)+1<=m. If m<n the same inequality is
impossible from f(k)>k>=n. Hence q_(f,r)(n)>G(d)(n).

This proves a dense violation above every cutoff. In particular
q_(f,r) is not eventually bounded by d itself. Proposition 7 covers
fixed finite lookahead ell(n); it does not cover arbitrary Hechler
names, adaptive readers, or all functions of M[d]. It therefore
does not establish (3).

## 7. An explicit compact localization required by a capture

For the prefix coding (4) and a terminal r, form the terminal set

    T_r={t in omega^<omega, t nonempty:
         r on [|t|-1,v(t)) is zero and r(v(t))=1}.

There is at most one member of T_r of each length. Both its length
k+1 and v(t) must describe the first 1 of r at or after k, and v
is injective. There is a further spacing restriction. If t,u belong
to T_r with |t|<|u|, then |u|-1>v(t); otherwise the two prescribed
first-1 positions would coincide, or u would start at a 1.

For g in R and N<omega define, in R,

    A_(r,g,N)=intersection_(n>=N)
       union{[t]: t in T_r, |t|>n, v(t)<g(n)}.          (6)

Each displayed union is finite because v is injective. The set (6)
is closed and compact in Baire space. Indeed, at every coordinate i,
using any n>=max(N,i) bounds that coordinate to a finite set of
values appearing in the displayed finite collection of prefixes.
The closed set is therefore contained in a product of finite sets.

For the actual eta, membership in (6) is equivalent to

    q_(f,r)(n)<=g(n) for every n>=N.

Consequently an old-terminal closed capture of K_f requires eta to
belong to one of these specifically coded compact sets. This is more
than an arbitrary pointwise bound on eta: the successive prefix
witnesses must occur in the spaced list T_r.

No claim that (6) is countable is made. Compactness and one designated
node per length do not imply countability of the branch set. A new
branch can choose among old finite collections, so Lemma 4 alone does
not rule out membership in (6).

## 8. What remains

The independent-input construction and full finite terminal support
from the previous note apply to (4). To establish an actual mixed
Cohen reader that fails the preterminal test, one must still prove
(3) for every terminal r and every terminal bound. Conversely a
single terminal r with an infinite hit set and a terminal bound
for (1) gives a closed cover of the entire tree and defeats this
candidate. Neither conclusion is established here.

Even a proof of (3) would refute only the universal comparison-
persistence strategy. The actual Knaster quotient and the global
repair would still need their own proofs or counterexamples.
