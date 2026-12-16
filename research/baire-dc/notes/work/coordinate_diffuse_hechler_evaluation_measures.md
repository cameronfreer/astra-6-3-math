# Coordinate-diffuse measures for selected Hechler evaluations

6 November 2026, local date. Author derivation. No independent review
or formal verification is claimed.

The finite-measure construction can control individual coordinate
atoms, not just initial cylinders. As a consequence, the same measure
can have the required gauge diffusion after every old injective
selection or permutation of coordinates. This addresses the unused
coordinate obstruction in
[continuous reader capture](continuous_reader_capture_and_gauge_obstruction.md).
It does not yet address arbitrary Borel functions of the first real.

Use ordinary Hechler conditions p=(s,f), with unrestricted finite
stems, and Body(p)={x:s subset x and x(k)>=f(k) for k>=|s|}.

## 1. Finite allocation with coordinate capacities

**Lemma 1.** Let p=(s,f), let D be dense open below p, and prescribe
positive rational capacities c_(k,j), for k,j in omega, such that

    inf_j c_(k,j)>0 for every k.                          (1)

Fix a positive rational mass m. Assume

    m<c_(k,s(k)) for k<|s|.                               (2)

Then there are finitely many q_i=(t_i,f_i) in D below p and positive
rational masses m_i summing to m such that

    sum{m_i:k<|t_i| and t_i(k)=j}<c_(k,j)                 (3)

for every k,j. One may require all t_i to have any prescribed minimum
length. The stems need not be pairwise incomparable.

Proof. Intersect D with the dense requirement that the stem have the
prescribed length, at least one. Let T be the countable set of stems
of conditions in this new D below p, and choose one such condition for
each t in T.

For a finite T_0 subset T, consider the finite linear program assigning
nonnegative masses w_t to its members, maximizing their sum, subject
to the weak versions of (3). Only the finitely many coordinate-value
cells occurring in T_0 matter. Its dual assigns nonnegative weights
y_(k,j) to those cells, with

    sum_{k<|t|} y_(k,t(k))>=1 for every t in T_0,

and minimizes sum c_(k,j)y_(k,j).

Suppose every such finite primal has maximum at most m. Finite linear
programming duality gives dual weights with cost at most m for each
finite T_0. Extend their unused coordinates by zero. Each coordinate
y_(k,j) lies in the compact interval [0,m/c_(k,j)]. The requirements
for an individual t involve finitely many coordinates, as does any
finite partial cost bound. Compactness of the countable product of
these intervals therefore gives a global nonnegative family y with

    sum_{k,j} c_(k,j)y_(k,j)<=m,
    sum_{k<|t|} y_(k,t(k))>=1 for every t in T.            (4)

Let R=sum_{k<|s|} y_(k,s(k)). If s is nonempty, (2) and the cost bound
give R<1; if s is empty, R=0. By (1) and (4), sum_j y_(k,j) is finite
for every k. Choose a Hechler bound g>=f such that, for k>=|s|,

    sum_{j>=g(k)} y_(k,j)
       <(1-R)2^(-(k-|s|+2)).                             (5)

Density gives a member of D below (s,g). Its stem t belongs to T.
Its old coordinates contribute R to the second sum in (4), and
its new coordinates contribute less than (1-R)/2 by (5). This
contradicts (4).

Thus some finite primal has maximum greater than m. Its rational
coefficients admit a rational feasible solution with mass greater
than m. Scale it to total mass m and remove zero masses. Scaling
makes every occupied capacity inequality strict. Choosing the fixed
D-condition for each of its stems proves the lemma. QED.

The dual compactness step can equivalently be read as a finite
intersection argument. Impose the covering inequalities for finitely
many terminals and the cost inequalities for finitely many cells.
The corresponding finite dual solution satisfies them all. The
infinite cost bound is the supremum of its finite partial sums.

## 2. Simultaneous refinement of finitely many leaves

Fix positive rational numbers c_k. A finite measure condition consists
of a finite indexed list ((p_i,m_i):i<r), where p_i=(s_i,f_i) are
Hechler conditions, m_i are positive rational numbers summing to 1,
and

    A_(k,j):=sum{m_i:k<|s_i| and s_i(k)=j}<c_k.            (6)

Only finitely many nonzero A_(k,j) occur. A refinement replaces each
old leaf by finitely many stronger Hechler conditions and splits its
mass exactly among them. The new list must satisfy (6). Repeated or
comparable stems are permitted; the list keeps its leaf labels.

**Lemma 2.** For every dense open D, refining every leaf into D is a
dense requirement on these finite measure conditions. The same holds
for requiring every stem length to be at least n.

Proof. For leaf i, allocate the following private coordinate budget:

    c^i_(k,j) = (m_i if k<|s_i| and s_i(k)=j, else 0)
                + (c_k-A_(k,j))/r.                      (7)

Every budget is positive rational. At each fixed k the infimum over
j is positive, since only finitely many j have nonzero A_(k,j), and
all of those values are strictly less than c_k. At coordinates fixed
by s_i, its budget is strictly greater than m_i. Lemma 1 therefore
refines leaf i into D, with total mass m_i and all its coordinate
loads strictly below (7).

For every k,j, sum_i c^i_(k,j)=c_k. Combining the finitely many
refinements gives load strictly below c_k, as required. Intersecting
D with the dense stem-length requirement gives the last assertion.
QED.

The private budgets are needed because different leaves can specify
the same value at a coordinate. Applying Lemma 1 independently with
the full global budgets would not prove (6).

## 3. The forcing-axiom measure

**Theorem 3.** Assume MA_(omega_1)(sigma-centered). Let A be a family
of at most omega_1 maximal Hechler antichains, p_0 a Hechler condition,
and b_k any sequence of positive rational numbers tending to zero.
There are a compact K subset Body(p_0), a probability mu supported
on K, and a finite constant C such that

    mu({x:x(k)=j})<=C b_k for every k,j,                  (8)

and every point of the full interpretation of K meets every selected
antichain in A.

Proof. Choose a positive rational C such that C b_k>1 for all
k<|stem(p_0)|. Use the finite measure forcing of Section 2 with
c_k=C b_k and with all leaves below p_0. The initial one-leaf
condition of mass 1 is valid. Conditions with the same indexed finite
list of stems and masses have a common extension: keep those data
and take the pointwise maximum of the corresponding bounds. The
coordinate loads do not change. There are countably many such types,
so the forcing is sigma-centered.

For each selected antichain, require every leaf to extend one of its
members. Lemma 2 makes this requirement dense. Include the countably
many stem-length requirements. The forcing axiom gives a filter G.

Choose a descending sequence u_n in G whose stems have length at
least n. Choose a witnessing parent map between consecutive finite
lists: every child strengthens its parent, and the children's masses
sum to that parent's mass. Their finite inverse system has a compact
space of branches and the consistent masses give a probability on
it. Along each branch the nested stems have lengths tending to
infinity, so their union is a real x. This branch-to-real map is
continuous. Its image K is compact, and pushing forward the branch
probability gives mu.

This construction does not assume that different leaf cylinders are
disjoint. At a level whose stems all have length greater than k,
the event x(k)=j is exactly the union of the abstract leaf events
whose stems have value j at k. Their masses sum to A_(k,j), proving
(8).

To verify requirements outside the chosen sequence, fix u in G and
let F_u be the finite union of the closed sets Body(p) over its
leaves. A common refinement of u and u_n has a descendant above
each u_n leaf because its mass is positive and is preserved. Thus
F_u meets every cylinder appearing in u_n. For x in K, choose its
branch cylinder at every level. The lengths tend to infinity, so
closedness gives x in F_u. When u meets an antichain requirement,
F_u is contained in the union of bodies of finitely many members
of that antichain. This proves the assertion for all of K.

These inclusions between compact and closed codes persist in outer
models. Finally (8) and b_k tending to zero imply that mu has no
atoms. QED.

**Corollary 4.** Under the same axiom, also prescribe at most omega_1
positive Hechler conditions P. There is an old nonatomic probability
nu and one finite C such that (8) holds for nu, every selected
antichain is met on a fixed Borel set of full measure, and

    nu(Body(p))>0 for every p in P.                        (9)

Proof. The ground bounding number is greater than omega_1. As in the
retained measure construction, partition P into countably many
classes, each with a common stronger condition r_j. Apply Theorem 3
below each r_j, obtaining mu_j and constant C_j. Give these measures
positive weights proportional to 2^(-j)/(1+C_j). The weights sum to
one after normalization, and sum_j w_j C_j is finite. The resulting
mixture has (8) with that sum as its constant, as well as (9) and all
the antichain requirements. If P is empty, use one arbitrary r_j.
QED.

## 4. Every injective coordinate selection at once

For an injection a:omega->omega put

    pi_a(x)(n)=x(a(n)).

**Theorem 5.** Assume the same preparation. Let G be a family of old
Hausdorff gauges whose decay rates are eventually bounded, and let
A and P be as in Corollary 4. There is a measure nu satisfying its
antichain and positivity conclusions such that, for every old
injection a and every h in G,

    (pi_a)_*nu annihilates every H^h-null set.             (10)

There is no cardinality restriction on the family of injections.

Proof. By the bounded-gauge construction in
[the gauge note](hausdorff_gauges_for_mixed_comparisons.md),
SHA-256 `C70E44756BC9531256957BAA5F94148A9A6723179D21FA346D1511C1E5C24A89`,
choose positive nonincreasing rational a_n with

    a_n<=2^(-n)h(2^(-n)) eventually for every h in G.

Use Corollary 4 with b_k=a_(k+1). For a length-n Baire cylinder
[v] in the selected coordinates, its preimage constrains n distinct
input coordinates. Choose the largest of these indices, k. Then
k>=n-1, so

    nu(pi_a^(-1)([v])) <= nu({x:x(k)=the specified value})
                        <=C a_(k+1)<=C a_n.              (11)

For n>=1, (11) and cylinder covers prove (10). The estimate works
whether or not a is increasing. Its choice did not enter the
construction of nu, so all old injections are covered at once.
QED.

## 5. Application to projected endpoint readers

Let D=RO(H_x*H_d^full*Cohen_e), A=RO(H_d^M), and let a be any fixed
old injection. Define the continuous reader

    c=Psi_(pi_a(x))(e)

using the prefix-code endpoint homeomorphisms of the retained
dimension-zero escape theorem. In the actual D-extension, pi_a(x)
is a Hechler real over M, so c is Cohen over M[d]. The finite-prefix
argument from that theorem gives full relative support.

**Corollary 6.** Under MA_(omega_1)(sigma-linked), the specified factor
F=<A,c> forces D/F to have precaliber omega_1.

Proof. Given a selected omega_1-sized Boolean diagram, include its
coordinate, rank, and positive compatibility requirements as in
Lemma 4 of
[the random comparison proof](random_comparisons_for_endpoint_tree_quotients.md),
SHA-256 `CBEB5554C5DFE872DA241D4C5F5807FAFBB35C8B8CB52BEF3C60571BF3A0B204`.
Apply Theorem 5, for example with the single gauge h(r)=r. All the
required antichains and positive witnesses are retained.

If x is nu-random, pi_a(x) is random for its pushforward measure:
the preimage of an old null Borel set has nu-measure zero. By (10)
this image measure annihilates dimension-zero sets. The random
compact-escape proof applies to pi_a(x) and d, even though the
full terminal forcing is over the larger model M[x]. Indeed its
proof only uses that the point avoids the old analytic null sets
and that d is full Hechler over a model containing that point.
It follows that c is Cohen over M[d] in the comparison.

The rest of the retained proof is unchanged: the comparison algebra
has strong caliber, the Cohen conclusion supplies the complete
homomorphism from F, and projection of a common comparison bound
gives the positive F-condition forcing an uncountable centered
subfamily. This proves precaliber for D/F. QED.

The same nu gives the required genericity conclusion simultaneously
for every old injective coordinate selection, although the quotient
argument is applied to each specified F separately. The construction
thus avoids the unused-coordinate problem exhibited by a measure
whose even projection is constant.

## 6. The whole quotient in the original two-Hechler algebra

**Corollary 7.** Let B=RO(H_b*H_d^full) in the prepared ground model.
Split b into x and kappa, a ground H times H generic pair. Let e be
the normalized fresh-branch trace along kappa over
B_0=RO(H_x*H_d^full), and D=<B_0,e>. For any old injection a, set

    c=Psi_(pi_a(x))(e),    F=<RO(H_d^M),c>.

Then F forces B/F to have precaliber omega_1.

Proof. The specified D is isomorphic over B_0 to B_0*Cohen_e. Thus
Corollary 6 gives precaliber for D/F. The proof that D forces B/D
to have precaliber is independent of which subsequent reader of
(x,d,e) defines F. Sections 6 and 7 of the pinned random comparison
proof apply verbatim with x as their first coordinate.

Explicitly, in W=M[x], ccc covering, b^M>omega_1, and
cov(meager)^W=c^M>omega_1 give the cone forcing axiom for finite
splitting systems of the fixed old poset H^M. The remaining kappa
forcing is precisely that old poset. Its finite powers are ccc,
and it adds a new real. The retained fresh-branch quotient theorem
therefore gives precaliber for the quotient after removing d and
its kappa-trace. Normalization leaves its generated algebra D
unchanged. This is the actual B/D.

Finally B/F factors as (D/F)*(B/D), and a two-step iteration of
precaliber-omega_1 forcings has precaliber omega_1. QED.

This closes the remaining factor for the displayed construction.
No arbitrary-reader or global closure theorem follows from
coordinate selections alone.
