# Sweetness of branching amalgams

2 November 2026. New author derivation. No independent review or formal
verification. This closes the sweetness question left open for the added
branching vertex. It does not settle arbitrary relative Cohen endpoints
or the consistency repair.

Throughout, smaller conditions are stronger. All Boolean projections are
upper projections: pi_A(b) is the least member of A above b.

## 1. Statement

Let E be a complete Boolean algebra with a classically sweet dense
presentation, and let A be any complete subalgebra of E. In the
A-extension use the fixed quotient Q=E/G_A. For a poset Q with a weakest
condition, Split(Q) consists of the systems

    u:2^n -> Q,  n<omega.

A system v strengthens u when its height is at least that of u and each
v(t) strengthens u(t restricted to n).

**Theorem 1.** The algebra

    E^sp = RO(A * Split(E/G_A))                            (1)

has a classically sweet dense presentation.

There is no sweetness assumption on A or on the quotient in the
A-extension. In particular, the theorem applies to

    E=RO(Cohen*H_full),  A=RO(H_old)

with their specified shared-terminal embedding. It upgrades Proposition 5
of [the branching quotient note](branching_forcing_criterion_for_fresh_endpoints.md)
from sigma-centeredness to classical sweetness.

The proof constructs the equivalence relations directly. It does not use
regularity of the maps which duplicate all leaf values.

## 2. Uniform admission of finite tuples

Fix a sweet presentation P of E, with dense set D and equivalence relations
E_k on D. Boolean expressions involving members of D mean their images
in E. The order between members of D remains the original forcing order.

We use the following local fact.

**Lemma 2.** Suppose p is in D, 0<a<=pi_A(p), and C_j, j<omega, are
subsets of A whose union is dense below a. Let J consist of those j for
which some k satisfies

    for every p' E_k p there is c in C_j
    with 0<c<=a meet pi_A(p').                             (2)

Then the union of C_j for j in J is dense below a.

This is the localization principle in Shelah's Claim 7.4. Here is a
proof in the present order convention. First establish that J is
nonempty. If it were empty, choose a sequence j(i) repeating every j
infinitely often and choose p_i E_i p for which (2) fails with j=j(i).
Choose q in D below both p and the Boolean condition a. The extension
axiom of sweetness, followed by directedness of [q]_(E_0), gives k such
that every p' E_k p is compatible with a. The sequence axiom gives

    p_* E_k p,  p_*<=p_i for all i>=k.

The Boolean a meet pi_A(p_*) is positive. Choose c in some C_j below
this Boolean value. For i>=k with j(i)=j, the same c lies below
a meet pi_A(p_i), contrary to the choice of p_i. Thus J is nonempty.

For density, apply the argument with any 0<b<=a in place of a.
The union of the C_j is still dense below b. An index satisfying (2)
with b also belongs to J as defined with a. Taking p'=p supplies a
member of that C_j below b. This proves the lemma.

There is a countable directed cover of A^+. For each E_0-class V put

    C_V={a in A^+ : some p in V satisfies p<=a in E}.

These sets cover A^+ by density of D. Given finitely many members of
C_V, take witnesses in V and a common strengthening r in V. Then
pi_A(r) is a member of C_V below all the given members. This proves
directedness, and in particular finite centeredness.

Call a finite tuple (p_0,...,p_(r-1)) in D admissible if

    meet_(j<r) pi_A(p_j)>0.                                (3)

**Lemma 3.** For every admissible finite tuple there is k such that
every tuple (p'_j:j<r) with p'_j E_k p_j is admissible.

Choose 0<a below the meet in (3), and start with the directed cover
(C_j) just constructed. Apply Lemma 2 successively to p_0 through
p_(r-1), each time retaining only the indices which satisfy (2).
At every step the retained family remains dense below the same a.
Choose an index retained at the final step, and take k to be the
maximum of its finitely many thresholds. For each p'_j E_k p_j there
is c_j in this one directed set with

    0<c_j<=a meet pi_A(p'_j).

A common positive lower bound of the finitely many c_j proves (3)
for the new tuple. This proves Lemma 3.

For an admissible tuple u, let m(u) be the least such k. There is a
useful local constancy fact:

    if u'_j E_(m(u)) u_j for all j, then m(u')=m(u).        (4)

Indeed the E_(m(u)) product neighborhoods coincide, so m(u')<=m(u).
If m(u') were smaller, the product neighborhoods at that smaller
level would also coincide, contradicting minimality of m(u).

The primary reference is
[Shelah, Can you take Solovay's inaccessible away?, Claims 7.3--7.4 and Lemma 7.5](https://shelah.logic.at/files/95333/176.pdf),
printed pp. 34--36. Lemma 3 applies its local admission argument to
arbitrary finite tuples. The use of a directed cover, rather than
merely a linked cover, justifies the finite intersection here.

## 3. A dense forcing for (1)

Let T have a weakest element, and let its remaining conditions be
the admissible systems

    u=(n_u,(p_s:s in 2^(n_u))),  p_s in D.

Put v<=u when n_v>=n_u and

    v(t)<=_P u(t restricted to n_u) for every t in 2^(n_v).

This is a dense presentation of (1). Map u to the iteration condition

    (a_u, u),  a_u=meet_(s in 2^(n_u)) pi_A(p_s),           (5)

reading the leaves as quotient conditions. This map preserves order.

Here are density and compatibility checks. An iteration condition can
be strengthened to decide its finite height and its finitely many
leaves from the ground presentation P. Its A-coordinate a is below
all their projections. Refine the leaves in D in turn, maintaining
a positive common A-condition. At a step with current common condition
b and leaf p, choose a strengthening q in D of p whose Boolean value
is below b, and replace b by pi_A(q). This is possible because
0<b<=pi_A(p). Earlier leaves continue to survive. The resulting
admissible tuple maps below the given iteration condition.

For two systems u and v, put N=max(n_u,n_v). They are compatible
exactly when

    meet_(t in 2^N)
      pi_A(u(t restricted to n_u) meet
           v(t restricted to n_v)) > 0.                  (6)

Necessity follows from any common extension, at any greater height.
For sufficiency, refine the finitely many positive leaf meets in D
while maintaining a common A-condition as above. At each leaf take
an actual P-common strengthening of the two parent conditions.
The resulting height-N system is a common extension in T.

Formula (6) is also the compatibility test for their images in the
iteration. Thus (5) reflects compatibility as well as having dense
range. This verifies the claimed forcing equivalence without assuming
that Boolean comparison between two old P-conditions is the original
P-order.

## 4. The sweetness relations, including changes of height

Use all the non-weakest systems as the dense set of T. Define

    u F_i v iff
      n_u=n_v,
      m(u)=m(v)=m,
      u(s) E_(m+i) v(s) for every leaf s.                 (7)

These are equivalence relations, with F_(i+1) refining F_i. Each has
countably many classes: fix the two integers n and m and the finitely
many E_(m+i)-classes of the leaves.

**Directed classes.** Given two systems in one F_i-class, strengthen
their leaves coordinatewise inside the corresponding directed
E_(m+i)-classes. The resulting tuple is admissible by Lemma 3. By (4)
it has the same m, so it is a common strengthening in the F_i-class.

**Sequence axiom.** Suppose u_j F_j u_omega for j<omega. All heights
and all values of m are the same. Given i, apply the sequence axiom
in P at each of the finitely many leaves to obtain a value in the
E_(m+i)-class of that leaf, below the limit leaf and all its values
with j>=i. Formally, pad the leaf sequence with m initial copies of
the limit and put its j-th original value at index m+j. The original
sequence axiom at index m+i gives the stated conclusion. The tuple
of these lower bounds is admissible and has the same m by (4).
It is therefore an F_i-equivalent lower bound of u_omega and every
u_j for j>=i.

**Extension axiom.** Let v<=u and fix i. The height of v may be
strictly greater. For each leaf t of v, apply the extension axiom
in P to

    v(t)<=u(t restricted to n_u)

with target equivalence level m(v)+i. Obtain a threshold k_t for
the parent leaf. Choose k large enough that

    m(u)+k>=k_t for every t.

If u' F_k u, each parent leaf of u' is close enough to the corresponding
leaf of u. Choose, separately for each t, a condition v'(t) below
that parent of u' and E_(m(v)+i)-equivalent to v(t). These conditions
can also be made to strengthen v(t), using directedness of the target
class if needed. Lemma 3 makes the tuple v' admissible, and (4) gives
m(v')=m(v). Consequently

    v' F_i v and v'<=u'.                                  (8)

This verifies the extension axiom even across different heights.
All the classical sweetness axioms hold, proving Theorem 1.

The duplication maps are not used as complete embeddings at any
point. Their failure to be regular is compatible with this direct
sweetness proof.

## 5. The enlarged mixed construction has good sweet cores

Return to the original model M, and put Q=E/G_A and P=Split(Q) in
the A-extension. For ground index sets I and L let

    T_(I,L)=RO(A * (Q^I times P^L)),                       (9)

with finite support, and suppose L is infinite.

**Corollary 4.** Every countable subset of (9) is contained in a
complete classically sweet subalgebra S such that

    S forces T_(I,L)/S has precaliber omega_1.             (10)

In particular, every specified absolute single-Cohen complete
subalgebra C of (9) forces T_(I,L)/C Knaster.

The two vertex algebras over A are E and E^sp, both now classically
sweet. Their finite canonical amalgams are sweet, so all the relevant
finite products of Q and P are ccc in the A-extension. The finite
support products are ccc by the finite-root argument.

Capture a given countable set of Boolean elements using countably
many coordinates J subset I and K subset L, enlarging K to be infinite.
This uses countable antichains of finite normal forms. The algebra
S=T_(J,K) is a countable canonical amalgam of the two sweet vertex
types over A. The coherent sweetness construction for countable
canonical amalgams gives a sweet presentation of S.

In the S-extension, countably many P-coordinate generic filters cover
the fixed P. For every old condition p in P, assigning p at an unused
coordinate is dense, which proves this cover. Thus P is sigma-centered.
For one fixed ground branch z, evaluation

    u |-> u(z restricted to n_u)

is a forcing projection from P onto Q. The upward closures of the
images of those covering filters are directed Q-filters and cover Q:
apply the P-cover to the height-zero condition root(q). Thus the fixed
Q is also sigma-centered in this model.

The quotient in (10) is exactly the remaining finite support product
of these fixed Q and P. A Delta-system of supports and their countable
centered covers give an uncountable centered subfamily of every
uncountable family of conditions. This proves (10).

Finally capture countable complete generators of the specified C in
such an S. The known theorem on quotients of sweet algebras by a
specified single-Cohen factor gives S/C Knaster. Appending the forced
precaliber quotient T_(I,L)/S proves T_(I,L)/C Knaster.

The countable amalgamation and specified-Cohen quotient inputs are
those checked in
[Countable repetition gives good sweet cores](countable_repetition_gives_good_sweet_cores.md)
and [Local sweet capture through Cohen amalgamation towers](local_sweet_capture_through_cohen_amalgamation.md).
The countable amalgamation proof is unchanged when the successive
vertices alternate between two fixed sweet types.

## 6. Consequence and remaining gap

In the actual shared-Hechler case, the extra branching vertices used
to obtain the forcing axiom are therefore sweet in the original
model. The enlarged preterminal construction has the same local
sweet-capture property used in the existing absolute Cohen
amalgamation argument. When |L|>omega_1, the wide-repetition argument
still supplies the forcing axiom for Split(Q^K) and hence the full
fresh-branch quotient theorem of the preceding note.

This removes the specific concern that the added branching vertex
had only been proved sigma-centered. It does not establish preservation
of local sweet capture through an arbitrary new full Hechler step.
It also does not turn an arbitrary relative Cohen name over a large
terminal parameter base into a fresh-branch endpoint. Those are still
required for the proposed full repair.
