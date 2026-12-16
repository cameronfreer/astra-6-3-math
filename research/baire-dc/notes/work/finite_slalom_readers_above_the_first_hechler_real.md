# Finite slalom readers above the first Hechler real

2 November 2026. Author derivation and author check only. No independent
review or formal verification. This proves a class of positive mixed
quotients. It does not settle arbitrary relative Cohen endpoints or the
full repair of Shelah's result.

The countably dense first-stage comparison criterion applies to readers
which label the terminal real's visits to a finite slalom above the first
Hechler real. The slalom and its labels may be arbitrary names in the
first Hechler extension, subject to the stated finiteness and infinitude
conditions. The graph of the first real is the simplest example.

## 1. Statement

Work in a ZFC ground W. Fix a bijection e:omega times omega -> omega in W.
Let a be ordinary Hechler generic over W, and in W[a] let T be a subset
of omega times omega, with sections T_n={k:(n,k) in T}, such that

    every T_n is finite,
    k in T_n implies k>=a(n).                            (1)

Let l:T->2 satisfy

    {z in T:l(z)=i} is infinite for i=0,1.                (2)

The chosen H-names for T and l are forced by the top condition to have
these properties. They need not be old or continuous functions of a.
Let d be full ordinary Hechler generic over W[a]. Enumerate in increasing
order the positions k_j for which d(k_j) belongs to e[T], and put

    c(j)=l(e^(-1)(d(k_j))).                              (3)

**Theorem.** The real c is Cohen over W[d]. Its name has full support
over the specified old terminal factor A=RO(H_d^W). Furthermore, if

    b^W>omega_1 and cov(M)^W>omega_1,                    (4)

then for B=RO(H_a^W*H_d^(W[a])) and F=<A,c>_complete,

    F forces B/G_F has precaliber omega_1.               (5)

In particular, this exact mixed quotient is Knaster and productively
ccc. No bounded-terminal-name assumption is imposed on its conditions.

A concrete example takes

    T={(n,a(n)):n<omega},     l(n,a(n))=n mod 2.

Decode each value d(k) as (n,m), keep it exactly when m=a(n), and output
the parity of n. The theorem applies to this reader and its specified
factor, not just to an abstract isomorphic Cohen algebra.

## 2. The precise avoidance property needed by the rank proof

For transitive ZFC models W subset N and X subset omega in N, consider
the following property:

    For every positive finite r and every tuple of injective maps
    z_i:omega->omega in W, i<r, there are infinitely many k such that
    z_i(k) is outside X for every i<r.                   (6)

The infinitely many indices in (6) need not contain any infinite set
belonging to W. In particular, (6) does not require eventual avoidance
on an old infinite subsequence.

**Lemma 1.** If X has (6) and l:X->2 has infinite fibers in N, then for
d full Hechler generic over N, the sequence of l-labels at d's visits
to X is Cohen over W[d].

The external rank input is the ordinary-Hechler version of the BJS
rank lemma, stated on printed page 5 of
[Brendle, Judah and Shelah, Combinatorial properties of Hechler forcing](https://arxiv.org/pdf/math/9211202).
For a dense old Hechler set, finite partial functions have ordinal ranks;
positive rank has witnesses on one larger finite domain with lower
ranks and pairwise distinct values at each new coordinate. Rank zero
means an initial-segment stem of a condition in that dense set.
The old/full embedding and the use of these ranks are checked in
[the retained fresh-branch audit](independent_bounding_audit.md),
SHA-256 `6012F88A707A33330E5A8756D8FB90E19E83041824E3B616352CD021B20A6F23`.

**Proof.** Fix an old H-name D_dot forced to be dense open in 2^<omega.
For each finite binary sigma, the old set

    E_sigma={p: for some u extending sigma, p forces u in D_dot}

is dense in H^W. Choose its ordinary rank data in W.

Take any full H^N-condition q=(s,h). Let sigma be the label sequence of
X-hits in s. This is a finite binary string, so it belongs to W. Among
finite partial functions t extending s, respecting h at newly assigned
coordinates, and adding no X-hit, choose one of least old E_sigma rank.

If that rank is positive, consider its old witness sequence t_k on a
common larger finite domain. For each new coordinate i, the sequence
k -> t_k(i) is an old injection. Apply (6) simultaneously to these
finitely many sequences. Infinitely many k add no X-hit. Only finitely
many k violate any of the finitely many lower bounds h(i), by injectivity.
Thus some witness has smaller rank and remains in the same collection,
a contradiction.

The chosen t consequently has rank zero. It is an initial-segment stem
of an old condition p=(t,h_t) forcing an extension u of sigma into D_dot.
The full condition (t,max(h,h_t)) extends both p and q. Its X-label
sequence is still sigma. Append X-values whose labels spell the rest
of u, choosing each value above the current lower bound. Infinite label
fibers permit every such choice. The resulting condition forces the
sampled real to extend u and hence meet D_dot.

This is dense below every q. The old/full Hechler embedding preserves
the old decisions about D_dot. Every dense open set in W[d] has such
an old name, totalized outside a supporting old condition when necessary.
The sampled real is therefore Cohen over W[d]. Its totality also follows
directly from the dense requirements to make more visits to X.

## 3. Finite slaloms above the generic satisfy avoidance

Let Q be either H^W or

    R_g={(s,f) in H^W:f<=*g}

for any g in W. Let a be Q-generic over W, and suppose T in W[a] has
the properties (1). Then X=e[T] has (6).

Fix a finite old tuple of injections z_i and write

    e^(-1)(z_i(k))=(r_i(k),v_i(k)).

Successively thin the index set in W to one infinite J so that each
r_i restricted to J is either constant or injective. This uses only
the elementary alternative of an infinite fiber or infinitely many
distinct values, applied finitely many times.

For a constant row r_i=n, the values v_i(k), k in J, are distinct.
Since T_n is finite in W[a], only finitely many of these z_i(k) are in X.
Their exclusion requires no old bound on the size of T_n.

For the injective rows, the requirements

    for some k in J above m,
    a(r_i(k))>v_i(k) for every injective-row index i       (7)

are dense open requirements on Q, one for each m. To verify density,
start with (s,f). Choose k in J above m so that all the relevant rows
are beyond the stem s. There are only finitely many forbidden k for
each injective row. Extend the stem through these finitely many rows,
placing values above f and above the listed v_i(k). Several i may use
the same row; take their finite maximum. Keep the original bound f.
This is a condition in the same Q, including when f<=*g.

The generic a meets all these requirements. For infinitely many k,
all injective-row values lie strictly below a at their rows, and hence
outside T by (1). Remove the finitely many exceptions from the constant
rows. This gives (6). If there are no injective rows, the constant-row
argument alone gives (6).

Lemma 1 now proves the Cohen assertion of the theorem, and the same
assertion for every R_g-extension in which (1) and (2) hold.

## 4. Preserving the slalom data in all sufficiently large comparisons

Fix the original H-names for T and l. Choose a total label name on all
of omega times omega by filling unused positions arbitrarily. Choose
an H-name h in omega^omega bounding the finite sections:

    (n,k) in T implies k<h(n).

For each i<2 and m<omega choose a name w_(i,m) in T with label i and
e(w_(i,m))>m. Take first-stage maximal antichains deciding all membership
bits, labels, coordinates of h, and coordinates of the w_(i,m). This is
a countable collection of countable antichains. Include decisions of
the canonical a where needed.

Their bounds have one old eventual upper bound g_0. In every R_g for
g>=*g_0 these antichains remain maximal. Their evaluations satisfy all
the displayed relations. Any failure is witnessed by finitely many
integer and membership decisions, whose compatible first-stage
conditions would force the same failure in the original H. Thus every
T_g has finite sections above a_g, and every l_g has infinite fibers.

There is also no ambiguity about the reinterpreted sampled real.
Choose the original bit-deciding B-antichains from conditions whose
terminal stems already contain enough T-hits, with the first conditions
deciding the membership and label of every value in those stems. These
conditions are dense for each output bit. Their selected first-stage
finite witnesses and the maximality certificates can all be retained
beyond a larger g_0, by Lemma 1 of
[the comparison criterion](cohen_persistence_in_countably_dense_first_stage_comparisons.md).
SHA-256 `6F051BEEC9A6F492BB69C41E3E9ABB88B222D6A619FA7E61A02CC6D646994756`.

Consequently c_g is exactly the label sampler for T_g and l_g on all of
S_g=RO(R_g*H_full). Sections 2 and 3 give

    S_g forces c_g Cohen over W[d] for every g>=*g_0.     (8)

This proves the comparison criterion's cofinal Cohen persistence
hypothesis, in the stronger form of persistence on a whole tail.
The countable data in this section can be bounded already in ZFC;
assumption (4) is needed later for the quotient conclusion.

## 5. Full support and the actual quotient

For any old terminal H-condition q=(s,f) and binary string sigma, first
choose a positive first-stage condition forcing

    a(n)>k whenever e(n,k) occurs in s.

Only finitely many assignments are needed. Such a condition exists in
H, and also in every R_g, by assigning sufficiently large finite stem
values. By (1), the stem s then contains no T-hit. In that first-stage
extension, append to s T-values whose labels spell sigma, each above
the old terminal bound f. This gives a positive full two-step condition
below q which forces sigma to be a prefix of c.

Every old-terminal/Cohen rectangle therefore has positive value.
Together with the already proved Cohen genericity, this gives the
specified complete, full-support copy of H^W*C in B. The same holds
for the sufficiently large comparisons.

Under (4), apply Theorem 3 of the comparison criterion to (8). It gives
(5) for F=<A,c> and all quotient families, including families newly named
over F. This proves the theorem. Its use of strong caliber is confined
to S_g. It does not claim strong caliber for B or for B/G_F.

## 6. Why the graph test did not produce a counterexample

The difference between full H and R_g is real. In an R_g-extension,

    {n:a_g(n)=g(n)} meets every old infinite J infinitely. (9)

Given (s,f) in R_g and an old infinite J, choose n in J beyond s with
f(n)<=g(n), and extend the stem with a_g(n)=g(n). This is dense above
arbitrarily large n. The analogous dense requirement gives
a_g(n)>g(n) infinitely often in every such J.

For the old injection z(n)=e(n,g(n)), (9) implies that no old infinite
J has only finitely many hits in e[graph(a_g)]. Thus eventual avoidance
on an old infinite subsequence fails. Nevertheless (6) holds, and the
graph sampler is Cohen over W[d]. The rank proof only needs infinitely
many simultaneous misses in the actual first-stage extension.

This rules out using old graph agreement by itself to refute Cohen
persistence. The positive class in the theorem is larger than that
particular attempted obstruction, but it is not a classification of
all possible Cohen readers. No reduction of an arbitrary relative
Cohen endpoint to the slalom form (1)-(3) is established.

## 7. Consequence for the repair

The specified slalom endpoints are now Knaster-good, so they may be
used in the retained good-quotient homogeneity construction. The work
has not shown that every Cohen real needed for the all-Baire-property
argument has such a representation, or another good representation.
That coverage obligation and the unrestricted mixed quotient remain
open. The full consistency goal is unchanged.
