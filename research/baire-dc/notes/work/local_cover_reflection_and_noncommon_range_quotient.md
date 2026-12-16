# Local cover reflection and the noncommon range quotient

6 November 2026. Author derivation only. This sharpens the diagnosis
of the range reduction. The arbitrary mixed Knaster problem remains
unresolved.

The failure of countability for the range quotient is not the only
issue. For the endpoint trees, countability can be removed from the
cover-reflection lemma. However, the remainder still has to be the
same fixed forcing over the two models. We prove that the actual
range remainder fails this condition in the present two-Hechler
setting.

## 1. Local closed capture reflects through any fixed forcing

Let R subset S be transitive ZFC models. Let Q in R be a forcing,
used with exactly the same conditions and order over S. No chain
condition or cardinality restriction on Q is imposed. Let G be
Q-generic over S. Let K be a nonempty S-coded closed subset of
Cantor space. Interpret all Borel and closed codes in full.

**Theorem 1.** If K has an R[G]-coded meager Borel cover in S[G],
then there are an R-coded closed nowhere-dense set F and a finite
binary string s such that, already in S,

    empty != K intersect [s] subset F.                 (1)

Choose R-names for a sequence of closed nowhere-dense sets Z_n
whose union covers the alleged meager cover. First restrict to an
old condition in G forcing over R that these names are closed and
nowhere dense; if necessary, totalize them as empty off that
condition. Their interpretations remain closed nowhere dense in
S[G], by absoluteness of that property for closed codes.

In S[G], the compact Baire space K is covered by the closed sets
K intersect Z_n. Some one has nonempty relative interior. By the
forcing theorem over S, choose q in G, an integer n, and a finite
string s such that q forces

    empty != K intersect [s] subset Z_n.

Nonemptiness of the S-coded compact set K intersect [s] is absolute.
In particular it already holds in S. Crucially q is an element of
the same Q, so q belongs to R even though it was chosen in S[G].

Take an R-name T_n for a tree coding Z_n. Define in R

    U_q={t in 2^<omega:q forces over R that t is in T_n},
    F=[U_q].

For finite strings, the forcing relation for this old name is the
same over R and S. One can compute it using old deciding antichains,
which remain maximal because the poset has exactly the same
conditions. Every x in (K intersect [s])^S therefore has all its
prefixes in U_q, giving (1) for the points in S.

The tree U_q is closed under initial segments. In R, q forces that
the full interpretation of [U_q] is a subset of Z_n. Thus F is
nowhere dense in R: otherwise an old cylinder contained in F would
be forced into the nowhere-dense Z_n. The inclusion (1) between
closed codes then persists to further extensions. This proves the
theorem.

This theorem reflects one relatively open piece. For an arbitrary
closed K it does not assert that a single R-coded meager set covers
all of K. That distinction is why countability was needed in the
earlier global theorem for general Borel sets.

## 2. For the endpoint trees, the whole cover reflects

Let f in S be even-valued and satisfy f(n)>n, and define

    K_f={x in 2^omega:
         not (x on [n,f(n)) is zero and x(f(n))=1)
         for every n}.

**Corollary 2.** For any fixed Q and G as in Theorem 1,

    K_f has an R[G]-coded meager cover
      iff K_f has an R-coded closed nowhere-dense cover.   (2)

The forward direction follows by combining Theorem 1 with the
local-to-global implication of Theorem 2 in
[the endpoint-tree dichotomy](endpoint_tree_capture_dichotomy.md),
SHA-256 `67C66A0904BA0886CD00361701C2E96A6A3AA753204728158433124A09C1562B`.
That implication only needs f to be even and greater than its
argument, and turns the relatively open capture (1) into a global
R-coded closed capture. The converse follows from persistence of
closed-code inclusions.

Equivalently, the absence of any relative interior in all
R-coded closed nowhere-dense tests survives arbitrary common fixed
forcing. The result does not apply to a forcing whose conditions
are enlarged when it is recomputed over S.

## 3. The old range quotient is not generic over the larger base

Take N=M[eta], where eta is Hechler generic over M. Let u be full
nondecreasing Hechler generic over N. In particular u is also
nondecreasing Hechler generic over M, by the old/full Hechler
embedding used in the preceding notes. Let e increasingly enumerate
range(u). Set

    R=M[e],    S=N[e].

Let Q_R be, in R, the old range quotient of nondecreasing Hechler
forcing from M, using the projection in
[the range-factor note](range_factor_is_not_a_countable_remainder.md),
SHA-256 `A7A25150DDDCF277F57E34218A07F506252321FF091770DAA2B0BE1C561A0530`.
Let G_u be the Q_R-generic filter over R determined by u.

**Theorem 3.** G_u is not generic over S for the same fixed poset Q_R.

Suppose it were. Since u dominates eta, the forcing theorem over S
would give q in G_u and an integer k such that

    q forces eta(n)<=u(n) for every n>=k.              (3)

Use the canonical R-name for u in Q_R. For each n, define in R

    z_q(n)=min{m:some r<=q in Q_R forces u(n)=m}.

These minima exist because the name is forced total. The atomic
forcing relation is unchanged when the fixed Q_R is used over S.
Consequently (3) implies, in S,

    eta(n)<=z_q(n) for all n>=k.

Hence z_q dominates M. This assertion about z_q and the fixed set
of M-functions also holds in R, since each individual eventual
inequality is arithmetic and absolute. By its definition, q forces
z_q<=u pointwise. Because q belongs to the actual quotient generic
over R, we have z_q<=u in the actual extension.

This contradicts Theorem 4 of the range-factor note: no
M-dominator in M[e] is eventually below u. The contradiction proves
the theorem.

The same proof works for any preterminal N containing a function
which dominates all M-functions, provided u is generic for the
old nondecreasing Hechler forcing and dominates that function.

The full range quotient over N[e] does produce u. It has access to
the new preterminal bounds. The theorem says that it cannot be
replaced by the fixed old Q_R while retaining this actual generic.

## 4. Consequence for the current strategy

There are two separate conclusions.

- For the endpoint trees, the valid reflection principle is stronger
  than the previous countable-forcing statement. Any common fixed
  forcing suffices.
- The range reduction still does not meet that stronger hypothesis.
  Its old remainder is not generic over the larger base N[e]. This
  is an actual failure of the proposed common-forcing presentation,
  not merely the absence of a countable dense subset.

Neither theorem decides whether a more specific argument can
reflect endpoint-tree covers from M[u] to M[e]. That cover statement
must be proved directly if it is to be used. It is not a consequence
of either common-forcing reflection theorem established so far.

The arbitrary reference-real test in M[u], the actual mixed
Cohen-factor Knaster quotient, and the full repair remain open.
