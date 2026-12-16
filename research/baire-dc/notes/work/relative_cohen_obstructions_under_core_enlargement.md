# Relative Cohen obstructions under enlargement of a core

2 November 2026. Author derivation only. No independent review or formal
verification. The relative Cohen quotient problem and the consistency
repair remain open.

For the canonical repeated-copy construction followed by one or two full
Hechler steps, a bad relative Cohen quotient cannot be repaired by enlarging
an already wide coordinate core, provided the same real remains Cohen over
the enlarged core. Moreover, any failure at a wide core is witnessed at a
core with exactly omega_2 coordinates and countably many extra coordinates.
The argument uses correct diagrams and exact quotient compatibility. It
does not identify the actual construction with a canonical amalgam.

## 1. Fixed compatibility relations and Knaster extensions

All models satisfy ZFC, stronger conditions are smaller, and all Boolean
algebra inclusions below are specified complete inclusions. A poset has
property K if every uncountable subset has an uncountable linked subset.

**Lemma 1.** Suppose R has property K in V, X belongs to V, and E is a
fixed symmetric relation on X in V. If R forces an uncountable E-clique
in a ground set Y subset X, then Y already has such a clique in V.

**Proof.** Work below a condition forcing that the clique is uncountable.
Recursively for alpha<omega_1 choose distinct x_alpha in Y and a condition
r_alpha forcing x_alpha into the clique. At stage alpha there are only
countably many previously chosen points, so this is possible. Property K
gives an uncountable set of pairwise compatible r_alpha. Any two of their
corresponding points satisfy E, since a common extension forces both into
the clique and E has not changed. These points form a ground clique.

In particular, a fixed bad family witnessing failure of property K in a
ground poset remains bad after Knaster forcing. This conclusion concerns
the fixed set and its fixed compatibility relation.

We also use the following preservation fact with a different direction.
If P is Knaster and R is ccc, then R forces the fixed P to be Knaster.
To check it, choose r_alpha deciding the alpha-th member p_alpha of a
name for a sequence of distinct P-conditions. A fixed value p can occur
for only countably many alpha, since its deciding conditions would
otherwise form an uncountable R-antichain. Thin to distinct p_alpha and
then to an uncountable ground linked family in P. Some condition of R
forces uncountably many of their r_alpha into the generic filter. Indeed,
otherwise ccc would give a uniform countable bound on those indices,
contradicting the positivity of all the remaining r_alpha. The
corresponding interpreted members are an uncountable linked family.
This argument works below any starting condition.

Consequently, if a specified countable Cohen forcing embeds regularly
in a fixed Knaster P and has a bad quotient, adjoining independent
Knaster generics cannot cure that quotient. Commute the independent
forcing with Cohen; it remains Knaster in the Cohen extension, where
Lemma 1 applies to the bad family. Regularity of the fixed inclusion
persists: an old reduction of any P-condition meets a member of any
new maximal antichain of the fixed Cohen poset.

This observation also applies to further independent copies once a
fixed poset has become sigma-centered by countable repetition. It does
not apply directly when the full Hechler forcing is recomputed.

## 2. Lifting a correct diagram through a relative Cohen real

Consider a square of complete ccc Boolean algebras

    A <= B <= D,
    A <= C <= D.

Assume the square is correct. We use its equivalent projection identity

    pi_C(b) = pi_A(b)                 for every b in B.       (1)

Equivalently, b in B and c in C are compatible in D exactly when their
A-projections are compatible. These are the conventions in
[Brendle, Shattered iterations, Definition 1 and Observation 1](https://arxiv.org/pdf/2302.05069),
printed pages 3-4.

Let z be a B-name for a binary real. Assume D forces that z is Cohen
over V[G_C], with the usual full Cohen support. Put

    F = <A, the bits of z>_D,
    G = <C, the bits of z>_D.

The brackets denote complete generation inside D. Then F is contained
in B. The genericity assumption identifies F with A*Cohen and G with
C*Cohen using these actual embeddings. In particular, the elements
c meet ||s is an initial segment of z||, for c in C and finite binary s,
form a dense presentation of G. Genericity over C also implies
genericity over A; no new maximal antichains of the countable Cohen
presentation are being ignored.

**Lemma 2.** Under these assumptions,

    pi_G(b) = pi_F(b)                 for every b in B.       (2)

**Proof.** For c in C and f in F, correctness of the original square
and the projection law inside B give

    c meet f meet b > 0
      iff pi_A(c) meet f meet b > 0
      iff pi_A(c) meet f meet pi_F(b) > 0
      iff c meet f meet pi_F(b) > 0.                         (3)

Here the first and last equivalences apply correctness to an element
of C and an element of B. The middle one uses pi_A(c) meet f in F.
It follows that b and pi_F(b) are compatible with exactly the same
members of the displayed dense presentation of G. Since b<=pi_F(b)
and pi_F(b) belongs to G, their G-projections are equal. This is (2).

Applying (2) to b_0 meet b_1 gives exact compatibility of the quotient
conditions, not just their individual positivity. In a G-extension,
the surviving ground B-elements have the same positivity and pair
compatibility as in B/G_F. They therefore form a compatibility-preserving
copy of that fixed quotient inside D/G_G. We do not assert that this
copy is dense or a regular subforcing.

**Theorem 3.** Add the hypothesis

    A forces C/G_A is Knaster.                              (4)

If 0<e in F forces B/G_F non-Knaster, then the same e, viewed in G,
forces D/G_G non-Knaster.

**Proof.** After forcing with A, the inclusion F<=G is the inclusion
of the Cohen factor into (C/G_A)*Cohen. Both factors are independent:
the Cohen name is the fixed countable presentation. Reordering shows
that G/G_F is the fixed C/G_A evaluated after Cohen forcing. It is
Knaster by (4) and the ccc preservation fact in Section 1.

In the F-extension below e, choose a bad uncountable family in B/G_F.
Lemma 1 preserves its lack of an uncountable linked subfamily through
G/G_F. Equation (2), applied to the single elements and their pairwise
meets, makes that same family a bad family in D/G_G. This proves the
claim below every G-condition below e.

Thus, under the stated hypotheses, a good enlarged endpoint implies
that the smaller endpoint was already good. The converse has not been
proved: D/G_G has conditions outside the fixed copy of B/G_F.

## 3. Why Cohen genericity over the enlarged core is essential

Correctness alone does not imply the required genericity. Let At be
the countable atomic forcing whose atoms are finite subsets u of omega,
and force with Cohen_x times At. Define z=x XOR 1_u. Let B and C be
the complete algebras generated by x and z respectively, and let D be
the completion of the whole forcing. Each of B and C is Cohen.

The square with trivial A is correct. Given nonzero elements of B and
C, take finite cylinders below them, extend their strings to the same
length, and choose u to be exactly the coordinates where the strings
differ. The corresponding D-condition lies below both cylinders.
This verifies compatibility for arbitrary positive Boolean elements
by their Cohen dense presentations.

Nevertheless x is not Cohen over V[z]. The atomic generic u is one
ground finite set, and x=z XOR 1_u belongs to V[z]. Both individual
Cohen embeddings are complete because each fixed finite flip is a
homeomorphism of Cantor space. This example prevents replacing the
genericity hypothesis in Section 2 by finite compatibility alone.

## 4. Application to the actual terminal Hechler construction

Use the retained canonical setup. E is a countably completely generated
classically sweet algebra, A_* is its specified complete factor, and
Q=E/G_(A_*). For a coordinate set L define

    T_L = RO(A_* * product_FS over i in L of Q_i).

For m=1 or m=2 define S_L^m by following T_L with m consecutive full
Hechler steps. In every inclusion S_L^m<=S_L'^m, keep the same terminal
Hechler reals. Each full forcing is interpreted in its own preceding
coordinate model.

Let J subset J', let K be disjoint from J', and put

    A = S_J^m,          B = S_(J union K)^m,
    C = S_J'^m,         D = S_(J' union K)^m.                (5)

**Lemma 4.** The square (5) is correct.

**Proof.** Before the terminal steps, factor over T_J. The remaining
coordinates J'\J and K are independent factors of a fixed finite-support
product. This is a correct square. Following all four corners with a
full Hechler step preserves correctness. Apply this once or twice.
The precise published input is
[Brendle, Modern forcing techniques related to finite support iteration, Lemma 28](https://arxiv.org/pdf/2101.11494v2),
printed page 17. Its proof uses a ground Hechler reduction, extends its
stem to that of a condition at the other corner, and uses correctness
of the original square to realize the finitely many required bound
inequalities. The terminal real is unchanged by those embeddings.
The statement is also Lemma 2 of Shattered iterations.

Assume now |J|>omega_1. The retained one-step and two-step core theorems
give (4), in fact with precaliber omega_1. Their exact sources are

* [Wide repetition and Hechler successor cores](wide_repetition_and_hechler_successor_cores.md),
  SHA-256 `C017E590EC00A9525799F9F886B1349238C6C96E63735C064F34ED42E1C6288A`.
* [Ranked evaluations for two terminal Hechler steps](ranked_evaluations_two_hechler_quotients.md),
  SHA-256 `60DD4D5699A1619622ECE82FDB4F6069675B1AECF3E1BEFC20F9D544C6445E80`.

**Corollary 5.** For (5) with |J|>omega_1, suppose z is a B-name that
D forces full-support Cohen over V[G_C]. Any failure of Knasterness of B/<A,z>
persists as a failure of Knasterness of D/<C,z>, on the same positive
endpoint cone.

This concerns the actual algebras with their full terminal bounds.
Although their square is correct, their canonical-amalgam comparison
need not be regular. Lemma 2 supplies exactly the pair projections
needed here, without asserting such regularity.

## 5. Any failure is visible at width omega_2

**Theorem 6.** Fix m in {1,2}, |J|>omega_1, and countable K disjoint
from J. Let z be a name in S_(J union K)^m that is full-support Cohen
over S_J^m, chosen using the specified relative Cohen isomorphism.
Write F=<S_J^m,z>. If some 0<e in F forces

    S_(J union K)^m/G_F is non-Knaster,

there is J_0 subset J of size exactly omega_2 such that z is a name
in S_(J_0 union K)^m and, with F_0=<S_J_0^m,z>, e belongs to F_0 and
forces

    S_(J_0 union K)^m/G_(F_0) is non-Knaster.                (6)

**Proof.** Below e choose an F-name for a bad omega_1-family of
surviving ground elements of S_(J union K)^m. For each index choose
a countable deciding antichain and refine its members to the dense
rectangles a meet ||s subset z||, where a belongs to S_J^m.

There are at most omega_1 possible ground values of the family and
at most omega_1 such a's. Include a rectangular antichain representation
of e. Also include the countably many digit Boolean values of z as
elements of S_(J union K)^m. Every Boolean value of an S_L^m has
countable coordinate support. For m=2 this is
the rank-certified support capture in the second source of Section 4;
it includes the coefficients deciding the ordinal ranks of the nice
names. Consequently all these data are captured using at most omega_1
coordinates of J, in addition to the fixed K. Enlarge that set inside
J to J_0 of size omega_2.

The same rectangular antichains give F_0-names for the family; they
are still maximal because F_0 is a complete subalgebra of F. The real
z is Cohen over S_J_0^m by its genericity over S_J^m. Apply Lemma 4
and then Lemma 2 to the square with corners

    S_J_0^m, S_(J_0 union K)^m, S_J^m, S_(J union K)^m.

For every possible value b and every pairwise meet of such values,
the F-projection is exactly its F_0-projection. Thus the named family
has identical positivity and compatibility before and after F/F_0.
Positivity is already forced below e by F_0, since a condition forcing
the contrary would remain such a condition in F. If a condition of
F_0 below e forced an uncountable linked subfamily, ccc of F/F_0 would
preserve its size and the projection identities would preserve its
compatibility. This contradicts the bad-family assertion in F.
Therefore e forces (6).

The capture used only omega_1 many base coordinates. Padding to
omega_2 is deliberate: it retains the known good-core theorem and
allows Corollary 5 to apply. The smaller captured core need not have
a Knaster remainder.

Combined with the previous countable-extra-coordinate reduction,
Theorem 6 shows that the universal relative Cohen-endpoint assertion
for all wide cores is equivalent to its restriction to

    |J|=omega_2,       |K|<=omega,       m in {1,2}.          (7)

For that earlier reduction, a relative Cohen endpoint in any larger
S_I^m is captured in S_(J union K)^m with K countable. Its remaining
tail is Knaster by the retained core theorem. If the small quotient
were Knaster, composition would make the full quotient Knaster.
Conversely, the small quotient is a complete subforcing of the full
one. Hence a failure first reduces to countable K, and then to (7).

## 6. Consequence for the repair strategy

Increasing the number of repeated coordinates is not a general cure
for a bad relative Cohen quotient. Once the core is wide, Corollary 5
forbids that cure as long as the same endpoint remains Cohen over the
larger core. Absorbing the endpoint into the core changes this premise
and is a separate operation with its own capture requirements.

The next quotient test can be confined to (7). Neither (6) nor (7)
asserts that a bad endpoint exists. They also do not prove goodness
of those endpoints. The omega_1 parameter-base issue and preservation
through an unbounded construction remain separate requirements of
the full consistency repair.
