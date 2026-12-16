# Comparison bounds and the obstruction to coordinatewise Cohen readers

2 November 2026. Author derivation and author check only. No independent
review or formal verification. The arbitrary mixed Knaster quotient and
the full repair of Shelah's result remain open.

Two facts sharpen the comparison problem. Closed tests on an arbitrary
mixed reader reflect uniformly on each retained original condition.
However, the retained conditions fail order density in every bounded
first-stage comparison. An explicit next-agreement function witnesses
this failure.

There is also a uniform category obstruction to a proposed source of
counterexamples. Every coordinatewise binary reader obtained by choosing
one old coloring at each coordinate from the preterminal model belongs
to one old-terminal meager set. Such a reader cannot be the required
relative Cohen real.

## 1. Setup and source pins

Work in a ZFC ground W and write

    P=RO(H_a^W),    B=RO(P*H_d^full),    A=RO(H_d^W),
    R_g={(s,f) in H^W:f<=*g},    S_g=RO(R_g*H_full).

The specified A embeddings retain the terminal real d. Hechler stems
are unrestricted finite sequences; stronger conditions are smaller.
Fix a binary B-name c by countable labeled maximal antichains deciding
all its finite prefixes. When stated, assume B forces c Cohen over W[d].

We use the selected-antichain and finite-compatibility results in
[the comparison criterion](cohen_persistence_in_countably_dense_first_stage_comparisons.md),
SHA-256 `6F051BEEC9A6F492BB69C41E3E9ABB88B222D6A619FA7E61A02CC6D646994756`.
The first-stage reflection argument is the special case with trivial E
of [relative freshness](relative_freshness_and_enlarged_preterminal_factors.md),
SHA-256 `225F018C984D1806CB4D813599754AEC0E5E5DAD903FFF8392C54A4302994569`.

The new assertions in this note need no preparation hypothesis. If an
omega_1-sized family of original conditions is retained simultaneously,
b^W>omega_1 supplies the common comparison threshold. The separate
positive quotient criterion still requires both b^W>omega_1 and
cov(M)^W>omega_1.

## 2. Uniform old-terminal projection for retained conditions

Fix a normalized original condition b=(p,s,f_dot) in B. Choose g_0 so
that for every g>=*g_0 all its first-stage coordinate antichains and the
prefix antichains for c have valid interpretations, and the latter
remain maximal in S_g. Include the first-stage conditions appearing
in these presentations. Such a threshold exists for this countable
package by the comparison criterion. Write b_g and c_g for the
interpretations. For a finite binary string t, write c_t for the
Boolean value that t is a prefix of c, and similarly write c_(g,t).

**Lemma 1.** For every g>=*g_0 and every t,

    pi_A^(S_g)(b_g meet c_(g,t))
       = pi_A^B(b meet c_t).                            (1)

The right side is interpreted through the specified copy of A in S_g.
One threshold works for every t and every old terminal condition.

To prove this, take any old terminal Hechler condition h=(v,u). If C_t
is the part of the fixed prefix antichain bearing t, positivity of

    h meet b meet c_t

is equivalent to compatibility of h,b,q for some q in C_t. The same
expansion holds in S_g. The finite-compatibility calculation in the
comparison criterion applies uniformly to all h. The first-stage
coordinate decisions for b and q belong to R_g. The old bound u in h
is a constant first-stage name, so it requires no extra antichains or
first-stage bound threshold. Only finitely many values of u and of the
named bounds are used in each stem-compatibility test.

A witnessing finite collection of first-stage decisions has the same
compatibility in H and R_g: its nonzero meet uses the longer legal stem
and the maximum of finitely many bounds already <=*g. Thus

    h meet b_g meet c_(g,t)>0 iff h meet b meet c_t>0.

The old terminal conditions are dense in A. Equality of these
compatibility tests determines the upper projection and proves (1).

**Corollary 2.** For every A-name K for a closed subset of Cantor space,

    b_g forces c_g in K[d] iff b forces c in K[d].       (2)

Code K by an A-name for a downward-closed tree. Let a_t in A be the
value that t belongs to the tree. Either forcing assertion in (2) is
equivalent to all the zero tests

    b meet c_t meet (not a_t)=0,

using b_g,c_(g,t) on the comparison side. These are precisely the tests
that the corresponding projections in (1) lie below a_t. Hence the
equivalence is uniform over all K, with no K-dependent threshold.

In particular, if c is Cohen over W[d], no retained b_g can force c_g
into an A-coded closed nowhere-dense set. This does not rule out a new
S_g-condition below b_g doing so.

If the original c has full support over A, the case b=1 also shows
that every old-terminal/finite-output rectangle has positive value in
every sufficiently large S_g. This finite-rectangle assertion alone
does not assert that c_g is Cohen or defines a complete Cohen factor.

The same proof handles a selected omega_1-sized family of b's using
one threshold when b^W>omega_1. Closed tests remain unrestricted for
each of those retained source conditions.

## 3. A bound that escapes every admissible original name

Fix g in W intersect omega^omega. Call a fixed global nice H-name f_dot
admissible at g when every condition in its coordinate-deciding maximal
antichains belongs to R_g. Such antichains stay maximal in R_g: any
R_g-condition is compatible with an old antichain member in H, and
their finite meet still has bound <=*g. Denote the interpreted name by
f_g. This definition concerns the chosen presentation, and the argument
also applies to any other presentation satisfying the same requirement.

In an R_g-extension, define

    h_g(n)=min{k>=n:a_g(k)=g(k)}.                        (3)

**Lemma 3.** The name h_g is total, and for every admissible f_dot,

    R_g forces h_g is not <=* f_g.                     (4)

Totality follows from dense requirements for arbitrarily late
agreements. Given (s,f) in R_g and a cutoff n, choose k>=max(n,|s|)
with f(k)<=g(k), and extend the stem using a_g(k)=g(k).

For (4), suppose a condition forces eventual domination. Strengthen it
to a basic r in R_g deciding an eventual cutoff N. It then forces

    for every n>=N, some k with n<=k<=f_g(n)
    satisfies a_g(k)=g(k).                             (5)

For this fixed g,N, assertion (5) is a closed predicate of the pair
(a_g,f_g). Each individual n-clause is clopen: first read f_g(n),
then check the finitely many indicated coordinates of a_g.

Closed tests for this pair reflect from R_g to H below every shared
basic condition. Here is a direct verification. A failure of a closed
test is witnessed by a finite bad prefix. Finite coordinate decisions
of a and f_dot use antichain members in R_g. Compatibility of those
decisions with r is identical in R_g and H, since finite meets of their
bounds remain <=*g. Thus r forces the closed test in R_g exactly when
it forces that test in H. This is the trivial-base case of the retained
first-stage reflection lemma, without a further threshold.

Applying this to (5) would make the same H-condition r force (5) for
(a,f_dot). But full H forces a(k)>g(k) eventually. This contradicts
the arbitrarily late agreements required by (5), proving (4).

## 4. The retained source images are not order dense

Let D_g consist of the S_g-interpretations of all normalized original
conditions (p,s,f_dot) such that p belongs to R_g and f_dot is
admissible at g. Allow every admissible nice presentation.

For N<omega put h_g^N(n)=0 when n<N and h_g(n) otherwise, and let

    q_g^N=(1,empty,h_g^N) in S_g.                       (6)

**Theorem 4.** No member of D_g is below any q_g^N in Boolean order.
Moreover, below every positive S_g-condition there is a positive cone
with no member of D_g below it.

Suppose (p,s,f_g)<=q_g^N. The necessary comparison of terminal bounds
gives

    p forces h_g(n)<=f_g(n) for all n>=max(N,|s|).

Indeed, a violation can be decided by strengthening p, then extending
the terminal stem to that coordinate with value f_g(n). This gives a
positive extension incompatible with q_g^N, contrary to Boolean order.
The displayed eventual domination contradicts Lemma 3.

For an arbitrary normalized S_g-condition (p,s,F_dot), take N>=|s| and
increase its terminal bound to max(F_dot,h_g^N). This is a positive
extension below q_g^N. The first conclusion says that its cone contains
no D_g-member below it. Equivalently, join_N q_g^N=1 while none of those
cones contains a retained source condition as a refinement.

This is an obstruction to a density argument for Cohen persistence,
even for readers already known to satisfy persistence. It is not a
failure of the selected-diagram method, which never asserts such
density. Nor does it itself make any c_g non-Cohen.

## 5. A uniform meager cover for coordinatewise readers

Let W subset N be transitive ZFC models and let d be full Hechler
generic over N. Fix in W any binary array

    H:omega times omega times omega -> 2.

For every z in N intersect omega^omega define

    c_z(n)=H(n,z(n),d(n)).                              (7)

**Theorem 5.** There is an A-name M_H for a meager F_sigma subset of
Cantor space, depending only on H, such that in N[d]

    c_z belongs to M_H[d] for every z in N.             (8)

In particular no reader (7) is Cohen over W[d]. Its index z(n) can
encode arbitrary finite tuples of preterminal integers or any other
preterminal choice from the countable family of old colorings at n.

The covered objects are the reals (7). Covering the full interpretations
of all N-coded meager Borel sets is a stronger, separate requirement.

### Diagonal stabilization of the old colorings

In W, for each n choose an infinite set Y_n, a binary sequence x_n,
and integer thresholds b(n,k) such that

    v in Y_n and v>=b(n,k) imply H(n,k,v)=x_n(k).        (9)

To do so, recursively thin an infinite set to make the coloring at k
constant, then choose an increasing diagonal sequence through these
nested infinite sets. Its tail is homogeneous for each fixed k.
The constants and tail thresholds give x_n and b. All choices and
the entire sequence (Y_n,x_n,b(n,-)) belong to W.

Fix z in N. The real r_z(n)=x_n(z(n)) and the function
f_z(n)=b(n,z(n)) belong to N. Since d dominates f_z, eventually

    d(n) in Y_n implies c_z(n)=r_z(n).                 (10)

Choose i in 2 which occurs infinitely often in r_z, and define in N

    t_z(n)=min{k>=n:r_z(k)=i}.

Full Hechler genericity also gives t_z<=*d.

### Blocks recognizable from d alone

In W[d] let E_d consist of those n such that

    d(n)>=n and d(k) in Y_k for every n<=k<=d(n).       (11)

Old Hechler forcing makes E_d unbounded. Given an old condition (s,f)
and a cutoff, choose a fresh n beyond both. Fill the gap legally, choose
L in Y_n with L>=max(n,f(n)), and put d(n)=L. At every remaining
coordinate k through L choose a value in Y_k above f(k). This finite
extension forces n in E_d. The same argument works for full conditions
from N, so (11) is unbounded for the present d as well.

Choose in W[d] a sequence of n_j in E_d with n_(j+1)>d(n_j), and put

    I_j=[n_j,d(n_j)] intersect omega.

These are disjoint, nonempty finite intervals, with starting points
tending to infinity. They depend on H and d, not on z.

For all sufficiently large j, (10) holds throughout I_j, and
t_z(n_j)<=d(n_j). Thus c_z has at least one occurrence of i in I_j.

### The closed nowhere-dense pieces

For i in 2 and J<omega define in W[d]

    K_(i,J)={c: for every j>=J some k in I_j has c(k)=i},
    M_H[d]=union_(i<2,J<omega) K_(i,J).                 (12)

Each K_(i,J) is closed. It is nowhere dense because, beyond any given
finite binary stem, one can choose a whole later interval I_j and put
1-i throughout that interval. This gives an extending cylinder disjoint
from K_(i,J). Thus (12) is an old-terminal-coded meager F_sigma set.

The eventual conclusion about the intervals puts c_z into one of the
sets K_(i,J), proving (8). Although i and J may depend on z, the cover
does not. For every z in N, both auxiliary domination functions belong
to N, so the one full Hechler generic d supplies the assertion
simultaneously for the entire indicated family.

## 6. Consequence for the next-agreement counterexample attempt

A tempting reader is

    c(n)=floor(d(n)/(a(n)+1)) mod 2.                    (13)

In an R_g comparison, agreement a_g(k)=g(k) gives agreement of c(k)
with the old-terminal reader floor(d(k)/(g(k)+1)) mod 2. The terminal
real eventually bounds the next-agreement function (3). Consequently
the comparison output satisfies closed eventual block constraints
against that old-terminal reader, and is not Cohen over W[d].

This does not refute the Cohen-persistence criterion for actual
endpoints: (13) already fails relative Cohen genericity in the original
two-Hechler algebra, by Theorem 5 with z=a. The theorem excludes every
old coordinatewise coloring scheme (7), not just this division example.

The positive sequential readers in
[the preceding note](sequential_slalom_readers_and_countable_limits.md),
SHA-256 `A9F9DDB8CEB18A543D9DA2C1DF825384469F74F52FEE418054835E6DF8F4A940`,
select visits and can inspect preterminal information at indices
determined by the terminal real. They are not covered by (7). This
distinction is necessary; Theorem 5 is not an exclusion of arbitrary
Borel readers in (a,d).

The uniform reflection result leaves new comparison terminal bounds as
the obstruction, and Theorem 4 shows why density of retained bounds
cannot remove it. Theorem 5 supplies a uniform meager cover for a large
proposed counterexample class. Neither result settles the arbitrary
mixed quotient or supplies the remaining global homogeneity and
coverage arguments for the Shelah repair.
