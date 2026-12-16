# Evaluation measures for arbitrary dominating Hechler names

6 November 2026, local date. Author derivation. No independent review
or formal verification is claimed.

The finite-block restriction can be removed from the parameter of the
prefix-coded endpoint construction. The measure theorem below applies
to every ordinary Hechler name forced to dominate the ground model.
It does not identify an arbitrary mixed Cohen reader with an endpoint
reader of this form, so the general mixed quotient and consistency
repair remain open.

## 1. Local lower bounds from the tail minimum

Write H for ordinary Hechler forcing, x for its generic real, and

    u(k)=min{x(i):i>=k}.

Let dot y be an H-name forced to dominate every ground-model function.
We use the following localization.

**Lemma 1.** Densely in H there are conditions p_0, an integer N, and
ground nondecreasing unbounded functions z_0,z_1 such that

    p_0 forces y(n)>=z_0(u(z_1(n))) for every n>=N.       (1)

This uses the tail minimum u, not the unrestricted x in the right
side. The analogous representation with x need not hold.

Proof. By [Palumbo, Theorem 4](https://arxiv.org/pdf/1201.2932), the
specified u is nondecreasing Hechler generic and M[x]=M[u][c] for a
countable Cohen remainder. Apply Lemma 3 of
[the countable-forcing lower-bound note](terminal_domination_transfer_and_cohen_reduction.md),
SHA-256 `DC93837E1583645ABC98855A04992D8FD0136A395DF46B84B841F33FA1E8FE9F`.
For precision, start with any positive ordinary H-condition p and
work in a generic extension containing it. In the factored extension,
restrict the Cohen remainder below the interpretation of p. The
countable-forcing lemma gives a dense set of remainder conditions
forcing y above an M-dominating real v in M[u]. Choose one in the
actual remainder generic. Palumbo's Theorem 3, applied inside M[u],
gives old nondecreasing unbounded z_0,z_1 with z_0 composed with u
composed with z_1 eventually below v. Thus the actual y satisfies (1)
for these old functions and some integer N. The forcing truth lemma
gives an ordinary H-condition p_0<=p forcing that inequality with
these fixed parameters. Since p was arbitrary, this proves density.
No uniform choice of v or of z_0,z_1 across all cones is asserted. QED.

Fix one such p_0=(s_0,f_0) for Sections 2 through 5. For each stem s
legal over p_0 choose N_s>=N so that z_1(n)>=|s| for n>=N_s.

**Consequence.** Given any old h in omega^omega and any (s,f)<=p_0,
one can increase f without changing s so as to force

    y(n)>=h(n) for every n>=N_s.                       (2)

To see this, choose a_n with z_0(a_n)>=h(n). At input coordinate i
put the new bound above every a_n with n>=N_s and z_1(n)<=i. This is
a finite maximum since z_1 tends to infinity. Every coordinate in
the tail starting at z_1(n) is then at least a_n, and (1) proves (2).
The bound may also be increased above any previously prescribed bound.

## 2. Countable compact sets of boundary values

Let omega_bar=omega union {infinity} be the one-point compactification
of the discrete naturals, and let Z=(omega_bar)^omega. Regard an
ordinary real as a point of Z.

For p<=p_0, let L_p be the closed possible-value support of dot y in Z:
remove every clopen U for which p forces y not in U. This is a nonempty
compact set. Otherwise finitely many impossible clopens would cover
Z, contradicting positivity of p. Strengthening p shrinks L_p.
Moreover, for a clopen U, L_p subset U implies p forces y in U:
otherwise a positive q<=p forces y outside U, and its nonempty
support L_q would be contained in L_p minus U.

For every legal stem s put

    K_s=intersection{L_(s,f):f>=f_0}.                    (3)

The intersection has the finite intersection property, using maximum
bounds, so K_s is nonempty compact. For every clopen U subset Z,

    K_s subset U iff some (s,f)<=p_0 forces y in U.       (4)

Indeed, compactness reduces the forward direction to finitely many
supports L_(s,f). Their maximum bound has support inside U and hence
forces U. Conversely, any such support contains K_s. In (4) the bound
can also be required to extend any specified bound with stem s.

By (2), for n>=N_s and every integer j some pure bound forces y(n)>=j.
Intersecting these constraints gives

    K_s subset (omega_bar)^(N_s) times {infinity}^tail.   (5)

Consequently K_s is countable. Its points have only finitely many
finite coordinates. The sets K_s depend on stems, not on the bounds
carried by the conditions in the construction below.

For later use, if p forces y in a closed subset C of Z, then L_p
is contained in C. This follows by applying the definition to the
clopen basis of Z minus C.

## 3. Weighted sums cannot lose their lower bounds at K_s

Let w=(w_(n,j)) be nonnegative with sum_j w_(n,j)<infinity for each n.
Extend each row by w_(n,infinity)=0 and set

    W_w(v)=sum_n w_(n,v(n)),  v in Z.

Each individual coordinate function is continuous on omega_bar.
On K_s the sum is finite, by (5).

**Lemma 2.** If p=(s,f)<=p_0 forces W_w(y)>=a, then

    W_w(v)>=a for every v in K_s.                       (6)

Proof. Given epsilon>0, choose h(n) so large that
w_(n,j)<epsilon 2^(-(n-N_s+1)) whenever n>=N_s and j>=h(n).
Use (2) to strengthen p purely and force its tail sum below epsilon.
That condition forces the sum on n<N_s to be at least a-epsilon.
The latter finite sum is continuous on Z. Its closed superlevel set
therefore contains the condition's support and hence K_s. Letting
epsilon decrease to zero proves (6). QED.

The uniform cutoff in (2) is essential here. A pointwise limit of
possible values can otherwise lose the mass of an infinite sum.

## 4. Allocation using boundary values

**Lemma 3.** Assign positive rational capacities c_(n,j), with
inf_j c_(n,j)>0 for every n. Fix p=(s,f)<=p_0, v in K_s, and a positive
rational m such that

    m<c_(n,v(n)) whenever v(n) is finite.               (7)

For any dense open D below p there are finitely many q_i=(t_i,f_i)
in D below p, points v_i in K_(t_i), and positive rational masses m_i
summing to m, such that

    sum{m_i:v_i(n)=j}<c_(n,j) for all n,j.              (8)

Proof. Eligible pairs (t,v') consist of a stem of some D-condition
below p and a point v' in K_t. There are countably many such pairs,
and each determines only finitely many finite output cells by (5).
Choose one D-condition with each eligible stem.

Use the finite allocation programs and their dual compactness
argument from
[coordinate-diffuse measures, Lemma 1](coordinate_diffuse_hechler_evaluation_measures.md),
SHA-256 `2457B8B62AF3484E5135E29F5522C2264F7203645512C9F84B13912C3FB58B45`.
If no finite allocation has mass greater than m, it gives weights
w_(n,j)>=0 of total cost sum c_(n,j)w_(n,j)<=m such that

    W_w(v')>=1 for every eligible (t,v').               (9)

Here each finite program uses only the finitely many cells of its
selected boundary points. Its dual solution extends by zero to an
element of the compact product of intervals [0,m/c_(n,j)]. The
constraint for each eligible pair is closed because it has finite
support. The cost bound is the intersection of its finite partial-sum
bounds. Finite-dimensional duality therefore gives the finite
intersection property, and product compactness gives the stated w.

If an eligible point has no finite coordinates, allocation is already
unbounded and the desired conclusion is immediate; thus there is no
exception caused by an empty column in the finite programs. The
positive lower capacity bound makes every row of w summable.

For each eligible t, the finite sum on n<N_t is continuous and at
least one on K_t by (9). Given epsilon>0, choose a clopen neighborhood
U_t of K_t on which that sum exceeds 1-epsilon. By (4), choose a pure
strengthening q_t of the selected D-condition forcing y in U_t.

The q_t are predense below p. Any r<=p has a D-extension with an
eligible stem t; this extension is compatible with q_t because their
stems agree. Therefore p forces W_w(y)>1-epsilon. For all rational
epsilon>0 this gives p forcing W_w(y)>=1. Lemma 2 implies W_w(v)>=1.

But v has finitely many finite coordinates. Condition (7) implies

    sum_(n,j) c_(n,j)w_(n,j)
       >=sum_{n:v(n) finite} c_(n,v(n))w_(n,v(n))
       >m W_w(v)>=m,

where strictness follows since W_w(v)>=1. This contradicts the cost
bound. Thus a finite allocation above m exists. Scale down and use
the density of rational points in the finite mass simplex to obtain
positive rational masses summing exactly to m with all inequalities
strict. QED.

## 5. Measures for the named real

**Theorem 4, local form.** Assume MA_(omega_1)(sigma-centered). Fix
positive rational b_n tending to zero, at most omega_1 maximal
Hechler antichains A, and p_0 satisfying (1). There are an old compact
K subset Body(p_0), a probability mu on K, a continuous Y:K->omega^omega,
and a finite C with the following properties:

- every point of K meets every antichain in A;
- Y is the evaluation of dot y by the specified digit antichains;
- for every n,j, mu({x:Y(x)(n)=j})<=C b_n.

Include fixed countable maximal antichains deciding all digits of
dot y in A. The construction may also be required to meet any other
specified countable family of dense sets.

Proof. Choose v_0 in K_(s_0). It has finitely many finite coordinates,
so choose rational C such that C b_n>1 at each such coordinate.

A finite measure condition is an indexed list ((p_i,v_i,m_i):i<r).
Here p_i=(s_i,f_i)<=p_0, v_i in K_(s_i), the m_i are positive rational
numbers summing to one, and every finite output cell has load

    A_(n,j):=sum{m_i:v_i(n)=j}<C b_n.                  (10)

The initial list is (p_0,v_0,1). A refinement replaces each leaf by
finitely many stronger Hechler conditions and preserves its total
mass. Its new boundary points may be any points of the corresponding
K_t satisfying (10).

To refine r leaves through a dense set, assign leaf i the private
capacities

    c^i_(n,j)=(m_i if v_i(n)=j, else 0)
                 +(C b_n-A_(n,j))/r.                 (11)

The infimum over j is positive at each n, since the old finite list
has only finitely many occupied values. At every finite coordinate
of v_i the private capacity exceeds m_i. Lemma 3 applies, and the
private capacities sum to C b_n. Hence the combined refinement
satisfies (10).

Conditions with the same indexed stems, boundary points, and masses
have a common extension by maximum bounds. There are countably many
such types by (5). The forcing is sigma-centered. Apply the axiom to
the antichain requirements, increasing input-stem lengths, and the
dense sets deciding the first n digits of dot y.

Take a descending sequence from the filter which successively meets
these countably many length and digit-decision requirements. Its
finite parent maps and weights define a probability on a compact
branch space. The union of the nested input stems is a continuous
map into Baire space; let K and mu be its compact image and pushforward.
The closed-body argument from the pinned coordinate proof puts all
of K in every selected antichain's union of bodies, including for
requirements outside this descending sequence.

At a level where every leaf decides y(n), a leaf forcing value j
has K_(s_i) subset {v:v(n)=j}. Thus its selected v_i also has that
value. The mass of the evaluated digit j is exactly the corresponding
sum in (10), proving the bound.

The evaluation is well-defined as a function of the input x. Two
Hechler conditions whose bodies contain x are compatible and cannot
decide different values for the same digit. At each digit the finite
closed cover of K by the deciding leaf bodies yields disjoint closed
value fibers. These are clopen in K, proving continuity of Y. QED.

**Theorem 5, global form.** Under the same axiom, let dot y be any
ordinary Hechler name forced to dominate M. Prescribe b_n as above,
at most omega_1 antichains A, and at most omega_1 positive Hechler
conditions P. There is an old nonatomic Borel probability nu on the
input space, and its named-real evaluation has law lambda, such that

    lambda({v:v(n)=j})<=C b_n for all n,j,              (12)

every selected antichain is met on a fixed Borel set of full measure,
and nu(Body(p))>0 for every p in P. The evaluation is continuous on
each member of a countable family of old compact sets supporting nu.

Proof. Use b^M>omega_1 to partition P into countably many classes,
each with an old common stronger condition r_l. By Lemma 1 choose
p_l<=r_l with a representation (1), and apply Theorem 4 on that cone.
Use the same fixed digit antichains for y on all cones. Their evaluations
agree on overlaps, so they give one Borel evaluation map on the union
of the compact supports. Extend it arbitrarily outside that union.

Mix the probabilities with positive weights proportional to
2^(-l)/(1+C_l). This gives a finite constant in (12), all the selected
antichains, and positive mass to each p in P. If P is empty, use one
arbitrary r_l. The output law has no atoms by (12), hence neither does
the input law. QED.

For a family of old gauges with bounded decay rates, choose
b_n=a_(n+1), where a_k is the sequence from the gauge comparison
theorem. A length-k output cylinder has probability at most C a_k,
so lambda annihilates all null sets for every such gauge. In particular
it can be made to annihilate all dimension-zero sets. If x is nu-random,
its Borel evaluation Y(x) is lambda-random over M.

## 6. Endpoint quotients for an arbitrary dominating parameter

Work under MA_(omega_1)(sigma-linked). Use the actual two-Hechler
algebra B=RO(H_b*H_d^full), split b into x and kappa, and let e be the
normalized fresh-branch Cohen generator over B_0=RO(H_x*H_d^full).
Thus D=<B_0,e> has the presentation H_x*H_d^full*Cohen_e. Let dot y
be any H_x-name forced to dominate M. Put

    c=Psi_y(e),    F=<RO(H_d^M),c>,                    (13)

where Psi_y abbreviates Psi_(f_y), with f_y(n)=code(y restricted to
n+1). This is the prefix-coded endpoint homeomorphism from
[the escape proof](dimension_zero_escape_for_terminal_hechler.md),
SHA-256 `9F518CF786D469940D53AFC2272365B06862AD2C582AF47DD1A3411D6C98EA28`.
The quotient transfer below uses
[the random comparison proof](random_comparisons_for_endpoint_tree_quotients.md),
SHA-256 `CBEB5554C5DFE872DA241D4C5F5807FAFBB35C8B8CB52BEF3C60571BF3A0B204`.

**Theorem 6.** F is a relative Cohen factor over the old terminal
Hechler algebra, and F forces the actual B/F to have precaliber omega_1.

The raw c need not have full relative support. The theorem concerns
its generated algebra F; an A-relative normalization of its Cohen
generator does not change that algebra or the quotient.

Proof. In the actual extension, y dominates M. The compact-escape
and endpoint-capture theorems give that c is Cohen over M[d]. Thus the
map from E=RO(H_d^M*Cohen) determined by (d,c) is a complete Boolean
homomorphism j_0 onto F. Its kernel is principal; write a for the
complement of its join, so E restricted to a is isomorphic to F.
The restriction of j_0 to the old terminal algebra A is injective,
so the projection of a to A is one. After forcing with A, its
interpretation is therefore a nonzero element of the Cohen algebra.
The interval below a nonzero element of that algebra is again a
Cohen algebra. Thus F is a relative Cohen extension over A.

For an arbitrary named omega_1-family of quotient conditions, form
the selected Boolean diagram used in the pinned random comparison
proof. Add the digit antichains of dot y and the finite computations
of Psi from those digits and e. Apply Theorem 5 with b_n=2^(-n-1).
It retains every required first-stage antichain and positive witness.
The evaluated y is random for a law annihilating dimension-zero sets.
Random compact escape, with terminal forcing full over M[x], therefore
makes the evaluated c Cohen over M[d]. This use does not require
M[x]=M[Y(x)]. The compact-escape proof supplies old analytic null sets
containing every possible captured parameter; Y(x) avoids them by
randomness. The terminal forcing can be full over any larger
preterminal model containing that parameter.

There is one additional support check when a is not one. In E choose
countably many standard rectangles (q_n,s_n) whose join is the Boolean
complement of a. This is possible because the rectangles are dense
and E is ccc.
Their images under j_0 are zero. Include the old terminal conditions,
the c-prefix values, and these zero-meet identities in the selected
diagram. The Boolean map phi to the comparison algebra preserves
them, so the complete homomorphism j from E supplied by the comparison
generic satisfies j(q_n,s_n)=0 for every n. Completeness gives
j(not a)=0. Thus j factors through j_0 to a complete homomorphism
from the actual F into the comparison algebra.

Represent the selected F-elements by countable joins of such
rectangles as well. This makes the factored homomorphism agree with
phi on the selected diagram. The strong-caliber and upper-projection
argument of the pinned random comparison theorem now proves that
F forces D/F precaliber omega_1. It allows the comparison homomorphism
to have an additional kernel, exactly as in that proof.

Finally the retained fresh-branch quotient theorem gives D forcing
B/D precaliber, independently of dot y. Factor B/F through D/F and
compose the two precaliber forcings. This proves the claim for the
whole actual quotient. QED.

## 7. Remaining scope

Theorem 6 permits an arbitrary dominating name for the first parameter,
including names without a finite-block reading. The output still has
the specific form Psi_y(e) with the separate relative Cohen input e.
No theorem here reduces an arbitrary mixed Cohen factor to this form.
The global closure required for the consistency repair is also still
unproved.
