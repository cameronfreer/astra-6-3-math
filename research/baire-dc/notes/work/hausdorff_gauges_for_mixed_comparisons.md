# Hausdorff gauges and the limit of one-measure comparisons

6 November 2026, local date. Author derivation. The check of this note
is by the same author, not an independent review or formal verification.
The arbitrary mixed Cohen-factor theorem and the consistency repair
remain open.

The compact escape theorem extends from dimension zero to nullity for
every individual ground-model Hausdorff gauge. The finite-measure
construction can accommodate an eventually bounded family of gauges,
including any family of size at most omega_1 under the preparation
already in use. There is also an exact obstruction: an unbounded family
of gauge decay rates cannot be handled by any one Borel probability.

These statements concern a possible tool for arbitrary readers. They do
not show that the failures of an arbitrary reader have the required
compact-capture description.

## 1. Conventions and retained inputs

Give X=omega^omega the metric

    rho(x,y)=2^(-min{n:x(n)!=y(n)}),  x!=y.

A cylinder [v] has diameter 2^(-|v|). A gauge h is a continuous,
nondecreasing function on [0,1], with h(0)=0 and h(r)>0 for r>0.
Write H^h for its Hausdorff measure. All compact and analytic sets below
are coded sets, with their full interpretations in outer models.

The two retained inputs are:

- [Dimension zero escape](dimension_zero_escape_for_terminal_hechler.md),
  SHA-256 `9F518CF786D469940D53AFC2272365B06862AD2C582AF47DD1A3411D6C98EA28`.
  Its Section 4 constructs closed upward relations R_t from terminal
  compact names. That construction does not depend on the gauge.
- [Finite evaluation measures](frostman_measures_for_selected_hechler_antichains.md),
  SHA-256 `A0556D882B3F4B3B7E113D13F980F4F6E1D21232BFA3722A38D09296FB67D107`.
  Its finite-flow and forcing arguments will be used with different
  positive capacities.

The external measure input is
[Howroyd, Corollary 11.5, printed page 70, PDF page 75](https://discovery.ucl.ac.uk/id/eprint/10102121/1/out.pdf).
For an analytic subset of a complete separable metric space and a
continuous gauge, the ultrametric hypothesis suffices to obtain a
compact subset of finite positive measure whenever the analytic set
has positive measure. No finite-order assumption on h is needed here.
We also use the universally measurable selection theorem already cited
in Section 2 of the retained escape proof.

## 2. Upward projection preserves gauge nullity

**Lemma 1.** Let R be a closed subset of X times omega^omega such that

    R(x,f) and f<=g pointwise imply R(x,g).

For a fixed gauge h, suppose H^h(R_f)=0 for every f. Then

    H^h({x:exists f R(x,f)})=0.                         (1)

Proof. The projection A is analytic. If H^h(A)>0, the cited compact
subset theorem gives C subset A with 0<H^h(C)<infinity. Normalize the
restriction of H^h to C to a probability mu. A universally measurable
selector x maps to f_x satisfies R(x,f_x) on C. Choose g(n) so that

    mu({x in C:f_x(n)>g(n)})<2^(-n-2).

The set where f_x<=g pointwise has mu-measure at least 1/2. It lies in
R_g, contradicting H^h(R_g)=0. This proves (1).

The same selector argument has a second form that needs no Hausdorff
measure theorem: for any fixed Borel probability mu, if mu(R_f)=0 for
all f, then mu(A)=0. Analytic sets are measurable for its completion.

**Lemma 2.** If an M-coded analytic A satisfies H^h(A)=0 in M for an
M-coded gauge h, there is g in M such that every x in the full
interpretation of A satisfies x(n)<g(n) infinitely often.

Proof. In M, for each j choose a countable cylinder cover V_j of A
whose strings have length greater than j and whose total h-cost is
less than 2^(-j). Cylinder covers suffice in this ultrametric. Each
non-singleton covering set fits in a cylinder of the same diameter;
singleton covering sets can be replaced by arbitrarily small cylinders.

Let V be the union of these covers. At each fixed length l only finitely
many members occur: only j<l contribute, and each of those covers has
finite total cost while h(2^(-l)) is positive. Set

    g(n)=1+max({v(n):v in V, |v|=n+1} union {0}).

Every A-point extends V-strings of arbitrarily large length. This gives
the asserted infinitely many inequalities. The covers also cover all
new points in the analytic code. Their failure to do so would be a
branch through an old well-founded tree coding the difference between
A and the indicated Borel intersection of covers. QED.

## 3. Terminal compact escape for every old gauge

**Theorem 3.** Let M subset N be transitive ZFC models in the forcing
setting, y in N dominate every member of M intersect omega^omega, and
d be full ordinary Hechler generic over N. For every gauge h in M,
there is no M[d]-coded compact K containing y with H^h(K)=0.

Proof. Take an old terminal Hechler name for such a compact set. Choose
an old condition in the induced generic forcing compactness and
nullity, and make the name empty off that condition. It is now forced
everywhere to be a compact H^h-null set.

For each finite terminal stem t use the closed upward relation R_t
from Section 4 of the retained escape proof. Explicitly, if A_v^- is
the negative part of a countable old maximal antichain deciding v in
the compact tree name T, then

    R_t(x,f) iff for all n and all q in A_(x|n)^-,
                         (t,f) is incompatible with q.       (2)

The old antichains remain maximal in full H^N, by the analytic test
for a condition missing the antichain. Hence (2) says exactly that
(t,f) forces x in [T], for parameters x,f in either M or N.

For old f and p=(t,f), the section R_(t,f) is the body of the old tree

    U_p={v:p forces v in T}.

It is compact. Otherwise an unbounded coordinate projection, witnessed
by a sequence of old points, contradicts p forcing its full inclusion
in the compact [T]. It is also H^h-null in M. For a compact code,
H^h-nullity is equivalent to the existence of arbitrarily cheap finite
cylinder covers at arbitrarily fine mesh. Finite cylinder-cover
relations are absolute and their costs are old real numbers. Thus an
old compact code cannot become H^h-null by forcing if it was not null
already. Since p forces [U_p] subset [T], nullity follows.

Lemma 1 makes A_t={x:exists f R_t(x,f)} an old analytic H^h-null set.
Lemma 2 excludes y from every full A_t. But the full-Hechler truth
lemma applied in N to y in [T] supplies (t,f) with R_t(y,f). This is a
contradiction. QED.

**Corollary 4.** Such a K cannot be sigma-finite for H^h for any h in M.
In particular, it cannot have finite Hausdorff dimension.

Indeed, sigma-finite H^h measure implies H^(h^2)-nullity. On a set of
finite H^h measure this follows by bounding the h^2-cost of a fine
cover by its h-cost times the largest h-value allowed by the mesh;
then use a countable union. The squared gauge is still an old gauge,
so Theorem 3 applies. Finite dimension gives nullity for r^s for some
positive integer s.

**Theorem 5, random version.** Let nu be an M-coded probability that
annihilates all H^h-null sets in M for a fixed h in M. If x is nu-random
over M and d is full Hechler over M[x], no M[d]-coded compact H^h-null
set contains x.

Proof. The construction of the analytic sets A_t and their nullity
precedes the use of domination in Theorem 3. Each A_t is nu-null and
has an old Borel nu-null envelope. A nu-random point avoids its full
interpretation. The truth-lemma contradiction is unchanged. QED.

The assertion holds simultaneously for every h in any fixed old
family whose null sets nu annihilates. This does not assert that x
remains random over M[d], which would require avoiding general Borel
null sets, not just these compact sets.

## 4. Which families of gauges can one probability handle?

For each h define its integer decay rate

    r_h(n)=max(0,ceil(log_2(1/h(2^(-n))))).

Initial indices with h(2^(-n))>=1 are immaterial. Boundedness of a
family of these rates always means eventual boundedness in omega^omega.

**Theorem 6.** For a family G of gauges the following are equivalent:

1. The rate family {r_h:h in G} is eventually bounded.
2. There is a Borel probability nu on X such that every H^h-null set
   is nu-null, for every h in G.
3. There is a Borel probability nu on X such that every compact
   H^h-null set is nu-null, for every h in G.

Proof of 1 implies 2. Let b eventually bound all rates. Choose positive
nonincreasing rational numbers a_n tending to zero such that, for
every h in G,

    a_n<=2^(-n)h(2^(-n)) eventually.                   (3)

For example, increase b to nonnegative integer values and take

    a_n=2^(-n-1-max{b(k):k<=n}).

Take a product probability, with coordinate n uniform on a sufficiently
large finite set, so that every length-n cylinder has measure at most
C a_n. Choose C to handle n=0 and choose the successive alphabet sizes
recursively. This is possible because each required alphabet is finite.

For an H^h-null set, use cylinder covers with sufficiently fine mesh
that (3) holds at all their lengths. The measure of the set is at most
C times the total h-cost, which can be arbitrarily small. This proves 2.
In fact the extra factor 2^(-n) makes every set of sigma-finite H^h
measure nu-null as well.

The implication 2 implies 3 is immediate. For the contrapositive of
3 implies 1, fix any Borel probability nu. Tightness gives a compact
K with nu(K)>0. Let N_n be the finite number of length-n cylinders
meeting K. Define

    b_K(n)=n+ceil(log_2(N_n+1))+2.

If the rate family is unbounded, choose h in G with r_h(n)>b_K(n)
for infinitely many n. At those n,

    N_n h(2^(-n)) < 2^(-n).

Covering K by its N_n cylinders along this subsequence shows H^h(K)=0,
contrary to 3. QED.

Consequently the least size of a family of gauges for which no such
probability exists is exactly the bounding number b. For the upper
bound, turn an unbounded family f in omega^omega of size b into
strictly increasing integer sequences n+1+max_{k<=n} f(k). Prescribe
the gauge values 2 to the negative of these sequences at 2^(-n), and
interpolate continuously and monotonically between them. Their rate
family remains unbounded. The lower bound follows from Theorem 6.

In particular, no probability can annihilate the null sets for *all*
old gauges. This also follows directly: every old compact K is null
for some old gauge chosen to decay faster than its finite level widths,
and every old probability gives positive measure to some old compact.

## 5. Add the selected Hechler requirements

**Theorem 7.** Assume MA_(omega_1)(sigma-centered). Let A be a family
of at most omega_1 maximal Hechler antichains, P a family of at most
omega_1 positive Hechler conditions, and G any family of gauges whose
rate family is eventually bounded. There is an old nonatomic Borel
probability nu such that:

- every selected antichain is met on a fixed Borel set of full measure;
- nu(Body(p))>0 for each p in P;
- every H^h-null set is nu-null for each h in G.

The conclusion applies to every G of size at most omega_1, since the
axiom implies b>omega_1.

Proof. Choose the positive nonincreasing rational sequence a_n from
(3). In the finite allocation lemma and finite measure forcing of
the retained measure note, replace 2^(-|v|) by a_|v| throughout.

Here is why this replacement is valid. Give each node v capacity
C a_|v|. The finite-terminal flow recursion is unchanged. If the flow
at the root is below its capacity, the first saturated nodes form a
cut of finite total capacity. At each fixed length the node capacity
is a fixed positive number, so the cut contains only finitely many
nodes of that length. Increasing the Hechler bound beyond the last
entries of these nodes avoids the whole cut, contradicting density.
Thus the root flow equals its capacity. A finite rational flow with
mass larger than the desired rational mass can again be scaled down
to obtain strict inequalities at every relevant prefix.

Below p_0=(s_0,f_0), choose rational C with C a_|s_0|>1. Monotonicity
of a_n ensures that the one-leaf condition of mass 1 also meets all
ancestor capacity inequalities. Refinement, the countable centered
cover by equal stems and masses, and the dense antichain and mesh
requirements are exactly as in the retained note. The forcing axiom
therefore supplies a compactly supported measure with

    mu([v])<=C a_|v|.

The proof handling filter conditions outside the chosen descending
sequence uses only positive leaf masses and closed Hechler bodies;
it is unchanged. Thus the entire compact support meets every selected
antichain, including in full interpretations. Formula (3) gives the
required nullity by cylinder covers.

Finally use b>omega_1 to partition P into countably many classes, each
having one old common stronger condition. Construct such a measure
below each of those conditions and take a countable mixture with
positive weights. This retains all nullity requirements and gives
positive measure to every prescribed Hechler body. QED.

## 6. Consequences and the unresolved input

The previously proved endpoint quotient uses just dimension-zero
capture, so no change to its pinned proof is needed. Theorems 5 and 7
give a more general replacement for its random escape step. If a
reader's failure of Cohen genericity forces the first parameter into
an old-terminal compact that is null for a gauge from one eventually
bounded old family, the same random comparison can exclude every such
failure while retaining the selected Hechler diagram.

The full selected-diagram quotient argument also requires a valid
reinterpretation of the reader and a complete homomorphism from its
specified mixed factor. Those requirements are proved for the
endpoint reader in the retained quotient note. This note does not
assert them for arbitrary readers.

The remaining general problem is therefore not resolved by allowing
all gauges. One needs a capture theorem for arbitrary readers with
an eventually bounded family of gauge rates, or a different argument
when no such capture theorem is available. Theorem 6 shows that an
unbounded required family would defeat this particular one-measure
method even under stronger forcing axioms. It would not, by itself,
give a non-Knaster quotient.
