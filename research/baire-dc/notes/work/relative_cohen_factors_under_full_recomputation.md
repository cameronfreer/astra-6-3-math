# Arbitrary relative Cohen factors under full two-Hechler recomputation

2 November 2026. Author derivation only; checked separately by the same
author. No independent review or formal verification is claimed.

An arbitrary old mixed reader retains its relative Cohen property when
both Hechler stages are fully recomputed in a forcing extension. The
specified old projections also commute with this recomputation. These
facts do not settle persistence in the bounded first-stage comparisons,
and do not prove the arbitrary mixed Knaster quotient assertion.

## 1. Models, names and statement

Let M be a ZFC ground and N a set-forcing extension of M. In each model
X in {M,N} use ordinary unrestricted-stem Hechler forcing and put

    T^X = H_a^X * H_d^(X[a]),       B^X = RO(T^X)^X,
    A^X = RO(H_d^X)^X,             Q^X = H_d^X times 2^{<omega}.

The terminal embedding of A^X in B^X retains d. The second Hechler
stage is full in the entire first-stage extension of X.

Fix in M a T^M-name c for a binary real, coded by countable labeled
maximal antichains deciding all finite prefixes. Suppose c is forced
Cohen over M[d], with full support over A^M. More precisely, suppose

    j_M(h,s) = h meet ||s is a prefix of c||

extends to a complete embedding RO(Q^M)^M -> B^M. This formulation
specifies full support as well as relative genericity. Write F^M for
its image.

**Theorem 1.** The same prefix-antichain code defines a T^N-name c^N.
The map

    j_N(h,s) = h meet ||s is a prefix of c^N||

extends to a complete embedding RO(Q^N)^N -> B^N. In particular c^N
is Cohen over N[d], with full support. Its code may mix a and d
arbitrarily. No preparation hypothesis on cardinal invariants is used.

Write F^N for the image of j_N. If b is an old element of B^M, let b^N
be its interpretation from an M-coded countable antichain of T^M.
Interpret elements of F^M using M-coded countable Q^M-antichains.

**Theorem 2.** For every b in B^M, if f=pi_(F^M)^(B^M)(b), then

    pi_(F^N)^(B^N)(b^N) = f^N.                         (1)

Here pi is the least element of the indicated complete subalgebra
above b. The completions and projections are computed in their stated
models. The result is not a claim that an old completion is closed
under all new joins, or that the fixed old quotient is regular in N.

## 2. Definability of the relevant tests

Use the normalized presentation from
[the two-terminal note](two_terminal_hechler_fusion_quotient.md),
Sections 1 and 4, SHA-256
`AD8DB6B93E6FBA30211E9580798BFC526AB27AD80FA01A8CB0A20B90C6DC47AB`.
A condition code is (u,F,v,g), with (u,F) a first Hechler condition,
v a terminal stem and g a global nice H-name for a bound extending v.
Validity of the code is Pi^1_1: its coordinate arrays must be
countable maximal H-antichains. Include zero padding in arrays.
Throughout, Valid_T denotes positive normalized condition codes;
the formal zero used for padding is not a possible witness p.

Finite compatibility has a Borel test on the ambient code space.
For a finite list of valid codes, their terminal stems must form a
chain. Let v_* be the longest. For each shorter stem v_i, choose
finitely many entries of the coordinate arrays for g_i deciding

    g_i(k) <= v_*(k),       |v_i| <= k < |v_*|.

The chosen entries must be jointly compatible with all first-stage
conditions. This is a countable disjunction of finite Borel Hechler
compatibility tests. It characterizes finite compatibility: after
these stem constraints, the finite maximum of terminal bounds supplies
a common extension. In particular the test is for joint compatibility,
not merely pairwise compatibility.

Every maximal antichain of T is countable: conditions with one fixed
pair of stems form a centered class. An M-coded maximal antichain
(p_i) remains maximal in T^N, since failure has the form

    exists p [Valid_T(p) and for all i, p is incompatible with p_i].

This is Sigma^1_2 in its M-real code. Shoenfield absoluteness rules out
a new witness. Old codes remain valid, and old finite compatibility
relations remain true, by the same presentation and absoluteness.
Thus the prefix arrays for c remain maximal and coherent in N.

The model qualification is exactly the one in
[the frozen/full clarification](frozen_hechler_fusion_and_old_antichain_scope.md),
SHA-256 `6C2FF4CE98553FD9A97368B71E653DAB13E657EED8ACDF6DB0C8979C823C005C`.
Only old-model antichains have been transported by this argument.

For a Hechler condition h, let hat(h) be the T-condition with trivial
first coordinate and constant terminal condition h. Its code is a
Borel function of h. Write (p_(n,k),s_(n,k)) for the fixed prefix array,
where s_(n,k) has length n. For q in Q write q=(h,s), n=|s|. For a
valid T-condition p, define the Borel relation

    Z(p,q) iff for every k with s_(n,k)=s,
        p, hat(h), p_(n,k) have no common extension.    (2)

It says exactly p meet j_X(q)=0 in model X. A zero padding entry is
always treated as incompatible. Similarly j_X(q)=0 is Borel in q:
omit p in (2).

The Q condition domain, order and incompatibility are Borel. A real D
coding a countable maximal Q-antichain satisfies a Pi^1_1 predicate:
its entries are pairwise incompatible valid conditions, and every
Q-condition is compatible with one of them. Q is sigma-centered in
each model, so all its maximal antichains admit these real codes.

The external input is Shoenfield absoluteness, in the form of
[Miller, Descriptive Set Theory and Forcing, Theorem 20.2](https://people.math.wisc.edu/~awmille1/res/dstfor.pdf),
printed page 87. The models here have the same ordinals, so the
theorem's requirement that omega_1^N be contained in M is satisfied;
equality of their omega_1 cardinals is not required.

## 3. Proof of relative Cohen persistence

First no Q^N-condition has zero image. A contrary witness q satisfies
the Borel predicate j_N(q)=0 from Section 2. Its existence is analytic
in the old prefix code. Absoluteness gives a Q^M-condition with zero
image, contrary to full support in M.

The natural rectangle map preserves order and incompatibility. It
also reflects compatibility: compatible rectangles have a common
stronger Q-condition, whose image is positive by the preceding
paragraph. This uses positivity for new terminal bounds as well as
old ones.

It remains to check every N-maximal antichain. If a maximal antichain
D=(q_i) of Q^N failed to have predense image, there would be a valid
positive T^N-condition p with

    for every i, Z(p,q_i).                             (3)

The existence of D,p such that

    MaxAnt_Q(D) and Valid_T(p) and for every i, Z(p,q_i)

is Sigma^1_2 in the old prefix code: both validity predicates are
Pi^1_1 and the remaining relation is Borel. By Shoenfield absoluteness
there would be such D,p in M. That contradicts the assumed completeness
of j_M. Hence every N-maximal antichain is preserved, proving Theorem 1.

This argument handles new maximal antichains of the *recomputed* Q^N.
It does not identify them with new maximal antichains of the fixed
old poset Q^M. The two domains are different.

## 4. Proof that old projections agree

In M choose a countable T-antichain (b_j) with join b and a countable
Q-antichain (q_i) whose images have join f. Choose additional arrays
for their complements. Old maximal-antichain preservation makes these
interpretations independent of the chosen old presentations.

First b^N <= f^N. If this failed, a T^N-condition p would be compatible
with some b_j and incompatible with j_N(q_i) for every i. The existence
of such a valid p is Sigma^1_2, since compatibility and all tests (2)
are Borel. Reflection would contradict b <= f in M.

Suppose now that pi_(F^N)(b^N) is strictly below f^N. Because Q^N is
dense in F^N, there is q in Q^N such that

    j_N(q) meet f^N > 0,       j_N(q) meet b^N = 0.     (4)

The first clause is equivalent to q being compatible in Q^N with some
q_i. The second is equivalent to Z(b_j,q) for every j. Consequently
the existence of q satisfying (4) is analytic in the old real codes.
It reflects to M. But any Q^M-condition whose image is disjoint from
b is disjoint from pi_(F^M)(b)=f. This contradicts the reflected first
clause and proves (1). The case b=0 is included, using empty positive
antichain presentations.

## 5. What this does and does not supply for the repair

The theorem handles all mixed readers under a genuine full
recomputation. It extends the older preservation result for an
absolute Cohen name to the specified relative base generated by d.
The larger base requires testing arbitrary maximal antichains of
H times Cohen, rather than just ground nowhere-dense trees.

The required bounded comparisons are

    R_g={(s,f) in H^M:f<=*g},       S_g=RO(R_g*H_full)^M.

They are not instances of the theorem. An S_g terminal bound can be
coded by maximal R_g-antichains that are not maximal H-antichains.
Such a bound does not give a valid T-code to which the Sigma^1_2
reflection argument applies. Retaining the original reader's
antichains does not supply valid T-codes for all new S_g conditions.

This is a substantive gap. The next-agreement bound from
[the comparison obstruction](comparison_source_reflection_and_coordinatewise_obstruction.md),
SHA-256 `5259CB6AB880EDD999259908B1D4A00B2EBDE4882557E469B646C2EA9C6FCADA`,
escapes every original bound name with an admissible presentation at
g. Consequently retained original conditions are not order dense in
S_g, even locally below any positive condition.

Under b^M,cov(M)^M>omega_1, the sufficient criterion remains:
for cofinally many g, all of S_g must force the interpreted reader
Cohen over M[d]. See
[the comparison criterion](cohen_persistence_in_countably_dense_first_stage_comparisons.md),
SHA-256 `6F051BEEC9A6F492BB69C41E3E9ABB88B222D6A619FA7E61A02CC6D646994756`.
Theorems 1 and 2 do not establish that criterion, a bad mixed quotient,
or preservation of suitable endpoints through the full construction.
