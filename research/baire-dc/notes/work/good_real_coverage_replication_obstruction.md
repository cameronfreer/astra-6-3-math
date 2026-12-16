# Local good representations and the obstruction from repeated copies

18 October 2026. Author-complete; submitted for independent review.

Fix Q to be Knaster or sigma-centered. All algebras and embeddings are
specified ground-model complete algebras and complete embeddings.
Goodness of E in D means E forces D/G_E has Q. A Cohen name over A
has full support when its bits give the specified complete copy
E_c=<A,c>=A*Cohen. As in the definability reduction, R_A(D) is the set
of values of all good full-support Cohen names over A in a D-extension.
Use canonical nice names to make this a ground-indexed set of names.

The results below show that the missing coverage hypothesis is not
weaker than universal relative Cohen goodness in the retained
designated-prefix saturation. Its repeated independent copies amplify
any nongood endpoint into a nonmeager set of values without good
representations, below a positive condition of the parameter base.
This is a conditional obstruction, not a construction of a bad endpoint
in the actual pure-Hechler algebra.

## A good representation forces local goodness for any other name

Let A<=D, where D is complete ccc. Let d be a good full-support Cohen
name over A. Let c be any name for a binary real, and put E_c=<A,c>.
In this paragraph c need not be forced Cohen. Suppose b>0 and

    b forces c=d.

Then

    E_c[b] restricted to b = E_d[b] restricted to b               (1)

as specified complete subalgebras of D restricted to b. Indeed,
intersection with b is a complete Boolean homomorphism into D|b.
The two images are the complete closures of the same images of A
and of the bit values. The equality of those bit values follows
from b forcing equality of the reals.

The one-Boolean-adjunction lemma in the definability reduction says
that E_d[b] is good. Its branch on b is therefore good in D|b.
By (1) the same holds for E_c[b]|b. This algebra is canonically
isomorphic to E_c restricted to pi_Ec(b), using u -> u meet b.
Consequently

    pi_Ec(b) forces: the cone of D/G_Ec below [b] has Q.          (2)

Here [b] denotes the quotient condition, which is positive whenever
pi_Ec(b) belongs to the E_c-generic filter. Formula (2) is the exact
local conclusion. It does not assert goodness of E_c on the rest
of its quotient.

## The largest local good region

For any E<=D define L_E to consist of 0 and all b>0 satisfying

    pi_E(b) forces (D/G_E) restricted to [b] has Q.

Put k_E=join L_E in D. Then k_E itself belongs to L_E, and the
complement v_E=not k_E satisfies, if positive,

    pi_E(v_E) forces (D/G_E)|[v_E] is nowhere Q.                 (3)

Nowhere Q means that no positive cone has Q. This is stronger than
merely saying the whole quotient fails Q.

To prove the assertions, L_E is downward closed, and its positive
part is dense below k_E. Choose a maximal antichain from it with
join k_E. It is countable because D is ccc. In the E-extension its
surviving members form a countable maximal antichain below [k_E],
and each associated cone has Q. A countable lottery sum of Q
forcings has Q. For Knaster, an uncountable family has an uncountable
part in one summand. For sigma-centeredness, take the union of the
countably many centered covers. This proves k_E in L_E.

If an E-condition forced a positive Q cone below [v_E], strengthen
it to decide a representative of that quotient condition from the
ground set D. Intersect this representative with v_E and with the
deciding E-condition. The result is a positive member of L_E below
v_E, a contradiction. This proves (3), with its full forcing
quantifiers. In particular

    E is good in D if and only if k_E=1.                         (4)

Thus every nongood endpoint, even one whose quotient has some good
cones, has a positive Boolean condition v_E satisfying (3).

## An exact criterion for the value of a full-support Cohen name

Assume that at least one good full-support Cohen name z over A
exists. For every full-support Cohen name c over A,

    ||c belongs to R_A(D)||_D = k_Ec.                            (5)

The forward inequality follows from (2). The Boolean value of
membership in R_A(D) is the join, over all good names d, of
||c=d||. Each nonzero equality value belongs to L_Ec.

For the reverse inequality, fix b>0 in L_Ec and identify
E_c=A*Cohen. Densely below pi_Ec(b), choose a standard product
condition a meet [s]_c, where a>0 belongs to A, s is a nonempty
finite binary string, and

    a meet [s]_c <= pi_Ec(b).

Let b'=b meet a meet [s]_c. Its E_c-projection is exactly
a meet [s]_c. It is positive and still belongs to L_Ec. Form the
complete subalgebra K of D with its two branches

    K|b'     = E_c[b']|b',
    K|not b' = E_z[b']|not b'.                                  (6)

Concretely K consists of joins of one element from each displayed
branch. It contains A. The first branch is good by the definition
of L_Ec, and the second is good by the one-Boolean-adjunction lemma
for E_z. Hence K is good in D.

There is a specified A-fixing isomorphism from A*Cohen onto K which
maps a meet [s] to b' and, on that cone, agrees with the original
reading by c. On the complementary cone choose an isomorphism
between the two relative Cohen algebras. This last choice is
legitimate: pi_A(not b')=1, since b'<=a meet [s]_c and [s] is a
proper Cohen cylinder. In the A-extension, both complementary
algebras are nonzero, countably dense, atomless algebras on every
A-fiber. The forcing theorem chooses an A-name for their
isomorphism, which lifts to the stated complete isomorphism over A.

Let d be the full-support Cohen name given by this isomorphism.
It generates K over A, is good, and agrees with c below b'. The
conditions a meet [s]_c have join pi_Ec(b), so the corresponding
conditions b' have join b. They are predense below b; they need
not be dense below b in D. Each forces membership in R_A(D), so
their join b does as well. Taking the join over L_Ec proves (5).

This criterion concerns actual real values. It does not identify
names merely because they have the same distribution. If a value
of c has some good representation, the generic filter must meet
the local good region k_Ec. In particular v_Ec forces its value
has no good representation, regardless of how many alternative
names are available.

## Nowhere-good cones persist through complete extensions

Let E<=B<=D. Suppose v>0 belongs to B and

    pi_E^B(v) forces (B/G_E)|[v] is nowhere Q.

Then

    pi_E^D(v) forces (D/G_E)|[v] is nowhere Q.                   (7)

The E-projection of v is unchanged. Work in the E-extension with
the canonical complete embedding of the smaller quotient completion
into the larger. If a positive condition d<=[v] in the larger
quotient had a Q cone, put p=pi_(B/G_E)(d). The map

    u -> u meet d

completely embeds (B/G_E)|p into (D/G_E)|d. It is injective by
the projection property. Q descends to complete subalgebras, so
the smaller cone would have Q, contrary to the hypothesis.

This is a statement about quotients of two specified completely
embedded algebras, in the same E-extension. It does not assert
that an arbitrary external forcing preserves a fixed non-Knaster
poset. No Knaster assumption on D/B is needed for (7). In the
application D is ccc and its tails are Q.

Combining (2) and (7), if c generates E over A, then v forces
c does not belong to R_A(D). The conclusion remains true in every
later complete extension with the same specified name c.

## Repeated independent copies make the bad values nonmeager

Suppose a complete ccc final algebra D has an increasing system of
earlier complete subalgebras C_alpha, indexed cofinally in a regular
uncountable lambda. Assume the following specific construction
properties.

* A is contained in all sufficiently late C_alpha.
* Every final Boolean condition and every name for a real are captured
  by a bounded C_alpha.
* Cofinally often, the construction attaches a new copy of C_alpha
  over A by the canonical independent amalgam. Its two-vertex
  amalgam embeds completely into D, the old vertex is C_alpha,
  and the new vertex map j_alpha fixes A.

The third item specifies an actual independent copy. An arbitrary
automorphism extending the identity of A does not by itself supply
this property.

Suppose E=<A,c> is a full-support relative Cohen endpoint in some
earlier C_beta and is nongood there. Use (3)--(4) in C_beta to
choose a positive v such that

    pi_E(v) forces (C_beta/G_E)|[v] is nowhere Q.

Put a=pi_A(v)>0. Equation (7) preserves this cone in every later
C_alpha. At each of the indicated copy steps put

    c_alpha=j_alpha(c),    v_alpha=j_alpha(v).

The notation means transport of the names and Boolean values by
the new-vertex embedding. In the final extension let

    S = {c_alpha^G : v_alpha belongs to G}.

For each alpha, (7) and (2) show that v_alpha forces

    c_alpha belongs to Gen_A minus R_A(D),                      (8)

where Gen_A denotes the reals Cohen over V[G_A].

There is also a stronger genericity fact. The new c_alpha is Cohen
over the whole old C_alpha-extension. After forcing A, the
two-vertex amalgam is the product of the old-side quotient and the
fixed new-vertex quotient. The latter contains its specified
countable Cohen presentation for c_alpha completely. Taking the
product with this complete subforcing shows that the old side
times Cohen embeds completely into that product. Consequently
c_alpha is Cohen over the old-side generic extension. This uses
the independent amalgam, not just Cohen genericity over A. Later
complete extensions preserve its avoidance of each old meager
Borel code.

We claim that a forces S is nonmeager. To prove it, take a proposed
name for a meager Borel cover and a positive condition p<=a. Use
an explicit code for a countable union of closed nowhere-dense
sets, and capture both the code name and p in one earlier stage.
At a later independent-copy step, the code and p belong to the
old-side model. The condition v_alpha has A-projection exactly a.
Hence v_alpha is compatible with p in the two-vertex amalgam.
Their common extension forces v_alpha into the generic and forces
c_alpha outside the proposed old meager cover, by the stronger
genericity fact. It therefore forces an element of S outside that
cover.

This argument works below every p<=a. Bounded capture allows the
copy step to be chosen after p as well as after the code. Thus a
forces that no meager Borel set covers S. Since every meager set
in the ambient ZFC extension has such a cover, a forces S is
nonmeager. By (8),

    a forces Gen_A minus R_A(D) is nonmeager.                   (9)

The result includes a nongood endpoint with only a localized bad
cone. It does not require its whole quotient to be nowhere Q.

## Application to the retained designated-prefix saturation

The designated-prefix version of
`good_quotient_homogeneous_completion.md` has the required independent
copies. For a designated prefix A, every later stage C satisfies
A forces C/A has Q. Thus the map id_A:A->A is one of its good
tasks, countably generated over A with zero additional generators.
The prescribed coset-tree construction has an edge for that task.
Its adjacent vertices are two copies of the whole C amalgamated
independently over A. Its finite-subtree embedding is complete.
Taking the image of the group action does not remove that algebra
or replace it by an arbitrary extension of id_A. Repetition occurs
at every later round.

The construction also supplies bounded capture of all conditions
and real names. Therefore any nongood relative Cohen endpoint over
A in an earlier round yields (9). The exceptional-cover condition
(C)(2) of the definability reduction then fails below a positive
A-condition, despite the full-prefix cover of non-Cohen reals.

The same conclusion detects a nongood endpoint in final D. Its
countably many generators over A are captured in an earlier round,
so the entire complete endpoint is already contained there. If
it were good in that earlier round, composition with the Q-tail
would make it good in D. Hence it is already nongood earlier,
and (9) applies.

In particular, in this designated-prefix saturation,

    D forces Gen_A minus R_A(D) is meager

can hold only if every full-support relative Cohen endpoint over
A is good in D. The exact replication properties are essential to
this implication. It is not claimed for every algebra satisfying
only an abstract automorphism-extension property.

This prevents the proposed exceptional-meager-set route from
bypassing universal relative Cohen goodness in the current
construction. It does not prove that a nongood relative Cohen
endpoint exists in the actual pure-Hechler mixed-factor problem,
and it does not rule out a different construction or a different
definability argument.

## The copies can use good relative Cohen edges instead

There is a second replication mechanism under the specified fresh
Hechler steps. It shows that merely removing the tasks id_A does
not remove the obstruction.

Let C be an old stage containing A,E,c,v as above, and suppose A
forces C/A has Q. Put T=RO(C*H_full), let z be parity of the fresh
Hechler real, and put F=<A,z>. The joint algebra <C,z> is the
specified C*Cohen_z, and the remaining full-Hechler quotient by
parity is sigma-centered by the stem argument in the definability
reduction. After forcing A we can commute the fixed Cohen forcing
with C/A. Hence F forces T/F has Q. The old fixed C/A retains Q
after Cohen forcing, and its subsequent Hechler/parity quotient is
sigma-centered. Thus F is a good relative Cohen endpoint over A.

Independence in <C,z>=C*Cohen_z gives two further facts with their
specified embeddings:

    pi_F(v)=pi_A(v)=a,
    <F,c>=F*Cohen_c.                                           (10)

For the second, c was full-support Cohen over A, and z is Cohen
over the whole C-extension. The joint algebra of c and z over A
is the product of their two Cohen factors, so its order can be
exchanged. Thus c is full-support Cohen over F, even though its
original endpoint over A has the localized bad cone v.

Now attach a new copy of the whole T along the canonical edge
id_F:F->F. The copied c is Cohen over the whole old T-extension
by the same independent-amalgam argument used above, this time
with common base F. By (10), the copied v has old-side F-projection
a and is compatible with every old-side condition below a. Its
bad quotient cone over the copied E persists, and the copy fixes
A. Consequently the copied v forces its copied c outside R_A(D).
With cofinally many such fresh-parity copy steps and bounded
capture, the proof of (9) applies without change.

The edge can also be any specified automorphism f:F->F fixing A,
for example the nonidentity automorphism that flips the first
bit of z. In the twisted amalgam, the copied v has projection
f(a)=a. Transporting the full-support Cohen factor in (10) still
makes the copied c Cohen over the old whole vertex. The copied
endpoint E remains an endpoint over the same A, since f fixes A.
The same compatibility and bad-value conclusions follow.

Thus under these fresh-parity and canonical-copy hypotheses the
replication obstruction uses only good relative Cohen endpoints
over A. It survives omission of the identity tasks, provided the
specified nonidentity relative Cohen tasks are still implemented
by these canonical copies. The existence of an abstract extending
automorphism alone continues to be insufficient for this argument.

## Frozen inputs

* `good_cohen_definability_reduction.md`:
  `34797A0FE24B5F8FD3BD2884F0FF22FC048FB5924A29BA44E7C8ABA05B2AA312`.
* `good_quotient_homogeneous_completion.md`:
  `CB48A813D382BBB1912057BD025E988F40148F66F71F50353A0D2EDE053B90C0`.

The first supplies the one-Boolean-adjunction facts, the
Hechler/parity quotient argument, and the definition of the proposed
coverage route. The proofs of the local criterion, persistence, and
replication obstruction are given above.
