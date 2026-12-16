# A forcing axiom criterion for arbitrary old Hechler quotients

1 November 2026. Author derivation only. No independent review or formal
verification. The full repair of Shelah's result remains open.

The ground-evaluation method for Cohen preextensions extends to every
ccc preextension. The evaluations are now obtained from ground filters
meeting selected deciding antichains. A forcing axiom for every cone
of the preextension supplies one filter for an uncountable family and
proves precaliber omega_1 for the old-terminal Hechler quotient.

In particular, under MA_{omega_1}, even the quotient of two full Hechler
steps by the old terminal Hechler factor has precaliber omega_1. Under
CH the retained gap theorem makes that same specified quotient nowhere
Knaster. This is dependence on the ground model, not a contradiction.

The criterion gives a sufficient condition for preserving local sweet
capture through a full Hechler successor. Its forcing axiom is a real
extra hypothesis: it fails for a forcing that bounds an unbounded
omega_1-family. This excludes its automatic use at ordinary terminal
Hechler cores.

## 1. Models, factors, and the precise axiom

Work in a transitive ZFC ground M. Let R be a ccc forcing with a largest
condition and let

    B=RO(R*H_full),             A=RO(H^M).

Here H_full is ordinary Hechler forcing in the entire R-extension,
and A is the specified old-terminal factor keeping the same generic
real b. A Hechler condition (t,f) has a finite stem t and a bound
f in omega^omega. Strengthening extends the stem, increases the bound,
and respects the old bound at newly appended positions. Stronger
conditions are smaller.

The embedding A into B is complete. An old maximal Hechler antichain
is countable. Existence of a condition incompatible with every member
is analytic in its old real code, so analytic absoluteness preserves
predensity in the full recomputation after R. This argument concerns
M-coded antichains, not arbitrary antichains of the old poset formed
inside the R-extension.

Say R satisfies the **cone forcing axiom at omega_1** if for every
r in R and every family of at most omega_1 dense open subsets of
R below r, there is a filter on that cone meeting the whole family.
Its upward closure in R is a filter containing r. All this is asserted
in M. In particular MA_{omega_1} implies this axiom for every ccc R.

The cone qualification cannot simply be dropped for an arbitrary R.
If R is a lottery between an isolated atom and a forcing with a failed
forcing axiom, every family of dense subsets of R is met by the atom.
The assertion about its other cone can still fail. For homogeneous
Cohen forcing this distinction disappears.

Use normalized conditions

    q=(p,t,dot f) in R*H_full,

where p in R, t is a fixed finite stem, and dot f is a global R-name
for an element of omega^omega. Names initially defined only below p
can be totalized outside p.

## 2. Ground filter evaluations and exact finite projections

For an R-name dot f choose, for every n, a maximal antichain deciding
dot f(n). Let D_(f,n) be its downward closure. It is dense open.
If a ground R-filter F meets all D_(f,n), it meets exactly one element
of each deciding antichain. Define `f[F](n)` to be its decided value.
This gives a member of (omega^omega)^M. F need not be R-generic over M.

If finitely many such names are evaluated and p belongs to F, every
finite set of the resulting decisions can be realized by one condition
in F below p. Therefore any condition in F forcing a finite relation
among those values makes that relation true of their evaluations.

Let pi_A be the complete Boolean projection from B to A. For finitely
many normalized q_i=(p_i,t_i,dot f_i), let F range over the ground
filters containing every p_i and meeting the chosen deciding sets for
all f_i. Then

    pi_A(meet_i q_i)
      = join_F meet_i (t_i,f_i[F]).                         (1)

The meets and join on the right are in A; incompatible old Hechler
conditions contribute zero. An empty filter class gives an empty join.
No forcing axiom beyond the usual countable construction is needed
for this finite formula.

For the lower inequality, fix one F and an old Hechler condition
h=(v,g) below every (t_i,f_i[F]). In F choose p' below all p_i which
decides all the values of f_i from |t_i| through |v|-1 according to
their evaluations. Such a common condition exists by directedness.
Then

    (p',v,max(g,dot f_0,...,dot f_(m-1)))

is a common B-extension of h and all q_i. Thus every old condition
below their evaluated meet is compatible with the B-meet. This gives
meet_i(t_i,f_i[F]) <= pi_A(meet_i q_i).

For the reverse inequality, take an old h=(s,g) below the projection
with positive Boolean value. Its image in B is compatible with the
meet of the q_i. Choose a normalized common B-extension with initial
condition p' and terminal stem v. In particular p' forces all the
finite inequalities f_i(n)<=v(n) needed to extend each t_i, and v
respects the old bound g beyond s.

By a descending countable construction below p', choose a ground
filter F meeting every D_(f_i,n). Its evaluations satisfy those finite
inequalities. Consequently the old condition

    (v,max(g,f_0[F],...,f_(m-1)[F]))

is below h and every (t_i,f_i[F]). The right side of (1) is therefore
dense below the left side, proving equality. If the projected meet
is zero the lower inequality already makes every term zero.

This is the arbitrary-R version of the ground point formula in
`cohen_preextension_old_hechler_projection.md`, SHA-256
`779D724115A02574EDDC874EC4B5F71AEDC89F4286F78186DE98F041A11CC5CB`.
The filter F is an evaluation device in M, not a claimed generic
extension contained in M.

## 3. A ccc selection lemma

For any indexed family (p_xi:xi<omega_1) of positive conditions in a
ccc complete algebra, set

    w_beta = join {p_xi:beta<=xi<omega_1}.

The decreasing sequence w_beta is eventually constant. Otherwise
recursively choose omega_1 strict drops; their nonzero Boolean
differences form an uncountable antichain. Every w_beta is positive,
so the eventual value w is positive.

Below any actual forcing condition p_*<=w, the sets

    D_beta={r<=p_*: for some xi>=beta, r<=p_xi}          (2)

are dense in the cone. Indeed a condition below p_* is compatible
with some member of every tail join. Refine their meet to an actual
forcing condition. Thus a filter meeting all D_beta contains p_xi
for an unbounded set of indices.

Equivalently, w forces that uncountably many of the indexed p_xi
belong to the generic filter. Repetitions are allowed throughout.

## 4. Precaliber of the old-terminal quotient

**Theorem 1.** If R is ccc and satisfies the cone forcing axiom at
omega_1 in M, then

    A forces B/G_A has precaliber omega_1.              (3)

Consider an A-name for an omega_1-sequence of distinct positive
quotient conditions. It is enough to work with the standard dense
presentation by surviving ground B-elements. Start below an arbitrary
old Hechler condition a_0 forcing that this is such a sequence.

For each xi choose an old Hechler a_xi<=a_0 deciding its xi-th value
as a ground q_xi and forcing q_xi to survive. The last statement gives
a_xi<=pi_A(q_xi), so a_xi meet q_xi is positive in B. Choose a normalized
condition

    q'_xi=(p_xi,t_xi,dot f_xi) <= a_xi meet q_xi.

Thin to an uncountable ground set I on which t_xi=t is fixed. Reindex
it increasingly when applying the selection lemma. The order relation
q'_xi<=a_xi can be required in the actual iteration presentation.
Thus whenever F contains p_xi and evaluates f_xi, the old Hechler
condition (t,f_xi[F]) is below a_xi.

Apply Section 3 to (p_xi:xi in I) in RO(R). Choose p_* below its
positive stabilized tail value. On the cone below p_* use the forcing
axiom to meet all the tail sets (2) and all the deciding sets
D_(f_xi,n), for xi in I and n<omega. This is at most omega_1 dense
sets. Let F be the resulting ground filter. The set

    J={xi in I:p_xi in F}

is uncountable in M, and every f_xi[F] is a ground function. Put

    h_xi=(t,f_xi[F]) <= a_xi <= a_0,     xi in J.

Apply the ccc selection lemma again, this time in A to the family
h_xi. Some positive a_*<=a_0 forces the set

    J_G={xi in J:h_xi in G_A}

to be uncountable. For every finite u subset J_G, formula (1), applied
with the same F, gives

    meet_(xi in u) h_xi <= pi_A(meet_(xi in u) q'_xi).

The left side belongs to G_A and is positive. Hence the q'_xi, xi in u,
have a common extension in the quotient. The original q_xi are weaker
and therefore also have a common extension. Since h_xi<=a_xi, their
values agree with the original named sequence on J_G.

Thus a_* forces an uncountable centered subfamily of that sequence.
The argument runs below every a_0, so these witnesses are dense and
establish (3). Finite subsets of J_G consist of ground ordinal indices,
so applying the ground finite formula to each such subset is legitimate.

No sweet presentation of R or of the quotient is asserted. The proof
uses one ground filter for an uncountable collection of decisions;
the finite projection formula alone would not supply that filter.

## 5. Consequences and comparison with the gap example

Under MA_{omega_1}, Theorem 1 applies to every ccc R in M. Under
MA_{omega_1}(sigma-centered), it applies to every sigma-centered R,
since all its cones are sigma-centered. In particular either assumption
gives

    H_b^M forces (H_a*H_b^full)/G_b
                   has precaliber omega_1.             (4)

Under CH, the same specified quotient is nowhere Knaster by the
retained terminal-gap theorem in Sections 2-4 of
the earlier terminal-gap note (not included),
[source identifier omitted].
It uses d^M=omega_1, an unfilled gap coded by the terminal real, and
the first Hechler real as interpolator in the full extension.

Thus the Knaster assertion for this two-Hechler old-terminal quotient
has opposite answers in these standard relative-consistency settings.
This concerns the whole old Hechler factor, not an absolute single-Cohen
factor. It neither contradicts nor replaces the mixed single-Cohen
theorem retained in the project.

For Cohen R=C_I, FA_C suffices for the cone hypothesis even when I is
large. Refine each of the at most omega_1 dense sets to a countable
maximal antichain. Together with the starting finite condition, their
supports lie in a ground S subset I of size at most omega_1. FA_C on
that coordinate algebra, and then arbitrary values off S, gives the
required filter. This recovers the earlier Cohen-preextension result.

## 6. A sufficient condition for a full Hechler successor

Here L_cl(D) means that every countable subset of D lies in a complete
subalgebra T with a classically sweet dense presentation, where T
forces D/T Knaster.

**Theorem 2.** Suppose I is a complete ccc algebra with this property:
for every countable Y subset I there is a complete S subset I
containing Y, with a classically sweet dense presentation, such that

    S forces I/G_S satisfies the cone forcing axiom
      at omega_1.                                      (5)

Then L_cl(RO(I*H_full)) holds. Its witnessing remainders can be taken
to have precaliber omega_1.

Given a countable family X in RO(I*H_full), express each value as a
countable join of normalized iteration conditions. Collect their
initial I-components and all the Boolean coefficients of countable
antichains deciding their bound names. This is a countable Y subset I.
Choose S as in (5). All the collected bounds are now S-names. Set

    T=RO(S*H_full).

The specified embedding into I*H_full keeps S and the terminal real.
In the S-extension it is the old-Hechler embedding into
(I/G_S)*H_full, so the same old-antichain argument proves completeness.
The normalized conditions and their joins belong to T, hence X subset T.
The classically sweet S followed by full Hechler is classically sweet.

In the S-model apply Theorem 1 to R=I/G_S using (5). Factoring first
over S and then over its Hechler factor gives exactly the quotient
of I*H_full by T. It has precaliber omega_1, as claimed.

The same theorem can be applied inside a specified parameter-base
extension. If (5) holds there for I/G_A, it gives relative L_cl after
the full Hechler successor. This is a sufficient criterion for the
missing relative successor step, not a proof that the construction's
current cores satisfy it.

The sweetness input is [Roslanowski--Shelah, Sweet and sour,
Proposition 4.1.6(1)](https://shelah.logic.at/files/95909/672.pdf).

## 7. The obstruction to automatically applying the criterion

**Lemma 3.** Let U={u_xi:xi<omega_1} be unbounded in omega^omega in N.
If a cone of R forces a function dominating every member of U, that
cone fails the forcing axiom used above.

Let dot h be the proposed bound on that cone. For every xi let D_xi
be the dense open set of conditions forcing

    u_xi(n)<=dot h(n) for all n>=k

for some integer k. Include, for every n, the dense set of conditions
deciding dot h(n). A filter meeting all these sets would give a ground
function h_F by the deciding values. If r in the filter witnesses
D_xi with cutoff k, a common strengthening of r and the condition
deciding dot h(n) proves u_xi(n)<=h_F(n) for every n>=k. Thus h_F
would bound U in N, a contradiction.

In particular, if the bounding number of N is omega_1 and R adds a
dominating real over N,
the cone axiom fails. This negative implication does not require R
to be ccc.

After one full Hechler step, the bounding number is omega_1. This uses
[Brendle--Judah--Shelah, Combinatorial properties of Hechler forcing,
Theorem 2.5](https://arxiv.org/pdf/math/9211202): the extension has a
nonmeager set of size omega_1. In Baire space every eventually bounded
set is meager, so this supplies an unbounded family of size omega_1.
Every countable family is bounded, giving equality.

Consequently, when a proposed core model is itself a full terminal
Hechler extension and its remaining forcing adds a dominating real,
condition (5) cannot hold at that core. For example, in a pure Hechler
iteration, a successor initial core leaves a further full Hechler
coordinate in its tail. That tail fails (5) in the core extension.

Theorem 2 therefore cannot be invoked indiscriminately at those
canonical cores, even if the original ground satisfied a strong
forcing axiom. Other cores or a weaker compatibility argument would
be necessary. Failure of (5) is not itself a proof that the quotient
fails Knaster: Theorem 1 is a sufficient criterion, not an equivalence.

## 8. Status for the repair

The arbitrary-preextension formula and Theorem 1 allow homogeneity
tails to be tested without identifying them with Cohen forcing or
with a sweet presentation. Theorem 2 records exactly how a successful
test would preserve local capture at a full successor. Lemma 3 rules
out assuming the test merely from the original forcing preparation.

The full construction still lacks a repeated relative preservation
argument at all the required parameter bases. Nothing here establishes
closure under arbitrary Cohen amalgamation of algebras known only to
have good Cohen quotients, or completes the final inner-model argument.
