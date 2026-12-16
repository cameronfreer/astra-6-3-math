# The range factor does not leave a countable remainder

6 November 2026. Author derivation only. This rules out a proposed
reduction of the remaining cover test. It does not settle the mixed
Knaster quotient or repair Shelah's result.

Let M be a transitive ZFC model, let u be nondecreasing Hechler generic
over M, and let e enumerate range(u) in strictly increasing order.
All domination assertions in this note use eventual domination.

We prove that M[e] is itself a Hechler extension of M, but the
specified quotient from M[e] to M[u] is nowhere countably dense.
The quotient is nevertheless sigma-centered.
Thus the countable-remainder cover-reflection theorem cannot be
applied to discard all plateau lengths at once.

## 1. The specified range is a regular factor

Use the dense presentation P of nondecreasing Hechler forcing with
conditions (s,f), where s is a finite nondecreasing sequence and f
is nondecreasing. The order is the usual Hechler order: a stronger
stem extends s, new coordinates meet f, and the new bound is at least
f pointwise. A condition need not satisfy its own bound on its stem.

Let Q be the analogous forcing with strictly increasing stems, also
using nondecreasing bounds. Write t_s for the sequence obtained by
removing repetitions from s, and put

    delta(s)=|s|-|t_s|,
    pi(s,f)=(t_s, k |-> f(k+delta(s))).                 (1)

**Lemma 1.** The map pi is a projection from P to Q, and its generic
real is the increasing enumeration e of range(u).

First, pi preserves the order. If (s',f') <= (s,f), then t_s is an
initial segment of t_s', delta(s') >= delta(s), and

    f'(k+delta(s')) >= f(k+delta(s)).

A newly introduced distinct value at range index k occurs in s'
at a coordinate i >= k+delta(s). It is at least f(i), hence at least
f(k+delta(s)), by monotonicity of f. This verifies the stem part of
the order as well.

For the lifting property, let (t,h) <= pi(s,f), and put m=|t_s|.
Append t(m),...,t(|t|-1) to s, once each, obtaining s*. These new
values are legal because their coordinates are k+delta(s), and
(t,h) extends pi(s,f). Put f*=max(f,h). Then

    (s*,f*) <= (s,f),
    delta(s*)=delta(s),
    pi(s*,f*) <= (t,h).

For the last assertion, f*(k+delta(s)) >= h(k) because h is
nondecreasing. The empty stem with zero bound is preserved. These
facts prove the projection assertion. Compression of all generic
stems enumerates precisely range(u).

**Corollary 2.** The real h(k)=e(k)-k is nondecreasing Hechler generic
over M, and M[e]=M[h] is a ccc extension of M.

The coordinate change t(k) |-> t(k)-k sends strictly increasing
natural-valued stems to nondecreasing natural-valued stems. On bounds
use f(k) |-> f(k)+k in the other direction. Bounds of this form are
dense in Q: given a nondecreasing g, take

    f(k)=max({0} union {g(i)-i:i<=k}).

Then f is nondecreasing and f(k)+k >= g(k). Thus the coordinate change
identifies dense presentations of the two forcings.

## 2. No old-ground dominator in the range model lies below u

**Lemma 3.** For every pair a,b in M of nondecreasing unbounded
functions omega -> omega, there are infinitely many n such that

    a(e(b(n))-b(n)) > u(n).                            (2)

Fix a condition (s,f) and a requested cutoff N. Put m=|t_s|.
Choose n>=max(N,|s|) with b(n)>m. Choose T larger than every value
in s and at least max{f(i):i<=n}. Extend s with the constant value
T through coordinate n. This makes u(n)=T and puts T at range
index m.

Next append strictly increasing values until the compressed stem
has a value E at index b(n). At each step respect the original
bound f. Choose the last value E large enough that

    a(E-b(n)) > T.

This is possible because a is unbounded. The resulting finite
extension decides both sides of (2) and forces that inequality.
The argument works below every condition and above every cutoff.

**Theorem 4.** There is no z in M[e] which both dominates every
function in M and satisfies z <=* u.

Suppose z were such a function. By Corollary 2 and
[Palumbo's Theorem 3](https://arxiv.org/pdf/1201.2932), applied to
the nondecreasing generic h=e-id, there are nondecreasing unbounded
a,b in M with

    a composed with h composed with b <=* z.

Lemma 3 says that the left side exceeds u infinitely often. This
contradicts z <=* u. In particular u is not a member of M[e].

The theorem concerns all M-dominators in M[e], not only a prescribed
family of reader formulas. It does not assert that u lies below all
of them. For example e itself lies above u pointwise, while other
compositions need not be comparable with u.

## 3. The range quotient is nowhere countably dense

We use Lemma 3 of
[the terminal-reduction note](terminal_domination_transfer_and_cohen_reduction.md),
SHA-256 `DC93837E1583645ABC98855A04992D8FD0136A395DF46B84B841F33FA1E8FE9F`:
if V is a ccc extension of M and a countable forcing over V adds
a function y dominating M, then densely below any condition forcing
this, some z in V dominates M and is forced pointwise below y.

For clarity, the extraction argument is short. For each condition t
define z_t(n) as the least value of y(n) possible below t. If all z_t
below some p fail to dominate M, choose old witnesses f_t not <=* z_t.
There are only countably many t. The ccc covering property puts the
f_t into a countable M-set, which has an upper bound F in M. Some
t<=p decides an eventual inequality F<=y. It then has z_t>=F on
that tail, a contradiction. The same argument below each p gives
the required density.

**Theorem 5.** In M[e], the quotient of P by the range projection
has no nonzero interval with a countable dense subset. In particular,
this specified remainder is not a Cohen forcing or a countable
forcing.

If an interval were countably dense, its forcing could be replaced
by a countable dense poset in M[e]. A generic extension through that
interval yields the corresponding P-generic u. This u dominates M.
Corollary 2 supplies the ccc hypothesis for M subset M[e], so the
extraction argument gives a z in M[e] which dominates M and is below
u. This contradicts Theorem 4. Since Theorem 4 holds for every
P-generic, the contradiction applies on every proposed interval.

There is no contradiction with the forcing equivalence between
Hechler forcing and Hechler forcing followed by Cohen forcing. That
equivalence does not identify the range factor with the first factor
of its particular decomposition.

**Proposition 6.** The range quotient is sigma-centered, hence has
precaliber omega_1 and is Knaster.

For a Q-generic filter G, use the dense quotient presentation

    {p in P:pi(p) in G}.

Partition these conditions by their P-stems. If finitely many
p_i=(s,f_i) belong to one class, their common extension in P is
p=(s,max_i f_i). Formula (1) gives

    pi(p)=(t_s, max_i (k |-> f_i(k+delta(s)))).

This is the common extension obtained by taking the maximum of the
bounds of the pi(p_i), which all have the same stem. Directedness
and upward closure of G put pi(p) in G. Thus p is still in the
quotient. There are only countably many finite stems.

In particular Theorem 5 gives no non-Knaster counterexample. Its
conclusion concerns the countability needed for cover reflection.

## 4. Why finite plateau factorizations do not pass to the limit

Let l(k)>=1 be the multiplicity of e(k) in u. Define u_j to have
the same range enumeration e, with multiplicity

    l_j(k)=ceil(l(k)/2^j),
    c_j(k)=(l_j(k)-1) mod 2.                           (3)

The finite plateau factorization in
[Palumbo's proof of Theorem 4](https://arxiv.org/pdf/1201.2932)
gives u_j nondecreasing Hechler generic, c_j Cohen over M[u_(j+1)],
and M[u_j]=M[u_(j+1),c_j]. We use the inverse convention

    l_j(k)=2*l_(j+1)(k)-1+c_j(k).

For every finite r, the tuple (c_0,...,c_(r-1)) is product Cohen
over M[u_r], hence over M[e]. This follows by iterating the finite
factorizations in reverse index order.

Nevertheless the full array (c_j(k):j,k<omega) is not Cohen for the
product on omega times omega over M[e]. Indeed,

    l_j(k)-1=floor((l(k)-1)/2^j),

so for each fixed k the column c_j(k) is eventually zero. A product
Cohen array has infinitely many ones in each fixed column, as
witnessed by the dense sets asking for a one above each cutoff.
Already the column k=0 refutes product genericity of the full array.

This failure of a particular array to be Cohen would not by itself
exclude some different Cohen presentation of the extension.
Theorem 5 is the stronger assertion which excludes every such
countable presentation of the specified quotient.

## 5. Consequence for the repair strategy

For a full terminal ordinary Hechler real d, the established
countable-remainder reflection legitimately reduces N-coded Borel
covers from M[d] to M[u], where u is the tail minimum of d. The
present result blocks a second application of that theorem from
M[u] to M[range(u)]. Its hypothesis fails everywhere for that
specified range quotient.

This does not refute a cover-reflection theorem specific to the
range quotient. Such a theorem would need a different proof. It
also does not upgrade the escape result for range-membership
reference reals to arbitrary reals in M[range(u)], or in M[u].

The next unresolved step remains the arbitrary terminal cover test,
or an alternative direct proof or counterexample for the mixed
Knaster quotient. No conclusion about that quotient follows merely
from its being different from the range quotient studied here.
