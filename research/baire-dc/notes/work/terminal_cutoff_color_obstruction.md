# Finite readings of raw terminal cutoffs cannot specialize a Suslin tree

17 October 2026. Author-complete proof awaiting independent review.
This note rules out a proposed specializing map inside the actual
full-Hechler iteration. It does not prove that every mixed Cohen
quotient preserves Suslin trees.

## The actual cutoff names and finite feasibility

Let P_omega1 be the finite-support iteration of full ordinary Hechler
forcing, with canonical reals d_gamma, and put

    B=RO(P_omega1*H_b^full).

Fix a countable delta, A=RO(P_delta), and its complete old-terminal
envelope T=T_delta=RO(P_delta*H_b^old) inside B. A complete single-Cohen
algebra C is contained in T. We retain the reviewed theorem that
C forces T/G_C sigma-linked.

For gamma>=delta define the total B-name

    N_gamma=min {N: for every n>=N, d_gamma(n)<=b(n)}.       (1)

Totality follows from full terminal domination. These are cutoffs
comparing the earlier real with b. They are not cutoffs comparing
two preterminal coordinates.

**Finite feasibility lemma.** If F is a finite set of distinct
coordinates in [delta,omega1) and k_gamma is a natural number for
each gamma in F, then

    pi_T(||N_gamma=k_gamma for every gamma in F||)=1.      (2)

To prove this, start with any positive old-terminal condition and
refine it to a normalized condition (a,u,g) whose terminal stem has
length L>=max {k_gamma:gamma in F}. The earlier coefficient a is
in A, and g is an A-name. At each gamma in F insert the Hechler
condition with zero bound and the following stem v_gamma of length L:

    v_gamma(k_gamma-1)=u(k_gamma-1)+1 if k_gamma>0;
    v_gamma(n)=0 at every other n<L.

These finitely many stems are legitimate in iteration order. Their
zero bounds impose no extra requirements, and the earlier old
coefficient has support below delta. Define an earlier name

    h_gamma(n)=0 for n<k_gamma,
    h_gamma(n)=d_gamma(n) for n>=k_gamma.

Keep the terminal stem u and use terminal bound
max(g,h_gamma:gamma in F). This is a common extension of the old
test and the finite preterminal condition. It forces b>=d_gamma
from k_gamma onward. If k_gamma>0, the prescribed entry at
k_gamma-1 witnesses failure before that cutoff. Hence it forces
N_gamma=k_gamma. Every old test meets the event, proving (2).

The same conclusion holds for any finite T-name assignment of
distinct tail coordinates and natural values. Refine the old test
first to decide that finite assignment, then use the construction
above. Repeated coordinates are allowed if their assigned values
agree.

In particular, for every finite set F of tail coordinates,

    pi_T(||N_gamma=0 for all gamma in F||)=1.              (3)

This is joint feasibility over every positive old event. It is
stronger than positivity of each separate cutoff event.

## The finite-pattern reading theorem

For precision, now work in W=V[G_T]. Write R for the completed
quotient B/G_T and Gamma=[delta,omega1). Put

    Q=Fn(Gamma,omega),

ordered by extension of finite functions. For a in Q let

    v_a=||N_gamma=a(gamma) for gamma in dom(a)||_R.

The finite feasibility lemma says every v_a is positive. Consistent
patterns have meet v_(a union a'), and inconsistent patterns have
zero meet. No completeness or regularity of this interpretation of
Q into R is asserted or used.

Let S in W be a tree of size omega1 with no uncountable antichain.
Suppose chi is an R-name for a map S->omega. A finite-pattern reading
of chi is an indexed family (A_(t,k):t in S,k<omega) belonging to W,
whose entries are subsets of Q and which satisfies:

    a in A_(t,k) implies v_a forces chi(t)=k;             (4)
    R forces some a in union_k A_(t,k) occurs
    in the actual cutoff tuple, for every t in S.        (5)

Here occurrence means a subset of (N_gamma:gamma in Gamma).
Equivalently, the join of the v_a in (5) is 1_R for each t.
These are explicit hypotheses on old finite decision rules. They
permit the rules for different nodes to use unboundedly many
different markers.

**Theorem.** If chi has such a reading, R cannot force chi to be a
specializing map of S.

First, for each t the union of A_(t,k) over k is predense in Q.
Given p in Q, its value v_p is positive. By (5), it meets some
v_a with a in that union. Thus p and a are consistent. Their union
is a condition extending p and a. Thus the set of extensions of the
listed patterns is dense in Q.

If two listed patterns for the same node have different labels,
they are incompatible in Q. Otherwise their finite union would
have positive R-value and (4) would force two different values
for chi(t). Similarly, if R forced chi to specialize S, listed
patterns of the same color at distinct comparable nodes would be
incompatible in Q.

Consequently a Q-generic filter determines a unique color for every
node, by the dense sets just established, and these colors specialize
S. But Q is Knaster, by the finite-support Delta-system argument.
Its product with the ccc tree S is ccc, so Q preserves the absence
of uncountable antichains in S. A specializing function into omega
would give an uncountable antichain as one color class. This is a
contradiction and proves the theorem.

In particular the theorem applies to a C-name Suslin tree S. It
still has no uncountable antichain in W because T/G_C is Knaster.
Thus the actual quotient cannot specialize that tree by an old
finite-pattern reading of its raw terminal cutoffs.

## Continuous codes and the old-profile argument

The reading theorem covers partial continuous decoders, including
those whose domain omits zero, under the following precise code
convention. The old model W supplies finite decision rules on the
cutoff inputs. These rules are sound on the decoder's interpreted
domain in the outer model; the actual inputs are forced to belong
to that domain; and continuity provides a listed finite rule at
each such input. The rules then satisfy (4)-(5).

For example a code for an open partial map to omega can be given
directly by its labeled finite cylinders. More general domain codes
may be used if the same soundness and coverage statements hold
after interpreting the codes on new reals. A literal old set of
reals and an old function on that set are not being evaluated at
a new real. Arbitrary Borel readings do not automatically satisfy
(4)-(5).

There is also a stronger finite-constraint statement when one old
profile h:Gamma->omega supplies readings at every relevant node.
Suppose W contains families (a_t:t in S) and (k_t:t in S), where
each a_t is a finite pattern contained in h and each k_t is an
integer, such that

    v_(a_t) forces chi(t)=k_t.                           (6)

Then any forced finite constraint with parameters in W on the
actual chi values already holds for the old values k_t. For a
finite tuple of nodes, the union of their patterns is consistent,
so its R-value is positive. It forces all the chi values to be
the corresponding k_t. Therefore it contradicts any old violation
of the purported constraint. This proves the assertion.

In particular, if R forced chi proper on comparable nodes, the
function t maps to k_t in W would already specialize S. This also
is impossible. Continuity at zero with sound finite rules supplies
(6) using h identically zero and the decoder's zero evaluations.
The same proof works at any common old profile. It requires no
uniform finite neighborhood or common countable marker set.

This explains exactly what the earlier zero-evaluation proof uses.
The finite-pattern reading theorem is stronger: it requires neither
a common profile nor inclusion of zero in every decoder domain.

## A stopping-time boundary and failure of regularity

For this boundary example fix a sequence (gamma_j:j<omega) in the
original ground model V of distinct tail coordinates. In particular
the sequence does not depend on b, and the finite maximum F below
is a legitimate preterminal name. B forces the sequence
(N_(gamma_j):j<omega) to be unbounded in omega.

For a proof, fix an integer K and any normalized B-condition. Extend
its terminal stem through K, deciding its value b(K), and retain a
finite-support preterminal representative. Choose gamma_j absent
from that finite explicit support. Insert a stem at gamma_j whose
K-th entry exceeds the decided b(K), with zero bound. Strengthening
an earlier prefix leaves every later retained bound name valid;
retained stems impose no comparison against their own bound values.
The resulting condition forces N_(gamma_j)>K. This is dense for
every K, proving the assertion.

Consequently the partial decoder

    tau(x)=min {j:x(j)>0}

is defined on these actual cutoff inputs. Its open domain omits zero,
and it has no continuous extension there: after any finite zero
prefix, placing the first positive entry arbitrarily late makes
tau arbitrarily large. Thus continuity at zero cannot be inferred
from totality on the actual generic inputs.

This is not an escape from the reading theorem. The finite rules
that set the first j entries to zero and the j-th entry to a positive
integer read tau=j. They are sound and cover every actual input.
Hence a family of such stopping-time decoders cannot specialize S.
The constant-one profile also gives the shorter old-profile proof.

Finite-pattern feasibility does not imply that the cutoff tuple is
Cohen generic over W. Define the preterminal name

    F(n)=max {d_(gamma_j)(n):j<=n}.

Full terminal domination supplies M with b(n)>=F(n) for n>=M.
For j>=M this gives N_(gamma_j)<=j. Thus R forces the sequence of
these cutoffs eventually bounded by j. The Cohen forcing Q instead
forces its values at these distinct coordinates to exceed j
infinitely often, by fresh-coordinate density. This proves that
the finite-pattern interpretation is not regular. The reading
theorem uses only positivity, consistency, and the nodewise covering
condition (5), so it does not make this invalid inference.

## The raw cutoffs do not generate a dense presentation of B

There is also an actual algebraic obstruction to representing all
names by the raw cutoffs. Let E be the complete subalgebra of B
generated by T and all Boolean values of the N_eta. Put

    e=||b(0)>=1|| in T,

and fix gamma>=delta. At coordinate gamma exchange the values 0
and 1 of d_gamma(0), leaving every other entry and every other value
unchanged. This induces a Boolean automorphism of the Hechler stage.
For example, on the dense presentation whose stems decide the first
digit, exchange its 0 and 1 cones and identify their tail forcings;
fix the other first-digit cones. Equivalently use the coordinate
permutation automorphism of the cofinite-set presentation.

The retained symmetry argument in `hechler_symmetry_cross_stage.md`,
Section 1, lifts this automorphism through later full Hechler stages
by transporting bound names. It leaves every later canonical real
fixed, since their finite stems are unchanged. The coherent lifts
act at finite-support limits and at the final full Hechler stage.
Call the resulting automorphism sigma. It fixes A and b, hence T.
It fixes every d_eta except the selected entry of d_gamma.

On e the two exchanged digit values are both at most b(0).
Therefore the truth of d_gamma(0)<=b(0) is unchanged, and every
comparison at a positive integer is unchanged. Thus sigma fixes
N_gamma on e, and all other N_eta are fixed outright. The
restriction of sigma to B below e fixes E below e pointwise.

The positive values

    x_0=e meet ||d_gamma(0)=0||,
    x_1=e meet ||d_gamma(0)=1||

are exchanged by sigma and are disjoint. If a nonzero y in E lay
below x_0, then y<=e and sigma(y)=y would also lie below x_1,
a contradiction. Hence no nonzero E-value lies below x_0.
In particular E is proper below e and is not order-dense in B.
This conclusion concerns the complete algebra of all the raw
cutoffs, so it also applies to its finite-pattern presentation.

The remaining escape is narrower than merely using a partial domain.
A proposed specializing map read from the raw cutoffs would have
to lack sound old finite decision lists covering every node as in
(4)-(5). No proof here supplies such lists for arbitrary Borel
functions of the cutoff tuple. Arbitrary earlier names cannot even
be assumed to belong to E, by the automorphism obstruction above.
No actual specializing map outside the stated hypotheses is
constructed.

The related exact-projection sequence with vanishing infinite meet
is recorded separately in `projection_coherent_terminal_sequence.md`.
It expresses the same distinction between all finite cutoff
requirements being feasible and their infinite conjunction failing.
